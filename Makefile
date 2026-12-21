DEVKITPRO     := /opt/devkitpro
CROSS         := $(DEVKITPRO)/devkitPPC/bin/powerpc-eabi-
CC            := $(CROSS)gcc
CXX           := $(CROSS)g++
AS            := $(CROSS)as
READELF       := $(CROSS)readelf

MACHDEP       := -mcpu=750 -meabi -mhard-float
CPP_MACHDEP   := -DGEKKO -DHW_DOL -mogc $(MACHDEP)
BASE_CFLAGS   := $(CPP_MACHDEP) -Wall -Wextra -I$(DEVKITPRO)/libogc/include
BASE_CXXFLAGS := $(BASE_CFLAGS) -fno-exceptions -fno-rtti
BASE_ASFLAGS  := $(CPP_MACHDEP) -x assembler-with-cpp
LDFLAGS       := $(CPP_MACHDEP) -L$(DEVKITPRO)/libogc/lib/cube
LIBS          := -logc -lsysbase -lm

REL_CFLAGS    := $(BASE_CFLAGS) -O2
REL_CXXFLAGS  := $(BASE_CXXFLAGS) -O2
REL_ASFLAGS   := $(BASE_ASFLAGS)

DBG_CFLAGS    := $(BASE_CFLAGS) -Og -g3 -DDEBUG
DBG_CXXFLAGS  := $(BASE_CXXFLAGS) -Og -g3 -DDEBUG
DBG_ASFLAGS   := $(BASE_ASFLAGS) -g3 -DDEBUG

REL_DIR       := build/release
DBG_DIR       := build/debug

STRIP		  := $(CROSS)strip
TARGET        := boot.elf
DBG_TARGET    := build_dbg.elf

REL_OBJS      := $(REL_DIR)/banner.o $(REL_DIR)/main.o
DBG_OBJS      := $(DBG_DIR)/banner.o $(DBG_DIR)/main.o

.PHONY: all debug clean

all: $(TARGET)

debug: $(DBG_TARGET)

$(REL_DIR)/banner.o: source/banner.S | $(REL_DIR)
	$(CC) $(REL_ASFLAGS) -c $< -o $@

$(REL_DIR)/main.o: source/main.cpp | $(REL_DIR)
	$(CXX) $(REL_CXXFLAGS) -c $< -o $@

$(TARGET): $(REL_OBJS)
	$(CXX) $(LDFLAGS) $^ $(LIBS) -o $@
	$(STRIP) -s $@

$(DBG_DIR)/banner.o: source/banner.S | $(DBG_DIR)
	$(CC) $(DBG_ASFLAGS) -c $< -o $@

$(DBG_DIR)/main.o: source/main.cpp | $(DBG_DIR)
	$(CXX) $(DBG_CXXFLAGS) -c $< -o $@

$(DBG_TARGET): $(DBG_OBJS)
	$(CXX) $(LDFLAGS) -g3 $^ $(LIBS) -o $@

$(REL_DIR) $(DBG_DIR):
	mkdir -p $@

clean:
	@rm -rf build $(TARGET) $(DBG_TARGET)
	@echo "clean ..."
