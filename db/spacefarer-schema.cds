using {managed} from '@sap/cds/common';

namespace adventure;

entity Spacefarers : managed {
    key ID                  : UUID          @title    : 'Spacefarer ID';
    name                    : String(100)   @title    : 'Spacefarer Name'              @mandatory;
    email                   : String(100)   @title    : 'Email Address'                @mandatory;
    stardustCollection      : Integer       @title    : 'Stardust Collection'          @default: 0                  @assert.range: [0, 10000];
    wormholeNavigationSkill : Integer       @title    : 'Wormhole Navigation Skill'    @default: 0                  @assert.range: [0, 10];
    originPlanet            : String(100)   @title    : 'Origin Planet'                @mandatory;
    spacesuitColor          : String(50)    @title    : 'Spacesuit Color'              @mandatory;
    status                  : String(50)    @title    : 'Status'                       @default: 'Candidate'        @assert.in: ['Candidate', 'Member', 'Elite', 'Legendary'] @readonly;
    department              : String(100)   @title    : 'Department ID'                @mandatory;
    position                : String(100)   @title    : 'Position ID'                  @mandatory;
}

entity Departments : managed {
    key ID                  : UUID         @title: 'Department ID';
    name                    : String(100)  @title: 'Department Name'  @mandatory;
    spacefarers             : Association to many Spacefarers on spacefarers.department;
}

entity Positions : managed {
    key ID                  : UUID         @title: 'Position ID';
    title                   : String(100)  @title: 'Position Title'  @mandatory;
    spacefarer              : Association to many Spacefarers on spacefarer.position;
}
