# pylint: disable=C0111
c = c  # noqa: F821 pylint: disable=E0602,C0103
config = config  # noqa: F821 pylint: disable=E0602,C0103
# pylint settings included to disable linting errors

import os
import json

# 0. Load autoconfig early to prevent GUI settings from overriding this script
config.load_autoconfig(False)

# Pywal Dynamic Colors 

# 1. Fallbacks (in case colors.json doesn't exist)
bg = '#141617'
fg = '#ffffff'
colors = {
    'color0': '#141617', 'color4': '#89b4fa', 'color6': '#89b4fa', 
    'color8': '#585b70', 'color10': '#a6e3a1', 'color12': '#89b4fa', 
    'color13': '#f5c2e7', 'color14': '#94e2d5', 'color15': '#ffffff'
}

# 2. Load live Pywal colors
wal_json = os.path.expanduser('~/.cache/wal/colors.json')
if os.path.isfile(wal_json):
    with open(wal_json) as f:
        wal = json.load(f)
        bg = wal['special']['background']
        fg = wal['special']['foreground']
        colors = wal['colors']

# 3. Apply Tab & Statusbar Logic (Square & Flat Design)
c.tabs.show = "multiple"
c.tabs.width = '7%'
c.tabs.padding = {'top': 8, 'bottom': 8, 'left': 5, 'right': 5}
c.tabs.indicator.width = 0 # No tab indicators for a flat look
c.colors.tabs.indicator.start = '#00000000'
c.colors.tabs.indicator.stop = '#00000000'

# Tabs Container Background
c.colors.tabs.bar.bg = bg

# Inactive Tabs
c.colors.tabs.even.bg = bg
c.colors.tabs.odd.bg = bg
c.colors.tabs.even.fg = colors['color6']
c.colors.tabs.odd.fg = colors['color6']

# Active/Selected Tab
c.colors.tabs.selected.even.bg = colors['color4']
c.colors.tabs.selected.even.fg = '#ffffff'
c.colors.tabs.selected.odd.bg = colors['color4']
c.colors.tabs.selected.odd.fg = '#ffffff'

# Statusbar Styling
c.colors.statusbar.normal.bg = bg
c.colors.statusbar.normal.fg = fg
c.colors.statusbar.insert.bg = colors['color10']
c.colors.statusbar.insert.fg = bg
c.colors.statusbar.command.bg = bg
c.colors.statusbar.command.fg = fg
c.colors.statusbar.caret.bg = colors['color13']
c.colors.statusbar.caret.fg = bg
c.colors.statusbar.caret.selection.bg = colors['color13']
c.colors.statusbar.caret.selection.fg = bg

# Statusbar URL Colors
c.colors.statusbar.passthrough.fg = colors['color14']
c.colors.statusbar.url.fg = colors['color13']
c.colors.statusbar.url.success.https.fg = colors['color13']
c.colors.statusbar.url.hover.fg = colors['color12']

# 4. Map remaining UI elements to Pywal JSON logic
c.colors.hints.bg = bg
c.colors.hints.fg = fg
c.hints.border = fg

c.colors.completion.item.selected.match.fg = colors['color6']
c.colors.completion.match.fg = colors['color6']

c.colors.completion.odd.bg = bg
c.colors.completion.even.bg = bg
c.colors.completion.fg = fg
c.colors.completion.category.bg = bg
c.colors.completion.category.fg = fg
c.colors.completion.item.selected.bg = colors['color4']
c.colors.completion.item.selected.fg = bg

c.colors.messages.info.bg = bg
c.colors.messages.info.fg = fg
c.colors.messages.error.bg = bg
c.colors.messages.error.fg = fg

c.colors.downloads.error.bg = bg
c.colors.downloads.error.fg = fg
c.colors.downloads.bar.bg = bg
c.colors.downloads.start.bg = colors['color10']
c.colors.downloads.start.fg = bg
c.colors.downloads.stop.bg = colors['color8']
c.colors.downloads.stop.fg = bg

c.colors.webpage.bg = bg

c.tabs.title.format = "{audio}{current_title}"
c.fonts.web.size.default = 20

# Search Engines
c.url.searchengines = {
        'DEFAULT': 'https://duckduckgo.com/?q={}',
        '!aw': 'https://wiki.archlinux.org/?search={}',
        '!apkg': 'https://archlinux.org/packages/?sort=&q={}&maintainer=&flagged=',
        '!gh': 'https://github.com/search?o=desc&q={}&s=stars',
        '!yt': 'https://www.youtube.com/results?search_query={}',
        }

c.completion.open_categories = ['bookmarks', 'history', 'searchengines', 'quickmarks',  'filesystem']

#c.auto_save.session = True # save tabs on quit/restart

# Keybinding changes
config.bind('=', 'cmd-set-text -s :open')
config.bind('h', 'history')
config.bind('cc', 'hint images spawn sh -c "cliphist link {hint-url}"')
config.bind('cs', ':config-source')
config.bind('tH', 'config-cycle tabs.show multiple never')
config.bind('sH', 'config-cycle statusbar.show always never')
config.bind('T', 'hint links tab')
config.bind('pP', 'open -- {primary}')
config.bind('pp', 'open -- {clipboard}')
config.bind('pt', 'open -t -- {clipboard}')
config.bind('qm', 'macro-record')
config.bind('<ctrl-y>', 'spawn --userscript ytdl.sh')
config.bind('tT', 'config-cycle tabs.position top left')
config.bind('gJ', 'tab-move +')
config.bind('gK', 'tab-move -')
config.bind('gm', 'tab-move')

# Dark mode setup
c.colors.webpage.darkmode.enabled = True
c.colors.webpage.darkmode.algorithm = 'lightness-cielab'
c.colors.webpage.darkmode.policy.images = 'never'
c.colors.webpage.preferred_color_scheme = 'dark'

# Styles, cosmetics
c.content.user_stylesheets = [
    "~/.config/qutebrowser/styles/youtube-tweaks.css",
    "~/.config/qutebrowser/styles/square.css"
]

c.window.transparent = True

# Fonts
c.fonts.default_family = 'IosevkaTerm Nerd Font'
c.fonts.default_size = '16pt'
c.fonts.web.family.fixed = 'IosevkaTerm Nerd Font'
c.fonts.web.family.sans_serif = 'IosevkaTerm Nerd Font'
c.fonts.web.family.serif = 'IosevkaTerm Nerd Font'
c.fonts.web.family.standard = 'IosevkaTerm Nerd Font'

# Privacy & Security
config.set("content.webgl", False, "*")
config.set("content.canvas_reading", True)
config.set("content.geolocation", False)
config.set("content.webrtc_ip_handling_policy", "default-public-interface-only")
config.set("content.cookies.accept", "all")
config.set("content.cookies.store", True)
config.set('content.blocking.enabled', False, '*://*.claude.ai/*')

# Adblocking (Brave Rust Engine)
c.content.blocking.enabled = True
c.content.blocking.method = 'both'
# Lists are managed automatically by qutebrowser. Use `:adblock-update` in the GUI.

c.downloads.remove_finished = 6000

c.zoom.default = "115%"
