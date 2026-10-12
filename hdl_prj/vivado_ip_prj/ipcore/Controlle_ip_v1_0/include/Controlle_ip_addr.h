/*
 * File Name:         hdl_prj\ipcore\Controlle_ip_v1_0\include\Controlle_ip_addr.h
 * Description:       C Header File
 * Created:           2026-10-09 12:15:36
*/

#ifndef CONTROLLE_IP_H_
#define CONTROLLE_IP_H_

#define  IPCore_Reset_Controlle_ip       0x0  //write 0x1 to bit 0 to reset IP core
#define  IPCore_Enable_Controlle_ip      0x4  //enabled (by default) when bit 0 is 0x1
#define  IPCore_Timestamp_Controlle_ip   0x8  //contains unique IP timestamp (yymmddHHMM): 2610091202: 2610091215
#define  SetPoint_Data_Controlle_ip      0x100  //data register for Inport SetPoint
#define  Feedback_Data_Controlle_ip      0x104  //data register for Inport Feedback
#define  u_Data_Controlle_ip             0x10C  //data register for Outport u

#endif /* CONTROLLE_IP_H_ */
