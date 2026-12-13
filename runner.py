"""Platform dispatch. No unrestricted subprocess fallback."""
import sys
if sys.platform == "win32":
    from windows_runner import ROOT, Reject, run
elif sys.platform == "linux":
    from linux_runner import ROOT, Reject, run
else:
    raise RuntimeError("Unsupported platform")

