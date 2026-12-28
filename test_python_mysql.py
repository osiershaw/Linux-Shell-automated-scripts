import os
import pymysql

db = pymysql.connect(
    host="localhost",
    port=3306,
    user='root',
    password=os.getenv("DB_PASSWORD"),
    db='mysql',
    charset='utf8'
)

cursor=db.cursor()
cursor.execute('select version()')

data=cursor.fetchone()

print("数据库连接正确，该数据库版本是：%s"%data)
db.close()
