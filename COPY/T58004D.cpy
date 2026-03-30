000100*--* START OF T58004D *----* DCB HOLIDAY CALC *-----------------*         
000200*                                                               *         
000300*    DATA GROUP - 2003 DTS PCD 2003 HOLIDAY CALC CONTROL        *         
000400*                                                               *         
000500*****************************************************************         
000600*                                                                         
000700 01  DCB-HOLIDAY-CALC.                                                    
000800     05  DCB-HC-ACTION          PIC XX.                                   
000900     05  DCB-HC-RESULT          PIC XX.                                   
001000* THE ENTIRE KEY CONSISTS OF THE KEY CONSTANT, THE BRANCH ID,             
001100* AND THE SEQUENCE NUMBER.                                                
001200     05  DCB-HC-FULL-KEY.                                         T5800409
001300      10 DCB-HC-KEY             PIC X(11).                        T5800400
001400* KEY CONTAINS CONSTANT VALUE OF 'DCB CALC   '.                           
001500      10 DCB-HC-ARG.                                                      
001600       12 DCB-HC-BRANCH-ID-X.                                     T5800410
001700         15  DCB-HC-BRANCH-ID   PIC  9(5) COMP-3.                 T5800408
001800       12 DCB-HC-SEQ            PIC  9(2).                        T5800401
001900     05  DCB-HC-NEXT            PIC  9(2).                        T5800402
002000     05  DCB-HC-CODE.                                                     
002100         10  DCB-HC-SLIDE       PIC 9.                            T5800403
002200         10  DCB-HC-DAY-OF-WK   PIC 9.                            T5800404
002300         10  DCB-HC-POS         PIC X.                            T5800405
002400     05  DCB-HC-DATE            PIC 9(2).                         T5800406
002500     05  DCB-HC-DESC            PIC X(24).                        T5800407
002600     05  DCB-HC-ACTIVE          PIC X.                            T5800411
002700     05  DCB-HC-EXIT-ACTIVITY   PIC 9(9) COMP.                    T5800412
002800     05  DCB-HC-SLIDE-DIRECTION PIC X(001).                       T5800413
002900**** NORMAL DIRECTION MEANS SPLITING THE WEEKDAYS AND WEEKENDS            
003000**** AS IT ALWAYS HAS: SAT TO FRI, SUN TO MON, TUE TO MON ETC.            
003100         88  DCB-HC-DIRECTION-NORMAL  VALUE 'N' SPACE.                    
003200**** FORWARD DIRECTION MEANS ALWAYS SLIDE FORWARD. IE SAT TO MON.         
003300         88  DCB-HC-DIRECTION-FORWARD VALUE 'F'.                          
003400     05  DCB-HC-SLIDE-CRASH     PIC X(001).                       T5800414
003500**** A CRASH IS WHEN THE RESULT OF A SLIDE OPERATION IS A DATE            
003600**** THAT IS ALREADY A HOLIDAY.                                           
003700**** DUPLICATE MEANS USE THE CRASH DATE AGAIN.                            
003800         88  DCB-HC-CRASH-DUPLICATE   VALUE 'D' SPACE.                    
003900**** CONSECUTIVE MEANS BUMP FORWARD TO THE NEXT AVAILABLE BUS DAY.        
004000         88  DCB-HC-CRASH-CONSECUTIVE VALUE 'C'.                          
004100*                                                               *         
004200*----* END OF T58004D *-----------------------------------------*         
