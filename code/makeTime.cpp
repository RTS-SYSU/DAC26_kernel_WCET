

#include <iostream>
#include <fstream>
#include <sstream>
#include <string>
#include <map>
#include <set>
#include <vector>

#include <cassert>
#include <cmath>

#include <algorithm> // std::find_if

#include <stdexcept>
#include <deque>
#include <tuple>
#include <iomanip>
#include <chrono> 

#include <climits>



#define __HPCAET__


using namespace std;







struct PipeElement {
	string type;		
	double cycle;		
};

int getNumTabsInHeadStr(string lineStr) {
	string s = lineStr;
	int count = 0;
	
	if(s.empty()) {
		return 0;
	}
	
	while(!s.empty() && s.find("\t") == 0) {
		count++;
		s.erase(0, 1);
	}
	
	return count;
}

int flooring(int x, int y) {
	if(x % y == 0) {
		return x;
	}
	else {
		return (x / y) * y;
	}
}

int ceiling(int x, int y) {
	if(x % y == 0) {
		return x;
	}
	else {
		return ((x / y) + 1) * y;
	}
}



void mergePipeVec(vector<PipeElement> *pv) {

	
	vector<PipeElement> mergedVec;
	string lastType = (*pv)[0].type;
	double tmpCycle = (*pv)[0].cycle;
	for(int i = 1; i < pv->size(); ++i) {
		if((*pv)[i].type == lastType) {
			if(lastType == "fpu" || lastType == "sfu" || lastType == "barrier" || lastType == "gm") {
				tmpCycle += (*pv)[i].cycle;
			}
			else {
				PipeElement tmpPE = { lastType, tmpCycle };
				mergedVec.push_back(tmpPE);
				lastType = (*pv)[i].type;
				tmpCycle = (*pv)[i].cycle;
			}
		}
		else {
			PipeElement tmpPE = { lastType, tmpCycle };
			mergedVec.push_back(tmpPE);
			lastType = (*pv)[i].type;
			tmpCycle = (*pv)[i].cycle;
		}
	}
	
	PipeElement tmpPE = { lastType, tmpCycle };
	mergedVec.push_back(tmpPE);
	

	
	pv->clear();
	for(int i = 0; i < mergedVec.size(); ++i) {
		pv->push_back(mergedVec[i]);
	}
}

bool isNumber(string s)
{
    return !s.empty() && find_if(s.begin(), s.end(), [](char c) { return !isdigit(c); }) == s.end();
}


int getCompIndex(string opCode, string dataType) {
	if(dataType.find("int") == 0) {
		if(opCode == "add") {
			return 0;
		}
		else if(opCode == "sub") {
			return 2;
		}
		else if(opCode == "mul") {
			return 4;
		}
		else if(opCode == "div") {
			return 6;
		}
		else if(opCode == "rem") {
			return 8;
		}
		else if(opCode == "mad") {
			return 10;
		}
		else if(opCode == "shl") {
			return 12;
		}
		else if(opCode == "shr") {
			return 14;
		}
		else if((opCode == "and") || (opCode == "or") || (opCode == "xor") || (opCode == "cmp")) {
			return 0;
		}
		else {
			return -1;
		}
	}
	else if(dataType == "float") {
		if(opCode == "fadd") {
			return 17;
		}
		else if(opCode == "fsub") {
			return 19;
		}
		else if(opCode == "fmul") {
			return 21;
		}
		else if(opCode == "fdiv") {
			return 23;
		}
		else if(opCode == "fmad") {
			return 25;
		}
		else if(opCode == "sin") {
			return 27;
		}
		else if(opCode == "cos") {
			return 29;
		}
		else if(opCode == "tan") {
			return 31;
		}
		else if(opCode == "exp") {
			return 33;
		}
		else if(opCode == "log") {
			return 35;
		}
		else if(opCode == "sqr") {
			return 37;
		}
		else if(opCode == "sqrt") {
			return 39;
		}
		else if((opCode == "and") || (opCode == "or") || (opCode == "xor") || (opCode == "cmp")) {
			return 17;
		}
		else {
			return -2;
		}
	}
	else if(dataType == "double") {
		if(opCode == "fadd") {
			return 16;
		}
		else if(opCode == "fsub") {
			return 18;
		}
		else if(opCode == "fmul") {
			return 20;
		}
		else if(opCode == "fdiv") {
			return 22;
		}
		else if(opCode == "fmad") {
			return 24;
		}
		else if(opCode == "sin") {
			return 26;
		}
		else if(opCode == "cos") {
			return 28;
		}
		else if(opCode == "tan") {
			return 30;
		}
		else if(opCode == "exp") {
			return 32;
		}
		else if(opCode == "log") {
			return 34;
		}
		else if(opCode == "sqr") {
			return 36;
		}
		else if(opCode == "sqrt") {
			return 38;
		}
		else if((opCode == "and") || (opCode == "or") || (opCode == "xor") || (opCode == "cmp")) {
			return 16;
		}
		else {
			return -3;
		}
	}
	else {
		cout << "Error getCompIndex #1" << endl;
		return -4;
	}
}




int processInst(string instStr, double *compArray, double *memArray, vector<PipeElement> *pv, size_t localSize) {
	
	PipeElement pe = { "", 0.0 };
	


	if(instStr.find("barrier") == 0) {
		pe.type = "barrier";
		string type = instStr.substr(instStr.find_last_of(" ") + 1, instStr.length());
		if(type == "1") {
			pe.cycle = 1;
			pv->push_back(pe);
			return 0;
		}
		else if(type == "2") {
			pe.cycle = 10;
			pv->push_back(pe);
			return 0;
		}
		else {
			cout << "[processInst]Error processing barrier: " << instStr << endl;
			return -1;
		}
	}



	else if(instStr.find("load") == 0 || instStr.find("store") == 0) {
		string memType = instStr.substr(instStr.find_last_of("\t") + 1, instStr.length());
		string addrSpace = instStr.substr(0, instStr.find_last_of("\t"));
		addrSpace = addrSpace.substr(addrSpace.find_last_of("\t") + 1, addrSpace.length());
		
		if(addrSpace == "1") {//global memory
			pe.type = "gm";
			if(memType == "s") {// streaming memory access
				pe.cycle = 0;
				pv->push_back(pe);
				return 0;
			}
			else if(memType == "ns") {// non-streaming memory access
				pe.cycle = 1;
				pv->push_back(pe);
				return 0;
			}
			else {
				cout << "[processInst]Error processing memory memType: " << instStr << endl;
				return -1;
			}
		}
		else if(addrSpace == "3") {//local memory
			pe.type = "lm";
			if(memType == "s") {// streaming memory access
				pe.cycle = 0;
				pv->push_back(pe);
				return 0;
			}
			else if(memType == "ns") {// non-streaming memory access
				pe.cycle = 1;
				pv->push_back(pe);
				return 0;
			}
			else {
				cout << "[processInst]Error processing memory memType: " << instStr << endl;
				return -1;
			}
		}
		else if(addrSpace == "4") {//constant memory
			pe.type = "cm";
			if(memType == "s") {// streaming memory access
				pe.cycle = 0;
				pv->push_back(pe);
				return 0;
			}
			else if(memType == "ns") {// non-streaming memory access
				pe.cycle = 1;
				pv->push_back(pe);
				return 0;
			}
			else {
				cout << "[processInst]Error processing memory memType: " << instStr << endl;
				return -1;
			}
		}
		else if(addrSpace == "0") {//private memory
				return 0;
		}
		else {
			cout << "[processInst]Error processing memory addrSpace: " << instStr << endl;
			return -1;
		}
	}


	else {
		string opCode = instStr.substr(0, instStr.find("\t"));
		string dataType = instStr.substr(instStr.find("\t") + 1, instStr.length());
		dataType = dataType.substr(0, dataType.find("\t"));
		
		int compArrayIndex = getCompIndex(opCode, dataType);
		if(compArrayIndex >= 0) {
			pe.cycle = compArray[compArrayIndex];
			
			if(compArrayIndex >= 26 && compArrayIndex <= 39) {
				pe.type = "sfu";
			}
			else {
				pe.type = "fpu";
			}
			pv->push_back(pe);
			return 0;
		}
		else {
			cout << "[processInst]Error processing compArrayIndex: " << instStr << endl;
			return -1;
		}
	}
}



struct occupiedItem {
	double startTimePoint;
	double endTimePoint;
	int occupiedID;
};


class ResourceALU {
	vector<occupiedItem> occupiedTable;
	
public:
	ResourceALU();
	bool checkOccupied(double d, double *waitCycle);	
 	int addOccupiedItem(struct occupiedItem oItem);		
	void printOccupiedTable();							
	void reset();										
};

ResourceALU::ResourceALU() {
}

bool ResourceALU::checkOccupied(double d, double *waitCycle) {
	if(this->occupiedTable.empty()) {
		*waitCycle = 0;
		return false;
	}
	else {
		double endP = this->occupiedTable[this->occupiedTable.size() - 1].endTimePoint;
		if(d < endP && fabs(d - endP) > 1.0e-4) {
			*waitCycle = endP - d;
			return true;
		}
		else {
			*waitCycle = 0;
			return false;
		}
	}
}

int ResourceALU::addOccupiedItem(struct occupiedItem oItem) {
	this->occupiedTable.push_back(oItem);
	return 0;
}

void ResourceALU::printOccupiedTable() {
	for(int i = 0; i < this->occupiedTable.size(); ++i) {
		cout << "ID " << this->occupiedTable[i].occupiedID << ": " << this->occupiedTable[i].startTimePoint << "--->" << this->occupiedTable[i].endTimePoint << endl;
	}
}

void ResourceALU::reset() {
	this->occupiedTable.clear();
}



class ResourceMEM {
	double delay;
	
	double streamingPreLatency;
	double streamingPostLatency;
	
	double nonStreamingPreLatency;
	double nonStreamingPostLatency;
	
	vector<occupiedItem> occupiedTable;		

public:	
	ResourceMEM(double delay, double sPreLatency, double sPostLatency, double nsPreLatency, double nsPostLatency);
	
	double getDelay();
	double getStreamingPreLatency();
	double getStreamingPostLatency();
	double getNonStreamingPreLatency();
	double getNonStreamingPostLatency();
	
	bool checkOccupied(double d, double *waitCycle);
	int addOccupiedItem(struct occupiedItem oItem);
	void printOccupiedTable();
	void reset();
};

ResourceMEM::ResourceMEM(double delay, double sPreLatency, double sPostLatency, double nsPreLatency, double nsPostLatency) {
	this->delay = delay;
	this->streamingPreLatency = sPreLatency;
	this->streamingPostLatency = sPostLatency;
	this->nonStreamingPreLatency = nsPreLatency;
	this->nonStreamingPostLatency = nsPostLatency;
}

double ResourceMEM::getDelay() {
	return this->delay;
}

double ResourceMEM::getStreamingPreLatency() {
	return this->streamingPreLatency;
}

double ResourceMEM::getStreamingPostLatency() {
	return this->streamingPostLatency;
}

double ResourceMEM::getNonStreamingPreLatency() {
	return this->nonStreamingPreLatency;
}

double ResourceMEM::getNonStreamingPostLatency() {
	return this->nonStreamingPostLatency;
}

bool ResourceMEM::checkOccupied(double d, double *waitCycle) {
	if(this->occupiedTable.empty()) {
		*waitCycle = 0;
		return false;
	}
	else {
		double endP = this->occupiedTable[this->occupiedTable.size() - 1].endTimePoint;
		if(d < endP && fabs(d - endP) > 1.0e-4) {
			*waitCycle = endP - d;
			return true;
		}
		else {
			*waitCycle = 0;
			return false;
		}
	}
}

int ResourceMEM::addOccupiedItem(struct occupiedItem oItem) {
	this->occupiedTable.push_back(oItem);
	return 0;
}

void ResourceMEM::printOccupiedTable() {
	for(int i = 0; i < this->occupiedTable.size(); ++i) {
		cout << "ID " << this->occupiedTable[i].occupiedID << ": " << this->occupiedTable[i].startTimePoint << "--->" << this->occupiedTable[i].endTimePoint << endl;
	}
}

void ResourceMEM::reset() {
	this->occupiedTable.clear();
}


struct Warp {
	int id;
	int currProcessPipeIndex;	
	int currProcessWarpIndex;	
	
	bool isBarrierBlocked;		
	bool isBarrierHit;
	double barrierRemainCycle;		
	
	double fpuBlockRemainCycle;		
	double fpuConsumeRemainCycle;	
	
	double sfuBlockRemainCycle;
	double sfuConsumeRemainCycle;
	
	double memBlockRemainCycle;
	double memConsumeRemainCycle;
	
	double memPreRemainCycle;
	double memPostRemainCycle;
	
	bool isFinished;
};


struct WarpsSMM {
	int id;
	bool isAllocated;
	int allocActiveWarpId;
};

void printfWarpStatus(Warp *w) {
	cout << endl;
	cout << "id:" << w->id << endl;
	cout << "currProcessPipeIndex:" << w->currProcessPipeIndex << endl;
	cout << "currProcessWarpIndex:" << w->currProcessWarpIndex << endl;
	cout << "isBarrierBlocked:" << w->isBarrierBlocked << endl;
	cout << "isBarrierHit:" << w->isBarrierHit << endl;
	cout << "barrierRemainCycle:" << w->barrierRemainCycle << endl;
	cout << "fpuBlockRemainCycle:" << w->fpuBlockRemainCycle << endl;
	cout << "fpuConsumeRemainCycle:" << w->fpuConsumeRemainCycle << endl;
	cout << "sfuBlockRemainCycle:" << w->sfuBlockRemainCycle << endl;
	cout << "sfuConsumeRemainCycle:" << w->sfuConsumeRemainCycle << endl;
	cout << "memBlockRemainCycle:" << w->memBlockRemainCycle << endl;
	cout << "memConsumeRemainCycle:" << w->memConsumeRemainCycle << endl;
	cout << "memPreRemainCycle:" << w->memPreRemainCycle << endl;
	cout << "memPostRemainCycle:" << w->memPostRemainCycle << endl;
	cout << "isFinished:" << w->isFinished << endl;
}

void clearWarpsSMMAllocated(int index, Warp *w, vector<WarpsSMM> *wsv) {
	w->currProcessWarpIndex = -1;
	
	(*wsv)[index].isAllocated = false;
	(*wsv)[index].allocActiveWarpId = -1;

}

// return true if current warp needs to wait at the barrier
bool updateCurrActiveWarpBlocked(int currProcessWarpIndex, int numWarpPerWG, vector<Warp> *wv, vector<WarpsSMM> *wsv, Warp *w) {
	for(int i = (int)floor(currProcessWarpIndex / numWarpPerWG) * numWarpPerWG; i < ((int)floor(currProcessWarpIndex / numWarpPerWG) + 1) * numWarpPerWG; ++i) {
		if(!(*wsv)[i].isAllocated) {
			return true;
		}
	}
	
	int barrierBlockWarpCount = 0;
	for(int i = (int)floor(currProcessWarpIndex / numWarpPerWG) * numWarpPerWG; i < ((int)floor(currProcessWarpIndex / numWarpPerWG) + 1) * numWarpPerWG; ++i) {
		int activeWarpId = (*wsv)[i].allocActiveWarpId;
		if((*wv)[activeWarpId].isBarrierBlocked && (*wv)[activeWarpId].currProcessPipeIndex == w->currProcessPipeIndex) {
			barrierBlockWarpCount++;
		}
	}
	
	if(barrierBlockWarpCount == numWarpPerWG) {
		return false;
	}
	else {
		return true;
	}
}


int checkWarpStatus(Warp *w) {
	
	int bitFlag[8] = { 0 };
	if(fabs(w->fpuBlockRemainCycle) > 1.0e-4)	bitFlag[7] = 1;
	if(fabs(w->fpuConsumeRemainCycle) > 1.0e-4)	bitFlag[6] = 1;
	if(fabs(w->sfuBlockRemainCycle) > 1.0e-4)	bitFlag[5] = 1;
	if(fabs(w->sfuConsumeRemainCycle) > 1.0e-4)	bitFlag[4] = 1;
	if(fabs(w->memBlockRemainCycle) > 1.0e-4)	bitFlag[3] = 1;
	if(fabs(w->memConsumeRemainCycle) > 1.0e-4)	bitFlag[2] = 1;
	if(fabs(w->memPreRemainCycle) > 1.0e-4)		bitFlag[1] = 1;
	if(fabs(w->memPostRemainCycle) > 1.0e-4)	bitFlag[0] = 1;
	
	int sumFlag = 0;
	for(int i = 0; i < sizeof(bitFlag) / sizeof(bitFlag[0]); ++i) {
		sumFlag += bitFlag[i];
	}
	
	if(sumFlag != 1 && sumFlag != 0) {
		return -1;
	}
	else {
		int statusCode = 0, base = 1;
		for(int i = 0; i < sizeof(bitFlag) / sizeof(bitFlag[0]); ++i) {
			statusCode += bitFlag[i] * base;
			base *= 2;
		}
		
		return statusCode;
	}
}

void updateCycle(double *d, double *etCurrent, double *etLast) {
	if(*d <= 0) {
		cout << "*d:" << *d << " *etCurrent:" << *etCurrent << " *etLast:" << *etLast << endl;
	}
	
	assert(*d > 0);
	*d -= *etCurrent - *etLast;
}



double consumNewPipeElement(Warp *w, vector<PipeElement> *pv, double *etCurrent, double *etLast, ResourceALU *fpu, ResourceALU *sfu, ResourceMEM *lm, ResourceMEM *cm, ResourceMEM *gm, int numWarpPerWG, vector<Warp> *wv, vector<WarpsSMM> *wsv) {
	#ifdef __DEBUG__
		cout << "[consumNewPipeElement] Warp " << w->id << " w->currProcessPipeIndex:" << w->currProcessPipeIndex << " pv->size():" << pv->size() << endl;
	#endif
	

	int tmpAllocatedWarpsSMMIndex = -1;
	bool isWarpStart = false;
	if(w->currProcessPipeIndex == -1) {
		isWarpStart = true;
	}
	
	w->currProcessPipeIndex = (w->currProcessPipeIndex + 1) % pv->size();

	#ifdef __DEBUG__
		cout << "[consumNewPipeElement] Warp " << w->id << " w->currProcessPipeIndex:" << w->currProcessPipeIndex << " wsv->size():" << wsv->size() << endl;
	#endif
	
	if(w->currProcessPipeIndex == 0) {
		int allocatedWarpCount = 0;
		
		// get a new warp from WarpsSMM vector or finish
		for(int i = 0; i < wsv->size(); ++i) {
			if(!((*wsv)[i].isAllocated)) {
				(*wsv)[i].isAllocated = true;
				(*wsv)[i].allocActiveWarpId = w->id;
				w->currProcessWarpIndex = (*wsv)[i].id;
				tmpAllocatedWarpsSMMIndex = i;
	#ifdef __DEBUG__
		cout << "[consumNewPipeElement] (*wsv)[i].id:" << (*wsv)[i].id << " (*wsv)[i].allocActiveWarpId:" << (*wsv)[i].allocActiveWarpId << endl;
	#endif
				break;
			}
			else {
				allocatedWarpCount++;
			}
		}

	#ifdef __DEBUG__
		cout << "[consumNewPipeElement] allocatedWarpCount:" << allocatedWarpCount << endl;
	#endif
		

		if(allocatedWarpCount == wsv->size()) {
			// all warps in WarpsSMM vector are allocated, current warp is finished
			if(isWarpStart) {
				w->currProcessPipeIndex = -1;
			}
			else {
				w->currProcessPipeIndex = pv->size();
			}
			w->isFinished = true;
			return -10;
		}
	}
	
	#ifdef __DEBUG__
		cout << "[consumNewPipeElement] (*pv)[w->currProcessPipeIndex].type:" << (*pv)[w->currProcessPipeIndex].type << endl;
	#endif



	if((*pv)[w->currProcessPipeIndex].type == "barrier") {
		w->isBarrierBlocked = true;
		
		return 0;
	}
	else {


		if((*pv)[w->currProcessPipeIndex].type == "fpu") {
			if(fpu->checkOccupied(*etCurrent, &w->fpuBlockRemainCycle)) {
				if(isWarpStart) {
					w->currProcessPipeIndex--;
				}
				else {
					w->currProcessPipeIndex = (w->currProcessPipeIndex +  pv->size() - 1) % pv->size();	
				}
				
				if(tmpAllocatedWarpsSMMIndex > 0) {
					clearWarpsSMMAllocated(tmpAllocatedWarpsSMMIndex, w, wsv);
				}
				
				return w->fpuBlockRemainCycle;
			}
			else {
				w->fpuConsumeRemainCycle = (*pv)[w->currProcessPipeIndex].cycle;
				occupiedItem oItem = { *etCurrent, *etCurrent + w->fpuConsumeRemainCycle, w->id };
				fpu->addOccupiedItem(oItem);
				return w->fpuConsumeRemainCycle;
			}
		}
		else if((*pv)[w->currProcessPipeIndex].type == "sfu") {
			if(sfu->checkOccupied(*etCurrent, &w->sfuBlockRemainCycle)) {
				if(isWarpStart) {
					w->currProcessPipeIndex--;
				}
				else {
					w->currProcessPipeIndex = (w->currProcessPipeIndex +  pv->size() - 1) % pv->size();
				}
				
				if(tmpAllocatedWarpsSMMIndex > 0) {
					clearWarpsSMMAllocated(tmpAllocatedWarpsSMMIndex, w, wsv);
				}
				
				return w->sfuBlockRemainCycle;
			}
			else {
				w->sfuConsumeRemainCycle = (*pv)[w->currProcessPipeIndex].cycle;
				occupiedItem oItem = { *etCurrent, *etCurrent + w->sfuConsumeRemainCycle, w->id };
				sfu->addOccupiedItem(oItem);
				return w->sfuConsumeRemainCycle;
			}
		}
		else if((*pv)[w->currProcessPipeIndex].type == "lm") {
			if(fabs((*pv)[w->currProcessPipeIndex].cycle) < 1.0e-4) {//streaming
				w->memPreRemainCycle = lm->getStreamingPreLatency();
			}
			else {
				w->memPreRemainCycle = lm->getNonStreamingPreLatency();
			}
			
			return w->memPreRemainCycle;
		}
		else if((*pv)[w->currProcessPipeIndex].type == "cm") {
			if(fabs((*pv)[w->currProcessPipeIndex].cycle) < 1.0e-4) {//streaming
				w->memPreRemainCycle = cm->getStreamingPreLatency();
			}
			else {
				w->memPreRemainCycle = cm->getNonStreamingPreLatency();
			}
			
			return w->memPreRemainCycle;
		}
		else if((*pv)[w->currProcessPipeIndex].type == "gm") {
			if(fabs((*pv)[w->currProcessPipeIndex].cycle) < 1.0e-4) {//streaming
				w->memPreRemainCycle = gm->getStreamingPreLatency();
			}
			else {
				w->memPreRemainCycle = gm->getNonStreamingPreLatency();
			}
			
			return w->memPreRemainCycle;
		}
		else {
			cout << "[consumNewPipeElement]Error processing pipeline element type: " << (*pv)[w->currProcessPipeIndex].type << endl;
			return -100;
		}
	}
}


double warpConsumePipeElement(double *etCurrent, double *etLast, vector<PipeElement> *pv, vector<Warp> *wv, ResourceALU *fpu, ResourceALU *sfu, ResourceMEM *lm, ResourceMEM *cm, ResourceMEM *gm, int numWarpPerWG, vector<WarpsSMM> *wsv, int currWarpId) {	
	
	Warp *w = &(*wv)[currWarpId];
	if(w->isFinished) {
		return -10;
	}
	
	if(w->isBarrierBlocked) {
		if(w->isBarrierHit) {
			updateCycle(&w->barrierRemainCycle, etCurrent, etLast);
			if(fabs(w->barrierRemainCycle) < 1.0e-4) {
				w->isBarrierBlocked = false;
				w->isBarrierHit = false;
				
				return consumNewPipeElement(w, pv, etCurrent, etLast, fpu, sfu, lm, cm, gm, numWarpPerWG, wv, wsv);
			}
			else {
				return w->barrierRemainCycle;
			}
		}
		else {
			// check the barrier look-up table to get the status of other warps in the same work group
			if(updateCurrActiveWarpBlocked(w->currProcessWarpIndex, numWarpPerWG, wv, wsv, w)) {
				// still need to wait at the barrier			
				return 0;
			}
			else {
				for(int i = (int)floor(w->currProcessWarpIndex / numWarpPerWG) * numWarpPerWG; i < ((int)floor(w->currProcessWarpIndex / numWarpPerWG) + 1) * numWarpPerWG; ++i) {
					int activeWarpId = (*wsv)[i].allocActiveWarpId;
					if(activeWarpId <= w->id) {// only update the warp previously visited
						(*wv)[activeWarpId].isBarrierHit = true;
						(*wv)[activeWarpId].barrierRemainCycle = (*pv)[w->currProcessPipeIndex].cycle;
					}
				}
				return w->barrierRemainCycle;
			}
		}
	}


	else {
		switch(checkWarpStatus(w)) {

			case 128: {
				updateCycle(&w->fpuBlockRemainCycle, etCurrent, etLast);
				if(fabs(w->fpuBlockRemainCycle) < 1.0e-4) {
					return consumNewPipeElement(w, pv, etCurrent, etLast, fpu, sfu, lm, cm, gm, numWarpPerWG, wv, wsv);
				}
				else {
					return w->fpuBlockRemainCycle;
				}
			} break;
			case 64: {
				updateCycle(&w->fpuConsumeRemainCycle, etCurrent, etLast);
				if(fabs(w->fpuConsumeRemainCycle) < 1.0e-4) {
					return consumNewPipeElement(w, pv, etCurrent, etLast, fpu, sfu, lm, cm, gm, numWarpPerWG, wv, wsv);
				}
				else {
					return w->fpuConsumeRemainCycle;
				}
			} break;
			case 32: {
				updateCycle(&w->sfuBlockRemainCycle, etCurrent, etLast);
				if(fabs(w->sfuBlockRemainCycle) < 1.0e-4) {
					return consumNewPipeElement(w, pv, etCurrent, etLast, fpu, sfu, lm, cm, gm, numWarpPerWG, wv, wsv);
				}
				else {
					return w->sfuBlockRemainCycle;
				}
			} break;
			case 16: {
				updateCycle(&w->sfuConsumeRemainCycle, etCurrent, etLast);
				if(fabs(w->sfuConsumeRemainCycle) < 1.0e-4) {
					return consumNewPipeElement(w, pv, etCurrent, etLast, fpu, sfu, lm, cm, gm, numWarpPerWG, wv, wsv);
				}
				else {
					return w->sfuConsumeRemainCycle;
				}
			} break;


			case 8: {
				updateCycle(&w->memBlockRemainCycle, etCurrent, etLast);
				if(fabs(w->memBlockRemainCycle) < 1.0e-4) {
					return consumNewPipeElement(w, pv, etCurrent, etLast, fpu, sfu, lm, cm, gm, numWarpPerWG, wv, wsv);
				}
				else {
					return w->memBlockRemainCycle;
				}
			} break;

			case 4: {
				updateCycle(&w->memConsumeRemainCycle, etCurrent, etLast);
				if(fabs(w->memConsumeRemainCycle) < 1.0e-4) {
					if((*pv)[w->currProcessPipeIndex].type == "lm") {
						if(fabs((*pv)[w->currProcessPipeIndex].cycle) < 1.0e-4) {
							w->memPostRemainCycle = lm->getStreamingPostLatency();
						}
						else {
							w->memPostRemainCycle = lm->getNonStreamingPostLatency();
						}
						return w->memPostRemainCycle;
					}
					else if((*pv)[w->currProcessPipeIndex].type == "cm") {
						if(fabs((*pv)[w->currProcessPipeIndex].cycle) < 1.0e-4) {
							w->memPostRemainCycle = cm->getStreamingPostLatency();
						}
						else {
							w->memPostRemainCycle = cm->getNonStreamingPostLatency();
						}
						return w->memPostRemainCycle;
					}
					else if((*pv)[w->currProcessPipeIndex].type == "gm") {
						if(fabs((*pv)[w->currProcessPipeIndex].cycle) < 1.0e-4) {
							w->memPostRemainCycle = gm->getStreamingPostLatency();
						}
						else {
							w->memPostRemainCycle = gm->getNonStreamingPostLatency();
						}
						return w->memPostRemainCycle;
					}
					else {
						cout << "[warpConsumePipeElement]Error invalid memory instruction type: " << (*pv)[w->currProcessPipeIndex].type << endl;
						return -100;
					}
				}
				else {
					return w->memConsumeRemainCycle;
				}
			} break;

			case 2: {
				updateCycle(&w->memPreRemainCycle, etCurrent, etLast);
				if(fabs(w->memPreRemainCycle) < 1.0e-4) {
					if((*pv)[w->currProcessPipeIndex].type == "lm") {
						if(lm->checkOccupied(*etCurrent, &w->memBlockRemainCycle)) {
							return w->memBlockRemainCycle;
						}
						else {
							w->memConsumeRemainCycle = lm->getDelay();
							occupiedItem oItem = { *etCurrent, *etCurrent + w->memConsumeRemainCycle, w->id };
							lm->addOccupiedItem(oItem);
							return w->memConsumeRemainCycle;
						}
					}
					else if((*pv)[w->currProcessPipeIndex].type == "cm") {
						if(cm->checkOccupied(*etCurrent, &w->memBlockRemainCycle)) {
							return w->memBlockRemainCycle;
						}
						else {
							w->memConsumeRemainCycle = cm->getDelay();
							occupiedItem oItem = { *etCurrent, *etCurrent + w->memConsumeRemainCycle, w->id };
							lm->addOccupiedItem(oItem);
							return w->memConsumeRemainCycle;
						}
					}
					else if((*pv)[w->currProcessPipeIndex].type == "gm") {
						if(gm->checkOccupied(*etCurrent, &w->memBlockRemainCycle)) {
							return w->memBlockRemainCycle;
						}
						else {
							w->memConsumeRemainCycle = gm->getDelay();
							occupiedItem oItem = { *etCurrent, *etCurrent + w->memConsumeRemainCycle, w->id };
							lm->addOccupiedItem(oItem);
							return w->memConsumeRemainCycle;
						}
					}
					else {
						cout << "[warpConsumePipeElement]Error invalid memory instruction type: " << (*pv)[w->currProcessPipeIndex].type << endl;
						return -100;
					}
				}
				else {
					return w->memPreRemainCycle;
				}
			} break;


			case 1: {
				updateCycle(&w->memPostRemainCycle, etCurrent, etLast);
				if(fabs(w->memPostRemainCycle) < 1.0e-4) {
					return consumNewPipeElement(w, pv, etCurrent, etLast, fpu, sfu, lm, cm, gm, numWarpPerWG, wv, wsv);
				}
				else {
					return w->memPostRemainCycle;
				}
			} break;

			case 0: {
				return consumNewPipeElement(w, pv, etCurrent, etLast, fpu, sfu, lm, cm, gm, numWarpPerWG, wv, wsv);
			} break;
			default: {
				cout << "[warpConsumePipeElement]Error checkWarpStatus returned value is: " << checkWarpStatus(w) << endl;
				return -100;
			}
		}
	}
}


bool isIdInSet(int id, set<int> *s) {
	if(s->empty()) {
		return false;
	}
	
	for(set<int>::iterator it = s->begin(); it != s->end(); ++it) {
		if(*it == id) {
			return true;
		}
	}
	
	return false;
}


double getMinCycleSlot(double *etCurrent, double *etLast, vector<PipeElement> *pv, vector<Warp> *wv, ResourceALU *fpu, ResourceALU *sfu, ResourceMEM *lm, ResourceMEM *cm, ResourceMEM *gm, int numWarpPerWG, vector<WarpsSMM> *wsv, set<int> *finishedWarpId) {

	vector<double> warpRequiredCycles;
	
	for(int i = 0; i < wv->size(); ++i) {

		if(!isIdInSet((*wv)[i].id, finishedWarpId)) {
			double tmpRequiredCycle = 0;

			tmpRequiredCycle = warpConsumePipeElement(etCurrent, etLast, pv, wv, fpu, sfu, lm, cm, gm, numWarpPerWG, wsv, i);
			
			if(fabs(tmpRequiredCycle + 100) < 1.0e-4) {
				cout << "Error occurred in func warpConsumePipeElement!" << endl;
			}
			
			if(tmpRequiredCycle < 0 && fabs(tmpRequiredCycle + 10) > 1.0e-4) {
				cout << "[getMinCycleSlot] tmpRequiredCycle is negative:" << tmpRequiredCycle << " warp id:" << i << " etCurrent:" << *etCurrent << endl;
			}
			if(fabs(tmpRequiredCycle + 10) < 1.0e-4) {
				finishedWarpId->insert((*wv)[i].id);
			}
			else {
				warpRequiredCycles.push_back(tmpRequiredCycle);
			}
		}
	}
	
	double minCycleSlot = 123456.0;
	for(int i = 0; i < warpRequiredCycles.size(); ++i) {
	#ifdef __DEBUG__
			//cout << "warpRequiredCycles " << i << ":" << warpRequiredCycles[i] << endl;
	#endif
		if(warpRequiredCycles[i] > 1.0e-4) {
			if(warpRequiredCycles[i] < minCycleSlot) {
				minCycleSlot = warpRequiredCycles[i];
			}
		}
	}
	
	#ifdef __DEBUG__
		cout << "minCycleSlot " << minCycleSlot << endl;
	#endif
	
	if(fabs(minCycleSlot - 123456.0) < 1.0e-4) {
		return 0;
	}
	else {
		return minCycleSlot;
	}
}

void printPipeline(vector<struct PipeElement> *pipeLineVec) {
	for(int i = 0; i < pipeLineVec->size(); ++i) {
		cout << "\t" << (*pipeLineVec)[i].type << "\t" << (*pipeLineVec)[i].cycle << endl;
	}
}


double estimatePipeline(int realActiveWarp, vector<struct PipeElement> *pipeLineVec, ResourceALU *fpu, ResourceALU *sfu, ResourceMEM *localMem, ResourceMEM *constantMem, ResourceMEM *globalMem, int numWarpPerWG, int warpPerSMM, int &pipeDepth, float ft) {
	#ifdef __DEBUG__
		cout << "[estimatePipeline] realActiveWarp:" << realActiveWarp << " numWarpPerWG:" << numWarpPerWG << " warpPerSMM:" << warpPerSMM << endl;
	#endif
	
	vector<Warp> warpsVec;

	vector<WarpsSMM> warpsSMMVec;
	
	for(int i = 0; i <= realActiveWarp - 1; ++i) {
		warpsVec.push_back({ i,		
							-1,		
							-1,		
							false,	// isBarrierBlocked
							false,	// isBarrierHit
							0.0,	// barrierRemainCycle
							0.0,	// fpuBlockRemainCycle
							0.0,	// fpuConsumeRemainCycle
							0.0,	// sfuBlockRemainCycle
							0.0,	// sfuConsumeRemainCycle
							0.0,	// memBlockRemainCycle
							0.0,	// memConsumeRemainCycle
							0.0,	// memPreRemainCycle
							0.0,	// memPostRemainCycle
							false	// isFinished
							});
	}

	for(int i = 0; i <= warpPerSMM - 1; ++i) {
		warpsSMMVec.push_back({ i,			
								false,		
								-1			
								});
	}
	

	double externalTimerCurrent = 0.0;	
	double externalTimerLast = 0.0;		
	bool allocWarpUnfinished = true;	
	
	set<int> finishedWarpId;
	

	while(allocWarpUnfinished) {	
		
		double proceedCycle = getMinCycleSlot(&externalTimerCurrent, &externalTimerLast, pipeLineVec, &warpsVec, fpu, sfu, localMem, constantMem, globalMem, numWarpPerWG, &warpsSMMVec, &finishedWarpId);
		
		externalTimerLast = externalTimerCurrent;
		externalTimerCurrent += proceedCycle;

	#ifdef __DEBUG__		
			cout << "externalTimerLast: " << externalTimerLast << "\texternalTimerCurrent: " << externalTimerCurrent << endl;
	#endif

		allocWarpUnfinished = false;
		
		for(int i = 0; i < warpsSMMVec.size(); ++i) {
			if(warpsVec[warpsSMMVec[i].allocActiveWarpId].currProcessPipeIndex != pipeLineVec->size()) {
				allocWarpUnfinished = true;
			}
		}
	}
	externalTimerCurrent *= ft;
	
	for(int i = 0; i < warpsVec.size(); ++i) {
		if(warpsVec[i].currProcessPipeIndex == -1) {
			pipeDepth--;
		}
	}
	
	//cout << "maxActiveWarp is " << warpsVec.size() << ", realActiveWarp is " << pipeDepth << endl;

	#ifdef __DEBUG__
		cout << "\tCurrent pipeline cycle is estimated as " << externalTimerCurrent << endl;
	#endif

	return externalTimerCurrent;
}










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






int main(int argc, char **argv)
{
 	auto startTime = std::chrono::high_resolution_clock::now();

	string TraceFullPath = argv[1];
	string ProgramFullPath = argv[2];
	string cycleCSVFullPath = argv[3];
	string memCSVFullPath = argv[4];
	string BBSimplifiedFullPath = argv[5]; 
	string TraceFullPath_HP = argv[6];
	
	// extra parameters for easy query, 0 indicates invalid
	string paraMeter1 = argv[7];
	string paraMeter2 = argv[8];
	
	if(TraceFullPath.find(".Traceinfo") == string::npos) {
		cout << "Error invalid Traceinfo file type, first file is .Traceinfo file!" << endl;
		return 1;
	}
	
	if(ProgramFullPath.find(".Programinfo") == string::npos) {
		cout << "Error invalid Programinfo file type, second file is .Programinfo file!" << endl;
		return 1;
	}
	
	if(TraceFullPath.substr(0, TraceFullPath.find(".Traceinfo")) != ProgramFullPath.substr(0, ProgramFullPath.find(".Programinfo"))) {
		cout << "Input files are not matched!" << endl;
		return 1;
	}
	

	string targetDevice = cycleCSVFullPath.substr(cycleCSVFullPath.find_last_of("/") + 1, cycleCSVFullPath.length());
	targetDevice = targetDevice.substr(0, targetDevice.find("_"));
	
	float CORE_FREQ_FACTOR = 1.058; 
	float RECUR_FACTOR = 1;
	int num_SMM = 3;
	int num_CORE_PER_SMM = 128;
	int WG_SMM_limit = 32;			
	int WARP_SMM_limit = 64;		
	int REG_WI_limit = 255;			
	int REG_SMM_limit = 65536;		
	int REG_WG_limit = 65536;		
	int SM_SMM_limit = 65536;		
	int SM_WG_limit = 49152;		
	int granularity_reg = 256;
	int granularity_warp = 4;
	int granularity_SM = 256;
	int LOCAL_SIZE_LIMIT = 1024;	
	int NUM_WI_WARP = 32;			
	int CACHE_LINE = 128;
	
	
	#ifdef __DEBUG__	
		cout << "Target device is " << targetDevice << endl;
	#endif

	if(targetDevice == "QuadroK620") {// sm_50
		CORE_FREQ_FACTOR = 1.058;
		num_SMM = 3;
		num_CORE_PER_SMM = 128;
		WG_SMM_limit = 32;
		WARP_SMM_limit = 64;
		REG_WI_limit = 255;
		REG_SMM_limit = 65536;
		REG_WG_limit = 65536;
		SM_SMM_limit = 65536;
		SM_WG_limit = 49152;
		granularity_reg = 256;
		granularity_warp = 4;
		granularity_SM = 256;
		LOCAL_SIZE_LIMIT = 1024;
		NUM_WI_WARP = 32;
	}
	else if(targetDevice == "QuadroK600") {// sm_30
		CORE_FREQ_FACTOR = 0.876;
		num_SMM = 1;
		num_CORE_PER_SMM = 192;
		WG_SMM_limit = 16;
		WARP_SMM_limit = 64;
		REG_WI_limit = 63;
		REG_SMM_limit = 65536;
		REG_WG_limit = 65536;
		SM_SMM_limit = 49152;
		SM_WG_limit = 49152;
		granularity_reg = 256;
		granularity_warp = 4;
		granularity_SM = 256;
		LOCAL_SIZE_LIMIT = 1024;
		NUM_WI_WARP = 32;
	}
	else if(targetDevice == "GeForceGTX645") {// sm_30
		CORE_FREQ_FACTOR = 0.824;
		num_SMM = 3;
		num_CORE_PER_SMM = 192;
		WG_SMM_limit = 16;
		WARP_SMM_limit = 64;
		REG_WI_limit = 63;
		REG_SMM_limit = 65536;
		REG_WG_limit = 65536;
		SM_SMM_limit = 49152;
		SM_WG_limit = 49152;
		granularity_reg = 256;
		granularity_warp = 4;
		granularity_SM = 256;
		LOCAL_SIZE_LIMIT = 1024;
		NUM_WI_WARP = 32;
	}
	else if(targetDevice == "GeForce940M") {// sm_50
		CORE_FREQ_FACTOR = 1.072;
		num_SMM = 3;
		num_CORE_PER_SMM = 128;
		WG_SMM_limit = 32;
		WARP_SMM_limit = 64;
		REG_WI_limit = 255;
		REG_SMM_limit = 65536;
		REG_WG_limit = 65536;
		SM_SMM_limit = 65536;
		SM_WG_limit = 49152;
		granularity_reg = 256;
		granularity_warp = 4;
		granularity_SM = 256;
		LOCAL_SIZE_LIMIT = 1024;
		NUM_WI_WARP = 32;
	}
	else {
		cout << "Unrecognized device: " << targetDevice << endl;
		return 1;
	}
	
	size_t globalSize, localSize, workGroup;
	int numRegister, byteSharedMemory;
	int activeWorkGroup = 0;
	
	double candidateOperationCycle[WARP_SMM_limit][40];		
	double memoryCycle[6];									
	



	ifstream program_in(ProgramFullPath);
	if(!program_in.is_open()) {
		cout << "Error opening file " << ProgramFullPath << endl;
		return 1;
	}
	
	string org_globalStr, org_localStr;
	string program_src;

	while(getline(program_in, program_src)) {
		//cout << program_src << endl;
		switch(getNumTabsInHeadStr(program_src)) {
			case 0: { // this line indicates the global and local work size
				string globalStr = program_src.substr(0, program_src.find("\t"));
				string localStr = program_src.substr(program_src.find("\t") + 1, program_src.length());
				
				org_globalStr = globalStr;
				org_localStr = localStr;
				
				double dGlobal, dLocal;
				istringstream gos(globalStr);
				gos >> dGlobal;
				
				istringstream los(localStr);
				los >> dLocal;
				
				globalSize = (size_t)dGlobal;
				localSize = (size_t)dLocal;
				
				//cout << "globalSize:" << globalSize << " globalStr:" << globalStr << endl;
			} break;
			case 1: { // this line indicates the consumed register number
				program_src.erase(0, 1); // trim the first '\t'
				numRegister = atoi(program_src.c_str());
			} break;
			case 2: { // this line indicates the consumed shared memory size
				program_src.erase(0, 2); // trim the first '\t\t'
				byteSharedMemory = atoi(program_src.c_str());
			} break;
			default: return -1;
		}
	}
	
	if(localSize > LOCAL_SIZE_LIMIT || localSize <= 0) {
		cout << "Error: local size out of range! LocalSize:" << localSize << endl;
		return -1;
	}
	
	if(globalSize <= 0) {
		cout << "Error: global size out of range!" << endl;
		return -1;
	}
	
	if(globalSize % localSize != 0) {
		globalSize = (globalSize / localSize + 1) * localSize;
	}
	
	if(numRegister < 0 || byteSharedMemory < 0) {
		cout << "Error: Register or Shared Memory info is incorrect!" << endl;
		return -1;
	}
	
	
	workGroup = globalSize / localSize;
	


	ifstream csv_in(cycleCSVFullPath);
	if(!csv_in.is_open()) {
		cout << "Error opening file " << cycleCSVFullPath << endl;
		return 1;
	}
	
	string csv_src;
	int lineCount = 0;
	while(getline(csv_in, csv_src)) {
		lineCount++;
		int index = atoi(csv_src.substr(0, csv_src.find("\t")).c_str());
		
	#ifdef __DEBUG__
			cout << "index is " << index << endl;
	#endif
		
		csv_src = csv_src.substr(csv_src.find("\t") + 1, csv_src.length());
		stringstream ss;
		string item;
		ss.str(csv_src);
		int itemCount = 0;
		while(getline(ss, item, '\t')) {
			candidateOperationCycle[index - 1][itemCount] = atof(item.c_str());
			itemCount++;
		}
	}
	
	for(int i = 0; i < sizeof(candidateOperationCycle) / sizeof(candidateOperationCycle[0]); ++i) {
		for(int j = 0; j < sizeof(candidateOperationCycle[0]) / sizeof(candidateOperationCycle[0][0]); ++j) {
			if(candidateOperationCycle[i][j] < 0) {
				cout << "Error: cycle of candidateOperationCycle[" << i << "][" << j << "] is negative!" << endl;
				return -1;
			}
		}
	}
	
	#ifdef __DEBUG__
		cout << "candidateOperationCycle:" << endl;
		for(int i = 0; i < sizeof(candidateOperationCycle) / sizeof(candidateOperationCycle[0]); ++i) {
			for(int j = 0; j < sizeof(candidateOperationCycle[0]) / sizeof(candidateOperationCycle[0][0]); ++j) {
				cout << "\t" << candidateOperationCycle[i][j];
			}
			cout << endl;
		}
		cout << endl;
	#endif


	#ifdef __DEBUG__
		cout << "memCSVFullPath is " << memCSVFullPath << endl;
	#endif

	ifstream mem_in(memCSVFullPath);
	if(!mem_in.is_open()) {
		cout << "Error opening file " << memCSVFullPath << endl;
		return 1;
	}
	
	string mem_src;
	lineCount = 0;
	while(getline(mem_in, mem_src)) {
		memoryCycle[lineCount] = atof(mem_src.substr(mem_src.find_last_of("\t") + 1, mem_src.length()).c_str()) * CORE_FREQ_FACTOR;
		lineCount++;
	}
	
	for(int i = 0; i < sizeof(memoryCycle) / sizeof(memoryCycle[0]); ++i) {
		if(memoryCycle[i] < 0) {
			cout << "Error: cycle of memory " << i << " is negative!" << endl;
			return -1;
		}
	}
	
	#ifdef __DEBUG__
		cout << "memoryCycle:" << endl;
		for(int i = 0; i < sizeof(memoryCycle) / sizeof(memoryCycle[0]); ++i) {
			cout << "\t" << memoryCycle[i];
		}
		cout << endl;
	#endif




	int numWarpPerWG = ceil((double)localSize / NUM_WI_WARP);
	int activeWorkGroup_arch = min(WG_SMM_limit, (int)floor(WARP_SMM_limit / numWarpPerWG));
	#ifdef __DEBUG__
		cout << "activeWorkGroup_arch: " << activeWorkGroup_arch << endl;
	#endif
	

	int activeWorkGroup_reg = 0;
	if(numRegister == 0) {
		activeWorkGroup_reg = 1234567;
	}
	else if(numRegister <= REG_WI_limit) {
		int limitWarpReg = flooring(REG_WG_limit / ceiling(numRegister * NUM_WI_WARP, granularity_reg), granularity_warp);
		activeWorkGroup_reg = (int)floor(limitWarpReg / numWarpPerWG) * (int)floor(REG_SMM_limit / REG_WG_limit);

	}
	#ifdef __DEBUG__
		cout << "activeWorkGroup_reg: " << activeWorkGroup_reg << endl;
	#endif


	int activeWorkGroup_sm = 0;
	if(byteSharedMemory == 0) {
		activeWorkGroup_sm = 1234567;
	}
	else if(byteSharedMemory <= SM_WG_limit) {
		activeWorkGroup_sm = floor(SM_SMM_limit / ceiling(byteSharedMemory, granularity_SM));
	}
	#ifdef __DEBUG__
		cout << "activeWorkGroup_sm: " << activeWorkGroup_sm << endl;
	#endif
	
	activeWorkGroup = min(min(activeWorkGroup_arch, activeWorkGroup_reg), activeWorkGroup_sm);	
	#ifdef __DEBUG__
		cout << "Number of active work group is: " << activeWorkGroup << endl;
	#endif
	
	int activeWarp = activeWorkGroup * numWarpPerWG;
	int totalWarpPerSMM = (int)ceil((float)workGroup / num_SMM) * numWarpPerWG;





	double operationCycle[40];
	for(int i = 0; i < sizeof(operationCycle) / sizeof(operationCycle[0]); ++i) {
		operationCycle[i] = candidateOperationCycle[activeWarp - 1][i];
	}

	#ifdef __DEBUG__	
		cout << "operationCycle:" << endl;
		for(int i = 0; i < sizeof(operationCycle) / sizeof(operationCycle[0]); ++i) {
			cout << "\t" << operationCycle[i];
		}
		cout << endl;
	#endif

	
	double estimatedCycle = 0.0, totalEstimatedTime = 0.0;
		
	double globalMemDelay = 10;
	double constantMemDelay = 10;
	double localMemDelay = 1;
	
	double globalMemTotal_s = memoryCycle[0];
	double globalMemTotal_ns = memoryCycle[3];
	double constantMemTotal_s = memoryCycle[1];
	double constantMemTotal_ns = memoryCycle[4];
	double localMemTotal_s = memoryCycle[2];
	double localMemTotal_ns = memoryCycle[5];
	
	double globalMemLatency_half_s = (globalMemTotal_s - globalMemDelay) / 2;
	double globalMemLatency_half_ns = (globalMemTotal_ns - globalMemDelay) / 2;
	double constantMemLatency_half_s = (constantMemTotal_s - constantMemDelay) / 2;
	double constantMemLatency_half_ns = (constantMemTotal_ns - constantMemDelay) / 2;
	double localMemLatency_half_s = (localMemTotal_s - localMemDelay) / 2;
	double localMemLatency_half_ns = (localMemTotal_ns - localMemDelay) / 2;
	
	float cache_factor = (float)WARP_SMM_limit / activeWarp;
	//globalMemLatency_half_s /= cache_factor;
	globalMemLatency_half_ns /= cache_factor;
	//constantMemLatency_half_s /= cache_factor;
	constantMemLatency_half_ns /= cache_factor;
	//localMemLatency_half_s /= cache_factor;
	//localMemLatency_half_ns /= cache_factor;

	


	ResourceALU *FPU = new ResourceALU();
	ResourceALU *SFU = new ResourceALU();
	

	ResourceMEM *GM = new ResourceMEM(globalMemDelay, globalMemLatency_half_s, globalMemLatency_half_s, globalMemLatency_half_ns, globalMemLatency_half_ns);
	ResourceMEM *CM = new ResourceMEM(constantMemDelay, constantMemLatency_half_s, constantMemLatency_half_s, constantMemLatency_half_ns, constantMemLatency_half_ns);
	ResourceMEM *LM = new ResourceMEM(localMemDelay, localMemLatency_half_s, localMemLatency_half_s, localMemLatency_half_ns, localMemLatency_half_ns);

	#ifdef __DEBUG__
		cout << "Global memory: " << globalMemDelay << ", " << globalMemLatency_half_s << ", " << globalMemLatency_half_ns << endl;
		cout << "Constant memory: " << constantMemDelay << ", " << constantMemLatency_half_s << ", " << constantMemLatency_half_ns << endl;
		cout << "Local memory: " << localMemDelay << ", " << localMemLatency_half_s << ", " << localMemLatency_half_ns << endl;
	#endif



	ifstream bbsimplified_in(BBSimplifiedFullPath);
	if(!bbsimplified_in.is_open()) {
		cout << "Error opening file " << BBSimplifiedFullPath << endl;
		return 1;
	}

	map<string, vector<string>> bbInstructionMap;
	string currentBBName = "";
	vector<string> currentInstructions;

	string line;
	while(getline(bbsimplified_in, line)) {
		if(getLineType(line) == 0) {
			if(!currentBBName.empty()) {
				bbInstructionMap[currentBBName] = currentInstructions;
			}
			currentBBName = line;
			currentInstructions.clear();
		}
		else if(getLineType(line) == 1) {

			if(!line.empty() && line[0] == '\t') {
				currentInstructions.push_back(line.substr(1));
			} else {
				currentInstructions.push_back(line);
			}
		}
	}

	if(!currentBBName.empty()) {
		bbInstructionMap[currentBBName] = currentInstructions;
	}

	bbsimplified_in.close();






	int realActiveWarp, realWarpPerPipeline;
	realActiveWarp = activeWarp;		
	int pipeDepth = realActiveWarp;


	ifstream trace_in_hp(TraceFullPath);
	if(!trace_in_hp.is_open()) {
		cout << "Error opening file " << TraceFullPath << endl;
		return 1;
	}
	string trace_src_hp;

	vector<struct PipeElement> pipeLineVec;

	int cnt = 0;

	while(getline(trace_in_hp, trace_src_hp)) {


		if(trace_src_hp.empty() || trace_src_hp[0] == '\t') continue;

		auto it = bbInstructionMap.find(trace_src_hp);
		if(it != bbInstructionMap.end()) {
			for(const string& inst : it->second) {
				string processedInst = inst;
				size_t firstTab = processedInst.find('\t');
				if(firstTab != string::npos) {
					size_t secondTab = processedInst.find('\t', firstTab + 1);
					if(secondTab != string::npos) {
						processedInst = processedInst.substr(secondTab + 1);

			#ifdef __DEBUG__
						cnt++;
						cout << cnt << "\t" << processedInst << endl;
			#endif

						
					}
					else {
						processedInst = processedInst.substr(firstTab + 1);
					}
				}
				
				int ret = processInst(processedInst, operationCycle, memoryCycle, &pipeLineVec, localSize);
				if(ret != 0) {
					cout << "Error processing instruction: " << processedInst << endl;
					return ret;
				}
			}
		} else {
			cout << "Warning: Basic block '" << trace_src_hp << "' not found in BBSimplifiedinfo" << endl;
		}
	}

	trace_in_hp.close();


	mergePipeVec(&pipeLineVec);
	
	#ifdef __DEBUG__	
		printPipeline(&pipeLineVec);
	#endif


	realActiveWarp = activeWarp;		
	pipeDepth = realActiveWarp;







#ifdef __HPCAET__

	if(totalWarpPerSMM < realActiveWarp) {
		realActiveWarp = totalWarpPerSMM;
		pipeDepth = totalWarpPerSMM;

		realWarpPerPipeline = ceiling(realActiveWarp, numWarpPerWG);
		estimatedCycle = estimatePipeline(realActiveWarp, &pipeLineVec, FPU, SFU, LM, CM, GM, numWarpPerWG, realWarpPerPipeline, pipeDepth, RECUR_FACTOR);
	}
	else {
		realWarpPerPipeline = ceiling(realActiveWarp, numWarpPerWG);
		estimatedCycle = estimatePipeline(realActiveWarp, &pipeLineVec, FPU, SFU, LM, CM, GM, numWarpPerWG, realWarpPerPipeline, pipeDepth, RECUR_FACTOR);
		estimatedCycle *= (float)totalWarpPerSMM / realActiveWarp;
	}
	
	totalEstimatedTime = estimatedCycle / CORE_FREQ_FACTOR * 1e-6;

#endif // __HPCAET__



auto endTime = std::chrono::high_resolution_clock::now();
std::chrono::duration<double> duration = (endTime - startTime) * 1e3;

#ifdef __HPCAET__	
	// output file stream
	string OutFullPath = TraceFullPath.substr(0, TraceFullPath.find(".Traceinfo")) + "_HPCAET_TEST.csv";
	ofstream estimateRes_out(OutFullPath, ofstream :: out | ofstream :: app);
	estimateRes_out << paraMeter1 << "\t" << paraMeter2 << "\t" << org_globalStr << "\t" << org_localStr << "\t" << realActiveWarp << "\t" << pipeDepth << "\t" << totalEstimatedTime 
					<< "\t" << duration.count() << " ms" << endl;
	estimateRes_out.close();
#endif



	
	return 0;
}
