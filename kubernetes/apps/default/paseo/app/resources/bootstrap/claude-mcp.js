const fs = require("fs");

const [source, target] = process.argv.slice(2);
const { mcpServers } = JSON.parse(fs.readFileSync(source, "utf8"));
const config = fs.existsSync(target) ? JSON.parse(fs.readFileSync(target, "utf8")) : {};

fs.writeFileSync(target + ".new", JSON.stringify({ ...config, mcpServers }, null, 2), { mode: 0o600 });
fs.renameSync(target + ".new", target);
