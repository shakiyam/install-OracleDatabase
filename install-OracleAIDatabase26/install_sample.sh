#!/bin/bash
set -eu -o pipefail

if [[ $# -ne 2 ]]; then
  echo "Usage: install_sample.sh password connect_string"
  exit 1
fi

readonly PASSWORD="$1"
readonly CONNECT_STRING="$2"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
readonly SCRIPT_DIR

curl -sSL# https://github.com/oracle/db-sample-schemas/archive/refs/tags/v23.3.tar.gz \
  | tar xzf - -C "$SCRIPT_DIR"
cd "$SCRIPT_DIR"/db-sample-schemas-23.3/human_resources
sed -i "s/ACCEPT pass PROMPT/ACCEPT pass DEFAULT $PASSWORD PROMPT/" hr_install.sql
echo -e "\n\n\n" | sql system/"$PASSWORD"@"$CONNECT_STRING" @hr_install.sql
cd "$SCRIPT_DIR"/db-sample-schemas-23.3/customer_orders
sed -i "s/ACCEPT pass PROMPT/ACCEPT pass DEFAULT $PASSWORD PROMPT/" co_install.sql
echo -e "\n\n\n" | sql system/"$PASSWORD"@"$CONNECT_STRING" @co_install.sql
cd "$SCRIPT_DIR"/db-sample-schemas-23.3/sales_history
sed -i "s/ACCEPT pass PROMPT/ACCEPT pass DEFAULT $PASSWORD PROMPT/" sh_install.sql
echo -e "\n\n\n" | sql system/"$PASSWORD"@"$CONNECT_STRING" @sh_install.sql
