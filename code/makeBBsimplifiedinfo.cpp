#include <iostream>
#include <fstream>
#include <sstream>
#include <string>
#include <vector>
#include <map>

#include <cassert>

#include <algorithm>

using namespace std;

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

string convertOpcode(string str) {
	string opcodeIn[26] = {"fmuladd", "fsub", "fmul", "fdiv", "frem", "fadd", "muladd", "sub", "mul", "div", "rem", "shl", "shr", "and", "xor", "or", "add", "exp", "log", "sqrt", "powr", "cos", "sin", "tan", "barrier", "cmp"};
	string opcodeOut[26] = {"fmad", "fsub", "fmul", "fdiv", "frem", "fadd", "mad", "sub", "mul", "div", "rem", "shl", "shr", "and", "xor", "or", "add", "exp", "log", "sqrt", "sqr", "cos", "sin", "tan", "barrier", "cmp"};
	
	string oper = "";
	
	for(int i = 0; i < sizeof(opcodeIn)/sizeof(opcodeIn[0]); i++) {
		if(str.find(opcodeIn[i]) != string::npos) {
			oper = opcodeOut[i];
			break;
		}
	}
	
	return oper;
}

string convertType(string str) {
	string type, vecNum;

	if(str.find("<") != string::npos && str.find(">") != string::npos) {
		vecNum = str.substr(0, str.find_first_of(' '));
		vecNum = vecNum.substr(vecNum.find_first_of("<") + 1, vecNum.length());
	}
	else {
		vecNum = "1";
	}
	
	if(str.find("float") != string::npos) {
		type = "float";
	}
	else if(str.find("double") != string::npos) {
		type = "double";
	}
	else {
		if(vecNum == "1") {
			if(str.find("i") == 0) {			
				type = "int";
			}
			else {
				return string();
			}
		}
		else {
			if(str.find("x i") != string::npos) {
				type = "int";
			}
			else {
				return string();
			}
		}
	}
	
	return (type + "\tvec" + vecNum);
}

int main(int argc, char **argv)
{
	string BBRevisedinfoFullPath = argv[1];
	
	if(BBRevisedinfoFullPath.find(".BBRevisedinfo") == string::npos) {
		cout << "Error: invalid BBRevisedinfo file type, first file is .BBRevisedinfo file!" << endl;
		return -1;
	}
	
	ifstream bbrevised_in(BBRevisedinfoFullPath);
	if(!bbrevised_in.is_open()) {
		cout << "Error: opening file " << BBRevisedinfoFullPath << endl;
		return -1;
	}
	
	string conditionNum;
	string suffix = BBRevisedinfoFullPath.substr(BBRevisedinfoFullPath.find_last_of(".") + 1);
	if(suffix.find("_") == string::npos) {
		conditionNum = "";
	}
	else {
		conditionNum = suffix.substr(suffix.find("_") + 1);
	}
	
	string OutFullPath = BBRevisedinfoFullPath.substr(0, BBRevisedinfoFullPath.find(".BBRevisedinfo")) + ".BBSimplifiedinfo";
	if(!conditionNum.empty()) {
		OutFullPath = OutFullPath + "_" + conditionNum;
	}
	
	ofstream paths_out(OutFullPath, ofstream::out | ofstream::trunc);	
	
	string bbrevised_src;
	while(getline(bbrevised_in, bbrevised_src)) {
		switch(getLineType(bbrevised_src)) {
			case 0:
			case 2:
			case 3: {
				paths_out << bbrevised_src << endl;
			} break;
			case 1: {
				bbrevised_src.erase(0, 1);
				
				vector<string> tokens;
				string token;
				istringstream tokenStream(bbrevised_src);
				while (getline(tokenStream, token, '\t')) {
					tokens.push_back(token);
				}
				
				if (tokens.size() < 3) {
					cout << "Warning: invalid instruction format: " << bbrevised_src << endl;
					paths_out << "\t" << bbrevised_src << endl;
					break;
				}
				
				string instID = tokens[0];
				string depIDs = tokens[1];
				string opCode = tokens[2];
				
				if(opCode == "load" || opCode == "store") {
					paths_out << "\t" << bbrevised_src << endl;
				}
				else {
					string opType = tokens.size() > 3 ? tokens[3] : "";
					
					string convertedOpcode = convertOpcode(opCode);
					
					if(!convertedOpcode.empty()) {
						if(convertedOpcode == "barrier") {
							paths_out << "\t" << instID << "\t" << depIDs << "\t" << convertedOpcode;
							if (!opType.empty()) {
								paths_out << "\t" << opType;
							}
							paths_out << endl;
						}
						else {
							string convertedType = convertType(opType);
							if (!convertedType.empty()) {
								paths_out << "\t" << instID << "\t" << depIDs << "\t" << convertedOpcode << "\t" << convertedType << endl;
							}
						}
					}
				}
			} break;
			default: 
				cout << "Error: unknown line type: " << bbrevised_src << endl;
				return -2;
		}
	}
	
	bbrevised_in.close();
	paths_out.close();
	cout << "Successfully generated: " << OutFullPath << endl;
	return 0;
}
