using SpacefarerService from './spacefarer-service';

// Enable Create/Update/Delete buttons
annotate SpacefarerService.Spacefarers with @(
    Capabilities              : {
        InsertRestrictions: [{Insertable: true}],
        UpdateRestrictions: [{Updatable: true}],
        DeleteRestrictions: [{Deletable: true}]
    },
    UI.CreateInlineActionLabel: 'Create'
);

annotate SpacefarerService.Spacefarers with @(
    UI.SelectionFields    : [
        name,
        originPlanet,
        spacesuitColor,
        status,
        department,
        position
    ],
    UI.LineItem           : [
        {
            Value: ID,
            Label: 'ID'
        },
        {
            Value: name,
            Label: 'Spacefarer Name'
        },
        {
            Value: originPlanet,
            Label: 'Origin Planet'
        },
        {
            Value: stardustCollection,
            Label: 'Stardust'
        },
        {
            Value: wormholeNavigationSkill,
            Label: 'Wormhole Navigation Skill'
        },
        {
            Value: spacesuitColor,
            Label: 'Spacesuit Color'
        },
        {
            Value: status,
            Label: 'Status'
        },
        {
            Value: department.name,
            Label: 'Department'
        },
        {
            Value: position.title,
            Label: 'Position'
        }
    ],
    UI.HeaderInfo         : {
        TypeName      : 'Spacefarer',
        TypeNamePlural: 'Spacefarers',
        Title         : {Value: name}
    },
    UI.FieldGroup #Details: {Data: [
        {Value: name},
        {Value: email},
        {Value: originPlanet},
        {Value: stardustCollection},
        {Value: wormholeNavigationSkill},
        {Value: spacesuitColor},
        {Value: status},
        {Value: department},
        {Value: position},
    ]},
    UI.Facets             : [{
        $Type : 'UI.ReferenceFacet',
        Label : 'Spacefarer Details',
        Target: '@UI.FieldGroup#Details'
    }]
);

annotate SpacefarerService.Spacefarers with {
    department @Common.ValueList: {
        Label         : 'Departments',
        CollectionPath: 'Departments',
        Parameters    : [
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: department,
                ValueListProperty: 'ID'
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'name',
                Label            : 'Department Name'
            }
        ]
    };

    position   @Common.ValueList: {
        Label         : 'Positions',
        CollectionPath: 'Positions',
        Parameters    : [
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: position,
                ValueListProperty: 'ID'
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'title',
                Label            : 'Position Title'
            }
        ]
    };
};

annotate SpacefarerService.Departments with @(
    UI.SelectionFields    : [
        name
    ],
    UI.LineItem           : [
        {
            Value: ID,
            Label: 'ID'
        },
        {
            Value: name,
            Label: 'Department Name'
        },
        {
            Value: createdAt,
            Label: 'Created At'
        },
        {
            Value: createdBy,
            Label: 'Created By'
        },
        {
            Value: modifiedAt,
            Label: 'Modified At'
        },
        {
            Value: modifiedBy,
            Label: 'Modified By'
        }
    ],
    UI.HeaderInfo         : {
        TypeName      : 'Department',
        TypeNamePlural: 'Departments',
        Title         : {Value: name}
    },
    UI.FieldGroup #Details: {Data: [
        {Value: name},
        {Value: createdAt},
        {Value: createdBy},
        {Value: modifiedAt},
        {Value: modifiedBy}
    ]},
    UI.Facets             : [{
        $Type : 'UI.ReferenceFacet',
        Label : 'Department Details',
        Target: '@UI.FieldGroup#Details'
    }]
);

annotate SpacefarerService.Positions with @(
    UI.SelectionFields    : [title],
    UI.LineItem           : [
        {
            Value: ID,
            Label: 'ID'
        },
        {
            Value: title,
            Label: 'Position Title'
        },
        {
            Value: createdAt,
            Label: 'Created At'
        },
        {
            Value: createdBy,
            Label: 'Created By'
        },
        {
            Value: modifiedAt,
            Label: 'Modified At'
        },
        {
            Value: modifiedBy,
            Label: 'Modified By'
        }
    ],
    UI.HeaderInfo         : {
        TypeName      : 'Position',
        TypeNamePlural: 'Positions',
        Title         : {Value: title}
    },
    UI.FieldGroup #Details: {Data: [
        {Value: title},
        {Value: createdAt},
        {Value: createdBy},
        {Value: modifiedAt},
        {Value: modifiedBy}
    ]},
    UI.Facets             : [{
        $Type : 'UI.ReferenceFacet',
        Label : 'Position Details',
        Target: '@UI.FieldGroup#Details'
    }]
);
