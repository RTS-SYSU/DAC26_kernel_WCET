#!/bin/bash


FILE_PREPREFIX="bfs"   
FILE_PREFIX="BFS_1"   
INPUT_PATH="bench_cl/${FILE_PREPREFIX}/${FILE_PREFIX}/"
EXEC_PATH="cpile_file" 
BASE_PATH="bench_cl" 

# GPU CSV 路径
CYCLE_INFO_PATH="GPU_csv/QuadroK620/QuadroK620_alu.csv"
MEM_INFO_PATH="GPU_csv/QuadroK620/QuadroK620_mem.csv"

# 可选择执行的步骤（设置为1时执行，0时跳过）
gen_makeNodesinfo=0
gen_makeVaranalinfo=0
gen_makeBBRevisedinfo=0
gen_makeBBsimplifiedinfo=0
gen_makeTraceinfo=0
gen_makeTime=1

# 开关：设置为1时遍历所有二级子目录，设置为0时只处理指定路径，设置为2时遍历并创建空文件
PROCESS_ALL_SUBFOLDERS=0


./build_cpile.sh

if [ "$PROCESS_ALL_SUBFOLDERS" -eq 1 ]; then
  for lvl1 in bench_cl/*/; do
    [ -d "$lvl1" ] || continue
    for leaf in "$lvl1"*/; do
      [ -d "$leaf" ] || continue
      leaf_name=$(basename "$leaf")              # 如 111
      INPUT_PATH="${leaf%/}"                     # bench_cl/aaa/111
      FILE_PREFIX="$leaf_name"                   # 111

      echo "Processing directory: $INPUT_PATH (prefix=$FILE_PREFIX)"

      if [ "$gen_makeNodesinfo" -eq 1 ]; then
        "$EXEC_PATH/makeNodesinfo" \
          "${INPUT_PATH}/${FILE_PREFIX}.CFGinfo" \
          "${INPUT_PATH}/${FILE_PREFIX}.Backboneinfo" \
          "${INPUT_PATH}/${FILE_PREFIX}.Branchinfo"
        echo "Generated makeNodesinfo for $INPUT_PATH"
      fi

      if [ "$gen_makeVaranalinfo" -eq 1 ]; then
        "$EXEC_PATH/makeVaranalinfo" \
          "${INPUT_PATH}/${FILE_PREFIX}.Varinfo"
        echo "Generated makeVaranalinfo for $INPUT_PATH"
      fi

      if [ "$gen_makeBBRevisedinfo" -eq 1 ]; then
        "$EXEC_PATH/makeBBRevisedinfo" \
          "${INPUT_PATH}/${FILE_PREFIX}.BBinfo" \
          "${INPUT_PATH}/${FILE_PREFIX}.Meminfo" \
          "${INPUT_PATH}/${FILE_PREFIX}.SUPinfo"
        echo "Generated makeBBRevisedinfo for $INPUT_PATH"
      fi

      if [ "$gen_makeBBsimplifiedinfo" -eq 1 ]; then
        "$EXEC_PATH/makeBBsimplifiedinfo" \
          "${INPUT_PATH}/${FILE_PREFIX}.BBRevisedinfo"
        echo "Generated makeBBsimplifiedinfo for $INPUT_PATH"
      fi

      if [ "$gen_makeTraceinfo" -eq 1 ]; then
        "$EXEC_PATH/makeTraceinfo" \
          "${INPUT_PATH}/${FILE_PREFIX}.CFGinfo" \
          "${INPUT_PATH}/${FILE_PREFIX}.BBSimplifiedinfo" \
          "${INPUT_PATH}/${FILE_PREFIX}.Nodesinfo"
        echo "Generated makeTraceinfo for $INPUT_PATH"
      fi

      if [ "$gen_makeTime" -eq 1 ]; then
        "$EXEC_PATH/makeTime" \
          "${INPUT_PATH}/${FILE_PREFIX}.Traceinfo_0_0" \
          "${INPUT_PATH}/${FILE_PREFIX}.Programinfo" \
          "$CYCLE_INFO_PATH" \
          "$MEM_INFO_PATH" \
          "${INPUT_PATH}/${FILE_PREFIX}.BBSimplifiedinfo" \
          "${INPUT_PATH}/${FILE_PREFIX}.Traceinfo_HP_0_0" \
          0 0
        echo "Generated makeTime for $INPUT_PATH"
      fi
    done
  done
fi


if [ $PROCESS_ALL_SUBFOLDERS -eq 0 ]; then
    echo "Processing single file: $INPUT_PATH"

    if [ $gen_makeNodesinfo -eq 1 ]; then
        "$EXEC_PATH/makeNodesinfo" "${INPUT_PATH}/${FILE_PREFIX}.CFGinfo" "${INPUT_PATH}/${FILE_PREFIX}.Backboneinfo" "${INPUT_PATH}/${FILE_PREFIX}.Branchinfo"
        echo "Generated makeNodesinfo for ${FILE_PREFIX}"
    fi

    if [ $gen_makeVaranalinfo -eq 1 ]; then
        "$EXEC_PATH/makeVaranalinfo" "${INPUT_PATH}/${FILE_PREFIX}.Varinfo"
        echo "Generated makeVaranalinfo for ${FILE_PREFIX}"
    fi

    if [ $gen_makeBBRevisedinfo -eq 1 ]; then
        "$EXEC_PATH/makeBBRevisedinfo" "${INPUT_PATH}/${FILE_PREFIX}.BBinfo" "${INPUT_PATH}/${FILE_PREFIX}.Meminfo" "${INPUT_PATH}/${FILE_PREFIX}.SUPinfo"
        echo "Generated makeBBRevisedinfo for ${FILE_PREFIX}"
    fi

    if [ $gen_makeBBsimplifiedinfo -eq 1 ]; then
        "$EXEC_PATH/makeBBsimplifiedinfo" "${INPUT_PATH}/${FILE_PREFIX}.BBRevisedinfo"
        echo "Generated makeBBsimplifiedinfo for ${FILE_PREFIX}"
    fi

    if [ $gen_makeTraceinfo -eq 1 ]; then
        "$EXEC_PATH/makeTraceinfo" "${INPUT_PATH}/${FILE_PREFIX}.CFGinfo" "${INPUT_PATH}/${FILE_PREFIX}.BBSimplifiedinfo" "${INPUT_PATH}/${FILE_PREFIX}.Nodesinfo"
        echo "Generated makeTraceinfo for ${FILE_PREFIX}"
    fi

    if [ $gen_makeTime -eq 1 ]; then
        "$EXEC_PATH/makeTime" "${INPUT_PATH}/${FILE_PREFIX}.Traceinfo_0_0" "${INPUT_PATH}/${FILE_PREFIX}.Programinfo" "$CYCLE_INFO_PATH" "$MEM_INFO_PATH" "${INPUT_PATH}/${FILE_PREFIX}.BBSimplifiedinfo" "${INPUT_PATH}/${FILE_PREFIX}.Traceinfo_HP_0_0" 0 0
        echo "Generated makeTime for ${FILE_PREFIX}"
    fi
fi


if [ $PROCESS_ALL_SUBFOLDERS -eq 2 ]; then

    EXCLUDE_DIR="my_test"

    find / -type f \( -name "*.SUPinfo" -o -name "*.Programinfo" \) | while read file; do
        if [[ "$file" != *"/bench_cl"* ]] && [[ "$file" != *"/$EXCLUDE_DIR"* ]]; then
            echo "Deleting file: $file"
            rm "$file"
        else
            echo "Skipping file: $file"
        fi
    done

    echo "Cleanup completed."



fi

echo "Process completed."
