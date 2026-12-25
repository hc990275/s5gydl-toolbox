# 辅助助手工具箱（s5gydl.com）

基于官方 Kr-Script 上游仓库 `helloklf/kr-scripts`（master, commit b90f2cc，Kr-Script 4.0.5 之后修复版）构建的独立应用仓库（非 fork）。

- 框架：官方 Kr-Script 原版引擎（未做任何页面格式转换）
- 页面与脚本资源：放入 `assets/` 的原版工具箱资源（`usr/`、`kr-script.conf`、`executor.sh`、`kr-script/`、`Configuration_File/`）
- 包名：`s5gydl.com`（Java 包名仍为 `com.projectkr.shell`，与上游一致）
- 应用名：辅助助手工具箱
- 图标：使用 icon-src/app-icon-original.jpg 原图生成

## 构建方式

GitHub Actions（见 `.github/workflows/build.yml`）：
- JDK 11 + Gradle 6.1.1 + AGP 4.0.1（官方原构建配置）
- 安装 Android SDK 28 / build-tools 28.0.3
- 产出签名后的 release APK：`pio/build/outputs/apk/release/pio-release.apk`

每次 push 到 main 或手动运行 workflow 后，在 Actions 页面下载 artifact `s5gydl-toolbox-apk`。
