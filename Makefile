# Makefile for wcutils
# Installation paths
PREFIX ?= /usr/local
DESTDIR ?=

BINDIR = $(PREFIX)/bin
MANDIR = $(PREFIX)/share/man/man1
DOCDIR = $(PREFIX)/share/doc/wcutils

# Project directory (for symlinks)
PROJECT_DIR = $(shell pwd)

# Files to install
SCRIPT = chat2json
MANPAGE = chat2json.1
README = README.md

.PHONY: all install install-symlinks uninstall uninstall-symlinks clean test

all:
	@echo "Available targets:"
	@echo "  install            - Install to $(PREFIX) (respects DESTDIR and PREFIX)"
	@echo "  install-symlinks   - Create symlinks in /usr (uses sudo)"
	@echo "  uninstall          - Remove installed files"
	@echo "  uninstall-symlinks - Remove symlinks from /usr (uses sudo)"
	@echo "  test               - Run tests"
	@echo "  clean              - Clean build artifacts"

# Standard install target - respects DESTDIR and PREFIX
install:
	install -d $(DESTDIR)$(BINDIR)
	install -d $(DESTDIR)$(MANDIR)
	install -d $(DESTDIR)$(DOCDIR)
	install -m 755 $(SCRIPT) $(DESTDIR)$(BINDIR)/chat2json
	install -m 644 $(MANPAGE) $(DESTDIR)$(MANDIR)/chat2json.1
	gzip -f $(DESTDIR)$(MANDIR)/chat2json.1
	install -m 644 $(README) $(DESTDIR)$(DOCDIR)/README.md
	@echo "Installed to $(DESTDIR)$(PREFIX)"
	@echo "Run 'mandb' to update man page database"

# Development install - hardcoded /usr, creates symlinks to project directory
install-symlinks:
	sudo install -d /usr/bin
	sudo install -d /usr/share/man/man1
	sudo install -d /usr/share/doc/wcutils
	sudo ln -sf $(PROJECT_DIR)/$(SCRIPT) /usr/bin/chat2json
	sudo ln -sf $(PROJECT_DIR)/$(MANPAGE) /usr/share/man/man1/chat2json.1
	sudo ln -sf $(PROJECT_DIR)/$(README) /usr/share/doc/wcutils/README.md
	@echo "Created symlinks in /usr pointing to $(PROJECT_DIR)"
	@echo "Run 'mandb' to update man page database"

# Uninstall standard installation
uninstall:
	rm -f $(DESTDIR)$(BINDIR)/chat2json
	rm -f $(DESTDIR)$(MANDIR)/chat2json.1.gz
	rm -rf $(DESTDIR)$(DOCDIR)
	@echo "Uninstalled from $(DESTDIR)$(PREFIX)"

# Uninstall symlinks from /usr
uninstall-symlinks:
	sudo rm -f /usr/bin/chat2json
	sudo rm -f /usr/share/man/man1/chat2json.1
	sudo rm -rf /usr/share/doc/wcutils
	@echo "Removed symlinks from /usr"

# Run tests
test:
	cd test && $(MAKE) sample
	@echo "Test completed successfully"

# Clean build artifacts
clean:
	cd test && $(MAKE) clean
	find . -type f -name "*.pyc" -delete
	find . -type d -name "__pycache__" -delete
