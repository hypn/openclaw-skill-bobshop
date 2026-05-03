#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 \"movie title\"" >&2
  exit 2
fi

MAX_PRICE=100
SEARCH_TERM="$1"

curl -s -G \
  --data-urlencode "IncludedKeywords=$SEARCH_TERM" \
  https://www.bobshop.co.za/jsp/tradesearch/TradeSearch.jsp\?mode\=execute\&tradeListFormSubmited\=true\&submitter\=TradeListFiltersForm\&LogQuery\=false\&pageNo\=1\&CustomFilter\=None\&CategoryId\=709\&OrderBy\=Opening\&tradeListFilteredFields\=OrderBy\&FromAmount\=1\&ToAmount=$MAX_PRICE\&TradeType=5 \
  | awk -F'dataLayer.push' '{print $2}' \
  | awk -F';' '{print $1}' \
  | grep '"event"' \
  | sed 's/^(//g' \
  | sed 's/)$//g' \
  | jq '[.ecommerce.items[]? | {item_id, item_name, price, affiliation}]'
