"""Headless local rendering only. No network, no user profile or existing tabs."""
from pathlib import Path
from contextlib import contextmanager
import os
from playwright.sync_api import sync_playwright

ROOT = Path(__file__).resolve().parents[1]

@contextmanager
def chromium():
    with sync_playwright() as pw:
        opts = {"headless":True, "args":["--disable-background-networking","--disable-sync","--no-first-run"]}
        explicit = os.environ.get("LOGOS_CHROMIUM")
        if explicit:
            opts["executable_path"] = explicit
        elif os.name == "nt":
            store = Path(os.environ["LOCALAPPDATA"]) / "ms-playwright"
            shells = sorted(store.glob("chromium_headless_shell-*/**/chrome-headless-shell.exe"))
            if shells:
                opts["executable_path"] = str(shells[-1])
        b = pw.chromium.launch(**opts)
        context = b.new_context(locale="zh-CN",offline=True,viewport={"width":1440,"height":960})
        try:
            yield context
        finally:
            context.close()
            b.close()
