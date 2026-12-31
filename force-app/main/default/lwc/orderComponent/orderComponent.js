import { LightningElement, wire } from 'lwc';
import getMenu from '@salesforce/apex/OrderComponentHandler.getMenu';

export default class orderComponent extends LightningElement {
    path = [{ id: null, name: 'Усі розділи' }];
    allMenus = [];
    @wire(getMenu)
    wiredMenu({ data, error }) {
        console.log('data:', JSON.stringify(data), 'error:', JSON.stringify(error));
        if (data) {
            this.allMenus = data;
        } else if (error) {
            this.allMenus = [];
            console.error(error);
        }
    }
    get currentParentId() {
        return this.path[this.path.length - 1].id;
    }
    get menus() {
        return this.allMenus.filter((menu) => (menu.Parent__c ?? null) === (this.currentParentId ?? null));
    }
    get breadcrumbs() {
        return this.path.map((item, index) => ({
            key: item.id ?? 'root',
            name: item.name,
            index,
            isCurrent: index === this.path.length - 1
        }));
    }
    get isEmpty() {
        return this.menus.length === 0;
    }
    handleMenuClick(event) {
        const { id, name } = event.currentTarget.dataset;
        this.path = [...this.path, { id, name }];
    }
    handleCrumbClick(event) {
        event.preventDefault();
        const index = Number(event.currentTarget.dataset.index);
        this.path = this.path.slice(0, index + 1);
    }
}