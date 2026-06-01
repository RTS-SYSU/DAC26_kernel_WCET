#include "llvm/IR/Function.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/BasicBlock.h"
#include "llvm/Analysis/LoopInfo.h"
#include "llvm/Analysis/ScalarEvolution.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include <fstream>
#include <sstream>
#include <sys/stat.h>
#include <unistd.h>
#include <map>
#include <set>
#include <vector>
#include <algorithm>

using namespace llvm;

namespace {
struct MyGetBBInfo : public PassInfoMixin<MyGetBBInfo> {
  bool trimInstructions = true;

  PreservedAnalyses run(Function &F, FunctionAnalysisManager &FAM) {
    LoopInfo &LI = FAM.getResult<LoopAnalysis>(F);
    ScalarEvolution &SE = FAM.getResult<ScalarEvolutionAnalysis>(F);

    std::string moduleName = F.getParent()->getSourceFileName();
    if (moduleName.empty())
      moduleName = "output";
    moduleName = moduleName.substr(0, moduleName.find_last_of("."));

    std::string inputPath = F.getParent()->getSourceFileName();
    size_t lastSlashPos = inputPath.find_last_of('/');
    std::string folderPath = inputPath.substr(0, lastSlashPos);
    std::string folderName = folderPath + "/" + F.getName().str();

    struct stat sb;
    if (stat(folderName.c_str(), &sb) != 0 || !S_ISDIR(sb.st_mode)) {
      if (mkdir(folderName.c_str(), 0755) == -1) {
        errs() << "Error: Could not create directory " << folderName << "\n";
        return PreservedAnalyses::none();
      }
    }

    std::string fileName = folderName + "/" + F.getName().str() + ".BBinfo";
    std::ofstream outFile(fileName, std::ios::out);
    if (!outFile.is_open()) {
      errs() << "Error: Could not open file " << fileName << "\n";
      return PreservedAnalyses::none();
    }

    std::map<Value*, unsigned> valueToID;
    std::map<Instruction*, unsigned> instrToID;
    unsigned currentID = 0;
    
    for (auto &BB : F) {
      for (auto &I : BB) {
        instrToID[&I] = currentID;
        if (!I.getType()->isVoidTy()) {
          valueToID[&I] = currentID;
        }
        currentID++;
      }
    }

    for (auto &BB : F) {
      outFile << BB.getName().str() << "\n";

      for (auto &I : BB) {
        if (trimInstructions && (isa<BranchInst>(&I) || isa<GetElementPtrInst>(&I) || isa<PHINode>(&I) || isa<ReturnInst>(&I))) {
          continue;
        }

        unsigned id = instrToID[&I];
        
        std::set<unsigned> deps;
        for (Use &U : I.operands()) {
          Value *v = U.get();
          if (Instruction *opInst = dyn_cast<Instruction>(v)) {
            if (valueToID.count(opInst)) {
              deps.insert(valueToID[opInst]);
            }
          }
        }

        std::string depStr;
        if (deps.empty()) {
          depStr = "-1";
        } else {
          std::vector<unsigned> sortedDeps(deps.begin(), deps.end());
          std::sort(sortedDeps.begin(), sortedDeps.end());
          std::ostringstream oss;
          for (size_t i = 0; i < sortedDeps.size(); ++i) {
            if (i != 0) oss << " ";
            oss << sortedDeps[i];
          }
          depStr = oss.str();
        }

        outFile << "\t" << id << "\t" << depStr;

        if (auto *loadInst = dyn_cast<LoadInst>(&I)) {
          std::string typeStr;
          raw_string_ostream typeStream(typeStr);
          loadInst->getType()->getScalarType()->print(typeStream);
          outFile << "\t" << loadInst->getOpcodeName() << "\t"
                  << typeStream.str() << "\t"
                  << loadInst->getPointerAddressSpace() << "\n";
        } 
        else if (auto *storeInst = dyn_cast<StoreInst>(&I)) {
          std::string typeStr;
          raw_string_ostream typeStream(typeStr);
          storeInst->getValueOperand()->getType()->getScalarType()->print(typeStream);
          outFile << "\t" << storeInst->getOpcodeName() << "\t"
                  << typeStream.str() << "\t"
                  << storeInst->getPointerAddressSpace() << "\n";
        } 
        else if (auto *binaryInst = dyn_cast<BinaryOperator>(&I)) {
          std::string typeStr;
          raw_string_ostream typeStream(typeStr);
          binaryInst->getType()->getScalarType()->print(typeStream);
          outFile << "\t" << binaryInst->getOpcodeName() << "\t"
                  << typeStream.str() << "\n";
        } 
        else if (auto *callInst = dyn_cast<CallInst>(&I)) {
          Function *calledFunction = callInst->getCalledFunction();
          std::string functionName = calledFunction ? calledFunction->getName().str() : "unknown_function";
          outFile << "\t" << callInst->getOpcodeName() << "\t" << functionName << "(";
          bool first = true;
          for (auto &arg : callInst->args()) {
            std::string argTypeStr;
            raw_string_ostream argTypeStream(argTypeStr);
            arg.get()->getType()->print(argTypeStream);
            outFile << (first ? "" : ", ") << argTypeStream.str();
            first = false;
          }
          outFile << ")\n";
        }
        else if(auto *icmpInst = dyn_cast<ICmpInst>(&I)) {
          std::string typeStr;
          raw_string_ostream typeStream(typeStr);
          icmpInst->getOperand(0)->getType()->getScalarType()->print(typeStream);
          outFile << "\t" << icmpInst->getOpcodeName() << "\t"
                  << typeStream.str() << "\n";
        } else {
          std::string typeStr;
          raw_string_ostream typeStream(typeStr);
          I.getType()->getScalarType()->print(typeStream);
          outFile << "\t" << I.getOpcodeName() << "\t"
                  << typeStream.str() << "\n";
        }
      }

      if (Loop *L = LI.getLoopFor(&BB)) {
        outFile << "\t\t" << L->getLoopDepth() << "\n";
        const SCEV *tripCount = SE.getBackedgeTakenCount(L);
        if (isa<SCEVCouldNotCompute>(tripCount)) {
          std::string uniqueId = "Unknown_";
          uniqueId += L->getName().str();
          outFile << "\t\t\t" << uniqueId << "\n";
        } else {
          std::string tripCountStr;
          raw_string_ostream rso(tripCountStr);
          tripCount->print(rso);
          rso.flush();
          outFile << "\t\t\t" << tripCountStr << "\n";
        }
      }
    }

    outFile.close();
    return PreservedAnalyses::all();
  }
};
}

extern "C" LLVM_ATTRIBUTE_WEAK ::llvm::PassPluginLibraryInfo llvmGetPassPluginInfo() {
  return {LLVM_PLUGIN_API_VERSION, "my_getBBinfo", LLVM_VERSION_STRING,
          [](PassBuilder &PB) {
            PB.registerPipelineParsingCallback(
                [](StringRef Name, FunctionPassManager &FPM,
                   ArrayRef<PassBuilder::PipelineElement>) {
                  if (Name == "my_getBBinfo") {
                    FPM.addPass(MyGetBBInfo());
                    return true;
                  }
                  return false;
                });
          }};
}
