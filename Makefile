# Build the macOS drag-and-drop app bundle for sanitize-ofx.py.
#
# Usage:
#   make app     # builds build/Sanitize OFX.app
#   make clean   # removes build/

APP_NAME := Sanitize OFX
APP_DIR  := build/$(APP_NAME).app
SCRIPT   := sanitize-ofx.py
SOURCE   := sanitize-ofx.applescript
STAMP    := build/.app-stamp

.PHONY: app clean

app: $(STAMP)

# The real target is a space-free stamp file so Make doesn't split the
# space-bearing bundle path into two targets. The bundle path is only ever
# referenced inside quoted recipe commands.
$(STAMP): $(SOURCE) $(SCRIPT)
	@rm -rf "$(APP_DIR)"
	@mkdir -p build
	osacompile -o "$(APP_DIR)" "$(SOURCE)"
	@mkdir -p "$(APP_DIR)/Contents/Resources"
	cp "$(SCRIPT)" "$(APP_DIR)/Contents/Resources/"
	@touch "$(STAMP)"
	@echo "Built $(APP_DIR)"

clean:
	rm -rf build
