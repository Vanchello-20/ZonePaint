from ptmread import *
SUPPORTED = ('GunKora_HG', 'GunRhino_HG', 'GunUDP_HG', 'GunAPB_HG', 'GunPM_HG', 'GunIntegral_PP', 'GunM10_HG', 'GunViper_PP', 'GunBucket_PP', 'GunZubr_PP', 'GunFora230_PP', 'GunAKU_PP', 'GunM16_ST', 'GunArev_ST', 'GunG37_ST', 'GunKharod_ST', 'GunGrim_ST', 'GunDnipro_ST', 'GunFora_ST', 'GunAK74_ST', 'GunLavina_ST', 'GunGvintar_ST', 'GunM860_SG', 'GunRam2_SG', 'GunSPSA_SG', 'GunD12_SG', 'GunObrez_SG', 'GunTOZ_SG', 'GunGP3A_DMR', 'GunM701_SP', 'GunMark_SP', 'GunGauss_SP', 'GunSVDM_SP', 'GunSVU_SP', 'GunSKP_DMR', 'GunMosina_SP', 'GunThreeLine_SP', 'GunPKP_MG', 'GunRPD_MG', 'GunRpg7_GL', 'Gun_ModelCompact_HG', 'Gun_ModelSpecial_HG', 'GunNightStalker_HG', 'Gun_Krivenko_HG', 'Gun_GStreet_HG', 'Gun_ProjectY_HG', 'Gun_Encourage_HG', 'Gun_Sbanger_HG', 'Gun_Deadeye_HG', 'Gun_Star_HG', 'Gun_PistolMonolith_HG', 'Gun_SkifGun_HG', 'Gun_SMGMonolith_SMG', 'Gun_RatKiller_SMG', 'Gun_Spitter_SMG', 'Gun_Logarithm_SMG', 'Gun_Spitfire_SMG', 'Gun_Silence_SMG', 'Gun_Shakh_SMG', 'Gun_RifleMonolith_AR', 'Gun_Unknown_AR', 'GunG37V2_ST', 'GunArevPrecise_AR', 'Gun_SOFMOD_AR', 'Gun_Veteran_AR', 'Gun_S15_AR', 'Gun_Novator_AR', 'Gun_Combatant_AR', 'Gun_Merc_AR', 'Gun_Sharpshooter_AR', 'Gun_Decider_AR', 'Gun_Sotnyk_AR', 'Gun_Trophy_AR', 'Gun_Drowned_AR', 'GunAK74_Korshunov_ST', 'GunAK74_Strelok_ST', 'Gun_Lummox_AR', 'Gun_Gabion_AR', 'Gun_ShotgunMonolith_SG', 'Gun_Margach_SG', 'Gun_Rail_SG', 'Gun_Texas_SG', 'Gun_Predator_SG', 'Gun_Sledgehammer_SG', 'GunGonta_SP', 'Gun_Zvirolov_SR', 'Gun_Cavalier_SR', 'Gun_Partner_SR', 'Gun_Whip_SR', 'Gun_Lynx_SR', 'GunGauss_Scar_SP', 'Gun_EM1_SR', 'Gun_Redemption_MG', 'Gun_Tank_MG', 'Gun_FDensity_MG', 'GunPKP_Korshunov_MG', 'GunArevLight_AR', 'GunWarszawa_AR', 'GunAK9_ST', 'GunDniproDuty_ST', 'GunKharodFreedom_ST', 'GunClapper_SG', 'GunSPSA_Sniper_SG', 'GunDefender_SG', 'GunFallschirmjager_DMR', 'GunSVU_CQB_SP', 'GunHSG72_DMR', 'GunTundra_DMR')

def snapshot(f):
 b,x,o,r=parse(f)
 guns={u:(nm,b[i+63]) for u,nm,i in r if nm in SUPPORTED}
 marker=b'\x38\x00\xff\xff\xff\xff\x01'
 candidates=[]
 for m in re.finditer(re.escape(marker),b[:200000]):
  k=m.start()+1
  if all(b[k+j*5]==j for j in range(17)):
   ids=[st.unpack_from('<I',b,k+j*5+1)[0] for j in (3,1,2)]
   if any(u!=0xffffffff and u in o for u in ids) and all(u in o or u==0xffffffff for u in ids):candidates.append(ids)
 assert len(candidates)==1,candidates
 ids=candidates[0]
 assert len(set(i for i in ids if i!=0xffffffff))==sum(i!=0xffffffff for i in ids)
 return f.stem+'\n'+''.join(f'{j} {u} {guns[u][0]} {guns[u][1]}\n' for j,u in enumerate(ids,1) if u in guns)
