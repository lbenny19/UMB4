000100*--* START OF T58001D *----* DATE CONTROL BLOCK *---------------*         
000200*                                                                         
000300*    DATA GROUP - 2000                                          *         
000400*    LINK ACTIVITY - 1900                                       *         
000500*                                                               *         
000600****************************************************************         
000700*              
      * C10000 changes
000800 01  DATE-CONTROL-BLOCK.                                                  
000900     05  DCB-ACTION.                                                      
001000         10  DCB-ACTION-N    PIC 9(4)  BINARY.                            
001100*    Gregorian to Julian                                                  
001200             88  DCB-ACTION-GREG-TO-JUL             VALUE 0001.           
001300*    Gregorian to Calculation                                             
001400             88  DCB-ACTION-GREG-TO-CALC            VALUE 0002.           
001500*    Gregorian to Numeric display                                         
001600             88  DCB-ACTION-GREG-TO-NUM-DSP         VALUE 0003.           
001700*    Gregorian to Alphanumeric display                                    
001800             88  DCB-ACTION-GREG-TO-ALPHA-DSP       VALUE 0004.           
001900*    Julian to Gregorian                                                  
002000             88  DCB-ACTION-JUL-TO-GREG             VALUE 0010.           
002100*    Julian to Calculation                                                
002200             88  DCB-ACTION-JUL-TO-CALC             VALUE 0011.           
002300*    Julian to Numeric display                                            
002400             88  DCB-ACTION-JUL-TO-NUM-DSP          VALUE 0012.           
002500*    Julian to Alphanumeric display                                       
002600             88  DCB-ACTION-JUL-TO-ALPHA-DSP        VALUE 0013.           
002700*    Calculation to Gregorian                                             
002800             88  DCB-ACTION-CALC-TO-GREG            VALUE 0020.           
002900*    Calculation to Julian                                                
003000             88  DCB-ACTION-CALC-TO-JUL             VALUE 0021.           
003100*    Calculation to Numeric display                                       
003200             88  DCB-ACTION-CALC-TO-NUM-DSP         VALUE 0022.           
003300*    Calculation to Alphanumeric display                                  
003400             88  DCB-ACTION-CALC-TO-ALPHA-DSP       VALUE 0023.           
003500*    Bump to next date Gregorian                                          
003600             88  DCB-ACTION-BND-GREG                VALUE 0030.           
003700*    Bump to next date Julian                                             
003800             88  DCB-ACTION-BND-JUL                 VALUE 0031.           
003900*    Bump to next date Calculation                                        
004000             88  DCB-ACTION-BND-CALC                VALUE 0032.           
004100*    Bump to next date Gregorian 360                                      
004200             88  DCB-ACTION-BND-G360                VALUE 0033.           
004300*    Bump to next business date Gregorian                                 
004400             88  DCB-ACTION-BNBD-GREG               VALUE 0040.           
004500*    Bump to next business date Julian                                    
004600             88  DCB-ACTION-BNBD-JUL                VALUE 0041.           
004700*    Bump to next business date Calculation                               
004800             88  DCB-ACTION-BNBD-CALC               VALUE 0042.           
004900*    Gregorian day Difference                                             
005000             88  DCB-ACTION-DIFF-GREG               VALUE 0050.           
005100*    Julian day Difference                                                
005200             88  DCB-ACTION-DIFF-JUL                VALUE 0051.           
005300*    Calculation day Difference                                           
005400             88  DCB-ACTION-DIFF-CALC               VALUE 0052.           
005500*    Gregorian 360 day Difference                                         
005600             88  DCB-ACTION-DIFF-G360               VALUE 0053.           
005700*    Business day difference Gregorian                                    
005800             88  DCB-ACTION-BUS-DIFF-GREG           VALUE 0060.           
005900*    Business day difference Julian                                       
006000             88  DCB-ACTION-BUS-DIFF-JUL            VALUE 0061.           
006100*    Business day difference Calculation                                  
006200             88  DCB-ACTION-BUS-DIFF-CALC           VALUE 0062.           
006300*    Gregorian months Difference                                          
006400             88  DCB-ACTION-MO-DIFF-GREG            VALUE 0070.           
006500*    Holiday table request                                                
006600             88  DCB-ACTION-HOLIDAYS                VALUE 0080.           
006700*    Holiday table RENEW request                                          
006800             88  DCB-ACTION-RENEW-HOLIDAYS          VALUE 0081.           
006900*    Formatted date (CYYMMDD) to Gregorian                                
007000             88  DCB-ACTION-FMT00-GREG              VALUE 0100.           
007100*    Formatted date (YY-MM-DD) to Gregorian                               
007200             88  DCB-ACTION-FMT01-GREG              VALUE 0101.           
007300*    Formatted date (MMDDYY) to Gregorian                                 
007400             88  DCB-ACTION-FMT02-GREG              VALUE 0102.           
007500*    Formatted date (MM-DD-YY) to Gregorian                               
007600             88  DCB-ACTION-FMT03-GREG              VALUE 0103.           
007700*    Formatted date Gregorian to (MMDDYYC)                                
007800             88  DCB-ACTION-FMT04-GREG              VALUE 0104.           
007900*    Formatted date Gregorian to (MMDDYY)                                 
008000             88  DCB-ACTION-FMT05-GREG              VALUE 0105.           
008100*    Date status check all                                                
008200             88  DCB-ACTION-DSC-ALL                 VALUE 0130.           
008300*    Date status check physical first of month                            
008400             88  DCB-ACTION-DSC-PHY-FOM             VALUE 0131.           
008500*    Date status check physical first of quarter                          
008600             88  DCB-ACTION-DSC-PHY-FOQ             VALUE 0132.           
008700*    Date status check physical first of year                             
008800             88  DCB-ACTION-DSC-PHY-FOY             VALUE 0133.           
008900*    Date status check physical end of month                              
009000             88  DCB-ACTION-DSC-PHY-EOM             VALUE 0134.           
009100*    Date status check physical end of quarter                            
009200             88  DCB-ACTION-DSC-PHY-EOQ             VALUE 0135.           
009300*    Date status check physical end of year                               
009400             88  DCB-ACTION-DSC-PHY-EOY             VALUE 0136.           
009500*    Date status check business first of month                            
009600             88  DCB-ACTION-DSC-BUS-FOM             VALUE 0137.           
009700*    Date status check business first of quarter                          
009800             88  DCB-ACTION-DSC-BUS-FOQ             VALUE 0138.           
009900*    Date status check business first of year                             
010000             88  DCB-ACTION-DSC-BUS-FOY             VALUE 0139.           
010100*    Date status check business end of month                              
010200             88  DCB-ACTION-DSC-BUS-EOM             VALUE 0140.           
010300*    Date status check business end of quarter                            
010400             88  DCB-ACTION-DSC-BUS-EOQ             VALUE 0141.           
010500*    Date status check business end of year                               
010600             88  DCB-ACTION-DSC-BUS-EOY             VALUE 0142.           
010700*    Date status check business day or non business day                   
010800             88  DCB-ACTION-DSC-BUS-DAY             VALUE 0143.           
010900*    Date status check day of week                                        
011000             88  DCB-ACTION-DSC-WEEK-DAY            VALUE 0144.           
011100*    Date status check leap year                                          
011200             88  DCB-ACTION-DSC-LEAP-YEAR           VALUE 0145.           
011300*    Date status check physical first of week                             
011400             88  DCB-ACTION-DSC-PHY-FOW             VALUE 0146.           
011500*    Date status check physical end of week                               
011600             88  DCB-ACTION-DSC-PHY-EOW             VALUE 0147.           
011700*    Date status check business first of week                             
011800             88  DCB-ACTION-DSC-BUS-FOW             VALUE 0148.           
011900*    Date status check business end of week                               
012000             88  DCB-ACTION-DSC-BUS-EOW             VALUE 0149.           
012100*    Date status check Calendar End Of Month.                             
012200             88  DCB-ACTION-EOM-DAY                 VALUE 0150.           
012300*    Determine date of Business End Of Month                              
012400             88  DCB-ACTION-EOM-BUS-DAY             VALUE 0151.           
012500*    Calculate current business day                                       
012600             88  DCB-ACTION-CALC-CURR-BUS           VALUE 0160.           
012700*    Calculate next week day                                              
012800             88  DCB-ACTION-CALC-NXT-WKDAY          VALUE 0161.           
012900*    Retrieve Date Calc Control data from PCD 2005                        
013000             88  DCB-ACTION-GET-CALC-CNTL           VALUE 0170.           
013100*    Convert Gregorian to SQL Formatted date                              
013200             88  DCB-ACTION-HOGAN-TO-SQL-DATE       VALUE 0200.           
013300*    Convert SQL Formatted date to Gregorian                              
013400             88  DCB-ACTION-SQL-TO-HOGAN-DATE       VALUE 0201.           
013500*    Convert Hogan to SQL time                                            
013600             88  DCB-ACTION-HOGAN-TO-SQL-TIME       VALUE 0202.           
013700*    Convert SQL to Hogan time                                            
013800             88  DCB-ACTION-SQL-TO-HOGAN-TIME       VALUE 0203.           
013900             88  DCB-ACTION-TIMESTAMP-SHIFTED       VALUE 0210.           
014000             88  DCB-ACTION-TIMESTAMP-LOCAL         VALUE 0211.           
014100             88  DCB-ACTION-TIMESTAMP-UTC           VALUE 0212.           
014200             88  DCB-ACTION-TIMESTAMP               VALUE 0213.           
014300*                                                                         
014400     05  DCB-RESULT.                                                      
014500         10  DCB-RESULT-N    PIC 9(4)  BINARY.                            
014600             88  DCB-RESULT-OK                      VALUE 0000.           
014700     05  DCB-DATE-IN         PIC S9(7) COMP-3.                            
014800     05  DCB-DATE-OUT        PIC S9(7) COMP-3.                            
014900     05  DCB-DIFF-FACTOR     PIC X(1).                                    
015000             88  DCB-DIFF-DAYS                   VALUE 'D'.               
015100             88  DCB-DIFF-MONTHS                 VALUE 'M'.               
015200             88  DCB-DIFF-YEARS                  VALUE 'Y'.               
015300     05  DCB-DIFF-AMT        PIC S9(7) COMP-3.                            
015400     05  DCB-EDIT-CHAR       PIC X(1).                                    
015500     05  DCB-RAW-DATE-AREA   PIC X(25).                                   
015600*                                                                         
015700     05  DCB-DISPLAY         REDEFINES DCB-RAW-DATE-AREA.                 
015800         10  DCB-NUM-WC.                                                  
015900             15  DCB-NUM-C       PIC X.                                   
016000             15  DCB-NUM-WOC.                                             
016100                 20  FILLER  PIC X(8).                                    
016200             15  FILLER      PIC X(16).                                   
016300*                                                                         
016400     05  DCB-HOLIDAYS OCCURS 15 TIMES.                                    
016500         10  DCB-HOLIDAY     PIC S9(7) COMP-3.                            
016600     05  DCB-DAY-OF-WEEK     PIC 9(1).                                    
016700             88  DCB-DOW-SUN                     VALUE 1.                 
016800             88  DCB-DOW-MON                     VALUE 2.                 
016900             88  DCB-DOW-TUE                     VALUE 3.                 
017000             88  DCB-DOW-WED                     VALUE 4.                 
017100             88  DCB-DOW-THR                     VALUE 5.                 
017200             88  DCB-DOW-FRI                     VALUE 6.                 
017300             88  DCB-DOW-SAT                     VALUE 7.                 
017400     05  DCB-DATE-STATUS.                                                 
017500         10  DCB-FOM         PIC X(1).                                    
017600             88  DCB-FOM-BUS                     VALUE 'B' 'T'.           
017700             88  DCB-FOM-CLNDR                   VALUE 'P' 'T'.           
017800         10  DCB-FOQ         PIC X(1).                                    
017900             88  DCB-FOQ-BUS                     VALUE 'B' 'T'.           
018000             88  DCB-FOQ-CLNDR                   VALUE 'P' 'T'.           
018100         10  DCB-FOY         PIC X(1).                                    
018200             88  DCB-FOY-BUS                     VALUE 'B' 'T'.           
018300             88  DCB-FOY-CLNDR                   VALUE 'P' 'T'.           
018400         10  DCB-EOM         PIC X(1).                                    
018500             88  DCB-EOM-BUS                     VALUE 'B' 'T'.           
018600             88  DCB-EOM-CLNDR                   VALUE 'P' 'T'.           
018700         10  DCB-EOQ         PIC X(1).                                    
018800             88  DCB-EOQ-BUS                     VALUE 'B' 'T'.           
018900             88  DCB-EOQ-CLNDR                   VALUE 'P' 'T'.           
019000         10  DCB-EOY         PIC X(1).                                    
019100             88  DCB-EOY-BUS                     VALUE 'B' 'T'.           
019200             88  DCB-EOY-CLNDR                   VALUE 'P' 'T'.           
019300         10  DCB-BUS-DAY     PIC X(1).                                    
019400             88  DCB-BDAY                        VALUE 'B'.               
019500         10  DCB-WEEK-DAY    PIC X(1).                                    
019600             88  DCB-WDAY                        VALUE 'W'.               
019700         10  DCB-LEAP-YEAR   PIC X(1).                                    
019800             88  DCB-LYEAR                       VALUE 'L'.               
019900         10  DCB-FOW         PIC X.                                       
020000             88  DCB-FOW-BUS                     VALUE 'B' 'T'.           
020100             88  DCB-FOW-CLNDR                   VALUE 'P' 'T'.           
020200         10  DCB-EOW         PIC X.                                       
020300             88  DCB-EOW-BUS                     VALUE 'B' 'T'.           
020400             88  DCB-EOW-CLNDR                   VALUE 'P' 'T'.           
020500     05  DCB-CURR-BUSINESS-DAY    PIC 99.                                 
020600     05  DCB-FISCAL-STATUS.                                               
020700         10  DCB-FISCAL-FOQ  PIC X(1).                                    
020800             88  DCB-FISCAL-FOQ-BUS              VALUE 'B' 'T'.           
020900             88  DCB-FISCAL-FOQ-CLNDR            VALUE 'P' 'T'.           
021000         10  DCB-FISCAL-FOY  PIC X(1).                                    
021100             88  DCB-FISCAL-FOY-BUS              VALUE 'B' 'T'.           
021200             88  DCB-FISCAL-FOY-CLNDR            VALUE 'P' 'T'.           
021300         10  DCB-FISCAL-EOQ  PIC X(1).                                    
021400             88  DCB-FISCAL-EOQ-BUS              VALUE 'B' 'T'.           
021500             88  DCB-FISCAL-EOQ-CLNDR            VALUE 'P' 'T'.           
021600         10  DCB-FISCAL-EOY  PIC X(1).                                    
021700             88  DCB-FISCAL-EOY-BUS              VALUE 'B' 'T'.           
021800             88  DCB-FISCAL-EOY-CLNDR            VALUE 'P' 'T'.           
021900*                                                                         
022000     05  DCB-SQL-FIELDS.                                                  
022100         10  DCB-SQL-DATE-IN      PIC X(10).                              
022200         10  DCB-SQL-DATE-OUT     PIC X(10).                              
022300         10  DCB-SQL-TIME         PIC X(08).                              
022400         10  DCB-PACK-TIME        PIC S9(07)     COMP-3.                  
022500         10  DCB-SQL-OVRD-DATE    PIC X(03).                              
022600             88  DCB-SQL-EUR-DATE                VALUE 'EUR'.             
022700             88  DCB-SQL-ISO-DATE                VALUE 'ISO'.             
022800             88  DCB-SQL-JIS-DATE                VALUE 'JIS'.             
022900             88  DCB-SQL-USA-DATE                VALUE 'USA'.             
023000         10  DCB-SQL-OVRD-TIME    PIC X(03).                              
023100             88  DCB-SQL-EUR-TIME                VALUE 'EUR'.             
023200             88  DCB-SQL-ISO-TIME                VALUE 'ISO'.             
023300             88  DCB-SQL-JIS-TIME                VALUE 'JIS'.             
023400             88  DCB-SQL-USA-TIME                VALUE 'USA'.             
023500*                                                                         
023600     05  DCB-BRANCH-ID-X.                                                 
023700         10  DCB-BRANCH-ID        PIC 9(05)      COMP-3.                  
023800*                                                                         
023900**** DATE CALCULATION CONTROL DATA (FROM PCD 2005)                        
024000*                                                                         
024100     05  DCB-DATE-CALC-CONTROL-DATA.                                      
024200         10  DCB-DCCD-NON-BUS-DAYS.                                       
024300             15  DCB-DCCD-SUN          PIC X(1).                          
024400             15  DCB-DCCD-MON          PIC X(1).                          
024500             15  DCB-DCCD-TUE          PIC X(1).                          
024600             15  DCB-DCCD-WED          PIC X(1).                          
024700             15  DCB-DCCD-THU          PIC X(1).                          
024800             15  DCB-DCCD-FRI          PIC X(1).                          
024900             15  DCB-DCCD-SAT          PIC X(1).                          
025000         10  DCB-DCCD-NON-BUS-TABLE                                       
025100             REDEFINES DCB-DCCD-NON-BUS-DAYS                              
025200             OCCURS 7 TIMES                                               
025300             INDEXED BY DCB-DCCD-INDX.                                    
025400             15  DCB-DCCD-DAY          PIC X(1).                          
025500                 88  DCB-DCCD-NON-BUS-DAY        VALUE 'X'.               
025600                 88  DCB-DCCD-BUS-DAY            VALUE LOW-VALUE          
025700                                                       SPACE.             
025800         10  DCB-DCCD-BEG-OF-FISCAL-YR PIC 99.                            
025900             88  DCB-DCCD-FISCAL-EQ-CALNDR       VALUE ZERO.              
026000         10  DCB-DCCD-1ST-BUS-DAY-OF-WEEK  PIC X(1).                      
026001         10  FILLER                        PIC X(10).                     
026100****************************************************************          
026200* V2/3/4 Compatibility Expansion Area                                     
026300     05  FILLER                        PIC X(17).                         
026400     05  DCB-IGNORE-DFLT-BRANCH        PIC X(1).                          
026500         88  DCB-IGNORE-DFLT-ON            VALUE 'Y'.                     
026600         88  DCB-IGNORE-DFLT-OFF           VALUE 'N' ' '.                 
026700****************************************************************          
026800* Version 4 DCB Extension Area *********************************          
026900     05  DCB-LONG-DATE-SWITCH     PIC X.                                  
027000         88  DCB-LONG-DATE-ON              VALUE 'L'.                     
027100         88  DCB-LONG-DATE-OFF             VALUE 'S'.                     
027200     05  DCB-LONG-DATE-IN         PIC S9(9)      COMP-3.                  
027300     05  DCB-LONG-DATE-OUT        PIC S9(9)      COMP-3.                  
027400*                                                                         
027500     05  DCB-DATE-IN-FORMAT       PIC X.                                  
027600         88  DCB-DATE-IN-GREG              VALUE 'G'.                     
027700         88  DCB-DATE-IN-JUL               VALUE 'J'.                     
027800         88  DCB-DATE-IN-CALC              VALUE 'C'.                     
027900     05  DCB-DATE-OUT-FORMAT      PIC X.                                  
028000         88  DCB-DATE-OUT-GREG             VALUE 'G'.                     
028100         88  DCB-DATE-OUT-JUL              VALUE 'J'.                     
028200         88  DCB-DATE-OUT-CALC             VALUE 'C'.                     
028300*                                                                         
028400     05  DCB-ACTION-DESCRIPTION   PIC X(18).                              
028500     05  DCB-COMMENT              PIC X(18).                              
028600     05  DCB-CLEAR-RESIDUAL       PIC X.                                  
028700         88  DCB-CLEAR-RESIDUAL-YES         VALUE 'Y'.                    
028800                                                                          
028900     05  DCB-HOLIDAYS-PART-2      OCCURS 81 TIMES.                        
029000         10  DCB-HOLIDAY2          PIC S9(7) COMP-3.                      
029100     05  DCB-LONG-NUMERIC-DATE     PIC X(10).                             
029200     05  DCB-HOLIDAY-STATUS        PIC X(001).                            
029300         88  DCB-ITS-A-HOLIDAY         VALUE 'Y'.                         
029400     05  DCB-HOLIDAY-SHOW-COUNT    PIC 9(3) COMP-3.                       
029500     05  DCB-HOLIDAY-TOTAL-COUNT   PIC 9(3) COMP-3.                       
029600     05  DCB-DAY-OF-WEEK-SHORT     PIC X(003).                            
029700     05  DCB-DAY-OF-WEEK-LONG      PIC X(012).                            
029800     05  WORK-U090-SQL-DATE-FORMAT PIC X(3).                              
029900     05  WORK-U090-SQL-TIME-FORMAT PIC X(3).                              
030000     05  WORK-U090-DATE-SEPARATOR  PIC X.                                 
030100     05  DCB-IGNORE-HOLIDAYS       PIC X.                                 
030200     05  DCB-IGNORE-NON-BUSINESS   PIC X.                                 
030300*                                                                         
030400* TIME SHIFTING                                                           
030500     05  DCB-STCKE-OUT.                                                   
030600         10  FILLER                    PIC X.                             
030700         10  DCB-STCK-OUT              PIC X(8).                          
030800         10  FILLER                    PIC X(7).                          
030900     05  DCB-HHMMSS-OUT                PIC S9(7) COMP-3.                  
031000     05  DCB-MICRO-SECONDS-OUT         PIC S9(7) COMP-3.                  
031100     05  DCB-TIME-OUT                  PIC S9(15) COMP-3.                 
031200     05  DCB-TIME-DEC-OUT REDEFINES DCB-TIME-OUT                          
031300                                       PIC S9(6)V9(9) COMP-3.             
031400*                                                                         
031500 01  FILLER REDEFINES DATE-CONTROL-BLOCK.                                 
031600     05  DCB-DATA            PIC X(17).                                   
031700*                                                               *         
031800*----* END OF T58001D *-----------------------------------------*         
