#!/bin/bash
source ./generate.sh
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

for day in {1..5}; do
    log_file="nginx_log_day_$day.log"
    num_entries=$((RANDOM % 900 + 100))  
		date="$(date -d "$day days ago")"
    generate_log_entries "$date" "$num_entries" "$log_file"
done

# Response codes meaning:
# 200: OK - The request has succeeded.
# 201: Created - The request has been fulfilled and resulted in a new resource being created.
# 400: Bad Request - The server could not understand the request due to invalid syntax.
# 401: Unauthorized - The client must authenticate itself to get the requested response.
# 403: Forbidden - The client does not have access rights to the content.
# 404: Not Found - The server can not find the requested resource.
# 500: Internal Server Error - The server has encountered a situation it doesn't know how to handle.
# 501: Not Implemented - The request method is not supported by the server and cannot be handled.
# 502: Bad Gateway - The server, while acting as a gateway or proxy, received an invalid response from the upstream server.
# 503: Service Unavailable - The server is not ready to handle the request, often due to maintenance or overload.

