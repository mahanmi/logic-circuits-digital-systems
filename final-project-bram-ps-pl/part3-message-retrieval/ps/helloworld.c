#include <stdio.h>
#include <stdlib.h>
#include "platform.h"
#include "xil_printf.h"
#include "xbram.h"
#include "xgpio.h"
#include "pl_ps_bram_interconnect.h"

// Define base addresses and offsets for BRAM and interconnect peripherals.
#define BRAM_CTRL_BASE        XPAR_AXI_BRAM_CTRL_0_S_AXI_BASEADDR
#define BRAM_CTRL_HIGH        XPAR_AXI_BRAM_CTRL_0_S_AXI_HIGHADDR
#define PL_RAM_BASE          XPAR_PL_PS_BRAM_INTERCONN_0_S00_AXI_BASEADDR
#define PL_RAM_START         PL_PS_BRAM_INTERCONNECT_S00_AXI_SLV_REG0_OFFSET
#define PL_RAM_LEN           PL_PS_BRAM_INTERCONNECT_S00_AXI_SLV_REG1_OFFSET
#define PL_RAM_ST_ADDR       PL_PS_BRAM_INTERCONNECT_S00_AXI_SLV_REG2_OFFSET
#define PL_RAM_DT_ADDR       PL_PS_BRAM_INTERCONNECT_S00_AXI_SLV_REG3_OFFSET

// Define IDs and masks for GPIO.
#define GPIO_DEVICE_ID        XPAR_AXI_GPIO_0_DEVICE_ID
#define GPIO_BASE_ADDR        XPAR_AXI_GPIO_0_BASEADDR

// Define constants for data handling.
#define BRAM_BYTENUM        4 // Number of bytes per BRAM word
#define DEST_ADDR           1000 // Destination address in BRAM for the retrieved message
#define LENGTH              19 // Length of the message
#define MESSAGE             "Digital Systems Lab" // Message to be written to BRAM

// Global variables.
XGpio PL_Gpio;        // GPIO instance

int Len;            // Length of the message
int Start_Addr;     // Start address in BRAM for writing the message
int Dest_Addr;      // Destination address in BRAM for retrieving the message
char* Message;      // Pointer to the message string
char* Retrieved_Message; // Pointer to store the retrieved message


/**
 * @brief Writes data to BRAM and configures the interconnect.
 *
 * This function writes the message to the BRAM at the specified start address
 * and configures the PL-PS interconnect with the length, start address, and
 * destination address for the data transfer.
 *
 * @return XST_SUCCESS if successful, XST_FAILURE otherwise.
 */
int bram_read_write();


int main()
{
    init_platform();

    xil_printf("Initialize Message Retrieval Application (Polling Mode)...\n\r");

    int Status;

    // Initialize the GPIO driver.
    Status = XGpio_Initialize(&PL_Gpio, GPIO_DEVICE_ID);
    if (Status != XST_SUCCESS)
        return XST_FAILURE;

    // Set GPIO direction (Channel 1 as input).
    XGpio_SetDataDirection(&PL_Gpio, 1, 0x00000001); // 1 for input

    Start_Addr = 0;
    Dest_Addr = DEST_ADDR;
    Len = LENGTH;
    Message = MESSAGE;
    Retrieved_Message = (char*)malloc(Len * sizeof(char)); // Allocate memory for retrieved message
    if (Retrieved_Message == NULL) {
        xil_printf("Memory allocation failed!\r\n");
        return XST_FAILURE;
    }

    xil_printf("Start Address is : %d\n", Start_Addr);
    xil_printf("Dest Address is : %d\n", Dest_Addr);
    xil_printf("Len is : %d\n", Len);

    Status = bram_read_write();
    if (Status != XST_SUCCESS)
    {
        xil_printf("Bram Write Failed!\r\n");
        xil_printf("******************************************\r\n");
        free(Retrieved_Message);
        cleanup_platform();
        return XST_FAILURE;
    }

    xil_printf("Done Writing to BRAM and setting Interconnect Slave Registers\r\n");

    u32 gpio_input;
    int retrieved_flag = 0; // Flag to indicate message retrieval completion

    while (1)
    {
        gpio_input = XGpio_DiscreteRead(&PL_Gpio, 1); // Channel 1 for input

        if (gpio_input == 1 && !retrieved_flag) // Check if GPIO input is high AND message not already retrieved
        {
            xil_printf("GPIO Input High - Retrieving Message...\n");

            for (int i = 0; i < Len; i++) {
                Retrieved_Message[i] = 0; // Clear the retrieved message buffer
            }

            for (int i = 0; i < Len; i++)
            {
                u32 Read_Data = XBram_ReadReg(XPAR_BRAM_0_BASEADDR, (Dest_Addr * BRAM_BYTENUM) + (i * BRAM_BYTENUM));
                Retrieved_Message[i] = (char)(Read_Data & 0xFF); // Extract one byte and store
            }


            retrieved_flag = 1; // Set the flag to prevent repeated retrieval
            xil_printf("Retrieved message from PL:\n");
            for (int i = 0; i < Len; i++)
            {
                printf("%c", Retrieved_Message[i]);
            }
            printf("\n");
            break; // Exit the loop after retrieving the message once (or remove to keep polling).
        }
    }

    free(Retrieved_Message); // Free allocated memory
    cleanup_platform();
    return 0;
}

int bram_read_write()
{
    u32 Write_Data;
    int i, counter = 0;

    // Check if the addresses are within the BRAM range.
    if (((Start_Addr + Len) > (BRAM_CTRL_HIGH - BRAM_CTRL_BASE + 1) / 4) || ((Dest_Addr + Len) > (BRAM_CTRL_HIGH - BRAM_CTRL_BASE + 1) / 4))
    {
        xil_printf("******************************************\r\n");
        xil_printf("Error! Exceed Bram Control Address Range!\r\n");
        return XST_FAILURE;
    }

    // Write data to BRAM.
    for (i = BRAM_BYTENUM * Start_Addr; i < BRAM_BYTENUM * (Start_Addr + Len); i += BRAM_BYTENUM)
    {
        Write_Data = (u32)(*(Message + counter++) & 0xFF); // Extract one byte at a time
        XBram_WriteReg(XPAR_BRAM_0_BASEADDR, i, Write_Data);
    }

    // Configure the PL-PS interconnect.
    PL_PS_BRAM_INTERCONNECT_mWriteReg(PL_RAM_BASE, PL_RAM_LEN, Len);
    PL_PS_BRAM_INTERCONNECT_mWriteReg(PL_RAM_BASE, PL_RAM_ST_ADDR, BRAM_BYTENUM * Start_Addr);
    PL_PS_BRAM_INTERCONNECT_mWriteReg(PL_RAM_BASE, PL_RAM_DT_ADDR, BRAM_BYTENUM * Dest_Addr);
    PL_PS_BRAM_INTERCONNECT_mWriteReg(PL_RAM_BASE, PL_RAM_START, 1); // Start the data transfer

    return XST_SUCCESS;
}
