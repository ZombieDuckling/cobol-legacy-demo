# COBOL Legacy Demo

A small COBOL-style batch processing project that demonstrates common legacy mainframe patterns:

- **Sequential file input/output**
- **Copybooks** for shared record definitions
- **Batch job flow** with a sample **JCL** script
- **Business-rule style processing** (invoice totals + status tagging)
- **Audit/report output**

## Project Structure

- `src/INVOICEB.cbl` — Main COBOL batch program
- `copybooks/INVOICE-REC.cpy` — Input record layout
- `copybooks/OUT-REC.cpy` — Output record layout
- `data/invoices.dat` — Sample fixed-width input data
- `jcl/INVOICEB.jcl` — Sample JCL job for z/OS-style execution
- `docs/legacy-notes.md` — Notes on legacy design patterns

## What this simulates

A nightly batch that:

1. Reads invoice records from an input file
2. Applies tax and payment-status rules
3. Writes a transformed output file for downstream systems
4. Produces summary totals for operations reporting

## Input Record (fixed-width)

From `INVOICE-REC.cpy`:

- Customer ID (10)
- Invoice ID (10)
- Amount (9v99 implied, stored as numeric)
- Tax Code (1)
- Paid Flag (1)

## Running in a real environment

This repo is demo-first and does not include a local COBOL runtime.
In a real setup, compile with Enterprise COBOL or GnuCOBOL and run via batch/JCL.
