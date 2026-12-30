# Policy Renewal Routing

Standalone Salesforce Flow action for a portfolio example. All rules and amounts are illustrative. This sample contains the decision logic only. The wider architecture in the portfolio is a design proposal.

Run from a scheduled flow on active policies. Supply the number of calendar days to expiry and whether the policy term already has an open review. Enforce a unique term key when creating review records.

## Test in a development org

Use a new scratch org or sandbox with a Salesforce CLI alias named demo. Run from this directory.

```sh
sf project deploy start --source-dir force-app --target-org demo --test-level RunSpecifiedTests --tests RenewalWindowTest
sf apex run test --class-names RenewalWindowTest --target-org demo --result-format human --wait 10
```

In Flow Builder add an Apex action named **Policy Renewal Routing**. Supply daysRemaining, documentsReady, reviewOpen. The method returns one decision per input in order. It reads no records and performs no DML. Treat invalid inputs as exceptions for review.

## Sample inputs and expected outputs

- 31, false, true → Wait
- 30, true, false → Assign review
- 0, false, false → Request documents
- 5, true, true → Keep existing review
- -1, false, false → Expired
- null, true, false → Invalid input

Both Apex tests passed in Salesforce Developer Edition on 30 December 2026. The tests cover boundary conditions and the output order of a mixed batch of 200 inputs.
