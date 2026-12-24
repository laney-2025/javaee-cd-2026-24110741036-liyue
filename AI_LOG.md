# AI 协作记录（AI_LOG）

- 姓名：李悦　学号：24110741036
- 工具：通义灵码（TONGYI Lingma）IDE 插件 v2.4.1；辅助 DeepSeek-V3 网页版
- 技术基线：JavaEE8 / `javax.*` + Tomcat9.0.116 + JDK8 + Maven3.9.14 + MySQL8.0.46
- 纪律：实验一至三未使用 AI；实验四起使用，坚持「AI 生成 → 人工审查 → 运行验证 → 记录冲突」，所有 AI 输出经审查与运行验证后才写入报告结论。

| 时间（阶段） | 工具 | 目的 | 提示要点 | 产出摘要 | 采纳 / 修改情况 |
| --- | --- | --- | --- | --- | --- |
| 实验四 | 通义灵码 v2.4.1 | 生成 Servlet/DAO 片段 | 使用 `javax.servlet.*`，兼容 Tomcat9.0.116，JavaEE8 分层 | 生成 `GoodsServlet` 与 `GoodsDao` 初稿 | 修改后采纳：AI 在 `doPost` 中直接 `new GoodsDao().insert(g)` 跳过 Service，改为 `service.addGoods(g)`，保证业务校验不被绕过 |
| 实验四 | 通义灵码 v2.4.1 | 版本兼容性核对 | 询问 Servlet API 与 Tomcat 版本匹配 | 建议升级 `jakarta.servlet-api 5.0` 配 Tomcat10+ | 拒绝：违反 JavaEE8 基线， Tomcat9.0.116 无 `jakarta.*` 类，会导致 ClassNotFoundException；坚持 `javax.servlet-api 4.0.1` |
| 实验五 | DeepSeek-V3 | 生成 Dockerfile 草稿与部署命令 | 基于 Tomcat9 镜像部署 WAR，MySQL8 容器 | `Dockerfile` 与 `docker-compose.yml` 初稿 | 修改后采纳：基于 `tomcat:9.0-jdk11`，数据库口令由 `${DB_PWD}` 环境变量注入而非硬编码；删除 AI 建议的明文口令 |
| 实验五 | DeepSeek-V3 | 订单业务代码审查 | 正确性/安全性/可维护性三层审查 | `OrderService.placeOrder` 业务规则实现 | 审查后采纳并补充三条规则：价格大于 0、不买自己商品、已售不可重复下单，使用 PreparedStatement 防注入 |
| 实验六 | 通义灵码 v2.4.1 | 部署搭档项目端口冲突排查 | 8080 被占用如何切换端口 | 建议修改 `server.xml` Connector port | 未使用 AI 辅助排查，自行通过 `netstat` 与 `server.xml` 定位，端口改为 8081；确认搭档 SSM 项目底层为 `javax.servlet 4.0.1`，未突破基线 |
| 实验七 | 通义灵码 v2.4.1 | 部署加固建议（口令外置与环境变量加密） | 如何避免 Dockerfile/compose 明文口令，是否需要对环境变量再做加密 | AI 建议：① 删除 Dockerfile 中明文 `ENV DB_PASSWORD` 行，改由 `docker-compose.yml` 的 `environment: DB_PWD: ${DB_PWD}` 运行时注入，真实值存本地 `.env`（已入 `.gitignore`）；② 另建议引入对称加密工具对 `.env` 再加密 | ① 采纳口令外置：理由是不改 Servlet/JSP 代码，仅改配置传递方式，JavaEE8/`javax.*` 与 Tomcat9.0.116 运行时依赖不变，本地 Java8 字节码兼容容器 Java11；`docker compose config` 显示口令来自 `${DB_PWD}`、yml 无字面值，清空 `.env` 中 `DB_PWD` 启动即报变量缺失，验证生效。② 拒绝额外加密 `.env`：理由是课程演示需保证搭档照 `DEPLOY.md` 可一键复现，引入加密工具增加部署门槛且密钥管理本身成为新风险，故只做外置不做二次加密 |
| 实验七 | 通义灵码 v2.4.1 | 部署加固建议（一键验证与健康检查） | 搭档部署后如何自动验证应用与数据库就绪 | AI 建议新增 `scripts/verify-deploy.sh` 检查 `health.jsp` 的 `Application: UP`、`Database: UP` 与 `login.jsp` HTTP 200，并给 `db` 服务加 healthcheck | 采纳并验证：`bash scripts/verify-deploy.sh localhost 8080` 输出 `[OK] 应用 UP`、`[OK] 数据库 UP`、`login.jsp HTTP 200`、`[OK] 登录页可访问`；该脚本弥补了实验八反思中「db 未就绪导致连接失败」的问题，属本次部署加固第 2 项 |
| 实验七 | DeepSeek-V3 | 部署决策说明润色 | 300—500 字，说明 Docker 选型与坚持 JavaEE8+Tomcat9 理由 | 决策说明草稿 | 修改后采纳：核对技术细节，确保版本口径（本地 JDK8 编译、容器 Java11 向下兼容）准确 |
| 实验八 | 通义灵码 v2.4.1 | AI 使用总结与课程总结 | 总结 500—800 字、反思 300—500 字 | 方法论总结草稿 | 修改后采纳：补充「AI 在版本上给过两次错」与给下一届的警告，突出工程纪律 |
