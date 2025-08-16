@EndUserText.label: 'Copy TMG FOR COPA'
define abstract entity ZD_CopyTmgForCopaP
{
  @EndUserText.label: 'New GL ACCOUNT'
  @UI.defaultValue: #( 'ELEMENT_OF_REFERENCED_ENTITY: Glaccount' )
  Glaccount : zde_tmg;
  
  @EndUserText.label: 'New Header'
  @UI.defaultValue: #( 'ELEMENT_OF_REFERENCED_ENTITY: Header' )
  Header : zde_tmg;
  
  @EndUserText.label: 'New Level'
  @UI.defaultValue: #( 'ELEMENT_OF_REFERENCED_ENTITY: LevelCopa' )
  LevelCopa : zde_tmg;
  
}
