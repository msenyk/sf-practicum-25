import { LightningElement, api, wire } from 'lwc';
import { getRelatedListRecords } from 'lightning/uiRelatedListApi';

export default class MenuItemList extends LightningElement {
    @api menuId;

    @wire(getRelatedListRecords, {
        parentRecordId: '$menuId',
        relatedListId: 'MenuItems__r',
        fields: ['MenuItem__c.Name'],
        where: '{ IsActive__c: { eq: true } }'
    })
    menuItems;
}