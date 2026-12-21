"""Build unsigned NFiles using release dependencies. Requires Python 3 and Apktool 2.11.1."""
from pathlib import Path
import sys, subprocess, os, shutil, tempfile, hashlib, re
root=Path(__file__).resolve().parent
apk,tool=map(lambda x:Path(x).resolve(),sys.argv[1:3])
if hashlib.sha256(apk.read_bytes()).hexdigest()!='09113b80175d3e244f40a975c19a79559ede204c5ccfc142c48697cab7c548aa':
 raise ValueError('Expected the official NFiles 10.0 APK')
key=os.getenv('NFILES_DRIVE_KEY','')
if key and not re.fullmatch('[A-Za-z0-9_-]+',key):raise ValueError('Invalid key format')
with tempfile.TemporaryDirectory() as tmp:
 tree=Path(tmp,'work')
 def run(*args):subprocess.run(['java','-jar',tool,*args],check=True)
 run('d','-r','-o',tree,apk)
 for dex in ['smali_classes2','smali_classes4']:
  path=Path(dex,'com/navas/files')
  shutil.rmtree(tree/path)
  shutil.copytree(root/path,tree/path)
  for f in (tree/path).rglob('*.smali'):
   s=f.read_text()
   if '__NFILES_DRIVE_KEY__' in s:f.write_text(s.replace('__NFILES_DRIVE_KEY__',key))
 shutil.copytree(root/'assets',tree/'assets',dirs_exist_ok=True)
 run('b',tree,'-o',Path.cwd()/'unsigned-rebuilt.apk')
