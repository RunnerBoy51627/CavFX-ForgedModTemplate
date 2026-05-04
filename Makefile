CC ?= gcc

MOD_NAME := ExampleForgedMod
BUILD_DIR := build
OBJ_DIR := $(BUILD_DIR)/obj
PACKAGE_DIR := $(BUILD_DIR)/package/$(MOD_NAME)

ifeq ($(OS),Windows_NT)
	TARGET := $(BUILD_DIR)/$(MOD_NAME).dll
	DLL_FLAGS := -shared
else
	TARGET := $(BUILD_DIR)/lib$(MOD_NAME).so
	DLL_FLAGS := -shared -fPIC
endif

CFLAGS ?= -O2 -Wall -Wextra -Iinclude

SOURCES := src/mod.c
OBJECTS := $(SOURCES:src/%.c=$(OBJ_DIR)/%.o)

.PHONY: all clean package dirs

all: $(TARGET) package
	@echo "Built $(TARGET)"
	@echo "Package created at $(PACKAGE_DIR)"

dirs:
	@mkdir -p $(OBJ_DIR) $(BUILD_DIR) $(PACKAGE_DIR)

$(OBJ_DIR)/%.o: src/%.c | dirs
	$(CC) $(CFLAGS) -c $< -o $@

$(TARGET): $(OBJECTS) | dirs
	$(CC) $(DLL_FLAGS) -o $@ $(OBJECTS)

package: $(TARGET) | dirs
	@cp forged.mod.json $(PACKAGE_DIR)/
	@cp $(TARGET) $(PACKAGE_DIR)/
	@if [ -d assets ]; then cp -r assets $(PACKAGE_DIR)/; fi
	@if [ -d config ]; then cp -r config $(PACKAGE_DIR)/; fi

clean:
	rm -rf $(BUILD_DIR)
