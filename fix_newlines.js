const fs = require('fs');
const path = require('path');

const tDir = path.join(__dirname, 'assets', 'translations');
const files = fs.readdirSync(tDir).filter(f => f.endsWith('.json'));

for (const file of files) {
  const filePath = path.join(tDir, file);
  let content = fs.readFileSync(filePath, 'utf8');
  content = content.replace(/\\\\n/g, '\\n');
  fs.writeFileSync(filePath, content, 'utf8');
}
console.log('Fixed newline literals in JSON files.');
