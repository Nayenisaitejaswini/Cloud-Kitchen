using { com.satinfotech.cloudapps as ClKitchen } from '../db/schema';
using { API_PRODUCT_SRV as productapi } from './external/API_PRODUCT_SRV';

service CloudKitchen @(requires: 'authenticated-user') {

    entity Kitchen @(restrict: [
        { grant: ['READ'],   to: 'CloudKitchenRead' },
        { grant: ['WRITE'],  to: 'CloudKitchenWrite' },
        { grant: ['DELETE'], to: 'CloudKitchenDelete' }
    ]) as projection on ClKitchen.Kitchen;


    entity Product as projection on productapi.A_Product {
        key Product,
        ProductType,
        BaseUnit,
        ProductGroup,
        to_Description,
        null as ProductDescription: String(90)
    };


    entity ProductDescription as projection on productapi.A_ProductDescription {
        key Product,
        key Language,
        ProductDescription
    };

    entity ProductLocal as projection on ClKitchen.ProductLocal; 

}

annotate CloudKitchen.Kitchen with @odata.draft.enabled;
annotate CloudKitchen.ProductLocal with @odata.draft.enabled;
