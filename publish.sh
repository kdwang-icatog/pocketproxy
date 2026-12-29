#!/bin/sh
# 仅在本机打包，不上传。
set -eu
[ "$#" -eq 1 ] || { echo "用法: sh publish.sh 新的输出目录"; exit 2; }
case "$1" in /*|[A-Za-z]:/*) ;; *) set -- "$PWD/$1";; esac
cd "$(dirname "$0")"
KEY=${POCKETPROXY_KEY:-$HOME/.pocketproxy-sign/ed25519.pem}
VER=$(sed -n "s/^VERSION = '\([0-9.]*\)'.*/\1/p" pocketproxy.py)
[ -n "$VER" ] || { echo "pocketproxy.py 里找不到 VERSION"; exit 1; }
grep -q "^$VER " CHANGELOG.md || { echo "CHANGELOG.md 里还没写 $VER 的更新记录"; exit 1; }
[ -f "$KEY" ] || { echo "找不到签名私钥 $KEY(第一次先运行 keygen.sh)"; exit 1; }
PUB=$(openssl pkey -in "$KEY" -pubout | sed -n 2p)
grep -q "^SIGN_PUBKEY = '$PUB'" pocketproxy.py || { echo "pocketproxy.py 里的公钥和私钥不配对(运行 keygen.sh)"; exit 1; }
grep -q "^PUBKEY='$PUB'" install.sh || { echo "install.sh 里的公钥和私钥不配对(运行 keygen.sh)"; exit 1; }
T=$1
mkdir "$T"
printf '%s\n' "$VER" > "$T/version.txt"
# 文档使用 UTF-8 BOM，方便手机阅读。
printf '\357\273\277' > "$T/README.txt"; cat 使用说明.md >> "$T/README.txt"
printf '\357\273\277' > "$T/CHANGELOG.txt"; cat CHANGELOG.md >> "$T/CHANGELOG.txt"
cp pocketproxy.py install.sh "$T/"
# 签名,并马上用公钥验一遍(和手机上的校验方式一样)
openssl pkeyutl -sign -inkey "$KEY" -rawin -in "$T/pocketproxy.py" -out "$T/pocketproxy.py.sig"
{ echo '-----BEGIN PUBLIC KEY-----'; echo "$PUB"; echo '-----END PUBLIC KEY-----'; } > "$T/pub.pem"
openssl pkeyutl -verify -pubin -inkey "$T/pub.pem" -rawin -in "$T/pocketproxy.py" -sigfile "$T/pocketproxy.py.sig" >/dev/null \
  || { echo "签名自检失败,没有发布"; exit 1; }
rm -f "$T/pub.pem"
echo "已签名 $VER"
