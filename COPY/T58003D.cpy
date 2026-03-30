000100*--* START OF T58003D *----* DCB HOLIDAY INDEX *----------------*         
000200*                                                               *         
000300*    DATA GROUP - 2002                                          *         
000400*                                                               *         
000500*****************************************************************         
000600*                                                                         
000700 01  DCB-HOLIDAY-INDEX.                                                   
000800     05  DCB-HI-ACTION          PIC XX.                                   
000900     05  DCB-HI-RESULT          PIC XX.                           T5800300
001000     05  DCB-HI-KEY             PIC X(11).                                
001100     05  DCB-HI-ARG.                                                      
001200         10  DCB-HI-BRANCH-ID   PIC 9(5) COMP-3.                          
001300         10  DCB-HI-MO          PIC 9(2).                         T5800301
001400     05  DCB-HI-FIRST           PIC 9(2).                         T5800302
001500     05  DCB-HI-LAST            PIC 9(2).                         T5800303
001600     05  DCB-HI-ACTIVE          PIC X.                            T5800304
001700*                                                               *         
001800*----* END OF T58003D *-----------------------------------------*         
