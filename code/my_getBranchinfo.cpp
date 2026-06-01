#include "llvm/IR/Function.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/BasicBlock.h"
#include "llvm/Pass.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/IR/Dominators.h"
#include "llvm/Analysis/CFG.h"
#include <fstream>
#include <set>
#include <string>
#include <sys/stat.h>
#include <unistd.h>


using namespace llvm;

namespace {
struct MyGetBranchinfo : public PassInfoMixin<MyGetBranchinfo> {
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

    std::string fileName = folderName + "/" + F.getName().str() + ".Branchinfo";

    std::ofstream outFile(fileName, std::ios::out);
    if (!outFile.is_open()) {
      errs() << "Error: Could not open file " << fileName << "\n";
      return PreservedAnalyses::none();
    }









    DominatorTree &DT = FAM.getResult<DominatorTreeAnalysis>(F);

    std::set<std::string> unreachableNodes;

    for (auto &BB : F) {
      if (pred_empty(&BB) && &BB != &F.getEntryBlock()) {
        std::string BBName = BB.getName().str();
        if (BBName.empty()) {
          BBName = "unnamed_" + std::to_string(reinterpret_cast<uintptr_t>(&BB));
        }
        unreachableNodes.insert(BBName);
        continue;
      }

      if (!DT.isReachableFromEntry(&BB)) {
        std::string BBName = BB.getName().str();
        if (BBName.empty()) {
          BBName = "unnamed_" + std::to_string(reinterpret_cast<uintptr_t>(&BB));
        }
        unreachableNodes.insert(BBName);
      }
    }

    for (auto it = unreachableNodes.begin(); it != unreachableNodes.end(); ++it) {
      if (it != unreachableNodes.begin()) {
        outFile << "\t";
      }
      outFile << *it;
    }
    outFile << "\n";

    outFile.close();
    return PreservedAnalyses::all();
  }
};
}

extern "C" LLVM_ATTRIBUTE_WEAK ::llvm::PassPluginLibraryInfo llvmGetPassPluginInfo() {
  return {LLVM_PLUGIN_API_VERSION, "my_getBranchinfo", LLVM_VERSION_STRING,
          [](PassBuilder &PB) {
            PB.registerPipelineParsingCallback(
                [](StringRef Name, FunctionPassManager &FPM,
                   ArrayRef<PassBuilder::PipelineElement>) {
                  if (Name == "my_getBranchinfo") {
                    FPM.addPass(MyGetBranchinfo());
                    return true;
                  }
                  return false;
                });
          }};
}
