@IsTest
private class RenewalWindowTest {
    private static RenewalWindow.InputRow makeRow(Integer daysRemaining, Boolean documentsReady, Boolean reviewOpen) {
        RenewalWindow.InputRow row = new RenewalWindow.InputRow();
        row.daysRemaining = daysRemaining;
        row.documentsReady = documentsReady;
        row.reviewOpen = reviewOpen;
        return row;
    }

    @IsTest static void boundaryCases() {
        System.assertEquals('Wait', RenewalWindow.decide(makeRow(31, false, true)));
        System.assertEquals('Assign review', RenewalWindow.decide(makeRow(30, true, false)));
        System.assertEquals('Request documents', RenewalWindow.decide(makeRow(0, false, false)));
        System.assertEquals('Keep existing review', RenewalWindow.decide(makeRow(5, true, true)));
        System.assertEquals('Expired', RenewalWindow.decide(makeRow(-1, false, false)));
        System.assertEquals('Invalid input', RenewalWindow.decide(makeRow(null, true, false)));
        System.assertEquals('Invalid input', RenewalWindow.decide(null));
        System.assertEquals(0, RenewalWindow.evaluate(null).size());
    }

    @IsTest static void bulkOrder() {
        List<RenewalWindow.InputRow> batchRows = new List<RenewalWindow.InputRow>();
        for (Integer i = 0; i < 100; i++) {
            batchRows.add(makeRow(31, false, true));
            batchRows.add(makeRow(30, true, false));
        }
        Test.startTest();
        List<String> results = RenewalWindow.evaluate(batchRows);
        Test.stopTest();
        System.assertEquals(200, results.size());
        for (Integer i = 0; i < 200; i++) {
            String expected = Math.mod(i, 2) == 0 ? 'Wait' : 'Assign review';
            System.assertEquals(expected, results[i]);
        }
    }
}
