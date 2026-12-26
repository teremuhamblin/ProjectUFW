# Exécution directe
k6 run -e TARGET_URL=https://192.168.1.20/ tests/k6/http-smoke.js

# Surcharge rapide des paramètres
k6 run --vus 100 --duration 30s -e TARGET_URL=http://192.168.1.20:8080/ tests/k6/http-smoke.js

# Via le script du dépôt (export JSON inclus)
./apps/loadtest.sh -t 192.168.1.20 --tool k6 -c 100 -d 30 --label ufw-on
