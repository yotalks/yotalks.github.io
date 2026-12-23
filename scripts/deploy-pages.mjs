import { execSync } from 'node:child_process';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, '..');
const DIST = path.join(ROOT, 'dist');

function run(cmd, cwd = ROOT) {
  execSync(cmd, { cwd, stdio: 'inherit' });
}

// 1. Build fresh static site
run('npm run build', ROOT);

// 2. Ensure .nojekyll exists so GitHub Pages serves _astro/ assets untouched
fs.writeFileSync(path.join(DIST, '.nojekyll'), '', 'utf8');

// 3. Get origin remote URL
const remoteUrl = execSync('git remote get-url origin', { cwd: ROOT, encoding: 'utf8' }).trim();

// 4. Push dist/ as an orphan gh-pages commit from a clean temp folder
const tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), 'yo-teaches-pages-'));
try {
  fs.cpSync(DIST, tmpDir, { recursive: true });
  run('git init -b gh-pages', tmpDir);
  run('git add -A', tmpDir);
  run('git commit -m "Deploy YO Teaches to GitHub Pages"', tmpDir);
  run(`git remote add origin "${remoteUrl}"`, tmpDir);
  run('git push -f origin gh-pages', tmpDir);
  console.log('\nDeployed dist/ to gh-pages successfully!');
} finally {
  fs.rmSync(tmpDir, { recursive: true, force: true });
}
