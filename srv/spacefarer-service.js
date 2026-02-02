const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {

    this.before(['CREATE'], 'Spacefarers', async (req) => {
        const spacefarer = req.data;

        if (spacefarer.stardustCollection !== undefined && spacefarer.stardustCollection !== null) {
            if (spacefarer.stardustCollection < 0 || spacefarer.stardustCollection > 10000) {
                req.error(400, 'Stardust collection must be between 0 and 10000');
            }
        }

        if (spacefarer.wormholeNavigationSkill !== undefined && spacefarer.wormholeNavigationSkill !== null) {
            if (spacefarer.wormholeNavigationSkill < 1 || spacefarer.wormholeNavigationSkill > 10) {
                req.error(400, 'Wormhole navigation skill must be between 1 and 10');
            }
        }

        switch (spacefarer.wormholeNavigationSkill && spacefarer.stardustCollection) {
            case (spacefarer.wormholeNavigationSkill >= 8 && spacefarer.stardustCollection >= 5000):
                spacefarer.status = 'Legendary';
                break;
            case (spacefarer.wormholeNavigationSkill >= 6 && spacefarer.stardustCollection >= 3000):
                spacefarer.status = 'Elite';
                break;
            case (spacefarer.wormholeNavigationSkill >= 3 && spacefarer.stardustCollection >= 1000):
                spacefarer.status = 'Member';
                break;
            default:
                spacefarer.status = 'Candidate';
        }

        // Auto-enhance: Give bonus stardust to skilled navigators
        if (spacefarer.wormholeNavigationSkill >= 8) {
            spacefarer.stardustCollection += 500;
            console.log(`Bonus stardust awarded! New total: ${spacefarer.stardustCollection}`);
        }

    });

});