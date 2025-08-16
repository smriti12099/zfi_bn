@EndUserText.label: 'TMG FOR COPA Singleton'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@ObjectModel.semanticKey: [ 'SingletonID' ]
@UI: {
  headerInfo: {
    typeName: 'TmgForCopaAll'
  }
}
define root view entity ZI_TmgForCopa_S
  as select from I_Language
    left outer join I_CstmBizConfignLastChgd on I_CstmBizConfignLastChgd.ViewEntityName = 'ZI_TMGFORCOPA'
  composition [0..*] of ZI_TmgForCopa as _TmgForCopa
{
  @UI.facet: [ {
    id: 'ZI_TmgForCopa', 
    purpose: #STANDARD, 
    type: #LINEITEM_REFERENCE, 
    label: 'TMG FOR COPA', 
    position: 1 , 
    targetElement: '_TmgForCopa'
  } ]
  @UI.lineItem: [ {
    position: 1 
  } ]
  key 1 as SingletonID,
  _TmgForCopa,
  @UI.hidden: true
  I_CstmBizConfignLastChgd.LastChangedDateTime as LastChangedAtMax
  
}
where I_Language.Language = $session.system_language
