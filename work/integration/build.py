from pathlib import Path
import zipfile,json,subprocess,shutil,os
r=Path(__file__).resolve().parents[2];mc=Path(os.environ.get('MINECRAFT_DIR',str(Path.home()/'Library/Application Support/minecraft')));q=Path(os.environ.get('STATEFUL_INSTANCE_DIR',str(mc/'instances/stateful-worldedit')));cl=r/'work/integration/classes';shutil.rmtree(cl,ignore_errors=True);cl.mkdir(parents=True)
cp=[mc/'versions/26.2/26.2.jar']+list((q/'mods').glob('*.jar'))+list((r/'work/basic-attacks/guard/deps').glob('*.jar'))+list((mc/'libraries').rglob('*.jar'))
src=list((r/'work/hud/src').rglob('*.java'))+list((r/'work/basic-attacks/guard/src').rglob('*.java'))
bundled_java=mc/'runtime/java-runtime-epsilon/mac-os-arm64/java-runtime-epsilon/jre.bundle/Contents/Home/bin/java'
java=Path(os.environ['STATEFUL_JAVA']) if 'STATEFUL_JAVA' in os.environ else bundled_java if bundled_java.exists() else Path(os.environ.get('JAVA_HOME',''))/'bin/java'
version=subprocess.run([str(java),'-version'],capture_output=True,text=True)
import re
major=re.search(r'version "(\d+)',version.stderr+version.stdout)
if version.returncode or not major or int(major.group(1))<25:raise RuntimeError('Java 25+ is required. Set STATEFUL_JAVA to its java executable.')
a=subprocess.run([str(java),'-jar',os.environ.get('ECJ_JAR',str(r/'work/phase0/ecj.jar')),'-25','-encoding','UTF-8','-proc:none','-classpath',':'.join(map(str,cp)),'-d',str(cl)]+list(map(str,src)),capture_output=True,text=True);print(a.stdout,a.stderr);assert a.returncode==0
for p in (r/'work/integration/resources').glob('*.json'):shutil.copy2(p,cl/p.name)
shutil.copytree(r/'work/hud/resources',cl,dirs_exist_ok=True)
shutil.copytree(r/'outputs/stateful_basic_attacks_resources/assets',cl/'assets',dirs_exist_ok=True)
meta={'schemaVersion':1,'id':'stateful','version':'1.3.0+26.2','name':'STATEFUL','environment':'*','license':'MIT','entrypoints':{'main':['net.stateful.basic.BasicGuard','net.stateful.hud.StatefulHud'],'client':['net.stateful.hud.StatefulHudClient']},'mixins':['stateful-basic-guard.mixins.json','stateful-hud.mixins.json'],'depends':{'fabricloader':'>=0.19.3','minecraft':'26.2','java':'>=25','fabric-api':'*','spell_engine':'1.10.9+26.2','paladins':'3.1.3.003+26.2','carpet':'*'},'breaks':{'stateful_hud':'*','stateful_basic_guard':'*'}}
(cl/'fabric.mod.json').write_text(json.dumps(meta));out=Path(os.environ.get('STATEFUL_OUTPUT_JAR',str(r/'outputs/stateful-1.3.0+26.2.jar')));temp=out.with_suffix('.tmp.jar')
out.parent.mkdir(parents=True,exist_ok=True)
with zipfile.ZipFile(temp,'w',zipfile.ZIP_DEFLATED) as z:
 for p in cl.rglob('*'):
  if p.is_file():z.write(p,p.relative_to(cl))
out.parent.mkdir(parents=True,exist_ok=True);temp.replace(out);print('Integrated build',out)
