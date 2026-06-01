#include "llvm/IR/Function.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/BasicBlock.h"
#include "llvm/Pass.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include <fstream>
#include <sstream>
#include <sys/stat.h>
#include <unistd.h>

using namespace llvm;

namespace {
struct MyGetMeminfo : public PassInfoMixin<MyGetMeminfo> {
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &FAM) {
    
    
    
    
    
    
    
    
    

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

    std::string fileName = folderName + "/" + F.getName().str() + ".Meminfo";

    std::ofstream outFile(fileName, std::ios::out);
    if (!outFile.is_open()) {
      errs() << "Error: Could not open file " << fileName << "\n";
      return PreservedAnalyses::none();
    }
    
    
    
    
    
    
    
    
    

    auto classifyMemoryAccess = [](Instruction *I) -> std::string {
      if (auto *LI = dyn_cast<LoadInst>(I)) {
        if (LI->isAtomic())
          return "load\ts";
        else
          return "load\tns";
      }
      if (auto *SI = dyn_cast<StoreInst>(I)) {
        if (SI->isAtomic())
          return "store\ts";
        else
          return "store\tns";
      }
      return "";
    };

    int unnamedBBCount = 0;
    int bbCounter = 0;
    for (auto &BB : F) {
      std::string BBName = BB.getName().str();
      if (BBName.empty()) {
        auto *lastInst = BB.getTerminator();
        
        if (auto *brInst = dyn_cast<BranchInst>(lastInst)) {
          BBName = std::to_string(bbCounter);
        } 
        else if (auto *retInst = dyn_cast<ReturnInst>(lastInst)) {
          BBName = "return";
        } 
        else {
          BBName = std::to_string(bbCounter);
        }
      }

      outFile << BBName << "\n";

      for (auto &I : BB) {
        std::string memAccess = classifyMemoryAccess(&I);
        if (!memAccess.empty()) {
          outFile << "\t" << memAccess << "\n";
        }
      }

      bbCounter++;
    }

    outFile.close();
    return PreservedAnalyses::all();
  }
};
}

extern "C" LLVM_ATTRIBUTE_WEAK ::llvm::PassPluginLibraryInfo llvmGetPassPluginInfo() {
  return {LLVM_PLUGIN_API_VERSION, "my_getMeminfo", LLVM_VERSION_STRING,
          [](PassBuilder &PB) {
            PB.registerPipelineParsingCallback(
                [](StringRef Name, FunctionPassManager &FPM,
                   ArrayRef<PassBuilder::PipelineElement>) {
                  if (Name == "my_getMeminfo") {
                    FPM.addPass(MyGetMeminfo());
                    return true;
                  }
                  return false;
                });
          }};
}
