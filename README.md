# myRepositories
use for learning，use for sharing
# Shell & MySQL 自动化巡检练习

## check_log.sh
检查日志文件是否存在，统计 ERROR 行数。有错误返回退出码 1，无错误返回 0。

用法：
```bash
bash check_log.sh test.log
```

## test_mysql.sh
```bash
通过 netstat、ss、lsof、Python pymysql 四种方式判断 MySQL 是否运行，未运行则尝试启动。
```

## test_python_mysql.py
```bash
使用 pymysql 连接 MySQL 并查询版本号。密码自行替换，运行前请替换或设置环境变量 DB_PASSWORD。
```

---

### 两个小提醒

- `test_mysql.sh` 里 `systemctl start mysql` 在 CentOS 7 上服务名通常是 `mysqld`（`systemctl start mysqld`）。如果本机装的是 MariaDB 则可能是 `mariadb`，跑不通就换。
- `test_mysql.sh` 用了反引号 `` `...` ``，能跑，但以后建议用 `$()`，更现代、可读性更好。

传完把仓库链接或截图发我，我帮你看一眼有没有漏文件、README 是否合格。
