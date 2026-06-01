#include "llvm/IR/Function.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/BasicBlock.h"
#include "llvm/IR/Instructions.h"
#include "llvm/Pass.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/IR/Dominators.h"
#include "llvm/Analysis/PostDominators.h"

#include <algorithm>
#include <fstream>
#include <set>
#include <string>
#include <sys/stat.h>
#include <unistd.h>
#include <vector>
#include <unordered_map>

using namespace llvm;

namespace {
struct MyGetBackboneinfo : public PassInfoMixin<MyGetBackboneinfo> {
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &FAM) {

    std::string inputPath = F.getParent()->getSourceFileName();
    size_t lastSlashPos = inputPath.find_last_of('/');
    std::string folderPath = (lastSlashPos == std::string::npos)
                               ? "."
                               : inputPath.substr(0, lastSlashPos);

    std::string folderName = folderPath + "/" + F.getName().str();

    struct stat sb;
    if (stat(folderName.c_str(), &sb) != 0 || !S_ISDIR(sb.st_mode)) {
      if (mkdir(folderName.c_str(), 0755) == -1) {
        errs() << "Error: Could not create directory " << folderName << "\n";
        return PreservedAnalyses::none();
      }
    }

    std::string fileName = folderName + "/" + F.getName().str() + ".Backboneinfo";
    std::ofstream outFile(fileName, std::ios::out | std::ios::trunc);
    if (!outFile.is_open()) {
      errs() << "Error: Could not open file " << fileName << "\n";
      return PreservedAnalyses::none();
    }

    DominatorTree &DT  = FAM.getResult<DominatorTreeAnalysis>(F);
    PostDominatorTree &PDT = FAM.getResult<PostDominatorTreeAnalysis>(F);

    std::unordered_map<const BasicBlock*, std::string> BBNameMap;
    {
      int idx = 0;
      for (auto &BB : F) {
        std::string name = BB.getName().str();
        if (name.empty()) {
          name = ("bb_" + std::to_string(idx));
        }
        BBNameMap[&BB] = std::move(name);
        ++idx;
      }
    }

    auto getName = [&](const BasicBlock *BB) -> const std::string& {
      return BBNameMap.at(BB);
    };

    std::vector<const BasicBlock*> ExitBlocks;
    for (auto &BB : F) {
      const Instruction *TI = BB.getTerminator();
      if (isa<ReturnInst>(TI) || isa<UnreachableInst>(TI)) {
        ExitBlocks.push_back(&BB);
      }
    }
    const bool HasExits = !ExitBlocks.empty();

    std::vector<std::string> backboneNodes;
    auto addBackboneNode = [&](const std::string &name) {
      if (std::find(backboneNodes.begin(), backboneNodes.end(), name) == backboneNodes.end())
        backboneNodes.push_back(name);
    };

    BasicBlock &EntryBlock = F.getEntryBlock();
    addBackboneNode(getName(&EntryBlock));

    for (auto &BB : F) {
      if (&BB == &EntryBlock) continue;

      bool domByEntry = DT.dominates(&EntryBlock, &BB);
      bool postDomAllExits = true;
      if (HasExits) {
        for (auto *EB : ExitBlocks) {
          if (!PDT.dominates(&BB, EB)) {
            postDomAllExits = false;
            break;
          }
        }
      }
      if (domByEntry && (!HasExits || postDomAllExits)) {
        addBackboneNode(getName(&BB));
      }
    }

    for (auto *EB : ExitBlocks) {
      addBackboneNode(getName(EB));
    }

    for (size_t i = 0; i < backboneNodes.size(); ++i) {
      if (i) outFile << '\t';
      outFile << backboneNodes[i];
    }
    outFile << '\n';
    outFile.close();

    return PreservedAnalyses::all();
  }
};
}

extern "C" LLVM_ATTRIBUTE_WEAK ::llvm::PassPluginLibraryInfo llvmGetPassPluginInfo() {
  return {LLVM_PLUGIN_API_VERSION, "my_getBackboneinfo", LLVM_VERSION_STRING,
          [](PassBuilder &PB) {
            PB.registerPipelineParsingCallback(
                [](StringRef Name, FunctionPassManager &FPM,
                   ArrayRef<PassBuilder::PipelineElement>) {
                  if (Name == "my_getBackboneinfo") {
                    FPM.addPass(MyGetBackboneinfo());
                    return true;
                  }
                  return false;
                });
          }};
}
