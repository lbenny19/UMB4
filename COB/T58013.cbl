000100 IDENTIFICATION DIVISION.                                                 
000200 PROGRAM-ID. T58013.                                                      
000300*CRT*************************************************************         
000400*CRV*      UMB  VERSION 5  RELEASE 0  CST 4  MLU 0              *         
000500*CRT*************************************************************         
000600*CRY*     COPYRIGHT (C) 2023 COMPUTER SCIENCES CORPORATION      *         
000700*CRT*     ALL RIGHTS RESERVED.                                  *         
000800*CRT*************************************************************         
000900*CRK* UMB5.0.4.0                                                          
001000*****************************************************************         
001100*                                                               *         
001200*    Title :                                                    *         
001300*           Post deblock exit for Format 2015                   *         
001400*                                                                         
001500*   Module Identifiers :                                        *         
001600*        Source Name         - T58013                           *         
001700*        Link Name           - T58013                           *         
001800*        PEM Program ID      - 1613                             *         
001900*        PEM Link Activities - 1932                             *         
002000*        Program Type        - Post Deblock Exit                *         
002100*        Owner Application   - DTS                              *         
002200*                                                               *         
002300*   Function :                                                  *         
002400*        Validate Holiday Table Entries for Holiday Table       *         
002500*                                                               *         
002600*   Called by :                                                 *         
002700*        Post Deblock Exit for Format 2015                      *         
002800*                                                               *         
002900*   Activities Issued :                                         *         
003000*          1900 - Date Services                                 *         
003100*         48000 - CDMF API                                      *         
003200*****************************************************************
      * N COMMIT         
003300 EJECT                                                                    
003400 ENVIRONMENT DIVISION.                                                    
003500 CONFIGURATION SECTION.                                                   
003600 SOURCE-COMPUTER.   Ibm-Zarchitecture.                                    
003700 OBJECT-COMPUTER.   Ibm-Zarchitecture.                                    
003800 DATA DIVISION.                                                           
003900 WORKING-STORAGE SECTION.                                                 
004000*                                                                         
004100 01  CC-CHANGE-ID.                                                        
004200     05  CC-CHANGE-ID-BASE            PIC X(9)  VALUE 'UMB504'.           
004300*- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - *        
004400 01  CONDITION-CODES.                                                     
004500*       Duplicate Row  in Holiday Table                                   
004600     05  COND-CODE-58013              PIC 9(4) BINARY VALUE 58013.        
004700*                                                                         
004800 COPY T58007D.        *> DTS ACTION CODES                                 
004900 EJECT                                                                    
005000 COPY T58008D.        *> DTS RESULT CODES                                 
005100 EJECT                                                                    
005200 COPY P49021D.        *> PEMSCCBA (ENVIRONMENTAL)                         
005300 EJECT               
      *                                                     
005400 LOCAL-STORAGE SECTION.                                                   
005500 01  MODULE-WORK-AREA.                                                    
005600     05  Cc-Action-Save               PIC  X(6).                          
005700         88 This-is-An-Add-or-Chg              VALUE 'ADD   '             
005800                                                     'CHG   '.            
005900*                                                                         
006000     05  CC-FPS-Message.                                                  
006100         10  Ls-Err-Month             PIC  9(2).                          
006200         10  FILLER                   PIC  X        VALUE '/'.            
006300         10  Ls-Err-Day               PIC  9(2).                          
006400         10  CC-Dupl-Mesg             PIC  X(15)    VALUE                 
006500                                            " exists on Scr ".            
006600         10  Ls-Screen                PIC  9.                             
006700*                                                                         
006800     05  Ls-Tbl-Entries               PIC  9(4)   BINARY.                 
006900     05  Ls-Numeric-Date              PIC  9(7).                          
007000     05  Ls-Dup-Row-1                 PIC  99.                            
007100     05  Ls-Dup-Row-2                 PIC  99.                            
007200     05  Ls-Cyy                       PIC  9(3).                          
007300     EJECT                                                                
007400 LINKAGE SECTION.                                                         
007500 COPY P49000D.              *> PEM User Transaction Control Block         
007600 EJECT                                                                    
007700 COPY I53589D.              *> FPS Common Communications DG               
007800 EJECT                                                                    
007900 COPY T58015D.              *> DCB-HOLIDAY-TABLE                          
008000 EJECT                                                                    
008100 COPY U48030D.              *> CDMF Generalized Item Maint Scr DG         
008200 EJECT                                                                    
008300 COPY T58001D.              *> Date Control Block                         
008400 EJECT                                                                    
008500 COPY U48305D.              *> UMB DYNAMIC ATTRIBUTE MODIFICATIONS        
008600 EJECT                                                                    
008700*****************************************************************         
008800*    S  T  A  R  T     o  f     P  R  O  G  R  A  M             *         
008900*****************************************************************         
009000 PROCEDURE DIVISION  USING   TRANSACTION-CONTROL-BLOCK                    
009100                             W-FPS-COMM-DATA-GROUP                        
009200                             DATE-CONTROL-BLOCK                           
009300                             DCB-HOLIDAY-TABLE                            
009400                             CDMF-ITEM-MAINT-SCREEN-DG                    
009500                             U305-DYNAMIC-ATTRIBUTE-MOD                   
009600                             .                                            
009700*****************************************************************         
009800*    M  A  I  N  L  I  N  E                                     *         
009900*****************************************************************         
010000 AA000-MAINLINE                  SECTION.                                 
010100*                                                                         
010200     MOVE LOW-VALUES                 TO U305-DYNAMIC-ATTRIBUTE-MOD        
010300*                                                                         
010400     IF  PEM-MONOCASE-ENU-ENABLED                                         
010500         MOVE FUNCTION UPPER-CASE (CC-Dupl-Mesg)                          
010600                                      TO CC-Dupl-Mesg                     
010700     END-IF.                                                              
010800                                                                          
010900     MOVE U030-ACTION-SAVE            TO Cc-Action-Save                   
011000     IF NOT This-is-An-Add-or-Chg                                         
011100        GO TO ZZ000-END-OF-PROCESSING                                     
011200     END-IF.                                                              
011300*---------------------------------------------------------------*         
011400*          Find the Year of Holiday Table                       *         
011500*---------------------------------------------------------------*         
011600     MOVE CDMF-EFF-DATE-FOUND         TO DCB-DATE-IN                      
011700     MOVE DCB-AC-GREG-TO-NUM-DSP      TO DCB-ACTION                       
011800     SET  TCB-ACT-DATE-SERVICES       TO TRUE                             
011900     PERFORM CA000-CALL-PEM                                               
012000*                                                                         
012100     MOVE DCB-DISPLAY(1:3)            TO Ls-Cyy                           
012200*                                                                         
012300     COMPUTE Ls-Tbl-Entries  =  LENGTH OF DCB-HT-TABLE-AREA               
012400                              / LENGTH OF DCB-HT-HOLIDAY-TABLE            
012500*                                                                         
012600*---------------------------------------------------------------*         
012700*---    Validate all the Entries                                *         
012800*---------------------------------------------------------------*         
012900     PERFORM VARYING DCB-HT-INDX1 FROM 1 BY 1                             
013000       UNTIL DCB-HT-INDX1 IS GREATER THAN Ls-Tbl-Entries                  
013100          OR DCB-HT-HOLIDAY-TABLE(DCB-HT-INDX1) EQUAL SPACES              
013200*                                                                         
013300          PERFORM BD000-NORMALIZE-DATE                                    
013400*                                                                         
013500          EVALUATE TRUE                                                   
013600*-------  Month and Day Equal Spaces , Clear that Entry                   
013700             WHEN DCB-HT-MO-X (DCB-HT-INDX1)  EQUAL SPACES                
013800              AND DCB-HT-DAY-X(DCB-HT-INDX1)  EQUAL SPACES                
013900                  MOVE SPACES          TO                                 
014000                          DCB-HT-HOLIDAY-TABLE(DCB-HT-INDX1)              
014100*-------  Month and Day Equal Zeroes , Clear that Entry                   
014200             WHEN DCB-HT-MO (DCB-HT-INDX1)  EQUAL ZEROES                  
014300              AND DCB-HT-DAY(DCB-HT-INDX1)  EQUAL ZEROES                  
014400                  MOVE SPACES          TO                                 
014500                          DCB-HT-HOLIDAY-TABLE(DCB-HT-INDX1)              
014600*-------  Check for ?? from previous Error in Month                       
014700             WHEN DCB-HT-MO (DCB-HT-INDX1)  EQUAL "??"                    
014800                  MOVE HIGH-VALUES  TO DCB-HT-MO-X(DCB-HT-INDX1)          
014900                  MOVE DCB-RS-INVALID-GREG-MONTH                          
015000                                      TO TCB-USER-CC                      
015100                  GO TO ZZ000-END-OF-PROCESSING                           
015200*-------  Check for ?? from previous Error in Day                         
015300             WHEN DCB-HT-DAY(DCB-HT-INDX1)  EQUAL "??"                    
015400                  MOVE HIGH-VALUES  TO DCB-HT-DAY-X(DCB-HT-INDX1)         
015500                  MOVE DCB-RS-INVALID-GREG-DAY                            
015600                                      TO TCB-USER-CC                      
015700                  GO TO ZZ000-END-OF-PROCESSING                           
015800*-------  Call Date Services to validate the holiday table Entries        
015900             WHEN OTHER                                                   
016000                  PERFORM BB000-VALIDATE-DATE                             
016100         END-EVALUATE                                                     
016200     END-PERFORM                                                          
016300*---------------------------------------------------------------*         
016400*---    Check for Duplicate row in Holiday Table                *         
016500*---------------------------------------------------------------*         
016600     INITIALIZE  Ls-Dup-Row-2                                             
016700     PERFORM VARYING DCB-HT-INDX1 FROM 1 BY 1                             
016800       UNTIL DCB-HT-INDX1 IS GREATER THAN Ls-Tbl-Entries                  
016900          OR DCB-HT-HOLIDAY-TABLE(DCB-HT-INDX1) EQUAL SPACES              
017000          ADD 1                       To Ls-Dup-Row-2                     
017100*                                                                         
017200          PERFORM BC000-CHECK-DUPLICATE-ROW                               
017300     END-PERFORM.                                                         
017400*                                                                         
017500     GO TO ZZ000-END-OF-PROCESSING                                        
017600     .                                                                    
017700 BB000-VALIDATE-DATE                  SECTION.                            
017800*****************************************************************         
017900*    Validate Date through DTS                                  *         
018000*****************************************************************         
018100     MOVE SPACES                      TO DCB-DISPLAY(1:8)                 
018200     MOVE Ls-Cyy                      TO DCB-DISPLAY(1:3)                 
018300     MOVE DCB-HT-MO-X(DCB-HT-INDX1)   TO DCB-DISPLAY(4:2)                 
018400     MOVE DCB-HT-DAY-X(DCB-HT-INDX1)  TO DCB-DISPLAY(6:2)                 
018500*                                                                         
018600     MOVE DCB-DISPLAY(1:7)            TO Ls-Numeric-Date                  
018700     MOVE Ls-Numeric-Date             TO DCB-DATE-IN                      
018800*                                                                         
018900     MOVE DCB-AC-GREG-TO-ALPHA-DSP    TO DCB-ACTION                       
019000     SET  TCB-ACT-DATE-SERVICES       TO TRUE                             
019100*                                                                         
019200     PERFORM CA000-CALL-PEM                                               
019300**                                                                        
019400     EVALUATE DCB-RESULT                                                  
019500         WHEN DCB-RS-OK                                                   
019600              CONTINUE                                                    
019700         WHEN DCB-RS-INVALID-GREG-MONTH                                   
019800              MOVE HIGH-VALUES        TO DCB-HT-MO-X(DCB-HT-INDX1)        
019900              MOVE DCB-RS-INVALID-GREG-MONTH                              
020000                                      TO TCB-USER-CC                      
020100              GO TO ZZ000-END-OF-PROCESSING                               
020200         WHEN DCB-RS-INVALID-GREG-DAY                                     
020300              MOVE HIGH-VALUES        TO                                  
020400                                      DCB-HT-DAY-X(DCB-HT-INDX1)          
020500              MOVE DCB-RS-INVALID-GREG-DAY                                
020600                                      TO TCB-USER-CC                      
020700              GO TO ZZ000-END-OF-PROCESSING                               
020800     END-EVALUATE                                                         
020900*                                                                         
021000     MOVE DCB-DISPLAY(1:3)            TO                                  
021100                                 DCB-HT-MO-ABBREV(DCB-HT-INDX1)           
021200*---------------------------------------------------------------*         
021300*---    Check Date Services again to get DOW                    *         
021400*---------------------------------------------------------------*         
021500     MOVE DCB-AC-DSC-WEEK-DAY         TO DCB-ACTION                       
021600     SET  TCB-ACT-DATE-SERVICES       TO TRUE                             
021700     PERFORM CA000-CALL-PEM                                               
021800*                                                                         
021900     MOVE DCB-DAY-OF-WEEK             TO                                  
022000                             DCB-HT-DAY-OF-WEEK(DCB-HT-INDX1)             
022100     MOVE DCB-DAY-OF-WEEK-SHORT       TO                                  
022200                             DCB-HT-DAY-ABBREV(DCB-HT-INDX1)              
022300     .                                                                    
022400     EJECT                                                                
022500 BC000-CHECK-DUPLICATE-ROW            SECTION.                            
022600*****************************************************************         
022700*    Check for duplicate row in Holiday Table                   *         
022800*****************************************************************         
022900     MOVE ZERO                        TO Ls-Dup-Row-1                     
023000     PERFORM VARYING DCB-HT-INDX2 FROM 1 BY 1                             
023100       UNTIL DCB-HT-INDX2 IS GREATER THAN Ls-Tbl-Entries                  
023200          OR DCB-HT-INDX2 EQUAL DCB-HT-INDX1                              
023300          ADD 1                       TO Ls-Dup-Row-1                     
023400          IF  DCB-HT-MO-X(DCB-HT-INDX2) EQUAL                             
023500                                       DCB-HT-MO-X(DCB-HT-INDX1)          
023600          AND DCB-HT-DAY-X(DCB-HT-INDX2) EQUAL                            
023700                                       DCB-HT-DAY-X(DCB-HT-INDX1)         
023800              MOVE ALL "*"            TO                                  
023900                                DCB-HT-MO-ABBREV(DCB-HT-INDX1)            
024000                                DCB-HT-DAY-OF-WEEK-X(DCB-HT-INDX1)        
024100                                DCB-HT-DAY-ABBREV(DCB-HT-INDX1)           
024200              MOVE Cond-Code-58013    TO TCB-USER-CC-N                    
024300              MOVE DCB-HT-MO(DCB-HT-INDX1)                                
024400                                      TO Ls-Err-Month                     
024500              MOVE DCB-HT-DAY(DCB-HT-INDX1)                               
024600                                      TO Ls-Err-Day                       
024700              IF Ls-Dup-Row-2  LESS THAN 33                               
024800                 MOVE 1               TO Ls-Screen                        
024900              ELSE                                                        
025000                 IF Ls-Dup-Row-2  LESS THAN 65                            
025100                    MOVE 2            TO Ls-Screen                        
025200                 ELSE                                                     
025300                    MOVE 3            TO Ls-Screen                        
025400                 END-IF                                                   
025500              END-IF                                                      
025600              SET U305-HR-BLINK(Ls-Dup-Row-2)                             
025700                                      TO TRUE                             
025800              MOVE Cc-FPS-Message     TO W-FPS-COMM-MSG                   
025900              GO TO ZZ000-END-OF-PROCESSING                               
026000          END-IF                                                          
026100     END-PERFORM                                                          
026200     .                                                                    
026300     EJECT                                                                
026400 BD000-NORMALIZE-DATE                 SECTION.                            
026500*****************************************************************         
026600*    Remove un-necessary spaces from Day and Month Columns      *         
026700*****************************************************************         
026800     IF  DCB-HT-MO-X(DCB-HT-INDX1)(1:1) EQUAL SPACES                      
026900     AND DCB-HT-MO-X(DCB-HT-INDX1)(2:1) IS NUMERIC                        
027000         MOVE '0'                     TO                                  
027100                                DCB-HT-MO-X(DCB-HT-INDX1)(1:1)            
027200     ELSE                                                                 
027300         IF  DCB-HT-MO-X(DCB-HT-INDX1)(1:1) IS NUMERIC                    
027400         AND DCB-HT-MO-X(DCB-HT-INDX1)(2:1) EQUAL SPACES                  
027500             MOVE DCB-HT-MO-X(DCB-HT-INDX1)(1:1)                          
027600                                      TO                                  
027700                                DCB-HT-MO-X(DCB-HT-INDX1)(2:1)            
027800             MOVE '0'                 TO                                  
027900                                DCB-HT-MO-X(DCB-HT-INDX1)(1:1)            
028000         END-IF                                                           
028100     END-IF.                                                              
028200*                                                                         
028300     IF  DCB-HT-DAY-X(DCB-HT-INDX1)(1:1) EQUAL SPACES                     
028400     AND DCB-HT-DAY-X(DCB-HT-INDX1)(2:1) IS NUMERIC                       
028500         MOVE '0'                     TO                                  
028600                              DCB-HT-DAY-X(DCB-HT-INDX1)(1:1)             
028700     ELSE                                                                 
028800         IF  DCB-HT-DAY-X(DCB-HT-INDX1)(1:1) IS NUMERIC                   
028900         AND DCB-HT-DAY-X(DCB-HT-INDX1)(2:1) EQUAL SPACES                 
029000             MOVE DCB-HT-DAY-X(DCB-HT-INDX1)(1:1)                         
029100                                      TO                                  
029200                                DCB-HT-DAY-X(DCB-HT-INDX1)(2:1)           
029300             MOVE '0'                 TO                                  
029400                                DCB-HT-DAY-X(DCB-HT-INDX1)(1:1)           
029500         END-IF                                                           
029600     END-IF                                                               
029700     .                                                                    
029800     EJECT                                                                
029900 COPY U48000P.   *> CA000-CALL-PEM                                        
030000 EJECT                                                                    
030100 COPY U48001P.   *> ZZ000-END-OF-PROCESSING                               
030200 EJECT                                                                    
030300 END PROGRAM T58013.                                                      
