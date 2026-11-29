#!/bin/sh
# Uppcoder 用：FastAPI 栈默认是 uvicorn main:app，但这个 main 不是 FastAPI，
# 所以用 startup-app.sh 指定自己的启动命令。
# 这里启动的是 Cython 编好的 main.cpython-313-*.so（纯 Python 版编译，Python 3.13）。
# .so 不能直接 python3 x.so 运行，靠 -c 启动器 import 编译好的 main 模块再调 main()。
# PORT 没设置时默认 8000（Uppcoder 前置代理期望应用在 8000），设置了就用设置的。
# 纯版直接读 PORT 环境变量，跑明文 HTTP（Uppcoder 代理在前面终结 TLS）。
PORT=${PORT:-8000} exec python3 -c "import asyncio, main; asyncio.run(main.main())"
