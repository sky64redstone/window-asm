include make/build-repo.mk

ASM = nasm
LD  = g++

ASMFLAGS = -f elf64 -I $(SRC)
LDFLAGS = -Lbuild/window-c/build -lwindow_c -lwindow
#LDFLAGS = -Lbuild/window-c/build \
#  -lwindow_c -lwindow \
#  -lstdc++ -lm -lc -lgcc \
#  -dynamic-linker /lib64/ld-linux-x86-64.so.2 \
#  -o build/window-asm 

SRC   = src
BUILD = build
WIN_C = git@github.com:sky64redstone/window-c.git
WIN_C_BRANCH = v1.3

ASM_SRC = $(SRC)/main.asm
ASM_OBJ = $(ASM_SRC:$(SRC)/%.asm=$(BUILD)/%.o)

TARGET = $(BUILD)/window-asm

all: $(TARGET)

$(TARGET): window-c $(ASM_OBJ)
	$(LD) -no-pie $(ASM_OBJ) $(LDFLAGS) -o $(TARGET)

$(BUILD):
	mkdir -p $(BUILD)

$(BUILD)/%.o: $(SRC)/%.asm | $(BUILD)
	$(ASM) $(ASMFLAGS) $< -o $@

$(eval $(call build_repo,window-c,$(WIN_C),$(WIN_C_BRANCH)))

clean:
	rm -rf $(BUILD)

run: all
	LD_LIBRARY_PATH=$(BUILD)/window-c/build ./$(TARGET)

debug: all
	LD_LIBRARY_PATH=$(BUILD)/window-c/build gdb ./$(TARGET)
