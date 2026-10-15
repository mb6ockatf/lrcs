# lrcs - LaTeX remote compilation service
#
# Copyright (C) 2026 mb6ockatf
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.

PREFIX = $(HOME)/.local
BINDIR = $(PREFIX)/bin
MANDIR = $(PREFIX)/share/man/man1

all:

install:
	install -d $(DESTDIR)$(BINDIR) $(DESTDIR)$(MANDIR)
	install -m 755 lrcs $(DESTDIR)$(BINDIR)/lrcs
	install -m 644 lrcs.1 $(DESTDIR)$(MANDIR)/lrcs.1

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/lrcs $(DESTDIR)$(MANDIR)/lrcs.1

check:
	tests/run-tests

# The server-side script lives in a heredoc inside lrcs; lint it on its own.
lint:
	shellcheck lrcs tests/run-tests tests/fake-ssh
	sed -n "/^\tcat <<'EOF'$$/,/^EOF$$/p" lrcs | sed '1d;$$d' | shellcheck -s sh -
	LC_ALL=C.UTF-8 MANWIDTH=80 man --warnings -l lrcs.1 >/dev/null

.PHONY: all install uninstall check lint
