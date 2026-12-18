@echo off
setlocal

chcp 65001

REM 提示用户输入油管视频网址
set /p url=请输入油管视频网址：

REM 检查输入是否为空
if "%url%"=="" (
  echo 错误：请输入油管视频网址。
  pause
  exit /b 1
)

echo 开始下载视频
REM 使用yt-dlp下载视频
yt-dlp -f "bv+ba/b" --merge-output-format mp4 --embed-metadata --embed-thumbnail "%url%"

echo 下载完成
pause
endlocal