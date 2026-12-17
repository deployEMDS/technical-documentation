# Sanitized contract-negotiation log summary

## Classification

Score input for the sharing-agreement logging test. Negotiation IDs, participant DIDs, hostnames, timestamps, and raw log content are omitted.

## Consumer-side sequence

The consumer connector recorded the negotiation lifecycle through the following standardized process states and DSP events:

1. `INITIAL`
2. `REQUESTING`
3. outbound contract request
4. `REQUESTED`
5. incoming DSP `ContractAgreementMessage`
6. `AGREED`
7. `VERIFYING`
8. outbound verification
9. `VERIFIED`
10. incoming DSP `ContractNegotiationEventMessage`
11. `FINALIZED`

## Provider-side sequence

The provider connector recorded the matching negotiation lifecycle:

1. `REQUESTED`
2. incoming DSP `ContractRequestMessage`
3. `AGREEING`
4. outbound agreement
5. `AGREED`
6. incoming DSP `ContractAgreementVerificationMessage`
7. `VERIFIED`
8. `FINALIZING`
9. outbound finalization
10. `FINALIZED`

Both sides retained a process identifier in the log events and produced matching terminal state evidence. The sequence is sufficient to correlate the request, agreement, verification, and finalization stages without exposing credentials or raw deployment identifiers.
