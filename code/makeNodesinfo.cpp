#include <iostream>
#include <fstream>
#include <sstream>
#include <string>
#include <vector>
#include <set>
#include <list>
#include <queue>
#include <map>

using namespace std;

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
	list<int>::iterator removeIter;
	for(list<int>::iterator i = adj[a].begin(); i != adj[a].end(); ++i) {
		if(*i == b)
			removeIter = i;
	}
	adj[a].erase(removeIter);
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

string findNodeFromMap(map<string, unsigned> vertexMap, int index) {
	for(map<string, unsigned>::iterator it = vertexMap.begin(); it != vertexMap.end(); ++it) {
		if(it->second == index) {
			return it->first;
		}
	}
	return "";
}

int main(int argc, char **argv)
{
	string CFGFullPath = argv[1];
	string BackboneFullPath = argv[2];
	string BranchFullPath = argv[3];
	
	if(CFGFullPath.find(".CFGinfo") == string::npos) {
		cout << "Error invalid CFG file type, first file is .CFGinfo file!" << endl;
		return -1;
	}
	
	if(BackboneFullPath.find(".Backboneinfo") == string::npos) {
		cout << "Error invalid Backbone file type, second file is .Backboneinfo file!" << endl;
		return -1;
	}
	
	if(BranchFullPath.find(".Branchinfo") == string::npos) {
		cout << "Error invalid Branchinfo file type, second file is .Branchinfo file!" << endl;
		return -1;
	}
	
	if(CFGFullPath.substr(0, CFGFullPath.find(".CFGinfo")) != BackboneFullPath.substr(0, BackboneFullPath.find(".Backboneinfo")) && CFGFullPath.substr(0, CFGFullPath.find(".CFGinfo")) != BranchFullPath.substr(0, BranchFullPath.find(".Branchinfo"))) {
		cout << "Input files are not matched!" << endl;
		return -1;
	}	
	
	ifstream backbone_in(BackboneFullPath);
	if(!backbone_in.is_open()) {
		cout << "Error opening file " << BackboneFullPath << endl;
		return -1;
	}
	
	vector<string> backboneVec;
	string backbone_src;
	while(getline(backbone_in, backbone_src)) {
		stringstream ss;
		ss.str(backbone_src);
		string item;
		while (getline(ss, item, '\t')) {
			backboneVec.push_back(item);
		}
	}
	
	ifstream branch_in(BranchFullPath);
	if(!branch_in.is_open()) {
		cout << "Error opening file " << BranchFullPath << endl;
		return -1;
	}
	
	vector<string> unreachableNodeVec;
	string branch_src;
	while(getline(branch_in, branch_src)) {
		stringstream ss;
		ss.str(branch_src);
		string item;
		while (getline(ss, item, '\t')) {
			unreachableNodeVec.push_back(item);
		}
	}
	
	for(int i = 0; i < unreachableNodeVec.size(); ++i) {
		for(int j = 0; j < backboneVec.size(); ++j) {
			if(unreachableNodeVec[i] == backboneVec[j]) {
				cout << "Error unreachable node (" << unreachableNodeVec[i] << ") is backbone node!" << endl;
				return -1;
			}
		}
	}
	
	ifstream cfg_in(CFGFullPath);
	if(!cfg_in.is_open()) {
		cout << "Error opening file " << CFGFullPath << endl;
		return -1;
	}
	
	map<string, unsigned> vertexMap;
	queue<string> adjListQueue;
	
	unsigned vertexIndex = 0;
	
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
			for(int i = 1; i < nodeVec.size(); ++i) {
				cfg.addEdge(vertexMap.find(nodeVec[0])->second, vertexMap.find(nodeVec[i])->second);
				edgeCount++;
			}
		}
	}
	
	cout << "CFG has in total " << edgeCount << " edges." << endl << endl;
	
	while(cfg.isCyclic()) {
		cout << "Found back edge: " << cfg.getBackEdge()[0] << "-->" << cfg.getBackEdge()[1] << endl;
		cfg.removeEdge(cfg.getBackEdge()[0], cfg.getBackEdge()[1]);
	}
	
	set<string> traceNodeSet;
	
	if(backboneVec.size() == 1) {
		traceNodeSet.insert(backboneVec[0]);
	}
	else {	
		for(int i = 0; i < backboneVec.size() - 1; ++i) {
			cfg.printAllPaths(vertexMap.find(backboneVec[i])->second, vertexMap.find(backboneVec[i + 1])->second);
			
			list<list<int> > currPaths = cfg.getPathsList();
			int availablePathCount = 0;
			for(list<list<int> >::iterator i = currPaths.begin(); i != currPaths.end(); ++i) {
				bool isPathExecuted = true;
				for(list<int>::iterator j = i->begin(); j != i->end(); ++j) {
					for(int k = 0; k < unreachableNodeVec.size(); ++k) {
						if(findNodeFromMap(vertexMap, *j) == unreachableNodeVec[k]) {
							isPathExecuted = false;
							break;
						}
					}
				}
				
				if(isPathExecuted) {
					availablePathCount++;
					
					for(list<int>::iterator j = i->begin(); j != i->end(); ++j) {
						traceNodeSet.insert(findNodeFromMap(vertexMap, *j));
					}
				}
			}
			
			if(availablePathCount == 0) {
				cout << "No reachable path from " << vertexMap.find(backboneVec[i])->second << " to " << vertexMap.find(backboneVec[i + 1])->second << endl;	
				return -1;
			}
		}
	}
	
	string conditionNum;
	string suffix = BranchFullPath.substr(BranchFullPath.find_last_of(".") + 1, BranchFullPath.length());
	if(suffix.find("_") == string::npos) {
		conditionNum = "";
	}
	else {
		conditionNum = suffix.substr(suffix.find("_") + 1, suffix.length());
	}
	
	string OutFullPath = BackboneFullPath.substr(0, BackboneFullPath.find(".Backboneinfo")) + ".Nodesinfo";
	if(conditionNum == "") {
	}
	else {
		OutFullPath = OutFullPath + "_" + conditionNum;
	}

	ofstream nodes_out(OutFullPath, ofstream :: out | ofstream :: trunc);
	
	cout << endl << "Begin nodes:\t" << backboneVec[0];	
	cout << endl << "End nodes:\t" << backboneVec[backboneVec.size() - 1];
	
	nodes_out << backboneVec[0] << "\t" << backboneVec[backboneVec.size() - 1] << endl;
	
	cout << endl << "All nodes:\t";
	for(map<string, unsigned>::iterator it = vertexMap.begin(); it != vertexMap.end(); ++it) {
		cout << it->first << "\t";
		nodes_out << it->first << "\t";
	}
	cout << endl;
	nodes_out << endl;
	
	cout << "Trace nodes:\t";
	for(set<string>::iterator it = traceNodeSet.begin(); it != traceNodeSet.end(); ++it) {
		cout << *it << "\t";
		nodes_out << *it << "\t";
	}
	cout << endl;
	nodes_out << endl;
	
	nodes_out.close();
	
	return 0;
}
