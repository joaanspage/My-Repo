
#include <X11/XF86keysym.h>
/* See LICENSE file for copyright and license details. */

/* appearance */
static const unsigned int borderpx = 2;
static const unsigned int snap = 32;
static const int showbar = 1;
static const int topbar = 1;
static const int sidepad = 100;
static const int vertpad = 0;

static const char *barlogo = "";

static const char *fonts[] = {
    "JetBrainsMono Nerd Font:size=10"
};

static const char dmenufont[] = "JetBrainsMono Nerd Font:size=10";

/* Afternoon Brown color palette */
static const char col_bg[]      = "#211C18";
static const char col_surface[] = "#382D24";
static const char col_brown[]   = "#594433";
static const char col_accent[]  = "#967453";
static const char col_text[]    = "#D6C5AA";

static const char *colors[][3] = {
    /*               fg          bg          border   */
    [SchemeNorm] = { col_text,   col_bg,      col_surface },
    [SchemeSel]  = { col_bg,     col_accent,  col_accent  },
};

/* tagging */
static const char *tags[] = {
    "C", "A", "T", "N", "I", "K", "O", ":", "3"
};

static const Rule rules[] = {
    /* class     instance  title  tags mask  floating  monitor */
    { "Gimp",    NULL,     NULL,  0,         1,        -1 },
    { "Firefox", NULL,     NULL,  1 << 8,    0,        -1 },
};

/* layout(s) */
static const float mfact = 0.55;
static const int nmaster = 1;
static const int resizehints = 1;
static const int lockfullscreen = 1;

static const Layout layouts[] = {
    { "[]=", tile },
    { "><>", NULL },
    { "[M]", monocle },
};

/* key definitions */
#define MODKEY Mod4Mask

#define TAGKEYS(KEY,TAG) \
    { MODKEY, KEY, view, {.ui = 1 << TAG} }, \
    { MODKEY|ControlMask, KEY, toggleview, {.ui = 1 << TAG} }, \
    { MODKEY|ShiftMask, KEY, tag, {.ui = 1 << TAG} }, \
    { MODKEY|ControlMask|ShiftMask, KEY, toggletag, {.ui = 1 << TAG} },

#define SHCMD(cmd) { .v = (const char*[]){ "/bin/sh", "-c", cmd, NULL } }

/* commands */
static char dmenumon[2] = "0";

static const char *dmenucmd[] = {
    "dmenu_run",
    "-b",
    "-m", dmenumon,
    "-fn", dmenufont,
    "-nb", col_bg,
    "-nf", col_text,
    "-sb", col_accent,
    "-sf", col_bg,
    "-x", "40",
    "-z", "1840",
    NULL
};

static const char *termcmd[] = { "st", NULL };
static const char *kittycmd[] = { "kitty", NULL };

/* keyboard shortcuts */
static const Key keys[] = {
    /* Applications */
    { MODKEY, XK_Return, spawn, {.v = termcmd} },
    { MODKEY, XK_e, spawn, {.v = kittycmd} },
    { MODKEY, XK_d, spawn, {.v = dmenucmd} },

    /* Window management */
    { MODKEY, XK_q, killclient, {0} },
    { MODKEY|ShiftMask, XK_q, quit, {0} },

    /* Focus */
    { MODKEY, XK_j, focusstack, {.i = +1} },
    { MODKEY, XK_k, focusstack, {.i = -1} },

    /* Master area */
    { MODKEY, XK_i, incnmaster, {.i = +1} },
    { MODKEY, XK_h, setmfact, {.f = -0.05} },
    { MODKEY, XK_l, setmfact, {.f = +0.05} },
    { MODKEY|ShiftMask, XK_i, incnmaster, {.i = -1} },

    /* Layouts */
    { MODKEY, XK_t, setlayout, {.v = &layouts[0]} },
    { MODKEY, XK_f, setlayout, {.v = &layouts[1]} },
    { MODKEY, XK_m, setlayout, {.v = &layouts[2]} },
    { MODKEY|ShiftMask, XK_space, togglefloating, {0} },
    { MODKEY, XK_space, setlayout, {0} },

    /* Other */
    { MODKEY, XK_b, togglebar, {0} },
    { MODKEY, XK_Tab, view, {0} },
    { MODKEY, XK_Print, spawn, SHCMD("flameshot gui") },
    { 0, XF86XK_AudioRaiseVolume, spawn, SHCMD("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+") },
    { 0, XF86XK_AudioLowerVolume, spawn, SHCMD("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-") },
    { 0, XF86XK_AudioMute, spawn, SHCMD("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle") },

    /* Workspaces */
    TAGKEYS(XK_1, 0)
    TAGKEYS(XK_2, 1)
    TAGKEYS(XK_3, 2)
    TAGKEYS(XK_4, 3)
    TAGKEYS(XK_5, 4)
    TAGKEYS(XK_6, 5)
    TAGKEYS(XK_7, 6)
    TAGKEYS(XK_8, 7)
    TAGKEYS(XK_9, 8)
};

/* mouse bindings */
static const Button buttons[] = {
    { ClkLtSymbol, 0, Button1, setlayout, {0} },
    { ClkLtSymbol, 0, Button3, setlayout, {.v = &layouts[2]} },
    { ClkWinTitle, 0, Button2, zoom, {0} },
    { ClkStatusText, 0, Button2, spawn, {.v = termcmd} },
    { ClkClientWin, MODKEY, Button1, movemouse, {0} },
    { ClkClientWin, MODKEY, Button2, togglefloating, {0} },
    { ClkClientWin, MODKEY, Button3, resizemouse, {0} },
    { ClkTagBar, 0, Button1, view, {0} },
    { ClkTagBar, 0, Button3, toggleview, {0} },
    { ClkTagBar, MODKEY, Button1, tag, {0} },
    { ClkTagBar, MODKEY, Button3, toggletag, {0} },
};

