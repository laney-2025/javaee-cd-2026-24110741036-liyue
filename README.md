# 校园二手交易平台（campus-secondhand-market）

- **姓名**：李悦
- **学号**：24110741036
- **班级**：24软件工程1班
- **规定仓库名**：`javaee-cd-2026-24110741036-liyue`（`javaee-cd-2025-学号-姓名`，年份 2026、学号 24110741036、姓名拼音 liyue）
- **应提交的项目仓库地址**：`https://github.com/laney-2025/javaee-cd-2026-24110741036-liyue`（改名后生效）
- **现有线上仓库**：`https://github.com/laney-2025/campus-secondhand-market`（公开、内容完整，需在 GitHub Settings 改名为上面的规定仓库名）
- **课程设计题目**：校园二手交易平台（题目类别：电子商务与在线交易）
- **抽题编号**：待填写（以你本人签署的《选题确认单》/问卷星抽题编号为准，答辩开场需核对）

## 技术栈

全程固定 JavaEE8 技术基线，不引入 JakartaEE9+，不使用 Tomcat10+，代码中不出现 `jakarta.*` 包名：

| 组件 | 版本 | 说明 |
| --- | --- | --- |
| JDK | 8（1.8.0_191） | 本地编译，source/target 均为 Java8 |
| Maven | 3.9.14 | 构建 WAR |
| Servlet 规范 | javax.servlet-api 4.0.1（provided） | JavaEE8 / `javax.*` |
| JSP 规范 | javax.servlet.jsp-api 2.3.3（provided） | JavaEE8 / `javax.*` |
| 运行容器 | Tomcat 9.0.116 | 容器内 `tomcat:9.0-jdk11`，Java 11 向下兼容 Java8 字节码 |
| 数据库 | MySQL 8.0.46 | 容器 `mysql:8.0` |
| 部署 | Docker + Docker Compose | 双容器一键编排 |

## 核心功能与业务规则

- 用户注册/登录（`HttpSession` 会话管理，`EncodingAndAuthFilter` 统一编码与登录拦截）
- 商品列表、分类筛选、发布新商品、下单购买、我的订单
- 三条真实业务规则：
  1. 商品价格必须大于 0；
  2. 不能购买自己发布的商品；
  3. 已售（SOLD）商品不可重复下单。
- 分层结构：`Controller(GoodsServlet/OrderServlet/LoginServlet)` → `Service(GoodsService/OrderService)` → `DAO(GoodsDao/OrderDao)` → MySQL8 → JSP（JSTL/EL）。
- 健康检查页面 `health.jsp`，一键验证脚本 `scripts/verify-deploy.sh`。

## 目录说明

```
javaee-cd-2026-24110741036-liyue/
├─ README.md                     本文件：题目与抽题编号、技术栈、运行步骤、数据库初始化、目录说明、AI 工具使用声明
├─ AI_LOG.md                     AI 协作记录（时间、工具、目的、提示要点、产出摘要、采纳与修改）
├─ .gitignore                    排除编译产物、IDE 配置、数据库本地配置、密钥文件
├─ pom.xml                       Maven war 构建（JavaEE8 / javax.servlet-api 4.0.1）
├─ DEPLOY.md                     部署说明（环境前提、构建、启动、验证、故障分支）
├─ Dockerfile                    基于 tomcat:9.0-jdk11 部署 WAR
├─ docker-compose.yml            编排 db(mysql:8.0) 与 app，口令经 ${DB_PWD} 外置
├─ config/application.properties.example  数据库配置模板
├─ scripts/verify-deploy.sh      部署后一键验证脚本
├─ db/init.sql                   建库脚本与初始化数据脚本（一键建库，口令加盐哈希）
├─ sql/init.sql                  同上（兼容 sql/ 目录约定）
├─ src/main/java/com/campus/market/
│  ├─ entity/                    Goods、User、Order 实体
│  ├─ dao/                       GoodsDao、UserDao、OrderDao（PreparedStatement）
│  ├─ service/                   GoodsService、UserService、OrderService（业务规则）
│  ├─ web/                       HelloServlet、LoginServlet、LogoutServlet、GoodsServlet、OrderServlet
│  ├─ filter/                    EncodingAndAuthFilter（编码 + 登录拦截）
│  └─ util/                      DBUtil、BizException
├─ src/main/webapp/               login.jsp、goods_list.jsp、my_orders.jsp、health.jsp、WEB-INF/web.xml
└─ docs/
   ├─ 需求/需求规格说明书.md      用例图、用例描述、功能与非功能清单、验收标准
   ├─ 设计/架构设计说明书.md      分层图、模块图、部署图、ADR
   ├─ 设计/数据库设计说明书.md    表结构与字段说明
   ├─ 设计/接口清单.md            Servlet/URL 接口清单
   ├─ 测试/测试用例集.md          主要业务路径与异常路径用例
   ├─ 测试/测试报告.md            测试执行结果
   ├─ 测试/缺陷登记与回归记录.md  缺陷与回归记录
   ├─ 测试/安全自查表.md          安全自查项与已知局限
   ├─ 工程总结报告.md            工程总结与反思
   └─ 答辩/答辩PPT与演示脚本.md   答辩大纲、演示脚本与质询准备
```

## 数据库初始化说明

数据库名 `campus_market`，核心表 `t_goods`、`t_user`、`t_order`。MySQL 容器首次启动时通过数据卷自动执行 `db/init.sql` 完成建库与初始化数据；也可手动执行：

```bash
mysql -uroot -p"${DB_PWD}" < db/init.sql
```

数据库密码通过 `.env` 中的 `DB_PWD` 环境变量注入，`.env` 已加入 `.gitignore`，不入库、不明文存储。本地配置模板见 `config/application.properties.example`。

## 运行步骤

本地构建 WAR（JDK8 + Maven3.9.14）：

```bash
mvn clean package
```

一键部署（Docker Compose 编排 `db` 与 `app` 两容器）：

```bash
# 1. 在本地 .env 填写 DB_PWD（参考 .env.example / config/application.properties.example）
# 2. 启动数据库与应用
docker compose up -d --build

# 3. 验证部署
bash scripts/verify-deploy.sh localhost 8080
# 或
curl -I http://localhost:8080/campus-market/login.jsp   # 期望 HTTP/1.1 200 OK
```

浏览器访问 `http://localhost:8080/login.jsp`（WAR 部署为 ROOT；若改为 `campus-market.war` 则路径为 `/campus-market/login.jsp`），测试账号 `seller` / `buyer`，密码 `123456`。

## 部署方式入口

完整、可从零复现的部署指南见根目录 `DEPLOY.md`（环境前提、构建命令、数据库初始化、启动命令、验证访问方式、常见问题与故障分支）。

## 配对部署验证

本项目已由搭档**黄楚航**（GitHub: `HuangChuHang811`）在其本地环境按 `DEPLOY.md` 用 `docker compose up -d --build` 独立部署成功，未登录本人机器、未修改本人源码，完成容器部署、数据库初始化与外部访问验证。同时本人也在本地 Tomcat9.0.116（端口 8081）独立部署了搭档的 `JiaXiao-System` 项目并访问成功，双向部署确认完成。相关证据见实验六、实验七报告截图。

## 分支、提交与里程碑

- 分支模型：`main` 为可运行主干，`dev` 为集成分支，`feature/功能名` 为功能分支；功能完成经 Pull Request 合入 `dev`，节点验收后由 `dev` 合入 `main`。
- 提交信息格式：`类型(范围): 说明`，类型取 `feat` / `fix` / `refactor` / `docs` / `test` / `chore` 之一，说明写清做了什么、为什么做。
- 提交节奏：每周有效提交不少于 3 次，单次提交聚焦一件事，禁止末尾集中提交。
- 里程碑标签：`v0.1` 需求冻结、`v0.2` 架构评审通过、`v0.5` 中期版本、`v1.0` 答辩版本。

## AI 工具使用声明

本项目在实验四至八中使用 AI 辅助编程，坚持「AI 生成 → 人工审查 → 运行验证 → 记录冲突」流程，技术栈始终固定 JavaEE8 / `javax.*` + Tomcat9.0.116：

- 主要工具：通义灵码（TONGYI Lingma）IDE 插件 v2.4.1
- 辅助工具：DeepSeek-V3 网页版

AI 在版本问题上曾给出 `jakarta.servlet-api 5.0` 配 Tomcat10+、升级 SpringBoot3、硬编码数据库口令、跳过 Service 直接调用 DAO 等建议，均已识别并拒绝，详见 `AI_LOG.md` 与实验四至八报告。实验一至三未使用 AI 辅助。声明与实际提交、AI 协作记录一致。
