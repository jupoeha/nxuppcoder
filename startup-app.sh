#!/bin/sh
# Uppcoder 用：FastAPI 栈默认是 uvicorn main:app，但这个 main 不是 FastAPI，
# 所以用 startup-app.sh 指定自己的启动命令。
# 这里启动的是 Cython 编好的 main.cpython-312-*.so（纯 Python 版编译）。
# .so 不能直接 python3 x.so 运行，靠 -c 启动器 import 编译好的 main 模块再调 main()。
# 纯版直接读 PORT 环境变量，跑明文 HTTP（Uppcoder 代理在前面终结 TLS）。
exec python3 -c "import asyncio, main; asyncio.run(main.main())"
