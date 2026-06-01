#!/bin/bash

# 定义源文件夹和目标文件夹
source_dir="../arodinia_3.1/opencl"
target_dir="bench_cl"

# 创建目标文件夹 bench_cl（如果不存在）
mkdir -p "$target_dir"

# 遍历源文件夹 opencl 下的每个子文件夹
for subfolder in "$source_dir"/*/; do
    # 提取子文件夹名称
    subfolder_name=$(basename "$subfolder")
    
    # 在目标文件夹中创建相应的子文件夹
    target_subfolder="$target_dir/$subfolder_name"
    mkdir -p "$target_subfolder"

    # 查找当前子文件夹中所有的 .cl 文件（包括在 kernel 子文件夹中）
    find "$subfolder" -type f -name "*.cl" | while read clfile; do
        # 复制找到的 .cl 文件到目标文件夹，并去除源路径的多余部分
        # 获取文件名（不包括路径）
        filename=$(basename -- "$clfile")

        # 复制文件到目标子文件夹
        cp "$clfile" "$target_subfolder/$filename"
        echo "Copied $clfile -> $target_subfolder/$filename"

        # 获取文件名（不包括路径和扩展名）
        basename="${filename%.*}"

        # 编译 .cl 文件为 .ll 文件
        output_ll="$target_subfolder/$basename.ll"
        clang -target nvptx -fno-discard-value-names -emit-llvm -S -O3 -o "$output_ll" "$target_subfolder/$filename"
        echo "Compiled $clfile -> $output_ll"
    done
done