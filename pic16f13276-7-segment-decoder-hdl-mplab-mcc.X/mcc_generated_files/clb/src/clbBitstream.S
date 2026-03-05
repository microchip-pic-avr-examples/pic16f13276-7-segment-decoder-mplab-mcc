/**
 *  @file clbBitstream.s
 *
 *  @brief CLB bitstream data for the PIC16F132xy device family
 *
 **/
/*
© [2026] Microchip Technology Inc. and its subsidiaries.

    Subject to your compliance with these terms, you may use Microchip 
    software and any derivatives exclusively with Microchip products. 
    You are responsible for complying with 3rd party license terms  
    applicable to your use of 3rd party software (including open source  
    software) that may accompany Microchip software. SOFTWARE IS ?AS IS.? 
    NO WARRANTIES, WHETHER EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS 
    SOFTWARE, INCLUDING ANY IMPLIED WARRANTIES OF NON-INFRINGEMENT,  
    MERCHANTABILITY, OR FITNESS FOR A PARTICULAR PURPOSE. IN NO EVENT 
    WILL MICROCHIP BE LIABLE FOR ANY INDIRECT, SPECIAL, PUNITIVE, 
    INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE, COST OR EXPENSE OF ANY 
    KIND WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED, EVEN IF 
    MICROCHIP HAS BEEN ADVISED OF THE POSSIBILITY OR THE DAMAGES ARE 
    FORESEEABLE. TO THE FULLEST EXTENT ALLOWED BY LAW, MICROCHIP?S 
    TOTAL LIABILITY ON ALL CLAIMS RELATED TO THE SOFTWARE WILL NOT 
    EXCEED AMOUNT OF FEES, IF ANY, YOU PAID DIRECTLY TO MICROCHIP FOR 
    THIS SOFTWARE.
*/

/*
    The bitstream data can be accesed from C source code by referencing the 'start_clb_config' symbol as such:

    extern uint16_t start_clb_config;
    uint16_t clbStartAddress = (uint16_t) &start_clb_config;

    IMPORTANT: You must always use the address of these symbols and not the value of the symbols themselves.
               If values instead of addresses are used, the linker will silently generate incorrect code.

    uint16_t clbStartAddress = start_clb_config; // This is incorrect!

    NOTE: This module requires C preprocessing.
          This can be enabled via the command line option: -xassembler-with-cpp
*/


#include <xc.inc>

#if !( defined(_16F13214) || defined(_16F13215) || defined(_16F13216) || \
	defined(_16F13224) || defined(_16F13225) || defined(_16F13226) || \
	defined(_16F13244) || defined(_16F13245) || defined(_16F13246) || \
	defined(_16F13254) || defined(_16F13255) || defined(_16F13256) || \
	defined(_16F13274) || defined(_16F13275) || defined(_16F13276) )      
	   
    #warning This assembly file is intended to be used only with the PIC16F132xy device family!
#endif

GLOBAL  _start_clb_config
GLOBAL  _end_clb_config

PSECT  clb_config,global,class=STRCODE,delta=2,noexec,optim=

ALIGN 256
_start_clb_config:
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x03E1
    DW  0x3C1F
    DW  0x21F0
    DW  0x3E1F
    DW  0x03F0
    DW  0x3E1F
    DW  0x03E1
    DW  0x3E1F
    DW  0x28D5
    DW  0x3D5F
    DW  0x15F0
    DW  0x3E1F
    DW  0x03F0
    DW  0x3FAD
    DW  0x0CBE
    DW  0x14E1
    DW  0x3DBC
    DW  0x14C5
    DW  0x1610
    DW  0x3E1F
    DW  0x3FEF
    DW  0x0C1F
    DW  0x03E1
    DW  0x3E1F
    DW  0x1DBC
    DW  0x15C5
    DW  0x0A10
    DW  0x3E1F
    DW  0x03F0
    DW  0x3F45
    DW  0x2BF5
    DW  0x3D5F
    DW  0x03E1
    DW  0x3C1F
    DW  0x21FA
    DW  0x1F5F
    DW  0x2BEA
    DW  0x3E1F
    DW  0x03E1
    DW  0x3E1F
    DW  0x33F8
    DW  0x059F
    DW  0x19F0
    DW  0x3E1F
    DW  0x03F0
    DW  0x3E1F
    DW  0x03E1
    DW  0x3E1F
    DW  0x03E1
    DW  0x3C1F
    DW  0x21F0
    DW  0x3E1F
    DW  0x3FEF
    DW  0x05CD
    DW  0x2CBC
    DW  0x15A1
    DW  0x29D5
    DW  0x3D5F
    DW  0x15F0
    DW  0x3E1F
    DW  0x03F0
    DW  0x3E1F
    DW  0x03FF
    DW  0x3DE3
    DW  0x03FF
    DW  0x3C04
    DW  0x1FFA
    DW  0x195F
    DW  0x2BEA
    DW  0x3FED
    DW  0x38B0
    DW  0x1581
    DW  0x35BE
    DW  0x1585
    DW  0x1210
    DW  0x3E1F
    DW  0x03F0
    DW  0x3E1F
    DW  0x03E1
    DW  0x3E1F
    DW  0x3DA2
    DW  0x14E5
    DW  0x0C10
    DW  0x3E1F
    DW  0x03F0
    DW  0x3F1F
    DW  0x23F1
    DW  0x3D1F
    DW  0x23F1
    DW  0x3D1F
    DW  0x11F8
    DW  0x3F1F
    DW  0x23E8
    DW  0x3F1F
    DW  0x23F1
    DW  0x3D1F
    DW  0x01E0
    DW  0x3C0F
    DW  0x0000
    DW  0x0000
    DW  0x3800
    DW  0x0000
_end_clb_config:

 