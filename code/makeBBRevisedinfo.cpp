#include <iostream>
#include <fstream>
#include <sstream>
#include <string>
#include <vector>
#include <map>

#include <cassert>

#include <algorithm>

using namespace std;

struct BasicBlock {
	string name;
	vector<string> instVec;
	bool isLoop;
	int loopDepth;
	int currLoopCount;
	vector<string> predLoopBBVec;	
};

struct memInstLabel {
	string instType;
	string label;
};

int getLineType(string lineStr) {
	string loopCountBegin = "\t\t\t";
	string loopDepthBegin = "\t\t";
	string instBegin = "\t";
	
	if(lineStr.compare(0, loopCountBegin.length(), loopCountBegin) == 0) {
		return 3;
	}
	else if(lineStr.compare(0, loopDepthBegin.length(), loopDepthBegin) == 0) {
		return 2;
	}
	else if(lineStr.compare(0, instBegin.length(), instBegin) == 0) {
		return 1;
	}
	else {
		return 0;
	}
}

bool isReservedCall(string instString) {
    string erasedFuncName[7] = {
        "get_local_id", "get_global_id", "get_group_id", "get_local_size",
        "get_global_size", "llvm.lifetime.start", "llvm.lifetime.end"
    };
    
    string funcName = instString.substr(instString.find_first_of("\t") + 1, instString.length());
    funcName = funcName.substr(0, funcName.find_first_of("("));
    
    for(int i = 0; i < sizeof(erasedFuncName)/sizeof(erasedFuncName[0]); ++i) {
        if(funcName.find(erasedFuncName[i]) != string::npos) {
            return false; 
        }
    }
    
    return true; 
}

bool isNumber(string s) {
    return !s.empty() && find_if(s.begin(), s.end(), [](char c) { return !isdigit(c); }) == s.end();
}

int main(int argc, char **argv) {

	string BBFullPath = argv[1];
	string MEMFullPath = argv[2];
	string SUPFullPath = argv[3];
	
	if(BBFullPath.find(".BBinfo") == string::npos) {
		cout << "Error invalid BB file type, first file is .BBinfo file!" << endl;
		return -1;
	}
	
	if(MEMFullPath.find(".Meminfo") == string::npos) {
		cout << "Error invalid Meminfo file type, second file is .Meminfo file!" << endl;
		return -1;
	}
	
	if(SUPFullPath.find(".SUPinfo") == string::npos) {
		cout << "Error invalid SUP file type, third file is .SUPinfo file!" << endl;
		return -1;
	}
	
	if(BBFullPath.substr(0, BBFullPath.find(".BBinfo")) != SUPFullPath.substr(0, SUPFullPath.find(".SUPinfo"))) {
		cout << "Input files are not matched!" << endl;
		return -1;
	}
	
	if(BBFullPath.substr(0, BBFullPath.find(".BBinfo")) != MEMFullPath.substr(0, MEMFullPath.find(".Meminfo"))) {
		cout << "Input files are not matched!" << endl;
		return -1;
	}
	
	ifstream mem_in(MEMFullPath);
	if(!mem_in.is_open()) {
		cout << "Error opening file " << MEMFullPath << endl;
		return -1;
	}	
	
	map<string, vector<struct memInstLabel> > memLabelMap;
	
	string mem_src;
	vector<struct memInstLabel> tmpLabelVec;
	string tmpMemBBName;
	while(getline(mem_in, mem_src)) {
		switch(getLineType(mem_src)) {
			case 0: {  
				if(tmpMemBBName != "") {
					memLabelMap.insert(map<string, vector<struct memInstLabel> >::value_type(tmpMemBBName, tmpLabelVec));				
					tmpLabelVec.clear();
					tmpMemBBName = mem_src;
				}
				else {
					tmpMemBBName = mem_src;
				}
			} break;
			case 1: {  
				mem_src.erase(0, 1); 
				size_t firstTab = mem_src.find("\t");
				if(firstTab == string::npos) {
					cout << "Error: invalid Meminfo format: " << mem_src << endl;
					return -1;
				}
				string instType = mem_src.substr(0, firstTab);
				string label = mem_src.substr(firstTab + 1);
				memInstLabel mil = { instType, label };
				tmpLabelVec.push_back(mil);
			} break;
			default: return -4;
		}
	}
	
	if(tmpMemBBName != "") {
		memLabelMap.insert(map<string, vector<struct memInstLabel> >::value_type(tmpMemBBName, tmpLabelVec));
	}
	mem_in.close();
	
	ifstream sup_in(SUPFullPath);
	if(!sup_in.is_open()) {
		cout << "Error opening file " << SUPFullPath << endl;
		return -1;
	}	
	
	map<string, int> loopCountMap;
	
	string sup_src;
	while(getline(sup_in, sup_src)) {
		size_t tabPos = sup_src.find("\t");
		if(tabPos == string::npos) {
			cout << "Error: invalid SUPinfo format: " << sup_src << endl;
			continue;
		}
		string loopVarStr = sup_src.substr(0, tabPos);
		string loopCountStr = sup_src.substr(tabPos + 1);
		if(loopCountStr.empty()) {
			cout << "Error: missing loop count in SUPinfo: " << sup_src << endl;
			continue;
		}
		int loopVar = atoi(loopCountStr.c_str());
		loopCountMap.insert(pair<string, int>(loopVarStr, loopVar));
	}
	sup_in.close();
	
	ifstream bb_in(BBFullPath);
	if(!bb_in.is_open()) {
		cout << "Error opening file " << BBFullPath << endl;
		return -1;
	}
	
	vector<struct BasicBlock> BBVec;
	bool nextIsCount = false;		
	string tmpBBName = "";
	vector<string> tmpInstVec;
	bool tmpIsLoop = false;
	int tmpLoopDepth = 0;
	int tmpLoopCount = 1;
	int tmpBBMemInstCount = 0;
	vector<string> tmpPredLoopBBVec;
	
	string bb_src;
	while(getline(bb_in, bb_src)) {
		switch(getLineType(bb_src)) {
			case 0: { 
				if(!tmpBBName.empty()) {
					struct BasicBlock currBB = { tmpBBName, tmpInstVec, tmpIsLoop, tmpLoopDepth, tmpLoopCount, tmpPredLoopBBVec };
					BBVec.push_back(currBB);
					
					tmpBBName = "";
					tmpInstVec.clear();
					tmpIsLoop = false;
					tmpLoopDepth = 0;
					tmpLoopCount = 1;
					tmpBBMemInstCount = 0;
					tmpPredLoopBBVec.clear();
				}
				tmpBBName = bb_src;
			} break;
			case 1: { 
				bb_src.erase(0, 1);
				
				vector<string> tokens;
				string token;
				istringstream tokenStream(bb_src);
				while (getline(tokenStream, token, '\t')) {
					tokens.push_back(token);
				}
				
				if (tokens.size() < 3) {
					cout << "Error: invalid instruction format: " << bb_src << endl;
					continue;
				}
				
				string instID = tokens[0];
				string depIDs = tokens[1];
				
				string origInstStr = tokens[2];
				for (int i = 3; i < tokens.size(); i++) {
					origInstStr += "\t" + tokens[i];
				}
				
				string instType = tokens.size() > 2 ? tokens[2] : "";
				
				if (instType == "call") {
					if (isReservedCall(origInstStr)) {
						size_t funcStart = origInstStr.find('\t') + 1;
						string funcPart = origInstStr.substr(funcStart);
						size_t parenPos = funcPart.find('(');
						
						string funcName = funcPart.substr(0, parenPos);
						string argTypes = funcPart.substr(parenPos + 1);
						if (!argTypes.empty() && argTypes.back() == ')') {
							argTypes.pop_back();
						}
						
						string newInstStr = "call\t" + funcName + "\t" + argTypes;
						string newLine = instID + "\t" + depIDs + "\t" + newInstStr;
						tmpInstVec.push_back(newLine);
					}
				}
				else if (instType == "load" || instType == "store") {
					map<string, vector<struct memInstLabel> >::iterator miter = memLabelMap.find(tmpBBName);
					if (miter == memLabelMap.end()) {
						cout << "Error cannot find " << tmpBBName << " in the label map!" << endl;
						return -5;
					} else {
						if (tmpBBMemInstCount >= miter->second.size()) {
							cout << "Error current memInst index out of range:" << tmpBBMemInstCount << endl;
							return -6;
						} else {
							if (miter->second[tmpBBMemInstCount].instType == instType) {
								string newInstStr = origInstStr + "\t" + miter->second[tmpBBMemInstCount].label;
								string newLine = instID + "\t" + depIDs + "\t" + newInstStr;
								tmpInstVec.push_back(newLine);
								tmpBBMemInstCount++;
							} else {
								cout << "Error instType does not match:(" << instType << ")(" << miter->second[tmpBBMemInstCount].instType << ")" << endl;
								return -7;
							}
						}
					}
				}
				else {
					string newLine = instID + "\t" + depIDs + "\t" + origInstStr;
					tmpInstVec.push_back(newLine);
				}
			} break;
			case 2: { 
				nextIsCount = true;
				tmpIsLoop = true;
				bb_src.erase(0, 2);
				if (bb_src.find("\t") == string::npos) {
					tmpLoopDepth = atoi(bb_src.c_str());
				}
				else {
					size_t pos = bb_src.find("\t");
					tmpLoopDepth = atoi(bb_src.substr(0, pos).c_str());
					string predBBinfo = bb_src.substr(pos + 1);
					stringstream ss(predBBinfo);
					string item;
					while (getline(ss, item, '\t')) {
						tmpPredLoopBBVec.push_back(item);
					}
					assert(tmpPredLoopBBVec.size() == tmpLoopDepth - 1);
				}
			} break;
			case 3: { 
				assert(nextIsCount == true);
				nextIsCount = false;
				bb_src.erase(0, 3);
				
				if (isNumber(bb_src)) {
					tmpLoopCount *= atoi(bb_src.c_str());
				}
				else {
					map<string, int>::iterator loopIter = loopCountMap.find(bb_src);
					if (loopIter == loopCountMap.end()) {
						cout << "Cannot find matched loop count in .SUPinfo file: " << bb_src << endl;
						return -2;
					}
					else {
						tmpLoopCount = loopIter->second;
					}
				}
			} break;
			default: 
				cout << "Error: unknown line type: " << bb_src << endl;
				return -3;
		}
	}
	bb_in.close();
	
	if (!tmpBBName.empty()) {
		struct BasicBlock currBB = { tmpBBName, tmpInstVec, tmpIsLoop, tmpLoopDepth, tmpLoopCount, tmpPredLoopBBVec };
		BBVec.push_back(currBB);
	}
	
	string conditionNum;
	string suffix = SUPFullPath.substr(SUPFullPath.find_last_of(".") + 1);
	if (suffix.find("_") == string::npos) {
		conditionNum = "";
	}
	else {
		conditionNum = suffix.substr(suffix.find("_") + 1);
	}
	
	string OutFullPath = BBFullPath.substr(0, BBFullPath.find(".BBinfo")) + ".BBRevisedinfo";
	if (!conditionNum.empty()) {
		OutFullPath = OutFullPath + "_" + conditionNum;
	}
	
	ofstream paths_out(OutFullPath, ofstream::out | ofstream::trunc);	
	
	for (vector<struct BasicBlock>::iterator BBVecIt = BBVec.begin(); BBVecIt != BBVec.end(); ++BBVecIt) {
		paths_out << BBVecIt->name << endl;
		if (BBVecIt->currLoopCount >= 1) {
			for (vector<string>::iterator instVecIt = BBVecIt->instVec.begin(); instVecIt != BBVecIt->instVec.end(); ++instVecIt) {
				paths_out << "\t" << *instVecIt << endl;
			}
			if (BBVecIt->isLoop) {
				paths_out << "\t\t" << BBVecIt->loopDepth;
				if (BBVecIt->loopDepth > 1) {
					for (vector<string>::iterator predIt = BBVecIt->predLoopBBVec.begin(); predIt != BBVecIt->predLoopBBVec.end(); ++predIt) {
						paths_out << "\t" << *predIt;
					}
				}
				paths_out << endl;
				paths_out << "\t\t\t" << BBVecIt->currLoopCount << endl;
			}
		}
		else if (BBVecIt->currLoopCount < 0) {
			cout << "Error: loop count is negative!" << endl;
			return -5;
		}
	}
	
	paths_out.close();
	cout << "Successfully generated: " << OutFullPath << endl;
	return 0;
}
