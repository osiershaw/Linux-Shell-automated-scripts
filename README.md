# Linux & MySQL 自动化巡检脚本集

用于练习 Linux/Shell 自动化巡检与 Python 数据库连通性检查的脚本集合，适用于软件测试、实施、运维助理等场景的日常环境检查。

## 项目结构

```text
.
├── check_log.sh            # 日志 ERROR 检查脚本
├── test.log                # 测试日志样例
├── test_mysql.sh           # MySQL 服务状态检测脚本（4种方式）
├── test_python_mysql.py    # Python 连接 MySQL 校验脚本
└── README.md
```
---

### ⚠️ 复制完 README 后，顺手改这 3 处代码

**1. `test_python_mysql.py` 改成环境变量读密码**（最重要，防泄露）

```python
import os
import pymysql

password = os.getenv("DB_PASSWORD", "your_password")

db = pymysql.connect(
    host="localhost",
    port=3306,
    user="root",
    password=password,
    db="mysql",
    charset="utf8"
)

cursor = db.cursor()
cursor.execute("select version()")
data = cursor.fetchone()

print("数据库连接正确，该数据库版本是：%s" % data)
db.close()
