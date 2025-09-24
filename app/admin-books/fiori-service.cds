using { AdminService } from '../../srv/admin-service.cds';

////////////////////////////////////////////////////////////////////////////
//
//	Books Object Page
//

annotate AdminService.Books with @(UI: {
  LineItem: [
    {
      $Type: 'UI.DataFieldForAction',
      Action: 'AdminService.EntityContainer/unboundToast',
      Label: 'Unbound',
    },
    {
      $Type: 'UI.DataFieldForAction',
      Action: 'AdminService.EntityContainer/unboundToastWithParam',
      Label: 'Unbound + Param',
    },
    {
      $Type: 'UI.DataFieldForAction',
      Action: 'AdminService.boundToast',
      Label: 'Bound',
    },
    {
      $Type: 'UI.DataFieldForAction',
      Action: 'AdminService.boundToastWithParam',
      Label: 'Bound + Param',
    },
    {
      Value: title,
      Label: 'Title'
    },
    {
      Value: genre,
      Label: 'Genre'
    },
    {
      Value: author.name,
      Label: 'Author'
    },
    {
      Value: stock,
      Label: 'Stock'
    },
    {
      Value: price,
      Label: 'Price'
    },
    {
      Value: currency.code,
      Label: 'Currency'
    },
  ],
  HeaderInfo       : {
    TypeName      : '{i18n>Book}',
    TypeNamePlural: '{i18n>Books}',
    Title         : {Value: title},
    Description   : {Value: author.name}
  },
  Facets: [
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>General}',
      Target: '@UI.FieldGroup#General'
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>Translations}',
      Target: 'texts/@UI.LineItem'
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>Details}',
      Target: '@UI.FieldGroup#Details'
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>Admin}',
      Target: '@UI.FieldGroup#Admin'
    },
  ],
  FieldGroup #General: {Data: [
    {
      $Type: 'UI.DataField',
      Value: image,
    },
    {Value: title},
    {Value: author_ID},
    {Value: genre_ID},
    {Value: descr},
  ]},
  FieldGroup #Details: {Data: [
    {Value: stock},
    {Value: price},
    {
      Value: currency_code,
      Label: '{i18n>Currency}'
    },
  ]},
  FieldGroup #Admin: {Data: [
    {Value: createdBy},
    {Value: createdAt},
    {Value: modifiedBy},
    {Value: modifiedAt}
  ]}
});


////////////////////////////////////////////////////////////
//
//  Draft for Localized Data
//

annotate sap.capire.bookshop.Books with @fiori.draft.enabled;
annotate AdminService.Books with @odata.draft.enabled;

annotate AdminService.Books.texts with @(UI: {
  Identification: [{Value: title}],
  SelectionFields: [
    locale,
    title
  ],
  LineItem: [
    {
      Value: title,
      Label: 'Title'
    },
    {
      Value: locale,
      Label: 'Locale'
    },
    {
      Value: descr,
      Label: 'Description'
    },
  ]
});

annotate AdminService.Books.texts with {
  ID       @UI.Hidden;
  ID_texts @UI.Hidden;
};

// Add Value Help for Locales
annotate AdminService.Books.texts {
  locale @(
    ValueList.entity: 'Languages',
    Common.ValueListWithFixedValues, //show as drop down, not a dialog
  )
};

// In addition we need to expose Languages through AdminService as a target for ValueList
using {sap} from '@sap/cds/common';

extend service AdminService {
  @readonly entity Languages as projection on sap.common.Languages;
}

// Workaround for Fiori popup for asking user to enter a new UUID on Create
annotate AdminService.Books with {
  ID @Core.Computed;
}

// Show Genre as drop down, not a dialog
annotate AdminService.Books with {
  genre @Common.ValueListWithFixedValues;
}
