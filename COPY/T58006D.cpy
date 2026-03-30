000100*--* Start of T58006D *----* DTS Date Control *-----------------*         
000200*                                                               *         
000300*    Data Group - 2005                                          *         
000400*                                                               *         
000500*****************************************************************         
000600*                                                                         
000700 01  DCB-DATE-CONTROL.                                                    
000800     05  DCB-DC-ACTION          PIC XX.                                   
000900     05  DCB-DC-RESULT          PIC XX.                                   
001000     05  DCB-DC-KEY             PIC X(11).                        T5800600
001100*                               Key value is 'DCB CONTROL'                
001200     05  DCB-DC-NON-BUS-DAYS.                                             
001300         10  DCB-DC-SUN          PIC X.                           T5800601
001400         10  DCB-DC-MON          PIC X.                           T5800602
001500         10  DCB-DC-TUE          PIC X.                           T5800603
001600         10  DCB-DC-WED          PIC X.                           T5800604
001700         10  DCB-DC-THU          PIC X.                           T5800605
001800         10  DCB-DC-FRI          PIC X.                           T5800606
001900         10  DCB-DC-SAT          PIC X.                           T5800607
002000     05  DCB-DC-NON-BUS-TABLE                                             
002100         REDEFINES DCB-DC-NON-BUS-DAYS                                    
002200         OCCURS 7 TIMES                                                   
002300         INDEXED BY DCB-DC-INDX.                                          
002400         10  DCB-DC-DAY          PIC X.                                   
002500             88  DCB-DC-NON-BUS-DAY              VALUE 'X'.               
002600             88  DCB-DC-BUS-DAY                  VALUE LOW-VALUE          
002700                                                       SPACE.             
002800     05  DCB-DC-BEG-OF-FISCAL-YR PIC 99.                          T5800608
002900         88  DCB-DC-FISCAL-EQ-CALNDR             VALUE ZERO.              
002901                                                                          
002902     05  DCB-DC-1ST-BUS-DAY-OF-WEEK PIC 9.                        T5800609
002903     05  FILLER                     PIC X(10).                            
003000*                                                               *         
003100*----* End of T58006D *-----------------------------------------*         
