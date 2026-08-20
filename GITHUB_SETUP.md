# 推送到 GitHub（一次性）

本地仓库已准备好：`~/video-download-commands-temp`

## 方法 A：gh 一键创建并推送（推荐）

```bash
# 1. 登录（需代理时可加 HTTPS_PROXY=http://127.0.0.1:7897）
/home/yhy/.local/bin/gh auth login --hostname github.com --git-protocol ssh --web

# 2. 创建远程仓库并推送
cd ~/video-download-commands-temp
/home/yhy/.local/bin/gh repo create yhy02/video-download-commands-temp \
  --public \
  --description "临时：哔哩哔哩/YouTube 击剑视频下载命令备忘" \
  --source=. --remote=origin --push
```

## 方法 B：网页建空仓库 + git push

1. 打开 https://github.com/new
2. 仓库名：`video-download-commands-temp`，Public，**不要**勾选 README
3. 执行：

```bash
cd ~/video-download-commands-temp
git push -u origin main
```

远程地址已配置为：`git@github.com:yhy02/video-download-commands-temp.git`
