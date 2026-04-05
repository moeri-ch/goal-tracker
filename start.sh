#!/bin/bash
# ============================================
# 100 Bucket List - ローカルサーバー起動スクリプト
# ============================================
# 使い方: ./start.sh
# スマホからアクセス: http://<このPCのIPアドレス>:8080
# ============================================

PORT=8080

# ローカルIPアドレスを取得
get_ip() {
  # macOS
  if command -v ipconfig &>/dev/null; then
    ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null
  # Linux
  elif command -v ip &>/dev/null; then
    ip -4 route get 1 2>/dev/null | awk '{print $7; exit}'
  fi
}

IP=$(get_ip)

echo "========================================="
echo "  🎯 100 Bucket List サーバー起動中..."
echo "========================================="
echo ""
echo "  ブラウザ (このPC): http://localhost:$PORT"
if [ -n "$IP" ]; then
  echo "  スマホ (同じWifi): http://$IP:$PORT"
fi
echo ""
echo "  Ctrl+C で停止"
echo "========================================="
echo ""

# Python 3 優先、なければ Python 2
if command -v python3 &>/dev/null; then
  python3 -m http.server $PORT
elif command -v python &>/dev/null; then
  python -m SimpleHTTPServer $PORT
else
  echo "Error: Python が見つかりません。Python をインストールしてください。"
  exit 1
fi
