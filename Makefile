WOW_DIR ?= /home/vestgard/Games/battlenet/drive_c/Program Files (x86)/World of Warcraft/_forever_
ADDONS_DIR = $(WOW_DIR)/Interface/AddOns

.PHONY: check install

check:
	for t in tests/*_test.lua; do luajit $$t || exit 1; done

install: check
	test -d "$(ADDONS_DIR)"
	rsync -a --delete ForeverDansk/ "$(ADDONS_DIR)/ForeverDansk/"
	@echo "Installed to $(ADDONS_DIR)/ForeverDansk. Run /reload in game."
