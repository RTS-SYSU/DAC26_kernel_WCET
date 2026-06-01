

#include <iostream>
#include <fstream>
#include <sstream>
#include <algorithm>
#include <string>
#include <vector>
#include <set>
#include <queue>
#include <stack>
#include <map>
#include <list>

#include <cassert>

#define __UNROLL__
#define __ORIGIN__

using namespace std;


struct BasicBlock {
	string name;
	int index;
	vector<string> instVec;
	int loopDepth;
	vector<int> loopCountVec;
	vector<int> currStatusCounter;
	bool isVisited;
};


struct Edge {
	int src;
	int dest;
    bool operator==(const Edge& other) const {
        return src == other.src && dest == other.dest;
    }

    bool operator!=(const Edge& other) const {
        return !(*this == other);
    }
};


// 处理BBinfo，判断读入类型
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



#pragma region "Implementation of Graph class"


class Graph
{
	int V;
	list<int> *adj;
	int backEdgeNodes[2] = {0, 0};
	
	list<list<int> > paths;
	
	bool isCyclicUtil(int v, bool visited[], bool *rs);
	void printAllPathsUtil(int u, int d, bool visited[], int path[], int &path_index);
	
public:
	Graph(int V);
	void addEdge(int a, int b);
	void removeEdge(int a, int b);
	
	int *getBackEdge();
	int getVertexNum();
	list<int> *getAdjList();
	
	list<list<int> > getPathsList();
	
	bool isCyclic();	
	void printAllPaths(int s, int d);

    void resize(int newSize) {
        if (newSize <= V) {
            cout << "No resize needed. Current size: " << V 
                 << ", requested: " << newSize << endl;
            return;
        }
        
        cout << "Resizing graph from " << V << " to " << newSize << endl;
        
        list<int>* newAdj = new list<int>[newSize];
        
        for (int i = 0; i < V; i++) {
            newAdj[i] = adj[i];
        }
        
        for (int i = V; i < newSize; i++) {
            newAdj[i] = list<int>();
        }
        
        delete[] adj;
        adj = newAdj;
        V = newSize;
        
        cout << "Graph resized successfully." << endl;
    }
    
};

Graph::Graph(int V)
{
	this->V = V;
	adj = new list<int>[V];
}

void Graph::addEdge(int a, int b)
{
	adj[a].push_back(b);
}

void Graph::removeEdge(int a, int b)
{
    if (a < 0 || a >= V) {
        cerr << "Error: removeEdge src index out of range. src: " 
             << a << ", max: " << V-1 << endl;
        return;
    }
    
    bool found = false;
    for (list<int>::iterator i = adj[a].begin(); i != adj[a].end(); ) {
        if (*i == b) {
            i = adj[a].erase(i); 
            found = true;
            break;
        } else {
            ++i;
        }
    }
    
    if (!found) {
        cerr << "Warning: Edge not found: " << a << " -> " << b << endl;
    }

}

int *Graph::getBackEdge()
{
	return backEdgeNodes;
}

int Graph::getVertexNum()
{
	return this->V;
}

list<int> *Graph::getAdjList()
{
	return this->adj;
}

list<list<int> > Graph::getPathsList()
{
	return this->paths;
}

bool Graph::isCyclicUtil(int v, bool visited[], bool *recStack)
{
	if(visited[v] == false) {
		visited[v] = true;
		recStack[v] = true;
		
		list<int>::iterator i;
		for(i = adj[v].begin(); i != adj[v].end(); ++i) {
			if(!visited[*i] && isCyclicUtil(*i, visited, recStack)) {			
				return true;
			}
			else if(recStack[*i]) {
				
				backEdgeNodes[0] = v;
				backEdgeNodes[1] = *i;
				
				return true;
			}
		}
	}
	
	recStack[v] = false;
	
	return false;
}

bool Graph::isCyclic()
{
	bool *visited = new bool[V];
	bool *recStack = new bool[V];
	
	for(int i = 0; i < V; ++i) {
		visited[i] = false;
		recStack[i] = false;
	}
	
	for(int i = 0; i < V; ++i) {
		if(isCyclicUtil(i, visited, recStack)) {
			return true;
		}
	}
	
	return false;	
}

void Graph::printAllPathsUtil(int u, int d, bool visited[], int path[], int &path_index)
{
	visited[u] = true;
	path[path_index] = u;
	path_index++;
	
	list<int> tmpList;
	
	if(u == d) {
		for(int i = 0; i < path_index; ++i) {
			tmpList.push_back(path[i]);
		}
		paths.push_back(tmpList);
	}
	else {
		list<int>::iterator i;
		for(i = adj[u].begin(); i != adj[u].end(); ++i) {
			if(!visited[*i]) {
				printAllPathsUtil(*i, d, visited, path, path_index);
			}
		}
	}
	
	path_index--;
	visited[u] = false;
}

void Graph::printAllPaths(int s, int d)
{
	bool *visited = new bool[V];
	int *path = new int[V];
	int path_index = 0;
	
	paths.clear();
	
	for(int i = 0; i < V; ++i) {
		visited[i] = false;
	}
	
	printAllPathsUtil(s, d, visited, path, path_index);
}
#pragma endregion




string findNodeFromMap(map<string, unsigned> vertexMap, int index) {
	for(map<string, unsigned>::iterator it = vertexMap.begin(); it != vertexMap.end(); ++it) {
		if(it->second == index) {
			return it->first;
		}
	}
	
	return "";
}

void updateBasicBlock(BasicBlock *b) {
	int depthZeroCount = 0, depthNonZeroLevel = 0;
	for(int i = 0; i < b->loopDepth; ++i) {
		if(b->currStatusCounter[i] == 0) {
			depthZeroCount++;
		}
		else {
			depthNonZeroLevel = i;
			break;
		}
	}
	
	if(depthZeroCount == b->loopDepth) {
		b->isVisited = true;
	}
	else {
		if(depthNonZeroLevel > 0) {
			for(int i = 0; i < depthNonZeroLevel; ++i) {
				b->currStatusCounter[i] = b->loopCountVec[i];
			}
			b->currStatusCounter[depthNonZeroLevel]--;
		}
	}
	
#ifdef __DEBUG__
	cout << "Updated BB Name:" << b->name << " Index:" << b->index << " isVisited:" << b->isVisited << " currStatus:";
	for(int i = 0; i < b->loopDepth; ++i) {
		cout << " " << b->currStatusCounter[i];
	}
	cout << endl;
#endif
}

int getPosFromIndexInBBVec(int index, vector<struct BasicBlock> *bbVec) {
	for(int i = 0; i < bbVec->size(); ++i) {
		if((*bbVec)[i].index == index) {
			return i;
		}
	}
	return -100;
}


void updateBasicBlockFromIndex(int index, vector<struct BasicBlock> *bbVec) {
	int pos = getPosFromIndexInBBVec(index, bbVec);		

    if (!(*bbVec)[pos].currStatusCounter.empty()) {
		(*bbVec)[pos].currStatusCounter[0]--;			
		updateBasicBlock(&(*bbVec)[pos]);					
    } else {
        (*bbVec)[pos].isVisited = true;
    }

}


bool isNodeInStack(stack<int> *s, int n) {
	stack<int> backupStack;
	bool isInStack = false;
	while(!s->empty()) {
		if(s->top() == n) isInStack = true;
		backupStack.push(s->top());
		s->pop();
	}
	
	while(!backupStack.empty()) {
		s->push(backupStack.top());
		backupStack.pop();
	}
	
	return isInStack;
}

bool isNodeInSet(set<int> *s, int n) {
	for(set<int>::iterator it = s->begin(); it != s->end(); ++it) {
		if(*it == n) {
			return true;
		}
	}
	
	return false;
}

set<int> getNodesFromPaths(list<list<int> > *paths) {		
	set<int> nodeSet;
	for(list<list<int> >::iterator it = paths->begin(); it != paths->end(); ++it) {
		for(list<int>::iterator iter = it->begin(); iter != it->end(); ++iter) {
			nodeSet.insert(*iter);
		}
	}
	
	return nodeSet;
}


int findSuccNodeIndex(int currNodeIndex, Graph *cfg, vector<Edge> *neVec, vector<Edge> *beVec, vector<struct BasicBlock> *bbVec, int entryNodeIndex, stack<int> *candidateNodeIndexStack) {
#ifdef __DEBUG_findSuccNodeIndex__
	cout << "\t[findSuccNodeIndex] currNodeIndex:" << currNodeIndex << endl;
#endif
	
	set<int> backEdgeDest;
	for(int i = 0; i < beVec->size(); ++i) {
		if((*beVec)[i].src == currNodeIndex) {
			backEdgeDest.insert((*beVec)[i].dest);
		}
	}
	
	if(!backEdgeDest.empty()) {
		cout << "\t[findSuccNodeIndex] !backEdgeDest.empty()" << endl;
#ifdef __DEBUG_findSuccNodeIndex__
		cout << "\t[findSuccNodeIndex] !backEdgeDest.empty()" << endl;
#endif

		set<int> filteredBackEdgeDest;
		for(set<int>::iterator it = backEdgeDest.begin(); it != backEdgeDest.end(); ++it) {
			int pos = getPosFromIndexInBBVec(*it, bbVec);
			if((*bbVec)[pos].currStatusCounter[0] % (*bbVec)[pos].loopCountVec[0] != 0) {
				filteredBackEdgeDest.insert(*it);
			}
		}
		
		if(!filteredBackEdgeDest.empty()) {
#ifdef __DEBUG_findSuccNodeIndex__
			cout << "\t[findSuccNodeIndex] !filteredBackEdgeDest.empty()" << endl;
#endif


			bool filteredBackEdgeDestContainsCurrNode = false;
			for(set<int>::iterator it = filteredBackEdgeDest.begin(); it != filteredBackEdgeDest.end(); ++it) {
				if(*it == currNodeIndex) {
					filteredBackEdgeDestContainsCurrNode = true;
					break;
				}
			}
			
			if(filteredBackEdgeDestContainsCurrNode) {
#ifdef __DEBUG_findSuccNodeIndex__
				cout << "\t[findSuccNodeIndex] filteredBackEdgeDestContainsCurrNode" << endl;
#endif

				updateBasicBlockFromIndex(currNodeIndex, bbVec);
				return currNodeIndex;
			}

			// 
			else {
				set<int> properBackEdgeDest;
				for(set<int>::iterator it = filteredBackEdgeDest.begin(); it != filteredBackEdgeDest.end(); ++it) {
					cfg->printAllPaths(*it, currNodeIndex);
					list<list<int> > currPaths = cfg->getPathsList();
					set<int> nodesInPath = getNodesFromPaths(&currPaths);
					
					nodesInPath.erase(*it);
					nodesInPath.erase(currNodeIndex);
					
					vector<int> overlapVec;
					set_intersection(nodesInPath.begin(), nodesInPath.end(), filteredBackEdgeDest.begin(), filteredBackEdgeDest.end(), back_inserter(overlapVec));
					
					if(overlapVec.empty()) {
						properBackEdgeDest.insert(*it);
					}
				}
				
				if(!properBackEdgeDest.empty()) {
					assert(properBackEdgeDest.size() == 1);
					set<int>::iterator beginElement = properBackEdgeDest.begin();
					updateBasicBlockFromIndex(*beginElement, bbVec);
					return *beginElement;
				}
			}
		}
	}
	

	set<int> normalEdgeDest;
	for(int i = 0; i < neVec->size(); ++i) {
		if((*neVec)[i].src == currNodeIndex) {
			normalEdgeDest.insert((*neVec)[i].dest);
		}
	}
	
	if(!normalEdgeDest.empty()) {
		set<int> nearestNormalEdgeDest;
		for(set<int>::iterator it = normalEdgeDest.begin(); it != normalEdgeDest.end(); ++it) {
			cfg->printAllPaths(currNodeIndex, *it);
			list<list<int> > currPaths = cfg->getPathsList();
			set<int> nodesInPath = getNodesFromPaths(&currPaths);
			
			nodesInPath.erase(currNodeIndex);
			nodesInPath.erase(*it);
			
			vector<int> overlapVec;
			set_intersection(nodesInPath.begin(), nodesInPath.end(), normalEdgeDest.begin(), normalEdgeDest.end(), back_inserter(overlapVec));
			
			if(overlapVec.empty()) {
				nearestNormalEdgeDest.insert(*it);
			}
		}
		
		if(!nearestNormalEdgeDest.empty()) {
			set<int> nearestNormalEdgeDestInBackEdge;
			for(set<int>::iterator it = nearestNormalEdgeDest.begin(); it != nearestNormalEdgeDest.end(); ++it) {
				for(int i = 0; i < beVec->size(); ++i) {
					if((*beVec)[i].src == *it) {
						nearestNormalEdgeDestInBackEdge.insert(*it);
					}
					break;
				}
			}
			
			set<int>::iterator candidateNodeInNormalEdgeDest;
			if(!nearestNormalEdgeDestInBackEdge.empty()) {
				candidateNodeInNormalEdgeDest = nearestNormalEdgeDestInBackEdge.begin();
			}
			else {
				candidateNodeInNormalEdgeDest = nearestNormalEdgeDest.begin();
			}
			
			if(!candidateNodeIndexStack->empty()) {
				int stackTop = candidateNodeIndexStack->top();
				cfg->printAllPaths(entryNodeIndex, *candidateNodeInNormalEdgeDest);
				list<list<int> > currPaths = cfg->getPathsList();
				set<int> nodesInPath = getNodesFromPaths(&currPaths);
				
				if(isNodeInSet(&nodesInPath, stackTop)) {
					updateBasicBlockFromIndex(stackTop, bbVec);
					candidateNodeIndexStack->pop();
					return stackTop;
				}
				else {
					updateBasicBlockFromIndex(*candidateNodeInNormalEdgeDest, bbVec);
					return *candidateNodeInNormalEdgeDest;
				}
			}
			else {
				nearestNormalEdgeDest.erase(*candidateNodeInNormalEdgeDest);
				for(set<int>::iterator it = nearestNormalEdgeDest.begin(); it != nearestNormalEdgeDest.end(); ++it) {
					candidateNodeIndexStack->push(*it);
				}
				
				updateBasicBlockFromIndex(*candidateNodeInNormalEdgeDest, bbVec);
				return *candidateNodeInNormalEdgeDest;
			}
		}
	}	
	
	if(!candidateNodeIndexStack->empty()) {
		int stackTopIndex = candidateNodeIndexStack->top();
		updateBasicBlockFromIndex(stackTopIndex, bbVec);
		candidateNodeIndexStack->pop();
		return stackTopIndex;
	}
	else {
		cout << "Error: normal and stack node sets are empty!" << endl;
		return -1;
	}
}


set<int> getLoopBodyNodes(int header, int tail, Graph* cfg) {
    set<int> loopBody;
    
    cfg->printAllPaths(header, tail);
    list<list<int>> allPaths = cfg->getPathsList();
    
    for (const auto& path : allPaths) {
        for (int node : path) {
            loopBody.insert(node);
        }
    }
    
    set<int> predecessors;
    for (int node : loopBody) {
        for (int i = 0; i < cfg->getVertexNum(); i++) {
            for (int succ : cfg->getAdjList()[i]) {
                if (succ == node && loopBody.find(i) == loopBody.end()) {
                    predecessors.insert(i);
                }
            }
        }
    }
    
    for (int pred : predecessors) {
        bool allPathsContain = true;
        for (const auto& path : allPaths) {
            if (find(path.begin(), path.end(), pred) == path.end()) {
                allPathsContain = false;
                break;
            }
        }
        if (allPathsContain) {
            loopBody.insert(pred);
        }
    }
    
    return loopBody;
}

void loopUnroll(Graph* cfg, vector<Edge>* neVec, vector<Edge>* beVec, 
               vector<BasicBlock>* bbVec, int entryNodeIndex) {

    set<pair<int, int>> processedLoops;
    int nextCloneIndex = cfg->getVertexNum(); 
    
    while (!beVec->empty()) {
        int maxDepth = -1;
        Edge innermostEdge = {-1, -1};
        int headerIndex = -1;
        int tailIndex = -1;
        int loopCount = 0; 
        
        for (const Edge& edge : *beVec) {
            int header = edge.dest;
            int tail = edge.src;
            
            for (BasicBlock& bb : *bbVec) {
                if (bb.index == header) {
                    if (bb.loopDepth > maxDepth && 
                        processedLoops.find(make_pair(header, tail)) == processedLoops.end()) {
                        maxDepth = bb.loopDepth;
                        innermostEdge = edge;
                        headerIndex = header;
                        tailIndex = tail;
                    }
                    break;
                }
            }
        }

#ifdef __UNROLL__
		if (headerIndex != -1 && tailIndex != -1) {
			string headerName, tailName;
			for (const auto& bb : *bbVec) {
				if (bb.index == headerIndex) headerName = bb.name;
				if (bb.index == tailIndex) tailName = bb.name;
			}
			cout << "———— 7.1 Selected innermost loop ————" << endl;
			cout << "  Header: " << headerIndex << " (" << headerName << ")" << endl;
			cout << "  Tail:   " << tailIndex << " (" << tailName << ")" << endl;
		}
#endif


        if (headerIndex == -1) break; 
        

        BasicBlock* headerBB = nullptr;
        for (BasicBlock& bb : *bbVec) {
            if (bb.index == headerIndex) {
                headerBB = &bb;
                loopCount = bb.loopCountVec[0]; 
                break;
            }
        }
        if (!headerBB || loopCount <= 1) {
            auto it = find(beVec->begin(), beVec->end(), innermostEdge);
            if (it != beVec->end()) beVec->erase(it);
            processedLoops.insert(make_pair(headerIndex, tailIndex));
            continue;
        }

#ifdef __UNROLL__
		cout << "———— 7.2 loopCount is ————" << endl;
		cout << loopCount << endl;
#endif


        set<int> loopBody = getLoopBodyNodes(headerIndex, tailIndex, cfg);

#ifdef __UNROLL__
		cout << "———— 7.3 Loop body nodes: ————" << endl;
		for (int node : loopBody) {
			cout << node << " ";
		}
		cout << endl;
#endif

        
        map<int, vector<int>> exitEdges;
        for (int node : loopBody) {
            if (node < cfg->getVertexNum()) {
                for (int succ : cfg->getAdjList()[node]) {
                    if (loopBody.find(succ) == loopBody.end()) {
                        exitEdges[node].push_back(succ);
                    }
                }
            }
        }


#ifdef __UNROLL__
		cout << "———— 7.4 Exit edges from loop body to outside: ————" << endl;
		for (const auto& [src, vec] : exitEdges) {
			string srcName;
			for (const auto& bb : *bbVec) {
				if (bb.index == src) {
					srcName = bb.name;
					break;
				}
			}
			for (int dst : vec) {
				string dstName;
				for (const auto& bb : *bbVec) {
					if (bb.index == dst) {
						dstName = bb.name;
						break;
					}
				}
				cout << "  " << src << " (" << srcName << ") -> " << dst << " (" << dstName << ")" << endl;
			}
		}
#endif


        vector<BasicBlock> clonedBlocks;
        map<int, vector<int>> origToClonesMap;

        for (int iter = 1; iter < loopCount; iter++) {
            for (int node : loopBody) {
                BasicBlock* origBB = nullptr;
                for (BasicBlock& bb : *bbVec) {
                    if (bb.index == node) {
                        origBB = &bb;
                        break;
                    }
                }
                if (!origBB) continue;
                
                BasicBlock clone = *origBB;
                clone.index = nextCloneIndex++; 
                clone.name = origBB->name + "_iter" + to_string(iter);
                clone.loopDepth = 0;
                clone.loopCountVec.clear();
                clone.currStatusCounter.clear();
                
                clonedBlocks.push_back(clone);
                origToClonesMap[node].push_back(clone.index);
            }
        }

		int newSize = nextCloneIndex;  
		if (newSize > cfg->getVertexNum()) {
			cout << "Expanding graph from " << cfg->getVertexNum() << " to " << newSize << endl;
			cfg->resize(newSize);
		} else {
			cout << "No need to resize graph. Current size: " << cfg->getVertexNum() << ", required: " << newSize << endl;
		}


#ifdef __UNROLL__
		cout << "———— 7.5 origToClonesMap: ————" << endl;
		for (const auto& [origNode, cloneIndices] : origToClonesMap) {
			string origName = "";
			for (const auto& bb : *bbVec) {
				if (bb.index == origNode) {
					origName = bb.name;
					break;
				}
			}

			cout << "  Original node: " << origNode << " (" << origName << ") -> Clones: ";
			for (int cloneIdx : cloneIndices) {
				string cloneName = "";
				for (const auto& bb : clonedBlocks) {
					if (bb.index == cloneIdx) {
						cloneName = bb.name;
						break;
					}
				}
				cout << cloneIdx << " (" << cloneName << ") ";
			}
			cout << endl;
		}
#endif


        bbVec->insert(bbVec->end(), clonedBlocks.begin(), clonedBlocks.end());


#ifdef __UNROLL__
		cout << "————7.7.1 Internal edges between cloned nodes————" << endl;
#endif

        for (int iter = 1; iter < loopCount; iter++) {
            for (int src : loopBody) {
                if (src >= cfg->getVertexNum()) continue;
                
                for (int dest : cfg->getAdjList()[src]) {
                    if (loopBody.find(dest) == loopBody.end()) continue;
                    
                    int cloneSrc = origToClonesMap[src][iter-1];
                    int cloneDest = origToClonesMap[dest][iter-1];

                    if (cloneSrc < cfg->getVertexNum() && cloneDest < cfg->getVertexNum()) {
                        cfg->addEdge(cloneSrc, cloneDest);
                        neVec->push_back({cloneSrc, cloneDest});


#ifdef __UNROLL__
					string srcName = "", dstName = "";
					for (const auto& bb : clonedBlocks) {
						if (bb.index == cloneSrc) srcName = bb.name;
						if (bb.index == cloneDest) dstName = bb.name;
					}
					cout << "  " << cloneSrc << " (" << srcName << ") -> " << cloneDest << " (" << dstName << ")" << endl;
#endif


                    }
                }
            }
        }



#ifdef __UNROLL__
		cout << "————7.7.2 Iteration connections:————" << endl;
#endif
        
		for (int iter = 0; iter < loopCount - 1; iter++) {
			int srcTail = tailIndex;
			int destHeader = headerIndex;
			
			if (iter > 0) {
				if (origToClonesMap.find(tailIndex) != origToClonesMap.end() && 
					origToClonesMap[tailIndex].size() > static_cast<size_t>(iter-1)) {
					srcTail = origToClonesMap[tailIndex][iter-1];
				} else {
					cerr << "Warning: Using original tail node " << tailIndex 
						<< " for iteration " << iter << endl;
				}
			}
			
			if (origToClonesMap.find(headerIndex) != origToClonesMap.end() && 
				origToClonesMap[headerIndex].size() > static_cast<size_t>(iter)) {
				destHeader = origToClonesMap[headerIndex][iter];
			} else {
				cerr << "Warning: Using original header node " << headerIndex 
					<< " for iteration " << iter << endl;
			}
			
			if (srcTail < 0 || srcTail >= cfg->getVertexNum()) {
				cerr << "Error: Invalid source tail index: " << srcTail 
					<< " (max: " << cfg->getVertexNum() - 1 << ")" << endl;
				continue;
			}
			
			if (destHeader < 0 || destHeader >= cfg->getVertexNum()) {
				cerr << "Error: Invalid destination header index: " << destHeader 
					<< " (max: " << cfg->getVertexNum() - 1 << ")" << endl;
				continue;
			}
			
			cfg->addEdge(srcTail, destHeader);
			neVec->push_back({srcTail, destHeader});
			
#ifdef __UNROLL__
			string tailName = "", headerName = "";

			for (const auto& bb : *bbVec) {
				if (bb.index == srcTail) tailName = bb.name;
				if (bb.index == destHeader) headerName = bb.name;
			}

			cout << "  " << srcTail << " (" << tailName << ") -> " << destHeader << " (" << headerName << ")" << " [iter " << iter << "]" << endl;
#endif
		}
        


#ifdef __UNROLL__
		cout << "———— 7.7.3 Exit edges from last iteration clones————" << endl;
#endif
        int lastIterIndex = loopCount - 2; 
        if (lastIterIndex >= 0) {
            for (auto& exit : exitEdges) {
                int srcNode = exit.first;
                int cloneSrc = origToClonesMap[srcNode][lastIterIndex];
                
                for (int exitNode : exit.second) {
                    cfg->addEdge(cloneSrc, exitNode);
                    neVec->push_back({cloneSrc, exitNode});

#ifdef __UNROLL__
					string cloneSrcName, exitName;
					for (const auto& bb : *bbVec) {
						if (bb.index == cloneSrc) cloneSrcName = bb.name;
						if (bb.index == exitNode) exitName = bb.name;
					}
					cout << "  " << cloneSrc << " (" << cloneSrcName << ") -> " << exitNode << " (" << exitName << ")" << endl;
#endif

                }
            }
        }
        


#ifdef __UNROLL__
		cout << "————7.7.5 Removing original loop exit edges————" << endl;
#endif
        for (auto& exit : exitEdges) {
            int srcNode = exit.first;
            for (int exitNode : exit.second) {
                cfg->removeEdge(srcNode, exitNode);
				auto it = std::remove_if(neVec->begin(), neVec->end(), [&](const Edge& e) {
					return e.src == srcNode && e.dest == exitNode;
				});
				if (it != neVec->end()) {
					neVec->erase(it, neVec->end());
				}

#ifdef __UNROLL__
			string srcName, dstName;
			for (const auto& bb : *bbVec) {
				if (bb.index == srcNode) srcName = bb.name;
				if (bb.index == exitNode) dstName = bb.name;
			}
			cout << "  Removed: " << srcNode << " (" << srcName << ") -> " << exitNode << " (" << dstName << ")" << endl;
#endif

            }
        }
        
        auto it = find(beVec->begin(), beVec->end(), innermostEdge);
        if (it != beVec->end()) beVec->erase(it);
        processedLoops.insert(make_pair(headerIndex, tailIndex));
        

#ifdef __UNROLL__
		cout << "======== 7.8 After DAG Expansion: ========" << endl;

		cout << "[BBVec] BasicBlocks:" << bbVec->size() << endl;
		for (const auto& bb : *bbVec) {
			cout << "  Index: " << bb.index << ", Name: " << bb.name << endl;
		}

		cout << "[neVec] Normal Edges:" << neVec->size() << endl;
		for (const auto& e : *neVec) {
			string srcName = "", dstName = "";
			for (const auto& bb : *bbVec) {
				if (bb.index == e.src) srcName = bb.name;
				if (bb.index == e.dest) dstName = bb.name;
			}
			cout << "  " << e.src << " (" << srcName << ") -> " << e.dest << " (" << dstName << ")" << endl;
		}

		cout << "[beVec] Back Edges:" << beVec->size() << endl;
		for (const auto& e : *beVec) {
			string srcName = "", dstName = "";
			for (const auto& bb : *bbVec) {
				if (bb.index == e.src) srcName = bb.name;
				if (bb.index == e.dest) dstName = bb.name;
			}
			cout << "  " << e.src << " (" << srcName << ") -> " << e.dest << " (" << dstName << ")" << endl;
		}
#endif

    }
}




bool checkInUnreachableSet(string s, vector<string> *set) {
	for(int i = 0; i < set->size(); ++i) {
		if((*set)[i] == s) {
			return true;
		}
	}
	
	return false;
}




int main(int argc, char **argv)
{

	string CFGFullPath = argv[1];
	string BBSimplifiedFullPath = argv[2];
	string NodesFullPath = argv[3];
	
	if(CFGFullPath.find(".CFGinfo") == string::npos) {
		cout << "Error invalid CFG file type, first file is .CFGinfo file!" << endl;
		return -1;
	}
	
	if(BBSimplifiedFullPath.find(".BBSimplifiedinfo") == string::npos) {
		cout << "Error invalid BBSimplifiedinfo file type, second file is .BBSimplifiedinfo file!" << endl;
		return -1;
	}
	
	if(NodesFullPath.find(".Nodesinfo") == string::npos) {
		cout << "Error invalid Nodesinfo file type, second file is .Nodesinfo file!" << endl;
		return -1;
	}
	
	if(CFGFullPath.substr(0, CFGFullPath.find(".CFGinfo")) != BBSimplifiedFullPath.substr(0, BBSimplifiedFullPath.find(".BBSimplifiedinfo")) && CFGFullPath.substr(0, CFGFullPath.find(".CFGinfo")) != NodesFullPath.substr(0, NodesFullPath.find(".Nodesinfo"))) {
		cout << "Input files are not matched!" << endl;
		return -1;
	}
	
	ifstream nodes_in(NodesFullPath);
	if(!nodes_in.is_open()) {
		cout << "Error opening file " << NodesFullPath << endl;
		return -1;
	}
	
	vector<string> allNodeVec, traceNodeVec;
	string entryNode, exitNode;
	string nodes_src;
	int currLineNo = 0;
	while(getline(nodes_in, nodes_src)) {
		currLineNo++;
		stringstream ss;
		ss.str(nodes_src);
		string item;
		if(currLineNo == 1) {
			entryNode = nodes_src.substr(0, nodes_src.find("\t"));
			exitNode = nodes_src.substr(nodes_src.find("\t") + 1, nodes_src.length());
		}
		else {
			while (getline(ss, item, '\t')) {
				if(currLineNo == 2) {
					allNodeVec.push_back(item);
				}
				else if(currLineNo == 3) {
					traceNodeVec.push_back(item);
				}
			}
		}
	}
	
	if(traceNodeVec.empty()) {
		cout << "Error trace node set is empty!" << endl;
		return 0;
	}
	
	for(int i = 0; i < traceNodeVec.size(); ++i) {
		if(find(allNodeVec.begin(), allNodeVec.end(), traceNodeVec[i]) == allNodeVec.end()) {
			cout << "Error node (" << traceNodeVec[i] << ") is not in all node set!" << endl;
			return -2;
		}
	}
	
	vector<string> unreachableNodeVec;
	for(int i = 0; i < allNodeVec.size(); ++i) {
		if(find(traceNodeVec.begin(), traceNodeVec.end(), allNodeVec[i]) == traceNodeVec.end()) {
			unreachableNodeVec.push_back(allNodeVec[i]);
		}
	}
	
	if(unreachableNodeVec.size() > 0) {
		cout << "Unreachable nodes are:\t";
		for(int i = 0; i < unreachableNodeVec.size(); ++i) {
			cout << unreachableNodeVec[i] << "\t";
		}
		cout << endl;
	}
	else {
		cout << "Unreachable node set is empty." << endl;
	}


	ifstream cfg_in(CFGFullPath);
	if(!cfg_in.is_open()) {
		cout << "Error opening file " << CFGFullPath << endl;
		return -1;
	}
	
	map<string, unsigned> vertexMap;	
	queue<string> adjListQueue;			
	
	unsigned vertexIndex = 0;
	
	//!!!IMPORTANT: vertex index begins with 0 so that the following cycle detection algorithm can work
	string cfg_src;
	while(getline(cfg_in, cfg_src)) {			
		adjListQueue.push(cfg_src);
		
		stringstream ss;
		ss.str(cfg_src);
		string item;
		while(getline(ss, item, '\t')) {
			if(vertexMap.find(item) == vertexMap.end()) {
				vertexMap.insert(pair<string, unsigned>(item, vertexIndex));
				cout << vertexIndex << "\t" << item << endl;
				
				//!!!IMPORTANT: this statement should be at the end of this if within this loop
				vertexIndex++;
			}
		}		
	}
	
	cout << endl << "CFG has in total " << vertexMap.size() << " vertices." << endl;
	
	int edgeCount = 0;
	
	Graph cfg(vertexMap.size());
	
	while(!adjListQueue.empty()) {
		string tmpQueueLine = adjListQueue.front();
		adjListQueue.pop();
		
		vector<string> nodeVec;
		for(size_t p = 0, q = 0; p != tmpQueueLine.npos; p = q) {
			string splitStr = tmpQueueLine.substr(p + (p != 0), (q = tmpQueueLine.find('\t', p + 1)) - p - (p != 0));
			nodeVec.push_back(splitStr);
		}
		
		if(nodeVec.size() > 1) {
			if(!checkInUnreachableSet(nodeVec[0], &unreachableNodeVec)) {			
				for(int i = 1; i < nodeVec.size(); ++i) {
					if(!checkInUnreachableSet(nodeVec[i], &unreachableNodeVec)) {
						cfg.addEdge(vertexMap.find(nodeVec[0])->second, vertexMap.find(nodeVec[i])->second);
					}					
					edgeCount++;
				}
			}
		}
		
	}
	
	cout << "Pruned CFG has in total " << edgeCount << " edges." << endl << endl;
	


	vector<Edge> backEdgeVec, normalEdgeVec;
	
	while(cfg.isCyclic()) {
		cout << "Found back edge: " << cfg.getBackEdge()[0] << "-->" << cfg.getBackEdge()[1] << endl;
		cfg.removeEdge(cfg.getBackEdge()[0], cfg.getBackEdge()[1]);
		
		Edge be = { cfg.getBackEdge()[0], cfg.getBackEdge()[1] };
		backEdgeVec.push_back(be);
		
	}
	
	for(int i = 0; i < cfg.getVertexNum(); ++i) {
		for(list<int>::iterator j = cfg.getAdjList()[i].begin(); j != cfg.getAdjList()[i].end(); ++j) {
			Edge ne = { i, *j };
			normalEdgeVec.push_back(ne);
		}
	}
	
	//--------------------------------- DEBUG ------------------------------------------
	cout << "Entry:\t" << vertexMap.find(entryNode)->second << endl << "Exit:\t" << vertexMap.find(exitNode)->second << endl;
	
	cout << "Normal edges are:" << endl;
	
	for(int i = 0; i < normalEdgeVec.size(); ++i) {
		cout << normalEdgeVec[i].src << "-->" << normalEdgeVec[i].dest << endl;
	}
	
	cout << "Back edges are:" << endl;
	
	for(int i = 0; i < backEdgeVec.size(); ++i) {
		cout << backEdgeVec[i].src << "-->" << backEdgeVec[i].dest << endl;
	}
	//--------------------------------- DEBUG ------------------------------------------
	


	ifstream bbsimplified_in(BBSimplifiedFullPath);
	if(!bbsimplified_in.is_open()) {
		cout << "Error opening file " << BBSimplifiedFullPath << endl;
		return 1;
	}
	
	vector<struct BasicBlock> BBVec;
	string tmpBBName = "";
	int tmpIndex = -1;
	vector<string> tmpInstVec;
	int tmpLoopDepth = -1;
	vector<int> tmpLoopCountVec;			
	vector<int> tmpCurrStatusCounter;		
	
	string bbsimplified_src;
	bool isValidBB = false;
	while(getline(bbsimplified_in, bbsimplified_src)) {
		switch(getLineType(bbsimplified_src)) {


			case 0: {
				if(!tmpBBName.empty() && isValidBB) {
					if(tmpLoopDepth == -1) {
						tmpLoopDepth = 1;
						tmpLoopCountVec.push_back(1);
						tmpCurrStatusCounter.push_back(1);
					}
					struct BasicBlock currBB = { tmpBBName, tmpIndex, tmpInstVec, tmpLoopDepth, tmpLoopCountVec, tmpCurrStatusCounter, false };
					BBVec.push_back(currBB);
				}
				
				tmpBBName = "";
				tmpIndex = -1;
				tmpInstVec.clear();
				tmpLoopDepth = -1;
				tmpLoopCountVec.clear();
				tmpCurrStatusCounter.clear();
				isValidBB = false;
				
				if(vertexMap.find(bbsimplified_src) != vertexMap.end()) {
					isValidBB = true;
					tmpBBName = bbsimplified_src;
					tmpIndex = vertexMap.find(bbsimplified_src)->second;
				}
			} break;


			case 1: {
				bbsimplified_src.erase(0, 1); 
				tmpInstVec.push_back(bbsimplified_src);				
			} break;


			case 2: {
				bbsimplified_src.erase(0, 2); 
				if(bbsimplified_src.find("\t") == string::npos) {
					tmpLoopDepth = atoi(bbsimplified_src.c_str());
				}
				else { 
					size_t pos = bbsimplified_src.find("\t");
					tmpLoopDepth = atoi(bbsimplified_src.substr(0, pos).c_str());
					
					string predBBinfo = bbsimplified_src.substr(pos + 1, bbsimplified_src.length());
					stringstream ss;
					string item;
					ss.str(predBBinfo);
					int itemCount = 0;
					while(getline(ss, item, '\t')) {
						itemCount++;
						
						for(vector<struct BasicBlock>::iterator it = BBVec.begin(); it != BBVec.end(); ++it) {
							if(it->name == item) {
								assert(it->loopCountVec[0] > 0);
								tmpLoopCountVec.push_back(it->loopCountVec[0]);
								tmpCurrStatusCounter.push_back(it->loopCountVec[0]);
								break;
							}
						}
					}
					
					assert(itemCount == tmpLoopDepth - 1);
				}
			} break;


			case 3: {
				bbsimplified_src.erase(0, 3); 
				if(tmpLoopDepth == -1) {
					tmpLoopDepth = 1;
					tmpLoopCountVec.push_back(atoi(bbsimplified_src.c_str()));
					tmpCurrStatusCounter.push_back(atoi(bbsimplified_src.c_str()));
				}
				else {
					tmpLoopCountVec.insert(tmpLoopCountVec.begin(), atoi(bbsimplified_src.c_str()));
					tmpCurrStatusCounter.insert(tmpCurrStatusCounter.begin(), atoi(bbsimplified_src.c_str()));
					
				}
			} break;
			default: return -1;
		}
	}
	
	if(tmpLoopDepth == -1) {
		tmpLoopDepth = 1;
		tmpLoopCountVec.push_back(1);
		tmpCurrStatusCounter.push_back(1);
	}
	struct BasicBlock currBB = { tmpBBName, tmpIndex, tmpInstVec, tmpLoopDepth, tmpLoopCountVec, tmpCurrStatusCounter, false };
	BBVec.push_back(currBB);
	
#ifdef __DEBUG__
	for(int i = 0; i < BBVec.size(); ++i) {
		cout << "VecPos:" << i << "\tIndex:" << BBVec[i].index << "\tName:" << BBVec[i].name << "\tloopDepth:" << BBVec[i].loopDepth;
		for(int j = 0; j < BBVec[i].loopCountVec.size(); ++j) {
			cout << "\t" << BBVec[i].loopCountVec[j];
		}
		cout << "\t|\t";
		for(int j = 0; j < BBVec[i].currStatusCounter.size(); ++j) {
			cout << "\t" << BBVec[i].currStatusCounter[j];
		}
		cout << endl;
	}
#endif




	
	// generate trace, NOTE this store the real index of the BB
	vector<int> traceBBIndexVec;
	vector<int> traceBBIndexVec_HP; 

	// Assumption:	entry node has no back edges, find the first unvisited succBB of the entry node
	int entryBBVecPos, exitBBVecPos;
	bool entryFound = false;
	bool exitFound = false;
	for(int i = 0; i < BBVec.size(); ++i) {
		if(BBVec[i].name == entryNode) {
			entryBBVecPos = i;
			entryFound = true;
			break;
		}
	}
	for(int i = 0; i < BBVec.size(); ++i) {
		if(BBVec[i].name == exitNode) {
			exitBBVecPos = i;
			exitFound = true;
			break;
		}
	}
	
	if(!entryFound) {
		cout << "Error: cannot find vector pos for entryBB!" << endl;
		return -2;
	}
	
	if(!exitFound) {
		cout << "Error: cannot find vector pos for exitBB!" << endl;
		return -2;
	}

#ifdef __DEBUG__
	cout << "Entry BBVecPos:" << entryBBVecPos << " Name:" << BBVec[entryBBVecPos].name << " Index:" << BBVec[entryBBVecPos].index << endl;
	cout << "Exit BBVecPos:" << exitBBVecPos << " Name:" << BBVec[exitBBVecPos].name << " Index:" << BBVec[exitBBVecPos].index << endl;
#endif


	vector<struct BasicBlock> BBVec_Unroll = BBVec;
    vector<struct Edge> normalEdgeVec_Unroll = normalEdgeVec;
    vector<struct Edge> backEdgeVec_Unroll = backEdgeVec;


#ifdef __ORIGIN__
	traceBBIndexVec_HP.push_back(entryBBVecPos);
	updateBasicBlockFromIndex(BBVec[entryBBVecPos].index, &BBVec);

	int tmpSuccNodeIndex = BBVec[entryBBVecPos].index;
	stack<int> candidateNodeIndexStack;

	while(tmpSuccNodeIndex != BBVec[exitBBVecPos].index && !BBVec[exitBBVecPos].isVisited) {
		tmpSuccNodeIndex = findSuccNodeIndex(tmpSuccNodeIndex, &cfg, &normalEdgeVec, &backEdgeVec, &BBVec, BBVec[entryBBVecPos].index, &candidateNodeIndexStack);
		traceBBIndexVec_HP.push_back(tmpSuccNodeIndex);
		cout << "tmpSuccNodeIndex is " << tmpSuccNodeIndex << ", exitBB index is " << BBVec[exitBBVecPos].index << ", exitBB.isVisited is " << BBVec[exitBBVecPos].isVisited << endl;
	}
#endif

#ifdef __UNROLL__
	loopUnroll(&cfg, &normalEdgeVec_Unroll, &backEdgeVec_Unroll, &BBVec_Unroll, BBVec[entryBBVecPos].index);
	for (const auto& bb : BBVec_Unroll) {
		traceBBIndexVec.push_back(bb.index);
	}
#endif

	
	cout << endl << "Trace index is" << endl;
	for(int i = 0; i < traceBBIndexVec.size(); ++i) {
		cout << "\t" << traceBBIndexVec[i];
	}
	cout << endl;



	cout << endl << "Trace index is" << endl;
	for(int i = 0; i < traceBBIndexVec_HP.size(); ++i) {
		cout << "\t" << traceBBIndexVec_HP[i];
	}
	cout << endl;
	


	string conditionNum_BBSimplifiedinfo, conditionNum_Nodesinfo;
	
	string suffix_BBSimplifiedinfo = BBSimplifiedFullPath.substr(BBSimplifiedFullPath.find_last_of(".") + 1, BBSimplifiedFullPath.length());
	if(suffix_BBSimplifiedinfo.find("_") == string::npos) {
		conditionNum_BBSimplifiedinfo = "0";
	}
	else {
		conditionNum_BBSimplifiedinfo = suffix_BBSimplifiedinfo.substr(suffix_BBSimplifiedinfo.find("_") + 1, suffix_BBSimplifiedinfo.length());
	}
	
	string suffix_Nodesinfo = NodesFullPath.substr(NodesFullPath.find_last_of(".") + 1, NodesFullPath.length());
	if(suffix_Nodesinfo.find("_") == string::npos) {
		conditionNum_Nodesinfo = "0";
	}
	else {
		conditionNum_Nodesinfo = suffix_Nodesinfo.substr(suffix_Nodesinfo.find("_") + 1, suffix_Nodesinfo.length());
	}
	





	string OutFullPath = CFGFullPath.substr(0, CFGFullPath.find(".CFGinfo")) + ".Traceinfo";
	OutFullPath = OutFullPath + "_" + conditionNum_BBSimplifiedinfo + "_" + conditionNum_Nodesinfo;
	
	ofstream trace_out(OutFullPath, ofstream :: out | ofstream :: trunc);

	for(int i = 0; i < traceBBIndexVec.size(); ++i) {
		for(int j = 0; j < BBVec_Unroll.size(); ++j) {
			if(BBVec_Unroll[j].index == traceBBIndexVec[i]) {
				string blockName = BBVec_Unroll[j].name;
				size_t pos = blockName.find("_iter");
				if(pos != string::npos) {
					blockName = blockName.substr(0, pos);
				}
				trace_out << blockName << endl;
				break;
			}
		}
	}
	
	trace_out.close();


	string OutFullPath_HP = CFGFullPath.substr(0, CFGFullPath.find(".CFGinfo")) + ".Traceinfo_HP";
	OutFullPath_HP = OutFullPath_HP + "_" + conditionNum_BBSimplifiedinfo + "_" + conditionNum_Nodesinfo;

	ofstream trace_out_HP(OutFullPath_HP, ofstream :: out | ofstream :: trunc);

	for(int i = 0; i < traceBBIndexVec_HP.size(); ++i) {
		for(int j = 0; j < BBVec.size(); ++j) {
			if(BBVec[j].index == traceBBIndexVec_HP[i]) {
				trace_out_HP << BBVec[j].name << endl;
				break;
			}
		}
	}
	
	trace_out.close();
	
	return 0;
}
