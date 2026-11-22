// AI-use disclosure: Codex-authored isolated temporary-profile paths for hidden native Godot browser QA.
import {mkdirSync} from 'node:fs';
import {resolve} from 'node:path';
import {tmpdir} from 'node:os';
const qaRoot=process.env.NINTH_QA_TEMP_ROOT??(process.platform==='win32'?'D:/Coding VS/.tools/playwright-qa':resolve(tmpdir(),'ninth-life-playwright-qa'));
for(const name of ['tmp','cache','roaming','local'])mkdirSync(resolve(qaRoot,name),{recursive:true});
for(const name of ['TEMP','TMP','TMPDIR'])process.env[name]=resolve(qaRoot,'tmp');
if(process.platform==='win32'){
 process.env.APPDATA=resolve(qaRoot,'roaming');process.env.LOCALAPPDATA=resolve(qaRoot,'local');
}else process.env.XDG_CACHE_HOME=resolve(qaRoot,'cache');
export const qaRuntimeRoot=qaRoot;
