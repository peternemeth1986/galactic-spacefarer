using {adventure} from '../db/spacefarer-schema.cds';

service SpacefarerService @(requires: 'authenticated-user') {
    @odata.draft.enabled
    entity Spacefarers as projection on adventure.Spacefarers;
    entity Departments as projection on adventure.Departments;
    entity Positions   as projection on adventure.Positions;
}