#include <avr/io.h>
#include <avr/delay.h>
#include <stdio.h>
#include "HD44780.h"


int main(void)
{
	uint8_t number = 24;
	uint8_t humedity = 12;
	LCD_init();
	printf("temp: %d %cC\n",number,0xDF);
	printf("humedity: %d %%",humedity);
    while (1) 
    {	
		
		for (int i = 0; i < 10; ++i)
		{
			printf("temp: %d %cC\n",number+i,0xDF);
			printf("humedity: %d %%",humedity);
			_delay_ms(500);
			LCD_clear();
		}
    }
}



// int main(void)
// {
// 	uint8_t number = 24;
// 	uint8_t humedity = 12;
// 	LCD_init();
// 	printf("temp: %d %cC\n",number,0xDF);
// 	printf("humedity: %d %%",humedity);
//     while (1) 
//     {
// 		__asm __volatile("nop");
//     }
// }
