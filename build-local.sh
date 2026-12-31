#!/usr/bin/env bash
# 免 sudo 构建打过格式锁定补丁的 kirie（使用 ~/tools/kirie-build 下的本地 pc/链接与 .te-sysroot 头文件）
set -euo pipefail
KB=/home/sky/tools/kirie-build
TE_SR=/home/sky/tools/.te-sysroot/root/usr
export PKG_CONFIG_PATH="$KB/pkgconfig:$TE_SR/lib64/pkgconfig"
export LIBRARY_PATH="$KB/lib:$TE_SR/lib64"
export LIBCLANG_PATH=/usr/lib64/llvm23/lib64
export SHADERC_LIB_DIR="$KB/lib"
export CC=clang
# 加速本地编译：关闭 fat LTO、恢复并行 codegen（不影响壁纸 GPU 渲染性能）
export CARGO_PROFILE_RELEASE_LTO=off
export CARGO_PROFILE_RELEASE_CODEGEN_UNITS=16
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO_DIR"
exec cargo build --release -p kirie "$@"
