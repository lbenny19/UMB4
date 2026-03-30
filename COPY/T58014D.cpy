000100*                                                                         
000200*--* START OF T58014D *----* CALENDER WORKAREA *----------------*         
000300*                                                               *         
000400*    DATA GROUP - 2013                                          *         
000500*                                                               *         
000600*****************************************************************         
000700*                                                                         
000800 01  W000-WORKAREA.                                                       
000900     05  W000-ACTION         PIC XX.                                      
001000     05  W000-RESULT         PIC XX.                                      
001100     05  W001-CARDIN-DBLK    PIC X(4).                                    
001200     05  FILLER              REDEFINES W001-CARDIN-DBLK.                  
001300         10  W001-CARDIN-C   PIC X(2).                                    
001400         10  W001-CARDIN-Y   PIC X(2).                                    
001500     05  W001-FISCAL-IND     PIC X.                                       
001600     05  W002-D7             PIC 9(8).                                    
001700     05  W003-GREG           REDEFINES W002-D7.                           
001800         10  W003-GREG-Y     PIC 9999.                                    
001900         10  W003-GREG-MMDD.                                              
002000             15  W003-GREG-M     PIC 99.                                  
002100             15  W003-GREG-D     PIC 99.                                  
002200     05  W004-R              PIC 9.                                       
002300     05  W005-M              PIC 99.                                      
002400     05  W006-D              PIC 9.                                       
002500     05  W007-H              PIC 99.                                      
002600     05  W008-TITLE          PIC 9.                                       
002700         88  W008-TITLE-FST           VALUE 1.                            
002800         88  W008-TITLE-SEC           VALUE 2.                            
002900         88  W008-TITLE-THD           VALUE 3.                            
003000     05  W009-LM             PIC 99.                                      
003100     05  W010-MONTH          PIC 99.                                      
003200     05  W011-SYS-DATE       PIC 9(7).                                    
003300     05  FILLER              REDEFINES W011-SYS-DATE.                     
003400         10  FILLER          PIC X.                                       
003500         10  W011-SYS-DATE-YY PIC 9(2).                                   
003600         10  W011-SYS-DATE-MM PIC 9(2).                                   
003700         10  W011-SYS-DATE-DD PIC 9(2).                                   
003800     05  W012-HC-LONG        PIC 9(9)   COMP-3.                           
003900     05  W012-HC-SHORT       PIC 9(7).                                    
004000     05  FILLER REDEFINES W012-HC-SHORT.                                  
004100         10  W012-HC-SHORT-C  PIC 9.                                      
004200         10  W012-HC-SHORT-YY PIC 99.                                     
004300         10  W012-HC-SHORT-MM PIC 99.                                     
004400         10  W012-HC-SHORT-DD PIC 99.                                     
004500     05  W013-CALENDAR-TABLE.                                             
004600         10  W013-ROW                 OCCURS 6 TIMES.                     
004700             15  W013-MONTH           OCCURS 12 TIMES.                    
004800                 20  W013-DAY         OCCURS 7 TIMES.                     
004900                     25  W013-HOL PIC X.                                  
005000                     25  W013-DAY-NO PIC 99.                              
005100     05  W014-HOLIDAY-TABLE.                                              
005200         10  W014-HOL-CHECK                                               
005300             OCCURS 96 TIMES     PIC 9(7)  COMP-3.                        
005400     05  W014-INDEX         PIC 99.                                       
005500     05  W015-MS            PIC 99.                                       
005600     05  W016-COID          PIC S9(5)   COMP.                             
005700     05  FILLER             REDEFINES W016-COID.                          
005800         10  FILLER         PIC XX.                                       
005900         10  W016-COID-X    PIC XX.                                       
006000     05  W017-TIME          PIC 9(7).                                     
006100     05  FILLER             REDEFINES W017-TIME.                          
006200         10  FILLER         PIC X.                                        
006300         10  W017-TIME-HH   PIC 99.                                       
006400         10  W017-TIME-MM   PIC 99.                                       
006500         10  W017-TIME-SS   PIC 99.                                       
006600     05  W018-PAGE          PIC 9(4).                                     
006700*                                                               *         
006800*----* END OF T58014D *-----------------------------------------*         
