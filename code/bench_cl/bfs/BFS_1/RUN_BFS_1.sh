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

# ===== 运行时间统计 =====
start_time=$(date +%s)

# ===== 遍历每一行 =====
while IFS=$'\t' read -r global local actualTime; do
    echo -n > $kernel.Programinfo
    
    echo -e "$global\t$local" >> $kernel.Programinfo
    echo -e "\t16" >> $kernel.Programinfo
    echo -e "\t\t0" >> $kernel.Programinfo

    $CPILE_FILE_PATH/makeTime $kernel.Traceinfo_0_0 $kernel.Programinfo $CYCLE_INFO_PATH $MEM_INFO_PATH $kernel.BBSimplifiedinfo $kernel.Traceinfo_HP_0_0 0 0
done < "$FILTERED_FILE"

end_time=$(date +%s)
elapsed_time=$((end_time - start_time))
echo "执行整个循环的用时: $elapsed_time 秒"

# ===== 重命名与匹配结果 =====
# mv ${kernel}_PredExecTime.csv ${GPU_NAME}_${kernel}_PredExecTime.csv
# $CPILE_FILE_PATH/mz_result3 "$FILTERED_FILE" ${GPU_NAME}_${kernel}_PredExecTime.csv
# mv result_${kernel}.csv ${GPU_NAME}_${kernel}_result.csv

# ===== 绘图脚本调用 =====
# cd ../../.. 
# python3 we_draw.py
