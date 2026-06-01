#include <iostream>
#include <fstream>
#include <vector>
#include <map>
#include <set>
#include <sstream>
#include <algorithm>
#include <cctype>

using namespace std;

struct VarInfo {
    string type;
    string var_name;
    string basic_block;
    string instr_id;
    string pred_str;
    vector<string> preds;
};

struct CacheEntry {
    set<string> sources;
    set<string> source_preds;
    int status;
};

map<string, VarInfo> global_map;
map<string, CacheEntry> cache_map;

vector<string> split(const string &s) {
    vector<string> tokens;
    string token;
    istringstream tokenStream(s);
    while (tokenStream >> token) {
        tokens.push_back(token);
    }
    return tokens;
}

void trace(const string& var, set<string>& sources, set<string>& source_preds) {
    if (cache_map.find(var) != cache_map.end()) {
        CacheEntry& entry = cache_map[var];
        if (entry.status == 2) {
            sources = entry.sources;
            source_preds = entry.source_preds;
            return;
        } else if (entry.status == 1) {
            cerr << "Cycle detected at variable: " << var << endl;
            sources.clear();
            source_preds.clear();
            return;
        }
    } else {
        CacheEntry new_entry;
        new_entry.status = 0;
        cache_map[var] = new_entry;
    }

    if (global_map.find(var) == global_map.end()) {
        cerr << "Undefined variable: " << var << endl;
        sources.clear();
        source_preds.clear();
        cache_map[var].status = 2;
        return;
    }

    cache_map[var].status = 1;

    vector<string> preds = global_map[var].preds;
    set<string> src, src_pred;

    bool all01 = true;
    for (const string& p : preds) {
        if (p == "0" || p == "1") {
            src_pred.insert(p);
        } else {
            all01 = false;
            set<string> s, sp;
            trace(p, s, sp);
            src.insert(s.begin(), s.end());
            src_pred.insert(sp.begin(), sp.end());
        }
    }

    if (all01) {
        src.insert(var);
    }

    cache_map[var].sources = src;
    cache_map[var].source_preds = src_pred;
    cache_map[var].status = 2;

    sources = src;
    source_preds = src_pred;
}

int main(int argc, char* argv[]) {
    if (argc != 2) {
        cerr << "Usage: " << argv[0] << " <input_file.Varinfo>" << endl;
        return 1;
    }

    string input_file = argv[1];
    if (input_file.size() < 9 || input_file.substr(input_file.size() - 8) != ".Varinfo") {
        cerr << "Error: Input file must have .Varinfo suffix" << endl;
        return 1;
    }

    ifstream fin(input_file);
    if (!fin.is_open()) {
        cerr << "Error: Unable to open input file: " << input_file << endl;
        return 1;
    }

    string output_file = input_file.substr(0, input_file.size() - 8) + ".VarAnalinfo";
    ofstream fout(output_file);
    if (!fout.is_open()) {
        cerr << "Error: Unable to create output file: " << output_file << endl;
        return 1;
    }

    string line;
    vector<VarInfo> all_vars;
    while (getline(fin, line)) {
        vector<string> parts;
        istringstream lineStream(line);
        string part;
        while (getline(lineStream, part, '\t')) {
            parts.push_back(part);
        }

        if (parts.size() < 5) {
            cerr << "Skipping invalid line: " << line << endl;
            continue;
        }

        VarInfo info;
        info.type = parts[0];
        info.var_name = parts[1];
        info.basic_block = parts[2];
        info.instr_id = parts[3];
        info.pred_str = parts[4];
        info.preds = split(info.pred_str);

        global_map[info.var_name] = info;
        all_vars.push_back(info);
    }
    fin.close();

    for (const VarInfo& info : all_vars) {
        set<string> sources, source_preds;
        trace(info.var_name, sources, source_preds);

        int known_flag = 1;
        for (const string& sp : source_preds) {
            if (sp != "1") {
                known_flag = 0;
                break;
            }
        }

        string sources_str, source_preds_str;
        for (const string& s : sources) {
            if (!sources_str.empty()) sources_str += " ";
            sources_str += s;
        }
        for (const string& sp : source_preds) {
            if (!source_preds_str.empty()) source_preds_str += " ";
            source_preds_str += sp;
        }

        fout << info.type << "\t"
             << info.var_name << "\t"
             << info.basic_block << "\t"
             << info.instr_id << "\t"
             << info.pred_str << "\t"
             << sources_str << "\t"
             << source_preds_str << "\t"
             << known_flag << endl;
    }

    fout.close();
    cout << "Analysis completed. Output file: " << output_file << endl;
    return 0;
}
