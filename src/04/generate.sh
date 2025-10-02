generate_ip() {
    echo "$((RANDOM % 256)).$((RANDOM % 256)).$((RANDOM % 256)).$((RANDOM % 256))"
}

generate_response_code() {
    local codes=(200 201 400 401 403 404 500 501 502 503)
    echo "${codes[RANDOM % ${#codes[@]}]}"
}

generate_http_method() {
    local methods=(GET POST PUT PATCH DELETE)
    echo "${methods[RANDOM % ${#methods[@]}]}"
}

generate_user_agent() {
    local agents=("Mozilla" "Google Chrome" "Opera" "Safari" "Internet Explorer" "Microsoft Edge" "Crawler and bot" "Library and net tool")
    echo "${agents[RANDOM % ${#agents[@]}]}"
}

generate_request_url() {
	local url=("/status" "/support" "/home" "/my" "/blog")
  echo "${url[RANDOM % ${#url[@]}]}"
}
generate_protocol() {
	protocols=("HTTP/1.1" "HTTP/1.0" "HTTP/2")
  echo "${protocols[RANDOM % ${#protocols[@]}]}"

}
generate_log_entries() {
    local date="$1"
    local num_entries="$2"
    local log_file="$3"
		local start_time=$(date -d "$date" +%s)


    for ((i = 0; i < num_entries; i++)); do
        local ip=$(generate_ip)
        local response_code=$(generate_response_code)
        local method=$(generate_http_method)
        local request_url=$(generate_request_url)
        local user_agent=$(generate_user_agent)
				local increment=$((RANDOM % 60))
        start_time=$((start_time + increment))
				local protocol=$(generate_protocol)

        # Format the date for the log entry
        local log_date=$(date -d "@$start_time" +'%d/%b/%Y:%H:%M:%S %z')

				echo "$ip - - [$log_date] \"$method $request_url $protocol\" $response_code $RANDOM \"-\" \"$user_agent\"" >> "$log_file"
    done
}
