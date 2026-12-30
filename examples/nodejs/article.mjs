// Le Monde Article API – Node.js example (Node 18+, native fetch, ES module)
// Usage: PILOTERR_API_KEY=your-key node article.mjs

const params = new URLSearchParams({
  "query": "https://www.lemonde.fr/international/article/2026/12/28/cuba-les-etats-unis-bombardent-le-port-de-la-havane-la-premiere-offensive-americaine-depuis-1961_6826044_3210.html",
});

const response = await fetch(`https://api.piloterr.com/v2/lemonde/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY },
  signal: AbortSignal.timeout(120_000),
});

if (!response.ok) {
  console.error(`Piloterr error ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
