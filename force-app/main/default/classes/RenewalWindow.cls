public with sharing class RenewalWindow {
    public class InputRow {
        @InvocableVariable(required=true) public Integer daysRemaining;
        @InvocableVariable(required=true) public Boolean documentsReady;
        @InvocableVariable(required=true) public Boolean reviewOpen;
    }

    @InvocableMethod(label='Policy Renewal Routing')
    public static List<String> evaluate(List<InputRow> rows) {
        List<String> decisions = new List<String>();
        if (rows == null) return decisions;
        for (InputRow row : rows) {
            decisions.add(decide(row));
        }
        return decisions;
    }

    public static String decide(InputRow r) {
        if (r == null) return 'Invalid input';
        if (r.daysRemaining == null || r.documentsReady == null ||
            r.reviewOpen == null) return 'Invalid input';
        if (r.daysRemaining < 0) return 'Expired';
        if (r.daysRemaining > 30) return 'Wait';
        if (r.reviewOpen) return 'Keep existing review';
        return r.documentsReady ? 'Assign review' : 'Request documents';
    }
}
