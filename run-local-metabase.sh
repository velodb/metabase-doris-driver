#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
JAVA_HOME="${JAVA_HOME:-}"
METABASE_HOME="${METABASE_HOME:-$ROOT_DIR/metabase-local}"
METABASE_JAR="${METABASE_JAR:-$METABASE_HOME/metabase.jar}"
MB_PLUGINS_DIR="${MB_PLUGINS_DIR:-$METABASE_HOME/plugins}"
MB_DB_FILE="${MB_DB_FILE:-$METABASE_HOME/metabase-app-db}"
MB_JETTY_PORT="${MB_JETTY_PORT:-3001}"

if [[ ! -f "$METABASE_JAR" ]]; then
  echo "Metabase JAR not found: $METABASE_JAR" >&2
  echo "Set METABASE_JAR or place metabase.jar in $METABASE_HOME." >&2
  exit 1
fi

if [[ -n "$JAVA_HOME" ]]; then
  export JAVA_HOME
  export PATH="$JAVA_HOME/bin:$PATH"
fi

export MB_PLUGINS_DIR
export MB_DB_FILE
export MB_JETTY_PORT

mkdir -p "$MB_PLUGINS_DIR"

echo "JAVA_HOME=${JAVA_HOME:-<system default>}"
echo "METABASE_HOME=$METABASE_HOME"
echo "METABASE_JAR=$METABASE_JAR"
echo "MB_PLUGINS_DIR=$MB_PLUGINS_DIR"
echo "MB_DB_FILE=$MB_DB_FILE"
echo "MB_JETTY_PORT=$MB_JETTY_PORT"

cd "$ROOT_DIR"
java -jar "$METABASE_JAR"
