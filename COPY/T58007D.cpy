000100*--* START OF T58007D *----* DATE ROUTINE ACTIONS *-------------*         
000200*                                                               *         
000300*                                                               *         
000400*                                                               *         
000500*****************************************************************         
000600*                                                                         
000700 01  DCB-ACTIONS.                                                         
000800     05  DCB-PROG-LINK.                                                   
000900         10  DCB-LINK-DSV-LONG.                                           
001000             15  FILLER          PIC S9(9) COMP VALUE +1900.              
001100         10  FILLER              REDEFINES DCB-LINK-DSV-LONG.             
001200             15  FILLER          PIC XX.                                  
001300             15 DCB-LINK-DSV     PIC XX.                                  
001400*                                                                         
001500     05  DCB-PROG-ACTIONS.                                                
001600*    GREGORIAN TO JULIAN                                                  
001700             10  DCB-AC-GREG-TO-JUL.                                      
001800                 15  FILLER          PIC S9(4) COMP VALUE +0001.          
001900*    GREGORIAN TO CALCULATION                                             
002000             10  DCB-AC-GREG-TO-CALC.                                     
002100                 15  FILLER          PIC S9(4) COMP VALUE +0002.          
002200*    GREGORIAN TO NUMERIC DISPLAY                                         
002300             10  DCB-AC-GREG-TO-NUM-DSP.                                  
002400                 15  FILLER          PIC S9(4) COMP VALUE +0003.          
002500*    GREGORIAN TO ALPHANUMERIC DISPLAY                                    
002600             10  DCB-AC-GREG-TO-ALPHA-DSP.                                
002700                 15  FILLER          PIC S9(4) COMP VALUE +0004.          
002800*    JULIAN TO GREGORIAN                                                  
002900             10  DCB-AC-JUL-TO-GREG.                                      
003000                 15  FILLER          PIC S9(4) COMP VALUE +0010.          
003100*    JULIAN TO CALCULATION                                                
003200             10  DCB-AC-JUL-TO-CALC.                                      
003300                 15  FILLER          PIC S9(4) COMP VALUE +0011.          
003400*    JULIAN TO NUMERIC DISPLAY                                            
003500             10  DCB-AC-JUL-TO-NUM-DSP.                                   
003600                 15  FILLER          PIC S9(4) COMP VALUE +0012.          
003700*    JULIAN TO ALPHANUMERIC DISPLAY                                       
003800             10  DCB-AC-JUL-TO-ALPHA-DSP.                                 
003900                 15  FILLER          PIC S9(4) COMP VALUE +0013.          
004000*    CALCULATION TO GREGORIAN                                             
004100             10  DCB-AC-CALC-TO-GREG.                                     
004200                 15  FILLER          PIC S9(4) COMP VALUE +0020.          
004300*    CALCULATION TO JULIAN                                                
004400             10  DCB-AC-CALC-TO-JUL.                                      
004500                 15  FILLER          PIC S9(4) COMP VALUE +0021.          
004600*    CALCULATION TO NUMERIC DISPLAY                                       
004700             10  DCB-AC-CALC-TO-NUM-DSP.                                  
004800                 15  FILLER          PIC S9(4) COMP VALUE +0022.          
004900*    CALCULATION TO ALPHANUMERIC DISPLAY                                  
005000             10  DCB-AC-CALC-TO-ALPHA-DSP.                                
005100                 15  FILLER          PIC S9(4) COMP VALUE +0023.          
005200*    BUMP TO NEXT DATE GREGORIAN                                          
005300             10  DCB-AC-BND-GREG.                                         
005400                 15  FILLER          PIC S9(4) COMP VALUE +0030.          
005500*    BUMP TO NEXT DATE JULIAN                                             
005600             10  DCB-AC-BND-JUL.                                          
005700                 15  FILLER          PIC S9(4) COMP VALUE +0031.          
005800*    BUMP TO NEXT DATE CALCULATION                                        
005900             10  DCB-AC-BND-CALC.                                         
006000                 15  FILLER          PIC S9(4) COMP VALUE +0032.          
006100*    BUMP TO NEXT DATE GREGORIAN 360                                      
006200             10  DCB-AC-BND-G360.                                         
006300                 15  FILLER          PIC S9(4) COMP VALUE +0033.          
006400*    BUMP TO NEXT BUSINESS DATE GREGORIAN                                 
006500             10  DCB-AC-BNBD-GREG.                                        
006600                 15  FILLER          PIC S9(4) COMP VALUE +0040.          
006700*    BUMP TO NEXT BUSINESS DATE JULIAN                                    
006800             10  DCB-AC-BNBD-JUL.                                         
006900                 15  FILLER          PIC S9(4) COMP VALUE +0041.          
007000*    BUMP TO NEXT BUSINESS DATE CALCULATION                               
007100             10  DCB-AC-BNBD-CALC.                                        
007200                 15  FILLER          PIC S9(4) COMP VALUE +0042.          
007300*    GREGORIAN DAY DIFFERENCE                                             
007400             10  DCB-AC-DIFF-GREG.                                        
007500                 15  FILLER          PIC S9(4) COMP VALUE +0050.          
007600*    JULIAN DAY DIFFERENCE                                                
007700             10  DCB-AC-DIFF-JUL.                                         
007800                 15  FILLER          PIC S9(4) COMP VALUE +0051.          
007900*    CALCULATION DAY DIFFERENCE                                           
008000             10  DCB-AC-DIFF-CALC.                                        
008100                 15  FILLER          PIC S9(4) COMP VALUE +0052.          
008200*    GREGORIAN 360 DAY DIFFERENCE                                         
008300             10  DCB-AC-DIFF-G360.                                        
008400                 15  FILLER          PIC S9(4) COMP VALUE +0053.          
008500*    BUSINESS DAY DIFFERENCE GREGORIAN                                    
008600             10  DCB-AC-BUS-DIFF-GREG.                                    
008700                 15  FILLER          PIC S9(4) COMP VALUE +0060.          
008800*    BUSINESS DAY DIFFERENCE JULIAN                                       
008900             10  DCB-AC-BUS-DIFF-JUL.                                     
009000                 15  FILLER          PIC S9(4) COMP VALUE +0061.          
009100*    BUSINESS DAY DIFFERENCE CALCULATION                                  
009200             10  DCB-AC-BUS-DIFF-CALC.                                    
009300                 15  FILLER          PIC S9(4) COMP VALUE +0062.          
009400*    GREGORIAN MONTHS DIFFERENCE                                          
009500             10  DCB-AC-MO-DIFF-GREG.                                     
009600                 15  FILLER          PIC S9(4) COMP VALUE +0070.          
009700*    HOLIDAY TABLE REQUEST                                                
009800             10  DCB-AC-HOLIDAYS.                                         
009900                 15  FILLER          PIC S9(4) COMP VALUE +0080.          
010000*    HOLIDAY TABLE RENEW REQUEST                                          
010100             10  DCB-AC-RENEW-HOLIDAYS.                                   
010200                 15  FILLER          PIC S9(4) COMP VALUE +0081.          
010300*    FORMATED DATE (CYYMMDD) TO GREGORIAN                                 
010400             10  DCB-AC-FMT00-GREG.                                       
010500                 15  FILLER          PIC S9(4) COMP VALUE +0100.          
010600*    FORMATED DATE (YY-MM-DD) TO GREGORIAN                                
010700             10  DCB-AC-FMT01-GREG.                                       
010800                 15  FILLER          PIC S9(4) COMP VALUE +0101.          
010900*    FORMATED DATE (MMDDYY) TO GREGORIAN                                  
011000             10  DCB-AC-FMT02-GREG.                                       
011100                 15  FILLER          PIC S9(4) COMP VALUE +0102.          
011200*    FORMATED DATE (MM-DD-YY) TO GREGORIAN                                
011300             10  DCB-AC-FMT03-GREG.                                       
011400                 15  FILLER          PIC S9(4) COMP VALUE +0103.          
011500*    FORMATED DATE GREGORIAN TO (MMDDYYC)                                 
011600             10  DCB-AC-FMT04-GREG.                                       
011700                 15  FILLER          PIC S9(4) COMP VALUE +0104.          
011800*    FORMATED DATE GREGORIAN TO (MMDDYY)                                  
011900             10  DCB-AC-FMT05-GREG.                                       
012000                 15  FILLER          PIC S9(4) COMP VALUE +0105.          
012100*    DATE STATUS CHECK ALL                                                
012200             10  DCB-AC-DSC-ALL.                                          
012300                 15  FILLER          PIC S9(4) COMP VALUE +0130.          
012400*    DATE STATUS CHECK  PHYSICAL FIRST OF MONTH                           
012500             10  DCB-AC-DSC-PHY-FOM.                                      
012600                 15  FILLER          PIC S9(4) COMP VALUE +0131.          
012700*    DATE STATUS CHECK  PHYSICAL FIRST OF QUARTER                         
012800             10  DCB-AC-DSC-PHY-FOQ.                                      
012900                 15  FILLER          PIC S9(4) COMP VALUE +0132.          
013000*    DATE STATUS CHECK  PHYSICAL FIRST OF YEAR                            
013100             10  DCB-AC-DSC-PHY-FOY.                                      
013200                 15  FILLER          PIC S9(4) COMP VALUE +0133.          
013300*    DATE STATUS CHECK PHYSICAL END OF MONTH                              
013400             10  DCB-AC-DSC-PHY-EOM.                                      
013500                 15  FILLER          PIC S9(4) COMP VALUE +0134.          
013600*    DATE STATUS CHECK PHYSICAL END OF QUARTER                            
013700             10  DCB-AC-DSC-PHY-EOQ.                                      
013800                 15  FILLER          PIC S9(4) COMP VALUE +0135.          
013900*    DATE STATUS CHECK PHYSICAL END OF YEAR                               
014000             10  DCB-AC-DSC-PHY-EOY.                                      
014100                 15  FILLER          PIC S9(4) COMP VALUE +0136.          
014200*    DATE STATUS CHECK BUSINESS FIRST OF MONTH                            
014300             10  DCB-AC-DSC-BUS-FOM.                                      
014400                 15  FILLER          PIC S9(4) COMP VALUE +0137.          
014500*    DATE STATUS CHECK BUSINESS FIRST OF QUARTER                          
014600             10  DCB-AC-DSC-BUS-FOQ.                                      
014700                 15  FILLER          PIC S9(4) COMP VALUE +0138.          
014800*    DATE STATUS CHECK BUSINESS FIRST OF YEAR                             
014900             10  DCB-AC-DSC-BUS-FOY.                                      
015000                 15  FILLER          PIC S9(4) COMP VALUE +0139.          
015100*    DATE STATUS CHECK BUSINESS END OF MONTH                              
015200             10  DCB-AC-DSC-BUS-EOM.                                      
015300                 15  FILLER          PIC S9(4) COMP VALUE +0140.          
015400*    DATE STATUS CHECK BUSINESS END OF  QUARTER                           
015500             10  DCB-AC-DSC-BUS-EOQ.                                      
015600                 15  FILLER          PIC S9(4) COMP VALUE +0141.          
015700*    DATE STATUS CHECK BUSINESS END OF  YEAR                              
015800             10  DCB-AC-DSC-BUS-EOY.                                      
015900                 15  FILLER          PIC S9(4) COMP VALUE +0142.          
016000*    DATE STATUS CHECK BUSINESS DAY OR NON BUSINESS DAY                   
016100             10  DCB-AC-DSC-BUS-DAY.                                      
016200                 15  FILLER          PIC S9(4) COMP VALUE +0143.          
016300*    DATE STATUS CHECK DAY OF WEEK                                        
016400             10  DCB-AC-DSC-WEEK-DAY.                                     
016500                 15  FILLER          PIC S9(4) COMP VALUE +0144.          
016600*    DATE STATUS CHECK LEAP YEAR                                          
016700             10  DCB-AC-DSC-LEAP-YEAR.                                    
016800                 15  FILLER          PIC S9(4) COMP VALUE +0145.          
016900*    DATE STATUS CHECK PHYSICAL FIRST OF WEEK                             
017000             10  DCB-AC-DSC-PHY-FOW.                                      
017100                 15  FILLER          PIC S9(4) COMP VALUE +0146.          
017200*    DATE STATUS CHECK PHYSICAL END OF WEEK                               
017300             10  DCB-AC-DSC-PHY-EOW.                                      
017400                 15  FILLER          PIC S9(4) COMP VALUE +0147.          
017500*    DATE STATUS CHECK BUSINESS FIRST OF WEEK                             
017600             10  DCB-AC-DSC-BUS-FOW.                                      
017700                 15  FILLER          PIC S9(4) COMP VALUE +0148.          
017800*    DATE STATUS CHECK BUSINESS END OF WEEK                               
017900             10  DCB-AC-DSC-BUS-EOW.                                      
018000                 15  FILLER          PIC S9(4) COMP VALUE +0149.          
018100*    DETERMINE DATE OF CALENDAR END OF MONTH                              
018200             10  DCB-AC-EOM-DAY.                                          
018300                 15  FILLER          PIC S9(4) COMP VALUE +0150.          
018400*    DETERMINE DATE OF BUSINESS END OF MONTH                              
018500             10  DCB-AC-EOM-BUS-DAY.                                      
018600                 15  FILLER          PIC S9(4) COMP VALUE +0151.          
018700*    CALCULATE CURRENT BUSINESS DAY                                       
018800             10  DCB-AC-CALC-CURR-BUS.                                    
018900                 15  FILLER          PIC S9(4) COMP VALUE +0160.          
019000*    CALCULATE NEXT WEEK DAY                                              
019100             10  DCB-AC-CALC-NXT-WKDAY.                                   
019200                 15  FILLER          PIC S9(4) COMP VALUE +0161.          
019300*    RETRIEVE DATE CALC CONTROL DATA FROM PCD 2005                        
019400             10  DCB-AC-GET-DT-CALC-CNTL-DATA.                            
019500                 15  FILLER          PIC S9(4) COMP VALUE +0170.          
019600*    CONVERT GREGORIAN TO SQL FORMATTED DATE                              
019700             10  DCB-HOGAN-TO-SQL-DATE.                                   
019800                 15  FILLER          PIC S9(4) COMP VALUE +0200.          
019900*    CONVERT SQL FORMATTED DATE TO GREGORIAN                              
020000             10  DCB-SQL-TO-HOGAN-DATE.                                   
020100                 15  FILLER          PIC S9(4) COMP VALUE +0201.          
020200*    CONVERT HOGAN TO SQL TIME                                            
020300             10  DCB-HOGAN-TO-SQL-TIME.                                   
020400                 15  FILLER          PIC S9(4) COMP VALUE +0202.          
020500*    CONVERT SQL TO HOGAN TIME                                            
020600             10  DCB-SQL-TO-HOGAN-TIME.                                   
020700                 15  FILLER          PIC S9(4) COMP VALUE +0203.          
020800*    DCB-CURRENT-TIMESTAMP-SHIFTED                                        
020900             10  DCB-CURRENT-TIMESTAMP-SHIFTED.                           
021000                 15  FILLER          PIC S9(4) COMP VALUE +0210.          
021100*    DCB-CURRENT-TIMESTAMP-LOCAL                                          
021200             10  DCB-CURRENT-TIMESTAMP-LOCAL.                             
021300                 15  FILLER          PIC S9(4) COMP VALUE +0211.          
021400*    DCB-CURRENT-TIMESTAMP-UTC                                            
021500             10  DCB-CURRENT-TIMESTAMP-UTC.                               
021600                 15  FILLER          PIC S9(4) COMP VALUE +0212.          
021700*    DCB-TIMESTAMP                                                        
021800             10  DCB-TIMESTAMP.                                           
021900                 15  FILLER          PIC S9(4) COMP VALUE +0213.          
022000*                                                                         
022100*                                                               *         
022200*----* END OF T58007D *-----------------------------------------*         
