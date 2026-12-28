#!/bin/bash
# 功能：检查日志文件是否存在，统计ERROR行数，有错误返回非0退出码
# 用法：bash check_log.sh test.log
# 输出：错误数量 + 退出码

count=0
if ! test -e "$1"
    then 
	echo "this file does not exist"
	exit 1
else
	count=$(grep -c "ERROR" "$1")
	echo "错误的行数为:$count"

	if [ "$count" -gt 0  ]
	then
	    exit 1
	else
	    exit 0
	fi
fi
