import { LightningElement, api, track } from 'lwc';

export default class BookSearch extends LightningElement {
    @api recordId;
    @track bookName = '';
    @track orderList= [];
    @track isLoading = false;
    @track showNoResults = false;

    sortBy = 'orderDate';
    sortDirection = 'asc';

    handleBookNameChange(event) {
        this.bookName = event.target.value;
    }

    handleSearch() {
        if (!this.bookName) return;

        this.isLoading = true;
        this.showNoResults = false;
        this.orderList = [];

        setTimeout(() => {
            this.isLoading = false;
            this.showNoResults = true;
        }, 3000);
    }
}