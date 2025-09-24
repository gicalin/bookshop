using { sap.capire.bookshop as my } from '../db/schema';
type InBackground: Boolean @title: 'In Background';

service AdminService @(requires:'admin') {
  action unboundToast();
  action unboundToastWithParam(inBackground: InBackground @UI.ParameterDefaultValue:true);
  entity Books as projection on my.Books actions {
    action boundToast();
    action boundToastWithParam(inBackground: InBackground @UI.ParameterDefaultValue:true);
  };
  entity Authors as projection on my.Authors;
}
