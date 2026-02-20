MCU = atmega328p
F_CPU = 16000000UL
TARGET = main

CC = "C:\avr\bin\avr-gcc"
OBJCOPY = "C:\avr\bin\avr-objcopy"
AVRDUDE = "C:\avr\bin\avrdude"

CFLAGS = -mmcu=$(MCU) -DF_CPU=$(F_CPU) -Wall -Os -I./drive

# Anpassa dessa beroende på din Arduino
PROGRAMMER = arduino
PORT = COM4          # ändra till rätt COM-port
BAUD = 115200

SRC = main.c HD44780.c
OBJ = $(SRC:.c=.o)

all: $(TARGET).hex

$(TARGET).hex: $(TARGET).elf
	$(OBJCOPY) -O ihex -R .eeprom $< $@

$(TARGET).elf: $(OBJ)
	$(CC) $(CFLAGS) $^ -o $@

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

flash: $(TARGET).hex
	$(AVRDUDE) -v -p $(MCU) -c $(PROGRAMMER) -P $(PORT) -b $(BAUD) -D -U flash:w:$(TARGET).hex:i

fuse:
	$(AVRDUDE) -v -p $(MCU) -c $(PROGRAMMER) -P $(PORT) \
	-U lfuse:w:0xFF:m -U hfuse:w:0xDA:m -U efuse:w:0xFD:m

clean:
	del /Q *.o *.elf *.hex 2>nul || exit 0
