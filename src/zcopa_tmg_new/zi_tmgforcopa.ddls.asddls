@EndUserText.label: 'TMG FOR COPA'
@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
define view entity ZI_TmgForCopa
  as select from zdt_tmg
  association to parent ZI_TmgForCopa_S as _TmgForCopaAll on $projection.SingletonID = _TmgForCopaAll.SingletonID
{
  key glaccount      as Glaccount,
  key header         as Header,
  key level_copa     as LevelCopa,
      gl_desc_copa   as GlDescCopa,
      group_copa     as GroupCopa,
      sub_group_copa as SubGroupCopa,
      gl_type_copa   as GlTypeCopa,
      @Consumption.hidden: true
      1              as SingletonID,
      _TmgForCopaAll

}
