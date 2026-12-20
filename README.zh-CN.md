# bigduu Homebrew tap

维护和 agent 协作遵循 [AGENTS.md](AGENTS.md) 与
[本仓库完整统一交付流程](docs/delivery-workflow.md) 和
[Actions 审查](docs/ci-workflow-audit.md)。
测试由候选 PR 完成，main 保存接受的版本、URL 和哈希，不在合并后重跑同一套验收。
自动更新器保留对精确候选的可靠原生验收。
[#24/PR25](https://github.com/bigduu/homebrew-tap/pull/25) 已合入原始审计认证：自动 PR 的
额外触发复用已成功的 Unit 和双架构安装结果；普通 PR 仍实际运行这些检查。

更新器先只读扫描稳定发布元数据，并校验固定的简牍 Linux 源码包摘要。明确无变化时，跳过 Unit、创建 PR、
快照上传及原生检查；缺失、未知结果或扫描失败会使 job 失败，不能默认为无变化。
存在候选时先运行一次 Unit，再由 prepare 独立重读并完整校验当前下载后创建 PR。
扫描只决定路由，不授予发布或合并资格；现有手动完整 `probe` 和原件证明契约保持不变。

[PR26](https://github.com/bigduu/homebrew-tap/pull/26) 的原始更新器
[run40430189865](https://github.com/bigduu/homebrew-tap/actions/runs/40430189865) 四个
prepare/双架构/merge job 已通过；[附加 PR 工作流](https://github.com/bigduu/homebrew-tap/actions/runs/40430245940)
因等待批准过期，实际为零 jobs。保留该失败，不能称为 PR 证明已通过，也不能当作产品失败。
之后两次绿色定时运行只是旧定义下仍执行 Unit 的无变化运行，不代表新扫描或未来候选已验收。

[English](README.md) · [简体中文](README.zh-CN.md)

这个 tap 用来安装 Bamboo 桌面预览版、[Bodhi AI](https://github.com/bigduu/Bodhi-AI)，以及 [简牍 Jiandu](https://github.com/bigduu/Jiandu)、[Nova](https://github.com/bigduu/Nova) 和 [Magpie](https://github.com/bigduu/Magpie) 命令行工具。

## Bamboo 桌面预览版（Lotus Native）

适用于 Apple Silicon 和 macOS 14 及以上版本。[预览包](https://github.com/bigduu/lotus-next/releases) 内含原生客户端、Bamboo 本地引擎和 Chromium，无需 Node.js 或 WebView。如果此前手动安装过 `Bamboo.app`，请先将原副本移出“应用程序”文件夹。

```sh
brew tap bigduu/tap
brew install --cask bigduu/tap/bamboo
```

安装后在“应用程序”里打开 **Bamboo**。预览版使用 ad hoc 签名，尚未通过 Apple 公证。Cask 保留原签名和 macOS 下载隔离标记。如果系统阻止首次打开，请参阅 [Apple 说明](https://support.apple.com/zh-cn/102445)，仅在确认下载可信后继续。

每个预览版本通过独立 PR 审核，不参与稳定版自动更新。新版本合入后，依次运行 `brew update` 和 `brew upgrade --cask bigduu/tap/bamboo`。使用 `brew uninstall --cask bigduu/tap/bamboo` 卸载应用会保留用户数据，也不会移除 Bodhi 或 Bamboo 命令行工具。

## Bodhi AI 和命令行工具

```sh
brew tap bigduu/tap
brew trust bigduu/tap
brew install --cask bigduu/tap/bodhi
```

Homebrew 要求显式信任第三方 tap，才能加载其中的 formula 依赖。`brew trust bigduu/tap` 会信任这个 tap，包括它以后发布的包。

Bodhi cask 支持 Apple Silicon（arm64），安装已发布的 Bodhi DMG，以及预编译的 `jiandu` 和 `nova` 命令行工具。这些包无需 Rust 或 LLVM 工具链。两个命令行工具由 Homebrew 单独管理，可以通过 `brew upgrade` 更新。需要 Telegram/飞书桥接时可单独安装 Magpie。

首次启动时，Bodhi 会从官方组件目录下载并校验 Bamboo 和 Lotus Next。目录为当前平台提供浏览器运行时时，Bodhi 也会一并安装。参见 [Bodhi 组件下载说明](https://github.com/bigduu/Bodhi-AI/blob/main/README.zh-CN.md#轻量版组件下载)。

如果只想安装其中一个命令行工具，使用完整名称即可，Homebrew 会为这次安装信任该条目：

```sh
brew tap bigduu/tap
brew install bigduu/tap/nova     # 仅限 macOS；安装 Nova 的 release 压缩包
brew install bigduu/tap/jiandu   # 在 macOS 上安装简牍的预编译通用发行包
brew install bigduu/tap/magpie   # macOS / Linux x86_64；Bamboo 的 IM 桥接
```

可以用 `jiandu --help`、`nova --version` 和 `magpie --version` 检查已安装的工具。从简牍 0.3.0 起，`--session-id` / `--project-id` 是可选默认值，宿主可以在每次 MCP 调用时传入身份；安装它不会启动后台服务，也不会配置任何 MCP 宿主。Nova CLI 同样需要单独配置宿主，并且电脑操作需要 macOS 权限。从 Nova 0.3.0 起，macOS 上的 `nova mcp` 需要另外安装同版本的 Nova.app（开发预览版，不在本 tap 里），并把屏幕录制与辅助功能权限授给该应用。

**当前版本的签名情况：**Bodhi `2026.9.20` 是 ad-hoc 签名，没有公证票据。安装 cask 时，Homebrew 会自动移除已安装 Bodhi 应用的下载隔离标记（quarantine），在保留 hardened runtime 的同时用 ad-hoc 签名在本机重新签名，并校验签名。这和 Bodhi 自签脚本是同一种本地变通方法；下载的 DMG 经过校验和验证，本身不会被修改。`spctl` 仍会拒绝这个应用，因为 ad-hoc 签名不是 Developer ID 签名。这个流程跳过了 Gatekeeper 基于隔离标记的首次启动评估，升级后可能需要重新授予 macOS 隐私权限。等 Bodhi 发布 Developer ID 签名并公证的 DMG 后，应删除 cask 的 postflight 步骤（进度见 [Bodhi #75](https://github.com/bigduu/Bodhi-AI/issues/75)）。

Nova formula 只安装命令行程序。单独发布的 Nova.app 压缩包标注为仅供开发使用，不包含在这个 cask 中。简牍把用户记忆保存在它自己的数据根目录下；卸载 formula 不会删除这些数据。

维护者：只有在上游 release 资产最终确定后，才更新 cask 和 formula 的版本。从 release 资产复制 SHA-256 值，并在合并前校验下载的字节。修改 Bodhi cask 时，请在两种 macOS 架构上测试。

## 自动更新 tap

`Update tap releases` 工作流每六小时检查一次 Bodhi、简牍 Jiandu、Nova 的最新公开稳定 release，也可以在 `main` 手动运行。三包都匹配时只读退出；拒绝降级，以及同版本下载摘要被替换的情况。Bodhi 按已审查 cask 选择的全部 DMG，以及简牍和 Nova 的 macOS 通用 CLI 压缩包，都必须匹配 release 资产摘要。Linux 单独安装简牍时使用 Rust 编译固定版本的发布源码。更新器在版本未变时也会下载该源码包并校验摘要。当前 ARM-only cask 只选择确切的 ARM DMG，历史双架构 cask 仍要求两种 DMG。版本更新保留原架构契约、依赖和安装行为，缺少所选资产就停止。

出现新版本时，更新器先解析每个上游 tag 对应的确切源码提交，并下载校验所选资产，再创建一个 `automation/tap-<release-identity>` PR，更新必要的 cask/formula 版本、URL 和哈希，并在上游版本升级时重置相应的 formula revision。快照固定三包的 release 身份、tap 基线、PR head 和候选 tree。同一次工作流在 Apple Silicon 和 Intel 上对这个确切候选运行正常 tap 的 audit、下载和安装检查；合并前再次核对 release、下载内容、PR head/base、review 和 required checks。版本更新始终经过 PR，不直接推送 `main`。

PR 正文记录原始 run/prepare attempt 的定位信息。只读检查从确切的可信 PR base 加载校验器，核对 workflow ID/路径、仓库、main 上的定时/手动控制器、不可变快照和实时候选，再要求原始 Unit 和对应架构安装 job 成功。定位信息或 bot 分支名称本身不能取得复用资格；缺失、外来、过期、失败和 skipped 证据都不能通过。原有检查名与 `Tap Acceptance` 汇总只承认实际通过的检查或认证后的原始成功结果。首次落地校验器的人类 PR 仍运行真实 Unit 和原生安装检查；可信 base 含有校验器后才启用自动复用。

如果自动更新器先合并了 PR，只读复核会确认机器人合并的是同一个 PR，main 仍指向这次压缩合并的提交，唯一父提交是准备时的基线，文件树与已验证的候选版本完全一致。关闭但未合并的 PR 无法通过。更新器在合并前仍要求 PR 处于打开状态且基线未变。

证据检查只等待 prepare/native jobs，不等待更新器最终 merge 或整个 run 完成，因此待批准的 PR 不会造成这种循环依赖。只重试 merge 时保留原始快照 attempt 和成功的原生结果；只重试失败架构时保留成功的另一架构，并核对该失败目标最新一次 attempt 的真实结果。重新执行 prepare 则必须使用新定位信息与快照。历史快照保留旧合并契约，但不能充当新自动 PR 证据。

检查在安装 postflight 前只读挂载已下载的 Bodhi DMG，校验应用原始签名，只准入当前有效的 ad-hoc 签名。出现 Developer ID/证书签名或未知签名状态时会停止更新，要求维护者先迁移临时 quarantine/签名 workaround，再接受该版本。

无需 PAT 或新增 secret。仓库管理员需要启用 **Settings → Actions → General → Allow GitHub Actions to create and approve pull requests**。工作流默认权限保持只读，只有更新器的 prepare 和 merge job 申请 `contents: write` 与 `pull-requests: write`。校验器只增加 Actions 和 PR 的读取权限。`GITHUB_TOKEN` PR 工作流未启动或等待批准时，更新器仍保留自身的真实检查；required checks 和分支保护继续约束合并，此变更不会修改保护规则或绕过待完成检查。

如果校验中 release 或 PR 发生变化、检查失败、review 要求修改，工作流会停止并保留 PR。修复后重新运行更新器。当 `main` 已前进，后续运行可以安全刷新自身 bot 创建、且 diff 能完全由已准入 release 重建的候选：用指定旧 head 的 force-with-lease 更新后重新执行两种架构检查，保留人类修改和 requested changes。存在其他自动 release PR、过期孤立分支或对应 release PR 已被关闭时，需要维护者检查：关闭过期 PR、删除对应自动分支，再重新运行。更新器不会撤销维护者关闭 PR 的决定。

GitHub 合并接口只能原子校验 PR head，没有 expected-base 参数。更新器在合并请求前紧邻检查 `main`，并核对实际落地的 tree；如果最终 API 调用间隙有其他提交推进基线，会报告失败。分支删除也在 DELETE 前读回确切已审核 SHA，该接口没有 compare-and-swap 参数。分支已删除视为清理成功；读到 head 已移动时保留分支。

维护者检查：

```sh
node --test scripts/*.test.cjs
actionlint .github/workflows/check.yml .github/workflows/check-tap.yml .github/workflows/update-tap.yml
node scripts/tap-update.cjs probe # 只读检查，使用已有 gh 登录状态
```

用户机器上的 `brew update` 用来刷新 tap 元数据；使用 `brew upgrade --cask bigduu/tap/bodhi` 升级应用，再用 `brew upgrade bigduu/tap/jiandu bigduu/tap/nova` 升级两个配套工具。

## 许可证

本 tap 的 formula、cask 和文档采用 [MIT 许可证](./LICENSE)。所安装的软件保留各自的许可证。
