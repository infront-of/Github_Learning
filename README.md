# GitHub 学习模板（从零开始）

> 目标：学会「建仓库 → 日常更新维护 → 在任意电脑拉取继续干活」的完整流程。
> 本目录就是一个可以**边读边练**的模板，所有命令都可以直接复制粘贴到 PowerShell 里跑。

---

## 0. 先分清两个概念

| 名称 | 是什么 | 装在哪里 |
|------|--------|----------|
| **Git** | 版本控制**软件**，负责记录每次改动 | 你的电脑（已安装 ✓） |
| **GitHub** | 用 Git 的**网站**，把仓库存到云端，方便多设备/多人协作 | 云端 github.com |

一句话：**Git 管本地版本，GitHub 管云端备份和同步。**

---

## 1. 一次性配置 Git（在你的电脑上只做一次）

打开 PowerShell，在任意目录执行（把引号里的内容换成你自己的）：

```powershell
git config --global user.name "你的GitHub用户名"
git config --global user.email "你的GitHub注册邮箱"
git config --global init.defaultBranch main
git config --global core.autocrlf true
```

检查是否配置成功：

```powershell
git config --global --list
```

> 💡 `init.defaultBranch main` 让新仓库默认分支叫 `main`（GitHub 现在的主流命名）。
> 💡 `core.autocrlf true` 是 Windows 专用设置，避免换行符 CRLF/LF 引发一堆无意义改动。

也可以直接运行本目录里的 `setup-git.ps1` 脚本来交互式配置。

### 1.1 我用 Google 账号登录 GitHub，邮箱该填什么？

用 Google 账号登录只是 GitHub 的一种**登录方式**，Git 配置不受影响。但署名邮箱要满足一个条件：**必须是你的 GitHub 账号里已验证的邮箱**，否则提交不会关联到你的 GitHub 主页（没有头像、不计入贡献图）。

查找方法（保持 Google 账号登录状态）：

1. 打开 https://github.com/settings/emails
2. 你会看到账号绑定的邮箱（通常就是你的 Gmail），确认状态是 **Verified**（已验证）。
3. 如果勾选了 **Keep my email addresses private**（隐藏邮箱），页面会显示一个类似
   `12345678+用户名@users.noreply.github.com` 的地址——**用这个地址更安全**，别用真实 Gmail。

然后配置：

```powershell
git config --global user.name "你的GitHub用户名"
git config --global user.email "上一步找到的邮箱"
```

> ✅ `user.name` 建议填 **GitHub 用户名**（不是 Google 显示名），这样提交能准确关联到你的 GitHub 主页。
> ✅ 如果勾选了隐藏邮箱，用 `...@users.noreply.github.com` 那个地址最稳妥。
> ⚠️ **不要把 Google 账号密码填到 Git 的任何地方**——`git push` 从来不用登录密码，身份认证要用 PAT 或 SSH 密钥，见 [`03-多电脑协作.md`](./03-多电脑协作.md)。

配置好后验证一次：随便提交并 push，去 GitHub 仓库页面点开那条提交，看作者头像是否链接到你的主页。如果是一个默认灰色头像且不链接，说明邮箱不匹配，回到 https://github.com/settings/emails 把该邮箱添加并验证。

---

## 2. 在 GitHub 上创建远程仓库

1. 打开 https://github.com/new 并登录。
2. 填写：
   - **Repository name**：例如 `my-first-repo`
   - **Description**（可选）：一句话描述
   - 勾选 **Add a README file**（新手强烈建议勾上）
   - **Add .gitignore**：可以先不选，本模板已经给你准备了一份
   - **License**：可以先选 `None`
3. 点 **Create repository**。

创建完成后，仓库页面会给你一个绿色的 **`<> Code`** 按钮，点开能看到仓库地址：
- **HTTPS 地址**：`https://github.com/你的用户名/my-first-repo.git`（新手推荐）
- **SSH 地址**：`git@github.com:你的用户名/my-first-repo.git`（配置密钥后推荐）

> 📌 本模板重点用 **HTTPS + Personal Access Token** 的方式，因为它在任何电脑上都能用，不需要先配密钥。

---

## 3. 两种起步方式（二选一）

### 方式 A：先把云端仓库拉到本地（推荐新手）

适合：你已经在 GitHub 上建好了仓库（含 README）。

```powershell
# 先切到一个你放项目的目录，比如 G:\
cd G:\

# 克隆（把云端仓库完整下载到本地）
git clone https://github.com/你的用户名/my-first-repo.git

# 进入仓库
cd my-first-repo
```

### 方式 B：本地先建，再推到 GitHub

适合：你本地已经写好了一些文件，想传上去。

```powershell
# 进入你的项目目录（这里用本模板目录举例）
cd G:\GitHub_test

# 初始化为 Git 仓库
git init

# 关联远程仓库（把地址换成你自己的）
git remote add origin https://github.com/你的用户名/my-first-repo.git

# 确认关联成功
git remote -v
```

> ⚠️ 如果第 1 步在 GitHub 建仓库时勾了 **Add a README**，且选方式 B，第一次推送前要先执行
> `git pull origin main --allow-unrelated-histories` 把两边的历史合并，否则会被拒绝。

---

## 4. 日常更新维护（最核心的循环）

记住这 5 个命令，80% 的日常操作就够了：

```
git status   →  git add   →  git commit   →  git pull   →  git push
 （看状态）      （暂存）      （提交）        （先拉）       （上传）
```

### 4.1 查看状态

```powershell
git status
```

红色 = 改动还没暂存；绿色 = 已暂存，等待提交。

### 4.2 暂存改动

```powershell
# 暂存单个文件
git add README.md

# 暂存所有改动（最常用）
git add .

# 查看已暂存的内容
git diff --staged
```

### 4.3 提交改动（写一个有意义的说明）

```powershell
git commit -m "添加登录页面的表单验证"
```

> ✅ 好习惯：每次提交只做一件事，说明写清楚「做了什么、为什么」。

### 4.4 拉取最新 + 推送

```powershell
# 先拉取（防止别人/另一台电脑改过，导致冲突）
git pull

# 再推送到 GitHub
git push
```

如果是第一次推送某个分支：

```powershell
git push -u origin main
```

`-u` 会记住上游分支，之后直接 `git push` / `git pull` 即可。

### 4.5 完整示例：改一个文件并上传

```powershell
# 1. 改文件（随便用编辑器改点内容）
# 2. 看一眼改了什么
git status

# 3. 暂存
git add .

# 4. 提交
git commit -m "更新示例说明"

# 5. 同步（先拉后推）
git pull
git push
```

---

## 5. 在任意一台电脑上拉取继续任务

这是你最关心的场景。流程如下：

### 5.1 新电脑第一次：克隆

```powershell
cd G:\
git clone https://github.com/你的用户名/my-first-repo.git
cd my-first-repo
```

> 🔑 **HTTPS 方式每次 push 都要身份验证**。GitHub 已从 2023 年起不再支持「密码」推送，
> 需要用 **Personal Access Token（个人访问令牌，PAT）**，或者配置 SSH 密钥。
> 两种方式的完整配置见 [`03-多电脑协作.md`](./03-多电脑协作.md)。

### 5.2 换电脑继续干活的标准动作

**开始工作前先 pull（拉取最新）：**

```powershell
git pull
```

**工作结束后 push（上传）：**

```powershell
git add .
git commit -m "完成了某某功能"
git push
```

只要遵守「**开工先 pull，收工先 commit 再 push**」，多台电脑就能无缝接力。

### 5.3 防止冲突的小技巧

- 不要在两台电脑上**同时**改同一个文件的同一处。
- 长时间没 pull 时，先 `git pull` 再动手。
- 如果 `git pull` 报冲突，打开冲突文件，会看到 `<<<<<<<`、`=======`、`>>>>>>>` 标记，手动保留想要的内容后：

```powershell
git add 冲突的文件名
git commit -m "解决合并冲突"
git push
```

---

## 6. 分支（进阶但很有用）

分支让你在不影响主线（`main`）的情况下开发新功能：

```powershell
# 查看分支
git branch

# 新建并切换到分支
git switch -c feature/login

# 在分支上改东西、提交...
git add .
git commit -m "开发登录功能"

# 推送分支到 GitHub
git push -u origin feature/login

# 回到主分支
git switch main

# 合并分支到 main（先确保 main 是最新的）
git pull
git merge feature/login
git push
```

在 GitHub 网页上，通常用 **Pull Request（PR）** 来合并分支，方便代码审查。

---

## 7. 命令速查表

见 [`命令速查表.md`](./命令速查表.md)，打印出来贴墙上都行。

---

## 8. 本模板文件说明

| 文件 | 用途 |
|------|------|
| `README.md` | 主教程（你正在看的） |
| `01-快速开始.md` | 5 分钟极简上手版 |
| `02-提交分支与合并.md` | 讲透 commit / branch / merge / main 的概念与关系 |
| `03-多电脑协作.md` | Token / SSH 密钥配置、多电脑接力细节 |
| `命令速查表.md` | 常用命令速查 |
| `setup-git.ps1` | 交互式配置 Git 用户名邮箱的脚本 |
| `demo-workflow.ps1` | 一键演练「增 → 改 → 提交」流程的练习脚本 |
| `.gitignore` | 忽略文件示例（不要提交的东西写这里） |
| `examples/` | 用来练习的示例文件 |

---

## 9. 建议的学习顺序

1. 先读 [`01-快速开始.md`](./01-快速开始.md)，跑通一遍最小流程。
2. 回到本文件，按第 1~5 节系统操作一遍。
3. 理解底层概念：读 [`02-提交分支与合并.md`](./02-提交分支与合并.md)。
4. 配置多电脑：读 [`03-多电脑协作.md`](./03-多电脑协作.md)。
5. 平时把 [`命令速查表.md`](./命令速查表.md) 当字典查。

祝你玩转 GitHub！有问题可以对照速查表排查，常见报错及解决办法都在各文档末尾。
