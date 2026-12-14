-- ============================================================================
-- mod-twow-ptr: Creature Templates Migration
-- Adds PTR Master Gearing NPC (2000100), Consumables Vendor (2000101),
-- and Boss Dummy Loot Generator (1001000).
-- ============================================================================

-- 1. PTR Master Gearing NPC: Keklord Faelan Tordring
DELETE FROM `creature_template` WHERE `entry` = 2000100;
INSERT INTO `creature_template`
  (`entry`, `name`, `subname`, `display_id1`, `display_scale1`, `display_probability1`, `display_total_probability`,
   `faction`, `npc_flags`, `gossip_menu_id`,
   `level_min`, `level_max`, `health_multiplier`, `mana_multiplier`, `armor_multiplier`, `damage_multiplier`,
   `unit_class`, `type`, `speed_walk`, `speed_run`, `base_attack_time`, `ranged_attack_time`,
   `movement_type`, `inhabit_type`, `ai_name`, `script_name`)
VALUES
  (2000100, 'Keklord Faelan Tordring', 'PTR Testing Master', 10341, 1.0, 100, 100,
   35, 1, 0,
   60, 60, 1.0, 1.0, 1.0, 1.0,
   1, 7, 1.0, 1.14, 1000, 3700,
   0, 3, '', 'ptr_master_npc');

-- 2. PTR Consumables Vendor: Turtle (npc_flags = 4: UNIT_NPC_FLAG_VENDOR)
DELETE FROM `creature_template` WHERE `entry` = 2000101;
INSERT INTO `creature_template`
  (`entry`, `name`, `subname`, `display_id1`, `display_scale1`, `display_probability1`, `display_total_probability`,
   `faction`, `npc_flags`, `gossip_menu_id`,
   `level_min`, `level_max`, `health_multiplier`, `mana_multiplier`, `armor_multiplier`, `damage_multiplier`,
   `unit_class`, `type`, `speed_walk`, `speed_run`, `base_attack_time`, `ranged_attack_time`,
   `movement_type`, `inhabit_type`, `ai_name`, `script_name`)
VALUES
  (2000101, 'Turtle', 'PTR Consumables Vendor', 16259, 0.25, 100, 100,
   35, 4, 0,
   60, 60, 1.0, 1.0, 1.0, 1.0,
   1, 7, 1.0, 1.14, 1000, 3700,
   0, 3, '', 'ptr_vendor_npc');

-- 3. Boss Dummy Loot Generator
DELETE FROM `creature_template` WHERE `entry` = 1001000;
INSERT INTO `creature_template`
  (`entry`, `name`, `subname`, `display_id1`, `display_scale1`, `display_probability1`, `display_total_probability`,
   `faction`, `npc_flags`, `gossip_menu_id`,
   `level_min`, `level_max`, `health_multiplier`, `mana_multiplier`, `armor_multiplier`, `damage_multiplier`,
   `unit_class`, `type`, `speed_walk`, `speed_run`, `base_attack_time`, `ranged_attack_time`,
   `movement_type`, `inhabit_type`, `ai_name`, `script_name`)
VALUES
  (1001000, 'Loot Helper Dummy', 'Simulated Boss Drop', 10341, 0.75, 100, 100,
   35, 1, 0,
   60, 60, 1.0, 1.0, 1.0, 1.0,
   1, 7, 1.0, 1.14, 2000, 2000,
   0, 3, '', 'ptr_loot_helper');
