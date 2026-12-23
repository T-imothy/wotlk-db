SET SESSION lock_wait_timeout=12;
SET NAMES utf8mb4;
-- Retire obsolete ICC labels only when no reward rows or incoming loot references exist.
DELETE FROM reference_loot_template_names WHERE (entry,name) IN (
(65001,'ICC Gunship 10 Normal'),
(65002,'ICC Gunship 25 Normal'),
(65004,'ICC Gunship 25 Heroic'),
(65005,'ICC Saurfang 10 Normal'),
(65006,'ICC Saurfang 10 Heroic'),
(65007,'ICC Saurfang 25 Normal'),
(65008,'ICC Saurfang 25 Heroic'),
(65009,'ICC Mark of Sanctification'),
(65010,'ICC Heroic Mark of Sanctification'),
(65011,'ICC Valithria 10 Normal'),
(65012,'ICC Valithria 25 Normal'),
(65013,'ICC Valithria 10 Heroic'),
(65014,'ICC Valithria 25 Heroic'),
(65015,'ICC Sindragosa 10 Normal'),
(65016,'ICC Sindragosa 25 Normal'),
(65017,'ICC Sindragosa 10 Heroic'),
(65020,'ICC heroic Sanctification marks'),
(65031,'ICC Blood Prince Council 10 Normal'),
(65032,'ICC Blood Prince Council 25 Normal'),
(65033,'ICC Blood Prince Council 10 Heroic'),
(65034,'ICC Blood Prince Council 25 Heroic'),
(65101,'ICC Blood-Queen Lana''thel 10 Normal'),
(65102,'ICC Blood-Queen Lana''thel 25 Normal'),
(65103,'ICC Blood-Queen Lana''thel 10 Heroic'),
(65104,'ICC Blood-Queen Lana''thel 25 Heroic'),
(65105,'ICC Blood-Queen normal Marks'),
(65106,'ICC Blood-Queen heroic Marks')) AND
NOT EXISTS (SELECT 1 FROM reference_loot_template r WHERE r.entry=reference_loot_template_names.entry) AND
NOT EXISTS (SELECT 1 FROM `creature_loot_template` r WHERE r.mincountOrRef=-CAST(reference_loot_template_names.entry AS SIGNED)) AND
NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` r WHERE r.mincountOrRef=-CAST(reference_loot_template_names.entry AS SIGNED)) AND
NOT EXISTS (SELECT 1 FROM `fishing_loot_template` r WHERE r.mincountOrRef=-CAST(reference_loot_template_names.entry AS SIGNED)) AND
NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` r WHERE r.mincountOrRef=-CAST(reference_loot_template_names.entry AS SIGNED)) AND
NOT EXISTS (SELECT 1 FROM `item_loot_template` r WHERE r.mincountOrRef=-CAST(reference_loot_template_names.entry AS SIGNED)) AND
NOT EXISTS (SELECT 1 FROM `mail_loot_template` r WHERE r.mincountOrRef=-CAST(reference_loot_template_names.entry AS SIGNED)) AND
NOT EXISTS (SELECT 1 FROM `milling_loot_template` r WHERE r.mincountOrRef=-CAST(reference_loot_template_names.entry AS SIGNED)) AND
NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` r WHERE r.mincountOrRef=-CAST(reference_loot_template_names.entry AS SIGNED)) AND
NOT EXISTS (SELECT 1 FROM `prospecting_loot_template` r WHERE r.mincountOrRef=-CAST(reference_loot_template_names.entry AS SIGNED)) AND
NOT EXISTS (SELECT 1 FROM `reference_loot_template` r WHERE r.mincountOrRef=-CAST(reference_loot_template_names.entry AS SIGNED)) AND
NOT EXISTS (SELECT 1 FROM `skinning_loot_template` r WHERE r.mincountOrRef=-CAST(reference_loot_template_names.entry AS SIGNED)) AND
NOT EXISTS (SELECT 1 FROM `spell_loot_template` r WHERE r.mincountOrRef=-CAST(reference_loot_template_names.entry AS SIGNED));

-- The native spell flags apply. No family mask, chance, cooldown or other override is set.
DELETE FROM spell_proc_event WHERE entry IN (11213,32065,35244,36659) AND `SchoolMask`=0 AND `SpellFamilyName`=0 AND `SpellFamilyMaskA0`=0 AND `SpellFamilyMaskA1`=0 AND `SpellFamilyMaskA2`=0 AND `SpellFamilyMaskB0`=0 AND `SpellFamilyMaskB1`=0 AND `SpellFamilyMaskB2`=0 AND `SpellFamilyMaskC0`=0 AND `SpellFamilyMaskC1`=0 AND `SpellFamilyMaskC2`=0 AND `procFlags`=0 AND `procEx`=0 AND `ppmRate`=0 AND `CustomChance`=0 AND `Cooldown`=0;

-- Restore spell 15782 from the matching core DBC and cmangos_fixes data 5603700928.
INSERT INTO spell_template (`Id`,`Category`,`Dispel`,`Mechanic`,`Attributes`,`AttributesEx`,`AttributesEx2`,`AttributesEx3`,`AttributesEx4`,`AttributesEx5`,`AttributesEx6`,`AttributesEx7`,`Stances`,`Stances2`,`StancesNot`,`StancesNot2`,`Targets`,`TargetCreatureType`,`RequiresSpellFocus`,`FacingCasterFlags`,`CasterAuraState`,`TargetAuraState`,`CasterAuraStateNot`,`TargetAuraStateNot`,`CasterAuraSpell`,`TargetAuraSpell`,`ExcludeCasterAuraSpell`,`ExcludeTargetAuraSpell`,`CastingTimeIndex`,`RecoveryTime`,`CategoryRecoveryTime`,`InterruptFlags`,`AuraInterruptFlags`,`ChannelInterruptFlags`,`ProcFlags`,`ProcChance`,`ProcCharges`,`MaxLevel`,`BaseLevel`,`SpellLevel`,`DurationIndex`,`PowerType`,`ManaCost`,`ManaCostPerlevel`,`ManaPerSecond`,`ManaPerSecondPerLevel`,`RangeIndex`,`Speed`,`ModalNextSpell`,`StackAmount`,`Totem1`,`Totem2`,`Reagent1`,`Reagent2`,`Reagent3`,`Reagent4`,`Reagent5`,`Reagent6`,`Reagent7`,`Reagent8`,`ReagentCount1`,`ReagentCount2`,`ReagentCount3`,`ReagentCount4`,`ReagentCount5`,`ReagentCount6`,`ReagentCount7`,`ReagentCount8`,`EquippedItemClass`,`EquippedItemSubClassMask`,`EquippedItemInventoryTypeMask`,`Effect1`,`Effect2`,`Effect3`,`EffectDieSides1`,`EffectDieSides2`,`EffectDieSides3`,`EffectRealPointsPerLevel1`,`EffectRealPointsPerLevel2`,`EffectRealPointsPerLevel3`,`EffectBasePoints1`,`EffectBasePoints2`,`EffectBasePoints3`,`EffectMechanic1`,`EffectMechanic2`,`EffectMechanic3`,`EffectImplicitTargetA1`,`EffectImplicitTargetA2`,`EffectImplicitTargetA3`,`EffectImplicitTargetB1`,`EffectImplicitTargetB2`,`EffectImplicitTargetB3`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectRadiusIndex3`,`EffectApplyAuraName1`,`EffectApplyAuraName2`,`EffectApplyAuraName3`,`EffectAmplitude1`,`EffectAmplitude2`,`EffectAmplitude3`,`EffectMultipleValue1`,`EffectMultipleValue2`,`EffectMultipleValue3`,`EffectChainTarget1`,`EffectChainTarget2`,`EffectChainTarget3`,`EffectItemType1`,`EffectItemType2`,`EffectItemType3`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectMiscValue3`,`EffectMiscValueB1`,`EffectMiscValueB2`,`EffectMiscValueB3`,`EffectTriggerSpell1`,`EffectTriggerSpell2`,`EffectTriggerSpell3`,`EffectPointsPerComboPoint1`,`EffectPointsPerComboPoint2`,`EffectPointsPerComboPoint3`,`EffectSpellClassMask1_1`,`EffectSpellClassMask1_2`,`EffectSpellClassMask1_3`,`EffectSpellClassMask2_1`,`EffectSpellClassMask2_2`,`EffectSpellClassMask2_3`,`EffectSpellClassMask3_1`,`EffectSpellClassMask3_2`,`EffectSpellClassMask3_3`,`SpellVisual`,`SpellVisual2`,`SpellIconID`,`ActiveIconID`,`SpellPriority`,`SpellName`,`SpellName2`,`SpellName3`,`SpellName4`,`SpellName5`,`SpellName6`,`SpellName7`,`SpellName8`,`SpellName9`,`SpellName10`,`SpellName11`,`SpellName12`,`SpellName13`,`SpellName14`,`SpellName15`,`SpellName16`,`Rank1`,`Rank2`,`Rank3`,`Rank4`,`Rank5`,`Rank6`,`Rank7`,`Rank8`,`Rank9`,`Rank10`,`Rank11`,`Rank12`,`Rank13`,`Rank14`,`Rank15`,`Rank16`,`ManaCostPercentage`,`StartRecoveryCategory`,`StartRecoveryTime`,`MaxTargetLevel`,`SpellFamilyName`,`SpellFamilyFlags`,`SpellFamilyFlags2`,`MaxAffectedTargets`,`DmgClass`,`PreventionType`,`StanceBarOrder`,`DmgMultiplier1`,`DmgMultiplier2`,`DmgMultiplier3`,`MinFactionId`,`MinReputation`,`RequiredAuraVision`,`TotemCategory1`,`TotemCategory2`,`AreaId`,`SchoolMask`,`RuneCostID`,`SpellMissileID`,`PowerDisplayId`,`EffectBonusCoefficient1`,`EffectBonusCoefficient2`,`EffectBonusCoefficient3`,`EffectBonusCoefficientFromAP1`,`EffectBonusCoefficientFromAP2`,`EffectBonusCoefficientFromAP3`,`SpellDescriptionVariableID`,`SpellDifficultyId`,`IsServerSide`,`AttributesServerside`,`EffectMiscServerside1`,`EffectMiscServerside2`,`EffectMiscServerside3`) SELECT '15782','0','0','0','256','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','1','0','0','0','0','0','0','101','0','0','0','0','0','0','0','0','0','0','4','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','-1','0','0','3','0','0','0','0','0','0','0','0','0','0','0','0','0','0','22','0','0','7','0','0','9','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','695','0','0','Frostsaber Cub Death','','','','','','','',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'0','0','0','0','0','0','0','0','0','0','0','1','1','1','0','0','0','0','0','0','1','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0' WHERE NOT EXISTS (SELECT 1 FROM spell_template WHERE Id=15782);

-- Restore spell 30518 from the matching core DBC and cmangos_fixes data 5603700928.
INSERT INTO spell_template (`Id`,`Category`,`Dispel`,`Mechanic`,`Attributes`,`AttributesEx`,`AttributesEx2`,`AttributesEx3`,`AttributesEx4`,`AttributesEx5`,`AttributesEx6`,`AttributesEx7`,`Stances`,`Stances2`,`StancesNot`,`StancesNot2`,`Targets`,`TargetCreatureType`,`RequiresSpellFocus`,`FacingCasterFlags`,`CasterAuraState`,`TargetAuraState`,`CasterAuraStateNot`,`TargetAuraStateNot`,`CasterAuraSpell`,`TargetAuraSpell`,`ExcludeCasterAuraSpell`,`ExcludeTargetAuraSpell`,`CastingTimeIndex`,`RecoveryTime`,`CategoryRecoveryTime`,`InterruptFlags`,`AuraInterruptFlags`,`ChannelInterruptFlags`,`ProcFlags`,`ProcChance`,`ProcCharges`,`MaxLevel`,`BaseLevel`,`SpellLevel`,`DurationIndex`,`PowerType`,`ManaCost`,`ManaCostPerlevel`,`ManaPerSecond`,`ManaPerSecondPerLevel`,`RangeIndex`,`Speed`,`ModalNextSpell`,`StackAmount`,`Totem1`,`Totem2`,`Reagent1`,`Reagent2`,`Reagent3`,`Reagent4`,`Reagent5`,`Reagent6`,`Reagent7`,`Reagent8`,`ReagentCount1`,`ReagentCount2`,`ReagentCount3`,`ReagentCount4`,`ReagentCount5`,`ReagentCount6`,`ReagentCount7`,`ReagentCount8`,`EquippedItemClass`,`EquippedItemSubClassMask`,`EquippedItemInventoryTypeMask`,`Effect1`,`Effect2`,`Effect3`,`EffectDieSides1`,`EffectDieSides2`,`EffectDieSides3`,`EffectRealPointsPerLevel1`,`EffectRealPointsPerLevel2`,`EffectRealPointsPerLevel3`,`EffectBasePoints1`,`EffectBasePoints2`,`EffectBasePoints3`,`EffectMechanic1`,`EffectMechanic2`,`EffectMechanic3`,`EffectImplicitTargetA1`,`EffectImplicitTargetA2`,`EffectImplicitTargetA3`,`EffectImplicitTargetB1`,`EffectImplicitTargetB2`,`EffectImplicitTargetB3`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectRadiusIndex3`,`EffectApplyAuraName1`,`EffectApplyAuraName2`,`EffectApplyAuraName3`,`EffectAmplitude1`,`EffectAmplitude2`,`EffectAmplitude3`,`EffectMultipleValue1`,`EffectMultipleValue2`,`EffectMultipleValue3`,`EffectChainTarget1`,`EffectChainTarget2`,`EffectChainTarget3`,`EffectItemType1`,`EffectItemType2`,`EffectItemType3`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectMiscValue3`,`EffectMiscValueB1`,`EffectMiscValueB2`,`EffectMiscValueB3`,`EffectTriggerSpell1`,`EffectTriggerSpell2`,`EffectTriggerSpell3`,`EffectPointsPerComboPoint1`,`EffectPointsPerComboPoint2`,`EffectPointsPerComboPoint3`,`EffectSpellClassMask1_1`,`EffectSpellClassMask1_2`,`EffectSpellClassMask1_3`,`EffectSpellClassMask2_1`,`EffectSpellClassMask2_2`,`EffectSpellClassMask2_3`,`EffectSpellClassMask3_1`,`EffectSpellClassMask3_2`,`EffectSpellClassMask3_3`,`SpellVisual`,`SpellVisual2`,`SpellIconID`,`ActiveIconID`,`SpellPriority`,`SpellName`,`SpellName2`,`SpellName3`,`SpellName4`,`SpellName5`,`SpellName6`,`SpellName7`,`SpellName8`,`SpellName9`,`SpellName10`,`SpellName11`,`SpellName12`,`SpellName13`,`SpellName14`,`SpellName15`,`SpellName16`,`Rank1`,`Rank2`,`Rank3`,`Rank4`,`Rank5`,`Rank6`,`Rank7`,`Rank8`,`Rank9`,`Rank10`,`Rank11`,`Rank12`,`Rank13`,`Rank14`,`Rank15`,`Rank16`,`ManaCostPercentage`,`StartRecoveryCategory`,`StartRecoveryTime`,`MaxTargetLevel`,`SpellFamilyName`,`SpellFamilyFlags`,`SpellFamilyFlags2`,`MaxAffectedTargets`,`DmgClass`,`PreventionType`,`StanceBarOrder`,`DmgMultiplier1`,`DmgMultiplier2`,`DmgMultiplier3`,`MinFactionId`,`MinReputation`,`RequiredAuraVision`,`TotemCategory1`,`TotemCategory2`,`AreaId`,`SchoolMask`,`RuneCostID`,`SpellMissileID`,`PowerDisplayId`,`EffectBonusCoefficient1`,`EffectBonusCoefficient2`,`EffectBonusCoefficient3`,`EffectBonusCoefficientFromAP1`,`EffectBonusCoefficientFromAP2`,`EffectBonusCoefficientFromAP3`,`SpellDescriptionVariableID`,`SpellDifficultyId`,`IsServerSide`,`AttributesServerside`,`EffectMiscServerside1`,`EffectMiscServerside2`,`EffectMiscServerside3`) SELECT '30518','0','0','0','545259904','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','1','0','0','0','0','0','0','101','0','0','0','0','0','0','0','0','0','0','1','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','-1','-1','0','3','0','0','1','0','0','0','0','0','0','0','0','0','0','0','22','0','0','30','0','0','9','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','38','0','0','Avenger Trigger Death','','','','','','','',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'0','0','0','0','0','0','0','0','0','0','0','1','1','1','0','0','0','0','0','0','1','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0' WHERE NOT EXISTS (SELECT 1 FROM spell_template WHERE Id=30518);

-- Restore spell 36485 from the matching core DBC and cmangos_fixes data 5603700928.
INSERT INTO spell_template (`Id`,`Category`,`Dispel`,`Mechanic`,`Attributes`,`AttributesEx`,`AttributesEx2`,`AttributesEx3`,`AttributesEx4`,`AttributesEx5`,`AttributesEx6`,`AttributesEx7`,`Stances`,`Stances2`,`StancesNot`,`StancesNot2`,`Targets`,`TargetCreatureType`,`RequiresSpellFocus`,`FacingCasterFlags`,`CasterAuraState`,`TargetAuraState`,`CasterAuraStateNot`,`TargetAuraStateNot`,`CasterAuraSpell`,`TargetAuraSpell`,`ExcludeCasterAuraSpell`,`ExcludeTargetAuraSpell`,`CastingTimeIndex`,`RecoveryTime`,`CategoryRecoveryTime`,`InterruptFlags`,`AuraInterruptFlags`,`ChannelInterruptFlags`,`ProcFlags`,`ProcChance`,`ProcCharges`,`MaxLevel`,`BaseLevel`,`SpellLevel`,`DurationIndex`,`PowerType`,`ManaCost`,`ManaCostPerlevel`,`ManaPerSecond`,`ManaPerSecondPerLevel`,`RangeIndex`,`Speed`,`ModalNextSpell`,`StackAmount`,`Totem1`,`Totem2`,`Reagent1`,`Reagent2`,`Reagent3`,`Reagent4`,`Reagent5`,`Reagent6`,`Reagent7`,`Reagent8`,`ReagentCount1`,`ReagentCount2`,`ReagentCount3`,`ReagentCount4`,`ReagentCount5`,`ReagentCount6`,`ReagentCount7`,`ReagentCount8`,`EquippedItemClass`,`EquippedItemSubClassMask`,`EquippedItemInventoryTypeMask`,`Effect1`,`Effect2`,`Effect3`,`EffectDieSides1`,`EffectDieSides2`,`EffectDieSides3`,`EffectRealPointsPerLevel1`,`EffectRealPointsPerLevel2`,`EffectRealPointsPerLevel3`,`EffectBasePoints1`,`EffectBasePoints2`,`EffectBasePoints3`,`EffectMechanic1`,`EffectMechanic2`,`EffectMechanic3`,`EffectImplicitTargetA1`,`EffectImplicitTargetA2`,`EffectImplicitTargetA3`,`EffectImplicitTargetB1`,`EffectImplicitTargetB2`,`EffectImplicitTargetB3`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectRadiusIndex3`,`EffectApplyAuraName1`,`EffectApplyAuraName2`,`EffectApplyAuraName3`,`EffectAmplitude1`,`EffectAmplitude2`,`EffectAmplitude3`,`EffectMultipleValue1`,`EffectMultipleValue2`,`EffectMultipleValue3`,`EffectChainTarget1`,`EffectChainTarget2`,`EffectChainTarget3`,`EffectItemType1`,`EffectItemType2`,`EffectItemType3`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectMiscValue3`,`EffectMiscValueB1`,`EffectMiscValueB2`,`EffectMiscValueB3`,`EffectTriggerSpell1`,`EffectTriggerSpell2`,`EffectTriggerSpell3`,`EffectPointsPerComboPoint1`,`EffectPointsPerComboPoint2`,`EffectPointsPerComboPoint3`,`EffectSpellClassMask1_1`,`EffectSpellClassMask1_2`,`EffectSpellClassMask1_3`,`EffectSpellClassMask2_1`,`EffectSpellClassMask2_2`,`EffectSpellClassMask2_3`,`EffectSpellClassMask3_1`,`EffectSpellClassMask3_2`,`EffectSpellClassMask3_3`,`SpellVisual`,`SpellVisual2`,`SpellIconID`,`ActiveIconID`,`SpellPriority`,`SpellName`,`SpellName2`,`SpellName3`,`SpellName4`,`SpellName5`,`SpellName6`,`SpellName7`,`SpellName8`,`SpellName9`,`SpellName10`,`SpellName11`,`SpellName12`,`SpellName13`,`SpellName14`,`SpellName15`,`SpellName16`,`Rank1`,`Rank2`,`Rank3`,`Rank4`,`Rank5`,`Rank6`,`Rank7`,`Rank8`,`Rank9`,`Rank10`,`Rank11`,`Rank12`,`Rank13`,`Rank14`,`Rank15`,`Rank16`,`ManaCostPercentage`,`StartRecoveryCategory`,`StartRecoveryTime`,`MaxTargetLevel`,`SpellFamilyName`,`SpellFamilyFlags`,`SpellFamilyFlags2`,`MaxAffectedTargets`,`DmgClass`,`PreventionType`,`StanceBarOrder`,`DmgMultiplier1`,`DmgMultiplier2`,`DmgMultiplier3`,`MinFactionId`,`MinReputation`,`RequiredAuraVision`,`TotemCategory1`,`TotemCategory2`,`AreaId`,`SchoolMask`,`RuneCostID`,`SpellMissileID`,`PowerDisplayId`,`EffectBonusCoefficient1`,`EffectBonusCoefficient2`,`EffectBonusCoefficient3`,`EffectBonusCoefficientFromAP1`,`EffectBonusCoefficientFromAP2`,`EffectBonusCoefficientFromAP3`,`SpellDescriptionVariableID`,`SpellDifficultyId`,`IsServerSide`,`AttributesServerside`,`EffectMiscServerside1`,`EffectMiscServerside2`,`EffectMiscServerside3`) SELECT '36485','0','0','0','545259904','1024','4','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','1','0','0','0','0','0','0','101','0','0','0','0','0','0','0','0','0','0','4','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','-1','-1','0','3','0','0','1','0','0','0','0','0','0','0','0','0','0','0','38','0','0','0','0','0','9','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','38','0','0','Avenger Trigger Death','','','','','','','',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'0','0','0','0','0','0','0','0','0','0','0','1','1','1','0','0','0','0','0','0','1','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0' WHERE NOT EXISTS (SELECT 1 FROM spell_template WHERE Id=36485);

-- Restore spell 38687 from the matching core DBC and cmangos_fixes data 5603700928.
INSERT INTO spell_template (`Id`,`Category`,`Dispel`,`Mechanic`,`Attributes`,`AttributesEx`,`AttributesEx2`,`AttributesEx3`,`AttributesEx4`,`AttributesEx5`,`AttributesEx6`,`AttributesEx7`,`Stances`,`Stances2`,`StancesNot`,`StancesNot2`,`Targets`,`TargetCreatureType`,`RequiresSpellFocus`,`FacingCasterFlags`,`CasterAuraState`,`TargetAuraState`,`CasterAuraStateNot`,`TargetAuraStateNot`,`CasterAuraSpell`,`TargetAuraSpell`,`ExcludeCasterAuraSpell`,`ExcludeTargetAuraSpell`,`CastingTimeIndex`,`RecoveryTime`,`CategoryRecoveryTime`,`InterruptFlags`,`AuraInterruptFlags`,`ChannelInterruptFlags`,`ProcFlags`,`ProcChance`,`ProcCharges`,`MaxLevel`,`BaseLevel`,`SpellLevel`,`DurationIndex`,`PowerType`,`ManaCost`,`ManaCostPerlevel`,`ManaPerSecond`,`ManaPerSecondPerLevel`,`RangeIndex`,`Speed`,`ModalNextSpell`,`StackAmount`,`Totem1`,`Totem2`,`Reagent1`,`Reagent2`,`Reagent3`,`Reagent4`,`Reagent5`,`Reagent6`,`Reagent7`,`Reagent8`,`ReagentCount1`,`ReagentCount2`,`ReagentCount3`,`ReagentCount4`,`ReagentCount5`,`ReagentCount6`,`ReagentCount7`,`ReagentCount8`,`EquippedItemClass`,`EquippedItemSubClassMask`,`EquippedItemInventoryTypeMask`,`Effect1`,`Effect2`,`Effect3`,`EffectDieSides1`,`EffectDieSides2`,`EffectDieSides3`,`EffectRealPointsPerLevel1`,`EffectRealPointsPerLevel2`,`EffectRealPointsPerLevel3`,`EffectBasePoints1`,`EffectBasePoints2`,`EffectBasePoints3`,`EffectMechanic1`,`EffectMechanic2`,`EffectMechanic3`,`EffectImplicitTargetA1`,`EffectImplicitTargetA2`,`EffectImplicitTargetA3`,`EffectImplicitTargetB1`,`EffectImplicitTargetB2`,`EffectImplicitTargetB3`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectRadiusIndex3`,`EffectApplyAuraName1`,`EffectApplyAuraName2`,`EffectApplyAuraName3`,`EffectAmplitude1`,`EffectAmplitude2`,`EffectAmplitude3`,`EffectMultipleValue1`,`EffectMultipleValue2`,`EffectMultipleValue3`,`EffectChainTarget1`,`EffectChainTarget2`,`EffectChainTarget3`,`EffectItemType1`,`EffectItemType2`,`EffectItemType3`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectMiscValue3`,`EffectMiscValueB1`,`EffectMiscValueB2`,`EffectMiscValueB3`,`EffectTriggerSpell1`,`EffectTriggerSpell2`,`EffectTriggerSpell3`,`EffectPointsPerComboPoint1`,`EffectPointsPerComboPoint2`,`EffectPointsPerComboPoint3`,`EffectSpellClassMask1_1`,`EffectSpellClassMask1_2`,`EffectSpellClassMask1_3`,`EffectSpellClassMask2_1`,`EffectSpellClassMask2_2`,`EffectSpellClassMask2_3`,`EffectSpellClassMask3_1`,`EffectSpellClassMask3_2`,`EffectSpellClassMask3_3`,`SpellVisual`,`SpellVisual2`,`SpellIconID`,`ActiveIconID`,`SpellPriority`,`SpellName`,`SpellName2`,`SpellName3`,`SpellName4`,`SpellName5`,`SpellName6`,`SpellName7`,`SpellName8`,`SpellName9`,`SpellName10`,`SpellName11`,`SpellName12`,`SpellName13`,`SpellName14`,`SpellName15`,`SpellName16`,`Rank1`,`Rank2`,`Rank3`,`Rank4`,`Rank5`,`Rank6`,`Rank7`,`Rank8`,`Rank9`,`Rank10`,`Rank11`,`Rank12`,`Rank13`,`Rank14`,`Rank15`,`Rank16`,`ManaCostPercentage`,`StartRecoveryCategory`,`StartRecoveryTime`,`MaxTargetLevel`,`SpellFamilyName`,`SpellFamilyFlags`,`SpellFamilyFlags2`,`MaxAffectedTargets`,`DmgClass`,`PreventionType`,`StanceBarOrder`,`DmgMultiplier1`,`DmgMultiplier2`,`DmgMultiplier3`,`MinFactionId`,`MinReputation`,`RequiredAuraVision`,`TotemCategory1`,`TotemCategory2`,`AreaId`,`SchoolMask`,`RuneCostID`,`SpellMissileID`,`PowerDisplayId`,`EffectBonusCoefficient1`,`EffectBonusCoefficient2`,`EffectBonusCoefficient3`,`EffectBonusCoefficientFromAP1`,`EffectBonusCoefficientFromAP2`,`EffectBonusCoefficientFromAP3`,`SpellDescriptionVariableID`,`SpellDifficultyId`,`IsServerSide`,`AttributesServerside`,`EffectMiscServerside1`,`EffectMiscServerside2`,`EffectMiscServerside3`) SELECT '38687','0','0','0','256','268435456','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','1','0','0','0','0','0','0','101','0','0','0','0','21','0','0','0','0','0','1','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','-1','0','0','6','0','0','1','0','0','0','0','0','2','0','0','0','0','0','1','0','0','0','0','0','0','0','0','139','0','0','0','0','0','0','0','0','0','0','0','0','0','0','1028','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','1','0','0','Exorcising the Trees: Force Reaction','','','','','','','',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'0','0','0','0','0','0','0','0','0','0','0','1','0','0','0','0','0','0','0','0','1','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0','0' WHERE NOT EXISTS (SELECT 1 FROM spell_template WHERE Id=38687);

-- Match sql/scriptdev2/spell.sql for 1515
INSERT INTO spell_scripts (Id,ScriptName) SELECT 1515,'spell_tame_beast' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=1515) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=1515);

-- Match sql/scriptdev2/spell.sql for 5246
INSERT INTO spell_scripts (Id,ScriptName) SELECT 5246,'spell_intimidating_shout' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=5246) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=5246);

-- Match sql/scriptdev2/spell.sql for 15782
INSERT INTO spell_scripts (Id,ScriptName) SELECT 15782,'spell_tribal_death' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=15782) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=15782);

-- Match sql/scriptdev2/spell.sql for 16380
INSERT INTO spell_scripts (Id,ScriptName) SELECT 16380,'spell_detect_through_invisibility_mob' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=16380) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=16380);

-- Match sql/scriptdev2/spell.sql for 19134
INSERT INTO spell_scripts (Id,ScriptName) SELECT 19134,'spell_intimidating_shout' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=19134) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=19134);

-- Match sql/scriptdev2/spell.sql for 30753
INSERT INTO spell_scripts (Id,ScriptName) SELECT 30753,'spell_red_riding_hood_fixate' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=30753) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=30753);

-- Match sql/scriptdev2/spell.sql for 30769
INSERT INTO spell_scripts (Id,ScriptName) SELECT 30769,'spell_pick_red_ridding_hood' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=30769) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=30769);

-- Match sql/scriptdev2/spell.sql for 32811
INSERT INTO spell_scripts (Id,ScriptName) SELECT 32811,'spell_detect_through_invisibility_mob' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=32811) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=32811);

-- Match sql/scriptdev2/spell.sql for 32943
INSERT INTO spell_scripts (Id,ScriptName) SELECT 32943,'spell_detect_through_invisibility_mob' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=32943) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=32943);

-- Match sql/scriptdev2/spell.sql for 33789
INSERT INTO spell_scripts (Id,ScriptName) SELECT 33789,'spell_intimidating_shout' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=33789) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=33789);

-- Match sql/scriptdev2/spell.sql for 34168
INSERT INTO spell_scripts (Id,ScriptName) SELECT 34168,'spell_spore_cloud_underbog' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=34168) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=34168);

-- Match sql/scriptdev2/spell.sql for 34520
INSERT INTO spell_scripts (Id,ScriptName) SELECT 34520,'spell_elemental_power_extractor' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=34520) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=34520);

-- Match sql/scriptdev2/spell.sql for 35268
INSERT INTO spell_scripts (Id,ScriptName) SELECT 35268,'spell_raging_flames_inferno' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=35268) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=35268);

-- Match sql/scriptdev2/spell.sql for 36485
INSERT INTO spell_scripts (Id,ScriptName) SELECT 36485,'spell_avenger_trigger_detonation' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=36485) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=36485);

-- Match sql/scriptdev2/spell.sql for 38945
INSERT INTO spell_scripts (Id,ScriptName) SELECT 38945,'spell_intimidating_shout' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=38945) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=38945);

-- Match sql/scriptdev2/spell.sql for 39346
INSERT INTO spell_scripts (Id,ScriptName) SELECT 39346,'spell_raging_flames_inferno' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=39346) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=39346);

-- Match sql/scriptdev2/spell.sql for 41467
INSERT INTO spell_scripts (Id,ScriptName) SELECT 41467,'spell_judgement_gathios' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=41467) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=41467);

-- Match sql/scriptdev2/spell.sql for 41545
INSERT INTO spell_scripts (Id,ScriptName) SELECT 41545,'spell_soul_scream' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=41545) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=41545);

-- Match sql/scriptdev2/spell.sql for 61887
INSERT INTO spell_scripts (Id,ScriptName) SELECT 61887,'spell_lightning_tendrils' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=61887) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=61887);

-- Match sql/scriptdev2/spell.sql for 61888
INSERT INTO spell_scripts (Id,ScriptName) SELECT 61888,'spell_overwhelming_power' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=61888) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=61888);

-- Match sql/scriptdev2/spell.sql for 61900
INSERT INTO spell_scripts (Id,ScriptName) SELECT 61900,'spell_electrical_charge_council' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=61900) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=61900);

-- Match sql/scriptdev2/spell.sql for 61915
INSERT INTO spell_scripts (Id,ScriptName) SELECT 61915,'spell_lightning_whirl_trigger' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=61915) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=61915);

-- Match sql/scriptdev2/spell.sql for 61920
INSERT INTO spell_scripts (Id,ScriptName) SELECT 61920,'spell_supercharge_iron_council' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=61920) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=61920);

-- Match sql/scriptdev2/spell.sql for 62019
INSERT INTO spell_scripts (Id,ScriptName) SELECT 62019,'spell_rune_of_summoning_molgeim' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=62019) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=62019);

-- Match sql/scriptdev2/spell.sql for 62269
INSERT INTO spell_scripts (Id,ScriptName) SELECT 62269,'spell_rune_of_death_iron_council' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=62269) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=62269);

-- Match sql/scriptdev2/spell.sql for 62273
INSERT INTO spell_scripts (Id,ScriptName) SELECT 62273,'spell_rune_of_summoning_iron_council' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=62273) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=62273);

-- Match sql/scriptdev2/spell.sql for 62535
INSERT INTO spell_scripts (Id,ScriptName) SELECT 62535,'spell_berserk_iron_council' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=62535) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=62535);

-- Match sql/scriptdev2/spell.sql for 63483
INSERT INTO spell_scripts (Id,ScriptName) SELECT 63483,'spell_lightning_whirl_trigger' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=63483) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=63483);

-- Match sql/scriptdev2/spell.sql for 63486
INSERT INTO spell_scripts (Id,ScriptName) SELECT 63486,'spell_lightning_tendrils' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=63486) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=63486);

-- Match sql/scriptdev2/spell.sql for 63490
INSERT INTO spell_scripts (Id,ScriptName) SELECT 63490,'spell_rune_of_death_iron_council' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=63490) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=63490);

-- Match sql/scriptdev2/spell.sql for 63513
INSERT INTO spell_scripts (Id,ScriptName) SELECT 63513,'spell_rune_of_power_council' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=63513) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=63513);

-- Match sql/scriptdev2/spell.sql for 64637
INSERT INTO spell_scripts (Id,ScriptName) SELECT 64637,'spell_overwhelming_power' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=64637) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=64637);

-- Match sql/scriptdev2/spell.sql for 64641
INSERT INTO spell_scripts (Id,ScriptName) SELECT 64641,'spell_static_disruption' WHERE EXISTS (SELECT 1 FROM spell_template WHERE Id=64641) AND NOT EXISTS (SELECT 1 FROM spell_scripts WHERE Id=64641);
