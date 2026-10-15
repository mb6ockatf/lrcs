# lrcs — LaTeX remote compilation service

`lrcs` compiles a LaTeX project on a remote machine and puts the PDF, log
and SyncTeX file back next to your main file, as if you had compiled
locally.

It is a single Bash script.  There is no server daemon: `rsync` computes
what changed against a local mirror of the server's copy, one `ssh`
session applies the changes, runs `latexmk` in a build directory that
persists between runs, and streams the outputs back.  SSH keys decide who
may compile.

```
lrcs                      # build the document in the current directory
lrcs -e xelatex watch     # rebuild on every save
lrcs -f                   # rebuild from scratch after fixing the server
lrcs clean -a             # drop the remote copy of this project
lrcs list                 # show the copies on the server
lrcs prune                # delete copies of projects that no longer exist
lrcs check                # test the connection and the server's tools
```

The manual page, `lrcs.1`, is the full documentation:

```
man -l lrcs.1
```

## Install

```
make install              # into ~/.local; PREFIX=/usr/local for system-wide
cp config.example ~/.config/lrcs/config   # then set LRCS_HOST
```

Client needs: `bash`, `ssh`, `rsync`, GNU coreutils, and `inotify-tools`
for watch mode.

Server needs: a POSIX shell, `rsync`, `flock`, `setsid`, `gzip`, `awk`,
`tar`, `latexmk`, `pdflatex`, `xelatex` and `lualatex`, plus the fonts
your documents name.
`lrcs check` reports anything missing; see SERVER REQUIREMENTS in the
manual page for Alpine packages and fontconfig setup.

## Tests

```
make check                # end-to-end tests against a fake local "server"
make lint                 # shellcheck, including the server-side script
```

The tests replace `ssh` with `tests/fake-ssh`, so they need `rsync`,
`latexmk`, `pdflatex` and `xelatex` locally but no network.

## License

GPL-3.0-or-later; see `COPYING`.
