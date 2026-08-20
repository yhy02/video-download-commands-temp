# 哔哩哔哩 & YouTube 视频下载命令（临时备忘）

> 临时仓库，汇总 Windows / Ubuntu 击剑视频下载命令。  
> 源文件：`/media/yhy/新加卷1/哔哩哔哩和YouTube下载命令.txt` + Cursor 实测命令（2026-08-20）

---

## 环境前提（Ubuntu / YouTube）

| 项目 | 值 |
|------|-----|
| yt-dlp | `/home/yhy/.local/bin/yt-dlp`（建议 ≥ 2026.08.19） |
| 代理 | `http://127.0.0.1:7897`（Clash 等，需能访问 youtube.com） |
| 升级 yt-dlp | `python3 -m pip install -U yt-dlp` |

---

## Ubuntu — 击剑比赛 1080p 单条下载（推荐）

**默认输出目录（比赛视频）：**

```text
/media/yhy/新加卷1/Fencing_Source_Videos/Fencing_Source_Videos/Fencing_Source_Videos/Competition_比赛视频
```

**单条 YouTube（1080p / H.264 / AAC）：**

```bash
PROXY=http://127.0.0.1:7897 \
OUT_DIR="/media/yhy/新加卷1/Fencing_Source_Videos/Fencing_Source_Videos/Fencing_Source_Videos/Competition_比赛视频" \
bash "/home/yhy/FencingAI/00_Project_程序源码/VideoReviewer_视频审核/videos/tools/download_fencing_video.sh" \
  "https://www.youtube.com/watch?v=VIDEO_ID"
```

**等价手写命令（与上面脚本一致）：**

```bash
/home/yhy/.local/bin/yt-dlp \
  --proxy http://127.0.0.1:7897 \
  --extractor-args "youtube:player_client=tv_embedded" \
  --retries 10 --fragment-retries 20 --concurrent-fragments 4 \
  -f "bestvideo[height<=1080][vcodec^=avc1]+bestaudio[acodec^=mp4a]/bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/bestvideo[height<=1080]+bestaudio/best" \
  --merge-output-format mp4 \
  --postprocessor-args "ffmpeg:-c:v libx264 -preset fast -crf 20 -c:a aac -b:a 192k -movflags +faststart" \
  -o "/media/yhy/新加卷1/Fencing_Source_Videos/Fencing_Source_Videos/Fencing_Source_Videos/Competition_比赛视频/%(title)s [%(id)s].%(ext)s" \
  "https://www.youtube.com/watch?v=VIDEO_ID"
```

**新下载先入 Inbox 再整理：**

```bash
OUT_DIR="/media/yhy/新加卷1/Fencing_Source_Videos/00_Inbox_新下载" \
PROXY=http://127.0.0.1:7897 \
bash "/home/yhy/FencingAI/00_Project_程序源码/VideoReviewer_视频审核/videos/tools/download_fencing_video.sh" \
  "https://www.youtube.com/watch?v=VIDEO_ID"
```

---

## Ubuntu — 批量下载 YouTube

**list.txt** 每行一个 URL，然后：

```bash
PROXY=http://127.0.0.1:7897 \
/home/yhy/.local/bin/yt-dlp \
  --proxy http://127.0.0.1:7897 \
  --extractor-args "youtube:player_client=tv_embedded" \
  -a "/media/yhy/新加卷1/list.txt" \
  -f "bestvideo[height<=1080][vcodec^=avc1]+bestaudio[acodec^=mp4a]/bestvideo[height<=1080]+bestaudio/best" \
  --merge-output-format mp4 \
  --postprocessor-args "ffmpeg:-c:v libx264 -preset fast -crf 20 -c:a aac -b:a 192k -movflags +faststart" \
  -P "/media/yhy/新加卷1/Fencing_Source_Videos/Fencing_Source_Videos/Fencing_Source_Videos/Competition_比赛视频" \
  -o "%(title)s [%(id)s].%(ext)s"
```

---

## Ubuntu — 简易最高画质（旧命令，仍可用）

下载到 tmp：

```bash
/home/yhy/.local/bin/yt-dlp \
  -f "bestvideo+bestaudio" \
  --merge-output-format mp4 \
  -o "/media/yhy/新加卷1/tmp_download/%(title)s.%(ext)s" \
  "https://www.youtube.com/watch?v=VIDEO_ID"
```

批量（旧）：

```bash
/home/yhy/.local/bin/yt-dlp \
  -a "/media/yhy/新加卷1/list.txt" \
  -f "bv*+ba/b" \
  --merge-output-format mp4 \
  -P "/media/yhy/新加卷1/tmp_download" \
  -o "%(title)s.%(ext)s"
```

---

## Ubuntu — 后处理

```bash
# 转 OpenPose 标准 60fps 1080p
ffmpeg -i input.mp4 -r 60 -vf scale=1920:1080 output.mp4

# 抽帧做 YOLO 训练
ffmpeg -i input.mp4 -vf fps=5 frames/img_%05d.jpg
```

---

## Windows — B 站（BBDown）

```bat
cd /d D:\BBDown
BBDown "https://www.bilibili.com/video/BVxxxxxx"
```

**批量：**

```bat
cd /d D:\BBDown
BBDown --batch list.txt --work-dir D:\FencingVideos\Original -q max
```

**CMD 逐行：**

```bat
for /f "delims=" %i in (list.txt) do BBDown "%i"
```

---

## Windows — YouTube（yt-dlp）

**最高画质：**

```bat
yt-dlp -f "bestvideo+bestaudio" --merge-output-format mp4 "https://www.youtube.com/watch?v=VIDEO_ID"
```

**批量 list.txt：**

```bat
yt-dlp -a list.txt -f "bv*+ba/b" --merge-output-format mp4 -P D:\FencingVideos
```

**击剑专用（固定输出目录）：**

```bat
yt-dlp -a list.txt -f "bv*+ba/b" --merge-output-format mp4 -o "D:\FencingVideo\%(title)s.%(ext)s"
```

---

## 实测记录（2026-08-20）

| 视频 | ID | 分辨率 | 大小 |
|------|-----|--------|------|
| Maxime Pianfette v Sebastien Patrice ICN GP Final | a6KDh64ZyAY | 1920×944 @60fps | ~303 MB |
| Sebastien Patrice v Fares Ferjani T4 ICN 2026 | V2LYnTTVg1A | 1920×962 @60fps | ~261 MB |

**踩坑：**

- 直连 YouTube 会超时，必须开代理 `7897`
- 旧版 yt-dlp 1080p 易 403；升级后加 `--extractor-args "youtube:player_client=tv_embedded"`
- 360p 兜底：去掉 tv_embedded，用 `android,web` 客户端（画质低）

---

## 相关项目脚本

```text
FencingAI/00_Project_程序源码/VideoReviewer_视频审核/videos/tools/
  download_fencing_video.sh   # 单条
  fencing_download_format.sh  # 格式参数
  download_saberview.sh       # SaberView 频道批量
```
