# Test standard : 4 threads, 200 connexions, 30 s, avec latences
wrk -t4 -c200 -d30s --latency https://192.168.1.20/

# Montée en charge progressive
for c in 50 100 200 400 800; do
  echo "== ${c} connexions =="
  wrk -t4 -c"$c" -d20s --latency http://192.168.1.20:8080/
done

# Via le script du dépôt
./apps/loadtest.sh -t 192.168.1.20 --tool wrk -d 60 -c 400 --label ufw-on
