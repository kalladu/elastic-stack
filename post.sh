source .env

hash=$(echo -n "elastic:$ELASTIC_PASSWORD" | base64)

curl -k -X GET -H "Authorization: Basic $hash" "https://localhost:9200/_health_report"

curl -k -X POST -H "Authorization: Basic $hash" -H "Content-Type: application/json" -d '{"password":"'$METRICBEAT_PASSWORD'","roles":["superuser"],"full_name":"'$METRICBEAT_USER'"}' "https://localhost:9200/_security/user/$METRICBEAT_USER"
