sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/satinfotech/cloudapps/kitchen/test/integration/pages/KitchenList",
	"com/satinfotech/cloudapps/kitchen/test/integration/pages/KitchenObjectPage"
], function (JourneyRunner, KitchenList, KitchenObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/satinfotech/cloudapps/kitchen') + '/test/flpSandbox.html#comsatinfotechcloudappskitchen-tile',
        pages: {
			onTheKitchenList: KitchenList,
			onTheKitchenObjectPage: KitchenObjectPage
        },
        async: true
    });

    return runner;
});

