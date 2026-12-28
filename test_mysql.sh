#!/bin/bash

echo "方法1"

if [ `netstat -tunlp|grep mysql |wc -l` -gt  "0"  ]
    then
        echo "MYSQL is running."
else
	echo "MYSQL is stopped."
	systemctl start mysql 2>/dev/null || systemctl start mysqld
fi

echo "方法2"

if [ `ss -tunlp|grep mysql |wc -l` -gt  "0"  ]
    then
        echo "MYSQL is running."
else
        echo "MYSQL is stopped."
        systemctl start mysql 2>/dev/null || systemctl start mysqld
fi

echo "方法3"

if [ `lsof -i tcp:3306|wc -l` -gt  "0"  ]
    then
        echo "MYSQL is running."
else
        echo "MYSQL is stopped."
        systemctl start mysql 2>/dev/null || systemctl start mysqld
fi

echo "方法4"

python3 /home/osier/test_python_mysql.py

if [ "$?" -eq 0  ]
    then
	echo "MYSQL is running."
else
	echo "MYSQL is stopped."
	systemctl start mysql 2>/dev/null || systemctl start mysqld
fi
