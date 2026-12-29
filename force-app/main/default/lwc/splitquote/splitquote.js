import { LightningElement, track } from 'lwc';

export default class QuoteSplitDemo extends LightningElement {

    startDate = '2025-11-03';
    endDate = '2028-11-06';
    annualUplift = 7;
    subscriptionTerm = 36;

    @track periods = [
        { id: 1, start: '2025-11-03', end: '2027-11-03', months: '24 months' },
        { id: 2, start: '2027-11-04', end: '2028-11-06', months: '12 months' }
    ];

    columns = [
        { label: 'Product', fieldName: 'product' },
        { label: 'Quantity', fieldName: 'qty' },
        { label: 'Net Total', fieldName: 'netTotal' },
        { label: 'Start Date', fieldName: 'start' },
        { label: 'End Date', fieldName: 'end' }
    ];

    @track quoteLines = [
        { id: 1, product: 'Cornerstone Galaxy Accelerate - Learn', qty: 100, netTotal: '$50,000', start: '2025-11-03', end: '2028-11-06' },
        { id: 2, product: 'Cornerstone Connector Package', qty: 25, netTotal: '$111,668', start: '2025-11-03', end: '2028-11-06' },
        { id: 3, product: 'Cornerstone Galaxy Bundle', qty: 1, netTotal: '$0', start: '2025-11-03', end: '2028-11-06' }
    ];
}