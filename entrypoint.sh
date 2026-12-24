#!/bin/bash
set -e

# 前回の強制終了などで残ってしまった「サーバー起動中フラグ（server.pid）」を削除する
rm -f /app/tmp/pids/server.pid

# 本番環境のみ、コンテナ起動時に未実行のマイグレーションを自動適用する
if [ "$RAILS_ENV" = "production" ]; then
  bundle exec rails assets:precompile
  bundle exec rails db:migrate
fi


# 本来起動したかったプロセス（Railsサーバーなど）を実行する
exec "$@"