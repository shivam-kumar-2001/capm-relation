sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project1/test/integration/pages/SalesOrderHeaderSetList",
	"project1/test/integration/pages/SalesOrderHeaderSetObjectPage",
	"project1/test/integration/pages/SalesOrderItemsSetObjectPage"
], function (JourneyRunner, SalesOrderHeaderSetList, SalesOrderHeaderSetObjectPage, SalesOrderItemsSetObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project1') + '/test/flpSandbox.html#project1-tile',
        pages: {
			onTheSalesOrderHeaderSetList: SalesOrderHeaderSetList,
			onTheSalesOrderHeaderSetObjectPage: SalesOrderHeaderSetObjectPage,
			onTheSalesOrderItemsSetObjectPage: SalesOrderItemsSetObjectPage
        },
        async: true
    });

    return runner;
});

