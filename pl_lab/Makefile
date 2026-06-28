CXX := g++-7
CXXFLAGS := -std=gnu++98 -Wall -Wno-write-strings

BUILD_DIR := build

.PHONY: all clean test

all: $(BUILD_DIR)/plc $(BUILD_DIR)/plrun

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(BUILD_DIR)/plc: C/src/PL/PL.cpp C/src/PL/common.h | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) C/src/PL/PL.cpp -o $@

$(BUILD_DIR)/plrun: C/src/interpret/interpret.cpp C/src/interpret/common.h | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) C/src/interpret/interpret.cpp -o $@

test: all
	cd tests && ../$(BUILD_DIR)/plc extended_statements.pl && ../$(BUILD_DIR)/plrun extended_statements.pld

clean:
	rm -rf $(BUILD_DIR) tests/*.lst tests/*.pld tests/*.lab
