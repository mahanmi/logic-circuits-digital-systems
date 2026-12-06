#include <stdio.h>
#include "platform.h"
#include "xil_printf.h"
#include "xbram.h"
#include "pl_ps_bram_blink.h"

#define BRAM_CTRL_BASE      XPAR_AXI_BRAM_CTRL_0_S_AXI_BASEADDR
#define BRAM_CTRL_HIGH      XPAR_AXI_BRAM_CTRL_0_S_AXI_HIGHADDR
#define PL_RAM_BASE         XPAR_PL_PS_BRAM_BLINK_0_S00_AXI_BASEADDR
#define PL_RAM_START        PL_PS_BRAM_BLINK_S00_AXI_SLV_REG0_OFFSET
#define PL_RAM_LEN          PL_PS_BRAM_BLINK_S00_AXI_SLV_REG2_OFFSET
#define PL_RAM_ST_ADDR      PL_PS_BRAM_BLINK_S00_AXI_SLV_REG3_OFFSET

#define BRAM_BYTENUM        4

int Len  ;
int Start_Addr ;

int control_led_blink();

int main()
{
    init_platform();
    srand(time(0));

    xil_printf("Initiate LED BRAM Control\n");
    int status = control_led_blink();

    if (status == XST_FAILURE) {
    	xil_printf("Failed writing data to BRAM!\n");
    }
    else {
    	xil_printf("Connection with BRAM Success!\n");
    }

    cleanup_platform();
    return 0;
}

int control_led_blink()
{
	Len = 1000;

	u32 Write_Data[10];
	u32 Write_Data1[10]={1,0,1,0,0,1,1,1,1,1};
	u32 Write_Data2[10]={1,1,1,0,0,0,1,1,0,1};
	u32 Write_Data3[10]={0,1,0,0,0,1,1,0,0,1};
	u32 Write_Data4[10]={1,0,1,1,0,0,1,1,0,1};
	u32 Write_Data5[10]={0,1,0,0,0,0,1,1,0,1};
	u32 random_number = (u32)rand()%5;
	switch (random_number){

	case 0:
		equal_array(Write_Data,Write_Data1);
	case 1:
		equal_array(Write_Data,Write_Data2);
	case 2:
		equal_array(Write_Data,Write_Data3);
	case 3:
		equal_array(Write_Data,Write_Data4);
	case 4:
		equal_array(Write_Data,Write_Data5);

	}
	u32 counter = 0;

	/*
	 * if exceed BRAM address range, assert error
	 */
	if (((Start_Addr + Len) > (BRAM_CTRL_HIGH - BRAM_CTRL_BASE + 1)/4))
	{
		xil_printf("******************************************\r\n");
		xil_printf("Error! Exceed Bram Control Address Range!\r\n");
		return XST_FAILURE ;
	}

	/*
	 * Write data to BRAM
	 */
	for(int i = BRAM_BYTENUM*Start_Addr ; i < BRAM_BYTENUM*(Start_Addr + Len) ; i += BRAM_BYTENUM)
	{
		counter++;
		if (counter > 10) {
			counter = 0;
			random_number = (u32)rand()%5;
			switch (random_number){


			case 0:
				equal_array(Write_Data,Write_Data1);
			case 1:
				equal_array(Write_Data,Write_Data2);
			case 2:
				equal_array(Write_Data,Write_Data3);
			case 3:
				equal_array(Write_Data,Write_Data4);
			case 4:
				equal_array(Write_Data,Write_Data5);
				}
		}

		xil_printf("%d",Write_Data[i%10]);

		XBram_WriteReg(XPAR_BRAM_0_BASEADDR, i , Write_Data[i%10]) ;
	}

	//Set ram read and write length
	PL_PS_BRAM_BLINK_mWriteReg(PL_RAM_BASE, PL_RAM_LEN , Len) ;
	//Set ram start address
	PL_PS_BRAM_BLINK_mWriteReg(PL_RAM_BASE, PL_RAM_ST_ADDR , BRAM_BYTENUM*Start_Addr) ;
	//Set ram start signal
	PL_PS_BRAM_BLINK_mWriteReg(PL_RAM_BASE, PL_RAM_START , 1) ;

	return XST_SUCCESS ;
}

void equal_array(int *a,int *b){
	for(int i=0;i<10;i++){
		a[i]=b[i];
	}
}

