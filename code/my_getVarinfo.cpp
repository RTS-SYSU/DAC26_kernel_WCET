#include "llvm/IR/Function.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/BasicBlock.h"
#include "llvm/IR/GlobalVariable.h"
#include "llvm/IR/Constants.h"
#include "llvm/Pass.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include <fstream>
#include <sys/stat.h>
#include <unistd.h>
#include <set>
#include <map>
#include <vector>

using namespace llvm;

namespace {
struct MyGetVarinfo : public PassInfoMixin<MyGetVarinfo> {
    std::string getFullValueName(Value* val) {
        std::string nameStr;
        raw_string_ostream rso(nameStr);
        val->printAsOperand(rso, false);
        return rso.str();
    }
    
    std::string getBBName(BasicBlock* BB) {
        if (BB->hasName()) {
            return BB->getName().str();
        }
        std::string nameStr;
        raw_string_ostream rso(nameStr);
        BB->printAsOperand(rso, false);
        if (!nameStr.empty() && nameStr[0] == '%') {
            return nameStr.substr(1);
        }
        return nameStr;
    }
    
    bool isTrackedVariable(Value* val) {
        return isa<Argument>(val) || isa<GlobalVariable>(val) || 
               isa<Instruction>(val);
    }
    
    PreservedAnalyses run(Function &F, FunctionAnalysisManager &FAM) {
        std::string moduleName = F.getParent()->getSourceFileName();
        if (moduleName.empty()) moduleName = "output";
        size_t dotPos = moduleName.find_last_of(".");
        if (dotPos != std::string::npos) {
            moduleName = moduleName.substr(0, dotPos);
        }
        
        std::string inputPath = F.getParent()->getSourceFileName();
        size_t lastSlashPos = inputPath.find_last_of('/');
        std::string folderPath = (lastSlashPos != std::string::npos) ? 
                                 inputPath.substr(0, lastSlashPos) : ".";
        
        std::string folderName = folderPath + "/" + F.getName().str();
        struct stat sb;
        if (stat(folderName.c_str(), &sb) != 0 || !S_ISDIR(sb.st_mode)) {
            if (mkdir(folderName.c_str(), 0755) == -1) {
                errs() << "Error: Could not create directory " << folderName << "\n";
                return PreservedAnalyses::none();
            }
        }
        
        std::string fileName = folderName + "/" + F.getName().str() + ".Varinfo";
        std::ofstream outFile(fileName);
        if (!outFile.is_open()) {
            errs() << "Error: Could not open file " << fileName << "\n";
            return PreservedAnalyses::none();
        }
        
        struct VarInfo {
            int type;
            std::string bbName;
            int instNum;
        };
        
        std::map<Value*, VarInfo> varInfos;
        std::vector<Value*> allVars;
        
        int instCounter = 0;
        std::map<Instruction*, int> instNumbers;
        
        for (BasicBlock &BB : F) {
            for (Instruction &I : BB) {
                instNumbers[&I] = instCounter++;
            }
        }
        
        for (Argument &arg : F.args()) {
            varInfos[&arg] = {0, "-1", -1};
            allVars.push_back(&arg);
        }
        
        Module* M = F.getParent();
        for (GlobalVariable &GV : M->globals()) {
            varInfos[&GV] = {1, "-1", -1};
            allVars.push_back(&GV);
        }
        
        for (BasicBlock &BB : F) {
            std::string bbName = getBBName(&BB);
            for (Instruction &I : BB) {
                if (!I.getType()->isVoidTy()) {
                    int instNum = instNumbers.count(&I) ? instNumbers[&I] : -1;
                    varInfos[&I] = {2, bbName, instNum};
                    allVars.push_back(&I);
                }
            }
        }
        
        for (Value* var : allVars) {
            VarInfo info = varInfos[var];
            std::string varName = getFullValueName(var);
            
            std::set<std::string> predecessors;
            bool allConstants = true;
            bool hasOperands = false;
            
            if (Instruction* inst = dyn_cast<Instruction>(var)) {
                hasOperands = true;
                for (Use &U : inst->operands()) {
                    Value* operand = U.get();
                    if (isa<BasicBlock>(operand)) {
                        continue;
                    }
                    if (Constant* constVal = dyn_cast<Constant>(operand)) {
                        if (!isa<MetadataAsValue>(constVal)) {
                            allConstants = allConstants && true;
                        }
                    } 
                    else if (isTrackedVariable(operand)) {
                        allConstants = false;
                        predecessors.insert(getFullValueName(operand));
                    }
                }
            }
            
            std::string predStr;
            if (isa<Argument>(var) || isa<GlobalVariable>(var)) {
                predStr = "0";
            } else if (hasOperands) {
                if (predecessors.empty()) {
                    predStr = allConstants ? "1" : "0";
                } else {
                    for (const std::string &pred : predecessors) {
                        if (!predStr.empty()) predStr += " ";
                        predStr += pred;
                    }
                }
            } else {
                predStr = "0";
            }
            
            outFile << info.type << "\t" 
                     << varName << "\t" 
                     << info.bbName << "\t" 
                     << info.instNum << "\t" 
                     << predStr << "\n";
        }
        
        outFile.close();
        return PreservedAnalyses::all();
    }
};
}

extern "C" LLVM_ATTRIBUTE_WEAK ::llvm::PassPluginLibraryInfo
llvmGetPassPluginInfo() {
    return {
        LLVM_PLUGIN_API_VERSION, "MyGetVarinfo", LLVM_VERSION_STRING,
        [](PassBuilder &PB) {
            PB.registerPipelineParsingCallback(
                [](StringRef Name, FunctionPassManager &FPM,
                   ArrayRef<PassBuilder::PipelineElement>) {
                    if (Name == "my_getVarinfo") {
                        FPM.addPass(MyGetVarinfo());
                        return true;
                    }
                    return false;
                });
        }
    };
}
