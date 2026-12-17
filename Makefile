WOW_DIR ?= /home/vestgard/Games/battlenet/drive_c/Program Files (x86)/World of Warcraft/_forever_
ADDONS_DIR = $(WOW_DIR)/Interface/AddOns
BUILD ?= 1.60.1.71346

.PHONY: check install coverage report windows vendelbo

check:
	for t in tests/*_test.lua; do luajit $$t || exit 1; done
	python3 -I tests/report_test.py

install: check
	test -d "$(ADDONS_DIR)"
	for d in ForeverDansk ForeverDansk_*; do rsync -a --delete $$d/ "$(ADDONS_DIR)/$$d/" || exit 1; done
	@echo "Installed ForeverDansk and its parts to $(ADDONS_DIR). Run /reload in game."

coverage:
	python3 -I tools/coverage.py $(BUILD) $(CATEGORY)

report:
	python3 -I tools/report.py $(BUILD) $(COLUMN)

windows:
	python3 -I tools/windows.py $(BUILD) > ForeverDansk/Windows/WindowKeys.lua

vendelbo:
	luajit tools/vendelbo.lua
	python3 -I tools/spells.py vendelbo data/vendelbo_daDK.tsv > ForeverDansk_Dialekt/VendelboWords.lua
	python3 -I tools/spells.py dialects data/dialects_daDK.tsv > ForeverDansk_Dialekt/RaceTexts_daDK.lua
