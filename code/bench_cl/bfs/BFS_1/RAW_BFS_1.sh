#!/bin/bash

# ===== 用户配置部分 =====
kernel=BFS_1
#GPU_NAME="GeForceGTX645"
#GPU_NAME="GeForce940M"
GPU_NAME="QuadroK620"

# ===== 路径配置 =====
CSV_PATH="../../../GPU_csv"
CPILE_FILE_PATH="../../../cpile_file"
CYCLE_INFO_PATH="$CSV_PATH/$GPU_NAME/${GPU_NAME}_alu.csv"
MEM_INFO_PATH="$CSV_PATH/$GPU_NAME/${GPU_NAME}_mem.csv"
FILTERED_FILE="$CSV_PATH/$GPU_NAME/filtered_${kernel}.csve"


cd ../../..
./build_cpile.sh
cd bench_cl/bfs/BFS_1


if [ -f "${kernel}_PredExecTime_HPCAET.csv" ]; then
    mv "${kernel}_PredExecTime_HPCAET.csv" "${kernel}_PredExecTime_${GPU_NAME}_HPCAET.csv"
fi

if [ -f "${kernel}_PredExecTime_OURS.csv" ]; then
    mv "${kernel}_PredExecTime_OURS.csv" "${kernel}_PredExecTime_${GPU_NAME}_OURS.csv"
fi


# 最后一个参数是输出文件名
# 如果 ${kernel}_Result_${GPU_NAME}_HPCAET.csv 不存在，则执行生成
$CPILE_FILE_PATH/mz_result3 "$FILTERED_FILE" "${kernel}_PredExecTime_${GPU_NAME}_HPCAET.csv" "${kernel}_Result_${GPU_NAME}_HPCAET.csv"
$CPILE_FILE_PATH/mz_result3 "$FILTERED_FILE" "${kernel}_PredExecTime_${GPU_NAME}_OURS.csv" "${kernel}_Result_${GPU_NAME}_OURS.csv"


# ===== 绘图脚本调用 =====

RESULT_PATH="bench_cl/bfs/BFS_1"

# 传参格式：python3 we_draw.py et.csv [wcet.csv] et_idx wcet_idx（都是从1开始）
cd ../../.. 
 #python3 we_draw.py ${RESULT_PATH}/${kernel}_PredExecTime_${GPU_NAME}_HPCAET.csv ${RESULT_PATH}/${kernel}_PredExecTime_${GPU_NAME}_OURS.csv 7 7
 #python3 we_draw.py ${RESULT_PATH}/${kernel}_Result_${GPU_NAME}_HPCAET.csv 10 7
 python3 we_draw.py ${RESULT_PATH}/${kernel}_Result_${GPU_NAME}_OURS.csv 10 7
