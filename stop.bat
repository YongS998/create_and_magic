@echo off
chcp 65001 >nul
echo ========================================
echo       结束金币记账应用
echo ========================================
echo.

echo [1/2] 正在结束后端服务...
taskkill /F /FI "WINDOWTITLE eq CoinTracker-Backend*" 2>nul
taskkill /F /FI "IMAGENAME eq java.exe" /FI "WINDOWTITLE eq mvn*" 2>nul
echo 后端服务已结束
echo.

echo [2/2] 正在结束前端服务...
taskkill /F /FI "WINDOWTITLE eq CoinTracker-Frontend*" 2>nul
taskkill /F /FI "IMAGENAME eq node.exe" /FI "WINDOWTITLE eq npm*" 2>nul
echo 前端服务已结束
echo.

echo ========================================
echo 所有服务已结束！
echo ========================================
echo.
pause