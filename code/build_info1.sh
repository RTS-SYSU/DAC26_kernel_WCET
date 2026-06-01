#!/bin/bash


LL_FILE_PATH="bench_cl/hotspot3D/hotspotKernel.ll" 
SO_DIR="cpile_file"                    
BENCH_PATH="bench_cl" 

# 可选择生成的 .info 文件（设为 1 时生成，0 时跳过）
gen_CFGinfo=1
gen_Backboneinfo=1
gen_Branchinfo=1
gen_Meminfo=1
gen_BBinfo=1
gen_Varinfo=1

# 选择模式：
# 设置为 0 只处理 LL_FILE_PATH 指定的 .ll 文件
# 设置为 1 遍历 bench_cl 所有 .ll 文件
PROCESS_ALL_FILES=0

./build_cpile.sh


if [ $PROCESS_ALL_FILES -eq 1 ]; then
    find "$BENCH_PATH" -type f -name "*.ll" | while read ll_file; do
        echo "Processing $ll_file"

        if [ $gen_CFGinfo -eq 1 ]; then
            opt -load-pass-plugin "$SO_DIR/my_getCFGinfo.so" -passes=my_getCFGinfo -disable-output "$ll_file"
            echo "Generated CFGinfo for $ll_file"
        fi

        if [ $gen_Backboneinfo -eq 1 ]; then
            opt -load-pass-plugin "$SO_DIR/my_getBackboneinfo.so" -passes=my_getBackboneinfo -disable-output "$ll_file"
            echo "Generated Backboneinfo for $ll_file"
        fi

        if [ $gen_Branchinfo -eq 1 ]; then
            opt -load-pass-plugin "$SO_DIR/my_getBranchinfo.so" -passes=my_getBranchinfo -disable-output "$ll_file"
            echo "Generated Branchinfo for $ll_file"
        fi

        if [ $gen_Meminfo -eq 1 ]; then
            opt -load-pass-plugin "$SO_DIR/my_getMeminfo.so" -passes=my_getMeminfo -disable-output "$ll_file"
            echo "Generated Meminfo for $ll_file"
        fi

        if [ $gen_BBinfo -eq 1 ]; then
            opt -load-pass-plugin "$SO_DIR/my_getBBinfo.so" -passes=my_getBBinfo -disable-output "$ll_file"
            echo "Generated BBinfo for $ll_file"
        fi

        if [ $gen_Varinfo -eq 1 ]; then
            opt -load-pass-plugin "$SO_DIR/my_getVarinfo.so" -passes=my_getVarinfo -disable-output "$ll_file"
            echo "Generated Varinfo for $ll_file"
        fi
    done

else
    echo "Processing single file: $LL_FILE_PATH"

    if [ $gen_CFGinfo -eq 1 ]; then
        opt -load-pass-plugin "$SO_DIR/my_getCFGinfo.so" -passes=my_getCFGinfo -disable-output "$LL_FILE_PATH"
        echo "Generated CFGinfo for $LL_FILE_PATH"
    fi

    if [ $gen_Backboneinfo -eq 1 ]; then
        opt -load-pass-plugin "$SO_DIR/my_getBackboneinfo.so" -passes=my_getBackboneinfo -disable-output "$LL_FILE_PATH"
        echo "Generated Backboneinfo for $LL_FILE_PATH"
    fi

    if [ $gen_Branchinfo -eq 1 ]; then
        opt -load-pass-plugin "$SO_DIR/my_getBranchinfo.so" -passes=my_getBranchinfo -disable-output "$LL_FILE_PATH"
        echo "Generated Branchinfo for $LL_FILE_PATH"
    fi

    if [ $gen_Meminfo -eq 1 ]; then
        opt -load-pass-plugin "$SO_DIR/my_getMeminfo.so" -passes=my_getMeminfo -disable-output "$LL_FILE_PATH"
        echo "Generated Meminfo for $LL_FILE_PATH"
    fi

    if [ $gen_BBinfo -eq 1 ]; then
        opt -load-pass-plugin "$SO_DIR/my_getBBinfo.so" -passes=my_getBBinfo -disable-output "$LL_FILE_PATH"
        echo "Generated BBinfo for $LL_FILE_PATH"
    fi

    if [ $gen_Varinfo -eq 1 ]; then
        opt -load-pass-plugin "$SO_DIR/my_getVarinfo.so" -passes=my_getVarinfo -disable-output "$LL_FILE_PATH"
        echo "Generated Varinfo for $LL_FILE_PATH"
    fi
fi

echo "Process completed."
