import { LightningElement, track } from 'lwc';

export default class CustomTable extends LightningElement {
    @track workOrderData = [
        {
            Id: '1',
            WorkOrderNumber: 'WO-001',
            Owner: { Name: 'John Doe' },
            Priority: 'High',
            Due_Date__c: '2024-12-31'
        },
        {
            Id: '2',
            WorkOrderNumber: 'WO-002',
            Owner: { Name: 'Jane Smith' },
            Priority: 'Medium',
            Due_Date__c: '2024-12-30'
        }
    ];

    sortedBy = '';
    sortedDirection = 'asc';

    handleSort(event) {
        const fieldName = event.currentTarget.dataset.key;
        const sortDirection = this.sortedDirection === 'asc' ? 'desc' : 'asc';
        const sortedData = [...this.workOrderData];

        sortedData.sort((a, b) => {
            const aValue = fieldName.includes('.') ? this.getNestedValue(a, fieldName) : a[fieldName];
            const bValue = fieldName.includes('.') ? this.getNestedValue(b, fieldName) : b[fieldName];

            return sortDirection === 'asc'
                ? aValue.localeCompare(bValue)
                : bValue.localeCompare(aValue);
        });

        this.workOrderData = sortedData;
        this.sortedBy = fieldName;
        this.sortedDirection = sortDirection;
    }

    getNestedValue(obj, fieldName) {
        return fieldName.split('.').reduce((value, key) => value[key], obj);
    }

    handleRowAction(event) {
        const action = event.target.dataset.action;
        const rowId = event.target.dataset.id;
        const row = this.workOrderData.find((row) => row.Id === rowId);

        if (action === 'edit') {
            this.editRow(row);
        } else if (action === 'delete') {
            this.deleteRow(row);
        }
    }

    editRow(row) {
        console.log('Edit Row:', row);
        // Add your edit logic here
    }

    deleteRow(row) {
        console.log('Delete Row:', row);
        this.workOrderData = this.workOrderData.filter((item) => item.Id !== row.Id);
    }
}