sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/galactic/galacticspacefarerui/test/integration/pages/SpacefarersList",
	"com/galactic/galacticspacefarerui/test/integration/pages/SpacefarersObjectPage"
], function (JourneyRunner, SpacefarersList, SpacefarersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/galactic/galacticspacefarerui') + '/test/flpSandbox.html#comgalacticgalacticspacefareru-tile',
        pages: {
			onTheSpacefarersList: SpacefarersList,
			onTheSpacefarersObjectPage: SpacefarersObjectPage
        },
        async: true
    });

    return runner;
});

