CROSS   ?= riscv64-linux-gnu-
CC       = $(CROSS)gcc
OBJDUMP  = $(CROSS)objdump
QEMU    ?= qemu-riscv64
ARCH    ?= rv64gc
ABI     ?= lp64d
QEMU_FLAGS ?=

BUILD  := build
TARGET := $(BUILD)/programa

# Assembly principal em src/; rotinas auxiliares opcionais em lib/.
SOURCES := $(sort $(wildcard src/*.s src/*.S lib/*.s lib/*.S))
OBJECTS := $(addprefix $(BUILD)/,$(addsuffix .o,$(SOURCES)))

ARCH_FLAGS := -march=$(ARCH) -mabi=$(ABI)
ASFLAGS ?= -g
LDFLAGS ?=

.PHONY: all run disasm trace clean

all: $(TARGET)

$(TARGET): $(OBJECTS)
	@mkdir -p $(@D)
	$(CC) $(ARCH_FLAGS) -nostdlib -static -no-pie -Wl,-e,_start $(LDFLAGS) -o $@ $^

$(BUILD)/%.s.o: %.s
	@mkdir -p $(@D)
	$(CC) $(ARCH_FLAGS) $(ASFLAGS) -c $< -o $@

$(BUILD)/%.S.o: %.S
	@mkdir -p $(@D)
	$(CC) $(ARCH_FLAGS) $(ASFLAGS) -MMD -MP -c $< -o $@

-include $(OBJECTS:.o=.d)

run: $(TARGET)
	$(QEMU) $(QEMU_FLAGS) ./$(TARGET)

disasm: $(TARGET)
	$(OBJDUMP) -d -M no-aliases $(TARGET)

trace: $(TARGET)
	$(QEMU) $(QEMU_FLAGS) -strace ./$(TARGET)

clean:
	rm -rf $(BUILD)
	mkdir -p $(BUILD)
