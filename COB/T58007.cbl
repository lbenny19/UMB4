000100 IDENTIFICATION DIVISION.                                                 
000200* HOGAN OS390                                                             
000300 PROGRAM-ID. T58007.                                                      
000400 AUTHOR. Liya susan                                                                 
000500*CRT*************************************************************         
000600*CRV*      UMB  VERSION 5  RELEASE 0  CST 0  MLU 0              *         
000700*CRT*************************************************************         
000800*CRT*  This software contains trade secrets and confidential    *         
000900*CRT*  information which are proprietary to Computer Sciences   *         
001000*CRT*  Corporation.  The use, reproduction, distribution, or    *         
001100*CRT*  disclosure of the software, in whole or in part, without *         
001200*CRT*  the express written permission of Computer Sciences      *         
001300*CRT*  Corporation is prohibited.  This software is also an     *         
001400*CRT*  unpublished work protected under the copyright laws of   *         
001500*CRT*  the United States of America and other countries.  If    *         
001600*CRT*  this software becomes published, the following notice    *         
001700*CRT*  shall apply:                                             *         
001800*CRY*      Copyright (C) 2013 Computer Sciences Corporation     *         
001900*CRT*      All Rights Reserved.                                 *         
002000*CRT*************************************************************         
002100*CRK* UMB5.0.0.0                                                          
002200 DATE-COMPILED.                                                           
002300*****************************************************************         
002400*                                                                         
002500* THIS PROGRAM PRINTS THE BANK'S HOLIDAY CALENDAR.                        
002600*                                                                         
002700 ENVIRONMENT DIVISION.                                                    
002800 CONFIGURATION SECTION.                                                   
002900 SOURCE-COMPUTER. IBM-370.                                                
003000 OBJECT-COMPUTER. IBM-370.                                                
003100 INPUT-OUTPUT SECTION.                                                    
003200 FILE-CONTROL.                                                            
003300 I-O-CONTROL.                                                             
003400 DATA DIVISION.                                                           
003500     EJECT                                                                
003600 WORKING-STORAGE SECTION.                                                 
003700*                                                                         
003800 01  CC-CHANGE-ID.                                                        
003900     05  CC-CHANGE-ID-BASE            PIC X(9)  VALUE 'UMB500'.           
004000*                                                                         
004100 01  C-DISPLAY-CONSTANTS.                                                 
004200     05  CD0                 PIC 9(2)        VALUE 00.                    
004300     05  CD1                 PIC 9(2)        VALUE 01.                    
004400     05  CD2                 PIC 9(2)        VALUE 02.                    
004500     05  CD4                 PIC 9(2)        VALUE 04.                    
004600     05  CD5                 PIC 9(2)        VALUE 05.                    
004700     05  CD6                 PIC 9(2)        VALUE 06.                    
004800     05  CD7                 PIC 9(2)        VALUE 07.                    
004900     05  CD8                 PIC 9(2)        VALUE 08.                    
005000     05  CD9                 PIC 9(2)        VALUE 09.                    
005100     05  CD12                PIC 9(2)        VALUE 12.                    
005200     05  CD13                PIC 9(2)        VALUE 13.                    
005300     05  CD15                PIC 9(2)        VALUE 15.                    
005400     05  CD19                PIC 9(2)        VALUE 19.                    
005500     05  CD20                PIC 9(2)        VALUE 20.                    
005600     05  CD29                PIC 9(2)        VALUE 29.                    
005700     05  CD81                PIC 9(2)        VALUE 81.                    
005800     05  CD96                PIC 9(2)        VALUE 96.                    
005900     EJECT                                                                
006000*                                                                         
006100******************************************************************        
006200*  PEM ACTIVITIES USED FOR PROCESSING.                           *        
006300******************************************************************        
006400*                                                                         
006500*                                                                         
006600 01  C-BINARY-CONSTANTS.                                                  
006700     05  CBA-VALUES          BINARY.                                      
006800         10  CF-ACTY-0035      PIC 9(9)      VALUE   35.                  
006900         10  CF-ACTY-0114      PIC 9(9)      VALUE  114.                  
007000         10  CF-ACTY-1928      PIC 9(9)      VALUE 1928.                  
007100         10  CF-ACTY-2901      PIC 9(9)      VALUE 2901.                  
007200         10  LINK-DATE-ROUTINE PIC 9(9)      VALUE 1900.                  
007300         10  CH-DG-ID-1601     PIC 9(4)      VALUE 1601.                  
007400*                                                                         
007500******************************************************************        
007600*   CARRIAGE CONTROLS.                                           *        
007700******************************************************************        
007800*                                                                         
007900*                                                                         
008000 01  C-CBC-PRINT.                                                         
008100     05  CX-SKIP             PIC X           VALUE X'8B'.                 
008200     05  CX-SPACE1           PIC X           VALUE X'09'.                 
008300     05  CX-SPACE2           PIC X           VALUE X'11'.                 
008400     EJECT                                                                
008500 01  C-CHARACTER.                                                         
008600     05  CC-B                PIC X           VALUE 'B'.                   
008700     05  CC-D                PIC X           VALUE 'D'.                   
008800     05  CC-E                PIC X           VALUE 'E'.                   
008900     05  CC-H                PIC X           VALUE 'H'.                   
009000     05  CC-N                PIC X           VALUE 'N'.                   
009100     05  CC-Q                PIC X           VALUE 'Q'.                   
009200     05  CC-T                PIC X           VALUE 'T'.                   
009300     05  CC-Y                PIC X           VALUE 'Y'.                   
009400     05  CC-P                PIC X           VALUE 'P'.                   
009500     05  CC-END              PIC XXX         VALUE 'END'.                 
009600*                                                                         
009700 01  C-MONTH-TABLE.                                                       
009800     05  C-MO-ENTRIES.                                                    
009900         10  FILLER          PIC 99          VALUE 31.                    
010000         10  FILLER          PIC 99          VALUE 28.                    
010100         10  FILLER          PIC 99          VALUE 31.                    
010200         10  FILLER          PIC 99          VALUE 30.                    
010300         10  FILLER          PIC 99          VALUE 31.                    
010400         10  FILLER          PIC 99          VALUE 30.                    
010500         10  FILLER          PIC 99          VALUE 31.                    
010600         10  FILLER          PIC 99          VALUE 31.                    
010700         10  FILLER          PIC 99          VALUE 30.                    
010800         10  FILLER          PIC 99          VALUE 31.                    
010900         10  FILLER          PIC 99          VALUE 30.                    
011000         10  FILLER          PIC 99          VALUE 31.                    
011100     05  C-MO-TBL            REDEFINES C-MO-ENTRIES.                      
011200         10  C-MO    OCCURS 12 TIMES.                                     
011300             15  C-MO-NO-DAYS  PIC 9(2).                                  
011400     EJECT                                                                
011500*                                                                         
011600******************************************************************        
011700*  HEADERS, MONTH HEADERS, AND SYMBOL INFORMATION PRINTED ON     *        
011800*  CALENDER.                                                     *        
011900******************************************************************        
012000*                                                                         
012100 01  C-PRINT-HEADERS.                                                     
012200     05  C-HDR-ONE.                                                       
012300         10  FILLER          PIC X(45)       VALUE                        
012400             'PR0001   BANK-ID 99999   X-BANK SHORT NAME-X '.             
012500         10  FILLER          PIC X(45)       VALUE                        
012600             '  XXXXXXXXXXXX  BANK NAME  XXXXXXXXXXXXXX    '.             
012700         10  FILLER          PIC X(42)       VALUE                        
012800             '  RUN DATE 99/99/99  99:99      PAGE  9999'.                
012900     05  C-HDR-TWO.                                                       
013000         10  FILLER          PIC X(59)       VALUE SPACES.                
013100         10  FILLER          PIC X(33)       VALUE                        
013200             '9999 CALENDAR'.                                             
013300         10  FILLER         PIC X(17)        VALUE                        
013400             'EFF DATE 99/99/99'.                                         
013500     05  C-TOP-LINE.                                                      
013600         10  FILLER          PIC X(3)        VALUE SPACES.                
013700         10  FILLER          PIC X(128)  VALUE ALL '*   '.                
013800     05  C-MID-LINE.                                                      
013900         10  FILLER          PIC X(3)        VALUE SPACES.                
014000         10  FILLER          PIC X(128)      VALUE ALL                    
014100             '*                           *   '.                          
014200     05  C-DAY-LINE.                                                      
014300         10  FILLER          PIC X(4)        VALUE SPACES.                
014400         10  FILLER          PIC X(128)      VALUE ALL                    
014500             'SUN MON TUE WED THU FRI SAT     '.                          
014600     05  C-SYMBOL-LINE1.                                                  
014700         10  FILLER          PIC X(34)       VALUE                        
014800             ' H = HOLIDAY                      '.                        
014900         10  FILLER          PIC X(51)       VALUE                        
015000             'Q = FIRST BUSINESS DAY OF THE QUARTER'.                     
015100         10  FILLER          PIC X(27)       VALUE                        
015200             'Y = FIRST AND LAST BUSINESS'.                               
015300     05  C-SYMBOL-LINE2.                                                  
015400         10  FILLER          PIC X(34)       VALUE                        
015500             ' N = NON-BUSINESS DAY             '.                        
015600         10  FILLER          PIC X(55)       VALUE                        
015700             'E = LAST BUSINESS DAY OF THE QUARTER'.                      
015800         10  FILLER          PIC X(15)       VALUE                        
015900             'DAY OF THE YEAR'.                                           
016000     05  C-MONTH-HDR1.                                                    
016100         10  FILLER          PIC X(13)       VALUE SPACES.                
016200         10  FILLER          PIC X(32)       VALUE 'JANUARY'.             
016300         10  FILLER          PIC X(34)       VALUE 'FEBRUARY'.            
016400         10  FILLER          PIC X(32)       VALUE 'MARCH'.               
016500         10  FILLER          PIC X(5)        VALUE 'APRIL'.               
016600     05  C-MONTH-HDR2.                                                    
016700         10  FILLER          PIC X(16)       VALUE SPACES.                
016800         10  FILLER          PIC X(31)       VALUE 'MAY'.                 
016900         10  FILLER          PIC X(32)       VALUE 'JUNE'.                
017000         10  FILLER          PIC X(31)       VALUE 'JULY'.                
017100         10  FILLER          PIC X(6)        VALUE 'AUGUST'.              
017200     05  C-MONTH-HDR3.                                                    
017300         10  FILLER          PIC X(13)       VALUE SPACES.                
017400         10  FILLER          PIC X(33)       VALUE 'SEPTEMBER'.           
017500         10  FILLER          PIC X(31)       VALUE 'OCTOBER'.             
017600         10  FILLER          PIC X(32)       VALUE 'NOVEMBER'.            
017700         10  FILLER          PIC X(8)        VALUE 'DECEMBER'.            
017800     05  C-RESULT-ERROR.                                                  
017900         10  FILLER          PIC X(48)       VALUE SPACES.                
018000         10  FILLER          PIC X(34)       VALUE                        
018100             'DTS ERROR: DCB RESULT VALUE: 99999'.                        
018200     EJECT                                                                
018300*                                                                         
018400 COPY T58007D. *> DATE ROUTINE ACTIONS                                    
018500 COPY T58008D. *> DATE ROUTINE RESULTS                                    
018600 COPY I57104D. *> PCD ACTION LIST                                         
018700 COPY I57105D. *> PCD RESULT LIST                                         
018800     EJECT                                                                
018900 LINKAGE SECTION.                                                         
019000*                                                                         
019100*---------------------------------------------------------------*         
019200*                                                               *         
019300*                  LINKAGE SECTION                              *         
019400*                                                               *         
019500*---------------------------------------------------------------*         
019600*                                                                         
019700 COPY P49000D. *> TCB                                                     
019800 COPY T58001D. *> DATE CONTROL BLOCK                                      
019900 COPY I57101D. *> PCD CONTROL BLOCK                                       
020000 COPY T50901D. *> BANK NAME AND ADDRESS                                   
020100     EJECT                                                                
020200*                                                                         
020300*****************************************************************         
020400*  DG WORKAREA #2013 USED FOR DEBLOCKING THE DATE AND FOR       *         
020500*  PROCESSING.                                                  *         
020600*****************************************************************         
020700*                                                                         
020800 COPY T58014D. *> CALENDER WORKAREA                                       
020900     EJECT                                                                
021000*                                                                         
021100******************************************************************        
021200*  PRINT LINE FOR THE BODY OF THE CALENDER.                      *        
021300******************************************************************        
021400*                                                                         
021500 01  PRINT-LINE.                                                          
021600     05  PL-ACTION-0102      PIC XX.                                      
021700     05  PL-RESULT-0102      PIC XX.                                      
021800*                                                                         
021900     05  PL-PRINT-CTL        PIC X.                                       
022000     05  PL-DETAIL-LINE      PIC X(132).                                  
022100     05  FILLER                  REDEFINES PL-DETAIL-LINE.                
022200         10  FILLER          PIC X(17).                                   
022300         10  PRT-COID        PIC 9(5).                                    
022400         10  FILLER          PIC X(3).                                    
022500         10  PRT-BANK-CITY   PIC X(20).                                   
022600         10  FILLER          PIC X(2).                                    
022700         10  PRT-BANK-NAME   PIC X(40).                                   
022800         10  FILLER          PIC X(14).                                   
022900         10  PRT-RUN-DATE-MM PIC 9(2).                                    
023000         10  FILLER          PIC X.                                       
023100         10  PRT-RUN-DATE-DD PIC 9(2).                                    
023200         10  FILLER          PIC X.                                       
023300         10  PRT-RUN-DATE-YY PIC 9(2).                                    
023400         10  FILLER          PIC X(2).                                    
023500         10  PRT-TIME-HH     PIC 99.                                      
023600         10  FILLER          PIC X.                                       
023700         10  PRT-TIME-MM     PIC 99.                                      
023800         10  FILLER          PIC X(12).                                   
023900         10  PRT-PAGE-NO     PIC ZZZ9.                                    
024000     05  FILLER                  REDEFINES PL-DETAIL-LINE.                
024100         10  FILLER           PIC X(59).                                  
024200         10  PRT-YEAR         PIC 9(4).                                   
024300         10  FILLER           PIC X(38).                                  
024400         10  PRT-EFF-DATE-MM  PIC 99.                                     
024500         10  FILLER           PIC X.                                      
024600         10  PRT-EFF-DATE-DD  PIC 99.                                     
024700         10  FILLER           PIC X.                                      
024800         10  PRT-EFF-DATE-YY  PIC 99.                                     
024900         10  FILLER           PIC X(23).                                  
025000     05  FILLER                  REDEFINES PL-DETAIL-LINE.                
025100         10  FILLER           PIC X(77).                                  
025200         10  PRT-RESULT       PIC 9(5).                                   
025300         10  FILLER           PIC X(50).                                  
025400     05  FILLER                  REDEFINES PL-DETAIL-LINE.                
025500         10  FILLER           PIC X(3).                                   
025600         10  PRT-MONTH    OCCURS 4 TIMES.                                 
025700             15  PRT-WEEK OCCURS 7 TIMES.                                 
025800                 20  FILLER   PIC X.                                      
025900                 20  PRT-DAY  PIC ZZ.                                     
026000                 20  PRT-HOL PIC X.                                       
026100             15  FILLER      PIC X(4).                                    
026200         10  FILLER          PIC X.                                       
026300     EJECT                                                                
026400 PROCEDURE DIVISION  USING   TRANSACTION-CONTROL-BLOCK                    
026500                             DATE-CONTROL-BLOCK                           
026600                             PCD-CONTROL-BLOCK                            
026700                             P-BANK-NAME-ADDRESS                          
026800                             W000-WORKAREA                                
026900                             PRINT-LINE.                                  
027000     EJECT                                                                
027100 AA000-HOUSEKEEPING SECTION.                                              
027200     MOVE CD1               TO  W018-PAGE.                                
           MOVE CD2               TO  W018-PAGE.                                
027300*                                                                         
027400******************************************************************        
027500* THIS SECTION CHECKS THE YEAR FROM DG #2013 THAT WAS DEBLOCKED  *        
027600* BY ACT #1927, AND MOVES THE FIRST DAY OF THE YEAR INTO THE WA. *        
027700******************************************************************        
027800*                                                                         
027900 AA010-LOAD-DATE.                                                         
028000*    IF  W001-CARDIN-C EQUAL TO CD19                                      
028100*        MOVE CD0           TO  W003-GREG-C.                              
028200*    IF  W001-CARDIN-C EQUAL TO CD20                                      
028300*        MOVE CD1           TO  W003-GREG-C.                              
028400*    MOVE W001-CARDIN-Y     TO  W003-GREG-Y.                              
028500     MOVE W001-CARDIN-DBLK TO W003-GREG-Y.                                
028600     MOVE CD1               TO  W003-GREG-M                               
028700                                W003-GREG-D.                              
028800     MOVE W002-D7           TO  DCB-LONG-DATE-IN.                         
           MOVE CD1               TO W018-PAGE.                                 
028900     SET DCB-LONG-DATE-ON TO TRUE.                                        
029000     EJECT                                                                
029100*                                                                         
029200******************************************************************        
029300*  THIS SECTION LINKS TO DATE ROUTINE PROGRAM FOR HOLIDAY, DAY-OF*        
029400*  WEEK, AND NUMBER OF DAYS IN MONTH INFORMATION.                *        
029500******************************************************************        
029600*                                                                         
       BA000-MAIN-LINE SECTION.                                                 
           MOVE DCB-AC-HOLIDAYS   TO  DCB-ACTION.                               
029900     MOVE LINK-DATE-ROUTINE TO  TCB-LONG-ACTIVITY-N.                      
030000     PERFORM CA000-CALL-PEM.                                              
030100     PERFORM SF000-CHECK-RESULT.                                          
030200     MOVE CD1               TO  W007-H.                                   
030300     MOVE CD1               TO  W014-index.                               
030400*    SAVE THE SHORT FORM OF THE INPUT DATE FOR LATER.                     
030500     MOVE DCB-DATE-IN TO W012-HC-SHORT.                                   
030600*                                                                         
030700******************************************************************        
030800*  READS HOLIDAY INFO AND BUILDS HOLIDAY TABLE FOR PROCESSING.   *        
030900******************************************************************        
031000*                                                                         
031100 BA010-BUILD-HOLIDAY-TABLE.                                               
031200     IF  W007-H GREATER THAN CD15                                         
031300         move cd1 to w007-h                                               
031400         GO TO BA010-BUILD-HOLIDAY-TABLE-2.                               
031500     MOVE DCB-HOLIDAY(W007-H) TO W014-HOL-CHECK(w014-index).              
031600     ADD CD1                TO  W007-H.                                   
031700     ADD CD1                TO  W014-index.                               
031800     GO TO BA010-BUILD-HOLIDAY-TABLE.                                     
031900 BA010-BUILD-HOLIDAY-TABLE-2.                                             
032000     IF  W007-H GREATER THAN CD81                                         
032100         GO TO BA020-GET-DOW.                                             
032200     MOVE DCB-HOLIDAY2(W007-H) TO W014-HOL-CHECK(w014-index).             
032300     ADD CD1                TO  W007-H.                                   
032400     ADD CD1                TO  W014-index                                
032500     GO TO BA010-BUILD-HOLIDAY-TABLE-2.                                   
032600*                                                                         
032700******************************************************************        
032800* READS DAY-OF-WEEK INFO FOR THE FIRST CALENDER DAY OF THE YEAR. *        
032900******************************************************************        
033000*                                                                         
033100 BA020-GET-DOW.                                                           
033200     MOVE DCB-AC-DSC-ALL    TO  DCB-ACTION.                               
033300     MOVE LINK-DATE-ROUTINE TO  TCB-LONG-ACTIVITY-N.                      
033400     PERFORM CA000-CALL-PEM.                                              
033500     PERFORM SF000-CHECK-RESULT.                                          
033600     MOVE DCB-DAY-OF-WEEK   TO  W006-D.                                   
033700     MOVE CD1               TO  W004-R                                    
033800                                W007-H.                                   
033900*                                                                         
034000******************************************************************        
034100* READS NUMBER OF DAYS FOR EACH MONTH, AND BRANCHES TO SA000-    *        
034200* CHECK-FEB FOR FEBRUARY.                                        *        
034300******************************************************************        
034400*                                                                         
034500 BA030-DAYS-IN-MONTH.                                                     
034600     IF  W003-GREG-M GREATER THAN CD12                                    
034700         GO TO BA050-PRINT-HEADERS.                                       
034800     MOVE C-MO-NO-DAYS(W003-GREG-M) TO W009-LM.                           
034900     IF  W003-GREG-M EQUAL TO CD2                                         
035000         PERFORM SA000-CHECK-FEB.                                         
035100*                                                                         
035200******************************************************************        
035300* BUILDS WEEK LINE FOR EACH MONTH. IT CHECKS THE DATE STATUS FOR *        
035400* NON-BUSSINESS DAY, BEGINNING AND END OF QUARTER, AND FIRST AND *        
035500* LAST OF YEAR. IT,ALSO, BRANCHES TO SB000-CHECK-HOLIDAY FOR     *        
035600* COMPARISON OF DATE AGAINST THE HOLIDAY TABLE.                  *        
035700******************************************************************        
035800*                                                                         
035900 BA040-BUILD-TABLE.                                                       
036000     IF  W003-GREG-D GREATER THAN W009-LM                                 
036100         MOVE CD1           TO  W004-R                                    
036200         MOVE CD1           TO  W003-GREG-D                               
036300         ADD CD1            TO  W003-GREG-M                               
036400         GO TO BA030-DAYS-IN-MONTH.                                       
036500     MOVE W002-D7           TO  W012-HC-LONG                              
036600                                DCB-LONG-DATE-IN.                         
036700     SET DCB-LONG-DATE-ON TO TRUE.                                        
036800     MOVE W003-GREG-M TO W012-HC-SHORT-MM.                                
036900     MOVE W003-GREG-D TO W012-HC-SHORT-DD.                                
037000     PERFORM SH000-CHECK-STATUS.                                          
037100     move cd1 to w007-h.                                                  
037200     move cd1 to w014-index.                                              
037300     PERFORM SB000-CHECK-HOLIDAY.                                         
037400     MOVE W003-GREG-D       TO                                            
037500               W013-DAY-NO(W004-R, W003-GREG-M, W006-D).                  
037600     ADD CD1                TO  W003-GREG-D                               
037700                                W006-D.                                   
037800     IF  W006-D GREATER THAN CD7                                          
037900         ADD CD1     TO  W004-R                                           
038000         MOVE CD1    TO  W006-D.                                          
038100     GO TO BA040-BUILD-TABLE.                                             
038200*                                                                         
038300******************************************************************        
038400* PRINTS THE HEADING OF THE CALENDER PRINTOUT.                   *        
038500******************************************************************        
038600*                                                                         
038700 BA050-PRINT-HEADERS.                                                     
038800     MOVE SPACES            TO  PL-DETAIL-LINE.                           
038900     MOVE CX-SKIP           TO  PL-PRINT-CTL.                             
039000     MOVE CF-ACTY-0114      TO  TCB-LONG-ACTIVITY-N.                      
039100     PERFORM CA000-CALL-PEM.                                              
039200     MOVE TCB-CO-ID         TO  PCD-COID.                                 
039300     MOVE PCD-READ          TO  PCD-ACTION.                               
039400     MOVE PCD-NO-ERRORS     TO  PCD-RESULT.                               
039500     MOVE CF-ACTY-2901      TO  TCB-LONG-ACTIVITY-N.                      
039600     MOVE CH-DG-ID-1601     TO  PCD-ID-N.                                 
039700     PERFORM CA000-CALL-PEM.                                              
039800     MOVE C-HDR-ONE         TO  PL-DETAIL-LINE.                           
039900     MOVE CX-SPACE1         TO  PL-PRINT-CTL.                             
040000     MOVE ZEROS             TO  W016-COID.                                
040100     MOVE TCB-CO-ID         TO  W016-COID-X.                              
040200     MOVE W016-COID         TO  PRT-COID.                                 
040300     MOVE P-SHORT-CITY      TO  PRT-BANK-CITY.                            
040400     MOVE P-BANK-NAME-CENTERED TO PRT-BANK-NAME.                          
040500     MOVE TCB-SYS-DATE      TO  W011-SYS-DATE.                            
040600     MOVE W011-SYS-DATE-MM  TO  PRT-RUN-DATE-MM.                          
040700     MOVE W011-SYS-DATE-DD  TO  PRT-RUN-DATE-DD.                          
040800     MOVE W011-SYS-DATE-YY  TO  PRT-RUN-DATE-YY.                          
040900     MOVE TCB-TIME          TO  W017-TIME.                                
041000     MOVE W017-TIME-HH      TO  PRT-TIME-HH.                              
041100     MOVE W017-TIME-MM      TO  PRT-TIME-MM.                              
041200     MOVE W018-PAGE         TO  PRT-PAGE-NO.                              
041300     MOVE CF-ACTY-0114      TO  TCB-LONG-ACTIVITY-N.                      
041400     PERFORM CA000-CALL-PEM.                                              
041500     MOVE SPACES            TO  PL-DETAIL-LINE.                           
041600     MOVE CX-SPACE2         TO  PL-PRINT-CTL.                             
041700     MOVE C-HDR-TWO         TO  PL-DETAIL-LINE.                           
041800     MOVE W001-CARDIN-DBLK  TO  PRT-YEAR.                                 
041900     MOVE TCB-EFFECTIVE-DATE TO  W011-SYS-DATE.                           
042000     MOVE W011-SYS-DATE-MM  TO  PRT-EFF-DATE-MM.                          
042100     MOVE W011-SYS-DATE-DD  TO  PRT-EFF-DATE-DD.                          
042200     MOVE W011-SYS-DATE-YY  TO  PRT-EFF-DATE-YY.                          
042300     MOVE CF-ACTY-0114      TO  TCB-LONG-ACTIVITY-N.                      
042400     PERFORM CA000-CALL-PEM.                                              
042500     MOVE CD1               TO  W008-TITLE.                               
042600*                                                                         
042700 BA060-INITIALIZE-SUBS.                                                   
042800     MOVE CD1               TO  W004-R                                    
042900                                W009-LM.                                  
043000     MOVE CD4               TO  W010-MONTH.                               
043100*                                                                         
043200******************************************************************        
043300* PRINTS THE NAMES OF THE MONTHS AT THE TOP OF THE MONTH ROWS.   *        
043400******************************************************************        
043500*                                                                         
043600 BA070-MONTH-HEADERS.                                                     
043700     MOVE SPACES            TO  PL-DETAIL-LINE.                           
043800     MOVE CX-SPACE1         TO  PL-PRINT-CTL.                             
043900     MOVE CF-ACTY-0114      TO  TCB-LONG-ACTIVITY-N.                      
044000     PERFORM CA000-CALL-PEM.                                              
044100     MOVE SPACES            TO  PL-DETAIL-LINE.                           
044200     MOVE CX-SPACE1         TO  PL-PRINT-CTL.                             
044300     IF  W008-TITLE-FST                                                   
044400         MOVE C-MONTH-HDR1  TO  PL-DETAIL-LINE.                           
044500     IF  W008-TITLE-SEC                                                   
044600         MOVE C-MONTH-HDR2  TO  PL-DETAIL-LINE.                           
044700     IF  W008-TITLE-THD                                                   
044800         MOVE C-MONTH-HDR3  TO  PL-DETAIL-LINE.                           
044900     MOVE CF-ACTY-0114      TO  TCB-LONG-ACTIVITY-N.                      
045000     PERFORM CA000-CALL-PEM.                                              
045100     MOVE CX-SPACE1         TO  PL-PRINT-CTL.                             
045200     PERFORM SC000-TOP-BOTTOM-LINE.                                       
045300     MOVE SPACES            TO  PL-DETAIL-LINE.                           
045400     MOVE CX-SPACE1         TO  PL-PRINT-CTL.                             
045500     MOVE C-DAY-LINE        TO  PL-DETAIL-LINE.                           
045600     MOVE CF-ACTY-0114      TO  TCB-LONG-ACTIVITY-N.                      
045700     PERFORM CA000-CALL-PEM.                                              
045800     PERFORM SD000-MIDDLE-LINE.                                           
045900*                                                                         
046000******************************************************************        
046100* PRINTS THE BODY OF THE CALENDER. IT CHECKS FOR THE END OF THE  *        
046200* DAY LINE, IN ORDER TO START PRINTING THE DAY LINE FOR THE NEXT *        
046300* MONTH. IT CHECKS FOR THE NUMBER OF MONTHS PRINTED(4 AND 8), IN *        
046400* ORDER TO PRINT MIDDLE LINE AND START PRINTING THE NEXT ROW OF  *        
046500* MONTHS. THE SYMBOL INFO IS PRINTED AT THE END OF THE LAST ROW. *        
046600******************************************************************        
046700*                                                                         
046800 BA080-PRINT-CALENDAR.                                                    
046900     MOVE SPACES            TO  PL-DETAIL-LINE.                           
047000     MOVE CX-SPACE1         TO  PL-PRINT-CTL.                             
047100     PERFORM SE000-BUILD-PRINT-LINE                                       
047200         VARYING W005-M      FROM W009-LM                                 
047300         BY CD1  UNTIL W005-M GREATER THAN W010-MONTH                     
047400         AFTER   W006-D      FROM CD1                                     
047500         BY CD1  UNTIL W006-D GREATER THAN CD7.                           
047600     MOVE CF-ACTY-0114      TO TCB-LONG-ACTIVITY-N.                       
047700     PERFORM CA000-CALL-PEM.                                              
047800     ADD CD1                TO  W004-R.                                   
047900     IF  W005-M GREATER THAN CD12                                         
048000     AND W004-R GREATER THAN CD6                                          
048100         MOVE CX-SPACE2     TO  PL-PRINT-CTL                              
048200         PERFORM SC000-TOP-BOTTOM-LINE                                    
048300         PERFORM SP000-SYMBOLS-LINES                                      
048400         GO TO SQ000-CHECK-LAST-DATE.                                     
048500     IF  W004-R GREATER THAN CD6                                          
048600         PERFORM SC000-TOP-BOTTOM-LINE                                    
048700         MOVE CD1           TO  W004-R                                    
048800         ADD CD4            TO  W009-LM                                   
048900         ADD CD4            TO  W010-MONTH                                
049000         ADD CD1            TO  W008-TITLE                                
049100         GO TO BA070-MONTH-HEADERS.                                       
049200     PERFORM SD000-MIDDLE-LINE.                                           
049300     GO TO BA080-PRINT-CALENDAR.                                          
049400     EJECT                                                                
049500 COPY U48000P. *> CA000-CALL-PEM SECTION                                  
049600     EJECT                                                                
049700*                                                                         
049800******************************************************************        
049900* THIS SECTION READS THE NUMBER OF DAYS IN FEBRUARY.             *        
050000******************************************************************        
050100*                                                                         
050200 SA000-CHECK-FEB SECTION.                                                 
050300     MOVE W002-D7           TO  DCB-LONG-DATE-IN.                         
050400     ADD CD1               TO  W003-GREG-M.                               
050500     MOVE W002-D7          TO  DCB-LONG-DATE-OUT.                         
050600     MOVE CC-D             TO  DCB-DIFF-FACTOR.                           
050700     MOVE DCB-AC-DIFF-GREG TO  DCB-ACTION.                                
050800     SET DCB-LONG-DATE-ON TO TRUE.                                        
050900     MOVE LINK-DATE-ROUTINE TO  TCB-LONG-ACTIVITY-N.                      
051000     PERFORM CA000-CALL-PEM.                                              
051100     PERFORM SF000-CHECK-RESULT.                                          
051200     IF  DCB-DIFF-AMT EQUAL TO 29                                         
051300         MOVE CD29          TO  W009-LM.                                  
051400     SUBTRACT CD1           FROM  W003-GREG-M.                            
051500*                                                                         
051600     MOVE W003-GREG-M TO W012-HC-SHORT-MM.                                
051700     MOVE W003-GREG-D TO W012-HC-SHORT-DD.                                
051800 SA900-CHECK-FEB-EXIT.                                                    
051900     EXIT.                                                                
052000     EJECT                                                                
052100*                                                                         
052200******************************************************************        
052300* THIS SECTION COMPARES THE DATE AGAINST THE HOLIDAY TABLE.      *        
052400******************************************************************        
052500*                                                                         
052600 SB000-CHECK-HOLIDAY SECTION.                                             
052700     IF  W014-index  GREATER THAN  CD96                                   
052800     OR  W014-HOL-CHECK(w014-index) EQUAL TO ZERO                         
052900     OR  W014-HOL-CHECK(w014-index) GREATER THAN W012-HC-SHORT            
053000            GO TO SB850-SET-HOLIDAY-COUNTER.                              
053100     IF  W014-HOL-CHECK(w014-index) EQUAL TO W012-HC-SHORT                
053200         MOVE CC-H TO W013-HOL(W004-R, W003-GREG-M, W006-D)               
053300         GO TO SB850-SET-HOLIDAY-COUNTER.                                 
053400     ADD CD1                TO  W014-index.                               
053500     GO TO SB000-CHECK-HOLIDAY.                                           
053600*                                                                         
053700 SB850-SET-HOLIDAY-COUNTER.                                               
053800     MOVE CD1               TO  W014-index.                               
053900*                                                                         
054000 SB900-CHECK-HOLIDAY-EXIT.                                                
054100     EXIT.                                                                
054200     EJECT                                                                
054300*                                                                         
054400******************************************************************        
054500* THIS SECTION PRINTS THE TOP AND BOTTOM LINE OF THE MONTH ROWS. *        
054600******************************************************************        
054700*                                                                         
054800 SC000-TOP-BOTTOM-LINE SECTION.                                           
054900     MOVE SPACES            TO  PL-DETAIL-LINE.                           
055000     MOVE C-TOP-LINE        TO  PL-DETAIL-LINE.                           
055100     MOVE CF-ACTY-0114      TO  TCB-LONG-ACTIVITY-N.                      
055200     PERFORM CA000-CALL-PEM.                                              
055300*                                                                         
055400 SC900-TOP-BOTTOM-LINE-EXIT.                                              
055500     EXIT.                                                                
055600*                                                                         
055700******************************************************************        
055800* THIS SECTION PRINTS THE MIDDLE LINE BETWEEN THE MONTH ROWS.    *        
055900******************************************************************        
056000*                                                                         
056100 SD000-MIDDLE-LINE SECTION.                                               
056200     MOVE SPACES            TO  PL-DETAIL-LINE.                           
056300     MOVE CX-SPACE1         TO  PL-PRINT-CTL.                             
056400     MOVE C-MID-LINE        TO  PL-DETAIL-LINE.                           
056500     MOVE CF-ACTY-0114      TO  TCB-LONG-ACTIVITY-N.                      
056600     PERFORM CA000-CALL-PEM.                                              
056700*                                                                         
056800 SD900-MIDDLE-LINE-EXIT.                                                  
056900     EXIT.                                                                
057000     EJECT                                                                
057100*                                                                         
057200******************************************************************        
057300* THIS SECTION CHECKS THE NUMBER OF MONTHS PRINTED AGAINST A     *        
057400* RANGE OF: 1 THRU 4; 5 THRU 8; 9 THRU 12, TO DETERMINE IF THE   *        
057500* LAST MONTH HAS BEEN PRINTED FOR A ROW OF MONTHS.               *        
057600******************************************************************        
057700*                                                                         
057800 SE000-BUILD-PRINT-LINE SECTION.                                          
057900     IF  W005-M LESS THAN CD5                                             
058000         MOVE W005-M        TO  W015-MS.                                  
058100     IF  W005-M GREATER THAN CD4 AND LESS THAN CD9                        
058200         SUBTRACT CD4 FROM W005-M GIVING W015-MS.                         
058300     IF  W005-M GREATER THAN CD8 AND LESS THAN CD13                       
058400         SUBTRACT CD8 FROM W005-M GIVING W015-MS.                         
058500     MOVE W013-HOL(W004-R, W005-M, W006-D)  TO                            
058600          PRT-HOL(W015-MS, W006-D).                                       
058700     MOVE W013-DAY-NO(W004-R, W005-M, W006-D)  TO                         
058800          PRT-DAY(W015-MS, W006-D).                                       
058900*                                                                         
059000 SE900-BUILD-PRINT-LINE-EXIT.                                             
059100     EXIT.                                                                
059200     EJECT                                                                
059300*                                                                         
059400******************************************************************        
059500* THIS SECTION CHECKS THE RESULT OF THE LINK TO DATE ROUTINE, AND*        
059600* PRINTS AN ERROR MESSAGE IF THERE WAS A RESULTANT ERROR.        *        
059700******************************************************************        
059800*                                                                         
059900 SF000-CHECK-RESULT SECTION.                                              
060000     IF  DCB-RESULT NOT EQUAL TO LOW-VALUES                               
060100         MOVE SPACES        TO  PL-DETAIL-LINE                            
060200         MOVE CX-SKIP       TO  PL-PRINT-CTL                              
060300         MOVE CF-ACTY-0114  TO  TCB-LONG-ACTIVITY-N                       
060400         PERFORM CA000-CALL-PEM                                           
060500         MOVE CX-SPACE1     TO  PL-PRINT-CTL                              
060600         MOVE C-RESULT-ERROR TO PL-DETAIL-LINE                            
060700         MOVE ZEROES        TO  W016-COID                                 
060800         MOVE DCB-RESULT    TO  W016-COID-X                               
060900         MOVE W016-COID     TO  PRT-RESULT                                
061000         MOVE CF-ACTY-0114  TO  TCB-LONG-ACTIVITY-N                       
061100         PERFORM CA000-CALL-PEM                                           
061200         MOVE DCB-RESULT TO TCB-USER-CC                                   
061300         MOVE CF-ACTY-0035  TO  TCB-LONG-ACTIVITY-N                       
061400         PERFORM CA000-CALL-PEM                                           
061500         GO TO ZZ000-END-OF-PROCESSING.                                   
061600*                                                                         
061700 SF900-CHECK-RESULT-EXIT.                                                 
061800     EXIT.                                                                
061900     EJECT                                                                
062000*                                                                         
062100******************************************************************        
062200* THIS SECTION CHECKS THE DATE FOR NON-BUSSINESS DAY, BEGINNING  *        
062300* AND END OF QUARTER, AND FIRST AND LAST OF THE YEAR.            *        
062400******************************************************************        
062500*                                                                         
062600 SH000-CHECK-STATUS SECTION.                                              
062700     MOVE DCB-AC-DSC-ALL    TO  DCB-ACTION.                               
062800     MOVE LOW-VALUES        TO  DCB-RESULT.                               
062900     MOVE LINK-DATE-ROUTINE TO  TCB-LONG-ACTIVITY-N.                      
063000     PERFORM CA000-CALL-PEM.                                              
063100     PERFORM SF000-CHECK-RESULT.                                          
063200     IF  W001-FISCAL-IND EQUAL 'F'                                        
063300         GO TO SH100-BUILD-FISCAL-CAL.                                    
063400     IF  DCB-BUS-DAY NOT EQUAL TO CC-B                                    
063500         MOVE CC-N  TO  W013-HOL(W004-R, W003-GREG-M, W006-D).            
063600     IF  DCB-FOQ EQUAL TO CC-B OR CC-T OR CC-P                            
063700         MOVE CC-Q  TO  W013-HOL(W004-R, W003-GREG-M, W006-D).            
063800     IF  DCB-EOQ EQUAL TO CC-B OR CC-T                                    
063900         MOVE CC-E  TO  W013-HOL(W004-R, W003-GREG-M, W006-D).            
064000     IF  DCB-FOY EQUAL TO CC-B OR CC-T                                    
064100         MOVE CC-Y  TO  W013-HOL(W004-R, W003-GREG-M, W006-D).            
064200     IF  DCB-EOY EQUAL TO CC-B OR CC-T                                    
064300         MOVE CC-Y  TO  W013-HOL(W004-R, W003-GREG-M, W006-D).            
064400*                                                                         
064500 SH100-BUILD-FISCAL-CAL.                                                  
064600     IF  DCB-BUS-DAY NOT EQUAL TO CC-B                                    
064700         MOVE CC-N  TO  W013-HOL(W004-R, W003-GREG-M, W006-D).            
064800     IF  DCB-FISCAL-FOQ EQUAL TO CC-B OR CC-T OR CC-P                     
064900         MOVE CC-Q  TO  W013-HOL(W004-R, W003-GREG-M, W006-D).            
065000     IF  DCB-FISCAL-EOQ EQUAL TO CC-B OR CC-T                             
065100         MOVE CC-E  TO  W013-HOL(W004-R, W003-GREG-M, W006-D).            
065200     IF  DCB-FISCAL-FOY EQUAL TO CC-B OR CC-T                             
065300         MOVE CC-Y  TO  W013-HOL(W004-R, W003-GREG-M, W006-D).            
065400     IF  DCB-FISCAL-EOY EQUAL TO CC-B OR CC-T                             
065500         MOVE CC-Y  TO  W013-HOL(W004-R, W003-GREG-M, W006-D).            
065600*                                                                         
065700 SH900-CHECK-STATUS-EXIT.                                                 
065800     EXIT.                                                                
065900     EJECT                                                                
066000*                                                                         
066100******************************************************************        
066200* THIS SECTION PRINTS THE SYMBOL INFORMATION AT THE BOTTOM OF    *        
066300* THE CALENDER PAGE.                                             *        
066400******************************************************************        
066500*                                                                         
066600 SP000-SYMBOLS-LINES SECTION.                                             
066700     MOVE SPACES            TO  PL-DETAIL-LINE.                           
066800     MOVE CX-SPACE1         TO  PL-PRINT-CTL.                             
066900     MOVE C-SYMBOL-LINE1    TO  PL-DETAIL-LINE.                           
067000     MOVE CF-ACTY-0114      TO  TCB-LONG-ACTIVITY-N.                      
067100     PERFORM CA000-CALL-PEM.                                              
067200     MOVE SPACES            TO  PL-DETAIL-LINE.                           
067300     MOVE CX-SPACE1         TO  PL-PRINT-CTL.                             
067400     MOVE C-SYMBOL-LINE2    TO  PL-DETAIL-LINE.                           
067500     MOVE CF-ACTY-0114      TO  TCB-LONG-ACTIVITY-N.                      
067600     PERFORM CA000-CALL-PEM.                                              
067700*                                                                         
067800 SP900-SYMBOLS-LINES-EXIT.                                                
067900     EXIT.                                                                
068000     EJECT                                                                
068100*                                                                         
068200******************************************************************        
068300* THIS SECTION READS IN THE NEXT YEAR FROM THE CONTROL CARDS. IF *        
068400* THE CARD IS EQUAL TO 'END', THEN THE PROGRAM ENDS PROCESSING.  *        
068500******************************************************************        
068600*                                                                         
068700 SQ000-CHECK-LAST-DATE SECTION.                                           
068800     MOVE CF-ACTY-1928      TO  TCB-LONG-ACTIVITY-N.                      
068900     PERFORM CA000-CALL-PEM.                                              
069000     IF  W001-CARDIN-DBLK EQUAL TO CC-END                                 
069100         GO TO ZZ000-END-OF-PROCESSING.                                   
069200     ADD CD1                TO  W018-PAGE.                                
069300     MOVE SPACES            TO  W013-CALENDAR-TABLE                       
069400                                W014-HOLIDAY-TABLE.                       
069500     GO TO AA010-LOAD-DATE.                                               
069600*                                                                         
069700 SQ900-CHECK-LAST-DATE-EXIT.                                              
069800     EXIT.                                                                
069900     EJECT                                                                
070000 COPY U48001P. *> ZZ000-END-OF-PROCESSING SECTION                         
070100 END PROGRAM T58007.                                                      
