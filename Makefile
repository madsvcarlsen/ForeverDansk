WOW_DIR ?= /home/vestgard/Games/battlenet/drive_c/Program Files (x86)/World of Warcraft/_forever_
ADDONS_DIR = $(WOW_DIR)/Interface/AddOns
BUILD ?= 1.60.1.71346

.PHONY: check install coverage report windows vendelbo

check:
	for t in tests/*_test.lua; do luajit $$t || exit 1; done
	python3 -I tests/report_test.py

install: check
	test -d "$(ADDONS_DIR)"
	rsync -a --delete ForeverDansk/ "$(ADDONS_DIR)/ForeverDansk/"
	@echo "Installed to $(ADDONS_DIR)/ForeverDansk. Run /reload in game."

coverage:
	python3 -I tools/coverage.py $(BUILD) $(CATEGORY)

report:
	python3 -I tools/report.py $(BUILD) $(COLUMN)

windows:
	python3 -I tools/windows.py $(BUILD) > ForeverDansk/Windows/WindowKeys.lua

vendelbo:
	luajit tools/vendelbo.lua
	python3 -I tools/spells.py vendelbo data/vendelbo_daDK.tsv > ForeverDansk/Locales/VendelboWords.lua
