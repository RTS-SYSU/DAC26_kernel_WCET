#!/bin/bash

output_dir="cpile_file"

plugins=("my_getCFGinfo" "my_getBackboneinfo" "my_getBranchinfo" "my_getMeminfo" "my_getBBinfo" "my_getVarinfo")

mkdir -p "$output_dir"

for plugin in "${plugins[@]}"; do
    src="${plugin}.cpp"
    so="${output_dir}/${plugin}.so"

    if [ ! -f "$so" ] || [ "$src" -nt "$so" ]; then
        echo "Compiling $plugin -> $so"
        clang++ -shared -o "$so" "$src" -fPIC `llvm-config --cxxflags --ldflags --libs`
    else
        echo "$plugin is up to date."
    fi
done

gpp_files=("makeNodesinfo" "makeVaranalinfo" "makeBBRevisedinfo" "makeBBsimplifiedinfo" "makeTraceinfo" "makeTime" "makeTime" "mz_result3" )

for file in "${gpp_files[@]}"; do
    src="${file}.cpp"
    exe="${output_dir}/${file}"

    if [ ! -f "$exe" ] || [ "$src" -nt "$exe" ]; then
        echo "Compiling $file -> $exe"
        g++ -o "$exe" "$src"
    else
        echo "$file is up to date."
    fi
done
