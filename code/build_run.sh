#!/bin/bash



GPU_NAME="QuadroK620"
./build_cpile.sh

while read -r prefix kernel; do
    echo "prefix = $prefix, kernel = $kernel" >&2

    CSV_PATH="../../../GPU_csv"
    CPILE_FILE_PATH="../../../cpile_file"
    CYCLE_INFO_PATH="$CSV_PATH/$GPU_NAME/${GPU_NAME}_alu.csv"
    MEM_INFO_PATH="$CSV_PATH/$GPU_NAME/${GPU_NAME}_mem.csv"
    FILTERED_FILE="$CSV_PATH/$GPU_NAME/filtered_${kernel}.csve"
    PROGRAM_FILE="$kernel.Programinfo"

    cd bench_cl/$prefix/$kernel || exit 1


    if [[ -f "$PROGRAM_FILE" ]]; then
        re=$(sed -n '2p' "$PROGRAM_FILE")
        sh=$(sed -n '3p' "$PROGRAM_FILE")
    else
        echo "PROGRAM_FILE 不存在: $PROGRAM_FILE"
        exit 1
    fi

    if [[ ! -f "$FILTERED_FILE" ]]; then
        echo "FILTERED_FILE 不存在: $FILTERED_FILE"
        exit 1
    fi

    col_count=$(head -n 1 "$FILTERED_FILE" | awk -F'\t' '{print NF}')


    start_time=$(date +%s)

    while IFS=$'\t' read -r col1 col2 col3 col4 col5; do
        if [[ $col_count -eq 3 ]]; then
            global="$col1"
            local="$col2"
            actual="$col3"
        elif [[ $col_count -eq 4 ]]; then
            bound="$col1"
            global="$col2"
            local="$col3"
            actual="$col4"
        elif [[ $col_count -eq 5 ]]; then
            sop="$col1"
            bound="$col2"
            global="$col3"
            local="$col4"
            actual="$col5"
        else
            echo "未知列数: $col_count"
            exit 1
        fi

        echo -n > "$kernel.Programinfo"
        echo -e "$global\t$local" >> "$kernel.Programinfo"
        echo -e "$re" >> "$kernel.Programinfo"
        echo -e "$sh" >> "$kernel.Programinfo"

        "$CPILE_FILE_PATH/makeTime" \
            "$kernel.Traceinfo_0_0" \
            "$kernel.Programinfo" \
            "$CYCLE_INFO_PATH" \
            "$MEM_INFO_PATH" \
            "$kernel.BBSimplifiedinfo" \
            "$kernel.Traceinfo_HP_0_0" \
            0 0

    done < "$FILTERED_FILE"


    end_time=$(date +%s)
    elapsed_time=$((end_time - start_time))
    echo "执行 $prefix/$kernel 整个循环的用时: $elapsed_time 秒"

    if [ -f "${kernel}_FAST_TEST.csv" ]; then
        mv "${kernel}_FAST_TEST.csv" "${kernel}_FAST.csv"
    fi

    if [ -f "${kernel}_HPCAET_TEST.csv" ]; then
        mv "${kernel}_HPCAET_TEST.csv" "${kernel}_HPCAET.csv"
    fi

    if [ -f "${kernel}_OURALL_TEST.csv" ]; then
        mv "${kernel}_OURALL_TEST.csv" "${kernel}_OURALL.csv"
    fi

    cd ../../..


done < bench.csv

