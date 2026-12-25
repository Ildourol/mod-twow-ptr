-- ============================================================================
-- mod-twow-ptr: Creature Templates Migration
-- Adds PTR Master Gearing NPC (7300100), Consumables Vendor (7300101),
-- and Boss Dummy Loot Generator (7300102).
--
-- IDs live in the module's reserved 7300100-7300145 block, away from core
-- Turtle entries (1001000 is the core GM Loot Helper, 22000/22001 are the
-- core PTR helper/vendor). Deletes only touch patch 0 rows owned by this module.
-- ============================================================================

-- 1. PTR Master Gearing NPC: Keklord Faelan Tordring
DELETE FROM `creature_template` WHERE `entry` = 7300100 AND `patch` = 0;
INSERT INTO `creature_template`
  (`entry`, `patch`, `name`, `subname`, `display_id1`, `display_scale1`, `display_probability1`, `display_total_probability`,
   `faction`, `npc_flags`, `gossip_menu_id`,
   `level_min`, `level_max`, `health_multiplier`, `mana_multiplier`, `armor_multiplier`, `damage_multiplier`,
   `unit_class`, `type`, `speed_walk`, `speed_run`, `base_attack_time`, `ranged_attack_time`,
   `movement_type`, `inhabit_type`, `ai_name`, `script_name`)
VALUES
  (7300100, 0, 'Keklord Faelan Tordring', 'PTR Testing Master', 10341, 1.0, 100, 100,
   35, 1, 0,
   60, 60, 1.0, 1.0, 1.0, 1.0,
   1, 7, 1.0, 1.14, 1000, 3700,
   0, 3, '', 'ptr_master_npc');

-- 2. PTR Consumables Vendor: Turtle (npc_flags = 4: UNIT_NPC_FLAG_VENDOR)
DELETE FROM `creature_template` WHERE `entry` = 7300101 AND `patch` = 0;
INSERT INTO `creature_template`
  (`entry`, `patch`, `name`, `subname`, `display_id1`, `display_scale1`, `display_probability1`, `display_total_probability`,
   `faction`, `npc_flags`, `gossip_menu_id`,
   `level_min`, `level_max`, `health_multiplier`, `mana_multiplier`, `armor_multiplier`, `damage_multiplier`,
   `unit_class`, `type`, `speed_walk`, `speed_run`, `base_attack_time`, `ranged_attack_time`,
   `movement_type`, `inhabit_type`, `ai_name`, `script_name`)
VALUES
  (7300101, 0, 'Turtle', 'PTR Consumables Vendor', 16259, 0.25, 100, 100,
   35, 4, 0,
   60, 60, 1.0, 1.0, 1.0, 1.0,
   1, 7, 1.0, 1.14, 1000, 3700,
   0, 3, '', 'ptr_vendor_npc');

-- 3. Boss Dummy Loot Generator
DELETE FROM `creature_template` WHERE `entry` = 7300102 AND `patch` = 0;
INSERT INTO `creature_template`
  (`entry`, `patch`, `name`, `subname`, `display_id1`, `display_scale1`, `display_probability1`, `display_total_probability`,
   `faction`, `npc_flags`, `gossip_menu_id`,
   `level_min`, `level_max`, `health_multiplier`, `mana_multiplier`, `armor_multiplier`, `damage_multiplier`,
   `unit_class`, `type`, `speed_walk`, `speed_run`, `base_attack_time`, `ranged_attack_time`,
   `movement_type`, `inhabit_type`, `ai_name`, `script_name`)
VALUES
  (7300102, 0, 'Loot Helper Dummy', 'Simulated Boss Drop', 10341, 0.75, 100, 100,
   35, 1, 0,
   60, 60, 1.0, 1.0, 1.0, 1.0,
   1, 7, 1.0, 1.14, 2000, 2000,
   0, 3, '', 'ptr_loot_helper');
