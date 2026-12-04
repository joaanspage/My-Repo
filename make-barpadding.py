
from pathlib import Path
import difflib
import subprocess
import sys

expression = (
    ".#nixosConfigurations.solstice.config."
    "services.xserver.windowManager.dwm.package.src"
)

src = subprocess.check_output(
    ["nix", "eval", "--raw", expression],
    text=True
).strip()

source_file = Path(src) / "dwm.c"
original = source_file.read_text()
modified = original

def replace_once(old, new, description):
    global modified

    count = modified.count(old)
    if count != 1:
        print(
            f"ERROR: {description}: expected 1 match, found {count}"
        )
        sys.exit(1)

    modified = modified.replace(old, new, 1)
    print(f"OK: {description}")

# Padding variables
replace_once(
    "static int lrpad;",
    "static int lrpad;\n"
    "static int vp;\n"
    "static int sp;",
    "padding variables"
)

# Bar repositioning after monitor changes
replace_once(
    "XMoveResizeWindow(dpy, m->barwin, m->wx, m->by, m->ww, bh);",
    "XMoveResizeWindow(dpy, m->barwin, m->wx + sp, "
    "m->by + vp, m->ww - 2 * sp, bh);",
    "monitor bar positioning"
)

# Right-aligned status text
replace_once(
    "drw_text(drw, m->ww - tw, 0, tw, bh, 0, stext, 0);",
    "drw_text(drw, m->ww - 2 * sp - tw, 0, "
    "tw, bh, 0, stext, 0);",
    "status text positioning"
)

# Window title width
replace_once(
    "drw_text(drw, x, 0, w, bh, lrpad / 2, m->sel->name, 0);",
    "drw_text(drw, x, 0, w - 2 * sp, bh, "
    "lrpad / 2, m->sel->name, 0);",
    "window title width"
)

# Empty title area width
replace_once(
    "drw_rect(drw, x, 0, w, bh, 1, 1);",
    "drw_rect(drw, x, 0, w - 2 * sp, bh, 1, 1);",
    "empty title area width"
)

# Initialize padding values during setup
replace_once(
    "\tlrpad = drw->fonts->h;\n"
    "\tbh = drw->fonts->h + 2;\n"
    "\tupdategeom();",
    "\tlrpad = drw->fonts->h;\n"
    "\tbh = drw->fonts->h + 2;\n"
    "\tupdategeom();\n"
    "\tsp = sidepad;\n"
    "\tvp = (topbar == 1) ? vertpad : -vertpad;",
    "padding initialization"
)

# Recalculate bar position during setup
replace_once(
    "\tupdatebars();\n"
    "\tupdatestatus();",
    "\tupdatebars();\n"
    "\tupdatestatus();\n"
    "\tupdatebarpos(selmon);",
    "initial bar positioning"
)

# Reposition bar when toggled
replace_once(
    "XMoveResizeWindow(dpy, selmon->barwin, "
    "selmon->wx, selmon->by, selmon->ww, bh);",
    "XMoveResizeWindow(dpy, selmon->barwin, "
    "selmon->wx + sp, selmon->by + vp, "
    "selmon->ww - 2 * sp, bh);",
    "togglebar positioning"
)

# Create inset bar window
replace_once(
    "m->barwin = XCreateWindow(dpy, root, m->wx, m->by, "
    "m->ww, bh, 0, DefaultDepth(dpy, screen),",
    "m->barwin = XCreateWindow(dpy, root, "
    "m->wx + sp, m->by + vp, m->ww - 2 * sp, bh, "
    "0, DefaultDepth(dpy, screen),",
    "bar window creation"
)

# Account for vertical padding in usable monitor area
replace_once(
    "\t\tm->wh -= bh;\n"
    "\t\tm->by = m->topbar ? m->wy : m->wy + m->wh;\n"
    "\t\tm->wy = m->topbar ? m->wy + bh : m->wy;\n"
    "\t} else\n"
    "\t\tm->by = -bh;",
    "\t\tm->wh = m->wh - vertpad - bh;\n"
    "\t\tm->by = m->topbar ? m->wy : m->wy + m->wh + vertpad;\n"
    "\t\tm->wy = m->topbar ? m->wy + bh + vp : m->wy;\n"
    "\t} else\n"
    "\t\tm->by = -bh - vp;",
    "vertical bar spacing"
)

patch = "".join(
    difflib.unified_diff(
        original.splitlines(keepends=True),
        modified.splitlines(keepends=True),
        fromfile="a/dwm.c",
        tofile="b/dwm.c",
        n=3
    )
)

destination = Path("/etc/nixos/dwm/patches/barpadding-6.6.diff")
destination.write_text(patch)

print(f"\nGenerated patch: {destination}")
print("All source replacements matched successfully.")

