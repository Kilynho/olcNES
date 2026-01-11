# Makefile para olcNES
# Emulador NES basado en olcPixelGameEngine

# Compilador y flags
CXX = g++
CXXFLAGS = -std=c++17 -O2 -Wall -Wextra
LDFLAGS = -lX11 -lGL -lpthread -lpng -lstdc++fs

# Directorios
BUILD_DIR = build
BIN_DIR = bin

# Ejecutables
EXECUTABLES = \
	$(BIN_DIR)/olcNES_Part2_CPU \
	$(BIN_DIR)/olcNES_Part3_Buses \
	$(BIN_DIR)/olcNES_Part4_PPU_Backgrounds \
	$(BIN_DIR)/olcNES_Part5_PPU_Foregrounds \
	$(BIN_DIR)/olcNES_Part7_Mappers_Sounds

# Regla por defecto
all: $(EXECUTABLES)

# Crear directorios necesarios
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(BIN_DIR):
	mkdir -p $(BIN_DIR)

# Parte 2: CPU
PART2_OBJ = \
	$(BUILD_DIR)/Part2_olcNes_Video1_6502.o \
	$(BUILD_DIR)/Part2_olc6502.o \
	$(BUILD_DIR)/Part2_Bus.o

$(BUILD_DIR)/Part2_olcNes_Video1_6502.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part#2 - CPU/olcNes_Video1_6502.cpp" -o $@

$(BUILD_DIR)/Part2_olc6502.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part#2 - CPU/olc6502.cpp" -o $@

$(BUILD_DIR)/Part2_Bus.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part#2 - CPU/Bus.cpp" -o $@

$(BIN_DIR)/olcNES_Part2_CPU: $(PART2_OBJ) | $(BIN_DIR)
	$(CXX) $(PART2_OBJ) -o $@ $(LDFLAGS)

# Parte 3: Buses, Rams, Roms & Mappers
PART3_OBJ = \
	$(BUILD_DIR)/Part3_olcNes_Video2_2C02.o \
	$(BUILD_DIR)/Part3_olc6502.o \
	$(BUILD_DIR)/Part3_olc2C02.o \
	$(BUILD_DIR)/Part3_Bus.o \
	$(BUILD_DIR)/Part3_Cartridge.o \
	$(BUILD_DIR)/Part3_Mapper.o \
	$(BUILD_DIR)/Part3_Mapper_000.o

$(BUILD_DIR)/Part3_olcNes_Video2_2C02.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #3 - Buses, Rams, Roms & Mappers/olcNes_Video2_2C02.cpp" -o $@

$(BUILD_DIR)/Part3_olc6502.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #3 - Buses, Rams, Roms & Mappers/olc6502.cpp" -o $@

$(BUILD_DIR)/Part3_olc2C02.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #3 - Buses, Rams, Roms & Mappers/olc2C02.cpp" -o $@

$(BUILD_DIR)/Part3_Bus.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #3 - Buses, Rams, Roms & Mappers/Bus.cpp" -o $@

$(BUILD_DIR)/Part3_Cartridge.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #3 - Buses, Rams, Roms & Mappers/Cartridge.cpp" -o $@

$(BUILD_DIR)/Part3_Mapper.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #3 - Buses, Rams, Roms & Mappers/Mapper.cpp" -o $@

$(BUILD_DIR)/Part3_Mapper_000.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #3 - Buses, Rams, Roms & Mappers/Mapper_000.cpp" -o $@

$(BIN_DIR)/olcNES_Part3_Buses: $(PART3_OBJ) | $(BIN_DIR)
	$(CXX) $(PART3_OBJ) -o $@ $(LDFLAGS)

# Parte 4: PPU Backgrounds
PART4_OBJ = \
	$(BUILD_DIR)/Part4_olcNes_PPU_Backgrounds.o \
	$(BUILD_DIR)/Part4_olc6502.o \
	$(BUILD_DIR)/Part4_olc2C02.o \
	$(BUILD_DIR)/Part4_Bus.o \
	$(BUILD_DIR)/Part4_Cartridge.o \
	$(BUILD_DIR)/Part4_Mapper.o \
	$(BUILD_DIR)/Part4_Mapper_000.o

$(BUILD_DIR)/Part4_olcNes_PPU_Backgrounds.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #4 - PPU Backgrounds/olcNes_PPU_Backgrounds.cpp" -o $@

$(BUILD_DIR)/Part4_olc6502.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #4 - PPU Backgrounds/olc6502.cpp" -o $@

$(BUILD_DIR)/Part4_olc2C02.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #4 - PPU Backgrounds/olc2C02.cpp" -o $@

$(BUILD_DIR)/Part4_Bus.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #4 - PPU Backgrounds/Bus.cpp" -o $@

$(BUILD_DIR)/Part4_Cartridge.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #4 - PPU Backgrounds/Cartridge.cpp" -o $@

$(BUILD_DIR)/Part4_Mapper.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #4 - PPU Backgrounds/Mapper.cpp" -o $@

$(BUILD_DIR)/Part4_Mapper_000.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #4 - PPU Backgrounds/Mapper_000.cpp" -o $@

$(BIN_DIR)/olcNES_Part4_PPU_Backgrounds: $(PART4_OBJ) | $(BIN_DIR)
	$(CXX) $(PART4_OBJ) -o $@ $(LDFLAGS)

# Parte 5: PPU Foregrounds
PART5_OBJ = \
	$(BUILD_DIR)/Part5_olcNes_PPU_Foregrounds.o \
	$(BUILD_DIR)/Part5_olc6502.o \
	$(BUILD_DIR)/Part5_olc2C02.o \
	$(BUILD_DIR)/Part5_Bus.o \
	$(BUILD_DIR)/Part5_Cartridge.o \
	$(BUILD_DIR)/Part5_Mapper.o \
	$(BUILD_DIR)/Part5_Mapper_000.o

$(BUILD_DIR)/Part5_olcNes_PPU_Foregrounds.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #5 - PPU Foregrounds/olcNes_PPU_Foregrounds.cpp" -o $@

$(BUILD_DIR)/Part5_olc6502.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #5 - PPU Foregrounds/olc6502.cpp" -o $@

$(BUILD_DIR)/Part5_olc2C02.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #5 - PPU Foregrounds/olc2C02.cpp" -o $@

$(BUILD_DIR)/Part5_Bus.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #5 - PPU Foregrounds/Bus.cpp" -o $@

$(BUILD_DIR)/Part5_Cartridge.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #5 - PPU Foregrounds/Cartridge.cpp" -o $@

$(BUILD_DIR)/Part5_Mapper.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #5 - PPU Foregrounds/Mapper.cpp" -o $@

$(BUILD_DIR)/Part5_Mapper_000.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #5 - PPU Foregrounds/Mapper_000.cpp" -o $@

$(BIN_DIR)/olcNES_Part5_PPU_Foregrounds: $(PART5_OBJ) | $(BIN_DIR)
	$(CXX) $(PART5_OBJ) -o $@ $(LDFLAGS)

# Parte 7: Mappers & Basic Sounds
PART7_OBJ = \
	$(BUILD_DIR)/Part7_olcNes_Sounds1.o \
	$(BUILD_DIR)/Part7_olc6502.o \
	$(BUILD_DIR)/Part7_olc2C02.o \
	$(BUILD_DIR)/Part7_olc2A03.o \
	$(BUILD_DIR)/Part7_Bus.o \
	$(BUILD_DIR)/Part7_Cartridge.o \
	$(BUILD_DIR)/Part7_Mapper.o \
	$(BUILD_DIR)/Part7_Mapper_000.o \
	$(BUILD_DIR)/Part7_Mapper_001.o \
	$(BUILD_DIR)/Part7_Mapper_002.o \
	$(BUILD_DIR)/Part7_Mapper_003.o \
	$(BUILD_DIR)/Part7_Mapper_004.o \
	$(BUILD_DIR)/Part7_Mapper_066.o

$(BUILD_DIR)/Part7_olcNes_Sounds1.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #7 - Mappers & Basic Sounds/olcNes_Sounds1.cpp" -o $@

$(BUILD_DIR)/Part7_olc6502.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #7 - Mappers & Basic Sounds/olc6502.cpp" -o $@

$(BUILD_DIR)/Part7_olc2C02.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #7 - Mappers & Basic Sounds/olc2C02.cpp" -o $@

$(BUILD_DIR)/Part7_olc2A03.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #7 - Mappers & Basic Sounds/olc2A03.cpp" -o $@

$(BUILD_DIR)/Part7_Bus.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #7 - Mappers & Basic Sounds/Bus.cpp" -o $@

$(BUILD_DIR)/Part7_Cartridge.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #7 - Mappers & Basic Sounds/Cartridge.cpp" -o $@

$(BUILD_DIR)/Part7_Mapper.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #7 - Mappers & Basic Sounds/Mapper.cpp" -o $@

$(BUILD_DIR)/Part7_Mapper_000.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #7 - Mappers & Basic Sounds/Mapper_000.cpp" -o $@

$(BUILD_DIR)/Part7_Mapper_001.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #7 - Mappers & Basic Sounds/Mapper_001.cpp" -o $@

$(BUILD_DIR)/Part7_Mapper_002.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #7 - Mappers & Basic Sounds/Mapper_002.cpp" -o $@

$(BUILD_DIR)/Part7_Mapper_003.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #7 - Mappers & Basic Sounds/Mapper_003.cpp" -o $@

$(BUILD_DIR)/Part7_Mapper_004.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #7 - Mappers & Basic Sounds/Mapper_004.cpp" -o $@

$(BUILD_DIR)/Part7_Mapper_066.o:
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c "Part #7 - Mappers & Basic Sounds/Mapper_066.cpp" -o $@

$(BIN_DIR)/olcNES_Part7_Mappers_Sounds: $(PART7_OBJ) | $(BIN_DIR)
	$(CXX) $(PART7_OBJ) -o $@ $(LDFLAGS) -lasound

# Reglas para compilar partes individuales
part2: $(BIN_DIR)/olcNES_Part2_CPU
part3: $(BIN_DIR)/olcNES_Part3_Buses
part4: $(BIN_DIR)/olcNES_Part4_PPU_Backgrounds
part5: $(BIN_DIR)/olcNES_Part5_PPU_Foregrounds
part7: $(BIN_DIR)/olcNES_Part7_Mappers_Sounds

# Limpiar
clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)

# Limpiar y recompilar
rebuild: clean all

# Ayuda
help:
	@echo "Makefile para olcNES"
	@echo ""
	@echo "Uso:"
	@echo "  make              - Compila todas las partes"
	@echo "  make part2        - Compila solo la Parte 2 (CPU)"
	@echo "  make part3        - Compila solo la Parte 3 (Buses)"
	@echo "  make part4        - Compila solo la Parte 4 (PPU Backgrounds)"
	@echo "  make part5        - Compila solo la Parte 5 (PPU Foregrounds)"
	@echo "  make part7        - Compila solo la Parte 7 (Mappers & Sounds)"
	@echo "  make clean        - Elimina archivos compilados"
	@echo "  make rebuild      - Limpia y recompila todo"
	@echo "  make help         - Muestra esta ayuda"
	@echo ""
	@echo "Ejecutables generados en: $(BIN_DIR)/"

.PHONY: all clean rebuild help part2 part3 part4 part5 part7
