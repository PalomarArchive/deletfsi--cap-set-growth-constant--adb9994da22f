"""Clean build with an existing mathlib installation. Run with lake env python3 replay.py."""
import datetime
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

def now():
    return datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def record(**data):
    print(json.dumps(data,sort_keys=True),flush=True)

def main():
    os.chdir(Path(__file__).resolve().parent)
    version=subprocess.check_output(["lean","--version"],text=True).strip()
    if "version 4.36.0" not in version:
        raise RuntimeError("Please install the pinned Lean toolchain.")
    record(start_utc=now(),lean=version,mathlib=json.loads(Path("lake-manifest.json").read_text())["packages"][0]["rev"])
    subprocess.run([sys.executable,"verify.py"],check=True)
    with tempfile.TemporaryDirectory() as build:
        env=os.environ.copy()
        env["LEAN_PATH"]=os.pathsep.join([build,env.get("LEAN_PATH","")])
        done=set()
        def visit(path):
            if path in done:
                return
            content=path.read_text(encoding="utf-8")
            imports=re.findall(r'^(?:public )?import (?:all )?([\w.]+)',content,re.M)
            for name in imports:
                if not name.startswith("Mathlib."):
                    visit(Path(name.replace(".","/")+".lean"))
            out=Path(build)/path.with_suffix(".olean")
            out.parent.mkdir(exist_ok=True,parents=True)
            start=now()
            args=["lean","-j1","-DElab.async=false","-o",str(out),str(path)]
            task=subprocess.run(args,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
            if task.stdout:
                print(task.stdout,end="",flush=True)
            record(file=path.as_posix(),sha256=digest(path),start_utc=start,end_utc=now(),returncode=task.returncode)
            task.check_returncode()
            if path.name=="Audit.lean":
                for name in ("growth_v1","strict_v1"):
                    pattern="'C4aCapSet."+name+"' depends on axioms: [propext, Classical.choice, Quot.sound]"
                    if pattern not in task.stdout:
                        raise RuntimeError("Unexpected axiom report for "+name)
            done.add(path)
        visit(Path("Audit.lean"))
        if len(done)!=25:
            raise RuntimeError("Unexpected module count")
        record(completed_utc=now(),modules=len(done),result="PASS")

if __name__=="__main__":
    main()
