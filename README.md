# SPI Master Module with Dynamic SCLK Generation

## Overview
This project implements an SPI master module in SystemVerilog, designed to generate accurate SCLK signals for all combinations of CPOL (Clock Polarity) and CPHA (Clock Phase). The module is fully compliant with standard SPI modes and utilizes a counter-based method to derive a lower-frequency SCLK from a high-frequency system clock.

## Key Highlights
- **Dynamic SPI Mode Support:** Supports all SPI modes through configurable CPOL and CPHA settings.
- **Accurate SCLK Generation:** SCLK is derived using counter-based division, ensuring stable and controllable timing.
- **Tools Used:** QuestaSim, EDA Playground.

## Features
- Fully configurable CPOL and CPHA for compatibility with any SPI slave device.
- Reliable clock generation for robust SPI communication.
- Easily adaptable for different system clock frequencies.

## Getting Started
1. Clone the repository:
   ```bash
   git clone https://github.com/vishnu1605DC/SPI_master.git
   ```
2. Open and simulate the SystemVerilog source files using QuestaSim or EDA Playground.

## Usage
- Configure CPOL and CPHA as required by your SPI slave device.
- Integrate the SPI master module in your project for dynamic SCLK generation and reliable SPI communication.

## License
This project is licensed under the MIT License.

---
*Designed and maintained by vishnu1605DC*