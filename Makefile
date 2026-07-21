# Build the macOS drag-and-drop app bundle for sanitize-ofx.py.
#
# Usage:
#   make app     # builds build/Sanitize OFX.app
#   make clean   # removes build/

APP_NAME := Sanitize OFX
APP_DIR  := build/$(APP_NAME).app
SCRIPT   := sanitize-ofx.py
SOURCE   := sanitize-ofx.applescript

.PHONY: app clean

app: $(APP_DIR)

$(APP_DIR): $(SOURCE) $(SCRIPT)
	@rm -rf "$(APP_DIR)"
	@mkdir -p build
	osacompile -o "$(APP_DIR)" "$(SOURCE)"
	@mkdir -p "$(APP_DIR)/Contents/Resources"
	cp "$(SCRIPT)" "$(APP_DIR)/Contents/Resources/"
	@echo "Built $(APP_DIR)"

clean:
	rm -rf build
