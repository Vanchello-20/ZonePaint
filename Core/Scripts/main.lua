
local function log(s)print("[ZP] "..tostring(s).."\n")end
local function valid(o)return o and o:IsValid() end
local function same(a,b)return valid(a) and valid(b) and a:GetAddress()==b:GetAddress() end
local function name(o)return valid(o) and o:GetFullName() or "-" end
local function try(f)local ok,r=pcall(f);if ok then return r end end
local function exists(path)
 local f=io.open(path,"rb")
 if f then f:close();return true end
 return false
end
local function modPath()
 local src=debug and debug.getinfo and debug.getinfo(1,"S").source or ""
 local path=src:gsub("\\","/"):gsub("^@",""):match("^(.*[/])[Ss]cripts/[^/]+$")
 if path and exists(path.."Sync/sync.py") then return path end
 for _,p in ipairs({"ue4ss/Mods/ZonePaint/","Mods/ZonePaint/","Stalker2/Binaries/Win64/ue4ss/Mods/ZonePaint/","../ue4ss/Mods/ZonePaint/"}) do
  if exists(p.."Sync/sync.py") then return p end
 end
end
local base=modPath()
if not base then log("ZonePaint folder not found");return end
local localData=os.getenv("LOCALAPPDATA")
if not localData then log("LOCALAPPDATA unavailable");return end
local state=localData.."/Stalker2/Saved/ZonePaint-"
local function getfile(n)
 local f=io.open(state..n,"rb");if not f then return "" end
 local r=f:read("*a");f:close();return r
end
if getfile("disabled.flag")~="" then log("disabled");return end
local H=require("UEHelpers")
local lang={ru=false}
local function readLanguage()
 local tag=try(function()
  local lib=StaticFindObject("/Script/Engine.Default__KismetInternationalizationLibrary")
  if not valid(lib) then return end
  local value=lib:GetCurrentLanguage()
  return type(value)=="string" and value or value:ToString()
 end)
 local code=(tag or ""):lower():match("^([a-z]+)")
 lang.ru=code=="ru"
 if lang.tag~=tag or not lang.logged then
  log("Text language "..(tag or "unavailable").." / ZonePaint "..(lang.ru and "ru" or "en"))
  lang.logged=true;lang.tag=tag
 end
end
local function tr(ru,en) return lang.ru and ru or en end
local function heading(open)
 return tr("РАСЦВЕТКИ                         ","WEAPON SKINS                    ")..(open and "–" or "+")
end
local earlyGuns={["GunAK74_Korshunov_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AK74/T_inv_w_ak74_body.T_inv_w_ak74_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AK74/T_inv_w_ak74_body_upgrade.T_inv_w_ak74_body_upgrade"},["kind"]="GunAK74_Korshunov_ST",["label"]="АКМ-74С",["parts"]={["sm_wpn_ak74_sm_magazine_tab"]=true,["sm_wpn_ak74_sm_offset"]=true,["sm_wpn_ak74_sm_ring"]=true,["sm_wpn_ak74_sm_selector_plate"]=true,["sm_wpn_ak74_sm_shutter"]=true,["sm_wpn_ak74_sm_trigger"]=true},["skeletal"]="sk_ak74",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/textures/t_ar_ak74_korshun_1id_d.t_ar_ak74_korshun_1id_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/Textures/T_ar_ak74_korshun_1ID_D.T_ar_ak74_korshun_1ID_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/textures/t_ar_ak74_korshun_2id_d.t_ar_ak74_korshun_2id_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/Textures/T_ar_ak74_korshun_2ID_D.T_ar_ak74_korshun_2ID_D"}},["GunAK74_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AK74/T_inv_w_ak74_body.T_inv_w_ak74_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AK74/T_inv_w_ak74_body_upgrade.T_inv_w_ak74_body_upgrade"},["kind"]="GunAK74_ST",["label"]="АКМ-74С",["parts"]={["sm_wpn_ak74_sm_magazine_tab"]=true,["sm_wpn_ak74_sm_offset"]=true,["sm_wpn_ak74_sm_ring"]=true,["sm_wpn_ak74_sm_selector_plate"]=true,["sm_wpn_ak74_sm_shutter"]=true,["sm_wpn_ak74_sm_trigger"]=true},["skeletal"]="sk_ak74",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/textures/t_ar_ak74_1id_d.t_ar_ak74_1id_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/Textures/T_ar_ak74_1ID_D.T_ar_ak74_1ID_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/textures/t_ar_ak74_2id_d.t_ar_ak74_2id_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/Textures/T_ar_ak74_2ID_D.T_ar_ak74_2ID_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/textures/t_ar_ak_mag_d.t_ar_ak_mag_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/Textures/T_ar_ak_mag_D.T_ar_ak_mag_D"}},["GunAK74_Strelok_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AK74/T_inv_w_ak74_body.T_inv_w_ak74_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AK74/T_inv_w_ak74_body_upgrade.T_inv_w_ak74_body_upgrade"},["kind"]="GunAK74_Strelok_ST",["label"]="АКМ-74С",["parts"]={["sm_wpn_ak74_sm_magazine_tab"]=true,["sm_wpn_ak74_sm_offset"]=true,["sm_wpn_ak74_sm_ring"]=true,["sm_wpn_ak74_sm_selector_plate"]=true,["sm_wpn_ak74_sm_shutter"]=true,["sm_wpn_ak74_sm_trigger"]=true},["skeletal"]="sk_ak74",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/textures/t_ar_ak74_1id_d.t_ar_ak74_1id_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/Textures/T_ar_ak74_1ID_D.T_ar_ak74_1ID_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/textures/t_ar_ak74_2id_d.t_ar_ak74_2id_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/Textures/T_ar_ak74_2ID_D.T_ar_ak74_2ID_D"}},["GunAK9_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AK74/T_Inv_W_AK-9_Body_01.T_Inv_W_AK-9_Body_01",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AK74/T_Inv_W_AK-9_Body_01_upgrade.T_Inv_W_AK-9_Body_01_upgrade"},["kind"]="GunAK9_ST",["label"]="АКМ-9Б",["parts"]={["sm_wpn_ak74_sm_magazine_tab"]=true,["sm_wpn_ak74_sm_ring"]=true,["sm_wpn_ak74_sm_selector_plate"]=true,["sm_wpn_ak74_sm_shutter"]=true,["sm_wpn_ak74_sm_trigger"]=true,["sm_wpn_ak9_sm_offset"]=true},["skeletal"]="sk_ak74",["stock"]={["texture2d /game/_dlc1/weapons/assaultrifles/ar_ak74/skins/ak9/textures/t_wpn_ak9_skin9x39_1id_d.t_wpn_ak9_skin9x39_1id_d"]="/Game/_DLC1/Weapons/AssaultRifles/ar_AK74/Skins/AK9/Textures/T_Wpn_Ak9_Skin9x39_1ID_D.T_Wpn_Ak9_Skin9x39_1ID_D",["texture2d /game/_dlc1/weapons/assaultrifles/ar_ak74/skins/ak9/textures/t_wpn_ak9_skin9x39_2id_d.t_wpn_ak9_skin9x39_2id_d"]="/Game/_DLC1/Weapons/AssaultRifles/ar_AK74/Skins/AK9/Textures/T_Wpn_Ak9_Skin9x39_2ID_D.T_Wpn_Ak9_Skin9x39_2ID_D"}},["GunAKU_PP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AKU/T_inv_w_aku_body.T_inv_w_aku_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AKU/T_inv_w_aku_body_upgrade.T_inv_w_aku_body_upgrade"},["kind"]="GunAKU_PP",["label"]="АКМ-74У",["parts"]={["sm_wpn_aku_sm_belt"]=true,["sm_wpn_aku_sm_magazine_tab"]=true,["sm_wpn_aku_sm_offset"]=true,["sm_wpn_aku_sm_selector"]=true,["sm_wpn_aku_sm_shutter"]=true,["sm_wpn_aku_sm_trigger"]=true},["skeletal"]="sk_aku",["stock"]={["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/pp_aku/textures/t_smg_aksu_d.t_smg_aksu_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/pp_aku/Textures/T_smg_aksu_D.T_smg_aksu_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/textures/t_ar_ak_mag_d.t_ar_ak_mag_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/Textures/T_ar_ak_mag_D.T_ar_ak_mag_D"}},["GunAPB_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/APB/T_inv_w_apb_body.T_inv_w_apb_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/APB/T_inv_w_apb_body_upgrade.T_inv_w_apb_body_upgrade"},["kind"]="GunAPB_HG",["label"]="АПБС",["parts"]={["sm_wpn_apb_sm_delay"]=true,["sm_wpn_apb_sm_hammer"]=true,["sm_wpn_apb_sm_offset"]=true,["sm_wpn_apb_sm_safety"]=true,["sm_wpn_apb_sm_slide"]=true,["sm_wpn_apb_sm_trigger"]=true},["skeletal"]="sk_apb",["stock"]={["texture2d /game/_stalker_2/weapons/pistol/p_apb/textures/t_p_apb_d.t_p_apb_d"]="/Game/_Stalker_2/weapons/pistol/p_apb/Textures/T_p_apb_D.T_p_apb_D"}},["GunArevLight_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Arev/T_inv_w_arev_light_body.T_inv_w_arev_light_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Arev/T_inv_w_arev_light_body_upgrade.T_inv_w_arev_light_body_upgrade"},["kind"]="GunArevLight_AR",["label"]="Leichtfuchs",["parts"]={["sm_arev_base_sm_bolt"]=true,["sm_arev_base_sm_bolt_charging_handle"]=true,["sm_arev_base_sm_bolt_charging_handle_part"]=true,["sm_arev_base_sm_bolt_lock"]=true,["sm_arev_base_sm_clip_latch"]=true,["sm_arev_base_sm_magazine_tab"]=true,["sm_arev_base_sm_safety"]=true,["sm_arev_base_sm_trigger"]=true,["sm_arevlight_base_sm_offset"]=true,["sm_wpn_arev_stock_03"]=true,["sm_wpn_arevlight_handguard_01"]=true},["skeletal"]="sk_arev",["stock"]={["texture2d /game/_dlc1/weapons/assaultrifles/ar_arev/skins/arevlight/textures/t_wpn_arev_skinlight_barrel_01_d.t_wpn_arev_skinlight_barrel_01_d"]="/Game/_DLC1/Weapons/AssaultRifles/ar_Arev/Skins/ArevLight/Textures/T_Wpn_Arev_SkinLight_Barrel_01_D.T_Wpn_Arev_SkinLight_Barrel_01_D",["texture2d /game/_dlc1/weapons/assaultrifles/ar_arev/skins/arevlight/textures/t_wpn_arev_skinlight_lower_01_d.t_wpn_arev_skinlight_lower_01_d"]="/Game/_DLC1/Weapons/AssaultRifles/ar_Arev/Skins/ArevLight/Textures/T_Wpn_Arev_SkinLight_Lower_01_D.T_Wpn_Arev_SkinLight_Lower_01_D",["texture2d /game/_dlc1/weapons/assaultrifles/ar_arev/skins/arevlight/textures/t_wpn_arev_skinlight_upper_01_d.t_wpn_arev_skinlight_upper_01_d"]="/Game/_DLC1/Weapons/AssaultRifles/ar_Arev/Skins/ArevLight/Textures/T_Wpn_Arev_SkinLight_Upper_01_D.T_Wpn_Arev_SkinLight_Upper_01_D"}},["GunArevPrecise_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Arev/T_inv_w_arev_precise_body.T_inv_w_arev_precise_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Arev/T_inv_w_arev_precise_body_upgrade.T_inv_w_arev_precise_body_upgrade"},["kind"]="GunArevPrecise_AR",["label"]="Jagerblick",["parts"]={["sm_arev_base_sm_bolt"]=true,["sm_arev_base_sm_bolt_charging_handle"]=true,["sm_arev_base_sm_bolt_charging_handle_part"]=true,["sm_arev_base_sm_bolt_lock"]=true,["sm_arev_base_sm_clip_latch"]=true,["sm_arev_base_sm_magazine_tab"]=true,["sm_arev_base_sm_offset"]=true,["sm_arev_base_sm_safety"]=true,["sm_arev_base_sm_trigger"]=true,["sm_wpn_arev_handguard_02"]=true,["sm_wpn_arev_stock_02"]=true},["skeletal"]="sk_arev",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/st_arev/skins/arevprecise/textures/t_wpn_arev_skinprecise_barrel_01_d.t_wpn_arev_skinprecise_barrel_01_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_arev/skins/ArevPrecise/Textures/T_Wpn_Arev_SkinPrecise_Barrel_01_D.T_Wpn_Arev_SkinPrecise_Barrel_01_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_arev/skins/arevprecise/textures/t_wpn_arev_skinprecise_lower_01_d.t_wpn_arev_skinprecise_lower_01_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_arev/skins/ArevPrecise/Textures/T_Wpn_Arev_SkinPrecise_Lower_01_D.T_Wpn_Arev_SkinPrecise_Lower_01_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_arev/skins/arevprecise/textures/t_wpn_arev_skinprecise_upper_01_d.t_wpn_arev_skinprecise_upper_01_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_arev/skins/ArevPrecise/Textures/T_Wpn_Arev_SkinPrecise_Upper_01_D.T_Wpn_Arev_SkinPrecise_Upper_01_D"}},["GunArev_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Arev/T_inv_w_arev_body.T_inv_w_arev_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Arev/T_inv_w_arev_body_upgrade.T_inv_w_arev_body_upgrade"},["kind"]="GunArev_ST",["label"]="ARev",["parts"]={["sm_arev_base_sm_bolt"]=true,["sm_arev_base_sm_bolt_charging_handle"]=true,["sm_arev_base_sm_bolt_charging_handle_part"]=true,["sm_arev_base_sm_bolt_lock"]=true,["sm_arev_base_sm_clip_latch"]=true,["sm_arev_base_sm_magazine_tab"]=true,["sm_arev_base_sm_offset"]=true,["sm_arev_base_sm_safety"]=true,["sm_arev_base_sm_trigger"]=true,["sm_wpn_arev_handguard_01"]=true,["sm_wpn_arev_stock_01"]=true},["skeletal"]="sk_arev",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/st_arev/textures/t_wpn_arev_barrel_01_d.t_wpn_arev_barrel_01_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_arev/Textures/T_Wpn_Arev_Barrel_01_D.T_Wpn_Arev_Barrel_01_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_arev/textures/t_wpn_arev_lower_01_d.t_wpn_arev_lower_01_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_arev/Textures/T_Wpn_Arev_Lower_01_D.T_Wpn_Arev_Lower_01_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_arev/textures/t_wpn_arev_upper_01_d.t_wpn_arev_upper_01_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_arev/Textures/T_Wpn_Arev_Upper_01_D.T_Wpn_Arev_Upper_01_D"}},["GunBucket_PP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Bucket/T_inv_w_bucket_body.T_inv_w_bucket_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Bucket/T_inv_w_bucket_body_upgrade.T_inv_w_bucket_body_upgrade"},["kind"]="GunBucket_PP",["label"]="«Букет С-2»",["parts"]={["sm_wpn_bucket0_sm_magazine_tab"]=true,["sm_wpn_bucket0_sm_offset"]=true,["sm_wpn_bucket0_sm_selector"]=true,["sm_wpn_bucket0_sm_shutter"]=true,["sm_wpn_bucket0_sm_trigger"]=true},["skeletal"]="sk_bucket0",["stock"]={["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/pp_bucket0/textures/t_smg_bucket0_d.t_smg_bucket0_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/pp_bucket0/Textures/T_smg_bucket0_D.T_smg_bucket0_D"}},["GunClapper_SG"]={["icons"]={[1]="/S2_DLC1/UI/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M860/T_inv_w_clapper_body.T_inv_w_clapper_body",[2]="/S2_DLC1/UI/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M860/T_inv_w_clapper_body_upgrade.T_inv_w_clapper_body_upgrade"},["kind"]="GunClapper_SG",["label"]="Clapper",["parts"]={["sm_wpn_m86000_sm_action_bar_lock"]=true,["sm_wpn_m86000_sm_back_ring"]=true,["sm_wpn_m86000_sm_bolt_action"]=true,["sm_wpn_m86000_sm_carrier"]=true,["sm_wpn_m86000_sm_front_ring"]=true,["sm_wpn_m86000_sm_offset"]=true,["sm_wpn_m86000_sm_trigger"]=true},["skeletal"]="sk_m86000",["stock"]={["texture2d /game/_dlc1/weapons/shotguns/shg_m860/skins/clapper/texture/t_wpn_m860_skinclapper_a_d.t_wpn_m860_skinclapper_a_d"]="/Game/_DLC1/Weapons/Shotguns/shg_M860/Skins/Clapper/Texture/T_Wpn_M860_SkinClapper_A_D.T_Wpn_M860_SkinClapper_A_D",["texture2d /game/_dlc1/weapons/shotguns/shg_m860/skins/clapper/texture/t_wpn_m860_skinclapper_b_d.t_wpn_m860_skinclapper_b_d"]="/Game/_DLC1/Weapons/Shotguns/shg_M860/Skins/Clapper/Texture/T_Wpn_M860_SkinClapper_B_D.T_Wpn_M860_SkinClapper_B_D"}},["GunD12_SG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/D12/T_inv_w_d12_body.T_inv_w_d12_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/D12/T_inv_w_d12_body_upgrade.T_inv_w_d12_body_upgrade"},["kind"]="GunD12_SG",["label"]="«Сайга Д-12»",["parts"]={["sm_wpn_d1200_sm_back_ring"]=true,["sm_wpn_d1200_sm_bolt"]=true,["sm_wpn_d1200_sm_clip_latch"]=true,["sm_wpn_d1200_sm_fron_ring"]=true,["sm_wpn_d1200_sm_guard"]=true,["sm_wpn_d1200_sm_offset"]=true,["sm_wpn_d1200_sm_safety"]=true,["sm_wpn_d1200_sm_trigger"]=true},["skeletal"]="sk_d1200",["stock"]={["texture2d /game/_stalker_2/weapons/shotgun/sm_shg_d1200/8k/t_shg_d1200_d.t_shg_d1200_d"]="/Game/_Stalker_2/weapons/shotgun/SM_shg_d1200/8k/T_shg_d1200_D.T_shg_d1200_D",["texture2d /game/_stalker_2/weapons/shotgun/sm_shg_d1200/8k/t_shg_d1200_mag_d.t_shg_d1200_mag_d"]="/Game/_Stalker_2/weapons/shotgun/SM_shg_d1200/8k/T_shg_d1200_mag_D.T_shg_d1200_mag_D",["texture2d /game/_stalker_2/weapons/shotgun/sm_shg_d1200/8k/t_shg_d1200_stock_d.t_shg_d1200_stock_d"]="/Game/_Stalker_2/weapons/shotgun/SM_shg_d1200/8k/T_shg_d1200_stock_D.T_shg_d1200_stock_D"}},["GunDefender_SG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/D12/T_inv_w_d12duty_body.T_inv_w_d12duty_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/D12/T_inv_w_d12duty_body_upgrade.T_inv_w_d12duty_body_upgrade"},["kind"]="GunDefender_SG",["label"]="«Страж»",["parts"]={["sm_wpn_d1200_sm_back_ring"]=true,["sm_wpn_d1200_sm_bolt"]=true,["sm_wpn_d1200_sm_clip_latch"]=true,["sm_wpn_d1200_sm_fron_ring"]=true,["sm_wpn_d1200_sm_guard"]=true,["sm_wpn_d1200_sm_safety"]=true,["sm_wpn_d1200_sm_trigger"]=true,["sm_wpn_d12_skinduty_body_01"]=true},["skeletal"]="sk_d1200",["stock"]={["texture2d /game/_dlc1/weapons/shotguns/shg_d12/skins/defender/textures/t_wpn_d12_skinduty_body_01_d.t_wpn_d12_skinduty_body_01_d"]="/Game/_DLC1/Weapons/Shotguns/shg_D12/Skins/Defender/Textures/T_Wpn_D12_SkinDuty_Body_01_D.T_Wpn_D12_SkinDuty_Body_01_D",["texture2d /game/_dlc1/weapons/shotguns/shg_d12/skins/defender/textures/t_wpn_d12_skinduty_scoperail_01_d.t_wpn_d12_skinduty_scoperail_01_d"]="/Game/_DLC1/Weapons/Shotguns/shg_D12/Skins/Defender/Textures/T_Wpn_D12_SkinDuty_ScopeRail_01_D.T_Wpn_D12_SkinDuty_ScopeRail_01_D",["texture2d /game/_dlc1/weapons/shotguns/shg_d12/skins/defender/textures/t_wpn_d12_skinduty_stock_01_d.t_wpn_d12_skinduty_stock_01_d"]="/Game/_DLC1/Weapons/Shotguns/shg_D12/Skins/Defender/Textures/T_Wpn_D12_SkinDuty_Stock_01_D.T_Wpn_D12_SkinDuty_Stock_01_D"}},["GunDniproDuty_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Dnipro/T_Inv_W_Dnipro_SkinDuty_01.T_Inv_W_Dnipro_SkinDuty_01",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Dnipro/T_Inv_W_Dnipro_SkinDuty_01_upgrade.T_Inv_W_Dnipro_SkinDuty_01_upgrade"},["kind"]="GunDniproDuty_ST",["label"]="Автомат неизвестного",["parts"]={["sm_wpn_dnipro_sm_bolt_action"]=true,["sm_wpn_dnipro_sm_coking_handle"]=true,["sm_wpn_dnipro_sm_offset"]=true,["sm_wpn_dnipro_sm_release_level"]=true,["sm_wpn_dnipro_sm_selector_level"]=true,["sm_wpn_dnipro_sm_trigger"]=true},["skeletal"]="sk_dnipro",["stock"]={["texture2d /game/_dlc1/weapons/assaultrifles/ar_dnipro/skins/dniproduty/textures/t_wpn_dnipro_skinduty_1id_d.t_wpn_dnipro_skinduty_1id_d"]="/Game/_DLC1/Weapons/AssaultRifles/ar_Dnipro/Skins/DniproDuty/Textures/T_Wpn_Dnipro_SkinDuty_1ID_D.T_Wpn_Dnipro_SkinDuty_1ID_D",["texture2d /game/_dlc1/weapons/assaultrifles/ar_dnipro/skins/dniproduty/textures/t_wpn_dnipro_skinduty_2id_d.t_wpn_dnipro_skinduty_2id_d"]="/Game/_DLC1/Weapons/AssaultRifles/ar_Dnipro/Skins/DniproDuty/Textures/T_Wpn_Dnipro_SkinDuty_2ID_D.T_Wpn_Dnipro_SkinDuty_2ID_D"}},["GunDnipro_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Dnipro/T_inv_w_dnipro_body.T_inv_w_dnipro_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Dnipro/T_inv_w_dnipro_body_upgrade.T_inv_w_dnipro_body_upgrade"},["kind"]="GunDnipro_ST",["label"]="«Днипро»",["parts"]={["sm_wpn_dnipro_sm_bolt_action"]=true,["sm_wpn_dnipro_sm_coking_handle"]=true,["sm_wpn_dnipro_sm_offset"]=true,["sm_wpn_dnipro_sm_release_level"]=true,["sm_wpn_dnipro_sm_selector_level"]=true,["sm_wpn_dnipro_sm_trigger"]=true},["skeletal"]="sk_dnipro",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_dnipro/textures/t_ar_dnican_1id_d.t_ar_dnican_1id_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_dnipro/Textures/T_ar_dnican_1ID_D.T_ar_dnican_1ID_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_dnipro/textures/t_ar_dnican_2id_d.t_ar_dnican_2id_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_dnipro/Textures/T_ar_dnican_2ID_D.T_ar_dnican_2ID_D"}},["GunFallschirmjager_DMR"]={["icons"]={[1]="/S2_DLC1/UI/UIRemaster/UITextures/Inventory/WeaponAndAttachments/GP3A/T_Inv_W_Gp3a_SkinFallschirmjager_Body_01.T_Inv_W_Gp3a_SkinFallschirmjager_Body_01",[2]="/S2_DLC1/UI/UIRemaster/UITextures/Inventory/WeaponAndAttachments/GP3A/T_Inv_W_Gp3a_SkinFallschirmjager_Body_01_upgrade.T_Inv_W_Gp3a_SkinFallschirmjager_Body_01_upgrade"},["kind"]="GunFallschirmjager_DMR",["label"]="Luftgarde",["parts"]={["sm_wpn_gp3a_body_01"]=true,["sm_wpn_gp3a_bolt_01"]=true,["sm_wpn_gp3a_bolthandle_01"]=true,["sm_wpn_gp3a_boltpart_01"]=true,["sm_wpn_gp3a_handguard_02"]=true,["sm_wpn_gp3a_latch_01"]=true,["sm_wpn_gp3a_latch_02"]=true,["sm_wpn_gp3a_safety_01"]=true,["sm_wpn_gp3a_stock_02"]=true,["sm_wpn_gp3a_trigger_01"]=true},["skeletal"]="sk_gp3a",["stock"]={["texture2d /game/_dlc1/weapons/dmr/dmr_gp3a/skins/fallschirmjager/textures/t_wpn_gp3a_skinfallschirmjager_body_01_d.t_wpn_gp3a_skinfallschirmjager_body_01_d"]="/Game/_DLC1/Weapons/DMR/dmr_gp3a/Skins/Fallschirmjager/Textures/T_Wpn_Gp3a_SkinFallschirmjager_Body_01_D.T_Wpn_Gp3a_SkinFallschirmjager_Body_01_D"}},["GunFora230_PP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Fora230/T_inv_w_fora230_body.T_inv_w_fora230_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Fora230/T_inv_w_fora230_body_upgrade.T_inv_w_fora230_body_upgrade"},["kind"]="GunFora230_PP",["label"]="«Фора-230»",["parts"]={["sm_wpn_fora230_cable_01"]=true,["sm_wpn_fora230_sm_bolt"]=true,["sm_wpn_fora230_sm_bolt_charging_handle"]=true,["sm_wpn_fora230_sm_magazine_tab"]=true,["sm_wpn_fora230_sm_offset"]=true,["sm_wpn_fora230_sm_safety"]=true,["sm_wpn_fora230_sm_trigger"]=true},["skeletal"]="sk_fora230",["stock"]={["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/smg_fora230/textures/t_wpn_smg_fora230_body_01_d.t_wpn_smg_fora230_body_01_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/smg_fora230/Textures/T_WPN_Smg_Fora230_Body_01_D.T_WPN_Smg_Fora230_Body_01_D",["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/smg_fora230/textures/t_wpn_smg_fora230_mag_empty_01_d.t_wpn_smg_fora230_mag_empty_01_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/smg_fora230/Textures/T_WPN_Smg_Fora230_Mag_Empty_01_D.T_WPN_Smg_Fora230_Mag_Empty_01_D"}},["GunFora_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Fora/T_inv_w_fora_body.T_inv_w_fora_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Fora/T_inv_w_fora_body_upgrade.T_inv_w_fora_body_upgrade"},["kind"]="GunFora_ST",["label"]="«Фора-221»",["parts"]={["sm_wpn_fora0_sm_bolt"]=true,["sm_wpn_fora0_sm_bolt_action"]=true,["sm_wpn_fora0_sm_clip_latch"]=true,["sm_wpn_fora0_sm_coking_handle"]=true,["sm_wpn_fora0_sm_offset"]=true,["sm_wpn_fora0_sm_release_level"]=true,["sm_wpn_fora0_sm_selector_level"]=true,["sm_wpn_fora0_sm_trigger"]=true},["skeletal"]="sk_fora0",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_fora0/t_ar_fora0_a_d.t_ar_fora0_a_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_fora0/T_ar_fora0_a_D.T_ar_fora0_a_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_fora0/t_ar_fora0_b_d.t_ar_fora0_b_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_fora0/T_ar_fora0_b_D.T_ar_fora0_b_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_fora0/t_ar_fora0_mag_d.t_ar_fora0_mag_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_fora0/T_ar_fora0_mag_D.T_ar_fora0_mag_D"}},["GunG37V2_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/GP37/T_inv_w_gp37_body.T_inv_w_gp37_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/GP37/T_inv_w_gp37_body_upgrade.T_inv_w_gp37_body_upgrade"},["kind"]="GunG37V2_ST",["label"]="GP37V2",["parts"]={["sm_wpn_gp3_sm_coking_handle"]=true,["sm_wpn_gp3_sm_magazine_tab"]=true,["sm_wpn_gp3_sm_offset"]=true,["sm_wpn_gp3_sm_selector_plate"]=true,["sm_wpn_gp3_sm_shutter"]=true,["sm_wpn_gp3_sm_trigger"]=true},["skeletal"]="sk_gp37",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_gp3/textures/t_ar_gp3_base_d.t_ar_gp3_base_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_gp3/Textures/T_ar_gp3_base_D.T_ar_gp3_base_D"}},["GunG37_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/GP37/T_inv_w_gp37_body.T_inv_w_gp37_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/GP37/T_inv_w_gp37_body_upgrade.T_inv_w_gp37_body_upgrade"},["kind"]="GunG37_ST",["label"]="GP37",["parts"]={["sm_wpn_gp3_sm_coking_handle"]=true,["sm_wpn_gp3_sm_magazine_tab"]=true,["sm_wpn_gp3_sm_offset"]=true,["sm_wpn_gp3_sm_selector_plate"]=true,["sm_wpn_gp3_sm_shutter"]=true,["sm_wpn_gp3_sm_trigger"]=true},["skeletal"]="sk_gp37",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_gp3/textures/t_ar_gp3_base_d.t_ar_gp3_base_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_gp3/Textures/T_ar_gp3_base_D.T_ar_gp3_base_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_gp3/textures/t_ar_gp3_mag_d.t_ar_gp3_mag_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_gp3/Textures/T_ar_gp3_mag_D.T_ar_gp3_mag_D"}},["GunGP3A_DMR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/GP3A/T_Inv_W_Gp3a_Body_01.T_Inv_W_Gp3a_Body_01",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/GP3A/T_Inv_W_Gp3a_Body_01_upgrade.T_Inv_W_Gp3a_Body_01_upgrade"},["kind"]="GunGP3A_DMR",["label"]="GP3A",["parts"]={["sm_wpn_gp3a_body_01"]=true,["sm_wpn_gp3a_bolt_01"]=true,["sm_wpn_gp3a_bolthandle_01"]=true,["sm_wpn_gp3a_boltpart_01"]=true,["sm_wpn_gp3a_handguard_01"]=true,["sm_wpn_gp3a_latch_01"]=true,["sm_wpn_gp3a_latch_02"]=true,["sm_wpn_gp3a_safety_01"]=true,["sm_wpn_gp3a_stock_01"]=true,["sm_wpn_gp3a_trigger_01"]=true},["skeletal"]="sk_gp3a",["stock"]={["texture2d /game/_stalker_2/weapons/dmr/dmr_gp3a/textures/t_wpn_gp3a_body_01_d.t_wpn_gp3a_body_01_d"]="/Game/_Stalker_2/weapons/DMR/dmr_gp3a/Textures/T_Wpn_Gp3a_Body_01_D.T_Wpn_Gp3a_Body_01_D"}},["GunGauss_SP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Gauss/T_inv_w_gauss_body.T_inv_w_gauss_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Gauss/T_inv_w_gauss_body_upgrade.T_inv_w_gauss_body_upgrade"},["kind"]="GunGauss_SP",["label"]="Гаусс-пушка",["parts"]={["sm_wpn_gauss_sm_magazine_tab"]=true,["sm_wpn_gauss_sm_offset"]=true,["sm_wpn_gauss_sm_shutter"]=true,["sm_wpn_gauss_sm_switch"]=true,["sm_wpn_gauss_sm_switch_2"]=true,["sm_wpn_gauss_sm_trigger"]=true,["sm_wpn_gauss_sm_trigger_2"]=true},["skeletal"]="sk_gauss",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sm_sr_gauss/textures/t_sr_gauss_1d_d.t_sr_gauss_1d_d"]="/Game/_Stalker_2/weapons/sniper_riffle/SM_sr_gauss/Textures/T_sr_gauss_1D_D.T_sr_gauss_1D_D",["texture2d /game/_stalker_2/weapons/sniper_riffle/sm_sr_gauss/textures/t_sr_gauss_2d_d.t_sr_gauss_2d_d"]="/Game/_Stalker_2/weapons/sniper_riffle/SM_sr_gauss/Textures/T_sr_gauss_2D_D.T_sr_gauss_2D_D"}},["GunGauss_Scar_SP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Gauss/T_inv_w_gauss_body.T_inv_w_gauss_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Gauss/T_inv_w_gauss_body_upgrade.T_inv_w_gauss_body_upgrade"},["kind"]="GunGauss_Scar_SP",["label"]="ЭМ-1",["parts"]={["sm_wpn_gauss_sm_magazine_tab"]=true,["sm_wpn_gauss_sm_offset"]=true,["sm_wpn_gauss_sm_shutter"]=true,["sm_wpn_gauss_sm_switch"]=true,["sm_wpn_gauss_sm_switch_2"]=true,["sm_wpn_gauss_sm_trigger"]=true,["sm_wpn_gauss_sm_trigger_2"]=true},["skeletal"]="sk_gauss",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sm_sr_gauss/textures/t_sr_gauss_1d_d.t_sr_gauss_1d_d"]="/Game/_Stalker_2/weapons/sniper_riffle/SM_sr_gauss/Textures/T_sr_gauss_1D_D.T_sr_gauss_1D_D",["texture2d /game/_stalker_2/weapons/sniper_riffle/sm_sr_gauss/textures/t_sr_gauss_2d_d.t_sr_gauss_2d_d"]="/Game/_Stalker_2/weapons/sniper_riffle/SM_sr_gauss/Textures/T_sr_gauss_2D_D.T_sr_gauss_2D_D"}},["GunGonta_SP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/ThreeLine/T_inv_w_threeline_body.T_inv_w_threeline_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/ThreeLine/T_inv_w_threeline_body_upgrade.T_inv_w_threeline_body_upgrade"},["kind"]="GunGonta_SP",["label"]="«Драгунка» Гонты",["parts"]={["sm_threeline_sm_bolt"]=true,["sm_threeline_sm_guide_bar"]=true,["sm_threeline_sm_hammer"]=true,["sm_threeline_sm_magazine_follower"]=true,["sm_threeline_sm_offset"]=true,["sm_threeline_sm_trigger"]=true},["skeletal"]="sk_threeline",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_threeline/textures/t_sr_threeline_loge_d.t_sr_threeline_loge_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_ThreeLine/Textures/T_sr_threeline_loge_D.T_sr_threeline_loge_D",["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_threeline/textures/t_sr_threeline_rifle_d.t_sr_threeline_rifle_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_ThreeLine/Textures/T_sr_threeline_rifle_D.T_sr_threeline_rifle_D"}},["GunGrim_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Grim/T_inv_w_grim_body.T_inv_w_grim_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Grim/T_inv_w_grim_body_upgrade.T_inv_w_grim_body_upgrade"},["kind"]="GunGrim_ST",["label"]="«Гром С-14»",["parts"]={["sm_wpn_grim0_sm_button"]=true,["sm_wpn_grim0_sm_clip_tab"]=true,["sm_wpn_grim0_sm_offset"]=true,["sm_wpn_grim0_sm_ring"]=true,["sm_wpn_grim0_sm_selector_level"]=true,["sm_wpn_grim0_sm_selector_plate"]=true,["sm_wpn_grim0_sm_shutter"]=true,["sm_wpn_grim0_sm_trigger"]=true},["skeletal"]="sk_grim0",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/sk_ar_grim0/textures/t_ar_grim0_a_d.t_ar_grim0_a_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SK_ar_grim0/Textures/T_ar_grim0_a_D.T_ar_grim0_a_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/sk_ar_grim0/textures/t_ar_grim0_b_d.t_ar_grim0_b_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SK_ar_grim0/Textures/T_ar_grim0_b_D.T_ar_grim0_b_D"}},["GunGvintar_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Gvintar/T_inv_w_gvintar_body.T_inv_w_gvintar_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Gvintar/T_inv_w_gvintar_body_upgrade.T_inv_w_gvintar_body_upgrade"},["kind"]="GunGvintar_ST",["label"]="СВ «Винтарь»",["parts"]={["sm_wpn_gvi_sm_magazine_tab"]=true,["sm_wpn_gvi_sm_offset"]=true,["sm_wpn_gvi_sm_selector_plate"]=true,["sm_wpn_gvi_sm_shutter"]=true,["sm_wpn_gvi_sm_trigger"]=true},["skeletal"]="sk_gvi",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_gvintar0/t_sr_gvi_d.t_sr_gvi_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_gvintar0/T_sr_gvi_D.T_sr_gvi_D"}},["GunHSG72_DMR"]={["icons"]={[1]="/S2_DLC1/UI/UIRemaster/UITextures/Inventory/WeaponAndAttachments/GP3A/T_Inv_W_Gp3a_SkinHSG72_Body_01.T_Inv_W_Gp3a_SkinHSG72_Body_01",[2]="/S2_DLC1/UI/UIRemaster/UITextures/Inventory/WeaponAndAttachments/GP3A/T_Inv_W_Gp3a_SkinHSG72_Body_01_upgrade.T_Inv_W_Gp3a_SkinHSG72_Body_01_upgrade"},["kind"]="GunHSG72_DMR",["label"]="«Мрия»",["parts"]={["sm_wpn_gp3a_handguard_03"]=true,["sm_wpn_gp3a_hsg72_body_01"]=true,["sm_wpn_gp3a_hsg72_bolt_01"]=true,["sm_wpn_gp3a_hsg72_bolthandle_01"]=true,["sm_wpn_gp3a_hsg72_boltpart_01"]=true,["sm_wpn_gp3a_hsg72_latch_01"]=true,["sm_wpn_gp3a_hsg72_latch_02"]=true,["sm_wpn_gp3a_hsg72_safety_01"]=true,["sm_wpn_gp3a_hsg72_trigger_01"]=true,["sm_wpn_gp3a_stock_03"]=true},["skeletal"]="sk_gp3a",["stock"]={["texture2d /game/_dlc1/weapons/dmr/dmr_gp3a/skins/hsg72/textures/t_wpn_gp3a_skinhsg-72_body_02_d.t_wpn_gp3a_skinhsg-72_body_02_d"]="/Game/_DLC1/Weapons/DMR/dmr_gp3a/Skins/HSG72/Textures/T_Wpn_Gp3a_SkinHSG-72_Body_02_D.T_Wpn_Gp3a_SkinHSG-72_Body_02_D"}},["GunIntegral_PP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Integral/T_inv_w_integral_body.T_inv_w_integral_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Integral/T_inv_w_integral_body_upgrade.T_inv_w_integral_body_upgrade"},["kind"]="GunIntegral_PP",["label"]="Integral-A",["parts"]={["sm_wpn_integ_sm_bolt"]=true,["sm_wpn_integ_sm_bolt_lock"]=true,["sm_wpn_integ_sm_charge_handle"]=true,["sm_wpn_integ_sm_clip_catch"]=true,["sm_wpn_integ_sm_frame"]=true,["sm_wpn_integ_sm_offset"]=true,["sm_wpn_integ_sm_selector_level"]=true,["sm_wpn_integ_sm_trigger"]=true},["skeletal"]="sk_integ",["stock"]={["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/smg_integ/textures/t_smg_integ_d.t_smg_integ_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/smg_integ/Textures/T_smg_integ_D.T_smg_integ_D"}},["GunKharodFreedom_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Kharod/T_Inv_W_Kharod_SkinFreedom_01.T_Inv_W_Kharod_SkinFreedom_01",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Kharod/T_Inv_W_Kharod_SkinFreedom_01_upgrade.T_Inv_W_Kharod_SkinFreedom_01_upgrade"},["kind"]="GunKharodFreedom_ST",["label"]="Благодарность Свободы",["parts"]={["sm_wpn_kharod000_sm_clip_catch_l"]=true,["sm_wpn_kharod000_sm_clip_catch_r"]=true,["sm_wpn_kharod000_sm_clip_release"]=true,["sm_wpn_kharod000_sm_coking_handle"]=true,["sm_wpn_kharod000_sm_offset"]=true,["sm_wpn_kharod000_sm_selector_level"]=true,["sm_wpn_kharod000_sm_trigger"]=true},["skeletal"]="sk_kharod000",["stock"]={["texture2d /game/_dlc1/weapons/assaultrifles/ar_kharod/skins/kharodfreedom/textures/t_wpn_kharod_skinfreedom_base_d.t_wpn_kharod_skinfreedom_base_d"]="/Game/_DLC1/Weapons/AssaultRifles/ar_Kharod/Skins/KharodFreedom/Textures/T_Wpn_Kharod_SkinFreedom_Base_D.T_Wpn_Kharod_SkinFreedom_Base_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_kharod000/t_ar_kharod000_removable_d.t_ar_kharod000_removable_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_kharod000/T_ar_kharod000_removable_D.T_ar_kharod000_removable_D"}},["GunKharod_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Kharod/T_inv_w_kharod_body.T_inv_w_kharod_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Kharod/T_inv_w_kharod_body_upgrade.T_inv_w_kharod_body_upgrade"},["kind"]="GunKharod_ST",["label"]="Kharod",["parts"]={["sm_wpn_kharod000_sm_clip_catch_l"]=true,["sm_wpn_kharod000_sm_clip_catch_r"]=true,["sm_wpn_kharod000_sm_clip_release"]=true,["sm_wpn_kharod000_sm_coking_handle"]=true,["sm_wpn_kharod000_sm_offset"]=true,["sm_wpn_kharod000_sm_selector_level"]=true,["sm_wpn_kharod000_sm_trigger"]=true},["skeletal"]="sk_kharod000",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_kharod000/t_ar_kharod000_base_d.t_ar_kharod000_base_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_kharod000/T_ar_kharod000_base_D.T_ar_kharod000_base_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_kharod000/t_ar_kharod000_removable_d.t_ar_kharod000_removable_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_kharod000/T_ar_kharod000_removable_D.T_ar_kharod000_removable_D"}},["GunKora_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Kora/T_inv_w_kora_body.T_inv_w_kora_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Kora/T_inv_w_kora_body_upgrade.T_inv_w_kora_body_upgrade"},["kind"]="GunKora_HG",["label"]="Kora-1911",["parts"]={["sm_kora_sm_barrel"]=true,["sm_kora_sm_detail_01"]=true,["sm_kora_sm_hammer"]=true,["sm_kora_sm_magazine_tab"]=true,["sm_kora_sm_offset"]=true,["sm_kora_sm_safety"]=true,["sm_kora_sm_slide"]=true,["sm_kora_sm_slide_lock"]=true,["sm_kora_sm_trigger"]=true},["skeletal"]="sk_kora",["stock"]={["texture2d /game/_stalker_2/weapons/pistol/pt_kora/textures/t_pt_kora_base_d.t_pt_kora_base_d"]="/Game/_Stalker_2/weapons/pistol/pt_kora/Textures/T_pt_kora_base_D.T_pt_kora_base_D",["texture2d /game/_stalker_2/weapons/pistol/pt_kora/textures/t_pt_kora_classic_d.t_pt_kora_classic_d"]="/Game/_Stalker_2/weapons/pistol/pt_kora/Textures/T_pt_kora_classic_D.T_pt_kora_classic_D",["texture2d /game/_stalker_2/weapons/pistol/pt_kora/textures/t_pt_kora_mag_d.t_pt_kora_mag_d"]="/Game/_Stalker_2/weapons/pistol/pt_kora/Textures/T_pt_kora_mag_D.T_pt_kora_mag_D"}},["GunLavina_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Lavina/T_inv_w_lavina_body.T_inv_w_lavina_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Lavina/T_inv_w_lavina_body_upgrade.T_inv_w_lavina_body_upgrade"},["kind"]="GunLavina_ST",["label"]="СА «Лавина»",["parts"]={["sm_wpn_lav_sm_magazine_tab"]=true,["sm_wpn_lav_sm_offset"]=true,["sm_wpn_lav_sm_ring"]=true,["sm_wpn_lav_sm_selector_plate"]=true,["sm_wpn_lav_sm_shutter"]=true,["sm_wpn_lav_sm_trigger"]=true},["skeletal"]="sk_lav",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/st_lav/textures/t_ar_lav_d.t_ar_lav_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_lav/Textures/T_ar_lav_D.T_ar_lav_D"}},["GunM10_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M10/T_inv_w_m10_body.T_inv_w_m10_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M10/T_inv_w_m10_body_upgrade.T_inv_w_m10_body_upgrade"},["kind"]="GunM10_HG",["label"]="M10 Gordon",["parts"]={["sm_wpn_m1000_sm_bolt_handle"]=true,["sm_wpn_m1000_sm_clip_latch"]=true,["sm_wpn_m1000_sm_level_selector"]=true,["sm_wpn_m1000_sm_offset"]=true,["sm_wpn_m1000_sm_trigger"]=true,["sm_wpn_m1000_sm_wire_frame_stock"]=true},["skeletal"]="sk_m1000",["stock"]={["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/sm_smg_m1000/t_smg_m1000_d.t_smg_m1000_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/SM_smg_m1000/T_smg_m1000_D.T_smg_m1000_D"}},["GunM16_ST"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M16/T_inv_w_m16_body.T_inv_w_m16_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M16/T_inv_w_m16_body_upgrade.T_inv_w_m16_body_upgrade"},["kind"]="GunM16_ST",["label"]="AR416",["parts"]={["sm_wpn_m160_sm_bolt"]=true,["sm_wpn_m160_sm_bolt_action"]=true,["sm_wpn_m160_sm_bolt_cap"]=true,["sm_wpn_m160_sm_chargin_latch"]=true,["sm_wpn_m160_sm_charging_handle"]=true,["sm_wpn_m160_sm_clip_latch"]=true,["sm_wpn_m160_sm_front_sight"]=true,["sm_wpn_m160_sm_offset"]=true,["sm_wpn_m160_sm_selector_level"]=true,["sm_wpn_m160_sm_trigger"]=true},["skeletal"]="sk_m160",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/ar_m160/t_ar_m160_d.t_ar_m160_d"]="/Game/_Stalker_2/weapons/sturm_riffle/ar_m160/T_ar_m160_D.T_ar_m160_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/ar_m160/t_ar_m160_mag_d.t_ar_m160_mag_d"]="/Game/_Stalker_2/weapons/sturm_riffle/ar_m160/T_ar_m160_mag_D.T_ar_m160_mag_D"}},["GunM701_SP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M701/T_inv_w_m701_body.T_inv_w_m701_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M701/T_inv_w_m701_body_upgrade.T_inv_w_m701_body_upgrade"},["kind"]="GunM701_SP",["label"]="M701 Super",["parts"]={["sm_wpn_m701_sm_bolt_action"]=true,["sm_wpn_m701_sm_magazine_tab"]=true,["sm_wpn_m701_sm_offset"]=true,["sm_wpn_m701_sm_safety"]=true,["sm_wpn_m701_sm_trigger"]=true},["skeletal"]="sk_m701",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_m701/textures/t_sr_m701_d.t_sr_m701_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_m701/Textures/T_sr_m701_D.T_sr_m701_D"}},["GunM860_SG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M860/T_inv_w_m860_body.T_inv_w_m860_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M860/T_inv_w_m860_body_upgrade.T_inv_w_m860_body_upgrade"},["kind"]="GunM860_SG",["label"]="M860 Cracker",["parts"]={["sm_wpn_m86000_sm_action_bar_lock"]=true,["sm_wpn_m86000_sm_back_ring"]=true,["sm_wpn_m86000_sm_bolt_action"]=true,["sm_wpn_m86000_sm_carrier"]=true,["sm_wpn_m86000_sm_front_ring"]=true,["sm_wpn_m86000_sm_offset"]=true,["sm_wpn_m86000_sm_trigger"]=true},["skeletal"]="sk_m86000",["stock"]={["texture2d /game/_stalker_2/weapons/shotgun/sm_shg_m86000/textures/t_shg_m86000000000_a_d.t_shg_m86000000000_a_d"]="/Game/_Stalker_2/weapons/shotgun/SM_shg_m86000/Textures/T_shg_m86000000000_a_D.T_shg_m86000000000_a_D",["texture2d /game/_stalker_2/weapons/shotgun/sm_shg_m86000/textures/t_shg_m86000000000_b_d.t_shg_m86000000000_b_d"]="/Game/_Stalker_2/weapons/shotgun/SM_shg_m86000/Textures/T_shg_m86000000000_b_D.T_shg_m86000000000_b_D"}},["GunMark_SP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Mark/T_inv_w_mark_body.T_inv_w_mark_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Mark/T_inv_w_mark_body_upgrade.T_inv_w_mark_body_upgrade"},["kind"]="GunMark_SP",["label"]="Mark I EMR",["parts"]={["sm_wpn_mar_sm_back_ring"]=true,["sm_wpn_mar_sm_bolt"]=true,["sm_wpn_mar_sm_bolt_action"]=true,["sm_wpn_mar_sm_clip_latch"]=true,["sm_wpn_mar_sm_fron_ring"]=true,["sm_wpn_mar_sm_offset"]=true,["sm_wpn_mar_sm_shutter_delay"]=true,["sm_wpn_mar_sm_trigger"]=true},["skeletal"]="sk_mar",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_carabine_mar/textures/t_sr_carabine_mar_d.t_sr_carabine_mar_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_carabine_mar/Textures/T_sr_carabine_mar_D.T_sr_carabine_mar_D"}},["GunMosina_SP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/ThreeLine/T_inv_w_threeline_body.T_inv_w_threeline_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/ThreeLine/T_inv_w_threeline_body_upgrade.T_inv_w_threeline_body_upgrade"},["kind"]="GunMosina_SP",["label"]="Трёхлинейка",["parts"]={["sm_threeline_sm_bolt"]=true,["sm_threeline_sm_guide_bar"]=true,["sm_threeline_sm_hammer"]=true,["sm_threeline_sm_magazine_follower"]=true,["sm_threeline_sm_offset"]=true,["sm_threeline_sm_trigger"]=true},["skeletal"]="sk_threeline",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_threeline/textures/t_sr_threeline_loge_d.t_sr_threeline_loge_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_ThreeLine/Textures/T_sr_threeline_loge_D.T_sr_threeline_loge_D",["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_threeline/textures/t_sr_threeline_rifle_d.t_sr_threeline_rifle_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_ThreeLine/Textures/T_sr_threeline_rifle_D.T_sr_threeline_rifle_D"}},["GunNightStalker_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Kora/T_inv_w_nightstalker_body.T_inv_w_nightstalker_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Kora/T_inv_w_nightstalker_body_upgrade.T_inv_w_nightstalker_body_upgrade"},["kind"]="GunNightStalker_HG",["label"]="Night Stalker",["parts"]={["sm_kora_nightstalker_sm_hammer"]=true,["sm_kora_nightstalker_sm_magazine_tab"]=true,["sm_kora_nightstalker_sm_offset"]=true,["sm_kora_nightstalker_sm_slide"]=true,["sm_kora_nightstalker_sm_trigger"]=true,["sm_kora_sm_barrel"]=true,["sm_kora_sm_detail_01"]=true,["sm_kora_sm_safety"]=true,["sm_kora_sm_slide_lock"]=true},["skeletal"]="sk_kora",["stock"]={["texture2d /game/_stalker_2/weapons/pistol/pt_kora/skins/nightstalker/textures/t_pt_nighstalker_base_d.t_pt_nighstalker_base_d"]="/Game/_Stalker_2/weapons/pistol/pt_kora/skins/NightStalker/Textures/T_pt_nighstalker_base_D.T_pt_nighstalker_base_D",["texture2d /game/_stalker_2/weapons/pistol/pt_kora/skins/nightstalker/textures/t_pt_nighstalker_tactical_d.t_pt_nighstalker_tactical_d"]="/Game/_Stalker_2/weapons/pistol/pt_kora/skins/NightStalker/Textures/T_pt_nighstalker_tactical_D.T_pt_nighstalker_tactical_D"}},["GunObrez_SG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Obrez/T_inv_w_obrez_body.T_inv_w_obrez_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Obrez/T_inv_w_obrez_body_upgrade.T_inv_w_obrez_body_upgrade"},["kind"]="GunObrez_SG",["label"]="Обрез",["parts"]={["sm_wpn_obrez_sm_barrel"]=true,["sm_wpn_obrez_sm_barrel_latch"]=true,["sm_wpn_obrez_sm_hammer_left"]=true,["sm_wpn_obrez_sm_hammer_right"]=true,["sm_wpn_obrez_sm_jnt_trigger_left"]=true,["sm_wpn_obrez_sm_offset"]=true,["sm_wpn_obrez_sm_pin"]=true,["sm_wpn_obrez_sm_trigger_right"]=true},["skeletal"]="sk_obrez",["stock"]={["texture2d /game/_stalker_2/weapons/shotgun/sg_obrez/textures/t_shg_obrez_id1_d.t_shg_obrez_id1_d"]="/Game/_Stalker_2/weapons/shotgun/sg_obrez/Textures/T_shg_obrez_ID1_D.T_shg_obrez_ID1_D",["texture2d /game/_stalker_2/weapons/shotgun/sg_obrez/textures/t_shg_obrez_id2_d.t_shg_obrez_id2_d"]="/Game/_Stalker_2/weapons/shotgun/sg_obrez/Textures/T_shg_obrez_ID2_D.T_shg_obrez_ID2_D"}},["GunPKP_Korshunov_MG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PKP/T_inv_w_pkp_body.T_inv_w_pkp_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PKP/T_inv_w_pkp_body_upgrade.T_inv_w_pkp_body_upgrade"},["kind"]="GunPKP_Korshunov_MG",["label"]="Зверь",["parts"]={["sm_wpn_pkp00000_sm_belt_tip"]=true,["sm_wpn_pkp00000_sm_bolt"]=true,["sm_wpn_pkp00000_sm_cap_left"]=true,["sm_wpn_pkp00000_sm_cap_right"]=true,["sm_wpn_pkp00000_sm_cap_side_left"]=true,["sm_wpn_pkp00000_sm_handle"]=true,["sm_wpn_pkp00000_sm_handle_main"]=true,["sm_wpn_pkp00000_sm_offset"]=true,["sm_wpn_pkp00000_sm_shutter"]=true,["sm_wpn_pkp00000_sm_top"]=true,["sm_wpn_pkp00000_sm_top_button_lock"]=true,["sm_wpn_pkp00000_sm_trigger"]=true},["skeletal"]="sk_pkp00000",["stock"]={["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_pkp00000/textures/t_mg_pkp00000_bolt_d.t_mg_pkp00000_bolt_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_pkp00000/Textures/T_mg_pkp00000_bolt_D.T_mg_pkp00000_bolt_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_pkp00000/textures/t_mg_pkp00000_newbarrel_d.t_mg_pkp00000_newbarrel_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_pkp00000/Textures/T_mg_pkp00000_newbarrel_D.T_mg_pkp00000_newbarrel_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_pkp00000/textures/t_mg_pkp00000_part1_d.t_mg_pkp00000_part1_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_pkp00000/Textures/T_mg_pkp00000_part1_D.T_mg_pkp00000_part1_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_pkp00000/textures/t_mg_pkp00000_part2_d.t_mg_pkp00000_part2_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_pkp00000/Textures/T_mg_pkp00000_part2_D.T_mg_pkp00000_part2_D"}},["GunPKP_MG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PKP/T_inv_w_pkp_body.T_inv_w_pkp_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PKP/T_inv_w_pkp_body_upgrade.T_inv_w_pkp_body_upgrade"},["kind"]="GunPKP_MG",["label"]="РПМ-74",["parts"]={["sm_wpn_pkp00000_sm_belt_tip"]=true,["sm_wpn_pkp00000_sm_bolt"]=true,["sm_wpn_pkp00000_sm_cap_left"]=true,["sm_wpn_pkp00000_sm_cap_right"]=true,["sm_wpn_pkp00000_sm_cap_side_left"]=true,["sm_wpn_pkp00000_sm_handle"]=true,["sm_wpn_pkp00000_sm_handle_main"]=true,["sm_wpn_pkp00000_sm_offset"]=true,["sm_wpn_pkp00000_sm_shutter"]=true,["sm_wpn_pkp00000_sm_top"]=true,["sm_wpn_pkp00000_sm_top_button_lock"]=true,["sm_wpn_pkp00000_sm_trigger"]=true},["skeletal"]="sk_pkp00000",["stock"]={["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_pkp00000/textures/t_mg_pkp00000_bolt_d.t_mg_pkp00000_bolt_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_pkp00000/Textures/T_mg_pkp00000_bolt_D.T_mg_pkp00000_bolt_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_pkp00000/textures/t_mg_pkp00000_newbarrel_d.t_mg_pkp00000_newbarrel_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_pkp00000/Textures/T_mg_pkp00000_newbarrel_D.T_mg_pkp00000_newbarrel_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_pkp00000/textures/t_mg_pkp00000_part1_d.t_mg_pkp00000_part1_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_pkp00000/Textures/T_mg_pkp00000_part1_D.T_mg_pkp00000_part1_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_pkp00000/textures/t_mg_pkp00000_part2_d.t_mg_pkp00000_part2_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_pkp00000/Textures/T_mg_pkp00000_part2_D.T_mg_pkp00000_part2_D"}},["GunPM_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PM/T_inv_w_pm_body.T_inv_w_pm_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PM/T_inv_w_pm_body_upgrade.T_inv_w_pm_body_upgrade"},["kind"]="GunPM_HG",["label"]="ПТМ",["parts"]={["sm_wpn_pm_sm_clip_latch"]=true,["sm_wpn_pm_sm_hammer"]=true,["sm_wpn_pm_sm_offset"]=true,["sm_wpn_pm_sm_safety"]=true,["sm_wpn_pm_sm_shutter_delay"]=true,["sm_wpn_pm_sm_slide"]=true,["sm_wpn_pm_sm_trigger"]=true},["skeletal"]="sk_pm",["stock"]={["texture2d /game/_stalker_2/weapons/pistol/p_pm/textures/t_pt_pm_d.t_pt_pm_d"]="/Game/_Stalker_2/weapons/pistol/p_pm/Textures/T_pt_pm_D.T_pt_pm_D"}},["GunRPD_MG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PKP/T_inv_w_pkp_body.T_inv_w_pkp_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PKP/T_inv_w_pkp_body_upgrade.T_inv_w_pkp_body_upgrade"},["kind"]="GunRPD_MG",["label"]="РПО-44",["parts"]={["sm_wpn_pkp00000_sm_belt_tip"]=true,["sm_wpn_pkp00000_sm_bolt"]=true,["sm_wpn_pkp00000_sm_cap_left"]=true,["sm_wpn_pkp00000_sm_cap_right"]=true,["sm_wpn_pkp00000_sm_cap_side_left"]=true,["sm_wpn_pkp00000_sm_handle"]=true,["sm_wpn_pkp00000_sm_handle_main"]=true,["sm_wpn_pkp00000_sm_offset"]=true,["sm_wpn_pkp00000_sm_shutter"]=true,["sm_wpn_pkp00000_sm_top"]=true,["sm_wpn_pkp00000_sm_top_button_lock"]=true,["sm_wpn_pkp00000_sm_trigger"]=true},["skeletal"]="sk_mgp",["stock"]={["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_mgp/textures/t_mgp_part1_d.t_mgp_part1_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_mgp/Textures/T_mgp_part1_D.T_mgp_part1_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_mgp/textures/t_mgp_part2_d.t_mgp_part2_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_mgp/Textures/T_mgp_part2_D.T_mgp_part2_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_mgp/textures/t_mgp_part3_d.t_mgp_part3_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_mgp/Textures/T_mgp_part3_D.T_mgp_part3_D"}},["GunRam2_SG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/RAM2/T_inv_w_ram2_body.T_inv_w_ram2_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/RAM2/T_inv_w_ram2_body_upgrade.T_inv_w_ram2_body_upgrade"},["kind"]="GunRam2_SG",["label"]="Ram-2",["parts"]={["sm_wpn_ram2_sm_grip"]=true,["sm_wpn_ram2_sm_offset"]=true,["sm_wpn_ram2_sm_selector"]=true,["sm_wpn_ram2_sm_trigger"]=true},["skeletal"]="sk_ram2",["stock"]={["texture2d /game/_stalker_2/weapons/shotgun/shg_ram2/t_sg_ram2_part1_d.t_sg_ram2_part1_d"]="/Game/_Stalker_2/weapons/shotgun/shg_ram2/T_sg_ram2_part1_D.T_sg_ram2_part1_D",["texture2d /game/_stalker_2/weapons/shotgun/shg_ram2/t_sg_ram2_part2_d.t_sg_ram2_part2_d"]="/Game/_Stalker_2/weapons/shotgun/shg_ram2/T_sg_ram2_part2_D.T_sg_ram2_part2_D"}},["GunRhino_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Rhino/T_inv_w_rhino_body.T_inv_w_rhino_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Rhino/T_inv_w_rhino_body_upgrade.T_inv_w_rhino_body_upgrade"},["kind"]="GunRhino_HG",["label"]="Rhino",["parts"]={["sm_wpn_rhino00000_sm_button"]=true,["sm_wpn_rhino00000_sm_drum"]=true,["sm_wpn_rhino00000_sm_drum_lock"]=true,["sm_wpn_rhino00000_sm_hammer"]=true,["sm_wpn_rhino00000_sm_loader"]=true,["sm_wpn_rhino00000_sm_loader_injcetor"]=true,["sm_wpn_rhino00000_sm_offset"]=true,["sm_wpn_rhino00000_sm_open"]=true,["sm_wpn_rhino00000_sm_trigger"]=true},["skeletal"]="sk_rhino00000",["stock"]={["texture2d /game/_stalker_2/weapons/pistol/pt_rhino00000/t_pt_rhino00000_d.t_pt_rhino00000_d"]="/Game/_Stalker_2/weapons/pistol/pt_rhino00000/T_pt_rhino00000_D.T_pt_rhino00000_D"}},["GunRpg7_GL"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/RPG/T_inv_w_rpg7_body.T_inv_w_rpg7_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/RPG/T_inv_w_rpg7_body_upgrade.T_inv_w_rpg7_body_upgrade"},["kind"]="GunRpg7_GL",["label"]="РПГ-7у",["parts"]={["sm_amm_rpg7"]=true,["sm_wpn_rpg7_sm_hammer"]=true,["sm_wpn_rpg7_sm_offset"]=true,["sm_wpn_rpg7_sm_ring"]=true,["sm_wpn_rpg7_sm_trigger"]=true},["skeletal"]="sk_rpg7",["stock"]={["texture2d /game/_stalker_2/weapons/grenade_launcher/sm_gl_rpg7/textures/t_gl_rpg7_a_d.t_gl_rpg7_a_d"]="/Game/_Stalker_2/weapons/grenade_launcher/SM_gl_rpg7/Textures/T_gl_rpg7_a_D.T_gl_rpg7_a_D",["texture2d /game/_stalker_2/weapons/grenade_launcher/sm_gl_rpg7/textures/t_gl_rpg7_b_d.t_gl_rpg7_b_d"]="/Game/_Stalker_2/weapons/grenade_launcher/SM_gl_rpg7/Textures/T_gl_rpg7_b_D.T_gl_rpg7_b_D"}},["GunSKP_DMR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SKP/T_inv_w_skp_body.T_inv_w_skp_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SKP/T_inv_w_skp_body_upgrade.T_inv_w_skp_body_upgrade"},["kind"]="GunSKP_DMR",["label"]="СКП",["parts"]={["sm_wpn_skp_polymer_bolt"]=true,["sm_wpn_skp_polymer_bolt_carrier"]=true,["sm_wpn_skp_polymer_magazine_tab_01"]=true,["sm_wpn_skp_polymer_magazine_tab_02"]=true,["sm_wpn_skp_polymer_offset"]=true,["sm_wpn_skp_polymer_trigger"]=true},["skeletal"]="sk_skp",["stock"]={["texture2d /game/_stalker_2/weapons/dmr/dmr_skp/textures/t_wpn_skp_body_01_d.t_wpn_skp_body_01_d"]="/Game/_Stalker_2/weapons/DMR/dmr_skp/Textures/T_Wpn_SKP_Body_01_D.T_Wpn_SKP_Body_01_D",["texture2d /game/_stalker_2/weapons/dmr/dmr_skp/textures/t_wpn_skp_polymerbody_01_d.t_wpn_skp_polymerbody_01_d"]="/Game/_Stalker_2/weapons/DMR/dmr_skp/Textures/T_Wpn_SKP_PolymerBody_01_D.T_Wpn_SKP_PolymerBody_01_D"}},["GunSPSA_SG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SPSA/T_inv_w_spsa_body.T_inv_w_spsa_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SPSA/T_inv_w_spsa_body_upgrade.T_inv_w_spsa_body_upgrade"},["kind"]="GunSPSA_SG",["label"]="SPSA-14",["parts"]={["sm_wpn_spsa00_sm_breech"]=true,["sm_wpn_spsa00_sm_carrier"]=true,["sm_wpn_spsa00_sm_offset"]=true,["sm_wpn_spsa00_sm_operating_handle"]=true,["sm_wpn_spsa00_sm_pomp_action"]=true,["sm_wpn_spsa00_sm_stock_ring"]=true,["sm_wpn_spsa00_sm_trigger"]=true},["skeletal"]="sk_spsa00",["stock"]={["texture2d /game/_stalker_2/weapons/shotgun/sm_shg_spsa00/textures/t_shg_spsa00_01_d.t_shg_spsa00_01_d"]="/Game/_Stalker_2/weapons/shotgun/SM_shg_spsa00/Textures/T_shg_spsa00_01_D.T_shg_spsa00_01_D",["texture2d /game/_stalker_2/weapons/shotgun/sm_shg_spsa00/textures/t_shg_spsa00_02_d.t_shg_spsa00_02_d"]="/Game/_Stalker_2/weapons/shotgun/SM_shg_spsa00/Textures/T_shg_spsa00_02_D.T_shg_spsa00_02_D"}},["GunSPSA_Sniper_SG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SPSA/T_inv_w_spsa_body.T_inv_w_spsa_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SPSA/T_inv_w_spsa_body_upgrade.T_inv_w_spsa_body_upgrade"},["kind"]="GunSPSA_Sniper_SG",["label"]="«Нарезняк»",["parts"]={["sm_wpn_spsa00_sm_breech"]=true,["sm_wpn_spsa00_sm_carrier"]=true,["sm_wpn_spsa00_sm_offset"]=true,["sm_wpn_spsa00_sm_operating_handle"]=true,["sm_wpn_spsa00_sm_pomp_action"]=true,["sm_wpn_spsa00_sm_stock_ring"]=true,["sm_wpn_spsa00_sm_trigger"]=true},["skeletal"]="sk_spsa00",["stock"]={["texture2d /game/_stalker_2/weapons/shotgun/sm_shg_spsa00/textures/t_shg_spsa00_01_d.t_shg_spsa00_01_d"]="/Game/_Stalker_2/weapons/shotgun/SM_shg_spsa00/Textures/T_shg_spsa00_01_D.T_shg_spsa00_01_D",["texture2d /game/_stalker_2/weapons/shotgun/sm_shg_spsa00/textures/t_shg_spsa00_02_d.t_shg_spsa00_02_d"]="/Game/_Stalker_2/weapons/shotgun/SM_shg_spsa00/Textures/T_shg_spsa00_02_D.T_shg_spsa00_02_D"}},["GunSVDM_SP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SVDM/T_inv_w_svdm_body.T_inv_w_svdm_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SVDM/T_inv_w_svdm_body_upgrade.T_inv_w_svdm_body_upgrade"},["kind"]="GunSVDM_SP",["label"]="СВДМ-2",["parts"]={["sm_wpn_svm_sm_bolt_action"]=true,["sm_wpn_svm_sm_magazine_tab"]=true,["sm_wpn_svm_sm_offset"]=true,["sm_wpn_svm_sm_selector_plate"]=true,["sm_wpn_svm_sm_trigger"]=true},["skeletal"]="sk_svm",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_svm/textures/t_sr_svm_d.t_sr_svm_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_svm/Textures/T_sr_svm_D.T_sr_svm_D"}},["GunSVU_CQB_SP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SVU/T_inv_w_svu_body.T_inv_w_svu_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SVU/T_inv_w_svu_body_upgrade.T_inv_w_svu_body_upgrade"},["kind"]="GunSVU_CQB_SP",["label"]="«Максимум»",["parts"]={["sm_wpn_svu_sm_bolt_action"]=true,["sm_wpn_svu_sm_magazine_tab"]=true,["sm_wpn_svu_sm_offset"]=true,["sm_wpn_svu_sm_ring"]=true,["sm_wpn_svu_sm_selector_plate"]=true,["sm_wpn_svu_sm_trigger"]=true},["skeletal"]="sk_svu",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_svu/textures/t_sr_svu_d.t_sr_svu_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_svu/Textures/T_sr_svu_D.T_sr_svu_D"}},["GunSVU_SP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SVU/T_inv_w_svu_body.T_inv_w_svu_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SVU/T_inv_w_svu_body_upgrade.T_inv_w_svu_body_upgrade"},["kind"]="GunSVU_SP",["label"]="СВУ-МК С-3",["parts"]={["sm_wpn_svu_sm_bolt_action"]=true,["sm_wpn_svu_sm_magazine_tab"]=true,["sm_wpn_svu_sm_offset"]=true,["sm_wpn_svu_sm_ring"]=true,["sm_wpn_svu_sm_selector_plate"]=true,["sm_wpn_svu_sm_trigger"]=true},["skeletal"]="sk_svu",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_svu/textures/t_sr_svu_d.t_sr_svu_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_svu/Textures/T_sr_svu_D.T_sr_svu_D"}},["GunTOZ_SG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/TOZ/T_inv_w_toz_body.T_inv_w_toz_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/TOZ/T_inv_w_toz_body_upgrade.T_inv_w_toz_body_upgrade"},["kind"]="GunTOZ_SG",["label"]="ТОЗ-34",["parts"]={["sm_wpn_toz34_sm_barrel"]=true,["sm_wpn_toz34_sm_ejector"]=true,["sm_wpn_toz34_sm_offset"]=true,["sm_wpn_toz34_sm_ring"]=true,["sm_wpn_toz34_sm_selector_plate"]=true,["sm_wpn_toz34_sm_switch"]=true,["sm_wpn_toz34_sm_trigger1"]=true,["sm_wpn_toz34_sm_trigger2"]=true},["skeletal"]="sk_toz34",["stock"]={["texture2d /game/_stalker_2/weapons/shotgun/sg_toz/textures/t_shg_toz_d.t_shg_toz_d"]="/Game/_Stalker_2/weapons/shotgun/sg_toz/Textures/T_shg_toz_D.T_shg_toz_D"}},["GunThreeLine_SP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/ThreeLine/T_inv_w_threeline_body.T_inv_w_threeline_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/ThreeLine/T_inv_w_threeline_body_upgrade.T_inv_w_threeline_body_upgrade"},["kind"]="GunThreeLine_SP",["label"]="Трёхлинейка",["parts"]={["sm_threeline_sm_bolt"]=true,["sm_threeline_sm_guide_bar"]=true,["sm_threeline_sm_hammer"]=true,["sm_threeline_sm_magazine_follower"]=true,["sm_threeline_sm_offset"]=true,["sm_threeline_sm_trigger"]=true},["skeletal"]="sk_threeline",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_threeline/textures/t_sr_threeline_loge_d.t_sr_threeline_loge_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_ThreeLine/Textures/T_sr_threeline_loge_D.T_sr_threeline_loge_D",["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_threeline/textures/t_sr_threeline_rifle_d.t_sr_threeline_rifle_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_ThreeLine/Textures/T_sr_threeline_rifle_D.T_sr_threeline_rifle_D"}},["GunTundra_DMR"]={["icons"]={[1]="/S2_DLC1/UI/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SKP/T_inv_w_skp_tundra_body.T_inv_w_skp_tundra_body",[2]="/S2_DLC1/UI/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SKP/T_inv_w_skp_tundra_body_upgrade.T_inv_w_skp_tundra_body_upgrade"},["kind"]="GunTundra_DMR",["label"]="«Справедливость»",["parts"]={["sm_wpn_skp_polymer_bolt"]=true,["sm_wpn_skp_polymer_bolt_carrier"]=true,["sm_wpn_skp_polymer_magazine_tab_02"]=true,["sm_wpn_skp_polymer_trigger"]=true,["sm_wpn_skp_tundra_magazine_tab_01"]=true,["sm_wpn_skp_tundra_offset"]=true},["skeletal"]="sk_skp",["stock"]={["texture2d /game/_dlc1/weapons/dmr/dmr_skp/skins/tundra/textures/t_wpn_skp_skintundra_woodenbody_01_d.t_wpn_skp_skintundra_woodenbody_01_d"]="/Game/_DLC1/Weapons/DMR/dmr_SKP/Skins/Tundra/Textures/T_Wpn_SKP_SkinTundra_WoodenBody_01_D.T_Wpn_SKP_SkinTundra_WoodenBody_01_D",["texture2d /game/_stalker_2/weapons/dmr/dmr_skp/textures/t_wpn_skp_body_01_d.t_wpn_skp_body_01_d"]="/Game/_Stalker_2/weapons/DMR/dmr_skp/Textures/T_Wpn_SKP_Body_01_D.T_Wpn_SKP_Body_01_D"}},["GunUDP_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/UDP/T_inv_w_udp_body.T_inv_w_udp_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/UDP/T_inv_w_udp_body_upgrade.T_inv_w_udp_body_upgrade"},["kind"]="GunUDP_HG",["label"]="UDP Compact",["parts"]={["sm_wpn_udp_sm_hummer"]=true,["sm_wpn_udp_sm_lock"]=true,["sm_wpn_udp_sm_magazine_tab"]=true,["sm_wpn_udp_sm_offset"]=true,["sm_wpn_udp_sm_safety"]=true,["sm_wpn_udp_sm_shutter"]=true,["sm_wpn_udp_sm_titing_barrel"]=true,["sm_wpn_udp_sm_trigger"]=true},["skeletal"]="sk_udp",["stock"]={["texture2d /game/_stalker_2/weapons/pistol/p_udp/textures/t_p_udp_d.t_p_udp_d"]="/Game/_Stalker_2/weapons/pistol/p_udp/Textures/T_p_udp_D.T_p_udp_D",["texture2d /game/_stalker_2/weapons/pistol/p_udp/textures/t_pt_udp_mag_d.t_pt_udp_mag_d"]="/Game/_Stalker_2/weapons/pistol/p_udp/Textures/T_pt_udp_mag_D.T_pt_udp_mag_D"}},["GunViper_PP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Viper/T_inv_w_viper_body.T_inv_w_viper_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Viper/T_inv_w_viper_body_upgrade.T_inv_w_viper_body_upgrade"},["kind"]="GunViper_PP",["label"]="Viper-5",["parts"]={["sm_wpn_smg_vip_sm_bolt"]=true,["sm_wpn_smg_vip_sm_buttstock"]=true,["sm_wpn_smg_vip_sm_clip_latch"]=true,["sm_wpn_smg_vip_sm_coking_handle"]=true,["sm_wpn_smg_vip_sm_level_selector"]=true,["sm_wpn_smg_vip_sm_offset"]=true,["sm_wpn_smg_vip_sm_trigger"]=true},["skeletal"]="sk_vip",["stock"]={["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/pp_vip/textures/sm_smg_vip_d.sm_smg_vip_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/pp_vip/Textures/SM_smg_vip_D.SM_smg_vip_D",["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/pp_vip/textures/sm_smg_vip_mag_d.sm_smg_vip_mag_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/pp_vip/Textures/SM_smg_vip_mag_D.SM_smg_vip_mag_D"}},["GunWarszawa_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Arev/T_inv_w_arev_body.T_inv_w_arev_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Arev/T_inv_w_arev_body_upgrade.T_inv_w_arev_body_upgrade"},["kind"]="GunWarszawa_AR",["label"]="Warszawa",["parts"]={["sm_arev_base_sm_bolt"]=true,["sm_arev_base_sm_bolt_charging_handle"]=true,["sm_arev_base_sm_bolt_charging_handle_part"]=true,["sm_arev_base_sm_bolt_lock"]=true,["sm_arev_base_sm_clip_latch"]=true,["sm_arev_base_sm_magazine_tab"]=true,["sm_arev_base_sm_offset"]=true,["sm_arev_base_sm_safety"]=true,["sm_arev_base_sm_trigger"]=true,["sm_wpn_arev_handguard_01"]=true,["sm_wpn_arev_stock_01"]=true},["skeletal"]="sk_arev",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/st_arev/textures/t_wpn_arev_barrel_01_d.t_wpn_arev_barrel_01_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_arev/Textures/T_Wpn_Arev_Barrel_01_D.T_Wpn_Arev_Barrel_01_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_arev/textures/t_wpn_arev_lower_01_d.t_wpn_arev_lower_01_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_arev/Textures/T_Wpn_Arev_Lower_01_D.T_Wpn_Arev_Lower_01_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_arev/textures/t_wpn_arev_upper_01_d.t_wpn_arev_upper_01_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_arev/Textures/T_Wpn_Arev_Upper_01_D.T_Wpn_Arev_Upper_01_D"}},["GunZubr_PP"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Zubr/T_inv_w_zubr_body.T_inv_w_zubr_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Zubr/T_inv_w_zubr_body_upgrade.T_inv_w_zubr_body_upgrade"},["kind"]="GunZubr_PP",["label"]="«Зубр-19»",["parts"]={["sm_wpn_zubr0_sm_magazine_tab"]=true,["sm_wpn_zubr0_sm_offset"]=true,["sm_wpn_zubr0_sm_r_circle"]=true,["sm_wpn_zubr0_sm_selector_plate"]=true,["sm_wpn_zubr0_sm_shutter"]=true,["sm_wpn_zubr0_sm_trigger"]=true},["skeletal"]="sk_zubr0",["stock"]={["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/pp_zubr0/textures/t_smg_zubr0_d.t_smg_zubr0_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/pp_zubr0/Textures/T_smg_zubr0_D.T_smg_zubr0_D"}},["Gun_Cavalier_SR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M701/T_inv_w_m701_body.T_inv_w_m701_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M701/T_inv_w_m701_body_upgrade.T_inv_w_m701_body_upgrade"},["kind"]="Gun_Cavalier_SR",["label"]="«Кавалерист»",["parts"]={["sm_wpn_m701_sm_bolt_action"]=true,["sm_wpn_m701_sm_magazine_tab"]=true,["sm_wpn_m701_sm_offset"]=true,["sm_wpn_m701_sm_safety"]=true,["sm_wpn_m701_sm_trigger"]=true},["skeletal"]="sk_m701",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_m701/textures/t_sr_m701_d.t_sr_m701_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_m701/Textures/T_sr_m701_D.T_sr_m701_D"}},["Gun_Combatant_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AK74/T_inv_w_combatant_body.T_inv_w_combatant_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AK74/T_inv_w_combatant_body_upgrade.T_inv_w_combatant_body_upgrade"},["kind"]="Gun_Combatant_AR",["label"]="«Комбатант»",["parts"]={["sm_wpn_ak74_sm_magazine_tab"]=true,["sm_wpn_ak74_sm_offset"]=true,["sm_wpn_ak74_sm_ring"]=true,["sm_wpn_ak74_sm_selector_plate"]=true,["sm_wpn_ak74_sm_shutter"]=true,["sm_wpn_ak74_sm_trigger"]=true},["skeletal"]="sk_ak74",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/textures/t_ar_ak74_1id_d.t_ar_ak74_1id_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/Textures/T_ar_ak74_1ID_D.T_ar_ak74_1ID_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/textures/t_ar_ak74_2id_d.t_ar_ak74_2id_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/Textures/T_ar_ak74_2ID_D.T_ar_ak74_2ID_D"}},["Gun_Deadeye_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/UDP/T_inv_w_deadeye_body.T_inv_w_deadeye_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/UDP/T_inv_w_deadeye_body_upgrade.T_inv_w_deadeye_body_upgrade"},["kind"]="Gun_Deadeye_HG",["label"]="Ложная слепота",["parts"]={["sm_wpn_udp_faust_sm_hummer"]=true,["sm_wpn_udp_faust_sm_lock"]=true,["sm_wpn_udp_faust_sm_magazine_tab"]=true,["sm_wpn_udp_faust_sm_offset"]=true,["sm_wpn_udp_faust_sm_safety"]=true,["sm_wpn_udp_faust_sm_shutter"]=true,["sm_wpn_udp_faust_sm_titing_barrel"]=true,["sm_wpn_udp_faust_sm_trigger"]=true},["skeletal"]="sk_udp",["stock"]={["texture2d /game/_stalker_2/weapons/pistol/p_udp/skins/deadeye/textures/t_pt_udp_skin_deadeye_d.t_pt_udp_skin_deadeye_d"]="/Game/_Stalker_2/weapons/pistol/p_udp/skins/Deadeye/Textures/T_pt_udp_skin_deadeye_D.T_pt_udp_skin_deadeye_D",["texture2d /game/_stalker_2/weapons/pistol/p_udp/textures/t_pt_udp_comp_d.t_pt_udp_comp_d"]="/Game/_Stalker_2/weapons/pistol/p_udp/Textures/T_pt_udp_comp_D.T_pt_udp_comp_D",["texture2d /game/_stalker_2/weapons/pistol/p_udp/textures/t_pt_udp_is_d.t_pt_udp_is_d"]="/Game/_Stalker_2/weapons/pistol/p_udp/Textures/T_pt_udp_is_D.T_pt_udp_is_D",["texture2d /game/_stalker_2/weapons/pistol/p_udp/textures/t_pt_udp_rubber_d.t_pt_udp_rubber_d"]="/Game/_Stalker_2/weapons/pistol/p_udp/Textures/T_pt_udp_rubber_D.T_pt_udp_rubber_D"}},["Gun_Decider_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Fora/T_inv_w_decider_body.T_inv_w_decider_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Fora/T_inv_w_decider_body_upgrade.T_inv_w_decider_body_upgrade"},["kind"]="Gun_Decider_AR",["label"]="«Решала»",["parts"]={["sm_wpn_fora0_sm_bolt"]=true,["sm_wpn_fora0_sm_bolt_action"]=true,["sm_wpn_fora0_sm_clip_latch"]=true,["sm_wpn_fora0_sm_coking_handle"]=true,["sm_wpn_fora0_sm_offset"]=true,["sm_wpn_fora0_sm_release_level"]=true,["sm_wpn_fora0_sm_selector_level"]=true,["sm_wpn_fora0_sm_trigger"]=true},["skeletal"]="sk_fora0",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_fora0/t_ar_fora0_a_d.t_ar_fora0_a_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_fora0/T_ar_fora0_a_D.T_ar_fora0_a_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_fora0/t_ar_fora0_b_d.t_ar_fora0_b_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_fora0/T_ar_fora0_b_D.T_ar_fora0_b_D"}},["Gun_Drowned_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AK74/T_inv_w_drowned_body.T_inv_w_drowned_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AK74/T_inv_w_drowned_body_upgrade.T_inv_w_drowned_body_upgrade"},["kind"]="Gun_Drowned_AR",["label"]="«Утопленник»",["parts"]={["sm_wpn_ak74_sm_magazine_tab"]=true,["sm_wpn_ak74_sm_offset"]=true,["sm_wpn_ak74_sm_ring"]=true,["sm_wpn_ak74_sm_selector_plate"]=true,["sm_wpn_ak74_sm_shutter"]=true,["sm_wpn_ak74_sm_trigger"]=true},["skeletal"]="sk_ak74",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/skins/drowned/textures/t_ar_ak74_1id_skin_drowned_d.t_ar_ak74_1id_skin_drowned_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/skins/drowned/Textures/T_ar_ak74_1ID_skin_drowned_D.T_ar_ak74_1ID_skin_drowned_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/skins/drowned/textures/t_ar_ak74_2id_skin_drowned_d.t_ar_ak74_2id_skin_drowned_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/skins/drowned/Textures/T_ar_ak74_2ID_skin_drowned_D.T_ar_ak74_2ID_skin_drowned_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/textures/t_ar_ak_mag_d.t_ar_ak_mag_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/Textures/T_ar_ak_mag_D.T_ar_ak_mag_D"}},["Gun_EM1_SR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Gauss/T_inv_w_gauss_body.T_inv_w_gauss_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Gauss/T_inv_w_gauss_body_upgrade.T_inv_w_gauss_body_upgrade"},["kind"]="Gun_EM1_SR",["label"]="ЭМ-1",["parts"]={["sm_wpn_gauss_sm_magazine_tab"]=true,["sm_wpn_gauss_sm_offset"]=true,["sm_wpn_gauss_sm_shutter"]=true,["sm_wpn_gauss_sm_switch"]=true,["sm_wpn_gauss_sm_switch_2"]=true,["sm_wpn_gauss_sm_trigger"]=true,["sm_wpn_gauss_sm_trigger_2"]=true},["skeletal"]="sk_gauss",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sm_sr_gauss/textures/t_sr_gauss_1d_d.t_sr_gauss_1d_d"]="/Game/_Stalker_2/weapons/sniper_riffle/SM_sr_gauss/Textures/T_sr_gauss_1D_D.T_sr_gauss_1D_D",["texture2d /game/_stalker_2/weapons/sniper_riffle/sm_sr_gauss/textures/t_sr_gauss_2d_d.t_sr_gauss_2d_d"]="/Game/_Stalker_2/weapons/sniper_riffle/SM_sr_gauss/Textures/T_sr_gauss_2D_D.T_sr_gauss_2D_D"}},["Gun_Encourage_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/APB/T_inv_w_encourag_body.T_inv_w_encourag_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/APB/T_inv_w_encourag_body_upgrade.T_inv_w_encourag_body_upgrade"},["kind"]="Gun_Encourage_HG",["label"]="«Наставник»",["parts"]={["sm_wpn_apb_sm_delay"]=true,["sm_wpn_apb_sm_hammer"]=true,["sm_wpn_apb_sm_offset"]=true,["sm_wpn_apb_sm_safety"]=true,["sm_wpn_apb_sm_slide"]=true,["sm_wpn_apb_sm_trigger"]=true},["skeletal"]="sk_apb",["stock"]={["texture2d /game/_stalker_2/weapons/pistol/p_apb/skins/encouragement/textures/t_pt_apb_skin_encouragement_d.t_pt_apb_skin_encouragement_d"]="/Game/_Stalker_2/weapons/pistol/p_apb/skins/encouragement/Textures/T_pt_apb_skin_encouragement_D.T_pt_apb_skin_encouragement_D"}},["Gun_FDensity_MG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PKP/T_inv_w_pkp_body.T_inv_w_pkp_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PKP/T_inv_w_pkp_body_upgrade.T_inv_w_pkp_body_upgrade"},["kind"]="Gun_FDensity_MG",["label"]="«Рой»",["parts"]={["sm_wpn_pkp00000_sm_belt_tip"]=true,["sm_wpn_pkp00000_sm_bolt"]=true,["sm_wpn_pkp00000_sm_cap_left"]=true,["sm_wpn_pkp00000_sm_cap_right"]=true,["sm_wpn_pkp00000_sm_cap_side_left"]=true,["sm_wpn_pkp00000_sm_handle"]=true,["sm_wpn_pkp00000_sm_handle_main"]=true,["sm_wpn_pkp00000_sm_offset"]=true,["sm_wpn_pkp00000_sm_shutter"]=true,["sm_wpn_pkp00000_sm_top"]=true,["sm_wpn_pkp00000_sm_top_button_lock"]=true,["sm_wpn_pkp00000_sm_trigger"]=true},["skeletal"]="sk_mgp",["stock"]={["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_mgp/textures/t_mgp_part1_d.t_mgp_part1_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_mgp/Textures/T_mgp_part1_D.T_mgp_part1_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_mgp/textures/t_mgp_part2_d.t_mgp_part2_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_mgp/Textures/T_mgp_part2_D.T_mgp_part2_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_mgp/textures/t_mgp_part3_d.t_mgp_part3_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_mgp/Textures/T_mgp_part3_D.T_mgp_part3_D"}},["Gun_GStreet_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M10/T_inv_w_m10_body.T_inv_w_m10_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M10/T_inv_w_m10_body_upgrade.T_inv_w_m10_body_upgrade"},["kind"]="Gun_GStreet_HG",["label"]="«Гангстер»",["parts"]={["sm_wpn_m1000_sm_bolt_handle"]=true,["sm_wpn_m1000_sm_clip_latch"]=true,["sm_wpn_m1000_sm_level_selector"]=true,["sm_wpn_m1000_sm_offset"]=true,["sm_wpn_m1000_sm_trigger"]=true,["sm_wpn_m1000_sm_wire_frame_stock"]=true},["skeletal"]="sk_m1000",["stock"]={["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/sm_smg_m1000/t_smg_m1000_d.t_smg_m1000_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/SM_smg_m1000/T_smg_m1000_D.T_smg_m1000_D"}},["Gun_Gabion_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Lavina/T_inv_w_gabion_body.T_inv_w_gabion_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Lavina/T_inv_w_gabion_body_upgrade.T_inv_w_gabion_body_upgrade"},["kind"]="Gun_Gabion_AR",["label"]="СА-У «Габион»",["parts"]={["sm_wpn_lav_sm_magazine_tab"]=true,["sm_wpn_lav_sm_ring"]=true,["sm_wpn_lav_sm_selector_plate"]=true,["sm_wpn_lav_sm_shutter"]=true,["sm_wpn_lav_sm_trigger"]=true,["sm_wpn_lavina_gabion_sm_offset"]=true},["skeletal"]="sk_lav",["stock"]={["texture2d /game/gamelite/dlcgamedata/deluxe/content/weapons/assaultrifle/lavina/skins/gabion/textures/t_ar_lavina_skin_gabion_attachments_d.t_ar_lavina_skin_gabion_attachments_d"]="/Game/GameLite/DLCGameData/Deluxe/Content/Weapons/AssaultRifle/Lavina/Skins/gabion/Textures/T_ar_lavina_skin_gabion_attachments_D.T_ar_lavina_skin_gabion_attachments_D",["texture2d /game/gamelite/dlcgamedata/deluxe/content/weapons/assaultrifle/lavina/skins/gabion/textures/t_ar_lavina_skin_gabion_d.t_ar_lavina_skin_gabion_d"]="/Game/GameLite/DLCGameData/Deluxe/Content/Weapons/AssaultRifle/Lavina/Skins/gabion/Textures/T_ar_lavina_skin_gabion_D.T_ar_lavina_skin_gabion_D"}},["Gun_Krivenko_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/UDP/T_inv_w_krivenko_body.T_inv_w_krivenko_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/UDP/T_inv_w_krivenko_body_upgrade.T_inv_w_krivenko_body_upgrade"},["kind"]="Gun_Krivenko_HG",["label"]="«Гамбит»",["parts"]={["sm_wpn_udp_sm_hummer"]=true,["sm_wpn_udp_sm_lock"]=true,["sm_wpn_udp_sm_magazine_tab"]=true,["sm_wpn_udp_sm_offset"]=true,["sm_wpn_udp_sm_safety"]=true,["sm_wpn_udp_sm_shutter"]=true,["sm_wpn_udp_sm_titing_barrel"]=true,["sm_wpn_udp_sm_trigger"]=true},["skeletal"]="sk_udp",["stock"]={["texture2d /game/_stalker_2/weapons/pistol/p_udp/skins/krivenko/textures/t_pt_udp_skin_krivenko_d.t_pt_udp_skin_krivenko_d"]="/Game/_Stalker_2/weapons/pistol/p_udp/skins/krivenko/Textures/T_pt_udp_skin_krivenko_D.T_pt_udp_skin_krivenko_D",["texture2d /game/_stalker_2/weapons/pistol/p_udp/textures/t_pt_udp_is_d.t_pt_udp_is_d"]="/Game/_Stalker_2/weapons/pistol/p_udp/Textures/T_pt_udp_is_D.T_pt_udp_is_D"}},["Gun_Logarithm_SMG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Integral/T_inv_w_logarithm_body.T_inv_w_logarithm_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Integral/T_inv_w_logarithm_body_upgrade.T_inv_w_logarithm_body_upgrade"},["kind"]="Gun_Logarithm_SMG",["label"]="«Риман»",["parts"]={["sm_wpn_integ_sm_bolt"]=true,["sm_wpn_integ_sm_bolt_lock"]=true,["sm_wpn_integ_sm_charge_handle"]=true,["sm_wpn_integ_sm_clip_catch"]=true,["sm_wpn_integ_sm_frame"]=true,["sm_wpn_integ_sm_offset"]=true,["sm_wpn_integ_sm_selector_level"]=true,["sm_wpn_integ_sm_trigger"]=true},["skeletal"]="sk_integ",["stock"]={["texture2d /game/gamelite/dlcgamedata/deluxe/content/weapons/smg/integral/skins/riemann/textures/t_smg_integral_skin_riemann_d.t_smg_integral_skin_riemann_d"]="/Game/GameLite/DLCGameData/Deluxe/Content/Weapons/SMG/Integral/Skins/riemann/Textures/T_smg_integral_skin_riemann_D.T_smg_integral_skin_riemann_D"}},["Gun_Lummox_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AK74/T_inv_w_ak74_body.T_inv_w_ak74_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AK74/T_inv_w_ak74_body_upgrade.T_inv_w_ak74_body_upgrade"},["kind"]="Gun_Lummox_AR",["label"]="АКМ-74С Гриши Валенка",["parts"]={["sm_wpn_ak74_sm_magazine_tab"]=true,["sm_wpn_ak74_sm_offset"]=true,["sm_wpn_ak74_sm_ring"]=true,["sm_wpn_ak74_sm_selector_plate"]=true,["sm_wpn_ak74_sm_shutter"]=true,["sm_wpn_ak74_sm_trigger"]=true},["skeletal"]="sk_ak74",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/textures/t_ar_ak74_1id_d.t_ar_ak74_1id_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/Textures/T_ar_ak74_1ID_D.T_ar_ak74_1ID_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/textures/t_ar_ak74_2id_d.t_ar_ak74_2id_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/Textures/T_ar_ak74_2ID_D.T_ar_ak74_2ID_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/st_ak74/textures/t_ar_ak_mag_d.t_ar_ak_mag_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_ak74/Textures/T_ar_ak_mag_D.T_ar_ak_mag_D"}},["Gun_Lynx_SR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SVDM/T_inv_w_lynx_body.T_inv_w_lynx_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SVDM/T_inv_w_lynx_body_upgrade.T_inv_w_lynx_body_upgrade"},["kind"]="Gun_Lynx_SR",["label"]="«Рысь»",["parts"]={["sm_wpn_svm_sm_bolt_action"]=true,["sm_wpn_svm_sm_magazine_tab"]=true,["sm_wpn_svm_sm_offset"]=true,["sm_wpn_svm_sm_selector_plate"]=true,["sm_wpn_svm_sm_trigger"]=true},["skeletal"]="sk_svm",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_svm/skins/lynx/textures/t_sr_svm_skin_lynx_d.t_sr_svm_skin_lynx_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_svm/skins/lynx/Textures/T_sr_svm_skin_lynx_D.T_sr_svm_skin_lynx_D"}},["Gun_Margach_SG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/D12/T_inv_w_margach_body.T_inv_w_margach_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/D12/T_inv_w_margach_body_upgrade.T_inv_w_margach_body_upgrade"},["kind"]="Gun_Margach_SG",["label"]="«Маргач Д-12МТ»",["parts"]={["sm_d12_margach_sm_bolt"]=true,["sm_d12_margach_sm_offset"]=true,["sm_wpn_d1200_sm_clip_latch"]=true,["sm_wpn_d1200_sm_guard"]=true,["sm_wpn_d1200_sm_safety"]=true,["sm_wpn_d1200_sm_trigger"]=true},["skeletal"]="sk_d1200",["stock"]={["texture2d /game/gamelite/dlcgamedata/ultimate/content/weapons/shotgun/d12/skins/margach/textures/t_shg_d12_skin_margach_d.t_shg_d12_skin_margach_d"]="/Game/GameLite/DLCGameData/Ultimate/Content/Weapons/Shotgun/D12/Skins/Margach/Textures/T_shg_d12_skin_margach_D.T_shg_d12_skin_margach_D",["texture2d /game/gamelite/dlcgamedata/ultimate/content/weapons/shotgun/d12/skins/margach/textures/t_shg_d12_skin_margach_grip_d.t_shg_d12_skin_margach_grip_d"]="/Game/GameLite/DLCGameData/Ultimate/Content/Weapons/Shotgun/D12/Skins/Margach/Textures/T_shg_d12_skin_margach_grip_D.T_shg_d12_skin_margach_grip_D",["texture2d /game/gamelite/dlcgamedata/ultimate/content/weapons/shotgun/d12/skins/margach/textures/t_shg_d12_skin_margach_quadrail_d.t_shg_d12_skin_margach_quadrail_d"]="/Game/GameLite/DLCGameData/Ultimate/Content/Weapons/Shotgun/D12/Skins/Margach/Textures/T_shg_d12_skin_margach_quadrail_D.T_shg_d12_skin_margach_quadrail_D",["texture2d /game/gamelite/dlcgamedata/ultimate/content/weapons/shotgun/d12/skins/margach/textures/t_shg_d12_skin_margach_stock_d.t_shg_d12_skin_margach_stock_d"]="/Game/GameLite/DLCGameData/Ultimate/Content/Weapons/Shotgun/D12/Skins/Margach/Textures/T_shg_d12_skin_margach_stock_D.T_shg_d12_skin_margach_stock_D"}},["Gun_Merc_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Gvintar/T_inv_w_merc_body.T_inv_w_merc_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Gvintar/T_inv_w_merc_body_upgrade.T_inv_w_merc_body_upgrade"},["kind"]="Gun_Merc_AR",["label"]="«Наёмник»",["parts"]={["sm_wpn_gvi_sm_magazine_tab"]=true,["sm_wpn_gvi_sm_offset"]=true,["sm_wpn_gvi_sm_selector_plate"]=true,["sm_wpn_gvi_sm_shutter"]=true,["sm_wpn_gvi_sm_trigger"]=true},["skeletal"]="sk_gvi",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_gvintar0/skins/mercenary/textures/t_sr_gvi_skin_mercenary_d.t_sr_gvi_skin_mercenary_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_gvintar0/skins/mercenary/Textures/T_sr_gvi_skin_mercenary_D.T_sr_gvi_skin_mercenary_D"}},["Gun_ModelCompact_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Rhino/T_inv_w_rhino_body.T_inv_w_rhino_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Rhino/T_inv_w_rhino_body_upgrade.T_inv_w_rhino_body_upgrade"},["kind"]="Gun_ModelCompact_HG",["label"]="Model Compact-Special",["parts"]={["sm_wpn_rhino00000_sm_button"]=true,["sm_wpn_rhino00000_sm_drum"]=true,["sm_wpn_rhino00000_sm_drum_lock"]=true,["sm_wpn_rhino00000_sm_hammer"]=true,["sm_wpn_rhino00000_sm_loader"]=true,["sm_wpn_rhino00000_sm_loader_injcetor"]=true,["sm_wpn_rhino00000_sm_offset"]=true,["sm_wpn_rhino00000_sm_open"]=true,["sm_wpn_rhino00000_sm_trigger"]=true},["skeletal"]="sk_rhino00000",["stock"]={["texture2d /game/gamelite/dlcgamedata/ultimate/content/weapons/handgun/rhino/skins/modcomp/textures/t_pt_rhino_skin_modcomp_barell_d.t_pt_rhino_skin_modcomp_barell_d"]="/Game/GameLite/DLCGameData/Ultimate/Content/Weapons/Handgun/Rhino/Skins/modcomp/Textures/T_pt_rhino_skin_modcomp_barell_D.T_pt_rhino_skin_modcomp_barell_D",["texture2d /game/gamelite/dlcgamedata/ultimate/content/weapons/handgun/rhino/skins/modcomp/textures/t_pt_rhino_skin_modcomp_d.t_pt_rhino_skin_modcomp_d"]="/Game/GameLite/DLCGameData/Ultimate/Content/Weapons/Handgun/Rhino/Skins/modcomp/Textures/T_pt_rhino_skin_modcomp_D.T_pt_rhino_skin_modcomp_D",["texture2d /game/gamelite/dlcgamedata/ultimate/content/weapons/handgun/rhino/skins/modcomp/textures/t_pt_rhino_skin_modcomp_grip_d.t_pt_rhino_skin_modcomp_grip_d"]="/Game/GameLite/DLCGameData/Ultimate/Content/Weapons/Handgun/Rhino/Skins/modcomp/Textures/T_pt_rhino_skin_modcomp_grip_D.T_pt_rhino_skin_modcomp_grip_D"}},["Gun_ModelSpecial_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Rhino/T_inv_w_modelspecial_body.T_inv_w_modelspecial_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Rhino/T_inv_w_modelspecial_body_upgrade.T_inv_w_modelspecial_body_upgrade"},["kind"]="Gun_ModelSpecial_HG",["label"]="Model Competitor",["parts"]={["sm_wpn_rhino00000_sm_button"]=true,["sm_wpn_rhino00000_sm_drum"]=true,["sm_wpn_rhino00000_sm_drum_lock"]=true,["sm_wpn_rhino00000_sm_loader"]=true,["sm_wpn_rhino00000_sm_loader_injcetor"]=true,["sm_wpn_rhino00000_sm_open"]=true,["sm_wpn_rhino00000_sm_trigger"]=true,["sm_wpn_rhino_modcomp_sm_hammer"]=true,["sm_wpn_rhino_modcomp_sm_offset"]=true},["skeletal"]="sk_rhino00000",["stock"]={["texture2d /game/gamelite/dlcgamedata/ultimate/content/weapons/handgun/rhino/skins/modcomp/textures/t_pt_rhino_skin_modcomp_barell_d.t_pt_rhino_skin_modcomp_barell_d"]="/Game/GameLite/DLCGameData/Ultimate/Content/Weapons/Handgun/Rhino/Skins/modcomp/Textures/T_pt_rhino_skin_modcomp_barell_D.T_pt_rhino_skin_modcomp_barell_D",["texture2d /game/gamelite/dlcgamedata/ultimate/content/weapons/handgun/rhino/skins/modcomp/textures/t_pt_rhino_skin_modcomp_d.t_pt_rhino_skin_modcomp_d"]="/Game/GameLite/DLCGameData/Ultimate/Content/Weapons/Handgun/Rhino/Skins/modcomp/Textures/T_pt_rhino_skin_modcomp_D.T_pt_rhino_skin_modcomp_D",["texture2d /game/gamelite/dlcgamedata/ultimate/content/weapons/handgun/rhino/skins/modcomp/textures/t_pt_rhino_skin_modcomp_grip_d.t_pt_rhino_skin_modcomp_grip_d"]="/Game/GameLite/DLCGameData/Ultimate/Content/Weapons/Handgun/Rhino/Skins/modcomp/Textures/T_pt_rhino_skin_modcomp_grip_D.T_pt_rhino_skin_modcomp_grip_D"}},["Gun_Novator_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Fora/T_inv_w_novator_body.T_inv_w_novator_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Fora/T_inv_w_novator_body_upgrade.T_inv_w_novator_body_upgrade"},["kind"]="Gun_Novator_AR",["label"]="«Колыбельная»",["parts"]={["sm_wpn_fora0_sm_bolt"]=true,["sm_wpn_fora0_sm_bolt_action"]=true,["sm_wpn_fora0_sm_clip_latch"]=true,["sm_wpn_fora0_sm_coking_handle"]=true,["sm_wpn_fora0_sm_offset_novator"]=true,["sm_wpn_fora0_sm_release_level"]=true,["sm_wpn_fora0_sm_selector_level"]=true,["sm_wpn_fora0_sm_trigger"]=true},["skeletal"]="sk_fora0",["stock"]={["texture2d /game/gamelite/dlcgamedata/ultimate/content/weapons/assaultrifle/fora/skins/lullaby/textures/t_ar_fora_a_skin_lullaby_d.t_ar_fora_a_skin_lullaby_d"]="/Game/GameLite/DLCGameData/Ultimate/Content/Weapons/AssaultRifle/Fora/Skins/lullaby/Textures/T_ar_fora_a_skin_lullaby_D.T_ar_fora_a_skin_lullaby_D",["texture2d /game/gamelite/dlcgamedata/ultimate/content/weapons/assaultrifle/fora/skins/lullaby/textures/t_ar_fora_b_skin_lullaby_d.t_ar_fora_b_skin_lullaby_d"]="/Game/GameLite/DLCGameData/Ultimate/Content/Weapons/AssaultRifle/Fora/Skins/lullaby/Textures/T_ar_fora_b_skin_lullaby_D.T_ar_fora_b_skin_lullaby_D"}},["Gun_Partner_SR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Mark/T_inv_w_partner_body.T_inv_w_partner_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Mark/T_inv_w_partner_body_upgrade.T_inv_w_partner_body_upgrade"},["kind"]="Gun_Partner_SR",["label"]="«Напарник»",["parts"]={["sm_wpn_mar_sm_back_ring"]=true,["sm_wpn_mar_sm_bolt"]=true,["sm_wpn_mar_sm_bolt_action"]=true,["sm_wpn_mar_sm_clip_latch"]=true,["sm_wpn_mar_sm_fron_ring"]=true,["sm_wpn_mar_sm_offset"]=true,["sm_wpn_mar_sm_shutter_delay"]=true,["sm_wpn_mar_sm_trigger"]=true},["skeletal"]="sk_mar",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_carabine_mar/skins/partner/textures/t_sr_carabine_mar_skin_partner_d.t_sr_carabine_mar_skin_partner_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_carabine_mar/skins/partner/Textures/T_sr_carabine_mar_skin_partner_D.T_sr_carabine_mar_skin_partner_D"}},["Gun_PistolMonolith_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PM/T_inv_w_pm_monolith_body.T_inv_w_pm_monolith_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PM/T_inv_w_pm_monolith_body_upgrade.T_inv_w_pm_monolith_body_upgrade"},["kind"]="Gun_PistolMonolith_HG",["label"]="ПТМ «Монолит»",["parts"]={["sm_wpn_pm_sm_clip_latch"]=true,["sm_wpn_pm_sm_hammer"]=true,["sm_wpn_pm_sm_offset"]=true,["sm_wpn_pm_sm_safety"]=true,["sm_wpn_pm_sm_shutter_delay"]=true,["sm_wpn_pm_sm_slide"]=true,["sm_wpn_pm_sm_trigger"]=true},["skeletal"]="sk_pm",["stock"]={["texture2d /game/_stalker_2/weapons/pistol/p_pm/textures/t_pt_pm_d.t_pt_pm_d"]="/Game/_Stalker_2/weapons/pistol/p_pm/Textures/T_pt_pm_D.T_pt_pm_D",["texture2d /game/gamelite/dlcgamedata/deluxe/content/weapons/handgun/ptm/skins/monolith/textures/t_pt_ptm_skin_monolith_d.t_pt_ptm_skin_monolith_d"]="/Game/GameLite/DLCGameData/Deluxe/Content/Weapons/Handgun/PTM/Skins/monolith/Textures/T_pt_ptm_skin_monolith_D.T_pt_ptm_skin_monolith_D"}},["Gun_Predator_SG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M860/T_inv_w_predator_body.T_inv_w_predator_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M860/T_inv_w_predator_body_upgrade.T_inv_w_predator_body_upgrade"},["kind"]="Gun_Predator_SG",["label"]="«Хищник»",["parts"]={["sm_wpn_m86000_sm_action_bar_lock"]=true,["sm_wpn_m86000_sm_back_ring"]=true,["sm_wpn_m86000_sm_bolt_action"]=true,["sm_wpn_m86000_sm_carrier"]=true,["sm_wpn_m86000_sm_front_ring"]=true,["sm_wpn_m86000_sm_offset"]=true,["sm_wpn_m86000_sm_trigger"]=true},["skeletal"]="sk_m86000",["stock"]={["texture2d /game/_stalker_2/weapons/shotgun/sm_shg_m86000/skins/predator/textures/t_shg_m86000000000_skin_predator_a_d.t_shg_m86000000000_skin_predator_a_d"]="/Game/_Stalker_2/weapons/shotgun/SM_shg_m86000/skins/Predator/Textures/T_shg_m86000000000_skin_predator_a_D.T_shg_m86000000000_skin_predator_a_D",["texture2d /game/_stalker_2/weapons/shotgun/sm_shg_m86000/skins/predator/textures/t_shg_m86000000000_skin_predator_b_d.t_shg_m86000000000_skin_predator_b_d"]="/Game/_Stalker_2/weapons/shotgun/SM_shg_m86000/skins/Predator/Textures/T_shg_m86000000000_skin_predator_b_D.T_shg_m86000000000_skin_predator_b_D"}},["Gun_ProjectY_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PM/T_inv_w_kaimanov_body.T_inv_w_kaimanov_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PM/T_inv_w_kaimanov_body_upgrade.T_inv_w_kaimanov_body_upgrade"},["kind"]="Gun_ProjectY_HG",["label"]="«Лабиринт IV»",["parts"]={["sm_wpn_pm_sm_clip_latch"]=true,["sm_wpn_pm_sm_hammer"]=true,["sm_wpn_pm_sm_offset"]=true,["sm_wpn_pm_sm_safety"]=true,["sm_wpn_pm_sm_shutter_delay"]=true,["sm_wpn_pm_sm_slide"]=true,["sm_wpn_pm_sm_trigger"]=true},["skeletal"]="sk_pm",["stock"]={["texture2d /game/_stalker_2/weapons/pistol/p_pm/textures/t_pt_pm_d.t_pt_pm_d"]="/Game/_Stalker_2/weapons/pistol/p_pm/Textures/T_pt_pm_D.T_pt_pm_D"}},["Gun_Rail_SG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/TOZ/T_inv_w_toz_body.T_inv_w_toz_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/TOZ/T_inv_w_toz_body_upgrade.T_inv_w_toz_body_upgrade"},["kind"]="Gun_Rail_SG",["label"]="«Рельс»",["parts"]={["sm_wpn_toz34_sm_barrel"]=true,["sm_wpn_toz34_sm_ejector"]=true,["sm_wpn_toz34_sm_offset"]=true,["sm_wpn_toz34_sm_ring"]=true,["sm_wpn_toz34_sm_selector_plate"]=true,["sm_wpn_toz34_sm_switch"]=true,["sm_wpn_toz34_sm_trigger1"]=true,["sm_wpn_toz34_sm_trigger2"]=true},["skeletal"]="sk_toz34",["stock"]={["texture2d /game/_stalker_2/weapons/shotgun/sg_toz/textures/t_shg_toz_d.t_shg_toz_d"]="/Game/_Stalker_2/weapons/shotgun/sg_toz/Textures/T_shg_toz_D.T_shg_toz_D"}},["Gun_RatKiller_SMG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Zubr/T_inv_w_ratkiller_body.T_inv_w_ratkiller_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Zubr/T_inv_w_ratkiller_body_upgrade.T_inv_w_ratkiller_body_upgrade"},["kind"]="Gun_RatKiller_SMG",["label"]="«Крысобой»",["parts"]={["sm_wpn_zubr0_sm_magazine_tab"]=true,["sm_wpn_zubr0_sm_offset"]=true,["sm_wpn_zubr0_sm_r_circle"]=true,["sm_wpn_zubr0_sm_selector_plate"]=true,["sm_wpn_zubr0_sm_shutter"]=true,["sm_wpn_zubr0_sm_trigger"]=true},["skeletal"]="sk_zubr0",["stock"]={["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/pp_zubr0/textures/t_smg_zubr0_d.t_smg_zubr0_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/pp_zubr0/Textures/T_smg_zubr0_D.T_smg_zubr0_D"}},["Gun_Redemption_MG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PKP/T_inv_w_pkp_body.T_inv_w_pkp_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PKP/T_inv_w_pkp_body_upgrade.T_inv_w_pkp_body_upgrade"},["kind"]="Gun_Redemption_MG",["label"]="«Обещание»",["parts"]={["sm_wpn_pkp00000_sm_belt_tip"]=true,["sm_wpn_pkp00000_sm_bolt"]=true,["sm_wpn_pkp00000_sm_cap_left"]=true,["sm_wpn_pkp00000_sm_cap_right"]=true,["sm_wpn_pkp00000_sm_cap_side_left"]=true,["sm_wpn_pkp00000_sm_handle"]=true,["sm_wpn_pkp00000_sm_handle_main"]=true,["sm_wpn_pkp00000_sm_offset"]=true,["sm_wpn_pkp00000_sm_shutter"]=true,["sm_wpn_pkp00000_sm_top"]=true,["sm_wpn_pkp00000_sm_top_button_lock"]=true,["sm_wpn_pkp00000_sm_trigger"]=true},["skeletal"]="sk_mgp",["stock"]={["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_mgp/textures/t_mgp_part1_d.t_mgp_part1_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_mgp/Textures/T_mgp_part1_D.T_mgp_part1_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_mgp/textures/t_mgp_part2_d.t_mgp_part2_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_mgp/Textures/T_mgp_part2_D.T_mgp_part2_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_mgp/textures/t_mgp_part3_d.t_mgp_part3_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_mgp/Textures/T_mgp_part3_D.T_mgp_part3_D"}},["Gun_RifleMonolith_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M16/T_inv_w_m16_monolith_body.T_inv_w_m16_monolith_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M16/T_inv_w_m16_monolith_body_upgrade.T_inv_w_m16_monolith_body_upgrade"},["kind"]="Gun_RifleMonolith_AR",["label"]="AR416 «Монолит»",["parts"]={["sm_wpn_m160_sm_bolt"]=true,["sm_wpn_m160_sm_bolt_action"]=true,["sm_wpn_m160_sm_bolt_cap"]=true,["sm_wpn_m160_sm_chargin_latch"]=true,["sm_wpn_m160_sm_charging_handle"]=true,["sm_wpn_m160_sm_clip_latch"]=true,["sm_wpn_m160_sm_front_sight"]=true,["sm_wpn_m160_sm_offset"]=true,["sm_wpn_m160_sm_selector_level"]=true,["sm_wpn_m160_sm_trigger"]=true},["skeletal"]="sk_m160",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/ar_m160/t_ar_m160_mag_d.t_ar_m160_mag_d"]="/Game/_Stalker_2/weapons/sturm_riffle/ar_m160/T_ar_m160_mag_D.T_ar_m160_mag_D",["texture2d /game/gamelite/dlcgamedata/deluxe/content/weapons/assaultrifle/ar416/skins/monolith/textures/t_ar_ar416_skin_monolith_d.t_ar_ar416_skin_monolith_d"]="/Game/GameLite/DLCGameData/Deluxe/Content/Weapons/AssaultRifle/AR416/Skins/monolith/Textures/T_ar_ar416_skin_monolith_D.T_ar_ar416_skin_monolith_D"}},["Gun_S15_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Grim/T_inv_w_s15_body.T_inv_w_s15_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Grim/T_inv_w_s15_body_upgrade.T_inv_w_s15_body_upgrade"},["kind"]="Gun_S15_AR",["label"]="«Гром-С15»",["parts"]={["sm_wpn_grim0_sm_button"]=true,["sm_wpn_grim0_sm_clip_tab"]=true,["sm_wpn_grim0_sm_offset"]=true,["sm_wpn_grim0_sm_ring"]=true,["sm_wpn_grim0_sm_selector_level"]=true,["sm_wpn_grim0_sm_selector_plate"]=true,["sm_wpn_grim0_sm_shutter"]=true,["sm_wpn_grim0_sm_trigger"]=true},["skeletal"]="sk_grim0",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/sk_ar_grim0/skins/545/textures/t_ar_grim0_a_skin_545_d.t_ar_grim0_a_skin_545_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SK_ar_grim0/skins/545/Textures/T_ar_grim0_a_skin_545_D.T_ar_grim0_a_skin_545_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/sk_ar_grim0/textures/t_ar_grim0_b_d.t_ar_grim0_b_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SK_ar_grim0/Textures/T_ar_grim0_b_D.T_ar_grim0_b_D"}},["Gun_SMGMonolith_SMG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Viper/T_inv_w_viper_monolith_body.T_inv_w_viper_monolith_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Viper/T_inv_w_viper_monolith_body_upgrade.T_inv_w_viper_monolith_body_upgrade"},["kind"]="Gun_SMGMonolith_SMG",["label"]="Viper «Монолит»",["parts"]={["sm_wpn_smg_vip_sm_bolt"]=true,["sm_wpn_smg_vip_sm_buttstock"]=true,["sm_wpn_smg_vip_sm_clip_latch"]=true,["sm_wpn_smg_vip_sm_coking_handle"]=true,["sm_wpn_smg_vip_sm_level_selector"]=true,["sm_wpn_smg_vip_sm_offset"]=true,["sm_wpn_smg_vip_sm_trigger"]=true},["skeletal"]="sk_vip",["stock"]={["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/pp_vip/textures/sm_smg_vip_mag_d.sm_smg_vip_mag_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/pp_vip/Textures/SM_smg_vip_mag_D.SM_smg_vip_mag_D",["texture2d /game/gamelite/dlcgamedata/ultimate/content/weapons/smg/viper/skins/monolit/textures/t_smg_viper_skin_monolith_d.t_smg_viper_skin_monolith_d"]="/Game/GameLite/DLCGameData/Ultimate/Content/Weapons/SMG/Viper/Skins/Monolit/Textures/T_smg_viper_skin_monolith_D.T_smg_viper_skin_monolith_D"}},["Gun_SOFMOD_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M16/T_inv_w_m16_body.T_inv_w_m16_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M16/T_inv_w_m16_body_upgrade.T_inv_w_m16_body_upgrade"},["kind"]="Gun_SOFMOD_AR",["label"]="SOFMOD",["parts"]={["sm_wpn_m160_sm_bolt"]=true,["sm_wpn_m160_sm_bolt_action"]=true,["sm_wpn_m160_sm_bolt_cap"]=true,["sm_wpn_m160_sm_chargin_latch"]=true,["sm_wpn_m160_sm_charging_handle"]=true,["sm_wpn_m160_sm_clip_latch"]=true,["sm_wpn_m160_sm_front_sight"]=true,["sm_wpn_m160_sm_offset"]=true,["sm_wpn_m160_sm_selector_level"]=true,["sm_wpn_m160_sm_trigger"]=true},["skeletal"]="sk_m160",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/ar_m160/t_ar_m160_d.t_ar_m160_d"]="/Game/_Stalker_2/weapons/sturm_riffle/ar_m160/T_ar_m160_D.T_ar_m160_D"}},["Gun_Sbanger_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/APB/T_inv_w_apb_body.T_inv_w_apb_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/APB/T_inv_w_apb_body_upgrade.T_inv_w_apb_body_upgrade"},["kind"]="Gun_Sbanger_HG",["label"]="«Тихарь»",["parts"]={["sm_wpn_apb_sm_delay"]=true,["sm_wpn_apb_sm_hammer"]=true,["sm_wpn_apb_sm_offset"]=true,["sm_wpn_apb_sm_safety"]=true,["sm_wpn_apb_sm_slide"]=true,["sm_wpn_apb_sm_trigger"]=true},["skeletal"]="sk_apb",["stock"]={["texture2d /game/_stalker_2/weapons/pistol/p_apb/textures/t_p_apb_d.t_p_apb_d"]="/Game/_Stalker_2/weapons/pistol/p_apb/Textures/T_p_apb_D.T_p_apb_D"}},["Gun_Shakh_SMG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Viper/T_inv_w_shakh_body.T_inv_w_shakh_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Viper/T_inv_w_shakh_body_upgrade.T_inv_w_shakh_body_upgrade"},["kind"]="Gun_Shakh_SMG",["label"]="«Шах и мат»",["parts"]={["sm_wpn_smg_vip_sm_bolt"]=true,["sm_wpn_smg_vip_sm_buttstock"]=true,["sm_wpn_smg_vip_sm_clip_latch"]=true,["sm_wpn_smg_vip_sm_coking_handle"]=true,["sm_wpn_smg_vip_sm_level_selector"]=true,["sm_wpn_smg_vip_sm_offset"]=true,["sm_wpn_smg_vip_sm_trigger"]=true},["skeletal"]="sk_vip",["stock"]={["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/pp_vip/skins/shah/textures/t_smg_vip_skin_shah_d.t_smg_vip_skin_shah_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/pp_vip/skins/shah/Textures/T_smg_vip_skin_shah_D.T_smg_vip_skin_shah_D",["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/pp_vip/textures/sm_smg_vip_mag_d.sm_smg_vip_mag_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/pp_vip/Textures/SM_smg_vip_mag_D.SM_smg_vip_mag_D"}},["Gun_Sharpshooter_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M16/T_inv_w_m16_body.T_inv_w_m16_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M16/T_inv_w_m16_body_upgrade.T_inv_w_m16_body_upgrade"},["kind"]="Gun_Sharpshooter_AR",["label"]="«Попадос»",["parts"]={["sm_wpn_m160_sm_bolt"]=true,["sm_wpn_m160_sm_bolt_action"]=true,["sm_wpn_m160_sm_bolt_cap"]=true,["sm_wpn_m160_sm_chargin_latch"]=true,["sm_wpn_m160_sm_charging_handle"]=true,["sm_wpn_m160_sm_clip_latch"]=true,["sm_wpn_m160_sm_front_sight"]=true,["sm_wpn_m160_sm_offset"]=true,["sm_wpn_m160_sm_selector_level"]=true,["sm_wpn_m160_sm_trigger"]=true},["skeletal"]="sk_m160",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/ar_m160/t_ar_m160_d.t_ar_m160_d"]="/Game/_Stalker_2/weapons/sturm_riffle/ar_m160/T_ar_m160_D.T_ar_m160_D"}},["Gun_ShotgunMonolith_SG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M860/T_inv_w_m860_monolith_body.T_inv_w_m860_monolith_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M860/T_inv_w_m860_monolith_body_upgrade.T_inv_w_m860_monolith_body_upgrade"},["kind"]="Gun_ShotgunMonolith_SG",["label"]="M860 «Монолит»",["parts"]={["sm_wpn_m86000_sm_action_bar_lock"]=true,["sm_wpn_m86000_sm_back_ring"]=true,["sm_wpn_m86000_sm_bolt_action"]=true,["sm_wpn_m86000_sm_carrier"]=true,["sm_wpn_m86000_sm_front_ring"]=true,["sm_wpn_m86000_sm_offset"]=true,["sm_wpn_m86000_sm_trigger"]=true},["skeletal"]="sk_m86000",["stock"]={["texture2d /game/gamelite/dlcgamedata/deluxe/content/weapons/shotgun/cracker/skins/monolith/textures/t_shg_cracker_a_skin_monolith_d.t_shg_cracker_a_skin_monolith_d"]="/Game/GameLite/DLCGameData/Deluxe/Content/Weapons/Shotgun/Cracker/Skins/monolith/Textures/T_shg_cracker_a_skin_monolith_D.T_shg_cracker_a_skin_monolith_D",["texture2d /game/gamelite/dlcgamedata/deluxe/content/weapons/shotgun/cracker/skins/monolith/textures/t_shg_cracker_b_skin_monolith_d.t_shg_cracker_b_skin_monolith_d"]="/Game/GameLite/DLCGameData/Deluxe/Content/Weapons/Shotgun/Cracker/Skins/monolith/Textures/T_shg_cracker_b_skin_monolith_D.T_shg_cracker_b_skin_monolith_D"}},["Gun_Silence_SMG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AKU/T_inv_w_silence_body.T_inv_w_silence_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AKU/T_inv_w_silence_body_upgrade.T_inv_w_silence_body_upgrade"},["kind"]="Gun_Silence_SMG",["label"]="«Спецназ»",["parts"]={["sm_wpn_aku_sm_belt"]=true,["sm_wpn_aku_sm_magazine_tab"]=true,["sm_wpn_aku_sm_offset"]=true,["sm_wpn_aku_sm_selector"]=true,["sm_wpn_aku_sm_shutter"]=true,["sm_wpn_aku_sm_trigger"]=true},["skeletal"]="sk_aku",["stock"]={["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/pp_aku/skin/silence/textures/t_smg_aku_skin_silence_d.t_smg_aku_skin_silence_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/pp_aku/skin/silence/Textures/T_smg_aku_skin_silence_D.T_smg_aku_skin_silence_D"}},["Gun_SkifGun_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PM/T_inv_w_pm_body.T_inv_w_pm_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PM/T_inv_w_pm_body_upgrade.T_inv_w_pm_body_upgrade"},["kind"]="Gun_SkifGun_HG",["label"]="Пистолет Скифа",["parts"]={["sm_wpn_pm_sm_clip_latch"]=true,["sm_wpn_pm_sm_hammer"]=true,["sm_wpn_pm_sm_offset"]=true,["sm_wpn_pm_sm_safety"]=true,["sm_wpn_pm_sm_shutter_delay"]=true,["sm_wpn_pm_sm_slide"]=true,["sm_wpn_pm_sm_trigger"]=true},["skeletal"]="sk_pm",["stock"]={["texture2d /game/_stalker_2/weapons/pistol/p_pm/textures/t_pt_pm_d.t_pt_pm_d"]="/Game/_Stalker_2/weapons/pistol/p_pm/Textures/T_pt_pm_D.T_pt_pm_D"}},["Gun_Sledgehammer_SG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SPSA/T_inv_w_sledgehummer_body.T_inv_w_sledgehummer_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SPSA/T_inv_w_sledgehummer_body_upgrade.T_inv_w_sledgehummer_body_upgrade"},["kind"]="Gun_Sledgehammer_SG",["label"]="Кувалда",["parts"]={["sm_wpn_spsa00_sm_breech"]=true,["sm_wpn_spsa00_sm_carrier"]=true,["sm_wpn_spsa00_sm_offset"]=true,["sm_wpn_spsa00_sm_operating_handle"]=true,["sm_wpn_spsa00_sm_pomp_action"]=true,["sm_wpn_spsa00_sm_stock_ring"]=true,["sm_wpn_spsa00_sm_trigger"]=true},["skeletal"]="sk_spsa00",["stock"]={["texture2d /game/_stalker_2/weapons/shotgun/sm_shg_spsa00/skins/sledgehammer/textures/t_shg_spsa00_skin_sledgehammer_reciever_d.t_shg_spsa00_skin_sledgehammer_reciever_d"]="/Game/_Stalker_2/weapons/shotgun/SM_shg_spsa00/skins/Sledgehammer/Textures/T_shg_spsa00_skin_sledgehammer_reciever_D.T_shg_spsa00_skin_sledgehammer_reciever_D",["texture2d /game/_stalker_2/weapons/shotgun/sm_shg_spsa00/skins/sledgehammer/textures/t_shg_spsa00_skin_sledgehammer_stock_d.t_shg_spsa00_skin_sledgehammer_stock_d"]="/Game/_Stalker_2/weapons/shotgun/SM_shg_spsa00/skins/Sledgehammer/Textures/T_shg_spsa00_skin_sledgehammer_stock_D.T_shg_spsa00_skin_sledgehammer_stock_D"}},["Gun_Sotnyk_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Dnipro/T_inv_w_sotnyk_body.T_inv_w_sotnyk_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Dnipro/T_inv_w_sotnyk_body_upgrade.T_inv_w_sotnyk_body_upgrade"},["kind"]="Gun_Sotnyk_AR",["label"]="«Сотник»",["parts"]={["sm_wpn_dnipro_sm_bolt_action"]=true,["sm_wpn_dnipro_sm_coking_handle"]=true,["sm_wpn_dnipro_sm_offset"]=true,["sm_wpn_dnipro_sm_release_level"]=true,["sm_wpn_dnipro_sm_selector_level"]=true,["sm_wpn_dnipro_sm_trigger"]=true},["skeletal"]="sk_dnipro",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_dnipro/textures/t_ar_dnican_1id_d.t_ar_dnican_1id_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_dnipro/Textures/T_ar_dnican_1ID_D.T_ar_dnican_1ID_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/sm_ar_dnipro/textures/t_ar_dnican_2id_d.t_ar_dnican_2id_d"]="/Game/_Stalker_2/weapons/sturm_riffle/SM_ar_dnipro/Textures/T_ar_dnican_2ID_D.T_ar_dnican_2ID_D"}},["Gun_Spitfire_SMG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AKU/T_inv_w_spitfire_body.T_inv_w_spitfire_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/AKU/T_inv_w_spitfire_body_upgrade.T_inv_w_spitfire_body_upgrade"},["kind"]="Gun_Spitfire_SMG",["label"]="«Скорострел»",["parts"]={["sm_wpn_aku_sm_belt"]=true,["sm_wpn_aku_sm_magazine_tab"]=true,["sm_wpn_aku_sm_offset"]=true,["sm_wpn_aku_sm_selector"]=true,["sm_wpn_aku_sm_shutter"]=true,["sm_wpn_aku_sm_trigger"]=true},["skeletal"]="sk_aku",["stock"]={["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/pp_aku/skin/spitfire/textures/t_smg_aku_skin_spitfire_d.t_smg_aku_skin_spitfire_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/pp_aku/skin/spitfire/Textures/T_smg_aku_skin_spitfire_D.T_smg_aku_skin_spitfire_D"}},["Gun_Spitter_SMG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Bucket/T_inv_w_spitter_body.T_inv_w_spitter_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Bucket/T_inv_w_spitter_body_upgrade.T_inv_w_spitter_body_upgrade"},["kind"]="Gun_Spitter_SMG",["label"]="«Плевалка»",["parts"]={["sm_wpn_bucket0_sm_magazine_tab"]=true,["sm_wpn_bucket0_sm_offset"]=true,["sm_wpn_bucket0_sm_selector"]=true,["sm_wpn_bucket0_sm_shutter"]=true,["sm_wpn_bucket0_sm_trigger"]=true},["skeletal"]="sk_bucket0",["stock"]={["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/pp_bucket0/skins/spitter/textures/t_smg_bucket0_skin_spitter_d.t_smg_bucket0_skin_spitter_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/pp_bucket0/skins/spitter/Textures/T_smg_bucket0_skin_spitter_D.T_smg_bucket0_skin_spitter_D",["texture2d /game/_stalker_2/weapons/pistol_mashine_gun/pp_bucket0/textures/t_smg_bucket0_d.t_smg_bucket0_d"]="/Game/_Stalker_2/weapons/pistol_mashine_gun/pp_bucket0/Textures/T_smg_bucket0_D.T_smg_bucket0_D"}},["Gun_Star_HG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PM/T_inv_w_pm_body.T_inv_w_pm_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PM/T_inv_w_pm_body_upgrade.T_inv_w_pm_body_upgrade"},["kind"]="Gun_Star_HG",["label"]="ПТМ",["parts"]={["sm_wpn_pm_sm_clip_latch"]=true,["sm_wpn_pm_sm_hammer"]=true,["sm_wpn_pm_sm_offset"]=true,["sm_wpn_pm_sm_safety"]=true,["sm_wpn_pm_sm_shutter_delay"]=true,["sm_wpn_pm_sm_slide"]=true,["sm_wpn_pm_sm_trigger"]=true},["skeletal"]="sk_pm",["stock"]={["texture2d /game/_stalker_2/weapons/pistol/p_pm/textures/t_pt_pm_d.t_pt_pm_d"]="/Game/_Stalker_2/weapons/pistol/p_pm/Textures/T_pt_pm_D.T_pt_pm_D"}},["Gun_Tank_MG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PKP/T_inv_w_tank_body.T_inv_w_tank_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PKP/T_inv_w_tank_body_upgrade.T_inv_w_tank_body_upgrade"},["kind"]="Gun_Tank_MG",["label"]="«Обжора»",["parts"]={["sm_wpn_pkp00000_sm_belt_tip"]=true,["sm_wpn_pkp00000_sm_bolt"]=true,["sm_wpn_pkp00000_sm_cap_left"]=true,["sm_wpn_pkp00000_sm_cap_right"]=true,["sm_wpn_pkp00000_sm_cap_side_left"]=true,["sm_wpn_pkp00000_sm_handle"]=true,["sm_wpn_pkp00000_sm_handle_main"]=true,["sm_wpn_pkp00000_sm_offset"]=true,["sm_wpn_pkp00000_sm_shutter"]=true,["sm_wpn_pkp00000_sm_top"]=true,["sm_wpn_pkp00000_sm_top_button_lock"]=true,["sm_wpn_pkp00000_sm_trigger"]=true},["skeletal"]="sk_pkp00000",["stock"]={["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_pkp00000/skins/tank/textures/t_mg_pkp00000_newbarrel_skin_tank_d.t_mg_pkp00000_newbarrel_skin_tank_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_pkp00000/skins/tank/Textures/T_mg_pkp00000_newbarrel_skin_tank_D.T_mg_pkp00000_newbarrel_skin_tank_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_pkp00000/skins/tank/textures/t_mg_pkp00000_part1_skin_tank_d.t_mg_pkp00000_part1_skin_tank_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_pkp00000/skins/tank/Textures/T_mg_pkp00000_part1_skin_tank_D.T_mg_pkp00000_part1_skin_tank_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_pkp00000/skins/tank/textures/t_mg_pkp00000_part2_skin_tank_d.t_mg_pkp00000_part2_skin_tank_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_pkp00000/skins/tank/Textures/T_mg_pkp00000_part2_skin_tank_D.T_mg_pkp00000_part2_skin_tank_D",["texture2d /game/_stalker_2/weapons/machinegun/sm_mg_pkp00000/textures/t_mg_pkp00000_bolt_d.t_mg_pkp00000_bolt_d"]="/Game/_Stalker_2/weapons/machinegun/SM_mg_pkp00000/Textures/T_mg_pkp00000_bolt_D.T_mg_pkp00000_bolt_D"}},["Gun_Texas_SG"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/RAM2/T_inv_w_texas_body.T_inv_w_texas_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/RAM2/T_inv_w_texas_body_upgrade.T_inv_w_texas_body_upgrade"},["kind"]="Gun_Texas_SG",["label"]="«Техасец»",["parts"]={["sm_wpn_ram2_sm_grip"]=true,["sm_wpn_ram2_sm_offset"]=true,["sm_wpn_ram2_sm_selector"]=true,["sm_wpn_ram2_sm_trigger"]=true},["skeletal"]="sk_ram2",["stock"]={["texture2d /game/_stalker_2/weapons/shotgun/shg_ram2/skins/texas/textures/t_sg_ram2_part1_skin_texas_d.t_sg_ram2_part1_skin_texas_d"]="/Game/_Stalker_2/weapons/shotgun/shg_ram2/skins/texas/Textures/T_sg_ram2_part1_skin_texas_D.T_sg_ram2_part1_skin_texas_D",["texture2d /game/_stalker_2/weapons/shotgun/shg_ram2/skins/texas/textures/t_sg_ram2_part2_skin_texas_d.t_sg_ram2_part2_skin_texas_d"]="/Game/_Stalker_2/weapons/shotgun/shg_ram2/skins/texas/Textures/T_sg_ram2_part2_skin_texas_D.T_sg_ram2_part2_skin_texas_D"}},["Gun_Trophy_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Lavina/T_inv_w_trophy_body.T_inv_w_trophy_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Lavina/T_inv_w_trophy_body_upgrade.T_inv_w_trophy_body_upgrade"},["kind"]="Gun_Trophy_AR",["label"]="«Трофей»",["parts"]={["sm_wpn_lav_sm_magazine_tab"]=true,["sm_wpn_lav_sm_offset"]=true,["sm_wpn_lav_sm_ring"]=true,["sm_wpn_lav_sm_selector_plate"]=true,["sm_wpn_lav_sm_shutter"]=true,["sm_wpn_lav_sm_trigger"]=true},["skeletal"]="sk_lav",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/st_lav/skins/trophy/textures/t_ar_lav_skin_trophy_d.t_ar_lav_skin_trophy_d"]="/Game/_Stalker_2/weapons/sturm_riffle/st_lav/skins/trophy/Textures/T_ar_lav_skin_trophy_D.T_ar_lav_skin_trophy_D"}},["Gun_Unknown_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M16/T_inv_w_m16_body.T_inv_w_m16_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M16/T_inv_w_m16_body_upgrade.T_inv_w_m16_body_upgrade"},["kind"]="Gun_Unknown_AR",["label"]="AR416 неизвестного сталкера",["parts"]={["sm_wpn_m160_sm_bolt"]=true,["sm_wpn_m160_sm_bolt_action"]=true,["sm_wpn_m160_sm_bolt_cap"]=true,["sm_wpn_m160_sm_chargin_latch"]=true,["sm_wpn_m160_sm_charging_handle"]=true,["sm_wpn_m160_sm_clip_latch"]=true,["sm_wpn_m160_sm_front_sight"]=true,["sm_wpn_m160_sm_offset"]=true,["sm_wpn_m160_sm_selector_level"]=true,["sm_wpn_m160_sm_trigger"]=true},["skeletal"]="sk_m160",["stock"]={["texture2d /game/_stalker_2/weapons/sturm_riffle/ar_m160/t_ar_m160_d.t_ar_m160_d"]="/Game/_Stalker_2/weapons/sturm_riffle/ar_m160/T_ar_m160_D.T_ar_m160_D",["texture2d /game/_stalker_2/weapons/sturm_riffle/ar_m160/t_ar_m160_mag_d.t_ar_m160_mag_d"]="/Game/_Stalker_2/weapons/sturm_riffle/ar_m160/T_ar_m160_mag_D.T_ar_m160_mag_D"}},["Gun_Veteran_AR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Gvintar/T_inv_w_veteran_body.T_inv_w_veteran_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/Gvintar/T_inv_w_veteran_body_upgrade.T_inv_w_veteran_body_upgrade"},["kind"]="Gun_Veteran_AR",["label"]="«Ветеран»",["parts"]={["sm_wpn_gvi_sm_magazine_tab"]=true,["sm_wpn_gvi_sm_offset"]=true,["sm_wpn_gvi_sm_selector_plate"]=true,["sm_wpn_gvi_sm_shutter"]=true,["sm_wpn_gvi_sm_trigger"]=true},["skeletal"]="sk_gvi",["stock"]={["texture2d /game/gamelite/dlcgamedata/preorder/content/weapons/assaultrifle/gvintar/skins/veteran/textures/t_sr_gvintar_skin_veteran_d.t_sr_gvintar_skin_veteran_d"]="/Game/GameLite/DLCGameData/PreOrder/Content/Weapons/AssaultRifle/Gvintar/Skins/Veteran/Textures/T_sr_gvintar_skin_veteran_D.T_sr_gvintar_skin_veteran_D"}},["Gun_Whip_SR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SVU/T_inv_w_whip_body.T_inv_w_whip_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/SVU/T_inv_w_whip_body_upgrade.T_inv_w_whip_body_upgrade"},["kind"]="Gun_Whip_SR",["label"]="«Плётка»",["parts"]={["sm_wpn_svu_sm_bolt_action"]=true,["sm_wpn_svu_sm_magazine_tab"]=true,["sm_wpn_svu_sm_offset"]=true,["sm_wpn_svu_sm_ring"]=true,["sm_wpn_svu_sm_selector_plate"]=true,["sm_wpn_svu_sm_trigger"]=true},["skeletal"]="sk_svu",["stock"]={["texture2d /game/_stalker_2/weapons/sniper_riffle/sr_svu/skins/whip/textures/t_sr_svu_skin_whip_d.t_sr_svu_skin_whip_d"]="/Game/_Stalker_2/weapons/sniper_riffle/sr_svu/skins/whip/Textures/T_sr_svu_skin_whip_D.T_sr_svu_skin_whip_D"}},["Gun_Zvirolov_SR"]={["icons"]={[1]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M701/T_inv_w_zvirolov_body.T_inv_w_zvirolov_body",[2]="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/M701/T_inv_w_zvirolov_body_upgrade.T_inv_w_zvirolov_body_upgrade"},["kind"]="Gun_Zvirolov_SR",["label"]="«Зверолов»",["parts"]={["sm_sr_m701_skin_trapper_static_sm_offset"]=true,["sm_wpn_m701_sm_bolt_action"]=true,["sm_wpn_m701_sm_magazine_tab"]=true,["sm_wpn_m701_sm_safety"]=true,["sm_wpn_m701_sm_trigger"]=true},["skeletal"]="sk_m701",["stock"]={["texture2d /game/gamelite/dlcgamedata/deluxe/content/weapons/sniperrifle/m701/skins/trapper/textures/t_sr_m701_skin_trapper_d.t_sr_m701_skin_trapper_d"]="/Game/GameLite/DLCGameData/Deluxe/Content/Weapons/SniperRIfle/M701/Skins/Trapper/Textures/T_sr_m701_skin_trapper_D.T_sr_m701_skin_trapper_D"}}}
local styles=earlyGuns
local session=tostring(os.time())..tostring({}):gsub("%D","")
local registered=false
local function loadPacks()
 local raw=getfile("packs.tsv")
 if raw:match("^(%d+)\n")~=session then return false end
 for _,s in pairs(styles) do s.list={};s.byId={};s.previous={} end
 local count=0
 for line in raw:gmatch("[^\n]+") do
  local a={}
  for v in line:gmatch("[^\t]+") do a[#a+1]=v end
  local s=styles[a[1]]
  if s and #a>=8 and #a%2==0 then
   local id=a[2]
   local skin={ru=a[3],en=a[4],sprite=a[5],author=a[6],textures={},pos=#s.list+1}
   for j=7,#a,2 do
    skin.textures[a[j]]=a[j+1]
    s.previous[("texture2d "..a[j+1]):lower()]=a[j]
   end
   s.list[skin.pos]=id
   s.byId[id]=skin
   count=count+1
  end
 end
 registered=true
 log("Registered "..count.." finishes")
 return true
end
local function remember(id,on)
 local f=assert(io.open(state.."choices.txt","ab"))
 assert(f:write("\n"..id.." "..(on or "0").."\n"));assert(f:close())
end
local function choicesById(data)
 local result={}
 for line in data:gmatch("[^\r\n]+") do
  local id,key=line:match("^(%d+) ([%w_:%-]+)$")
  if id then
   if key=="1" then key="original:a" elseif key=="2" then key="original:b" end
   result[id]=key
  end
 end
 return result
end
local function resolve(s,key)
 return s and s.byId[key] and key or false
end
local function selected(id,s)
 return resolve(s,choicesById(getfile("choices.txt"))[id])
end
local function variant(s,on)return s.byId[on].sprite end
local function titleFor(s,on)
 local skin=s.byId[on]
 if not skin then return tr("Заводская","Factory") end
 return tr(skin.ru,skin.en)
end
local function iconPath(s,big)return s.icons[big and 2 or 1]end
local cache={}
local param=FName("Diffuse_VT")


local function asset(path,reason)
 local t=cache[path]
 if valid(t) and name(t):lower()==("texture2d "..path):lower() then return t end
 t=StaticFindObject(path)
 if not valid(t) then
  local start=os and os.clock and os.clock()
  local k=H.GetKismetSystemLibrary()
  t=k:LoadAsset_Blocking(k:Conv_SoftObjPathToSoftObjRef(k:MakeSoftObjectPath(path)))
  if start then log(("texture load %s %.1f ms %s"):format(reason or "on demand",(os.clock()-start)*1000,path:match("[^/]+$"))) end
 end
 assert(valid(t) and name(t):lower()==("texture2d "..path):lower(),"missing "..path)
 cache[path]=t;return t
end
local function applyEarly(pawn,rig,on,kind)
 local entry=earlyGuns[kind]
 local ops={}
 local function visit(node,depth)
  if depth>5 or not valid(node) or not same(node:GetOwner(),pawn) then return end
  local mesh=name(try(function()return node.StaticMesh end)):lower():match("%.([^%.]+)$")
  if depth==0 or (mesh and (entry.parts[mesh] or mesh:find("mag",1,true) or mesh:find("sm_wpn_",1,true))) then
   for slot=0,node:GetNumMaterials()-1 do
    local mid=node:GetMaterial(slot)
    if name(mid):find("MaterialInstanceDynamic ",1,true) and same(mid:GetOuter(),node) then
     local live=mid:K2_GetTextureParameterValue(param)
     local label=name(live):lower()
     local original=entry.stock[label] or entry.previous[label]
     local options=original and (not on or entry.byId[on].textures[original])
     if options then
      local chosen=on and options or original
      if label~=("texture2d "..chosen):lower() then
       ops[#ops+1]={m=mid,prev=live,new=asset(chosen)}
      else
       ops[#ops+1]={m=mid,prev=live,new=live}
      end
     end
    end
   end
  end
  for i=0,node:GetNumChildrenComponents()-1 do
   visit(node:GetChildComponent(i),depth+1)
  end
 end
 visit(rig,0)
 assert(#ops>0,"waiting for "..kind.." materials")
 local function undo()
  for _,op in ipairs(ops)do
   try(function()op.m:SetTextureParameterValue(param,op.prev)end)
  end
 end
 local ok,err=pcall(function()
  for _,op in ipairs(ops)do
   if not same(op.prev,op.new) then op.m:SetTextureParameterValue(param,op.new)end
   assert(same(op.m:K2_GetTextureParameterValue(param),op.new),"readback")
  end
 end)
 if not ok then undo();error(err)end
 log("materials "..kind.." "..#ops)
 return undo
end

local pc,last,notice,addr,handle,slotSeen
local idle,backoff,tries=0,0,0
local function reset()
 last,addr,slotSeen,handle=nil,nil,nil,nil
 idle,backoff,tries=0,0,0
end
local function tick(cmd)
 if not cmd and idle>0 then idle=idle-1;return end
 if not valid(pc) then pc=H:GetPlayerController() end
 if not valid(pc) or not pc:IsLocalController() or not valid(pc.Pawn) then reset();idle=30;return end
 local pawn=pc.Pawn
 local app=pawn.ItemAppearanceComponent
 if not valid(app) then reset();idle=10;return end
 local rig=app.WeaponMeshInHands
 if not valid(rig) then reset();return end
 local r=rig:GetAddress()
 local slot=pawn:GetMainHandEquipType()
 local changed=r~=addr or slot~=slotSeen
 if changed then reset();addr=r;slotSeen=slot end
 if not changed and not cmd and backoff>0 then backoff=backoff-1;return end
 local label=name(rig:GetSkeletalMeshAsset()):lower()
 local pm=label:match("%.sk_pm$")
 local vip=label:match("%.sk_vip$") or label:match("%.sk_smg_vip$")
 local sg=label:match("%.sk_m86000$") or label:match("%.sk_shg_m86000000000$")
 local id,kind=getfile("inventory.txt"):match("\n"..tostring(slot).." (%d+) ([%w_]+)")
 local early=kind and earlyGuns[kind]
 local matches=early and (label:match("%.([^%.]+)$")==early.skeletal or (kind=="GunDefender_SG" and label:match("%.sk_wpn_d12_skinduty_01$")) or (kind=="GunHSG72_DMR" and label:match("%.sk_wpn_gp3a_72$")) or (kind=="GunTundra_DMR" and label:match("%.sk_skptundra_with_poligons$")))
   or (pm and (kind=="GunPM_HG" or kind=="Gun_SkifGun_HG"))
   or (vip and (kind=="GunViper_PP" or kind=="Gun_Shakh_SMG"))
   or (sg and kind=="GunM860_SG")
 if not id or not matches then last=nil;backoff=15;return end
 local key=name(rig)..":"..tostring(slot)..":"..id
 if not cmd and last==key then backoff=19;return end
 if notice~=key or cmd then
  log(kind.." hand="..tostring(slot).." id="..id.." ammo="..tostring((try(function()return pawn:GetAmmoCountInWeapon()end))))
  notice=key
 end

 if not early or #early.list==0 then last=key;return end
 local on=selected(id,early)
 applyEarly(pawn,rig,on,kind)
 last=key;tries=0;backoff=19
 log("verified "..id.." "..titleFor(styles[kind],on))
end
local page,ui,context,rows,index,choice,msg
local offset=0
local model=styles.GunPM_HG
local appliedRow
local preview,source,activeImage,previewKind
local imageParam=FName("Icon")
local original="/Game/GameLite/FPS_Game/UIRemaster/UITextures/Inventory/WeaponAndAttachments/PM/T_inv_w_pm_body_upgrade.T_inv_w_pm_body_upgrade"
local function isOriginal(t)return name(t):lower()==("texture2d "..original):lower()end
local function stockImage()
 if not isOriginal(source) then
  source=StaticFindObject(original)
  if not isOriginal(source) then
   local k=H.GetKismetSystemLibrary()
   source=k:LoadAsset_Blocking(k:Conv_SoftObjPathToSoftObjRef(k:MakeSoftObjectPath(original)))
  end
  assert(isOriginal(source),"cannot reload PM icon")
  log("preview original reloaded")
 end
 return source
end
local function restore()
 if valid(activeImage) and same(activeImage:K2_GetTextureParameterValue(imageParam),preview) then
  activeImage:SetTextureParameterValue(imageParam,stockImage())
  assert(isOriginal(activeImage:K2_GetTextureParameterValue(imageParam)),"stock readback")
  log("preview restored")
 end
 activeImage=nil
end
local function display()
 local show=choice
 if not index then
  local r=rows and rows[appliedRow or 1]
  show=r and selected(r.id,model)
  if rows and #rows>1 and not appliedRow then
   for _,v in ipairs(rows)do if show~=selected(v.id,model) then show=false;break end end
  end
 end
 if not show then restore();return end
 show=variant(model,show)
 local icon=page.UpgradeMenu.UpgradedItemIcon.MainImage.ImageObj
 local mat=icon.Brush.ResourceObject
 assert(name(mat):find("MID_MI_ItemIconUpgradePDAPage",1,true) and same(mat:GetOuter(),icon),"unexpected icon material")
 local tex=mat:K2_GetTextureParameterValue(imageParam)
 if same(tex,preview) then
  activeImage=mat
  if previewKind==show then return end
  restore();tex=stockImage()
 end
 assert(isOriginal(tex),"unexpected base icon")
 if not valid(preview) or previewKind~=show then
  local lib=StaticFindObject("/Script/Engine.Default__KismetRenderingLibrary")
  assert(valid(lib),"render library")
  preview=lib:ImportFileAsTexture2D(page,base..show.."Preview.png")
  assert(valid(preview),"import failed")
 end
 previewKind=show;source=tex;activeImage=mat
 ui.keep:SetBrushFromTexture(tex,false)
 mat:SetTextureParameterValue(imageParam,preview)
 assert(same(mat:K2_GetTextureParameterValue(imageParam),preview),"readback")
 log("preview shown")
end
local function refreshPreview()
 local ok,e=pcall(display)
 if not ok then log("preview error "..tostring(e))end
end

local function clearTech()
 local ok,e=pcall(restore);if not ok then log("restore error "..tostring(e))end
 if ui then ui.down=nil end
 if ui then ui.drawn=nil;ui.hover={} end
 appliedRow=nil
 context,rows,index,choice,msg=nil,nil,nil,nil,nil
 if ui and valid(ui.root) and ui.root:IsVisible() then ui.root:SetVisibility(1)end
end
local earlyTitles={["Сайга Д-12"]="GunD12_SG",["САЙГА Д-12"]="GunD12_SG",["«Сайга Д-12»"]="GunD12_SG",["«САЙГА Д-12»"]="GunD12_SG",["SAIGA D-12"]="GunD12_SG",["Сайга Д-12 (Saiga D-12)"]="GunD12_SG",["S12K"]="GunD12_SG",["Saiga D-12 Shotgun"]="GunD12_SG",["Saiga D-12"]="GunD12_SG",["Kora-1911"]="GunKora_HG",["KORA-1911"]="GunKora_HG",["UDP Compact"]="GunUDP_HG",["UDP COMPACT"]="GunUDP_HG",["M10 Gordon"]="GunM10_HG",["M10 GORDON"]="GunM10_HG",["«Букет С-2»"]="GunBucket_PP",["«БУКЕТ С-2»"]="GunBucket_PP",["Букет С-2"]="GunBucket_PP",["БУКЕТ С-2"]="GunBucket_PP",["Buket S-2"]="GunBucket_PP",["BUKET S-2"]="GunBucket_PP",["Bucket S-2"]="GunBucket_PP",["BUCKET S-2"]="GunBucket_PP",["«Фора-230»"]="GunFora230_PP",["«ФОРА-230»"]="GunFora230_PP",["Фора-230"]="GunFora230_PP",["ФОРА-230"]="GunFora230_PP",["Fora-230"]="GunFora230_PP",["FORA-230"]="GunFora230_PP",["АКМ-74У"]="GunAKU_PP",["AKM-74U"]="GunAKU_PP",["AKS-74U"]="GunAKU_PP",["AR416"]="GunM16_ST",["GP37"]="GunG37_ST",["«Фора-221»"]="GunFora_ST",["«ФОРА-221»"]="GunFora_ST",["Фора-221"]="GunFora_ST",["ФОРА-221"]="GunFora_ST",["Fora-221"]="GunFora_ST",["FORA-221"]="GunFora_ST",["АКМ-74С"]="GunAK74_ST",["AKM-74S"]="GunAK74_ST",["AKM-74C"]="GunAK74_ST",["Обрез"]="GunObrez_SG",["ОБРЕЗ"]="GunObrez_SG",["Boomstick"]="GunObrez_SG",["BOOMSTICK"]="GunObrez_SG",["ТОЗ-34"]="GunTOZ_SG",["TOZ-34"]="GunTOZ_SG",["Трёхлинейка"]="GunThreeLine_SP",["ТРЁХЛИНЕЙКА"]="GunThreeLine_SP",["Three-Line Rifle"]="GunThreeLine_SP",["THREE-LINE RIFLE"]="GunThreeLine_SP",["Three-line"]="GunThreeLine_SP",["THREE-LINE"]="GunThreeLine_SP",["Трехлинейка"]="GunThreeLine_SP",["ТРЕХЛИНЕЙКА"]="GunThreeLine_SP",["ПТМ «Монолит»"]="Gun_PistolMonolith_HG",["ПТМ «МОНОЛИТ»"]="Gun_PistolMonolith_HG",["ПТМ «Монолит"]="Gun_PistolMonolith_HG",["ПТМ «МОНОЛИТ"]="Gun_PistolMonolith_HG",["PTM Monolith"]="Gun_PistolMonolith_HG",["PTM MONOLITH"]="Gun_PistolMonolith_HG",["Viper «Монолит»"]="Gun_SMGMonolith_SMG",["VIPER «МОНОЛИТ»"]="Gun_SMGMonolith_SMG",["Viper «Монолит"]="Gun_SMGMonolith_SMG",["VIPER «МОНОЛИТ"]="Gun_SMGMonolith_SMG",["Viper Monolith"]="Gun_SMGMonolith_SMG",["VIPER MONOLITH"]="Gun_SMGMonolith_SMG",["«Плевалка»"]="Gun_Spitter_SMG",["«ПЛЕВАЛКА»"]="Gun_Spitter_SMG",["Плевалка"]="Gun_Spitter_SMG",["ПЛЕВАЛКА"]="Gun_Spitter_SMG",["Spitter"]="Gun_Spitter_SMG",["SPITTER"]="Gun_Spitter_SMG",["AR416 «Монолит»"]="Gun_RifleMonolith_AR",["AR416 «МОНОЛИТ»"]="Gun_RifleMonolith_AR",["AR416 «Монолит"]="Gun_RifleMonolith_AR",["AR416 «МОНОЛИТ"]="Gun_RifleMonolith_AR",["AR416 Monolith"]="Gun_RifleMonolith_AR",["AR416 MONOLITH"]="Gun_RifleMonolith_AR",["AR416 неизвестного сталкера"]="Gun_Unknown_AR",["AR416 НЕИЗВЕСТНОГО СТАЛКЕРА"]="Gun_Unknown_AR",["Unknown Stalker's AR416"]="Gun_Unknown_AR",["UNKNOWN STALKER'S AR416"]="Gun_Unknown_AR",["«Утопленник»"]="Gun_Drowned_AR",["«УТОПЛЕННИК»"]="Gun_Drowned_AR",["Утопленник"]="Gun_Drowned_AR",["УТОПЛЕННИК"]="Gun_Drowned_AR",["Drowned"]="Gun_Drowned_AR",["DROWNED"]="Gun_Drowned_AR",["АКМ-74С Гриши Валенка"]="Gun_Lummox_AR",["АКМ-74С ГРИШИ ВАЛЕНКА"]="Gun_Lummox_AR",["Grisha's AKM-74S"]="Gun_Lummox_AR",["GRISHA'S AKM-74S"]="Gun_Lummox_AR"}
local names23={["Kora-1911"]={"GunKora_HG"},["KORA-1911"]={"GunKora_HG"},["RHINO"]={"GunRhino_HG"},["Rhino"]={"GunRhino_HG"},["UDP COMPACT"]={"GunUDP_HG"},["UDP Compact"]={"GunUDP_HG"},["АПБС"]={"GunAPB_HG"},["ПТМ"]={"GunPM_HG","Gun_Star_HG"},["INTEGRAL-A"]={"GunIntegral_PP"},["Integral-A"]={"GunIntegral_PP"},["M10 Gordon"]={"GunM10_HG"},["M10 GORDON"]={"GunM10_HG"},["VIPER-5"]={"GunViper_PP"},["Viper-5"]={"GunViper_PP"},["Букет С-2"]={"GunBucket_PP"},["БУКЕТ С-2"]={"GunBucket_PP"},["«Букет С-2»"]={"GunBucket_PP"},["«БУКЕТ С-2»"]={"GunBucket_PP"},["«Зубр-19»"]={"GunZubr_PP"},["«ЗУБР-19»"]={"GunZubr_PP"},["Зубр-19"]={"GunZubr_PP"},["ЗУБР-19"]={"GunZubr_PP"},["«Фора-230»"]={"GunFora230_PP"},["«ФОРА-230»"]={"GunFora230_PP"},["Фора-230"]={"GunFora230_PP"},["ФОРА-230"]={"GunFora230_PP"},["АКМ-74У"]={"GunAKU_PP"},["AR416"]={"GunM16_ST"},["AREV"]={"GunArev_ST"},["ARev"]={"GunArev_ST"},["GP37"]={"GunG37_ST"},["Kharod"]={"GunKharod_ST"},["KHAROD"]={"GunKharod_ST"},["ГРОМ С-14"]={"GunGrim_ST"},["Гром С-14"]={"GunGrim_ST"},["«ГРОМ С-14»"]={"GunGrim_ST"},["«Гром С-14»"]={"GunGrim_ST"},["«Днипро»"]={"GunDnipro_ST"},["«ДНИПРО»"]={"GunDnipro_ST"},["Днипро"]={"GunDnipro_ST"},["ДНИПРО"]={"GunDnipro_ST"},["Фора-221"]={"GunFora_ST"},["ФОРА-221"]={"GunFora_ST"},["«Фора-221»"]={"GunFora_ST"},["«ФОРА-221»"]={"GunFora_ST"},["АКМ-74С"]={"GunAK74_ST","GunAK74_Korshunov_ST","GunAK74_Strelok_ST"},["СА Лавина"]={"GunLavina_ST"},["СА ЛАВИНА"]={"GunLavina_ST"},["СА «ЛАВИНА"]={"GunLavina_ST"},["СА «Лавина"]={"GunLavina_ST"},["СА «Лавина»"]={"GunLavina_ST"},["СА «ЛАВИНА»"]={"GunLavina_ST"},["СВ Винтарь"]={"GunGvintar_ST"},["СВ ВИНТАРЬ"]={"GunGvintar_ST"},["СВ «ВИНТАРЬ"]={"GunGvintar_ST"},["СВ «Винтарь"]={"GunGvintar_ST"},["СВ «ВИНТАРЬ»"]={"GunGvintar_ST"},["СВ «Винтарь»"]={"GunGvintar_ST"},["M860 Cracker"]={"GunM860_SG"},["M860 CRACKER"]={"GunM860_SG"},["RAM-2"]={"GunRam2_SG"},["Ram-2"]={"GunRam2_SG"},["SPSA-14"]={"GunSPSA_SG"},["«Сайга Д-12»"]={"GunD12_SG"},["«САЙГА Д-12»"]={"GunD12_SG"},["Сайга Д-12"]={"GunD12_SG"},["САЙГА Д-12"]={"GunD12_SG"},["ОБРЕЗ"]={"GunObrez_SG"},["Обрез"]={"GunObrez_SG"},["ТОЗ-34"]={"GunTOZ_SG"},["GP3A"]={"GunGP3A_DMR"},["M701 Super"]={"GunM701_SP"},["M701 SUPER"]={"GunM701_SP"},["Mark I EMR"]={"GunMark_SP"},["MARK I EMR"]={"GunMark_SP"},["Гаусс-пушка"]={"GunGauss_SP"},["ГАУСС-ПУШКА"]={"GunGauss_SP"},["СВДМ-2"]={"GunSVDM_SP"},["СВУ-МК С-3"]={"GunSVU_SP"},["СКП"]={"GunSKP_DMR"},["Трёхлинейка"]={"GunMosina_SP","GunThreeLine_SP"},["ТРЁХЛИНЕЙКА"]={"GunMosina_SP","GunThreeLine_SP"},["ТРЕХЛИНЕЙКА"]={"GunMosina_SP","GunThreeLine_SP"},["Трехлинейка"]={"GunMosina_SP","GunThreeLine_SP"},["РПМ-74"]={"GunPKP_MG"},["РПО-44"]={"GunRPD_MG"},["РПГ-7у"]={"GunRpg7_GL"},["РПГ-7У"]={"GunRpg7_GL"},["Model Compact-Special"]={"Gun_ModelCompact_HG"},["MODEL COMPACT-SPECIAL"]={"Gun_ModelCompact_HG"},["Model Competitor"]={"Gun_ModelSpecial_HG"},["MODEL COMPETITOR"]={"Gun_ModelSpecial_HG"},["Night Stalker"]={"GunNightStalker_HG"},["NIGHT STALKER"]={"GunNightStalker_HG"},["ГАМБИТ"]={"Gun_Krivenko_HG"},["Гамбит"]={"Gun_Krivenko_HG"},["«ГАМБИТ»"]={"Gun_Krivenko_HG"},["«Гамбит»"]={"Gun_Krivenko_HG"},["«ГАНГСТЕР»"]={"Gun_GStreet_HG"},["«Гангстер»"]={"Gun_GStreet_HG"},["ГАНГСТЕР"]={"Gun_GStreet_HG"},["Гангстер"]={"Gun_GStreet_HG"},["«Лабиринт IV»"]={"Gun_ProjectY_HG"},["«ЛАБИРИНТ IV»"]={"Gun_ProjectY_HG"},["ЛАБИРИНТ IV"]={"Gun_ProjectY_HG"},["Лабиринт IV"]={"Gun_ProjectY_HG"},["«НАСТАВНИК»"]={"Gun_Encourage_HG"},["«Наставник»"]={"Gun_Encourage_HG"},["Наставник"]={"Gun_Encourage_HG"},["НАСТАВНИК"]={"Gun_Encourage_HG"},["ТИХАРЬ"]={"Gun_Sbanger_HG"},["Тихарь"]={"Gun_Sbanger_HG"},["«ТИХАРЬ»"]={"Gun_Sbanger_HG"},["«Тихарь»"]={"Gun_Sbanger_HG"},["Ложная слепота"]={"Gun_Deadeye_HG"},["ЛОЖНАЯ СЛЕПОТА"]={"Gun_Deadeye_HG"},["ПТМ МОНОЛИТ"]={"Gun_PistolMonolith_HG"},["ПТМ Монолит"]={"Gun_PistolMonolith_HG"},["ПТМ «МОНОЛИТ»"]={"Gun_PistolMonolith_HG"},["ПТМ «Монолит»"]={"Gun_PistolMonolith_HG"},["ПТМ «МОНОЛИТ"]={"Gun_PistolMonolith_HG"},["ПТМ «Монолит"]={"Gun_PistolMonolith_HG"},["Пистолет Скифа"]={"Gun_SkifGun_HG"},["ПИСТОЛЕТ СКИФА"]={"Gun_SkifGun_HG"},["VIPER «МОНОЛИТ»"]={"Gun_SMGMonolith_SMG"},["Viper «Монолит»"]={"Gun_SMGMonolith_SMG"},["VIPER «МОНОЛИТ"]={"Gun_SMGMonolith_SMG"},["Viper «Монолит"]={"Gun_SMGMonolith_SMG"},["VIPER МОНОЛИТ"]={"Gun_SMGMonolith_SMG"},["Viper Монолит"]={"Gun_SMGMonolith_SMG"},["Крысобой"]={"Gun_RatKiller_SMG"},["КРЫСОБОЙ"]={"Gun_RatKiller_SMG"},["«КРЫСОБОЙ»"]={"Gun_RatKiller_SMG"},["«Крысобой»"]={"Gun_RatKiller_SMG"},["«Плевалка»"]={"Gun_Spitter_SMG"},["«ПЛЕВАЛКА»"]={"Gun_Spitter_SMG"},["ПЛЕВАЛКА"]={"Gun_Spitter_SMG"},["Плевалка"]={"Gun_Spitter_SMG"},["«РИМАН»"]={"Gun_Logarithm_SMG"},["«Риман»"]={"Gun_Logarithm_SMG"},["РИМАН"]={"Gun_Logarithm_SMG"},["Риман"]={"Gun_Logarithm_SMG"},["СКОРОСТРЕЛ"]={"Gun_Spitfire_SMG"},["Скорострел"]={"Gun_Spitfire_SMG"},["«Скорострел»"]={"Gun_Spitfire_SMG"},["«СКОРОСТРЕЛ»"]={"Gun_Spitfire_SMG"},["«Спецназ»"]={"Gun_Silence_SMG"},["«СПЕЦНАЗ»"]={"Gun_Silence_SMG"},["СПЕЦНАЗ"]={"Gun_Silence_SMG"},["Спецназ"]={"Gun_Silence_SMG"},["Шах и мат"]={"Gun_Shakh_SMG"},["ШАХ И МАТ"]={"Gun_Shakh_SMG"},["«ШАХ И МАТ»"]={"Gun_Shakh_SMG"},["«Шах и мат»"]={"Gun_Shakh_SMG"},["AR416 «Монолит»"]={"Gun_RifleMonolith_AR"},["AR416 «МОНОЛИТ»"]={"Gun_RifleMonolith_AR"},["AR416 МОНОЛИТ"]={"Gun_RifleMonolith_AR"},["AR416 Монолит"]={"Gun_RifleMonolith_AR"},["AR416 «Монолит"]={"Gun_RifleMonolith_AR"},["AR416 «МОНОЛИТ"]={"Gun_RifleMonolith_AR"},["AR416 неизвестного сталкера"]={"Gun_Unknown_AR"},["AR416 НЕИЗВЕСТНОГО СТАЛКЕРА"]={"Gun_Unknown_AR"},["GP37V2"]={"GunG37V2_ST"},["Jagerblick"]={"GunArevPrecise_AR"},["JAGERBLICK"]={"GunArevPrecise_AR"},["SOFMOD"]={"Gun_SOFMOD_AR"},["Ветеран"]={"Gun_Veteran_AR"},["ВЕТЕРАН"]={"Gun_Veteran_AR"},["«ВЕТЕРАН»"]={"Gun_Veteran_AR"},["«Ветеран»"]={"Gun_Veteran_AR"},["Гром-С15"]={"Gun_S15_AR"},["ГРОМ-С15"]={"Gun_S15_AR"},["«ГРОМ-С15»"]={"Gun_S15_AR"},["«Гром-С15»"]={"Gun_S15_AR"},["«Колыбельная»"]={"Gun_Novator_AR"},["«КОЛЫБЕЛЬНАЯ»"]={"Gun_Novator_AR"},["КОЛЫБЕЛЬНАЯ"]={"Gun_Novator_AR"},["Колыбельная"]={"Gun_Novator_AR"},["«Комбатант»"]={"Gun_Combatant_AR"},["«КОМБАТАНТ»"]={"Gun_Combatant_AR"},["КОМБАТАНТ"]={"Gun_Combatant_AR"},["Комбатант"]={"Gun_Combatant_AR"},["Наемник"]={"Gun_Merc_AR"},["Наёмник"]={"Gun_Merc_AR"},["НАЕМНИК"]={"Gun_Merc_AR"},["НАЁМНИК"]={"Gun_Merc_AR"},["«НАЁМНИК»"]={"Gun_Merc_AR"},["«Наёмник»"]={"Gun_Merc_AR"},["«Наемник»"]={"Gun_Merc_AR"},["«НАЕМНИК»"]={"Gun_Merc_AR"},["Попадос"]={"Gun_Sharpshooter_AR"},["ПОПАДОС"]={"Gun_Sharpshooter_AR"},["«ПОПАДОС»"]={"Gun_Sharpshooter_AR"},["«Попадос»"]={"Gun_Sharpshooter_AR"},["Решала"]={"Gun_Decider_AR"},["РЕШАЛА"]={"Gun_Decider_AR"},["«РЕШАЛА»"]={"Gun_Decider_AR"},["«Решала»"]={"Gun_Decider_AR"},["«Сотник»"]={"Gun_Sotnyk_AR"},["«СОТНИК»"]={"Gun_Sotnyk_AR"},["СОТНИК"]={"Gun_Sotnyk_AR"},["Сотник"]={"Gun_Sotnyk_AR"},["«ТРОФЕЙ»"]={"Gun_Trophy_AR"},["«Трофей»"]={"Gun_Trophy_AR"},["ТРОФЕЙ"]={"Gun_Trophy_AR"},["Трофей"]={"Gun_Trophy_AR"},["«Утопленник»"]={"Gun_Drowned_AR"},["«УТОПЛЕННИК»"]={"Gun_Drowned_AR"},["УТОПЛЕННИК"]={"Gun_Drowned_AR"},["Утопленник"]={"Gun_Drowned_AR"},["АКМ-74С ГРИШИ ВАЛЕНКА"]={"Gun_Lummox_AR"},["АКМ-74С Гриши Валенка"]={"Gun_Lummox_AR"},["СА-У «Габион»"]={"Gun_Gabion_AR"},["СА-У «ГАБИОН»"]={"Gun_Gabion_AR"},["СА-У «Габион"]={"Gun_Gabion_AR"},["СА-У «ГАБИОН"]={"Gun_Gabion_AR"},["СА-У ГАБИОН"]={"Gun_Gabion_AR"},["СА-У Габион"]={"Gun_Gabion_AR"},["M860 «МОНОЛИТ»"]={"Gun_ShotgunMonolith_SG"},["M860 «Монолит»"]={"Gun_ShotgunMonolith_SG"},["M860 «МОНОЛИТ"]={"Gun_ShotgunMonolith_SG"},["M860 «Монолит"]={"Gun_ShotgunMonolith_SG"},["M860 МОНОЛИТ"]={"Gun_ShotgunMonolith_SG"},["M860 Монолит"]={"Gun_ShotgunMonolith_SG"},["МАРГАЧ Д-12МТ"]={"Gun_Margach_SG"},["Маргач Д-12МТ"]={"Gun_Margach_SG"},["«Маргач Д-12МТ»"]={"Gun_Margach_SG"},["«МАРГАЧ Д-12МТ»"]={"Gun_Margach_SG"},["«Рельс»"]={"Gun_Rail_SG"},["«РЕЛЬС»"]={"Gun_Rail_SG"},["РЕЛЬС"]={"Gun_Rail_SG"},["Рельс"]={"Gun_Rail_SG"},["«Техасец»"]={"Gun_Texas_SG"},["«ТЕХАСЕЦ»"]={"Gun_Texas_SG"},["ТЕХАСЕЦ"]={"Gun_Texas_SG"},["Техасец"]={"Gun_Texas_SG"},["«Хищник»"]={"Gun_Predator_SG"},["«ХИЩНИК»"]={"Gun_Predator_SG"},["ХИЩНИК"]={"Gun_Predator_SG"},["Хищник"]={"Gun_Predator_SG"},["Кувалда"]={"Gun_Sledgehammer_SG"},["КУВАЛДА"]={"Gun_Sledgehammer_SG"},["Драгунка» Гонты"]={"GunGonta_SP"},["ДРАГУНКА» ГОНТЫ"]={"GunGonta_SP"},["Драгунка Гонты"]={"GunGonta_SP"},["ДРАГУНКА ГОНТЫ"]={"GunGonta_SP"},["«ДРАГУНКА» ГОНТЫ"]={"GunGonta_SP"},["«Драгунка» Гонты"]={"GunGonta_SP"},["«Зверолов»"]={"Gun_Zvirolov_SR"},["«ЗВЕРОЛОВ»"]={"Gun_Zvirolov_SR"},["ЗВЕРОЛОВ"]={"Gun_Zvirolov_SR"},["Зверолов"]={"Gun_Zvirolov_SR"},["КАВАЛЕРИСТ"]={"Gun_Cavalier_SR"},["Кавалерист"]={"Gun_Cavalier_SR"},["«КАВАЛЕРИСТ»"]={"Gun_Cavalier_SR"},["«Кавалерист»"]={"Gun_Cavalier_SR"},["«НАПАРНИК»"]={"Gun_Partner_SR"},["«Напарник»"]={"Gun_Partner_SR"},["НАПАРНИК"]={"Gun_Partner_SR"},["Напарник"]={"Gun_Partner_SR"},["«ПЛЕТКА»"]={"Gun_Whip_SR"},["«Плётка»"]={"Gun_Whip_SR"},["«ПЛЁТКА»"]={"Gun_Whip_SR"},["«Плетка»"]={"Gun_Whip_SR"},["Плетка"]={"Gun_Whip_SR"},["ПЛЕТКА"]={"Gun_Whip_SR"},["ПЛЁТКА"]={"Gun_Whip_SR"},["Плётка"]={"Gun_Whip_SR"},["РЫСЬ"]={"Gun_Lynx_SR"},["Рысь"]={"Gun_Lynx_SR"},["«РЫСЬ»"]={"Gun_Lynx_SR"},["«Рысь»"]={"Gun_Lynx_SR"},["ЭМ-1"]={"GunGauss_Scar_SP","Gun_EM1_SR"},["Обещание"]={"Gun_Redemption_MG"},["ОБЕЩАНИЕ"]={"Gun_Redemption_MG"},["«ОБЕЩАНИЕ»"]={"Gun_Redemption_MG"},["«Обещание»"]={"Gun_Redemption_MG"},["Обжора"]={"Gun_Tank_MG"},["ОБЖОРА"]={"Gun_Tank_MG"},["«ОБЖОРА»"]={"Gun_Tank_MG"},["«Обжора»"]={"Gun_Tank_MG"},["«Рой»"]={"Gun_FDensity_MG"},["«РОЙ»"]={"Gun_FDensity_MG"},["РОЙ"]={"Gun_FDensity_MG"},["Рой"]={"Gun_FDensity_MG"},["ЗВЕРЬ"]={"GunPKP_Korshunov_MG"},["Зверь"]={"GunPKP_Korshunov_MG"},["Leichtfuchs"]={"GunArevLight_AR"},["LEICHTFUCHS"]={"GunArevLight_AR"},["WARSZAWA"]={"GunWarszawa_AR"},["Warszawa"]={"GunWarszawa_AR"},["АКМ-9Б"]={"GunAK9_ST"},["Автомат неизвестного"]={"GunDniproDuty_ST"},["АВТОМАТ НЕИЗВЕСТНОГО"]={"GunDniproDuty_ST"},["Благодарность Свободы"]={"GunKharodFreedom_ST"},["БЛАГОДАРНОСТЬ СВОБОДЫ"]={"GunKharodFreedom_ST"},["CLAPPER"]={"GunClapper_SG"},["Clapper"]={"GunClapper_SG"},["НАРЕЗНЯК"]={"GunSPSA_Sniper_SG"},["Нарезняк"]={"GunSPSA_Sniper_SG"},["«НАРЕЗНЯК»"]={"GunSPSA_Sniper_SG"},["«Нарезняк»"]={"GunSPSA_Sniper_SG"},["«Страж»"]={"GunDefender_SG"},["«СТРАЖ»"]={"GunDefender_SG"},["СТРАЖ"]={"GunDefender_SG"},["Страж"]={"GunDefender_SG"},["Luftgarde"]={"GunFallschirmjager_DMR"},["LUFTGARDE"]={"GunFallschirmjager_DMR"},["Максимум"]={"GunSVU_CQB_SP"},["МАКСИМУМ"]={"GunSVU_CQB_SP"},["«Максимум»"]={"GunSVU_CQB_SP"},["«МАКСИМУМ»"]={"GunSVU_CQB_SP"},["МРИЯ"]={"GunHSG72_DMR"},["Мрия"]={"GunHSG72_DMR"},["«МРИЯ»"]={"GunHSG72_DMR"},["«Мрия»"]={"GunHSG72_DMR"},["Справедливость"]={"GunTundra_DMR"},["СПРАВЕДЛИВОСТЬ"]={"GunTundra_DMR"},["«СПРАВЕДЛИВОСТЬ»"]={"GunTundra_DMR"},["«Справедливость»"]={"GunTundra_DMR"}}
for alias,kind in pairs({["PTM"]="GunPM_HG",["Skif's Pistol"]="Gun_SkifGun_HG",["Skif’s Pistol"]="Gun_SkifGun_HG",["Shah's Mate"]="Gun_Shakh_SMG",["Shah’s Mate"]="Gun_Shakh_SMG"}) do
 names23[alias]={kind};names23[alias:upper()]={kind}
end
local function identify23(m,title,default)
 local options=names23[title] or {}
 local equipped=getfile("inventory.txt")
 local texture=try(function()
  local mat=m.UpgradedItemIcon.MainImage.ImageObj.Brush.ResourceObject
  return name(mat:K2_GetTextureParameterValue(imageParam)):lower()
 end)
 local candidate=nil
 for kind,entry in pairs(earlyGuns)do
  if equipped:find(" "..kind.." ",1,true) then
   local titled=kind==default
   for _,option in ipairs(options)do if option==kind then titled=true end end
   local exact=texture==("texture2d "..entry.icons[2]):lower()
   if exact and titled then return kind end
   if exact and not default and #options==0 then candidate=kind end
   if titled and (not candidate or kind==default) then candidate=kind end
  end
 end
 return candidate or default or options[1]
end
local function locate()
 if not valid(page) or not page:IsVisible() then
  page=nil
  for _,v in ipairs(FindAllOf("UpgradePage") or {})do
   if name(v):find("/Engine/Transient",1,true) and valid(v.UpgradeMenu) and v:IsVisible() and v:GetOuter():GetOuter():IsInViewport() then page=v end
  end
 end
 local p=page
 if not valid(p) or not p:IsVisible() then return end
 local book=p:GetOuter():GetOuter()
 if not valid(book) or not book:IsInViewport() or not book:IsVisible() then page=nil;return end
 local m=p.UpgradeMenu
 if not valid(m) or not m:IsVisible() or not m.CanvasPanel:IsVisible() or p.UpgradeSwitcher:GetActiveWidgetIndex()~=p.UpgradesIndex then return end
 if p.bOpenedFromDialog~=true then return end
 if valid(m.ConfirmPopupContainer) and m.ConfirmPopupContainer:IsVisible() and valid(m.ConfirmUpgradePopup) and m.ConfirmUpgradePopup:IsVisible() then return end
 local title=m.ItemNameText:GetText():ToString()
 local proto=({["M860 Cracker"]="GunM860_SG",["M860 CRACKER"]="GunM860_SG",["Viper-5"]="GunViper_PP",["VIPER-5"]="GunViper_PP",["«Шах и мат»"]="Gun_Shakh_SMG",["Шах и мат"]="Gun_Shakh_SMG",["«ШАХ И МАТ»"]="Gun_Shakh_SMG",["ПТМ"]="GunPM_HG",["Пистолет Скифа"]="Gun_SkifGun_HG",["ПИСТОЛЕТ СКИФА"]="Gun_SkifGun_HG"})[title] or earlyTitles[title]
 proto=identify23(m,title,proto)
 if not styles[proto] then return end
 local cond=m.ItemTooltip.DurabilityPercentText:GetText():ToString()
 local row=""
 for i=0,9 do
  local it=p.UpgradePanel["W_PDAUpgradesSlot"..(i==0 and "" or "_"..i)]
  if valid(it) and valid(it.SelectBeckground) and it.SelectBeckground:IsVisible() then
   row=row.."."..i
  end
 end
 return m.CanvasPanel,proto,title.." "..cond..row.." "..tostring(p.bOpenedFromDialog)
end
local amber={R=0.93,G=0.42,B=0.024,A=1}
local ink={R=0.015,G=0.013,B=0.011,A=0.97}
local chalk={R=0.86,G=0.81,B=0.70,A=1}
local grey={R=0.47,G=0.44,B=0.39,A=1}
local function buildUI(c)
 local tree=c:GetOuter()
 for i=c:GetChildrenCount()-1,0,-1 do
  local v=c:GetChildAt(i)
  if valid(v) then
   local n=v:GetFName():ToString()
   local own=n:match("^CanvasPanel_") and try(function()
    local h=v:GetChildAt(2):GetText():ToString()
    return h=="Нет расцветок для этого оружия" or h=="No skins available for this weapon" or h=="WEAPON SKINS                    +" or h=="WEAPON SKINS                    –" or h=="РАСЦВЕТКИ                         +" or h=="РАСЦВЕТКИ                         –"
   end)
   if own then v:RemoveFromParent() end
  end
 end
 local function make(kind,parent,x,y,w,h)
  local v=StaticConstructObject(StaticFindObject("/Script/UMG."..kind),tree)
  assert(valid(v),"creating "..kind)
  if kind=="Button" then
   try(function()v.IsFocusable=false end)
   try(function()v.bIsFocusable=false end)
  end
  v:SetVisibility(3)
  local s=parent:AddChildToCanvas(v)
  assert(valid(s),"adding "..kind)
  s:SetPosition({X=x,Y=y})
  if w then s:SetSize({X=w,Y=h})else s:SetAutoSize(true)end
  return v,s
 end
 local root,slot=make("CanvasPanel",c,32,175,385,324)
 slot:SetZOrder(190)
 local u={root=root,c=c}
 ui=u
 local function bar(x,y,w,h,col)
  local v=make("Border",root,x,y,w,h)
  v:SetBrushColor(col)
  return v
 end
 local function label(y,scale,col)
  local v=make("TextBlock",root,18,y)
  v:SetRenderTransformPivot({X=0,Y=0})
  v:SetRenderScale({X=scale,Y=scale})
  try(function()v:SetColorAndOpacity({SpecifiedColor=col,ColorUseRule=0})end)
  return v
 end
 u.buttons={}
 local function button(id,x,y,w,h)
  local v=make("Button",root,x,y,w,h)
  v:SetBackgroundColor({R=0.16,G=0.14,B=0.11,A=0.85})
  v:SetVisibility(0)
  u.buttons[id]=v
 end
 bar(0,0,379,45,ink);bar(0,0,4,45,amber)
 u.head=label(9,0.68,chalk)
 button("header",4,0,375,45)
 u.head.Slot:SetZOrder(5)
 u.bg=bar(0,46,379,277,ink)
 u.keep=make("Image",root,0,0,1,1)
 u.keep:SetVisibility(1)
 button("open",9,53,361,40)
 button("stock",9,96,252,35)
 button("browse",265,96,105,35)
 u.browse=label(100,0.55,chalk)
 u.browse.Slot:SetPosition({X=275,Y=101})
 button("white",9,134,361,35)
 button("fang",9,172,361,35)
 button("save",9,251,178,55)
 button("close",192,251,178,55)
 u.item=label(60,0.56,grey)
 u.a=label(100,0.64,chalk)
 u.f=label(176,0.64,chalk)

 u.b=label(138,0.64,chalk)
 u.result=label(211,0.56,amber)
 u.apply=label(265,0.65,chalk)
 u.cancel=label(265,0.65,chalk)
 u.apply.Slot:SetPosition({X=52,Y=265})
 u.cancel.Slot:SetPosition({X=234,Y=265})

 u.rule=bar(12,245,355,1,{R=0.23,G=0.19,B=0.14,A=0.75})
 u.marker=bar(9,96,4,35,amber)
 u.more={u.bg,u.rule,u.marker,u.item,u.a,u.b,u.apply,u.cancel,u.result}
 log("tech panel ready")
 return u
end
local function tint(v,selected,hover)
 v:SetBackgroundColor(selected and (hover and amber or {R=0.28,G=0.112,B=0.009,A=1}) or (hover and {R=0.20,G=0.155,B=0.09,A=1} or {R=0.038,G=0.033,B=0.027,A=1}))
end
local function mouse(u)
 local cmd
 for id,b in pairs(u.buttons)do
  if valid(b) and b:IsVisible() then
   local hover=b:IsHovered()
   local pressed=b:IsPressed()
   u.hover=u.hover or {}
   if u.hover[id]~=hover then u.hover[id]=hover;tint(b,id=="save" or index and ((choice and choice==model.list[offset+2] and id=="fang") or (choice and choice==model.list[offset+1] and id=="white") or (not choice and id=="stock")),hover) end
   if pressed and hover and not u.down then u.down=id end
   if u.down==id and not pressed then
    u.down=nil
    if hover then cmd=id end
   end
  end
 end
 return cmd
end

local function putText(t,s)
 if t:GetText():ToString()~=s then t:SetText(FText(s))end
end
local emptyRU="Нет расцветок для этого оружия"
local emptyEN="No skins available for this weapon"
local function render(u)
 u.hover={}
 u.root:SetVisibility(4)
 local r=index and rows[index]
 for _,v in ipairs(u.more) do v:SetVisibility(r and 3 or 1)end
 local empty=#model.list==0
 local scale=empty and 0.53 or 0.68
 u.head:SetRenderScale({X=scale,Y=scale})
 u.head.Slot:SetPosition({X=18,Y=empty and 12 or 9})
 if empty then
  putText(u.head,tr(emptyRU,emptyEN))
  for _,button in pairs(u.buttons) do button:SetVisibility(1) end
  u.browse:SetVisibility(1)
  u.f:SetVisibility(1)
  u.down=nil
  return
 end
 putText(u.head,heading(r))
 putText(u.apply,tr("НАНЕСТИ","APPLY"))
 putText(u.cancel,tr("ЗАКРЫТЬ","CLOSE"))
 for id,b in pairs(u.buttons)do
  b:SetVisibility((id=="header" or r and (id~="open" or #rows>1)) and 0 or 1)
 end

 local many=r and #model.list>2
 u.buttons.browse:SetVisibility(many and 0 or 1)
 u.browse:SetVisibility(many and 3 or 1)
 if many then putText(u.browse,tostring(1+offset//2).."/"..math.ceil(#model.list/2).."  >") end
 local allow=r and model.list[offset+2]
 u.buttons.fang:SetVisibility(allow and 0 or 1)
 u.f:SetVisibility(allow and 3 or 1)
 refreshPreview()
 if #rows==0 then
  putText(u.head,tr("Обнови сохранение","Save your game first"))
  u.buttons.header:SetVisibility(1)
 end
 if not r then return end

 local y=not choice and 96 or choice==model.list[offset+1] and 134 or choice==model.list[offset+2] and 172
 u.marker:SetVisibility(y and 3 or 1)
 if y then u.marker.Slot:SetPosition({X=9,Y=y}) end
 putText(u.item,tr("Слот ","Slot ")..r.slot..tr("     /     Патроны ","     /     Ammo ")..r.ammo..(#rows>1 and "     /     "..index..tr(" из "," of ")..#rows.."   >" or ""))
 putText(u.a,(choice and "     " or  "    ")..titleFor(model,false))

 putText(u.b,"    "..titleFor(model,model.list[offset+1]))
 if allow then putText(u.f,"    "..titleFor(model,allow)) end
 local by=choice and model.byId[choice].author
 if by and utf8 and utf8.len(by)>23 then by=by:sub(1,utf8.offset(by,23)-1).."…" end
 local credit=by and choice~=selected(r.id,model) and (tr("Автор     ","By     ")..by)
 putText(u.result,msg or credit or (tr("Сейчас     ","Current     ")..titleFor(model,selected(r.id,model))))
end
local function shop(cmd)
 if cmd then log("tech action "..cmd) end
 local c,proto,key=locate()
 if not c then clearTech();return end
 local data=getfile("inventory.txt")
 -- Only query the game thread while the technician menu is visible.
 local now=os.time()
 if not context or now~=lang.checked then readLanguage();lang.checked=now end
 local idkey=tostring(c:GetAddress())..proto..key..data..tr(":ru",":en")
 if context~=idkey then
  clearTech()
  context=idkey;rows={};model=styles[proto];original=iconPath(model,true)
  for slot,id,kind,ammo in data:gmatch("\n([123]) (%d+) ([%w_]+) (%d+)")do
   if kind==proto then rows[#rows+1]={slot=tonumber(slot)+1,id=id,ammo=ammo} end
  end
  log("tech focus "..key.." candidates="..#rows)
  if not ui or not valid(ui.root) or not same(c,ui.c) then buildUI(c)end
  cmd=nil
 end
 if #model.list==0 or #rows==0 then if ui.drawn~=context then render(ui);ui.drawn=context end;return end
 if not cmd and ui and ui.root:IsVisible() and ui.drawn==context then refreshPreview();return end
 if cmd=="header" then cmd=index and "close" or "open" end
 if cmd=="close" then index=nil;msg=nil
 elseif cmd=="open" then
  index=(index or 0)%#rows+1
  choice=selected(rows[index].id,model);msg=nil

  offset=choice and ((model.byId[choice].pos-1)//2)*2 or 0
 elseif index and cmd=="browse" then
  offset=offset+2
  if offset>=#model.list then offset=0 end
  msg=nil
 elseif index and cmd=="stock" then choice=false;msg=nil
 elseif index and (cmd=="white" or cmd=="fang") then
  choice=model.list[offset+(cmd=="white" and 1 or 2)] or choice
  msg=nil
 elseif index and cmd=="next" then
  choice=model.list[choice and model.byId[choice].pos+1 or 1] or false
  offset=choice and ((model.byId[choice].pos-1)//2)*2 or 0
  msg=nil
 elseif index and cmd=="save" then
  local r=rows[index]
  if choice~=selected(r.id,model) then remember(r.id,choice);last=nil;backoff=0 end
  appliedRow=index
  msg=titleFor(model,choice)..tr("     /     Слот ","   /   Slot ")..r.slot..tr("     /     Готово","   /   Done")
  log("tech applied "..r.id.." "..tostring(choice))
 end
 render(ui);ui.drawn=context
end
local shopError,waitShop,waitGun=nil,0,0
local function frame(cmd)
 waitShop=waitShop-1
 if waitShop<=0 or cmd then
  local ok,e=pcall(shop,cmd)
  if not ok then
   if e~=shopError then log("shop error "..tostring(e));shopError=e end
   pcall(clearTech);ui=nil;page=nil
  end
  waitShop=context and 3 or (valid(page) and 7 or 38)
 end
 if context and #model.list>0 and ui and ui.drawn and valid(ui.root) and ui.root:IsVisible() then
  local click=mouse(ui)
  if click then shop(click) end
 end
end

-- Inventory sprites live in collapsed brushes so Unreal's GC retains the PNGs.
local slotNames={"Pistol","MainHand","SecondHand"}
local inv,sprites
local slotTargets,origins={},{}
local equippedStyles={}
local mapText,choicesText,refreshIn,searchIn,inventoryError
local painting=false

local function isInventory(v)
 return valid(v) and name(v):find("W_Inventory_C /Engine/Transient",1,true)
end

local function useInventory(v)
 if same(inv,v) then return end
 inv=v;sprites={};origins={}
 refreshIn=0
end

local function preloadSprites()
 local parent=inv.CanvasPanel
 if not valid(parent) then return end
 local wanted={}
 for kind,style in pairs(styles)do
  if equippedStyles[style] then
   for _,on in ipairs(style.list)do
    local key=variant(style,on)
    if not valid(sprites[key]) then wanted[key]=style end
   end
  end
 end
 if not next(wanted) then return end
 local lib=StaticFindObject("/Script/Engine.Default__KismetRenderingLibrary")
 local imageClass=StaticFindObject("/Script/UMG.Image")
 assert(valid(lib) and valid(imageClass),"inventory sprite resources")
 for key,style in pairs(wanted)do
  local tex=lib:ImportFileAsTexture2D(inv,base..key.."Inventory.png")
  assert(valid(tex),"sprite import "..key)
  local holder=StaticConstructObject(imageClass,parent:GetOuter())
  assert(valid(holder),"sprite holder "..key)
  holder:SetVisibility(1)
  holder:SetBrushFromTexture(tex,false)
  assert(valid(parent:AddChildToCanvas(holder)),"attach sprite holder "..key)
  sprites[key]=tex
  origins[tex:GetAddress()]=iconPath(style,false)
 end
 log("inventory sprites ready")
end

local function readSlotTargets()
 local map,choices=getfile("inventory.txt"),getfile("choices.txt")
 if map==mapText and choices==choicesText then return end
 mapText,choicesText=map,choices
 local byId=choicesById(choices)
 slotTargets={}
 equippedStyles={}
 for slot,id,kind in map:gmatch("\n([123]) (%d+) ([%w_]+)")do
  local style,on=styles[kind],resolve(styles[kind],byId[id])
  if style then equippedStyles[style]=true end
  if style and on then
   local path=iconPath(style,false)
   slotTargets[tonumber(slot)]={path=path,stock=("texture2d "..path):lower(),sprite=variant(style,on)}
  end
 end
end

local function paintSlot(e,i)
 local w=e[slotNames[i]]
 if not valid(w) then return end
 local image=w.ItemImage
 if not valid(image) then return end
 local icon=image.ImageObj
 if not valid(icon) then return end
 local mat=icon.Brush.ResourceObject
 if not name(mat):find("MID_M_TextureUI",1,true) or not same(mat:GetOuter(),icon)then return end
 local current=mat:K2_GetTextureParameterValue(imageParam)
 if not valid(current) then return end
 local origin=origins[current:GetAddress()]
 local target=slotTargets[i]
 local dest
 if target and (origin==target.path or name(current):lower()==target.stock) then
  dest=sprites[target.sprite]
 elseif origin then
  dest=asset(origin)
 end
 if valid(dest) and not same(current,dest) then
  mat:SetTextureParameterValue(imageParam,dest)
 end
end

local function repairInventory(e)
 for slot in ipairs(slotNames) do paintSlot(e,slot) end
end

local function inventory()
 searchIn=(searchIn or 0)-1
 if searchIn<=0 and (not valid(inv) or not inv:IsVisible()) then
  searchIn=12
  local candidate
  for _,v in ipairs(FindAllOf("InventoryNew") or {})do
   if isInventory(v) and valid(v.EquipmentWidget) then
    if v:IsVisible() then candidate=v;break end
    candidate=candidate or v
   end
  end
  if candidate and (not valid(inv) or candidate:IsVisible()) then useInventory(candidate) end
 end
 if not valid(inv) or not inv:IsVisible() then refreshIn=0;return end
 local equipment=inv.EquipmentWidget
 if not valid(equipment) or not equipment:IsVisible() then return end
 refreshIn=(refreshIn or 0)-1
 if refreshIn<=0 then
  refreshIn=5
  readSlotTargets()
  preloadSprites()
  repairInventory(equipment)
 end
end


-- A Lua wrapper is not a GC reference. Use collapsed inventory brushes,
-- bounded by the diffuse maps of the three active finishes.
local retained,needed={},{}
local keepMap,keepChoices,keepDelay,keepError=nil,nil,0,nil
local function releasePin(path)
 local item=retained[path]
 if item and valid(item.widget) then item.widget:RemoveFromParent() end
 retained[path]=nil
 if not needed[path] then cache[path]=nil end
end
local function warmTextures()
 keepDelay=keepDelay-1
 if keepDelay>0 then return end
 keepDelay=48
 local map,choices=getfile("inventory.txt"),getfile("choices.txt")
 if map=="" then return end
 if map~=keepMap or choices~=keepChoices then

  local byId,nextSet=choicesById(choices),{}
  for slot,id,kind in map:gmatch("\n([123]) (%d+) ([%w_]+)") do
   local entry=earlyGuns[kind]
   local skin=entry and entry.byId[byId[id]]
   if skin then
    for _,path in pairs(skin.textures) do nextSet[path]=true end
   end
  end
  needed=nextSet
  keepMap,keepChoices=map,choices
 end
 local panel=valid(inv) and inv.CanvasPanel
 for path,item in pairs(retained) do
  if not needed[path] or not valid(item.widget) or not valid(cache[path]) or
     (valid(panel) and not same(panel,item.panel)) then releasePin(path) end
 end
 if not valid(panel) then return end
 for path in pairs(needed) do
  if not retained[path] then
   local tex=asset(path,"prefetch")
   local cls=StaticFindObject("/Script/UMG.Image")
   assert(valid(cls),"no image class")
   local widget=StaticConstructObject(cls,panel:GetOuter())
   assert(valid(widget),"no texture holder")
   widget:SetVisibility(1)
   widget:SetBrushFromTexture(tex,false)
   assert(same(widget.Brush.ResourceObject,tex),"brush texture mismatch")
   assert(valid(panel:AddChildToCanvas(widget)),"cannot attach texture holder")
   retained[path]={panel=panel,widget=widget}
   keepDelay=2
   return
  end
 end
 local count=0
 for _ in pairs(retained)do count=count+1 end
 if keepError~=count then log("equipped texture pins "..count);keepError=count end
end
local function maintainTextures()
 local ok,e=pcall(warmTextures)
 if not ok and e~=keepError then keepError=e;log("texture cache error "..tostring(e)) end
end

-- Restore viewport focus once, after the loading UI has yielded to gameplay.
-- Widget IDs are EWidgetNameEx from this build of Stalker2.
local idleViews={[2]=true,[3]=true,[4]=true,[10]=true,[18]=true,[29]=true}
local focusDone,focusError=false,nil
local focusWait,gameplayFrames=0,0
local focusPawn,focusUi

local function isGameplayView(controller,manager)
 local hasHud,blocked=false,false
 local function inspectView(_,value)
  local view=value:get()
  if not valid(view) or not view:IsVisible() then return end
  local id=tonumber(view.WidgetName)
  if id==18 then
   hasHud=hasHud or same(view:GetOwningPlayer(),controller)
  end
  if not idleViews[id] then blocked=true end
 end
 manager.OpenViews:ForEach(inspectView)
 manager.OpenViewsBuffer:ForEach(inspectView)
 return hasHud and not blocked
end

local function restoreInitialFocus()
 if focusDone then return end
 focusWait=focusWait-1
 if focusWait>0 then return end
 focusWait=12
 local controller=pc
 local pawn=valid(controller) and controller.Pawn
 if not valid(pawn) or not controller:IsLocalController() then
  gameplayFrames=0;focusPawn=nil;return
 end
 if not same(focusPawn,pawn) then
  focusPawn=pawn;gameplayFrames=0
 end
 local gameplay=H.GetGameplayStatics()
 if not valid(gameplay) or gameplay:IsGamePaused(controller) or controller:IsLookInputIgnored() then
  gameplayFrames=0;return
 end
 if not valid(focusUi) then focusUi=FindFirstOf("UIManagerEx") end
 if not valid(focusUi) or not isGameplayView(controller,focusUi) then
  gameplayFrames=0;return
 end
 gameplayFrames=gameplayFrames+1
 if gameplayFrames<5 then return end
 local widgets=StaticFindObject("/Script/UMG.Default__WidgetBlueprintLibrary")
 if not valid(widgets) then return end
 focusDone=true
 widgets:SetInputMode_GameOnly(controller,false)
 controller.bShowMouseCursor=false
 widgets:SetFocusToGameViewport()
 log("startup viewport focus restored")
end

local function checkInitialFocus()
 local ok,why=pcall(restoreInitialFocus)
 if not ok and focusError~=why then
  focusError=why
  log("startup focus error "..tostring(why))
 end
end

local busy,pending,err=false,nil,nil
local function run(cmd)
 if not registered and not loadPacks() then return end
 if cmd then pending=cmd end
 if busy then return end
 busy=true
 ExecuteInGameThread(function()
  local act=pending;pending=nil
  local ok,e=pcall(function()
   local gun=act=="diag" or act=="change"
   frame(not gun and act or nil)
   if not context then
    local ready,why=pcall(inventory)
    maintainTextures()
    if not ready and why~=inventoryError then
     log("inventory error "..tostring(why));inventoryError=why
    end
   end
   if not context or gun then tick(gun and act or nil) end
   if not context then checkInitialFocus() end
  end)
  if not ok then
   if err~=e then log(e);err=e end
   last=nil;tries=tries+1;backoff=tries<6 and 0 or 10
  else err=nil end
  busy=false
 end)
end
RegisterKeyBind(Key.K,{ModifierKey.CONTROL},function()run("diag")end)
RegisterKeyBind(Key.J,{ModifierKey.CONTROL},function()run("open")end)
RegisterKeyBind(Key.H,{ModifierKey.CONTROL},function()run("next")end)
RegisterKeyBind(Key.M,{ModifierKey.CONTROL},function()run("save")end)
RegisterKeyBind(Key.P,{ModifierKey.CONTROL},function()run("close")end)
LoopAsync(16,function()run(nil);return false end)
local function startSync()
 if not os or not os.execute then return log("sync unavailable") end
 local script=base.."Sync/sync.py"
 local f=io.open(script,"rb")
 if not f then return log("sync missing") end
 f:close()
 local exe=localData.."/Programs/Python/Python313/pythonw.exe"
 if not exists(exe) then exe=(os.getenv("ProgramFiles") or "C:/Program Files").."/Python313/pythonw.exe" end
 if not exists(exe) then return log("Install Python 3.13 x64 and pyooz 0.0.8") end
 if (exe..script):find('[%%"\r\n!]') then return log("unsupported installation path") end
 local cmd='start "" /b "'..exe:gsub("/","\\")..'" -I -B "'..script:gsub("/","\\")..'" --game '..session
 local ok,reason,code=os.execute(cmd)
 log("sync launch "..tostring(ok).." "..tostring(reason).." "..tostring(code))
end
local started,why=pcall(startSync)
if not started then log(why) end
log("ZonePaint Core 27.0 ready")

