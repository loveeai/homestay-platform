# 民宿服务平台（Spring Boot）

基于 Spring Boot 的民宿服务平台，包含用户端、管理端与商家端，覆盖民宿信息、民宿推荐、房间类型、民宿预订、评价、收藏、新闻资讯与在线聊天等业务。

## 技术栈

- 后端：Spring Boot 2.2.2、MyBatis-Plus、MySQL、WebSocket
- 前端：Vue 2 + Element UI（`src/main/resources/admin` 管理端、`src/main/resources/front` 用户端）
- 构建：Maven、JDK 8
- 其他：集成多模型 AI 对话客户端（`com.llm.MultiModelAIClient`），可配置 OpenAI 兼容接口

## 项目结构

```
msfuwsr0rbwlw
├── db/msfuwsr0rbwlw.sql                 # 数据库脚本
├── pom.xml
└── src/main
    ├── java/com
    │   ├── controller/                  # 接口控制器（民宿、预订、房间、商家、用户、评价、聊天等）
    │   ├── service/ dao/ entity/        # 业务层、数据层、实体
    │   ├── config/ interceptor/ utils/  # 配置、拦截器、工具
    │   ├── ws/                          # WebSocket
    │   └── llm/                         # 多模型 AI 对话客户端
    └── resources
        ├── application.yml              # 配置文件
        ├── mapper/                      # MyBatis XML
        ├── admin/                       # 管理端源码与构建产物 dist
        ├── front/                       # 用户端源码与构建产物 dist
        └── static/upload/               # 演示图片与视频资源
```

## 运行步骤

1. 准备 JDK 8、Maven、MySQL（5.7 及以上）。
2. 创建数据库 `msfuwsr0rbwlw` 并导入 `db/msfuwsr0rbwlw.sql`。
3. 配置数据库连接（二选一）：
   - 设置环境变量 `DB_USERNAME`、`DB_PASSWORD`；
   - 或直接修改 `src/main/resources/application.yml` 中 `spring.datasource`。
4. 在项目根目录执行构建并启动：

   ```bash
   mvn clean package -DskipTests
   java -jar target/msfuwsr0rbwlw-0.0.1-SNAPSHOT.jar
   ```

   或直接 `mvn spring-boot:run`。

5. 访问地址（服务端口 8080）：

   - 管理端：`http://localhost:8080/msfuwsr0rbwlw/admin/dist/index.html#/login`
   - 用户端：`http://localhost:8080/msfuwsr0rbwlw/front/dist/index.html#/index/home`

## 演示账号

以下为数据库脚本中的演示账号，密码均为 `123456`：

| 账号 | 说明 |
| --- | --- |
| admin / admin | 超级管理员 |
| 004、005 等 | 用户端测试账号 |
| 107、105 等 | 商家端测试账号 |

> 演示账号仅用于本地运行，部署到公网前请修改密码并替换 `db/` 中的占位手机号。
