SRC := writer.c
TARGET = writer
OBJS := $(SRC:.c=.o)
CROSS_COMPILE := 


COMP_PATH = 
COMPILER = gcc

ifeq ($(CROSS_COMPILE), aarch64-none-linux-gnu-)
	TOOL_PATH = /home/luke/arm_cross_toolchain
	COMP_PATH = $(TOOL_PATH)/arm64_linux/gcc-arm-10.3-2021.07-x86_64-aarch64-none-linux-gnu/bin/
	COMPILER  = aarch64-none-linux-gnu-gcc
endif

CC = $(COMP_PATH)$(COMPILER)

CFLAGS = 
LDFLAGS = 

all: $(TARGET)

$(TARGET) : $(OBJS)
	$(CC) $(CFLAGS) $(INCLUDES) $(OBJS) -o $(TARGET) $(LDFLAGS)

clean:
	-rm -f *.o $(TARGET) *.elf *.map
