#!/usr/bin/env bash
# Attacks the running app with XSS payloads and checks every one comes back escaped.
# Usage: xss-test.sh <mongo container id>
set -euo pipefail
BASE=http://localhost:9090/techparts
MONGO=$1
JAR=$(mktemp)
fail=0

# expect <url> <raw payload that must NOT appear> <escaped form that MUST appear>
expect() {
  local body; body=$(curl -s -b "$JAR" -c "$JAR" "$1")
  if grep -qF -- "$2" <<<"$body"; then echo "FAIL  $1: payload rendered as HTML"; fail=1
  elif ! grep -qF -- "$3" <<<"$body"; then echo "FAIL  $1: escaped payload not found"; fail=1
  else echo "ok    $1"; fi
}

csrf() { curl -s -b "$JAR" -c "$JAR" "$BASE$1" | grep -o 'name="_csrf" value="[^"]*"' | head -1 | sed 's/.*value="//;s/"$//'; }

echo "== Reflected XSS (payload in the URL)"
expect "$BASE/shop?search=%3Cscript%3Ealert(1)%3C%2Fscript%3E" "<script>alert(1)</script>" "&lt;script&gt;alert(1)&lt;/script&gt;"
expect "$BASE/auth/login?email=%22%3E%3Cscript%3Ealert(2)%3C%2Fscript%3E" "<script>alert(2)</script>" "&lt;script&gt;alert(2)&lt;/script&gt;"

echo "== Stored XSS, step 1: an attacker registers with a script as first name"
token=$(csrf /auth/register)
code=$(curl -s -o /dev/null -w '%{http_code}' -b "$JAR" -c "$JAR" "$BASE/auth/register" \
  --data-urlencode "_csrf=$token" --data-urlencode "firstName=<script>alert(3)</script>" \
  --data-urlencode "lastName=<img src=x onerror=alert(4)>" --data-urlencode "email=attacker@example.com" \
  --data-urlencode "password=Attacker123!" --data-urlencode "phone=<b>555</b>" --data-urlencode "address=x")
echo "register: HTTP $code"; [ "$code" = 302 ] || { echo "FAIL  registration did not redirect"; fail=1; }

echo "== Stored XSS, step 2: a malicious order in the database"
docker exec "$MONGO" mongosh --quiet techparts_db --eval '
  db.orders.insertOne({userId: "attacker", customerFirstName: "<script>alert(5)</script>",
    customerLastName: "Evil", customerEmail: "attacker@example.com", orderDate: new Date(),
    status: "PENDING", shippingAddress: "<svg onload=alert(6)>", totalPrice: "10.00", items: [],
    _class: "com.techparts.entity.Order"})' >/dev/null

echo "== The admin logs in and opens the admin pages"
rm -f "$JAR"; JAR=$(mktemp)
token=$(csrf /auth/login)
loc=$(curl -s -o /dev/null -w '%{redirect_url}' -b "$JAR" -c "$JAR" "$BASE/auth/login" \
  --data-urlencode "_csrf=$token" --data-urlencode "email=admin@techparts.tn" --data-urlencode "password=admin123")
echo "login redirect: $loc"; [[ "$loc" == *admin/dashboard* ]] || { echo "FAIL  admin login"; fail=1; }

expect "$BASE/admin/customers" "<script>alert(3)</script>" "&lt;script&gt;alert(3)&lt;/script&gt;"
expect "$BASE/admin/customers" "<img src=x onerror=alert(4)>" "&lt;img src=x onerror=alert(4)&gt;"
expect "$BASE/admin/orders" "<script>alert(5)</script>" "&lt;script&gt;alert(5)&lt;/script&gt;"
expect "$BASE/admin/dashboard" "<script>alert(5)</script>" "&lt;script&gt;alert(5)&lt;/script&gt;"

echo "== Normal pages still work"
for p in / /shop /auth/login /auth/register; do
  body=$(curl -s -w '\n%{http_code}' "$BASE$p" || true); code=${body##*$'\n'}
  complete=$(grep -q '</html>' <<<"$body" && echo "complete" || echo "TRUNCATED")
  echo "$p: HTTP $code, page $complete"
  [ "$code" = 200 ] && [ "$complete" = complete ] || fail=1
done

exit $fail
