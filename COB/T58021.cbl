000100 IDENTIFICATION DIVISION.                                                 
000200***  CC#=0000112069   19/01/08-16.07   -DEL 00000200          *** C0112069
000300 PROGRAM-ID. T58021.                                                      
000400 AUTHOR.                                                                  
000500*CRT*************************************************************         
000600*CRV*      UMB  VERSION 5  RELEASE 0  CST 4  MLU 0              * C0114518
000700*CRT*************************************************************         
000800*CRY*     COPYRIGHT (C) 2023 COMPUTER SCIENCES CORPORATION      * C0114518
002000*CRT*     ALL RIGHTS RESERVED.                                  * C0114518
002100*CRT*************************************************************         
002200*CRK* UMB5.0.4.0                                                  C0114518
002300 DATE-COMPILED.                                                           
002400/                                                                         
002500*****************************************************************         
002600*                                                               *         
002700*   Title :                                                     *         
002800*        Rebuild a range of holiday table items                 *         
002900*                                                               *         
003000*   Module Identifiers :                                        *         
003100*        Source Name       - T58021                             *         
003200*        Link Name         - T58021                             *         
003300*        PEM Program ID    - 1621                               *         
003400*        PEM Link Activity - 1621                               *         
003500*        Owner Application - DTS                                *         
003600*                                                               *         
003700*   Function :                                                  *         
003800*        Rebuild a range of holiday table (PCD 2015) items.     *         
003900*                                                               *         
004000*   Called by :                                                 *         
004100*        Batch:  Transaction 49,58021,4,ALL                     *         
004200*        Online: CDMF generalized maintenance for PCD 2015 (via *         
004300*                NEW99 user action)                             *         
004400*                                                               *         
004500*   Parameters :                                                *         
004600*        Batch:  TCB-CO-ID-N and contents of DG 2021.           *         
004700*                                                               *         
004800*        Online: Same as for T58011 i.e.                        *         
004900*                U030-COID-N                                    *         
005000*                U030-EFF-DATE                                  *         
005100*                DCB-HT-BRANCH-ID                               *         
005200*                                                               *         
005300*   Entry Conditions :                                          *         
005400*        None.                                                  *         
005500*                                                               *         
005600*   Exit Conditions :                                           *         
005700*        A PEM exception is raised for any errors detected when *         
005800*        running in a batch environment.                        *         
005900*        For online, TCB-USER-CC-N is passed back to FPS.       *         
006000*                                                               *         
006100*   Activities Issued :                                         *         
006200*        1918 - Invoke T58011 to rebyuld the PCD 2015 item.     *         
006300*                                                               *         
006400*   Exception Conditions :                                      *         
006500*        For batch, non-zero TCB-USER-CC-N values are passed    *         
006600*        to P49135.                                             *         
006700*                                                               *         
006800*   Implementation Notes :                                      *         
006900*        None.                                                  *         
007000*                                                               *         
007100*****************************************************************         
007200 ENVIRONMENT DIVISION.                                                    
007300 CONFIGURATION SECTION.                                                   
007400 SOURCE-COMPUTER.    IBM-370.                                             
007500 OBJECT-COMPUTER.    IBM-370.                                             
007600 INPUT-OUTPUT SECTION.                                                    
007700 FILE-CONTROL.                                                            
007800 I-O-CONTROL.                                                             
007900 DATA DIVISION.                                                           
008000 FILE SECTION.                                                            
008100/                                                                         
008200 WORKING-STORAGE SECTION.                                                 
008300*                                                                         
008400 01  CC-CHANGE-ID.                                                        
008500     05  CC-CHANGE-ID-BASE            PIC X(9)  VALUE 'UMB504'.   C0114518
008600     05  FILLER                       PIC X(9)  VALUE 'C0111101'.         
008601     05  FILLER                       PIC X(9)  VALUE 'C0112069'. C0112069
008700*                                                                         
008800 01  ACTIVITIES-ISSUED  BINARY.                                           
008900     05  CF-NEW-HOLIDAY-TABLE         PIC 9(8)  VALUE 1916.               
009000*                                                                         
009100 01  CONDITION-CODES  BINARY.                                             
009200*    Invalid starting year (or is higher then ending year)                
009300     05  COND-CODE-58210              PIC 9(4)  VALUE 58210.              
009400*    Invalid ending year                                                  
009500     05  COND-CODE-58211              PIC 9(4)  VALUE 58211.              
009600/                                                                         
009700 LOCAL-STORAGE SECTION.                                                   
009800 01  T58021-WORK-AREA.                                                    
009900     05  W021-COUNT-DOWN              PIC 9(9) BINARY.                    
010000     05  W021-SAVED-CO-ID             PIC 9(4) BINARY.                    
010100     05  W021-CURRENT-YEAR            PIC 9(5) COMP-3.                    
010200     05  W021-CENTURY                 PIC 9(5) COMP-3.                    
010300     05  W021-YY                      PIC 9(5) COMP-3.                    
010400/                                                                         
010500 LINKAGE SECTION.                                                         
010600 COPY P49000D. *> TRANSACTION-CONTROL-BLOCK                               
010700/                                                                         
010800*****************************************************************         
010900*    Batch parameters                                  DG 2021  *         
011000*****************************************************************         
011100 01  T58021-BATCH-PARAMETERS.                                             
011200     05  T021-ACTION                  PIC XX.                             
011300     05  T021-RESULT                  PIC XX.                             
011400     05  T021-BRANCH-ID               PIC 9(5) COMP-3.                    
011500     05  T021-START-YEAR              PIC 9(5) COMP-3.                    
011600     05  T021-END-YEAR                PIC 9(5) COMP-3.                    
011700     05  T021-CHECKPOINT-INTERVAL     PIC 9(9) BINARY.                    
011800/                                                                         
011900 COPY U48030D. *> CDMF-ITEM-MAINT-SCREEN-DG                               
012000/                                                                         
012100 COPY T58015D. *> DCB-HOLIDAY-TABLE                                       
012200/                                                                         
012300 PROCEDURE DIVISION USING TRANSACTION-CONTROL-BLOCK                       
012400                          T58021-BATCH-PARAMETERS                         
012500                          CDMF-ITEM-MAINT-SCREEN-DG                       
012600                          DCB-HOLIDAY-TABLE.                              
012700     SKIP3                                                                
012800 AA000-MAINLINE SECTION.                                                  
012900     MOVE ZERO           TO  TCB-USER-CC-N                                
013000                             TCB-USER-CC-APP-N.                           
013100     MOVE TCB-CO-ID-N    TO  W021-SAVED-CO-ID.                            
013200*                                                                         
013300     EVALUATE TRUE                                                        
013400     WHEN NOT TCB-BTCH                                                    
013500         PERFORM BA000-ONLINE-SETUP                                       
013600     WHEN T021-CHECKPOINT-INTERVAL IS ZERO                                
013700         MOVE 900 TO T021-CHECKPOINT-INTERVAL                             
013800     END-EVALUATE.                                                        
013900*                                                                         
014000     PERFORM BB000-VALIATE-DATE-RANGE.                                    
014100     PERFORM BC000-REBUILD-HOLIDAY-TABLES.                                
014200*                                                                         
014300     MOVE W021-SAVED-CO-ID TO TCB-CO-ID-N.                                
014400     GO TO ZZ000-END-OF-PROCESSING.                                       
014500/                                                                         
014600 COPY U48000P. *> CA000-CALL-PEM SECTION.                                 
014700/                                                                         
014800******************************************************************        
014900*    Setup online input to emulate batch invocation parameters   *        
015000******************************************************************        
015100 BA000-ONLINE-SETUP SECTION.                                              
015200*                                                                         
015300     MOVE U030-COID-N      TO TCB-CO-ID-N.                                
015400     MOVE DCB-HT-BRANCH-ID TO T021-BRANCH-ID.                             
015500     MOVE 900              TO T021-CHECKPOINT-INTERVAL.                   
015600*                                                                         
015700*    Reduce Hogan formatted date to a 4-digit year                        
015800     COMPUTE T021-START-YEAR = 1900 + U030-EFF-DATE / 10000.              
015900*                                                                         
016000     IF T021-START-YEAR GREATER THAN 2700 AND                             
016100        T021-START-YEAR LESS    THAN 2800                                 
016200         MOVE 2799 TO T021-END-YEAR                                       
016300     ELSE                                                                 
016400         COMPUTE T021-END-YEAR = T021-START-YEAR + 99                     
016500     END-IF.                                                              
016600*                                                                         
016700 BA999-EXIT.                                                              
016800     EXIT.                                                                
016900/                                                                         
017000******************************************************************        
017100*    Validate start and end date values                          *        
017200******************************************************************        
017300 BB000-VALIATE-DATE-RANGE SECTION.                                        
017400*                                                                         
017500     EVALUATE TRUE                                                        
017600     WHEN T021-START-YEAR LESS THAN    1900                               
017700     WHEN T021-START-YEAR GREATER THAN 2799                               
017800         MOVE 48               TO  TCB-USER-CC-APP-N                      
017900         MOVE COND-CODE-58210  TO  TCB-USER-CC-N                          
018000                                                                          
018100     WHEN T021-END-YEAR LESS THAN    1900                                 
018200     WHEN T021-END-YEAR GREATER THAN 2799                                 
018300     WHEN T021-START-YEAR GREATER THAN T021-END-YEAR                      
018400         MOVE 48               TO  TCB-USER-CC-APP-N                      
018500         MOVE COND-CODE-58211  TO  TCB-USER-CC-N                          
018600     END-EVALUATE.                                                        
018700*                                                                         
018800     IF TCB-BTCH AND TCB-USER-CC-N IS NOT ZERO                            
018900         SET TCB-ACT-USERCC-EXCEPT TO TRUE                                
019000         PERFORM CA000-CALL-PEM                                           
019100     END-IF.                                                              
019200*                                                                         
019300 BB999-EXIT.                                                              
019400     EXIT.                                                                
019500/                                                                         
019600******************************************************************        
019700*    Invoke T58011 for each year in date range                   *        
019800******************************************************************        
019900 BC000-REBUILD-HOLIDAY-TABLES SECTION.                                    
020000*                                                                         
020100     MOVE T021-CHECKPOINT-INTERVAL TO W021-COUNT-DOWN.                    
020200*                                                                         
020300     PERFORM VARYING W021-CURRENT-YEAR FROM T021-START-YEAR BY 1          
020400               UNTIL W021-CURRENT-YEAR GREATER THAN T021-END-YEAR         
020500                  OR TCB-USER-CC-N IS NOT ZERO                            
020600         MOVE TCB-CO-ID-N TO U030-COID-N                                  
020700         MOVE T021-BRANCH-ID TO DCB-HT-BRANCH-ID                          
020800                                                                          
020900         DIVIDE W021-CURRENT-YEAR BY 100                                  
021000                GIVING    W021-CENTURY                                    
021100                REMAINDER W021-YY                                         
021200                                                                          
021300         COMPUTE U030-EFF-DATE = (W021-CENTURY - 19) * 1000000            
021400                               + W021-YY * 10000                          
021500                               + 0101                                     
021600                                                                          
021700         MOVE CF-NEW-HOLIDAY-TABLE TO TCB-LONG-ACTIVITY-N                 
021800         PERFORM CA000-CALL-PEM                                           
021900                                                                          
022000         IF TCB-USER-CC-N IS ZERO                                         
022100             SUBTRACT 1 FROM W021-COUNT-DOWN                              
022200             IF W021-COUNT-DOWN IS ZERO                                   
022300                 SET TCB-ACT-CHECKPOINT TO TRUE                           
022400                 PERFORM CA000-CALL-PEM                                   
022500                 MOVE T021-CHECKPOINT-INTERVAL TO W021-COUNT-DOWN         
022600             END-IF                                                       
022700         END-IF                                                           
022800     END-PERFORM.                                                         
022900*                                                                         
023000     IF TCB-BTCH AND TCB-USER-CC-N IS NOT ZERO                            
023100         SET TCB-ACT-USERCC-EXCEPT TO TRUE                                
023200         PERFORM CA000-CALL-PEM                                           
023300     END-IF.                                                              
023400*                                                                         
023500 BC999-EXIT.                                                              
023600     EXIT.                                                                
023700/                                                                         
023800 COPY U48001P. *> ZZ000-END-OF-PROCESSING SECTION.                        
023900 END PROGRAM T58021.                                                      
