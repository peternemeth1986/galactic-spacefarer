const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {

    this.before('READ', 'Spacefarers', async (req) => {
        const user = req.user;

        // Users from one planet cannot see spacefarers from other planets. Admin sees all.
        if (user.attr.originPlanet) {
            const userPlanet = user.attr.originPlanet;
            console.log(`Access Control: User from ${userPlanet} - filtering results`);
            req.query.where({ originPlanet: userPlanet });
        } else if (!user.is('admin')) {
            console.log(`Access Denied: User has no planet attribute`);
            req.query.where({ originPlanet: 'NONE' });
        } else {
            console.log(`Admin access: Full data visibility`);
        }
    });


    this.before(['CREATE', 'UPDATE'], 'Spacefarers', async (req) => {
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

        if (req.event === 'CREATE') {
            // Auto-enhance: Give bonus stardust to skilled navigators
            if (spacefarer.wormholeNavigationSkill >= 8) {
                spacefarer.stardustCollection += 500;
                console.log(`Bonus stardust awarded! New total: ${spacefarer.stardustCollection}`);
            }
        }
    });

    this.after('CREATE', 'Spacefarers', async (data, req) => {

        console.log('\nCOSMIC NOTIFICATION EMAIL');
        console.log(`
Dear ${data.name},

Welcome on board and congratulations on becoming a ${data.status} Spacefarer!

Your Spacefarer Profile:
- Origin Planet: ${data.originPlanet}
- Stardust Collection: ${data.stardustCollection}
- Wormhole Navigation Skill: ${data.wormholeNavigationSkill}
- Spacesuit Color: ${data.spacesuitColor}


Best regards,
${req.user.id}`);

    });

    this.after(['UPDATE'], 'Spacefarers', async (data, req) => {
        const { ID } = data;
        const current = await SELECT.one.from(Spacefarers).where({ ID });

        let newStatus = 'Candidate';
        if (current.wormholeNavigationSkill >= 8 && current.stardustCollection >= 5000) {
            newStatus = 'Legendary';
        } else if (current.wormholeNavigationSkill >= 6 && current.stardustCollection >= 3000) {
            newStatus = 'Elite';
        } else if (current.wormholeNavigationSkill >= 3 && current.stardustCollection >= 1000) {
            newStatus = 'Member';
        }

        if (current.status !== newStatus) {
            await UPDATE(Spacefarers).set({ status: newStatus }).where({ ID });
        }
    });

    this.before('DELETE', 'Spacefarers', async (req) => {
        const { ID } = req.data;
        const spacefarer = await SELECT.one.from(Spacefarers).where({ ID });

        if (!spacefarer) {
            req.error(404, 'Spacefarer not found');
        }
        console.log(`Preparing to remove ${spacefarer.name}`);
    });

    this.after('DELETE', 'Spacefarers', async (data, req) => {
        console.log(`User: ${req.user.id} deleted at ${new Date().toISOString()}`);
    });
});