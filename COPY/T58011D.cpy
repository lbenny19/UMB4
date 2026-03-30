000100*--* START OF T58011E *----* DTS REQUESTS HISTORY TABLE *-------* 00000100
000200*                                                                 00000200
000300* DATA GROUP - 2010                                       *       00000300
000400*                                                         *       00000400
000500* THIS DG CONTAINS A TABLE OF THE LAST 100 CONVERSIONS,   *       00000500
000600* BUMP REQUESTS, AND DIFFERENCE REQUESTS.                 *       00000600
000700*                                                         *       00000700
000800***************************************************************** 00000800
000900*                                                                 00000900
001000 01 W58011-REQUEST-TABLE.                                         00001000
001100   05 W58011-ACTION-2010 PIC 9(4) comp.                           00001100
001200   05 W58011-RESULT-2010 PIC 9(4) comp.                           00001200
001300   05 W58011-CONV-TABLE-INDEX.                                    00001300
001400      10 filler               pic 9(9) comp.                      00001400
001500   05 W58011-DIFF-TABLE-INDEX.                                    00001500
001600      10 filler               pic 9(9) comp.                      00001600
001700   05 W58011-BUMP-TABLE-INDEX.                                    00001700
001800      10 filler               pic 9(9) comp.                      00001800
001900***************************************************************** 00001900
002000* P49020B ONLY TABLES                                     *       00002000
002100* THIS IS THE TABLE FOR CONVERSION ACTIONS. W050-REQ1 DEFINES     00002100
002200* THE ACTION CODES THAT ARE INCLUDED IN THIS TABLE.               00002200
002300* W050-INDX1 IS ASSOCIATED WITH THIS TABLE.               *       00002300
002400***************************************************************** 00002400
002500   05 P200-TABLE-CONTENTS-CONV.                                   00002500
002600      10 filler                PIC x(60) OCCURS 200 TIMES.        00002600
002700*                                                                 00002700
002800***************************************************************** 00002800
002900*                                                         *       00002900
003000* THIS IS THE TABLE FOR BUMP ACTIONS. W050-REQ2 DEFINES           00003000
003100* THE ACTION CODES THAT ARE INCLUDED IN THIS TABLE.               00003100
003200* W050-INDX2 IS ASSOCIATED WITH THIS TABLE.               *       00003200
003300*                                                         *       00003300
003400***************************************************************** 00003400
003500   05 P200-TABLE-CONTENTS-BUMP.                                   00003500
003600      10 filler                PIC x(60) OCCURS 200 TIMES.        00003600
003700***************************************************************** 00003700
003800*                                                         *       00003800
003900* DCB-ACTION-ALL-OTHERS                                   *       00003900
004000* THIS IS THE TABLE FOR DIFF ACTIONS. W050-REQ3 DEFINES           00004000
004100* THE ACTION CODES THAT ARE INCLUDED IN THIS TABLE.               00004100
004200* W050-INDX3 IS ASSOCIATED WITH THIS TABLE.               *       00004200
004300*                                                         *       00004300
004400***************************************************************** 00004400
004500   05 P200-TABLE-CONTENTS-DIFF.                                   00004500
004600      10 filler                PIC x(60) OCCURS 200 TIMES.        00004600
004700*                                                          *      00004700
004800***************************************************************** 00004800
004900*                                                         *       00004900
005000* COMPANY TABLE                                           *       00005000
005100* OCCURS 200 TIMES INDEXED BY           W58011-CO-IDX             00005100
005200***************************************************************** 00005200
005300   05 W58011-CO-TABLE PIC 9(3) OCCURS 200 TIMES.                  00005300
005400***************************************************************** 00005400
005500** END OF T58011D ************************************************00005500
