from typing import TYPE_CHECKING, Any

if TYPE_CHECKING:
    c: Any = None
    config: Any = None

config.load_autoconfig(False)

import values

c.confirm_quit = ["downloads", "multiple-tabs"]

c.url.searchengines = {
    "DEFAULT": "https://duckduckgo.com/?q={}",
    "gh": "https://github.com/search?q={}",
    "aw": "https://wiki.archlinux.org/index.php?search={}",
    "yt": "https://www.youtube.com/results?search_query={}",
}
c.url.default_page = "https://duckduckgo.com"

c.fonts.default_family = values.font_family

c.window.transparent = True
c.window.title_format = "{perc}{current_title}{title_sep}qutebrowser"

c.tabs.padding = {"top": 4, "bottom": 4, "left": 8, "right": 8}
c.tabs.indicator.width = 2
c.tabs.last_close = "default-page"

c.editor.command = ["kitty", "nvim", "{file}", "-c", "startinsert!"]

c.statusbar.padding = {"top": 2, "bottom": 2, "left": 6, "right": 6}

c.completion.delay = 100
c.completion.favorite_paths = ["~/Code", "~/.config", "~/Downloads"]
c.completion.height = "30%"
c.completion.shrink = True
c.completion.use_best_match = True

c.hints.border = "1px solid " + values.bg
c.hints.min_chars = 2
c.hints.padding = {"top": 2, "bottom": 2, "left": 4, "right": 4}
c.hints.radius = 0
c.hints.uppercase = True

c.scrolling.smooth = True

c.session.lazy_restore = True

c.colors.webpage.bg = values.bg
c.colors.webpage.darkmode.enabled = True
c.colors.webpage.darkmode.threshold.background = 128
c.colors.webpage.darkmode.threshold.foreground = 128
c.colors.webpage.preferred_color_scheme = "dark"

c.colors.statusbar.caret.bg = values.magenta
c.colors.statusbar.caret.fg = values.bg
c.colors.statusbar.caret.selection.bg = values.magenta_br
c.colors.statusbar.caret.selection.fg = values.bg
c.colors.statusbar.command.bg = values.bg_mid
c.colors.statusbar.command.fg = values.fg
c.colors.statusbar.insert.bg = values.green
c.colors.statusbar.insert.fg = values.bg
c.colors.statusbar.normal.bg = values.bg
c.colors.statusbar.normal.fg = values.fg
c.colors.statusbar.passthrough.bg = values.blue
c.colors.statusbar.passthrough.fg = values.bg
c.colors.statusbar.private.bg = values.bg_alt
c.colors.statusbar.private.fg = values.fg
c.colors.statusbar.progress.bg = values.accent
c.colors.statusbar.url.error.fg = values.red_br
c.colors.statusbar.url.fg = values.fg
c.colors.statusbar.url.hover.fg = values.blue_br
c.colors.statusbar.url.success.http.fg = values.yellow
c.colors.statusbar.url.success.https.fg = values.green
c.colors.statusbar.url.warn.fg = values.red

c.colors.tabs.bar.bg = values.bg
c.colors.tabs.even.bg = values.bg_mid
c.colors.tabs.even.fg = values.border
c.colors.tabs.indicator.error = values.red_br
c.colors.tabs.indicator.start = values.accent
c.colors.tabs.indicator.stop = values.green
c.colors.tabs.odd.bg = values.bg_mid
c.colors.tabs.odd.fg = values.border
c.colors.tabs.selected.even.bg = values.bg
c.colors.tabs.selected.even.fg = values.fg
c.colors.tabs.selected.odd.bg = values.bg
c.colors.tabs.selected.odd.fg = values.fg

c.colors.hints.bg = values.accent
c.colors.hints.fg = values.bg
c.colors.hints.match.fg = values.green_br
c.colors.keyhint.bg = values.bg
c.colors.keyhint.fg = values.accent
c.colors.keyhint.suffix.fg = values.border

c.colors.messages.error.bg = values.red
c.colors.messages.error.fg = values.bg
c.colors.messages.error.border = values.red_br
c.colors.messages.warning.bg = values.yellow
c.colors.messages.warning.fg = values.bg
c.colors.messages.warning.border = values.yellow_br
c.colors.messages.info.bg = values.blue
c.colors.messages.info.fg = values.bg
c.colors.messages.info.border = values.blue_br

c.colors.prompts.bg = values.bg
c.colors.prompts.fg = values.fg
c.colors.prompts.border = "1px solid " + values.border
c.colors.prompts.selected.bg = values.bg_mid
c.colors.prompts.selected.fg = values.fg

c.colors.completion.category.bg = values.bg
c.colors.completion.category.border.bottom = values.bg
c.colors.completion.category.border.top = values.bg
c.colors.completion.category.fg = values.accent
c.colors.completion.even.bg = values.bg_mid
c.colors.completion.fg = values.fg
c.colors.completion.item.selected.bg = values.bg_alt
c.colors.completion.item.selected.border.bottom = values.bg_alt
c.colors.completion.item.selected.border.top = values.bg_alt
c.colors.completion.item.selected.fg = values.fg
c.colors.completion.item.selected.match.fg = values.green_br
c.colors.completion.match.fg = values.accent
c.colors.completion.odd.bg = values.bg
c.colors.completion.scrollbar.bg = values.bg
c.colors.completion.scrollbar.fg = values.border

c.colors.contextmenu.disabled.fg = values.border
c.colors.contextmenu.menu.bg = values.bg
c.colors.contextmenu.menu.fg = values.fg
c.colors.contextmenu.selected.bg = values.bg_alt
c.colors.contextmenu.selected.fg = values.fg
c.colors.downloads.bar.bg = values.bg
c.colors.downloads.error.bg = values.red
c.colors.downloads.error.fg = values.bg
c.colors.downloads.start.bg = values.accent
c.colors.downloads.start.fg = values.bg
c.colors.downloads.stop.bg = values.green
c.colors.downloads.stop.fg = values.bg
c.colors.tooltip.bg = values.bg_mid
c.colors.tooltip.fg = values.fg

c.content.blocking.method = "adblock"
c.content.blocking.adblock.lists = [
    "https://easylist.to/easylist/easylist.txt",
    "https://easylist.to/easylist/easyprivacy.txt",
    "https://raw.githubusercontent.com/uBlockOrigin/uAssets/master/filters/filters.txt",
]

c.input.insert_mode.auto_load = True
c.input.insert_mode.plugins = True

for x in range(0, 10):
    config.bind(f"<ctrl-{x}>", f"tab-focus {x}", mode="normal")
    config.bind(f"<alt-{x}>", f"tab-focus {x}", mode="normal")

config.bind("<ctrl-h>", "fake-key <backspace>", mode="insert")
config.bind("<ctrl-w>", "fake-key <ctrl-backspace>", mode="insert")
config.bind("<ctrl-w>", "rl-backward-kill-word", mode="command")
config.bind("sc", "config-source", mode="normal")
config.bind("d", "scroll-page 0 0.5", mode="normal")
config.bind("u", "scroll-page 0 -0.5", mode="normal")
