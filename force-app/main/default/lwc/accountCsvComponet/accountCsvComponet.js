import { LightningElement, track, wire } from 'lwc';
import getAllAccount from '@salesforce/apex/AccountCsvController.getAllAccounts';
export default class AccountCsvComponet extends LightningElement {


    columnsList = [
        { label: 'Name', fieldName: 'Name', sortable: true },
        { label: 'Type', fieldName: 'Type', sortable: true },
        { label: 'Phone', fieldName: 'Phone', sortable: true }
        //{ label: 'Owner', fieldName: 'Owner.Name', sortable: true }
    ];

    @track allAccounts = [];
    @track selectedRowIds = [];
    @wire(getAllAccount)
    getData({ data, error }) {
        if (data) {
            this.allAccounts = data;
            console.log('allAccounts : ', JSON.stringify(this.allAccounts));
        }
        else if (error) {
            console.error(error);
        }
    }
    handleRowselection(event) {
        const selectedRows = event.detail.selectedRows;
        console.log('Selected Row ID1:', selectedRows);
        this.selectedRowIds = selectedRows.map(row => row.Id);
      //  console.log('Selected Row IDs:', this.selectedRowIds);
         console.log('Selected Row IDs:', JSON.stringify(this.selectedRowIds));
    }
    handleClick() {
        let selectediD = [];
        selectediD = this.template.querySelector("lightning-datatable").getSelectedRows();
       // this.template.querySelector("lightning-datatable").getSelectedRows()

        console.log('selectediD : ',selectediD);
        let downloadIds = [];
        if (selectediD.length > 0) {
            downloadIds = [...selectediD];

        }
        else {
            downloadIds = [...this.allAccounts];
        }
        console.log('downloadIds : ', JSON.stringify(downloadIds));
        let csvFiles = this.convertarrey(downloadIds);
        this.downloadcsv(csvFiles);
    }

    convertarrey(downloadIds) {
        let csvheader = Object.keys(downloadIds[0]).toString();
        console.log('csvheader : ', csvheader);
        let csvbody = downloadIds.map(currentitem =>
            Object.values(currentitem).toString()
        );

        let csvfile = csvheader + "\n" + csvbody.join("\n");
        return csvfile;
    }
    downloadcsv(csvFiles) {
        const docuLink = document.createElement("a");
        docuLink.href = "data:text/csv;charset=utf-8," + encodeURI(csvFiles);
        docuLink.target = "_blank";
        docuLink.download = "Test.csv";
        docuLink.click();

    }
}