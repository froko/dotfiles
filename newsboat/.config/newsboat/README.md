# newsboat

[newsboat](https://newsboat.org/) is an RSS/Atom feed reader for the terminal.
The configuration in this dotfiles repository consists of three files:

- `config`: General settings, vim-style key bindings and the
  `Catppuccin Macchiato` color theme (mapped to the 256-color palette).
- `urls`: The list of subscribed feeds, tagged with the categories `news` (Swiss
  and international news) and `tech` (frontend tooling blogs and JavaScript
  Weekly).
- `bookmark.sh`: The bookmark command, which appends bookmarks to the zk note
  `~/notes/*-bookmarks.md`.

Start it with the `news` shell alias (see the [zsh](../../../zsh/README.md)
documentation). Articles are opened in [w3m](https://w3m.sourceforge.net/), so
it is required alongside newsboat.

## Key bindings

Navigation is vim-like and works in the feed list, article list and article
view:

- `j` / `k`: Move down / up.
- `l`: Open the selected feed or article.
- `h`: Go back or quit.
- `d` / `u`: Page down / up.

Actions:

- `m`: Toggle the read state of an article.
- `r`: Reload the selected feed.
- `R`: Reload all feeds.
- `o`: Open the article link in `w3m`.
- `O`: Open the article link in the system browser.
- `t`: Select a category (tag) to filter the feed list by.
- `/`: Open the search dialog.
- `Ctrl+B`: Bookmark the selected article.

## Notes

- Feeds are reloaded automatically (`auto-reload yes`) and the cache is cleaned
  up on quit.
- In newsboat 2.45, `article-sort-order date-asc` lists the newest articles
  first, which is the intended order.
- To add a feed, append a line to the `urls` file with the feed URL, an optional
  title prefixed with `~` in quotes and a category tag in quotes, for example
  `https://example.com/feed "~Example" "tech"`.
- Press `t` in the feed list to show only the `news` or `tech` feeds, and
  `Ctrl+T` to clear the filter.
- The feed list shows the category of each feed in its own column
  (`feedlist-format`) and groups the feeds by it (`feed-sort-order firsttag`).
- Bookmarks are added without a prompt (`bookmark-autopilot yes`) as a line
  `- [Title](url) (Feed, Date)` at the end of the single `*-bookmarks.md` note
  in `~/notes`. Set `NEWSBOAT_BOOKMARKS_FILE` to write to a different file.
