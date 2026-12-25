# 游金麻将 AI Pro MAX V5.0 — 初始 SwiftUI 项目

这是可继续开发的 SwiftUI 源码和云端构建配置，不是已签名或已安装的 IPA。

## 当前内容
- `project.yml`：XcodeGen 项目配置
- `.github/workflows/ios-build.yml`：GitHub Actions macOS/Xcode 自动构建流程
- `Sources/`：SwiftUI 界面与基础麻将规则引擎
- `Tests/`：基础单元测试

## 网页上传（无需先安装 Git）
1. 在 GitHub 创建仓库。
2. 解压 ZIP。
3. 在仓库页面选择 Add file -> Upload files。
4. 将解压后的文件和 `.github` 隐藏目录中的 workflow 一起上传。
5. 提交到 `main` 分支。
6. 打开 Actions，选择 `Build iOS app (unsigned)`，点击 Run workflow。
7. 构建成功后，在运行记录的 Artifacts 下载 `YoujinMahjongAI-unsigned-IPA`。

注意：`.github` 是隐藏目录。若 Windows 文件资源管理器不显示隐藏项目，请在“查看”中打开“隐藏的项目”。

## 签名和安装
Actions 产物是未签名 IPA，不能直接安装。后续可在 Windows 上使用 Sideloadly 和自己的 Apple Account 进行签名安装。免费账号安装有效期、设备数量及刷新规则以工具和 Apple 当前限制为准。

## 当前实现范围
当前为初始原型：数牌模型、金牌数量通配、标准 4 面子 + 1 对胡牌检查、基础听牌检查和简单出牌候选排序。
红中花牌不计入数牌手牌；实际补花流程、完整房规计分、跟臭、杠牌时序、特殊胡型、剩余牌精确统计、OCR 和完整 AI 决策仍需继续实现和验证。
