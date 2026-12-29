public class LearnWrapperClass {
    public static void jsonWrapper() {
        // JSON Response
        String jsonResponse = '{"Invoice":{"Line":[{"Id":"1","LineNum":1,"Description":"Holiday party - gold level","Amount":2000,"DetailType":"SalesItemLineDetail","SalesItemLineDetail":{"ItemRef":{"value":"7","name":"Holiday party:Gold party"},"UnitPrice":2000,"Qty":1,"TaxCodeRef":{"value":"2"}}},{"Id":"2","LineNum":2,"Description":"Entertainment for the event","Amount":1000,"DetailType":"SalesItemLineDetail","SalesItemLineDetail":{"ItemRef":{"value":"6","name":"General services:Entertainment"},"UnitPrice":1000,"Qty":1,"TaxCodeRef":{"value":"3"}}},{"Id":"3","LineNum":3,"Description":"Entertainment for the event","Amount":1400,"DetailType":"SalesItemLineDetail","SalesItemLineDetail":{"ItemRef":{"value":"6","name":"General services:Entertainment"},"UnitPrice":1400,"Qty":1,"TaxCodeRef":{"value":"3"}}},{"Amount":3000,"DetailType":"SubTotalLineDetail","SubTotalLineDetail":{}}],"CustomerRef":{"value":"1"}}}';

        // Deserialize JSON into Wrapper Class
        InvoiceWrapper response = (InvoiceWrapper) JSON.deserialize(jsonResponse, InvoiceWrapper.class);

        // Debug Output
        System.debug('response== ' + JSON.serialize(response));
          // Debug Invoice Details
        System.debug('Customer Reference ID: ' + response.Invoice.CustomerRef.value);

        // Debug Each Line Item
        for (Line line : response.Invoice.Line) {
            System.debug('--- Line Item ---');
            System.debug('ID: ' + line.Id);
            System.debug('Line Number: ' + line.LineNum);
            System.debug('Description: ' + line.Description);
            System.debug('Amount: ' + line.Amount);
            System.debug('Detail Type: ' + line.DetailType);

            if (line.SalesItemLineDetail != null) {
                System.debug('Item Name: ' + line.SalesItemLineDetail.ItemRef.name);
                System.debug('Item Value: ' + line.SalesItemLineDetail.ItemRef.value);
                System.debug('Unit Price: ' + line.SalesItemLineDetail.UnitPrice);
                System.debug('Quantity: ' + line.SalesItemLineDetail.Qty);
                System.debug('Tax Code: ' + line.SalesItemLineDetail.TaxCodeRef.value);
            }
        }
    }


// Wrapper Class
public class InvoiceWrapper {
    public Invoice Invoice;
}
    public class Invoice {
        public List<Line> Line;
        public CustomerRef CustomerRef;
    }

    public class Line {
        public String Id;
        public Integer LineNum;
        public String Description;
        public Decimal Amount;
        public String DetailType;
        public SalesItemLineDetail SalesItemLineDetail;
        public SubTotalLineDetail SubTotalLineDetail;
    }

    public class SalesItemLineDetail {
        public ItemRef ItemRef;
        public Decimal UnitPrice;
        public Integer Qty;
        public TaxCodeRef TaxCodeRef;
    }

    public class ItemRef {
        public String value;
        public String name;
    }

    public class TaxCodeRef {
        public String value;
    }

    public class SubTotalLineDetail {
    }

    public class CustomerRef {
        public String value;
    }
}