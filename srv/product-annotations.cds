using {CloudKitchen.ProductLocal as Product} from './cloudkitchen';

annotate Product with @(
    UI.LineItem:[
        {
            $Type:'UI.DataField',
            Value: Product
        },
        {
            $Type:'UI.DataField',
            Value: ProductDescription
        },
        {
            $Type:'UI.DataField',
            Value: BaseUnit
        },
        {
            $Type:'UI.DataField',
            Value: ProductType
        },
        {
            $Type:'UI.DataField',
            Value: ProductType
        },

    ]
);
    annotate Product with @(
    UI.FieldGroup #Product : {
        $Type : 'UI.FieldGroupType',
        Data : [
        {
            $Type:'UI.DataField',
            Value: Product
        },
         {
            $Type:'UI.DataField',
            Value: ProductDescription
        },
         {
            $Type:'UI.DataField',
            Value:  BaseUnit
        },
         {
            $Type:'UI.DataField',
            Value: ProductType
        },
        {
            $Type:'UI.DataField',
            Value: ProductType
        },
    ]
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#Product',
        },
    ],
    
);