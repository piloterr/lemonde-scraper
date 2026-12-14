# Le Monde Article API – Ruby example (stdlib only)
# Usage: PILOTERR_API_KEY=your-key ruby article.rb
require "json"
require "net/http"
require "uri"

uri = URI("https://api.piloterr.com/v2/lemonde/article")
uri.query = URI.encode_www_form('query' => 'https://www.lemonde.fr/planete/article/2026/12/06/jo-d-hiver-2030-des-associations-de-defense-de-l-environnement-demandent-l-annulation-de-la-carte-des-sites-retenus-pour-les-epreuves_6818832_3244.html')

request = Net::HTTP::Get.new(uri)
request["x-api-key"] = ENV.fetch("PILOTERR_API_KEY")

response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 120) do |http|
  http.request(request)
end

abort "Piloterr error #{response.code}: #{response.body}" unless response.is_a?(Net::HTTPSuccess)

puts JSON.pretty_generate(JSON.parse(response.body))
