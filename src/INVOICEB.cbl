       IDENTIFICATION DIVISION.
       PROGRAM-ID. INVOICEB.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT INFILE ASSIGN TO 'data/invoices.dat'
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT OUTFILE ASSIGN TO 'data/invoices.out'
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD  INFILE.
       COPY 'copybooks/INVOICE-REC.cpy'.

       FD  OUTFILE.
       COPY 'copybooks/OUT-REC.cpy'.

       WORKING-STORAGE SECTION.
       01  WS-EOF                   PIC X VALUE 'N'.
       01  WS-INVOICE-COUNT         PIC 9(5) VALUE 0.
       01  WS-PAID-COUNT            PIC 9(5) VALUE 0.
       01  WS-UNPAID-COUNT          PIC 9(5) VALUE 0.

       01  WS-TAX-RATE              PIC 9V999 VALUE 0.
       01  WS-TAX-AMOUNT            PIC 9(7)V99 VALUE 0.
       01  WS-GROSS-AMOUNT          PIC 9(7)V99 VALUE 0.
       01  WS-TOTAL-GROSS           PIC 9(9)V99 VALUE 0.

       PROCEDURE DIVISION.
       MAIN-PARA.
           OPEN INPUT INFILE
                OUTPUT OUTFILE.

           PERFORM UNTIL WS-EOF = 'Y'
               READ INFILE
                   AT END
                       MOVE 'Y' TO WS-EOF
                   NOT AT END
                       PERFORM PROCESS-RECORD
               END-READ
           END-PERFORM.

           CLOSE INFILE OUTFILE.

           DISPLAY 'BATCH COMPLETE'.
           DISPLAY 'INVOICES PROCESSED: ' WS-INVOICE-COUNT.
           DISPLAY 'PAID INVOICES:      ' WS-PAID-COUNT.
           DISPLAY 'UNPAID INVOICES:    ' WS-UNPAID-COUNT.
           DISPLAY 'TOTAL GROSS AMOUNT: ' WS-TOTAL-GROSS.

           STOP RUN.

       PROCESS-RECORD.
           ADD 1 TO WS-INVOICE-COUNT.

           EVALUATE IR-TAX-CODE
               WHEN 'A'
                   MOVE 0.150 TO WS-TAX-RATE
               WHEN 'B'
                   MOVE 0.100 TO WS-TAX-RATE
               WHEN OTHER
                   MOVE 0.000 TO WS-TAX-RATE
           END-EVALUATE.

           COMPUTE WS-TAX-AMOUNT = IR-AMOUNT * WS-TAX-RATE.
           COMPUTE WS-GROSS-AMOUNT = IR-AMOUNT + WS-TAX-AMOUNT.

           MOVE IR-CUSTOMER-ID TO OR-CUSTOMER-ID.
           MOVE IR-INVOICE-ID  TO OR-INVOICE-ID.
           MOVE IR-AMOUNT      TO OR-NET-AMOUNT.
           MOVE WS-TAX-AMOUNT  TO OR-TAX-AMOUNT.
           MOVE WS-GROSS-AMOUNT TO OR-GROSS-AMOUNT.

           IF IR-PAID-FLAG = 'Y'
               MOVE 'PAID' TO OR-STATUS
               ADD 1 TO WS-PAID-COUNT
           ELSE
               MOVE 'UNPAID' TO OR-STATUS
               ADD 1 TO WS-UNPAID-COUNT
           END-IF.

           ADD WS-GROSS-AMOUNT TO WS-TOTAL-GROSS.
           WRITE OUT-RECORD.
