<!-- Please do not change this html logo with link -->

<a target="_blank" href="https://www.microchip.com/" id="top-of-page">
   <picture>
      <source media="(prefers-color-scheme: light)" srcset="images/mchp_logo_light.png" width="350">
      <source media="(prefers-color-scheme: dark)" srcset="images/mchp_logo_dark.png" width="350">
      <img alt="Microchip Technologies Inc." src="https://www.microchip.com/content/experience-fragments/mchp/en_us/site/header/master/_jcr_content/root/responsivegrid/header/logo.coreimg.100.300.png/1605828081463/microchip.png">
   </picture>
</a>

# 7-Segment Display Decoder — Use Cases for CLB Using the PIC16F13276 Microcontroller with MCC Melody

This repository provides three MPLAB® X projects for interfacing the Configurable Logic Block (CLB) and I/O Ports peripherals with a 7-segment display to show hexadecimal numbers:

- [7-Segment Display Decoder with LUTs](pic16f13276-7-segment-decoder-luts-mplab-mcc.X)
- [7-Segment Display Decoder with Logic Gates](pic16f13276-7-segment-decoder-gates-mplab-mcc.X)
- [7-Segment Display Decoder with Verilog HDL](pic16f13276-7-segment-decoder-hdl-mplab-mcc.X)


<br><img src="images/7-segment-connections.png" width="1000">

The CLB peripheral is a collection of logic elements that can be programmed to perform a wide variety of digital logic functions. The logic function may be completely combinational, sequential, or a mix of the two, enabling users to incorporate hardware-based custom logic into their applications.

## Related Documentation

More details and code examples on the PIC16F13276 can be found at the following links:

- [PIC16F13276 Product Page](https://www.microchip.com/en-us/product/PIC16F13276?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_MMTCha_PIC16F13276&utm_content=PIC16F13276-7-segment-decoder-mplab-mcc&utm_bu=MCU08)
- [PIC16F13276 Code Examples on Discover](https://mplab-discover.microchip.com/v2?dsl=PIC16F13276)
- [PIC16F13276 Code Examples on GitHub](https://github.com/microchip-pic-avr-examples/?q=PIC16F13276)

## Software Used

- [MPLAB X IDE v6.30 or newer](https://www.microchip.com/en-us/tools-resources/develop/mplab-x-ide?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_MMTCha_PIC16F13276&utm_content=PIC16F13276-7-segment-decoder-mplab-mcc&utm_bu=MCU08)
- [MPLAB XC8 v3.10 or newer](https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_MMTCha_PIC16F13276&utm_content=PIC16F13276-7-segment-decoder-mplab-mcc&utm_bu=MCU08)
- [PIC16F1xxxx_DFP v1.29.444 or newer](https://packs.download.microchip.com/)

## Hardware Used

- The [PIC16F13276 Curiosity Nano Development board](https://www.microchip.com/en-us/development-tool/ev18z11a?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_MMTCha_PIC16F13276&utm_content=PIC16F13276-7-segment-decoder-mplab-mcc&utm_bu=MCU08) is used as a test platform:
  <br><img src="images/pic16f13276-cnano.png" width="600">

- The [7-Segment Display Data Sheet](https://www.farnell.com/datasheets/1918247.pdf)
  <br><img src="images/7-segment-display.png" width="400">

- 7 x 330 ohm Resistors

## Operation

To program the Curiosity Nano board with this MPLAB X project, follow the steps provided in the [How to Program the Curiosity Nano Board](#how-to-program-the-curiosity-nano-board) chapter.<br><br>

## Concept

This example demonstrates the capabilities of the CLB, a Core Independent Peripheral (CIP), that can control and manipulate the transmitted data through the I/O Ports for the Software Input Register of the CLB (CLBSWIN). This software register is incremented with 1 after each iteration, between 0 and 15, values that are displayed in hexadecimal on the display.

This application includes three different solutions through the CLB peripheral.
 * The first application uses seven different Look-up Table (LUT) embedded circuits for each pin of the display. 
 * The second one uses only logic gates: AND, NOT, OR.
 * The third one demonstrates the use of Hardware Description Language (HDL) to implement combinational logic.
 <br>All implementations present the same result. The used display is Common Cathode, and in this type of display, all the cathode connections of the LED segments are connected together to logic `0` or ground. The separate segments are lightened by applying the logic `1` or HIGH signal through a current limiting resistor to forward bias the individual anode terminals `a` to `g`, as below.

<br><img src="images/common-cathode-7-segment.png" width="600">

The table below presents the truth table that correctly displays the hexadecimal number on a 7-segment display, depending on the input values.

|           |    In     |           |           | |       |       |       |   Out   |       |       |       |   Displayed Symbol   |
| :-------: | :-------: | :-------: | :-------: |-| :---: | :---: | :---: | :-----: | :---: | :---: | :---: | :------------------: |
| **SWIN3** | **SWIN2** | **SWIN1** | **SWIN0** | | **g** | **f** | **e** |  **d**  | **c** | **b** | **a** |                      |
|     0     |     0     |     0     |     0     | |   0   |   1   |   1   |    1    |   1   |   1   |   1   |        **0**         |
|     0     |     0     |     0     |     1     | |   0   |   0   |   0   |    0    |   1   |   1   |   0   |        **1**         |
|     0     |     0     |     1     |     0     | |   1   |   0   |   1   |    1    |   0   |   1   |   1   |        **2**         |
|     0     |     0     |     1     |     1     | |   1   |   0   |   0   |    1    |   1   |   1   |   1   |        **3**         |
|     0     |     1     |     0     |     0     | |   1   |   1   |   0   |    0    |   1   |   1   |   0   |        **4**         |
|     0     |     1     |     0     |     1     | |   1   |   1   |   0   |    1    |   1   |   0   |   1   |        **5**         |
|     0     |     1     |     1     |     0     | |   1   |   1   |   1   |    1    |   1   |   0   |   1   |        **6**         |
|     0     |     1     |     1     |     1     | |   0   |   0   |   0   |    0    |   1   |   1   |   1   |        **7**         |
|     1     |     0     |     0     |     0     | |   1   |   1   |   1   |    1    |   1   |   1   |   1   |        **8**         |
|     1     |     0     |     0     |     1     | |   1   |   1   |   0   |    1    |   1   |   1   |   1   |        **9**         |
|     1     |     0     |     1     |     0     | |   1   |   1   |   1   |    0    |   1   |   1   |   1   |        **A**         |
|     1     |     0     |     1     |     1     | |   1   |   1   |   1   |    1    |   1   |   0   |   0   |        **b**         |
|     1     |     1     |     0     |     0     | |   0   |   1   |   1   |    1    |   0   |   0   |   1   |        **C**         |
|     1     |     1     |     0     |     1     | |   1   |   0   |   1   |    1    |   1   |   1   |   0   |        **d**         |
|     1     |     1     |     1     |     0     | |   1   |   1   |   1   |    1    |   0   |   0   |   1   |        **E**         |
|     1     |     1     |     1     |     1     | |   1   |   1   |   1   |    0    |   0   |   0   |   1   |        **F**         |

<br> All three projects implement the combinational logic of the 7-segment decoder using the CLB peripheral, but in three different manners. The main idea of the application is to display all the hexadecimal values on a 7-segment display, using software data from the main project interfaced with the CLB.<br>

The first project is described by seven LUTs circuits as in the figure below. Each LUT corresponds to one of the inputs of the 7-segment display, called from `a` to `f`, and its value is `1` or `0`, according to the table above.

<br><img src="images/7-segment-luts-diagram.png" width="1200">

The second project is defined by the CLB that configures only logic gates (NOT, AND, OR) and presents a higher complexity than the first project. Each final output of the logic gates corresponds to one of the inputs of the 7-segment display, called from `a` to `f`, and its value is `1` or `0`, according to the table above.

<br><img src="images/7-segment-gates-diagram.png" width="1200">

The third project is described by an HDL module, implemented in Verilog as in the figure below. 

<br><img src="images/7-segment-hdl-diagram.png" width="1200">

The four inputs are grouped as a 4-bit bus, named `i`. <br>
The seven outputs are grouped as a 7-bit bus, named `o`. <br>
In between is inserted a combinational logic implemented as a `case` statement within an `always` block sensitive to all signals of the bus `i`.<br>
The Verilog code is reproduced below.
```v
module display_hdl(i0, i1, i2, i3, o0, o1, o2, o3, o4, o5, o6);
  input i0, i1, i2, i3;
  output o0, o1, o2, o3, o4, o5, o6;
  reg [6:0]o;
  reg [3:0]i;
  assign i = {i3, i2, i1, i0};
  always @(*) begin
    case(i)    //     gfedcba
      4'h0:    o = 7'b0111111; // 0
      4'h1:    o = 7'b0000110; // 1
      4'h2:    o = 7'b1011011; // 2
      4'h3:    o = 7'b1001111; // 3
      4'h4:    o = 7'b1100110; // 4
      4'h5:    o = 7'b1101101; // 5
      4'h6:    o = 7'b1111101; // 6
      4'h7:    o = 7'b0000111; // 7
      4'h8:    o = 7'b1111111; // 8
      4'h9:    o = 7'b1101111; // 9
      4'hA:    o = 7'b1110111; // A
      4'hB:    o = 7'b1111100; // b
      4'hC:    o = 7'b0111001; // C
      4'hD:    o = 7'b1011110; // d
      4'hE:    o = 7'b1111001; // E
      default: o = 7'b1110001; // F
    endcase
  end
  assign {o6, o5, o4, o3, o2, o1, o0} = o;
endmodule
```

## Setup

The following peripheral and clock configurations are set up using MPLAB Code Configurator (MCC) Melody for the PIC16F13276:

1. Configurations Bits:

   - CONFIG1:
     - External Oscillator mode selection bits: Oscillator not enabled
     - Power-up default value for COSC bits: HFINTOSC (1MHz)
       <br><img src="images/mcc_config_bits_1.png" width="400">
   - CONFIG2:
     - Brown-out reset enable bits: Brown-out reset disabled
       <br><img src="images/mcc_config_bits_2.png" width="400">
   - CONFIG3:
     - WDT operating mode: WDT Disabled, SEN is ignored
       <br><img src="images/mcc_config_bits_3.png" width="400">

2. Clock Control:

   - Clock Source: HFINTOSC
   - HF Internal Clock: 4_MHz
   - Clock Divider: 1
     <br><img src="images/mcc_clock_control.png" width="400">

3. CLB1:

   - Enable CLB: Enabled
   - Clock Selection: HFINTOSC
   - Clock Divider: Divide clock source by 1
     <br><img src="images/mcc_clb.png" width="400">

4. CRC:

   - Auto-configured by CLB

5. Pin Grid View:
   - CLBPPSOUT0: RA0 (Signal to `a` display segment)
   - CLBPPSOUT1: RA1 (Signal to `b` display segment)
   - CLBPPSOUT2: RA2 (Signal to `c` display segment)
   - CLBPPSOUT3: RA3 (Signal to `d` display segment)
   - CLBPPSOUT4: RA4 (Signal to `e` display segment)
   - CLBPPSOUT5: RA5 (Signal to `f` display segment)
   - CLBPPSOUT6: RA6 (Signal to `g` display segment)
     <br><img src="images/mcc_pin_grid_view.png" width="1000">

<br>

## Demo

The demo below presents the incrementing numbers in hexadecimal between `0` and `F` (hexadecimal values) that are shown on the 7-segment display.<br>
The 330 ohm resistors are needed to limit the current between each LED and I/O pins of the microcontroller.

<br><img src="images/demo.gif" width="600">

**Note:** The demo is at 2x speed.

<br>

## Summary

This example demonstrates the capabilities of the CLB, a CIP that can manipulate the data from the software, while also displaying it in a 7-segment LED view.

<br>

## How to Program the Curiosity Nano Board

This chapter demonstrates how to use the MPLAB X IDE to program a PIC® device with an Example_Project.X. This is applicable to other projects.

1.  Connect the board to the PC.

2.  Open the Example_Project.X project in MPLAB X IDE.

3.  Set the Example_Project.X project as main project.
    <br>Right click the project in the **Projects** tab and click **Set as Main Project**.
    <br><img src="images/Program_Set_as_Main_Project.png" width="600">

4.  Clean and build the Example_Project.X project.
    <br>Right click the **Example_Project.X** project and select **Clean and Build**.
    <br><img src="images/Program_Clean_and_Build.png" width="600">

5.  Select **PICxxxxx Curiosity Nano** in the Connected Hardware Tool section of the project settings:
    <br>Right click the project and click **Properties**.
    <br>Click the arrow under the Connected Hardware Tool.
    <br>Select **PICxxxxx Curiosity Nano** (click the **SN**), click **Apply** and then click **OK**:
    <br><img src="images/Program_Tool_Selection.png" width="600">

6.  Program the project to the board.
    <br>Right click the project and click **Make and Program Device**.
    <br><img src="images/Program_Make_and_Program_Device.png" width="600">

<br>

---

## Menu

- [Back to Top](#7-segment-display-decoder--use-cases-for-clb-using-the-PIC16F13276-microcontroller-with-mcc-melody)
- [Back to Related Documentation](#related-documentation)
- [Back to Software Used](#software-used)
- [Back to Hardware Used](#hardware-used)
- [Back to Operation](#operation)
- [Back to Concept](#concept)
- [Back to Setup](#setup)
- [Back to Demo](#demo)
- [Back to Summary](#summary)
- [Back to How to Program the Curiosity Nano Board](#how-to-program-the-curiosity-nano-board)
