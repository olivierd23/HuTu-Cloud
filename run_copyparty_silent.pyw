import os
import subprocess
import sys

base_dir = os.path.dirname(os.path.abspath(__file__))
py_exe = os.path.join(os.path.dirname(sys.executable), "python.exe")
if not os.path.exists(py_exe):
    py_exe = "python"

sfx_path = os.path.join(base_dir, "copyparty-sfx.py")
conf_path = os.path.join(base_dir, "party.conf")
log_dir = os.path.join(base_dir, "logs")
os.makedirs(log_dir, exist_ok=True)
console_log = os.path.join(log_dir, "copyparty-console.log")

with open(console_log, "a", encoding="utf-8") as lf:
    proc = subprocess.Popen(
        [py_exe, sfx_path, "-c", conf_path],
        cwd=base_dir,
        stdin=subprocess.DEVNULL,
        stdout=lf,
        stderr=subprocess.STDOUT,
        creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0x08000000),
    )
    proc.wait()
