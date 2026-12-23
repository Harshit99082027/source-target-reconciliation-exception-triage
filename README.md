# Source-to-Target Reconciliation and Exception Triage

SQL reconciliation of simulated account balances between source and target systems, classifying breaks for exception triage and remediation.

**Data:** labelled simulated data generated in `analysis.py` (seed 42); no real company or client data.

## Method
Generated 15,000 simulated source balances and a target copy with seeded value breaks, missing records and extra records. Ran a full outer reconciliation in SQLite SQL (see `queries.sql`), classified break types and applied a materiality threshold to prioritise investigation.

## Findings
- Matched 95.42% of reconciled records; 692 breaks need triage.
- Break mix: Missing in source 95, Missing in target 180, Value break 417.
- Only 274 breaks exceed Rs 50,000 materiality, so review can start with a short high-value queue instead of every break.

## Limitations
Simulated balances and a single materiality cut; real triage needs ageing, owner, root-cause codes and sign-off workflow.

## How to run
```bash
pip install pandas numpy scipy
python3 analysis.py
```
Outputs are written to `outputs/` and source extracts to `data/`.

## Action and impact
Finding: 692 breaks, but only 274 above Rs 50,000 carry 97.7% of Rs 12.79 crore absolute exposure. Action: tolerance auto-clear for small value breaks, owner queue only for material breaks, missing-record reload first. Impact: manual queue shrinks 60.4% (418 breaks) while Rs 12.49 crore stays under owner review. Simulated data.
