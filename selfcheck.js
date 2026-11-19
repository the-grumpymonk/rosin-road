// Runs the music self-check (staff positions, frequencies, fingerings, scales, YIN) from index.html: node selfcheck.js index.html
const fs=require('fs');const src=fs.readFileSync(process.argv[2],'utf8');
const m=/<script id="rr-core">([\s\S]*?)<\/script>/.exec(src);const vm=require('vm');const ctx={module:{}};vm.createContext(ctx);vm.runInContext(m[1],ctx);
const R=ctx.module.exports.selfCheck();let bad=R.filter(r=>!r.pass);R.forEach(r=>console.log((r.pass?'PASS ':'FAIL ')+r.name));console.log(`${R.length-bad.length}/${R.length} passed`);process.exit(bad.length?1:0);
