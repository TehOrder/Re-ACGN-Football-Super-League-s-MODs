--[[
=========================
Jeremiah Osoba's Realistic TV Broadcast Package
Created by: Jeremiah Osoba
https://www.patreon.com/JeremiahOsoba/about

Directs the Live Broadcast camera like a TV match in
SP Football Life 2026 (FL_2026.exe) and eFootball PES 2021 (PES2021.exe).

Requires: sider.dll 7.0+ and, in sider.ini, luajit.ext.enabled = 1

Copyright (c) 2026 Jeremiah Osoba. All rights reserved.
Free for personal use. Do not re-upload, redistribute, sell or publish
modified copies, and do not remove or change the author's credit.

=========================
Instructions: README.txt in the download.
--]]
local VERSION = "1.0.0"
local m = { version = VERSION, author = "Jeremiah Osoba",
name = "Jeremiah Osoba's Realistic TV Broadcast Package" }
m.tag = "[" .. m.name .. "] "
m.credit = m.name .. " " .. VERSION .. " - created by " .. m.author ..
" - (c) 2026 " .. m.author .. "\0"
m.file = "Jeremiah Osoba - Realistic TV Broadcast Package"
local ffi = ffi
local real = {
policy = 0x1000, style = 0x1800, low_finish = 0x2200, final = 0x2400,
preset = 0xe00, frequency = 0xe04, gap = 0xe08, hold = 0xe0c,
clock = 0xe10, context = 0xe18, now = 0xe20, last = 0xe28,
start = 0xe30, wide = 0xe38, active = 0xe40, request = 0xe44,
attempts = 0xe48, divisor = 0xe4c, admitted = 0xe50,
neutral = 0xe58, style_state = 0xe60, style_time = 0xe68,
target_x = 0xe70, target_y = 0xe74, target_z = 0xe78,
low_scale = 0xe7c, far_scale = 0xe80,
low_min = 0xe84, far_min = 0xe88, qualify_ms = 0xe8c,
pending_start = 0xe90, pending_last = 0xe98, pending_state = 0xea0,
shot_lens = 0xea4, follow_x = 0xea8, follow_y = 0xeac, follow_z = 0xeb0,
wide_valid = 0xeb4, wide_time = 0xeb8,
wide_x = 0xec0, wide_y = 0xec4, wide_z = 0xec8,
corner_id = 0xecc, corner_start = 0xed0, corner_used = 0xed8,
corner_hold = 0xedc, corner_ready = 0xee0,
corner_x = 0xee4, corner_z = 0xee8,
corner_enabled = 0xeec, qpc = 0xef0, qpc_frequency = 0xef8,
precise_now = 0xf00, precise_style_time = 0xf08, clock_valid = 0xf10,
clock_code = 0x2c00,
handoff_ready = 0xf14, handoff_context = 0xf18, handoff_time = 0xf20,
handoff_camera = 0xf28, handoff_count = 0xf2c,
cleanup_code = 0x2800, prepare_code = 0x2900, handoff_code = 0x2d00,
sp_throw = 0xf40, sp_corner = 0xf44, sp_close = 0xf48, sp_phase = 0xf4c,
sp_state = 0xf50, sp_kind = 0xf54, sp_side = 0xf58,
sp_ax = 0xf5c, sp_az = 0xf60, sp_start = 0xf68, sp_astart = 0xf70,
sp_release = 0xf78, sp_count = 0xf80, sp_roll = 0xf84,
sp_bx = 0xf88, sp_bz = 0xf8c, sp_camx = 0xf90, sp_forced = 0xf94,
sp_dwell = 0xf98, sp_follow = 0xf9c, sp_max = 0xfa0, sp_gate = 0xfa4,
sp_view = 0xfa8, sp_tight = 0xfac, sp_box = 0xfb0, sp_mid = 0xfb4,
sp_lens = 0xfb8, sp_boxstage = 0xfbc, sp_nextview = 0xfc0, sp_chance = 0xfc4,
cut_until = 0xfc8, sp_cutout = 0xfd0, sp_slot = 0xfd4,
sp_aim_x = 0xfd8, sp_aim_z = 0xfdc, sp_aim_valid = 0xfe0, sp_aim_time = 0xfe8,
players = 0xff0, player_vtable = 0xff8,
rec_ok = 0x600, ring_pos = 0x604, snap_pending = 0x608,
op_level = 0x630, op_tx = 0x634, op_ty = 0x638, op_x = 0x63c, op_y = 0x640,
op_next = 0x648, op_time = 0x650, sp_mid_chance = 0x658, sp_mid_tight = 0x65c,
sp_corner_tight = 0x660, ring = 0x4400,
sp_code = 0x5000, sp_frame_code = 0xA000, sp_views = 0x10000,
credit = 0x13f00,
rp_code = 0x15400,
tc_code = 0x13000, tc_data = 0x13c00,
tc_b = 0x13c00, tc_bh = 0x13c04, tc_ba = 0x13c08, tc_s = 0x13c0c, tc_sh = 0x13c10, tc_sa = 0x13c14,
tc_lvx = 0x13c18, tc_lvz = 0x13c1c, c_last = 0x13c20, c_bx = 0x13c24, c_bz = 0x13c28, c_home = 0x13c2c,
c_away = 0x13c30, c_time = 0x13c38, c_since = 0x13c40, c_home_t = 0x13c48, c_away_t = 0x13c50,
k_last = 0x13c58, k_prev = 0x13c5c, k_bx = 0x13c60, k_bz = 0x13c64, k_home = 0x13c68, k_away = 0x13c6c,
k_time = 0x13c70, k_home_t = 0x13c78, k_away_t = 0x13c80,
rp_on = 0x13e00, rp_a0 = 0x13e04, rp_a1 = 0x13e08, rp_gx = 0x13e0c, rp_fk = 0x13e10, rp_sx = 0x13e14,
rp_sz = 0x13e18, rp_gap = 0x13e1c, rp_cam = 0x13e20, rp_pass = 0x13e28, rp_ang = 0x13e2c,
rp_first = 0x13e30, rp_n = 0x13e34, rp_ex = 0x13e38, rp_ey = 0x13e3c, rp_ez = 0x13e40,
rp_ax = 0x13e44, rp_ay = 0x13e48, rp_az = 0x13e4c, rp_k = 0x13e50, rp_h = 0x13e54,
rp_lmin = 0x13e58, rp_lmax = 0x13e5c, rp_near = 0x13e60,
rp_vlow = 0x13e68,
rp_t = 0x13e64,
rp_dfix = 0x13e70, rp_dx = 0x13e74, rp_dh = 0x13e78, rp_lcur = 0x13e7c,
fz_lock = 0x3ff4, fz_kind = 0x3ffc, fz_shown = 0x13fc4, xo_wait = 0x13fc8,
xe_code = 0xFD00, xo_code = 0xFF00, own_gk = 0x3ff8, xe_n = 0x13fcc,
ch_code = 0xF900, ch_until = 0x13fa8, ch_on = 0x13fb0, ch_frame = 0x13fb4, ch_f = 0x13fb8,
ch_tp = 0x13fbc, aiw_t0 = 0x13fc0,
ch_gph = 0x13fd0, own_cor = 0x13fd4,
glide_d2 = 0x13fd8, glide_rf = 0x13fdc,
rp_ch = 0x13fe0,
rp_cx = 0x13fe4,
rp_cn = 0x13fe8,
rp_pp = 0x13d80,
rp_cl = 0x13fec,
rp_mx = 0x13ff0,
rp_gw = 0x17f00, rp_gwp = 0x17f04, rp_gex = 0x17f08, rp_gez = 0x17f0c, rp_gax = 0x17f10, rp_gaz = 0x17f14,
rp_gwn = 0x17f18, rp_gwc = 0x17f1c,
rp_sex = 0x17f20, rp_sez = 0x17f24, rp_sax = 0x17f28, rp_saz = 0x17f2c,
rp_ghold = 0x17f30,
rp_rxh = 0x17f34, rp_rxl = 0x17f38, rp_rxon = 0x17f3c,
rp_rxhh = 0x17f40, rp_rxw = 0x17f44, rp_rxwl = 0x17f48,
rp_blk = 0x17f4c,
rp_rxg = 0x17f50,
sm_code = 0x18000, sm_a_code = 0x180c0, sm_b_code = 0x18140,
sm_on = 0x18f00, sm_force = 0x18f04, sm_prev = 0x18f05, sm_lk = 0x18f08, sm_ld = 0x18f0c, sm_lg = 0x18f10,
sm_na = 0x18f14, sm_nb = 0x18f18, sm_bk1 = 0x18f20, sm_bk2 = 0x18f28,
lg_far = 0x18f40,
rp_tl = 0x13de0, rp_f = 0x13de8,
rp_fs = 0x13dec,
rp_tx = 0x13df0, rp_ty = 0x13df4, rp_tz = 0x13df8,
rp_st = 0x43c0,
csn_code = 0x14000,
mp_code = 0x15200,
csn_on = 0x4080, csn_go = 0x4084, csn_i = 0x4088, csn_n = 0x408c, csn_t = 0x4090, csn_f = 0x4094,
csn_minf = 0x4098, csn_maxf = 0x409c, csn_blend = 0x40a0, csn_away = 0x40a4, csn_cuts = 0x40a8,
csn_bl = 0x40ac, csn_ax = 0x40b0, csn_ay = 0x40b4, csn_az = 0x40b8, csn_ex = 0x40bc, csn_ey = 0x40c0,
csn_ez = 0x40c4, csn_gx = 0x40c8, csn_hx = 0x40d4, csn_hlo = 0x40e0, csn_hhi = 0x40e4, csn_l = 0x40e8,
csn_k = 0x40ec, csn_lmax = 0x40f0, csn_near = 0x40f4, csn_mind = 0x40f8, csn_gh = 0x40fc, csn_b = 0x4300,
csn_mx = 0x42b0, csn_ht = 0x42bc,
csn_ps = 0x42c0, csn_tx = 0x42c4, csn_ty = 0x42c8, csn_tz = 0x42cc, csn_th = 0x42d0, csn_gr = 0x42d4,
csn_hy = 0x42d8,
csn_own = 0x42dc, csn_cl = 0x42e0, csn_lk = 0x42e4, csn_own_n = 0x42e8,
csn_lim = 0x43f0, rp_rxf = 0x43f4,
rp_rx2 = 0x43f8,
rp_cy = 0x43fc,
csn_sn = 0x42ec,
csn_dg = 0x13ca0,
rp_vx = 0x13d00, rp_vz = 0x13d04, rp_e = 0x13d08, rp_lmid = 0x13d0c, rp_pend = 0x13d10,
rp_jmp = 0x13d14, rp_ptx = 0x13d20, rp_ptz = 0x13d24,
rp_hold = 0x13d28, rp_hx = 0x13d2c, rp_hz = 0x13d30,
rp_tvx = 0x13d34, rp_tvz = 0x13d38, rp_amax = 0x13d3c, rp_vmax = 0x13d40, rp_D = 0x13d44, rp_back = 0x13d48,
rp_okn = 0x13d4c,
rp_ux = 0x13d50, rp_uz = 0x13d54, rp_er = 0x13d58, rp_L = 0x13d5c, rp_gdx = 0x13d60, rp_gdz = 0x13d64,
rp_ar = 0x13d68, rp_wr = 0x13d6c,
rp_fb = 0x13d70, rp_fbn = 0x13d74,
rp_a2 = 0x13d78, rp_rxc = 0x13d7c,
rp_rx = 0x42f0,
fz_bcur = 0x42f4, fz_btl = 0x42f8,
fr_vs = 0x13fa0, fr_last = 0x13f80, fr_save = 0xFC40, fr_load = 0xFCA0,
sp_mid_gap = 0x664, sp_mid_fwd = 0x668, op_vx = 0x66c, op_vy = 0x670,
sp_cangle = 0x674, sp_hold_mode = 0x678, sp_pick = 0x67c, sp_hold_ms = 0x680,
w_throw_tv = 0x684, w_corner_tv = 0x688, w_line = 0x68c, w_behind = 0x690,
w_goal = 0x694, w_hold = 0x698,
early_chance = 0x69c, sp_vx = 0x6a0, sp_vz = 0x6a4, sp_px = 0x6a8, sp_pz = 0x6ac,
vel_time = 0x6b0, early_block = 0x6b8,
sp_box_angle = 0x6c0, sp_corner_go = 0x6c4, sp_box_go = 0x6c8,
w_box_main = 0x6cc, w_box_side = 0x6d0,
early_lim2 = 0x6dc, early_tmp = 0x6e0, sp_mid_entry = 0x6e4, sp_mid_holdx = 0x6e8,
gk_chance = 0x4000, fk_chance = 0x4004, pk_chance = 0x4008, fk_deep = 0x400c,
box_motion = 0x4010, box_ms = 0x4014, seq_ms = 0x4018, seq_jit = 0x401c,
mo_pan = 0x4020, mo_zoom = 0x4024, mo_pan_ms = 0x4028, mo_zoom_ms = 0x402c,
dwell_new = 0x4030, sp2_tight = 0x4034, w_box_high = 0x4038,
goal_x = 0x4040, variant = 0x4044, vstart = 0x4048, seq_len = 0x4050,
kick_view = 0x4054, kick_done = 0x4058, ux = 0x405c, uz = 0x4060,
nx = 0x4064, nz = 0x4068, gdist = 0x406c, seq_first = 0x4070, taker_slot = 0x4074,
seq_tables = 0x4100,
seq_timing = 0x4280,
cu_chance = 0x3000, dwell_pk = 0x3004, cu_prev_phase = 0x3008, cu_by = 0x300c,
cu_last_live = 0x3010, t_time = 0x3018, ev_time = 0x3020, cu_due = 0x3028,
t_last = 0x3030, t_prev = 0x3034, t_bx = 0x3038, t_bz = 0x303c,
cu_best = 0x3040, cu_seq = 0x3044, cu_pending = 0x3048,
ev_bx = 0x304c, ev_by = 0x3050, ev_bz = 0x3054,
k0x = 0x3058, k0ok = 0x305c, k11x = 0x3060, k11ok = 0x3064,
near1 = 0x3068, near2 = 0x306c, cu_cx = 0x3070, cu_cz = 0x3074,
cu_gx = 0x3090, cu_slot = 0x3098, cu_gs = 0x309c, cu_len = 0x30a0,
cu_px = 0x30a4, cu_pz = 0x30a8, cu_eye_x = 0x30ac, cu_eye_y = 0x30b0, cu_eye_z = 0x30b4,
cr_cx = 0x30b8, cr_cz = 0x30bc, cr_x = 0x30c0, cr_z = 0x30c4, cr_tmp = 0x30c8,
cr_r1 = 0x30cc, cr_r2 = 0x30d0, cr_ex = 0x30d4,
cr_blend = 0x30e0, cr_ease = 0x30e4, cr_n = 0x30e8,
fk_d2 = 0x30ec, fk_wait = 0x30f0, fk_unknown = 0x30f4, kick_base = 0x30f8,
probe_seq = 0x3100, probe_kind = 0x3104, probe_buf = 0x3200,
gl_x = 0x3108, gl_flare = 0x310c, gl_post = 0x3110, gl_bar = 0x3114, gl_zero = 0x3118,
cu_n = 0x3380, cu_idx = 0x3384, keeper_chance = 0x3388, keeper_angle = 0x338c,
keeper_since = 0x3390, keeper_block = 0x3398, w_keeper_main = 0x33a0, w_keeper_half = 0x33a4,
cu_off_x = 0x33a8, cu_off_z = 0x33ac, cu_fe_x = 0x33b0, cu_fe_z = 0x33b4, cu_fe_time = 0x33b8,
cr_g = 0x33c0,
t_home = 0x33c8, t_away = 0x33cc, t_home_time = 0x33d0, t_away_time = 0x33d8,
mid_cams = 0x33e0,
fk_tl_chance = 0x4078,
ko_cu = 0x33e8, ko_go = 0x33ec, ko_on = 0x33f0, ko_hold = 0x33f8,
cu_slots = 0x3400, cu_views = 0x3420, cu_gss = 0x3440, cu_lens = 0x3460,
glide_on = 0x3480, glide_arm = 0x3484, glide_start = 0x3488,
glide_from = 0x3490, glide_last = 0x34b0, glide_last_ok = 0x34cc,
glide_first = 0x34d0, glide_ms = 0x34d4, glide_inv = 0x34d8,
fk_human = 0x34dc, box_ok = 0x34e0, box_target = 0x34e4, box_tzoom = 0x34e8,
bx_zoom = 0x34ec, bx_time = 0x34f0, bx_vstart = 0x34f8,
kick_range = 0x3500, kick_wide = 0x3504, kick_hk = 0x3508, kick_hmax = 0x350c,
box_pan_inv = 0x3510, box_zoom_inv = 0x3514, box_pull = 0x3518, glide_eye2 = 0x351c,
glide_lo = 0x3520, glide_hi = 0x3524, early_air = 0x3528, early_v2 = 0x352c,
kick_end_ms = 0x3530, touch_h = 0x3534,
ko_blend_until = 0x3538, box_sweep = 0x3540,
keeper_bc = 0x3544,
cpl_near_v = 0x3550, cpl_near_ms = 0x3568, cpl_near_n = 0x3580,
cpl_far_v = 0x3584, cpl_far_ms = 0x359c, cpl_far_n = 0x35b4,
cpl_v = 0x35b8, cpl_ms = 0x35d0, cpl_n = 0x35e8, cpl_i = 0x35ec, cpl_t0 = 0x35f0,
bxc_slot = 0x35f8, orb_cx = 0x35fc, orb_cz = 0x3600, orb_slot = 0x3604, orb_time = 0x3608,
far_view = 0x3610, rel_follow = 0x3614, rel_on = 0x3618, follow_ms = 0x361c,
box_tight = 0x3620, w_box_tv = 0x3624, cu_min = 0x3628, fol_touch = 0x362c,
aiw_table = 0x3640, aiw_back = 0x3660, aiw_seq = 0x3668, aiw_raw = 0x366c,
aiw_kind = 0x3670, aiw_frame = 0x3674, aiw_half = 0x3678, aiw_used = 0x367c, aiw_ai = 0x3680,
aiw_id = 0x3684, aiw_cur = 0x36c8,
cu_pobj = 0x3688, anime_vtable = 0x3690, hd_x = 0x3698, hd_y = 0x369c, hd_z = 0x36a0,
hd_ok = 0x36a4, hd_time = 0x36a8, hd_h0 = 0x36b0, hd_raw_y = 0x36b4, hd_on = 0x36b8,
hd_rx = 0x36bc, hd_ry = 0x36c0, hd_rz = 0x36c4,
fg_apply = 0x36d0, fg_join = 0x36e0,
aiw_code = 0xF000, fguard_code = 0xF100,
pk_zoom_at = 0x36e8, kz_tmp = 0x36f0,
sp_ms = 0x36f8, own_throw = 0x3700, own_rd = 0x3704,
cf_on = 0x3708, cf_valid = 0x370c, cf_hold = 0x3710, cf_t = 0x3718,
cf_last = 0x3720, cf_pend = 0x3740,
fb_x = 0x3760, fb_z = 0x3764, fb_t = 0x3768, fb_ms = 0x3770,
cf_cuts = 0x3780, cf_snaps = 0x3784, cf_holds = 0x3788, cf_fast = 0x378c,
lv_last = 0x3790, lv_native = 0x3798,
tk_on = 0x37a0, tk_frames = 0x37a4, tk_vt = 0x37a8, tk_cls = 0x37b0, tk_seen = 0x37b4,
tk_camp = 0x37b8, tk_out = 0x37c0, tk_vts = 0x3850, tk_G = 0x3870, tk_back = 0x3878,
tk_code = 0x9100,
kick_eta = 0x3890, box_ready = 0x3898, cw_hold = 0x389c, cw_lead = 0x38a0,
ms_half = 0x38a8, ms_kind = 0x38ac,
fg_eval = 0x38b0, fg_push = 0x38b8, fg_gett = 0x38c0, fg_getr = 0x38c8,
fg_count = 0x38d0, fg_clip = 0x38d8, fg_ttab = 0x38e0, fg_rtab = 0x38e8,
fg_sent = 0x38f0, fg_held = 0x38f4, fg_snap = 0x38f8, fg_snap_ok = 0x38fc,
fg_hs = 0x3900, fg_os = 0x3ab0,
fg_fixed = 0x3aa0,
fg_enforce = 0x3aa4,
fg_hold = 0x3c60,
cf_snap = 0x3ca0, cf_snapped = 0x3ca8,
cf_zv = 0x3cb0, cf_rawl = 0x3cb4, cf_rawn = 0x3cb8,
cf_dh = 0x3cc0, cf_dh_on = 0x3cc4, cf_dh_t0 = 0x3cc8, cf_dh_dec = 0x3cd0, cf_dholds = 0x3cd4,
cf_vs = 0x3cd8,
tk_le = 0x3ce0, tk_nb = 0x3cf8,
cf_kg = 0x3d00, cf_kgs = 0x3d04, cf_kg_t0 = 0x3d08, cf_kgf = 0x3d10,
cu_ended = 0x3d30,
tk_ph_last = 0x3d40, tk_ph_pend = 0x3d80, tk_ph_hold = 0x3d98, tk_ph_stab = 0x3d9c,
tk_ph_ok = 0x3da0, tk_ph_n = 0x3da4,
cf_vouch = 0x3da8, tk_ph_t = 0x3db0, cf_ph3_t = 0x3db8, tk_ph_vch = 0x3dc0,
pw_start = 0x3e00, pw_t = 0x3e08, pw_n = 0x3e10, far_off = 0x3e14,
orb_lslot = 0x3e18, orb_lx = 0x3e1c, orb_lz = 0x3e20, tp_hit = 0x3e24, orb_lt = 0x3e28, tp_n = 0x3e30,
main_lens = 0x3e34, main_t = 0x3e38, js_n = 0x3e40,
tk_plo = 0x3e48, tk_phi = 0x3e50, tk_oopd = 0x3e58, tk_nip_f = 0x3e60,
glide_short = 0x3e64, glide_ms2 = 0x3e68, glide_inv2 = 0x3e6c, kw_n = 0x3e70,
cg_n = 0x3e74,
glide_len = 0x3e78, glide_linv = 0x3e7c,
cg_seq = 0x3e80,
cg_vs = 0x3e88, cg_t0 = 0x3e90, cg_tp = 0x3e98, cg_x = 0x3e9c, cg_z = 0x3ea0,
fg_unp = 0x3ea4, fg_gac_vt = 0x3ea8, fg_unpause = 0x3aa8,
mid_pt = 0x3eb0, mid_ps = 0x3eb8, mid_pass_n = 0x3ebc,
oc_flag = 0x3ec0, oc_hits = 0x3ec4, oc_game = 0x3ec8, oc_corner = 0x3ed0, oc_code = 0xFC00,
pw_chance = 0x3ed8,
pw_early = 0x3edc,
fol_v = 0x3ee0,
fol_ux = 0x3ee4, fol_uz = 0x3ee8, fol_p = 0x3eec, orb_fx = 0x3ef0, orb_fy = 0x3ef4, orb_fz = 0x3ef8,
walk_minx = 0x3efc,
fz_on = 0x3f00, fz_t0 = 0x3f08, fz_in = 0x3f10, fz_hold = 0x3f14, fz_out = 0x3f18,
fz_amt = 0x3f1c, fz_shape = 0x3f20, fz_n = 0x3f24, fz_cur = 0x3f28,
hz_mode = 0x3f2c, hz_n = 0x3f30,
nr_near = 0x3f34, nr_far = 0x3f38, nr_n = 0x3f3c, tk_vip = 0x3f40,
pv_view = 0x3f48, pv_astart = 0x3f50, pv_t = 0x3f58,
pk_slot = 0x3f60,
pk_oop_until = 0x3f68, pk_oop_n = 0x3f70,
hd_tk = 0x3f78,
fz_rel = 0x3f80, fz_ramt = 0x3f88, fz_rout = 0x3f8c,
glide_ok = 0x3f90,
gk_tight = 0x3f94, pk_tight = 0x3f98,
sw_chance = 0x3f9c, sw_on = 0x3fa0, sw_hi = 0x3fa4, sw_t = 0x3fa8, sw_start = 0x3fb0,
sw_n = 0x3fb8, sw_seen = 0x3fbc, sw_x0 = 0x3fc0, sw_y0 = 0x3fc4, sw_z0 = 0x3fc8, sw_py = 0x3fcc,
sw_lv = 0x3fd0, dof_mode = 0x3fd4, mb_on = 0x3fd8, dof_was = 0x3fdc, mb_was = 0x3fe0,
dof_scope = 0x3fe4, mb_amt = 0x3fe8,
cu_stale_n = 0x3fec, mid_min_n = 0x3ff0,
cf_code = 0x8200, lv_speed = 0x9800,
ext_code = 0xC800, glide_code = 0xE000, fz_code = 0xE800, hz_code = 0xEC00,
nb_code = 0xED80,
cleanup_hex = [[33 c0 c6 45 24 00 48 39 85 48 01 00 00 74 07 48 89 85 48 01 00 00
      4c 8b 6c 24 28 48 39 85 70 01 00 00 74 07 48 89 85 70 01 00 00 4c 8b 64 24 30
      48 39 85 20 01 00 00 74 07 48 89 85 20 01 00 00 48 39 85 98 01 00 00 74 07 48 89 85 98 01 00 00
      48 39 85 c0 01 00 00 74 07 48 89 85 c0 01 00 00 48 39 85 e8 01 00 00 74 07 48 89 85 e8 01 00 00
      48 39 85 10 02 00 00 74 07 48 89 85 10 02 00 00 48 39 85 d8 02 00 00 74 07 48 89 85 d8 02 00 00
      48 39 85 88 02 00 00 74 07 48 89 85 88 02 00 00 48 39 85 b0 02 00 00 74 07 48 89 85 b0 02 00 00
      49 8b d7 48 8b cd 48 83 c4 38 41 5f 5d]],
}
local broadcast_defaults = { preset = "legacy", frequency = "balanced",
near_zoom = "standard", far_zoom = "standard", corner_hold = "off",
throwin_cam = "off", corner_cam = "off", throwin_angle = "line",
corner_angle = "touchline", release = "cut", early_cuts = "off",
mix_throw_tv_close = 60, mix_corner_tv_close = 40, mix_throw_line = 50,
mix_throw_behind = 25, mix_corner_goal_line = 40, mix_release_hold = 50,
mix_box_main = 30, mix_box_pitchside = 25, mix_box_behindgoal = 25, box_angle = "main",
mix_closeup_tv_close = 55, mix_closeup_behind_goal = 60, mix_keeper_main = 55, mix_keeper_halfway = 10,
mix_freekick_behind = 8, mix_penalty_behind = 15, mix_goalkick_behind = 35, mix_closeup_second = 50,
mix_kickoff_high = 25, mix_celebration = 70, mix_box_roaming = 50, mix_freekick_deep = 50,
mix_corner_hold = 50, mix_halfway_forward = 50, mix_near_tv_close = 50, mix_far_tv_close = 50,
mix_kick_end_hold = 50,
mix_corner_behind = 25, mix_corner_walkround = 20, mix_corner_box_first = 40, mix_corner_taker = 35,
mix_box_tv_close = 50, mix_far_throw_low = 50, mix_release_follow = 35,
setpiece_framing = "tv_close", corner_box_shot = "off", halfway_cam = "off",
corner_framing = "tight", operator_motion = "subtle", halfway_forward = "on",
halfway_zone = "middle",
faces = "off", ai_wait = "tv", head_follow = "on", penalty_extras = "sometimes",
stats_cut = "on",
own_throwin = "cuts",
closeup_length = "big",
own_freekick = "main", own_goalkick = "cuts", box_zoom_speed = "standard",
corner_zoom_speed = "standard", fk_zoom_speed = "standard",
clean_cuts = "on",
own_corner = "cuts", recorder = "off",
pass_zoom = "early", mix_pass_zoom = 50,
pass_switch = "mixed", mix_pass_switch = 25,
dof = "off", motion_blur = "off", mix_motion_blur = 50, dof_scope = "all",
full_stadium = "on",
replays = "tv", mix_replay_tv = 75,
replay_low = "on",
replay_goal_hold = "tv",
replay_reaction = "tv", reaction_framing = "tv",
celebration_scene = "every",
scene_framing = "tv",
mix_fk_push = 50, mix_corner_push = 50,
own_kickoff = "game",
first_kickoff = "ours",
corner_zoom = "off",
replay_level = "level",
back_cut = "cut", mix_back_ease = 20,
mix_closeup_all = 30 }
local halfway_levels = {
off = { label = "OFF" }, follow = { label = "FOLLOW F" },
rare = { label = "RARE", chance = 30, gap = 12000 },
balanced = { label = "BALANCED", chance = 55, gap = 7000 },
frequent = { label = "FREQUENT", chance = 85, gap = 3000 },
always = { label = "ALWAYS", chance = 100, gap = 2000 },
}
local halfway_next = { off = "follow", follow = "rare", rare = "balanced",
balanced = "frequent", frequent = "always", always = "off" }
local operator_levels = { off = 0, subtle = 1, handheld = 2, mixed = 3 }
local operator_next = { off = "subtle", subtle = "handheld", handheld = "mixed", mixed = "off" }
local halfway_chance = { off = 0, rare = 30, balanced = 55, frequent = 85 }
local framing_labels = { standard = "STANDARD", tight = "TIGHT", tv_close = "TV CLOSE", mixed = "MIXED",
face = "FACE", tv = "TV MIX (MOSTLY TV CLOSE, SOME TIGHT; A FULL FIGURE OR HIS FACE NOW AND THEN)" }
local framing_index = { standard = 0, tight = 1, tv_close = 2, mixed = 3, face = 4 }
local framing_next = { standard = "tight", tight = "tv_close", tv_close = "mixed", mixed = "tv", tv = "standard" }
local throw_angles = { line = { 0, "DOWN THE LINE" }, behind = { 1, "BEHIND THE THROWER" },
handheld = { 2, "HANDHELD, WALKING ROUND HIM" }, mixed = { 3, "MIXED" } }
local throw_angle_next = { line = "behind", behind = "handheld", handheld = "mixed", mixed = "line" }
local corner_angles = { touchline = { 0, "TOUCHLINE SIDE" }, goalline = { 1, "GOAL LINE" }, face = { 3, "HIS FACE (FROM BESIDE THE GOAL)" },
behind = { 4, "BEHIND THE TAKER (HANDHELD, ONCE HE IS AT THE BALL)" }, mixed = { 2, "MIXED" } }
local corner_angle_next = { touchline = "goalline", goalline = "face", face = "behind", behind = "mixed", mixed = "touchline" }
local box_angles = { main = { 0, "MAIN CAMERA" }, pitchside = { 1, "PITCH-SIDE" },
behindgoal = { 2, "BEHIND GOAL" }, netcam = { 3, "NET CAM" }, mixed = { 4, "MIXED" } }
local box_angle_next = { main = "pitchside", pitchside = "behindgoal", behindgoal = "netcam",
netcam = "mixed", mixed = "main" }
local SP2 = {}
SP2.SP_FACE_PCT = 25
SP2.SETTINGS_REV = 20
SP2.now = {}
function SP2.roll(id)
local v = broadcast_defaults[id]
if v == "mixed" then
local list = SP2.O[id].mixes
v = list[math.random(1, #list)]
end
SP2.now[id] = v
return v
end
function SP2.cur(id)
local v = broadcast_defaults[id]
if v ~= "mixed" then return v end
return SP2.now[id] or SP2.roll(id)
end
SP2.sp_framing_next = { standard = "tight", tight = "tv_close", tv_close = "face", face = "mixed", mixed = "tv",
tv = "standard" }
function SP2.native_tight(v) return v == "face" and 2 or framing_index[v] or 0 end
function SP2.sp_face(id)
local v = SP2.fv(id)
return v == "face" or (v == "mixed" and math.random(1, 100) <= SP2.SP_FACE_PCT)
end
SP2.TV_MIX = { open = { { "tv_close", 50 }, { "tight", 35 }, { "standard", 15 } },
throw = { { "tv_close", 45 }, { "tight", 40 }, { "standard", 15 } },
face = { { "tv_close", 40 }, { "tight", 30 }, { "face", 20 }, { "standard", 10 } },
keeper = { { "standard", 45 }, { "tight", 35 }, { "tv_close", 20 } } }
SP2.TV_KIND = { near_zoom = "open", far_zoom = "open", setpiece_framing = "throw", corner_framing = "face",
box_framing = "face", freekick_framing = "face", penalty_framing = "face", goalkick_framing = "keeper" }
SP2.TV_IDS = { "setpiece_framing", "corner_framing", "box_framing", "freekick_framing", "penalty_framing", "goalkick_framing" }
SP2.TV_LABEL = { open = "TV MIX (TV CLOSE MOSTLY, TIGHT, NOW AND THEN STANDARD - PICKED EACH SHOT)",
throw = "TV MIX (TV CLOSE OR TIGHT, NOW AND THEN STANDARD - PICKED EACH STOPPAGE)",
face = "TV MIX (TV CLOSE, TIGHT, HIS FACE NOW AND THEN - PICKED EACH STOPPAGE)",
keeper = "TV MIX (THE FULL FIGURE OR TIGHT MOSTLY, AS TV SHOWS A KEEPER)" }
function SP2.tv_pick(kind)
local t = SP2.TV_MIX[kind] or SP2.TV_MIX.face
local r = math.random(1, 100)
for _, e in ipairs(t) do r = r - e[2]; if r <= 0 then return e[1] end end
return t[#t][1]
end
function SP2.fv(id)
local v = broadcast_defaults[id]
if v ~= "tv" then return v end
local k = "tv:" .. id
if not SP2.now[k] then SP2.now[k] = SP2.tv_pick(SP2.TV_KIND[id]) end
return SP2.now[k]
end
function SP2.tv_reroll()
for _, id in ipairs(SP2.TV_IDS) do SP2.now["tv:" .. id] = nil end
end
function SP2.tv_native(base)
local function w(off, v) memory.write(base + off, memory.pack("u32", v)) end
w(real.sp_tight, framing_index[SP2.fv("setpiece_framing")] or 0)
w(real.sp_corner_tight, SP2.native_tight(SP2.fv("corner_framing")))
w(real.box_tight, SP2.native_tight(SP2.fv("box_framing")))
w(real.sp2_tight, SP2.native_tight(SP2.fv("freekick_framing")))
w(real.pk_tight, SP2.native_tight(SP2.fv("penalty_framing")))
end
SP2.box_motions = { off = { 0, "OFF" }, subtle = { 1, "SUBTLE" }, roaming = { 2, "ROAMING" },
panning = { 4, "PANNING" }, mixed = { 3, "MIXED" } }
SP2.box_motion_next = { off = "subtle", subtle = "roaming", roaming = "panning", panning = "mixed", mixed = "off" }
SP2.gk_angles = { main = { "MAIN CAMERA", { { 16, 100 } } },
behind = { "BESIDE THE POST", { { 17, 100 } } }, keeper = { "KEEPER CLOSE-UP", { { 18, 100 } } },
goal = { "LOW BEHIND THE KEEPER", { { 57, 100 } } },
mixed = { "MIXED", { { 16, 40 }, { 57, 25 }, { 17, 15 }, { 18, 20 } } } }
SP2.gk_angle_next = { main = "behind", behind = "keeper", keeper = "goal", goal = "mixed", mixed = "main" }
function SP2.gk_shots(bd)
local list = {}
for _, e in ipairs(SP2.gk_angles[bd.goalkick_angle][2]) do
if e[1] == 18 and SP2.fv("goalkick_framing") == "face" then list[#list + 1] = { 87, e[2] }
else list[#list + 1] = e end
end
local fans = ({ sometimes = 5, often = 9 })[bd.penalty_extras]
if fans then
local sum = 0
for _, e in ipairs(list) do sum = sum + e[2] end
list[#list + 1] = { 67, math.floor(sum * fans / (100 - fans) + 0.5) }
end
return list
end
function SP2.gk_tight_pick(bd)
local v = SP2.fv("goalkick_framing")
if v == "mixed" then return math.random(1, 100) <= 65 and 0 or 1 end
return SP2.native_tight(v)
end
SP2.fk_angles = {
tv = { "TV SEQUENCE (THE TAKER'S FACE, THE WALL, THE KEEPER, BACK TO THE TAKER)" },
takers = { "THE TAKERS", { { 19, 40 }, { 23, 30 }, { 68, 30 } }, { { 24, 60 }, { 19, 40 } } },
keeper = { "KEEPER & WALL", { { 21, 55 }, { 22, 45 } }, { { 29, 60 }, { 21, 40 } } },
mixed = { "MIXED (THE TAKERS, THE WALL AND THE KEEPER IN TURN)", { { 19, 20 }, { 23, 20 }, { 68, 15 }, { 21, 25 }, { 22, 20 } },
{ { 24, 35 }, { 19, 20 }, { 23, 15 }, { 29, 30 } } } }
SP2.fk_angle_next = { tv = "takers", takers = "keeper", keeper = "mixed", mixed = "tv" }
SP2.fk_orders = { varied = { "VARIED (A DIFFERENT ORDER EACH FREE KICK)" },
taker = { "THE TAKER FIRST (HIS FACE, OR HIM)", { [1] = true, [2] = true, [5] = true, [6] = true, [8] = true,
[10] = true } },
keeper = { "THE WALL OR THE KEEPER FIRST", { [3] = true, [4] = true, [7] = true, [9] = true, [11] = true } } }
SP2.fk_order_next = { varied = "taker", taker = "keeper", keeper = "varied" }
SP2.fk_wides = { corner = "LIKE A CORNER (THE BOX, THE PLAYERS IN IT, THE TAKER - IN THE CORNERS' ORDER)",
same = "LIKE OTHER FREE KICKS" }
SP2.fk_wides.mixed = "MIXED (LIKE A CORNER OR LIKE OTHER FREE KICKS, PICKED EACH TIME)"
SP2.fk_wide_next = { corner = "same", same = "mixed", mixed = "corner" }
SP2.pk_angles = { closeups = { "CLOSE-UPS", { { 23, 35 }, { 64, 25 }, { 21, 20 }, { 65, 20 } } },
post = { "BESIDE THE POST", { { 26, 100 } } },
mixed = { "MIXED", { { 23, 25 }, { 64, 20 }, { 65, 20 }, { 26, 25 } } },
tv = { "TV SEQUENCE (VARIED: KEEPER, BALL, FACE, THE TAKER UNTIL HIS RUN-UP)",
{ { 73, 30 }, { 21, 30 }, { 23, 40 } } } }
SP2.pk_extras = { off = { "OFF", 0, 0 }, sometimes = { "SOMETIMES", 0, 10 }, often = { "OFTEN", 0, 22 } }
SP2.pk_extras_next = { off = "sometimes", sometimes = "often", often = "off" }
SP2.pk_angle_next = { tv = "closeups", closeups = "post", post = "mixed", mixed = "tv" }
SP2.pk_push = { off = { "OFF (A STILL SHOT OF HIM)", 77 },
slow = { "SLOW (FROM HIS CHEST TO HIS HEAD AND SHOULDERS, 14 S)", 70 },
standard = { "STANDARD (FROM HIS CHEST TO HIS FACE, 11 S)", 71 },
close = { "CLOSE (FROM HIS CHEST RIGHT IN TO HIS FACE, 12 S)", 76 },
mixed = { "MIXED (SLOW, STANDARD OR CLOSE, EACH PENALTY)", 0 } }
SP2.pk_push_next = { off = "slow", slow = "standard", standard = "close", close = "mixed", mixed = "off" }
SP2.PK_PUSH_MS = { [70] = 14000, [71] = 11000, [76] = 12000 }
function SP2.pk_taker_view()
local v = (SP2.pk_push[broadcast_defaults.penalty_push] or SP2.pk_push.off)[2]
if v == 0 then v = ({ 70, 71, 76 })[math.random(3)] end
if SP2.sp_face("penalty_framing") then v = v == 77 and 75 or 76 end
return v
end
SP2.pk_templates = {
{ w = 18, "K", "T" }, { w = 13, "B", "K", "T" }, { w = 12, "K", "F", "T" }, { w = 8, "N", "K", "T" },
{ w = 10, "K", "T4", "K" }, { w = 10, "F", "K", "T" }, { w = 7, "T" }, { w = 10, "B", "T" },
{ w = 12, "K", "T4", "K", "T" } }
SP2.pk_builds = { varied = { "VARIED (A DIFFERENT ORDER EACH PENALTY)" },
keeper = { "THE KEEPER FIRST, THEN THE TAKER", { [1] = true, [3] = true, [5] = true, [9] = true } },
taker = { "THE TAKER FIRST (THE BALL AT HIS FEET, HIS FACE OR HIM)", { [2] = true, [6] = true, [7] = true, [8] = true } },
simple = { "SIMPLE (THE KEEPER, THEN THE TAKER UNTIL HIS RUN-UP)", { [1] = true } } }
SP2.pk_build_next = { varied = "keeper", keeper = "taker", taker = "simple", simple = "varied" }
SP2.pk_holds = { standard = { "STANDARD (ABOUT 4 S, AS THE OTHER SHOTS)" }, long = { "LONGER (6-8 S)" },
runup = { "HELD UNTIL HIS RUN-UP" }, mixed = { "MIXED (ANY OF THE THREE, EACH PENALTY)" } }
SP2.pk_hold_next = { standard = "long", long = "runup", runup = "mixed", mixed = "standard" }
SP2.pk_cuts ={ runup = "AT THE RUN-UP (AS TV)", timed = "BEFORE THE RUN-UP (1-5 S BEFORE THE KICK)",
yours = "AT THE RUN-UP; YOUR OWN SOONER (4 S IN)", mixed = "MIXED (ANY OF THE THREE, EACH PENALTY)" }
SP2.pk_cut_next = { runup = "timed", timed = "yours", yours = "mixed", mixed = "runup" }
SP2.pk_kick_next = { main = "behind", behind = "mixed", mixed = "main" }
SP2.pk_afters = { tv = "TV (CLOSE-UPS AFTER IT: THE SCORER, THE KEEPER)",
stay = "STAY ON YOUR MATCH CAMERA (NO CUTS AFTER HE SHOOTS)", mixed = "MIXED (EITHER, EACH PENALTY)" }
SP2.pk_after_next = { tv = "stay", stay = "mixed", mixed = "tv" }
SP2.own_next = { cuts = "main", main = "mixed", mixed = "cuts" }
SP2.kick_modes = { main = { "MAIN CAMERA", 0 }, behind = { "BEHIND THE BALL", 100 }, mixed = { "MIXED", 50 } }
SP2.kick_next = { main = "behind", behind = "mixed", mixed = "main" }
SP2.cu_moments = { shots = { 0, "SHOTS & SAVES" }, shots_fouls = { 1, "SHOTS, SAVES & FOULS" },
all = { 2, "EVERY STOPPAGE" }, mixed = { 3, "MIXED" } }
SP2.cu_moment_next = { shots = "shots_fouls", shots_fouls = "all", all = "mixed", mixed = "shots" }
SP2.cu_angles = { pitchside = { 0, "PITCH-SIDE" }, high = { 1, "HIGH" }, mixed = { 2, "MIXED" } }
SP2.cu_angle_next = { pitchside = "high", high = "mixed", mixed = "pitchside" }
SP2.celebrations = { off = { 0, "SCORER + KEEPER" }, broadcast = { 1, "BROADCAST SEQUENCE (TNT)" },
sky = { 3, "BROADCAST SEQUENCE (SKY)" }, mixed = { 2, "MIXED" } }
SP2.celebration_next = { off = "broadcast", broadcast = "sky", sky = "mixed", mixed = "off" }
SP2.cel_framings = { tv = "TV MIX (TV CLOSE, TIGHT AND HIS FACE)", standard = "STANDARD (FULL FIGURE)",
tight = "TIGHT (WAIST UP)", tv_close = "TV CLOSE (HEAD AND SHOULDERS)", face = "FACE (HIS FACE FILLING THE PICTURE)",
mixed = "MIXED (FULL FIGURE, TIGHT, TV CLOSE AND HIS FACE)" }
SP2.cel_framing_next = { tv = "standard", standard = "tight", tight = "tv_close", tv_close = "face", face = "mixed",
mixed = "tv" }
SP2.keeper_angles = { main = { 0, "MAIN CAMERA (SKY: ON HIM UNTIL HE PLAYS IT)" }, halfway = { 1, "HALFWAY CAMERA" },
farend = { 2, "FAR END" }, mixed = { 3, "MIXED" },
broadcast = { 0, "BROADCAST (TNT): HIGH CAMERA, BACK BEFORE HE PLAYS IT" } }
SP2.keeper_angle_next = { main = "halfway", halfway = "farend", farend = "mixed", mixed = "broadcast",
broadcast = "main" }
SP2.timings = { instant = { "INSTANT" }, quick = { "STRAIGHT AWAY" }, later = { "AFTER A MOMENT" },
run = { "AFTER THE RUN" }, mixed = { "MIXED" } }
SP2.timing_next = { instant = "quick", quick = "later", later = "run", run = "mixed", mixed = "instant" }
SP2.seconds = { on = { "ON" }, off = { "OFF" }, mixed = { "MIXED" } }
SP2.second_next = { off = "on", on = "mixed", mixed = "off" }
SP2.kickoffs = { one = { "ONE SHOT EACH: THE SCORER, THE PLAYERS OF THE MATCH" },
mixed = { "MIXED: ONE SHOT EACH, THE SCORER SOMETIMES A SECOND FROM HIGH" },
mixed_all = { "MIXED: ONE SHOT EACH, EVERY PLAYER SOMETIMES A SECOND FROM HIGH" },
taker = { "SKY: THE TAKER FROM HIGH UNTIL THE KICK (AFTER A GOAL, THE SCORER FIRST)" },
tnt = { "TNT: THE PLAYERS AT EYE LEVEL FROM THE TOUCHLINE (AFTER A GOAL, THE SCORER FIRST), THEN THE WIDE" },
off = { "OFF" } }
SP2.kickoff_next = { one = "mixed", mixed = "mixed_all", mixed_all = "taker", taker = "tnt", tnt = "off", off = "one" }
SP2.corner_orders = { box = { 0, "BOX FIRST, THEN THE TAKER" }, taker = { 1, "TAKER FIRST, THEN THE BOX" },
taker_box_taker = { 4, "THE TAKER, THE BOX, BACK TO HIS FACE" }, box_taker_box = { 5, "THE BOX, THE TAKER, BACK TO THE BOX" },
mixed = { 3, "MIXED" } }
SP2.corner_order_next = { box = "taker", taker = "taker_box_taker", taker_box_taker = "box_taker_box",
box_taker_box = "mixed", mixed = "box" }
SP2.far_throws = { main = { 5, "MAIN CAMERA" }, low = { 31, "LOW ACROSS THE PITCH" }, mixed = { 0, "MIXED" } }
SP2.far_throw_next = { main = "low", low = "mixed", mixed = "main" }
SP2.ai_waits = {
game = { "GAME TIMING", {} },
short = { "SHORT", { [1] = { 0.5, 1.0 }, [2] = { 0.0, 0.3 }, [3] = { 0.5, 1.5 }, [4] = { 2.0, 4.0 },
[5] = { 2.0, 4.0 }, [6] = { 1.0, 2.0 }, [7] = { 0.5, 1.0 } } },
tv = { "TV", { [1] = { 1.0, 2.0 }, [2] = { 0.0, 0.6 }, [3] = { 1.5, 3.0 }, [4] = { 5.0, 8.0 },
[5] = { 4.0, 8.0 }, [6] = { 3.5, 5.0 }, [7] = { 1.5, 3.0 } } },
long = { "LONG", { [1] = { 2.0, 3.0 }, [2] = { 2.0, 4.0 }, [3] = { 3.0, 5.0 }, [4] = { 9.0, 14.0 },
[5] = { 8.0, 13.0 }, [6] = { 4.0, 6.0 }, [7] = { 3.0, 5.0 } } } }
SP2.ai_waits.mixed = { "MIXED", {} }
SP2.ai_wait_next = { game = "short", short = "tv", tv = "long", long = "mixed", mixed = "game" }
SP2.onoff2_next = { on = "off", off = "on" }
SP2.kind_names = { "kick-off", "throw-in", "goal kick", "corner", "free kick", "penalty", "shoot-out penalty" }
SP2.kick_ends = { cut = { "CUT STRAIGHT BACK" }, hold = { "STAY A MOMENT LONGER" }, mixed = { "MIXED" } }
SP2.kick_end_next = { cut = "hold", hold = "mixed", mixed = "cut" }
SP2.onoff_next = { on = "off", off = "mixed", mixed = "on" }
function SP2.onoff_label(v, w)
return v == "mixed" and string.format("MIXED (%d%% on)", w) or v:upper()
end
SP2.zones = { middle = { "MIDDLE THIRD", 20.0, 27.0, 0 }, wide = { "WIDE", 32.0, 38.0, 0 },
touchline = { "WHOLE TOUCHLINE", 44.0, 50.0, 1 },
mixed = { "MIXED", 20.0, 27.0, 0 } }
SP2.zone_next = { middle = "wide", wide = "touchline", touchline = "mixed", mixed = "middle" }
SP2.WALK_MIN_X = 30.0
SP2.MID_CARRY_MS = 800
SP2.MID_PASS_MS = 900
local release_modes = { cut = { 0, "CUT" }, hold = { 1, "BRIEF HOLD" }, mixed = { 2, "MIXED" },
follow = { 0, "FOLLOW PLAY" } }
local release_next = { cut = "hold", hold = "follow", follow = "mixed", mixed = "cut" }
local early_modes = { off = { 0, "THE GAME'S TIMING" }, on = { 100, "EARLY" }, mixed = { 50, "MIXED" } }
local early_next = { off = "on", on = "mixed", mixed = "off" }
local setpiece_chances = {
off = { label = "OFF", chance = 0 },
sometimes = { label = "SOMETIMES (35%)", chance = 35 },
often = { label = "OFTEN (70%)", chance = 70 },
always = { label = "ALWAYS", chance = 100 },
}
local setpiece_next = { off = "sometimes", sometimes = "often", often = "always", always = "off" }
local frequencies = {
off = { label = "OFF", gap = 0, divisor = 1 },
rare = { label = "RARE", gap = 12000, divisor = 3 },
balanced = { label = "BALANCED", gap = 7000, divisor = 2 },
frequent = { label = "FREQUENT", gap = 3000, divisor = 1 },
}
local BROADCAST_INI = "modules\\" .. m.file .. " - Options.ini"
local BROADCAST_INI_OLD = "modules\\AutoBroadcastCuts-Broadcast.ini"
local QUICK_KEYS = { "frequency", "near_zoom", "far_zoom", "corner_hold", "throwin_cam",
"corner_cam", "corner_box_shot", "throwin_angle", "corner_angle", "box_angle",
"setpiece_framing", "corner_framing", "release", "operator_motion", "early_cuts",
"halfway_cam", "halfway_forward", "halfway_zone",
"box_motion", "goalkick_cam", "goalkick_angle", "goalkick_kick", "freekick_cam",
"freekick_angle", "freekick_kick", "freekick_deep", "penalty_cam", "penalty_angle",
"penalty_kick", "goalkick_framing", "freekick_framing", "penalty_framing",
"closeup_cam", "closeup_moments", "closeup_angle", "closeup_framing", "closeup_second",
"celebration_cam", "keeper_cam", "keeper_angle", "closeup_timing", "kickoff_cam", "kick_end",
"corner_order", "box_framing", "box_closeup", "far_throw", "penalty_extras", "fk_zoom",
"penalty_push", "penalty_cut", "penalty_build", "penalty_hold", "penalty_after", "fk_order", "fk_wide",
"celebration_framing", "fk_push", "corner_push",
"replay_style", "box_zoom", "celebration_timing", "kickoff_framing",
"corner_zoom", "corner_zoom_speed", "fk_zoom_speed", "box_zoom_speed", "pass_zoom", "pass_switch",
"closeup_length", "back_cut", "scene_framing", "celebration_scene", "replays",
"replay_low", "stats_cut" }
local quick_setups = {
live = { "LIVE TV - BUSY (cuts and close-ups as often as a big live match)", { frequency = "frequent", near_zoom = "standard",
far_zoom = "standard", corner_hold = "on", throwin_cam = "sometimes", corner_cam = "always",
corner_box_shot = "often", throwin_angle = "mixed", corner_angle = "mixed", box_angle = "mixed",
setpiece_framing = "tv", corner_framing = "standard", release = "mixed",
operator_motion = "subtle", early_cuts = "mixed", halfway_cam = "balanced",
halfway_forward = "mixed", halfway_zone = "touchline",
box_motion = "mixed", goalkick_cam = "sometimes", goalkick_angle = "mixed",
goalkick_kick = "main", freekick_cam = "always", freekick_angle = "tv",
freekick_kick = "main", freekick_deep = "on", penalty_cam = "always",
penalty_angle = "tv", penalty_kick = "main", goalkick_framing = "standard", freekick_framing = "tv", penalty_framing = "tv",
closeup_cam = "always", closeup_moments = "mixed", closeup_angle = "mixed",
closeup_framing = "tv", closeup_second = "on",
celebration_cam = "broadcast", keeper_cam = "sometimes", keeper_angle = "mixed",
closeup_timing = "quick", kickoff_cam = "one", kick_end = "cut",
corner_order = "mixed", box_framing = "mixed", box_closeup = "sometimes", far_throw = "low", penalty_extras = "often", fk_zoom = "standard",
penalty_push = "mixed", penalty_cut = "runup",
penalty_build = "varied", penalty_hold = "long", penalty_after = "tv",
fk_order = "varied", fk_wide = "corner",
celebration_framing = "tv", fk_push = "mixed", corner_push = "mixed",
replay_style = "broadcast", box_zoom = "mixed", celebration_timing = "tv", kickoff_framing = "same",
corner_zoom = "gentle", corner_zoom_speed = "standard", fk_zoom_speed = "standard", box_zoom_speed = "standard", pass_zoom = "cut", pass_switch = "mixed", closeup_length = "big", back_cut = "cut", scene_framing = "tv", celebration_scene = "every", replays = "tv", replay_low = "on", stats_cut = "on" } },
broadcast = { "LIVE TV - CALM (a quieter match: fewer cuts and close-ups)", { frequency = "balanced", near_zoom = "standard",
far_zoom = "standard", corner_hold = "on", throwin_cam = "sometimes", corner_cam = "always",
corner_box_shot = "often", throwin_angle = "mixed", corner_angle = "mixed", box_angle = "mixed",
setpiece_framing = "tv", corner_framing = "mixed", release = "mixed",
operator_motion = "subtle", early_cuts = "mixed", halfway_cam = "rare",
halfway_forward = "off", halfway_zone = "middle",
box_motion = "subtle", goalkick_cam = "sometimes", goalkick_angle = "mixed",
goalkick_kick = "main", freekick_cam = "always", freekick_angle = "tv",
freekick_kick = "main", freekick_deep = "off", penalty_cam = "always",
penalty_angle = "tv", penalty_kick = "main", goalkick_framing = "standard", freekick_framing = "tv", penalty_framing = "mixed",
closeup_cam = "always", closeup_moments = "mixed", closeup_angle = "mixed",
closeup_framing = "tv", closeup_second = "on",
celebration_cam = "broadcast", keeper_cam = "sometimes", keeper_angle = "broadcast",
closeup_timing = "quick", kickoff_cam = "one", kick_end = "mixed",
corner_order = "mixed", box_framing = "mixed", box_closeup = "sometimes", far_throw = "low", penalty_extras = "sometimes", fk_zoom = "standard",
penalty_push = "mixed", penalty_cut = "runup",
penalty_build = "varied", penalty_hold = "long", penalty_after = "tv",
fk_order = "varied", fk_wide = "corner",
celebration_framing = "tv", fk_push = "mixed", corner_push = "mixed",
replay_style = "broadcast", box_zoom = "standard", celebration_timing = "mixed", kickoff_framing = "same",
corner_zoom = "standard", corner_zoom_speed = "standard", fk_zoom_speed = "standard", box_zoom_speed = "standard", pass_zoom = "cut", pass_switch = "mixed", closeup_length = "big", back_cut = "cut", scene_framing = "tv", celebration_scene = "every", replays = "tv", replay_low = "on", stats_cut = "on" } },
full = { "FULL COVERAGE (live TV, every camera used more)", { frequency = "frequent", near_zoom = "standard", far_zoom = "tv_close",
corner_hold = "on", throwin_cam = "often", corner_cam = "always", corner_box_shot = "always",
throwin_angle = "mixed", corner_angle = "mixed", box_angle = "mixed",
setpiece_framing = "mixed", corner_framing = "mixed", release = "mixed",
operator_motion = "subtle", early_cuts = "on", halfway_cam = "balanced",
halfway_forward = "off", halfway_zone = "middle",
box_motion = "roaming", goalkick_cam = "often", goalkick_angle = "mixed",
goalkick_kick = "main", freekick_cam = "always", freekick_angle = "tv",
freekick_kick = "mixed", freekick_deep = "on", penalty_cam = "always",
penalty_angle = "mixed", penalty_kick = "mixed", goalkick_framing = "mixed", freekick_framing = "mixed", penalty_framing = "mixed",
closeup_cam = "always", closeup_moments = "all", closeup_angle = "mixed",
closeup_framing = "mixed", closeup_second = "on",
celebration_cam = "broadcast", keeper_cam = "often", keeper_angle = "mixed",
closeup_timing = "mixed", kickoff_cam = "one", kick_end = "mixed",
corner_order = "mixed", box_framing = "mixed", box_closeup = "often", far_throw = "mixed", penalty_extras = "sometimes", fk_zoom = "standard",
penalty_push = "mixed", penalty_cut = "runup",
penalty_build = "varied", penalty_hold = "long", penalty_after = "tv",
fk_order = "varied", fk_wide = "corner",
celebration_framing = "tv", fk_push = "mixed", corner_push = "mixed",
replay_style = "mixed", box_zoom = "big", celebration_timing = "mixed", kickoff_framing = "same",
corner_zoom = "standard", corner_zoom_speed = "standard", fk_zoom_speed = "standard", box_zoom_speed = "standard", pass_zoom = "cut", pass_switch = "mixed", closeup_length = "big", back_cut = "cut", scene_framing = "mixed", celebration_scene = "every", replays = "tv", replay_low = "on", stats_cut = "on" } },
classic = { "CLASSIC (few cuts, wider shots)", { frequency = "rare", near_zoom = "standard",
far_zoom = "standard", corner_hold = "off", throwin_cam = "off", corner_cam = "sometimes",
corner_box_shot = "off", throwin_angle = "line", corner_angle = "touchline", box_angle = "main",
setpiece_framing = "tight", corner_framing = "tight", release = "cut",
operator_motion = "subtle", early_cuts = "off", halfway_cam = "off",
halfway_forward = "on", halfway_zone = "middle",
box_motion = "off", goalkick_cam = "off", goalkick_angle = "main",
goalkick_kick = "main", freekick_cam = "sometimes", freekick_angle = "takers",
freekick_kick = "main", freekick_deep = "off", penalty_cam = "often",
penalty_angle = "closeups", penalty_kick = "main", goalkick_framing = "standard", freekick_framing = "tight", penalty_framing = "tight",
closeup_cam = "sometimes", closeup_moments = "shots", closeup_angle = "pitchside",
closeup_framing = "tight", closeup_second = "off",
celebration_cam = "off", keeper_cam = "off", keeper_angle = "main",
closeup_timing = "quick", kickoff_cam = "off", kick_end = "cut",
corner_order = "box", box_framing = "standard", box_closeup = "off", far_throw = "main", penalty_extras = "sometimes", fk_zoom = "gentle",
penalty_push = "off", penalty_cut = "runup",
penalty_build = "varied", penalty_hold = "standard", penalty_after = "tv",
fk_order = "varied", fk_wide = "same",
celebration_framing = "tight", fk_push = "off", corner_push = "off",
replay_style = "broadcast", box_zoom = "off", celebration_timing = "two", kickoff_framing = "same",
corner_zoom = "off", corner_zoom_speed = "standard", fk_zoom_speed = "slow", box_zoom_speed = "slow", pass_zoom = "cut", pass_switch = "cut", closeup_length = "normal", back_cut = "cut", scene_framing = "standard", celebration_scene = "celebrations", replays = "tv", replay_low = "fewer", stats_cut = "off" } },
sky = { "SKY SPORTS (Premier League, Carabao Cup)", { frequency = "frequent", near_zoom = "standard",
far_zoom = "standard", corner_hold = "on", throwin_cam = "sometimes", corner_cam = "always",
corner_box_shot = "often", throwin_angle = "behind", corner_angle = "behind", box_angle = "mixed",
setpiece_framing = "tv", corner_framing = "standard", release = "mixed",
operator_motion = "subtle", early_cuts = "mixed", halfway_cam = "balanced",
halfway_forward = "mixed", halfway_zone = "touchline",
box_motion = "panning", goalkick_cam = "sometimes", goalkick_angle = "main",
goalkick_kick = "main", freekick_cam = "always", freekick_angle = "tv",
freekick_kick = "main", freekick_deep = "on", penalty_cam = "always",
penalty_angle = "tv", penalty_kick = "main", goalkick_framing = "standard", freekick_framing = "tv", penalty_framing = "mixed",
closeup_cam = "always", closeup_moments = "mixed", closeup_angle = "mixed",
closeup_framing = "tv", closeup_second = "on",
celebration_cam = "sky", keeper_cam = "sometimes", keeper_angle = "main",
closeup_timing = "quick", kickoff_cam = "taker", kick_end = "cut",
corner_order = "mixed", box_framing = "tight", box_closeup = "often", far_throw = "low", penalty_extras = "often", fk_zoom = "standard",
penalty_push = "mixed", penalty_cut = "runup",
penalty_build = "varied", penalty_hold = "long", penalty_after = "tv",
fk_order = "varied", fk_wide = "corner",
celebration_framing = "tv", fk_push = "off", corner_push = "off",
replay_style = "sky", box_zoom = "mixed", celebration_timing = "tv", kickoff_framing = "same",
corner_zoom = "gentle", corner_zoom_speed = "standard", fk_zoom_speed = "standard", box_zoom_speed = "standard", pass_zoom = "cut", pass_switch = "mixed", closeup_length = "big", back_cut = "cut", scene_framing = "tv", celebration_scene = "every", replays = "tv", replay_low = "on", stats_cut = "on" } },
tnt = { "TNT SPORTS (Premier League, FA Cup)", { frequency = "balanced", near_zoom = "standard",
far_zoom = "off", corner_hold = "on", throwin_cam = "sometimes", corner_cam = "always",
corner_box_shot = "always", throwin_angle = "mixed", corner_angle = "mixed", box_angle = "mixed",
setpiece_framing = "tv", corner_framing = "standard", release = "mixed",
operator_motion = "subtle", early_cuts = "mixed", halfway_cam = "rare",
halfway_forward = "mixed", halfway_zone = "touchline",
box_motion = "mixed", goalkick_cam = "sometimes", goalkick_angle = "behind",
goalkick_kick = "main", freekick_cam = "always", freekick_angle = "tv",
freekick_kick = "main", freekick_deep = "mixed", penalty_cam = "always",
penalty_angle = "tv", penalty_kick = "main", goalkick_framing = "standard", freekick_framing = "standard", penalty_framing = "mixed",
closeup_cam = "always", closeup_moments = "mixed", closeup_angle = "mixed",
closeup_framing = "tv", closeup_second = "on",
celebration_cam = "broadcast", keeper_cam = "often", keeper_angle = "mixed",
closeup_timing = "quick", kickoff_cam = "tnt", kick_end = "cut",
corner_order = "taker", box_framing = "standard", box_closeup = "sometimes", far_throw = "low", penalty_extras = "sometimes", fk_zoom = "quick",
penalty_push = "mixed", penalty_cut = "runup",
penalty_build = "varied", penalty_hold = "long", penalty_after = "tv",
fk_order = "varied", fk_wide = "corner",
celebration_framing = "tv", fk_push = "mixed", corner_push = "mixed",
replay_style = "tnt", box_zoom = "mixed", celebration_timing = "one", kickoff_framing = "same",
corner_zoom = "gentle", corner_zoom_speed = "standard", fk_zoom_speed = "standard", box_zoom_speed = "standard", pass_zoom = "cut", pass_switch = "cut", closeup_length = "big", back_cut = "cut", scene_framing = "tv", celebration_scene = "every", replays = "tv", replay_low = "on", stats_cut = "on" } },
}
for _, n in ipairs({ { "uefa", "UEFA (Champions League, Europa League)", "sometimes", "mixed" },
{ "worldcup", "WORLD CUP (FIFA)", "often", "tv_close" } }) do
local t = {}
for _, k in ipairs(QUICK_KEYS) do t[k] = quick_setups.live[2][k] end
t.penalty_kick = "behind"; t.penalty_angle = "closeups"; t.penalty_extras = n[3]
t.goalkick_framing, t.freekick_framing, t.penalty_framing = n[4], n[4], n[4]
t.fk_zoom = "gentle"
t.replay_style = "uefa"
if n[1] == "uefa" then
t.frequency = "balanced"; t.throwin_cam = "often"; t.closeup_angle = "pitchside"
t.far_zoom = "off"; t.halfway_forward = "off"; t.halfway_zone = "wide"; t.corner_angle = "behind"
t.corner_framing = "tv"; t.goalkick_angle = "keeper"; t.goalkick_framing = "standard"; t.freekick_deep = "off"
t.box_closeup = "often"; t.corner_push = "off"; t.box_zoom = "big"; t.corner_zoom = "standard"
t.closeup_length = "normal"
else
t.goalkick_framing = "standard"
end
quick_setups[n[1]] = { n[2], t }
end
quick_setups.easy = { "EASY VIEW (fewer, calmer cuts: the easiest to play with)", { frequency = "rare", near_zoom = "standard",
far_zoom = "standard", corner_hold = "off", throwin_cam = "sometimes", corner_cam = "often",
corner_box_shot = "sometimes", throwin_angle = "line", corner_angle = "touchline", box_angle = "main",
setpiece_framing = "tight", corner_framing = "tight", release = "cut",
operator_motion = "subtle", early_cuts = "off", halfway_cam = "rare",
halfway_forward = "on", halfway_zone = "middle",
box_motion = "subtle", goalkick_cam = "sometimes", goalkick_angle = "main",
goalkick_kick = "main", freekick_cam = "often", freekick_angle = "tv",
freekick_kick = "main", freekick_deep = "off", penalty_cam = "always",
penalty_angle = "tv", penalty_kick = "main", goalkick_framing = "standard", freekick_framing = "tight", penalty_framing = "tight",
closeup_cam = "often", closeup_moments = "shots_fouls", closeup_angle = "mixed",
closeup_framing = "tight", closeup_second = "off",
celebration_cam = "sky", keeper_cam = "sometimes", keeper_angle = "main",
closeup_timing = "later", kickoff_cam = "one", kick_end = "cut",
corner_order = "taker", box_framing = "standard", box_closeup = "off", far_throw = "main", penalty_extras = "sometimes", fk_zoom = "gentle",
penalty_push = "slow", penalty_cut = "runup",
penalty_build = "simple", penalty_hold = "standard", penalty_after = "tv",
fk_order = "taker", fk_wide = "same",
celebration_framing = "tight", fk_push = "off", corner_push = "off",
replay_style = "broadcast", box_zoom = "gentle", celebration_timing = "two", kickoff_framing = "same",
corner_zoom = "gentle", corner_zoom_speed = "slow", fk_zoom_speed = "slow", box_zoom_speed = "slow", pass_zoom = "zoom", pass_switch = "cut", closeup_length = "normal", back_cut = "ease", scene_framing = "tv", celebration_scene = "celebrations", replays = "tv", replay_low = "fewer", stats_cut = "on" } }
quick_setups.all = { "EVERYTHING ON (every feature, mixed)", { frequency = "frequent", near_zoom = "mixed",
far_zoom = "mixed", corner_hold = "mixed", throwin_cam = "always", corner_cam = "always",
corner_box_shot = "always", throwin_angle = "mixed", corner_angle = "mixed", box_angle = "mixed",
setpiece_framing = "mixed", corner_framing = "mixed", release = "mixed",
operator_motion = "mixed", early_cuts = "mixed", halfway_cam = "frequent",
halfway_forward = "mixed", halfway_zone = "mixed",
box_motion = "mixed", goalkick_cam = "always", goalkick_angle = "mixed",
goalkick_kick = "mixed", freekick_cam = "always", freekick_angle = "mixed",
freekick_kick = "mixed", freekick_deep = "mixed", penalty_cam = "always",
penalty_angle = "mixed", penalty_kick = "mixed", goalkick_framing = "mixed", freekick_framing = "mixed", penalty_framing = "mixed",
closeup_cam = "always", closeup_moments = "all", closeup_angle = "mixed",
closeup_framing = "mixed", closeup_second = "mixed",
celebration_cam = "mixed", keeper_cam = "always", keeper_angle = "mixed",
closeup_timing = "mixed", kickoff_cam = "mixed_all", kick_end = "mixed",
corner_order = "mixed", box_framing = "mixed", box_closeup = "always", far_throw = "mixed", penalty_extras = "often", fk_zoom = "mixed",
penalty_push = "mixed", penalty_cut = "runup",
penalty_build = "varied", penalty_hold = "mixed", penalty_after = "tv",
fk_order = "varied", fk_wide = "mixed",
celebration_framing = "tv", fk_push = "mixed", corner_push = "mixed",
replay_style = "mixed", box_zoom = "mixed", celebration_timing = "mixed", kickoff_framing = "mixed",
corner_zoom = "mixed", corner_zoom_speed = "standard", fk_zoom_speed = "standard", box_zoom_speed = "standard", pass_zoom = "mixed", pass_switch = "mixed", closeup_length = "mixed", back_cut = "mixed", scene_framing = "mixed", celebration_scene = "every", replays = "tv", replay_low = "on", stats_cut = "on" } }
local quick_order = { "live", "broadcast", "full", "classic", "easy", "sky", "tnt", "uefa", "worldcup", "all", "custom" }
local my_settings = {}
for _, k in ipairs(QUICK_KEYS) do broadcast_defaults[k] = quick_setups.live[2][k] end
local function have_my_settings()
for _, k in ipairs(QUICK_KEYS) do
if my_settings[k] ~= nil then return true end
end
return false
end
broadcast_defaults.quick = "live"
broadcast_defaults.quick_base = "live"
local function detect_quick_setup()
for _, name in ipairs(quick_order) do
local same = name ~= "custom"
if not same then break end
for _, k in ipairs(QUICK_KEYS) do
if broadcast_defaults[k] ~= quick_setups[name][2][k] then same = false; break end
end
if same then return name end
end
return "custom"
end
local function quick_signature()
local t = {}
for i, k in ipairs(QUICK_KEYS) do t[i] = tostring(broadcast_defaults[k]) end
return table.concat(t, ",")
end
local function next_quick_setup()
local cur = broadcast_defaults.quick or "custom"
local base = broadcast_defaults.quick_base or cur
if cur == "custom" and base == "custom" and not SP2.st_active then
for _, k in ipairs(QUICK_KEYS) do my_settings[k] = broadcast_defaults[k] end
end
if cur == "custom" and quick_setups[base] then cur = base end
local nxt = "live"
for i, name in ipairs(quick_order) do
if name == cur then nxt = quick_order[i % #quick_order + 1] end
end
if nxt == "custom" and not have_my_settings() then nxt = "live" end
local values = nxt == "custom" and my_settings or quick_setups[nxt][2]
for _, k in ipairs(QUICK_KEYS) do
if values[k] ~= nil then broadcast_defaults[k] = values[k] end
end
broadcast_defaults.quick = nxt
broadcast_defaults.quick_base = nxt
return nxt
end
function SP2.quick_after_edit()
local bd = broadcast_defaults
bd.quick = detect_quick_setup()
if bd.quick ~= "custom" then bd.quick_base = bd.quick
elseif not (quick_setups[bd.quick_base or ""] and have_my_settings()) then bd.quick_base = "custom" end
end
local function load_broadcast_options(ctx)
local f = io.open(ctx.sider_dir .. "\\" .. BROADCAST_INI, "rt") or
io.open(ctx.sider_dir .. "\\" .. BROADCAST_INI_OLD, "rt")
if not f then return end
local file_version, file_quick, file_rev, file_base
local old2, seen = {}, {}
local section
for line in f:lines() do
local k, v = line:match("^%s*([%w_]+)%s*=%s*([^;%s#]+)")
local sk = line:match("^%s*%[stadium (.-)%]%s*$")
file_version = file_version or line:match("^# Auto Broadcast Cuts (%S+): Real Broadcast settings") or
line:match("^# Jeremiah Osoba's Realistic TV Broadcast Package (%S+): settings")
file_rev = file_rev or tonumber(line:match("^# %(settings revision (%d+)%)") or "")
if sk then
section = SP2.st_get(sk)
elseif section then
if k then SP2.st_read(section, k, v:lower()) end
elseif k then
v = v:lower()
local T = broadcast_defaults
if k:sub(1, 3) == "my_" then T = my_settings; k = k:sub(4) end
local o = SP2.O_file[k]
if k == "quick_setup" and T == broadcast_defaults then
file_quick = v
elseif k == "developer_menu" and T == broadcast_defaults then
SP2.dev_menu = v == "on"
elseif k == "quick_base" and T == broadcast_defaults then
file_base = v
elseif k == "preset" then
if T == broadcast_defaults and (v == "pes2019" or v == "legacy" or v == "real") then
T.preset = v == "real" and "real" or "legacy"
end
elseif k:sub(1, 4) == "mix_" then
if T == broadcast_defaults and T[k] and tonumber(v) then
T[k] = math.max(0, math.min(100, math.floor(tonumber(v))))
end
elseif k == "setpiece2_framing" then
if framing_next[v] then old2[T == my_settings and 2 or 1] = v end
elseif o and (T == broadcast_defaults or not o.game) then
v = o.old and o.old[v] or v
if o.nxt[v] then T[o.id] = v; seen[(T == my_settings and "m" or "b") .. o.id] = true end
end
end
end
f:close()
for i, T in ipairs({ broadcast_defaults, my_settings }) do
for _, id in ipairs({ "goalkick_framing", "freekick_framing", "penalty_framing" }) do
if old2[i] and not seen[(i == 2 and "m" or "b") .. id] then T[id] = old2[i] end
end
end
if have_my_settings() then
for _, k in ipairs({ "replay_low", "stats_cut" }) do
if my_settings[k] == nil then my_settings[k] = broadcast_defaults[k] end
end
end
local own_new = {}
if (file_rev or 0) < 19 then
for _, k in ipairs({ "replay_low", "stats_cut" }) do
if seen["b" .. k] and broadcast_defaults[k] ~= "on" then own_new[#own_new + 1] = { k, broadcast_defaults[k] } end
end
end
if (file_version ~= VERSION or (file_rev or 0) < SP2.SETTINGS_REV) and file_quick and quick_setups[file_quick] then
for _, k in ipairs(QUICK_KEYS) do broadcast_defaults[k] = quick_setups[file_quick][2][k] end
end
for _, e in ipairs(own_new) do broadcast_defaults[e[1]] = e[2] end
if (file_rev or 0) < 18 and broadcast_defaults.mix_closeup_all == 50 then broadcast_defaults.mix_closeup_all = 30 end
broadcast_defaults.quick = detect_quick_setup()
local q = broadcast_defaults.quick
broadcast_defaults.quick_base = q ~= "custom" and q or
((file_base and quick_setups[file_base] and have_my_settings()) and file_base or "custom")
SP2.st_common_from_bd()
end
local function save_broadcast_options(ctx)
SP2.st_sync()
local f, err = io.open(ctx.sider_dir .. "\\" .. BROADCAST_INI, "wt")
if not f then
log(m.tag .. "settings not saved: " .. tostring(err))
return false
end
f:write(SP2.file_text())
f:close()
return true
end
SP2.PK_FIRST = { [23] = true, [64] = true, [21] = true, [70] = true, [71] = true, [72] = true, [73] = true,
[75] = true, [76] = true, [77] = true }
SP2.PK_NEVER = 600000
function SP2.pk_kick(shootout)
local bd = broadcast_defaults
local k = bd.penalty_kick
local behind = k == "mixed" and bd.mix_penalty_behind or (k == "behind" and 100 or 0)
local ready = shootout and 6500 or 4000
if SP2.cur("penalty_cut") ~= "timed" then ready = SP2.PK_NEVER end
if k == "angled" then return 74, 27, 0, ready end
return 28, 27, behind, ready
end
function SP2.pk_table(shootout, first)
local bd = broadcast_defaults
local taker = SP2.pk_taker_view()
local list = {}
for _, e in ipairs((SP2.pk_angles[bd.penalty_angle] or SP2.pk_angles.closeups)[2]) do
local v = e[1] == 23 and taker or e[1]
if not first or SP2.PK_FIRST[v] then list[#list + 1] = { v, e[2] } end
end
if first and #list == 0 then return nil end
local x = SP2.pk_extras[bd.penalty_extras] or SP2.pk_extras.off
if not first and x[3] > 0 and #list < 6 then list[#list + 1] = { 67, x[3] } end
return SP2.seq_table(list, SP2.pk_kick(shootout))
end
SP2.PK_KEEPERS = { { 73, 40 }, { 21, 30 }, { 65, 30 } }
function SP2.pk_keeper(not_this)
local total = 0
for _, e in ipairs(SP2.PK_KEEPERS) do if e[1] ~= not_this then total = total + e[2] end end
local r = math.random() * total
for _, e in ipairs(SP2.PK_KEEPERS) do
if e[1] ~= not_this then r = r - e[2]; if r < 0 then return e[1] end end
end
return SP2.PK_KEEPERS[1][1] ~= not_this and SP2.PK_KEEPERS[1][1] or SP2.PK_KEEPERS[2][1]
end
function SP2.pk_face(nxt)
if nxt and nxt.kind == "T" then return 64 end
return math.random(100) <= 60 and 75 or 64
end
function SP2.pk_plan(last)
local bd = broadcast_defaults
local x = SP2.pk_extras[bd.penalty_extras] or SP2.pk_extras.off
local set = (SP2.pk_builds[bd.penalty_build] or SP2.pk_builds.varied)[2]
local function weight(i, t, skip)
if (set and not set[i]) or (skip and i == last) or (t[1] == "N" and x[3] == 0) then return 0 end
return t.w
end
local total, skip = 0, true
for i, t in ipairs(SP2.pk_templates) do total = total + weight(i, t, true) end
if total == 0 then
skip = false
for i, t in ipairs(SP2.pk_templates) do total = total + weight(i, t, false) end
end
local r, pick = math.random() * total, nil
for i, t in ipairs(SP2.pk_templates) do
local w = weight(i, t, skip)
if w > 0 then
pick = pick or i
r = r - w
if r < 0 then pick = i; break end
end
end
pick = pick or 1
local tpl = SP2.pk_templates[pick]
local hold = SP2.cur("penalty_hold")
local plan, kprev, taker = { id = pick }, 0, SP2.pk_taker_view()
for i, s in ipairs(tpl) do
local k = s:sub(1, 1)
local last_one = i == #tpl
if hold == "runup" and (k == "T" or k == "F") then k = "T"; last_one = true end
local step = { kind = k, taker = k == "B" or k == "F" or k == "T" }
if k == "K" then
step.view = SP2.pk_keeper(kprev); kprev = step.view; step.ms = math.random(2200, 3200)
elseif k == "B" then
step.view = 72; step.ms = math.random(1600, 2200)
elseif k == "F" then
step.view = 75; step.ms = hold == "long" and math.random(3500, 4500) or math.random(2000, 2800)
elseif k == "N" then
step.view = 67; step.ms = math.random(1800, 2400)
else
step.view = taker; step.ms = hold == "long" and math.random(6000, 8000) or math.random(3500, 4500)
end
if last_one then step.ms = 0 end
plan[#plan + 1] = step
if last_one then break end
end
for i, step in ipairs(plan) do
if step.kind == "F" then step.view = SP2.pk_face(plan[i + 1]) end
end
return plan
end
SP2.FK_MAX_MS = 15000
function SP2.fk_firsts(bd, face)
local a = SP2.fk_angles[bd.freekick_angle] or SP2.fk_angles.mixed
local central, wide = a[2], a[3]
if bd.freekick_angle == "tv" then
central = ({ taker = { { 68, 60 }, { 19, 40 } }, keeper = { { 22, 55 }, { 21, 45 } } })[bd.fk_order] or
{ { 68, 30 }, { 22, 25 }, { 21, 25 }, { 19, 20 } }
wide = { { 24, 35 }, { 29, 35 }, { 19, 30 } }
end
if SP2.cur("fk_wide") ~= "same" then
local o = bd.corner_order
wide = ((o == "box" or o == "box_taker_box") and { { 29, 100 } }) or
((o == "taker" or o == "taker_box_taker") and { { 24, 100 } }) or { { 29, 50 }, { 24, 50 } }
if SP2.fk_box_go == false then wide = { { 24, 100 } } end
end
if face and SP2.fv("freekick_framing") == "face" then
local function faces(list)
local out, fw = {}, 0
for _, e in ipairs(list) do
if e[1] == 23 or e[1] == 68 then fw = fw + e[2] else out[#out + 1] = e end
end
if fw > 0 then out[#out + 1] = { SP2.FK_FACE, fw } end
return out
end
central, wide = faces(central), faces(wide)
end
return { central, wide }
end
function SP2.fk_table(var)
local bd = broadcast_defaults
if var == 2 then
SP2.roll("fk_wide")
SP2.fk_box_go = math.random(1, 100) <= setpiece_chances[bd.corner_box_shot].chance
end
local fk = SP2.fk_firsts(bd)
if var == 1 then
local share = bd.freekick_kick == "mixed" and bd.mix_freekick_behind or SP2.kick_modes[bd.freekick_kick][2]
return SP2.seq_table(fk[1], 56, 20, share, SP2.FK_MAX_MS)
end
return SP2.seq_table(fk[2], 56, 0, 0, SP2.FK_MAX_MS)
end
function SP2.seq_table(entries, kick_a, kick_b, kick_b_share, ready_ms)
local total, acc, used = 0, 0, {}
for _, e in ipairs(entries) do
if e[2] > 0 and #used < 6 then used[#used + 1] = e; total = total + e[2] end
end
local views, cums = "", ""
for i = 1, 6 do
local e = used[i]
if e then
acc = acc + e[2]
local cum = i == #used and 100 or math.max(1, math.floor(acc * 100 / total + 0.5))
views = views .. memory.pack("u32", e[1]); cums = cums .. memory.pack("u32", cum)
else
views = views .. memory.pack("u32", 0); cums = cums .. memory.pack("u32", 0)
end
end
return views .. cums .. memory.pack("u32", kick_a) .. memory.pack("u32", kick_b) ..
memory.pack("u32", kick_b_share) .. memory.pack("u32", ready_ms)
end
function SP2.apply(base)
local bd = broadcast_defaults
memory.write(base + real.gk_chance, string.rep("\0", 0x400))
memory.write(base + real.gk_chance, memory.pack("u32", setpiece_chances[bd.goalkick_cam].chance))
memory.write(base + real.fk_chance, memory.pack("u32", setpiece_chances[bd.freekick_cam].chance))
memory.write(base + real.fk_tl_chance, memory.pack("u32", math.min(setpiece_chances[bd.freekick_cam].chance,
setpiece_chances[bd.throwin_cam].chance)))
memory.write(base + real.pk_chance, memory.pack("u32", setpiece_chances[bd.penalty_cam].chance))
memory.write(base + real.fk_deep, memory.pack("u32", SP2.on(bd.freekick_deep, bd.mix_freekick_deep) and 1 or 0))
local motion = SP2.box_motions[bd.box_motion][1]
memory.write(base + real.box_motion, memory.pack("u32", motion > 0 and 1 or 0))
memory.write(base + real.box_ms, memory.pack("u32", ({ 2800, 3600, 4600, 4200, 4600 })[motion + 1]))
memory.write(base + real.mo_pan, memory.pack("f", 3.0))
memory.write(base + real.mo_zoom, memory.pack("f", 0.0))
memory.write(base + real.mo_pan_ms, memory.pack("f", 10000))
memory.write(base + real.mo_zoom_ms, memory.pack("f", 13000))
memory.write(base + real.seq_ms, memory.pack("u32", 2600))
memory.write(base + real.seq_jit, memory.pack("u32", 1400))
memory.write(base + real.dwell_new, memory.pack("u32", 700))
memory.write(base + real.sp2_tight, memory.pack("u32", SP2.native_tight(SP2.fv("freekick_framing"))))
memory.write(base + real.gk_tight, memory.pack("u32", SP2.gk_tight_pick(bd)))
memory.write(base + real.pk_tight, memory.pack("u32", SP2.native_tight(SP2.fv("penalty_framing"))))
local high = math.min(bd.mix_box_behindgoal, math.max(0, 100 - bd.mix_box_main - bd.mix_box_pitchside))
memory.write(base + real.w_box_high, memory.pack("u32", high))
local function share(k, w)
return bd[k] == "mixed" and bd[w] or SP2.kick_modes[bd[k]][2]
end
local tables = {
[0] = SP2.seq_table(SP2.gk_shots(bd), 0, 57, share("goalkick_kick", "mix_goalkick_behind"), 2400),
[1] = SP2.fk_table(1),
[2] = SP2.fk_table(2),
[3] = SP2.seq_table({ { 19, 100 } }, 0, 0, 0, 2200),
[4] = SP2.pk_table(false),
[5] = SP2.seq_table(SP2.touchline_shots(bd), 0, 0, 0, 60000),
}
for v = 0, 5 do memory.write(base + real.seq_tables + v * 0x40, tables[v]) end
SP2.rsp = nil
SP2.tl_mid = false
if SP2.pen then SP2.pen.astart = nil end
local timing = { [0] = { 2000, 600 }, { 3000, 1000 }, { 3000, 1000 }, { 2000, 600 }, { 2600, 1400 }, { 60000, 1 } }
for v = 0, 5 do
memory.write(base + real.seq_timing + v * 8, memory.pack("u32", timing[v][1]) .. memory.pack("u32", timing[v][2]))
end
SP2.cu_apply(base)
end
function SP2.touchline_shots(bd, mid)
local line = bd.mix_throw_line
local behind = math.min(bd.mix_throw_behind, 100 - line)
local hh = mid and 42 or 43
if bd.throwin_angle == "line" then return { { 41, 100 } } end
if bd.throwin_angle == "behind" then return { { 42, 100 } } end
if bd.throwin_angle == "handheld" then return { { hh, 100 } } end
if mid then return { { 41, line * 0.7 }, { 42, (100 - line) * 0.7 }, { 19, 15 }, { 23, 15 } } end
return { { 41, line * 0.7 }, { 42, behind * 0.7 }, { 43, (100 - line - behind) * 0.7 },
{ 19, 15 }, { 23, 15 } }
end
function SP2.tl_table(base)
local raw = memory.read(base + real.sp_bx, 4)
if type(raw) ~= "string" or #raw ~= 4 then return end
local bx = memory.unpack("f", raw)
if bx ~= bx then return end
local mid = math.abs(bx) < SP2.WALK_MIN_X
if SP2.tl_mid == mid then return end
SP2.tl_mid = mid
memory.write(base + real.seq_tables + 5 * 0x40, SP2.seq_table(SP2.touchline_shots(broadcast_defaults, mid), 0, 0, 0, 60000))
end
function SP2.cu_apply(base)
local bd = broadcast_defaults
local function u32(off, v) memory.write(base + off, memory.pack("u32", v)) end
local function f(off, v) memory.write(base + off, memory.pack("f", v)) end
u32(real.cu_chance, setpiece_chances[bd.closeup_cam].chance)
f(real.walk_minx, SP2.WALK_MIN_X)
u32(real.ms_half, 0xffffffff); u32(real.ms_kind, 0xffffffff)
u32(real.keeper_chance, setpiece_chances[bd.keeper_cam].chance)
u32(real.keeper_angle, SP2.keeper_angles[bd.keeper_angle][1])
u32(real.keeper_bc, bd.keeper_angle == "broadcast" and 1 or 0)
u32(real.w_keeper_main, bd.mix_keeper_main)
u32(real.w_keeper_half, math.min(bd.mix_keeper_halfway, 100 - bd.mix_keeper_main))
memory.write(base + real.keeper_since, memory.pack("u64", 0))
memory.write(base + real.keeper_block, memory.pack("u64", 0))
f(real.cr_g, 49.0)
u32(real.ko_cu, bd.kickoff_cam ~= "off" and 1 or 0); u32(real.ko_go, 0)
memory.write(base + real.ko_hold, memory.pack("u64", 0))
u32(real.cu_n, 0)
u32(real.dwell_pk, 300)
u32(real.cu_pending, 0)
u32(real.t_last, 0xffffffff); u32(real.t_prev, 0xffffffff)
u32(real.t_home, 0xffffffff); u32(real.t_away, 0xffffffff)
memory.write(base + real.t_home_time, memory.pack("u64", 0))
memory.write(base + real.t_away_time, memory.pack("u64", 0))
for _, f in ipairs({ real.k_last, real.k_prev, real.k_home, real.k_away, real.c_last, real.c_home, real.c_away }) do
u32(f, 0xffffffff)
end
for _, f in ipairs({ real.k_time, real.k_home_t, real.k_away_t, real.c_time, real.c_since, real.c_home_t, real.c_away_t }) do
memory.write(base + f, memory.pack("u64", 0))
end
u32(real.near1, 0xffffffff); u32(real.near2, 0xffffffff)
f(real.cr_r1, 121.0); f(real.cr_r2, 56.25); f(real.cr_ex, 16.0)
f(real.cr_blend, 0.2); f(real.cr_ease, 1 / 600)
f(real.gl_x, 52.5); f(real.gl_flare, 0.35); f(real.gl_post, 3.75); f(real.gl_bar, 2.5); f(real.gl_zero, 0.0)
u32(real.glide_ms, 3000); f(real.glide_inv, 1 / 3000); f(real.glide_eye2, 3600.0)
f(real.glide_lo, 1 / 6); f(real.glide_hi, 6.0)
u32(real.glide_short, 0); u32(real.glide_ms2, 2200); f(real.glide_inv2, 1 / 2200)
u32(real.glide_len, 3000); f(real.glide_linv, 1 / 3000)
f(real.kick_range, 30.0); f(real.kick_wide, 22.0 * 22.0); f(real.kick_hk, 0.6); f(real.kick_hmax, 20.0)
f(real.box_pan_inv, 1 / 650); f(real.box_zoom_inv, 1 / 1600); f(real.box_pull, 0.3)
f(real.box_tzoom, 1.0); f(real.bx_zoom, 1.0); u32(real.box_target, 0xffffffff); u32(real.box_ok, 0)
f(real.early_air, 3.0); f(real.early_v2, 256.0); f(real.touch_h, 3.0)
u32(real.fk_human, 0); u32(real.glide_on, 0); u32(real.glide_arm, 0); u32(real.glide_last_ok, 0)
u32(real.kick_end_ms, SP2.kick_end_ms())
SP2.bx = nil
u32(real.box_tight, SP2.native_tight(SP2.fv("box_framing"))); u32(real.w_box_tv, bd.mix_box_tv_close)
u32(real.cu_min, 1500); u32(real.follow_ms, 8000); u32(real.fol_touch, 1600)
u32(real.bxc_slot, 0xffffffff); u32(real.orb_slot, 0xffffffff); u32(real.rel_on, 0)
u32(real.cpl_n, 0); u32(real.cpl_i, 0)
u32(real.orb_lslot, 0xffffffff); u32(real.tp_hit, 0)
u32(real.cw_hold, 1); u32(real.cw_lead, 1800)
memory.write(base + real.kick_eta, memory.pack("u64", 0)); u32(real.box_ready, 0)
SP2.bxc = nil
SP2.reroll(base)
SP2.game_apply(base)
end
function SP2.on(v, w)
if v == "mixed" then return math.random(1, 100) <= w end
return v == "on"
end
function SP2.kick_end_ms()
local bd = broadcast_defaults
if bd.kick_end == "hold" or (bd.kick_end == "mixed" and math.random(1, 100) <= bd.mix_kick_end_hold) then
return 1000
end
return 0
end
function SP2.zoom_pick(k, w)
local v = broadcast_defaults[k]
if v == "mixed" then return math.random(1, 100) <= w and "tv_close" or "tight" end
if v == "tv" then return SP2.tv_pick("open") end
return v
end
function SP2.write_mixed(base)
local bd = broadcast_defaults
local near = SP2.zoom_pick("near_zoom", bd.mix_near_tv_close)
local far = SP2.zoom_pick("far_zoom", bd.mix_far_tv_close)
memory.write(base + real.low_scale, memory.pack("f", near == "tv_close" and 0.40 or (near == "tight" and 0.60 or 0.80)))
memory.write(base + real.far_scale, memory.pack("f", far == "tv_close" and 0.18 or (far == "tight" and 0.36 or 0.50)))
memory.write(base + real.low_min, memory.pack("f", near == "tv_close" and 0.13333333 or (near == "tight" and 0.20 or 0.25)))
memory.write(base + real.far_min, memory.pack("f", far == "tv_close" and 0.020 or (far == "tight" and 0.040 or 0.055)))
memory.write(base + real.sp_mid_tight, memory.pack("u32", framing_index[near] or 0))
memory.write(base + real.corner_enabled, memory.pack("u32", SP2.on(bd.corner_hold, bd.mix_corner_hold) and 1 or 0))
memory.write(base + real.sp_mid_fwd, memory.pack("u32", SP2.on(bd.halfway_forward, bd.mix_halfway_forward) and 1 or 0))
end
function SP2.box_view_pick()
local bd = broadcast_defaults
local a = bd.box_angle
if a == "mixed" then
local main = bd.mix_box_main
local side = math.min(bd.mix_box_pitchside, 100 - main)
local high = math.min(bd.mix_box_behindgoal, math.max(0, 100 - main - side))
local r = math.random(1, 100)
a = (r <= main and "main") or (r <= main + side and "pitchside") or
(r <= main + side + high and "behindgoal") or "netcam"
end
return ({ main = 7, pitchside = 14, behindgoal = 15, netcam = 30 })[a] or 7
end
function SP2.box_shot_ms()
local motion = SP2.box_motions[broadcast_defaults.box_motion][1]
return ({ 2800, 3600, 4600, 4200, 4600 })[motion + 1] + math.random(0, 400)
end
SP2.CORNER_FACE, SP2.CORNER_FACE_PCT = 82, 25
SP2.CORNER_BEHIND, SP2.CORNER_BEHIND_PCT = 61, 15
function SP2.near_corner_view()
local bd = broadcast_defaults
local ang = bd.corner_angle
if ang == "mixed" then
local r = math.random(1, 100)
ang = (r <= bd.mix_corner_goal_line and "goalline") or
(r <= bd.mix_corner_goal_line + SP2.CORNER_FACE_PCT and "face") or
(r <= bd.mix_corner_goal_line + SP2.CORNER_FACE_PCT + SP2.CORNER_BEHIND_PCT and "behind") or "touchline"
end
return ({ touchline = 1, goalline = 10, face = SP2.CORNER_FACE, behind = SP2.CORNER_BEHIND })[ang] or 1
end
SP2.CORNER_WIDE = 69
function SP2.corner_plan(far)
local bd = broadcast_defaults
local order = bd.corner_order
if order == "mixed" then
local back = math.random(1, 100) <= 50
if math.random(1, 100) <= bd.mix_corner_box_first then order = back and "box_taker_box" or "box"
else order = back and "taker_box_taker" or "taker" end
end
local taker = far and 6 or SP2.near_corner_view()
local face = SP2.sp_face("corner_framing")
if face then taker = SP2.CORNER_FACE end
local box_cu = SP2.sp_face("box_framing") and 86 or 63
local t1 = math.random(2400, 3200)
local plan = {}
local function add(v, k, ms) plan[#plan + 1] = { v, k, ms } end
local function box_stages()
add(SP2.box_view_pick(), 2, SP2.box_shot_ms())
if math.random(1, 100) <= setpiece_chances[bd.box_closeup].chance then
add(box_cu, 3, math.random(2400, 3000))
end
end
add(SP2.CORNER_WIDE, 4, 6000)
if order == "box" then
box_stages(); add(taker, 1, t1)
elseif order == "box_taker_box" then
local first = SP2.box_view_pick()
add(first, 2, SP2.box_shot_ms())
if math.random(1, 100) <= setpiece_chances[bd.box_closeup].chance then add(box_cu, 3, math.random(2400, 3000)) end
add(taker, 1, t1)
local again = SP2.box_view_pick()
if again == first then again = first == 7 and 14 or 7 end
add(again, 2, SP2.box_shot_ms())
elseif order == "taker_box_taker" then
add(taker, 1, t1); box_stages()
add((taker == SP2.CORNER_FACE and not face) and 1 or SP2.CORNER_FACE, 1, math.random(2400, 3000))
else
add(taker, 1, t1); box_stages()
end
add(SP2.CORNER_WIDE, 0, 0)
return plan, order
end
function SP2.write_corner_plans(base)
for far = 0, 1 do
local plan = SP2.corner_plan(far == 1)
local v = far == 1 and real.cpl_far_v or real.cpl_near_v
local nf = far == 1 and real.cpl_far_n or real.cpl_near_n
memory.write(base + nf, memory.pack("u32", 0))
if far == 0 then SP2.cb_near = false end
for i = 1, 6 do
local e = plan[i] or { 0, 0, 0 }
if far == 0 and e[1] == SP2.CORNER_BEHIND then e = { 1, e[2], e[3] }; SP2.cb_near = true end
memory.write(base + v + (i - 1) * 4, memory.pack("u32", e[1] + e[2] * 256))
memory.write(base + v + 0x18 + (i - 1) * 4, memory.pack("u32", e[3]))
end
memory.write(base + nf, memory.pack("u32", math.min(#plan, 6)))
end
end
function SP2.far_view_pick()
local bd = broadcast_defaults
local v = bd.far_throw
if v == "mixed" then v = math.random(1, 100) <= bd.mix_far_throw_low and "low" or "main" end
return SP2.far_throws[v][1]
end
function SP2.follow_pick()
local bd = broadcast_defaults
if bd.release == "follow" then return true end
return bd.release == "mixed" and math.random(1, 100) <= bd.mix_release_follow
end
function SP2.reroll(base)
SP2.tv_reroll()
SP2.tv_native(base)
SP2.write_corner_plans(base)
SP2.roll("own_kickoff")
if SP2.tk_ok then
memory.write(base + real.hz_mode, memory.pack("u32", SP2.roll("replay_level") == "game" and 1 or 2))
end
local bc = broadcast_defaults.back_cut
memory.write(base + real.glide_ok, memory.pack("u32", (bc == "ease" or (bc == "mixed" and
math.random(1, 100) <= broadcast_defaults.mix_back_ease)) and 1 or 0))
memory.write(base + real.far_view, memory.pack("u32", SP2.far_view_pick()))
memory.write(base + real.rel_follow, memory.pack("u32", SP2.follow_pick() and 1 or 0))
SP2.picture_write(base)
SP2.push_write(base)
memory.write(base + real.gk_tight, memory.pack("u32", SP2.gk_tight_pick(broadcast_defaults)))
end
local function apply_broadcast_options(base)
if not base then return end
local f = frequencies[broadcast_defaults.frequency]
memory.write(base + real.preset, memory.pack("u32", 0))
memory.write(base + real.frequency, memory.pack("u32",
broadcast_defaults.frequency == "off" and 0 or 1))
memory.write(base + real.gap, memory.pack("u32", f.gap))
memory.write(base + real.hold, memory.pack("u32", 3000))
memory.write(base + real.divisor, memory.pack("u32", f.divisor))
memory.write(base + real.context, memory.pack("u64", 0))
memory.write(base + real.style_state, memory.pack("u32", 0))
memory.write(base + real.wide_valid, memory.pack("u32", 0))
memory.write(base + real.handoff_ready, memory.pack("u32", 0))
memory.write(base + real.handoff_context, memory.pack("u64", 0))
memory.write(base + real.qualify_ms, memory.pack("u32", 200))
memory.write(base + real.corner_hold, memory.pack("u32", 0))
memory.write(base + real.sp_state, memory.pack("u32", 0))
memory.write(base + real.sp_forced, memory.pack("u32", 0))
memory.write(base + real.sp_throw, memory.pack("u32",
setpiece_chances[broadcast_defaults.throwin_cam].chance))
memory.write(base + real.sp_corner, memory.pack("u32",
setpiece_chances[broadcast_defaults.corner_cam].chance))
memory.write(base + real.sp_close, memory.pack("u32",
throw_angles[broadcast_defaults.throwin_angle][1]))
memory.write(base + real.sp_tight, memory.pack("u32",
framing_index[SP2.fv("setpiece_framing")]))
memory.write(base + real.sp_box, memory.pack("u32",
setpiece_chances[broadcast_defaults.corner_box_shot].chance))
memory.write(base + real.sp_mid, memory.pack("u32",
broadcast_defaults.halfway_cam ~= "off" and 1 or 0))
memory.write(base + real.sp_forced, memory.pack("u32", 0))
memory.write(base + real.rec_ok, string.rep("\0", 0x100))
if not corner_angles[broadcast_defaults.corner_angle] then broadcast_defaults.corner_angle = "touchline" end
memory.write(base + real.sp_cangle, memory.pack("u32", corner_angles[broadcast_defaults.corner_angle][1]))
memory.write(base + real.sp_hold_mode, memory.pack("u32", release_modes[broadcast_defaults.release][1]))
local bd = broadcast_defaults
memory.write(base + real.early_chance, memory.pack("u32", early_modes[bd.early_cuts][1]))
local line = bd.mix_throw_line
memory.write(base + real.w_throw_tv, memory.pack("u32", bd.mix_throw_tv_close))
memory.write(base + real.w_corner_tv, memory.pack("u32", bd.mix_corner_tv_close))
memory.write(base + real.w_line, memory.pack("u32", line))
memory.write(base + real.w_behind, memory.pack("u32", math.min(bd.mix_throw_behind, 100 - line)))
memory.write(base + real.w_goal, memory.pack("u32", bd.mix_corner_goal_line))
memory.write(base + real.w_hold, memory.pack("u32", bd.mix_release_hold))
memory.write(base + real.sp_box_angle, memory.pack("u32", box_angles[bd.box_angle][1]))
memory.write(base + real.w_box_main, memory.pack("u32", bd.mix_box_main))
memory.write(base + real.w_box_side, memory.pack("u32", math.min(bd.mix_box_pitchside, 100 - bd.mix_box_main)))
SP2.apply(base)
memory.write(base + real.op_level, memory.pack("u32", operator_levels[broadcast_defaults.operator_motion]))
local hw = halfway_levels[broadcast_defaults.halfway_cam]
local hw_follow = broadcast_defaults.halfway_cam == "follow"
memory.write(base + real.sp_mid_chance, memory.pack("u32",
hw_follow and (halfway_chance[broadcast_defaults.frequency] or 0) or (hw.chance or 0)))
memory.write(base + real.sp_mid_gap, memory.pack("u32",
hw_follow and frequencies[broadcast_defaults.frequency].gap or (hw.gap or 0)))
SP2.zone_write(base)
SP2.write_mixed(base)
memory.write(base + real.sp_corner_tight, memory.pack("u32", SP2.native_tight(SP2.fv("corner_framing"))))
memory.write(base + real.sp_dwell, memory.pack("u32", 450))
memory.write(base + real.sp_follow, memory.pack("u32", 1000))
memory.write(base + real.sp_max, memory.pack("u32", 30000))
memory.write(base + real.preset, memory.pack("u32",
broadcast_defaults.preset == "real" and 1 or 0))
end
local function broadcast_assembler(base, offset)
local a = { code = "", labels = {}, fixes = {}, base = base, offset = offset }
function a:emit(hex)
self.code = self.code .. hex:gsub("%s+", ""):gsub("..", function(s)
return string.char(tonumber(s, 16))
end)
end
function a:bytes(b) self.code = self.code .. b end
function a:mark(n) self.labels[n] = #self.code end
function a:rip(hex, dest, tail)
self:emit(hex)
tail = tail or ""
local finish = base + offset + #self.code + 4 + #tail
self:bytes(memory.pack("i32", base + dest - finish) .. tail)
end
function a:j(hex, label)
self:emit(hex)
self.fixes[#self.fixes + 1] = { pos = #self.code, label = label }
self:bytes(string.rep("\0", 4))
end
function a:u32(dest, value)
self:rip("c7 05", dest, memory.pack("u32", value))
end
function a:finish()
for _, fix in ipairs(self.fixes) do
assert(self.labels[fix.label], "missing broadcast label " .. fix.label)
self.code = self.code:sub(1, fix.pos) ..
memory.pack("i32", self.labels[fix.label] - fix.pos - 4) ..
self.code:sub(fix.pos + 5)
end
return self.code
end
return a
end
local function broadcast_save(a)
a:emit("9c 50 51 52 41 50 41 51 41 52 41 53 48 81 ec 88 00 00 00")
for n = 0, 5 do
a:emit(string.format("f3 0f 7f %02x 24 %02x", 0x44 + n * 8, 0x20 + n * 16))
end
end
local function broadcast_restore(a)
for n = 0, 5 do
a:emit(string.format("f3 0f 6f %02x 24 %02x", 0x44 + n * 8, 0x20 + n * 16))
end
a:emit("48 81 c4 88 00 00 00 41 5b 41 5a 41 59 41 58 5a 59 58 9d")
end
local function broadcast_ball(a, fail, sw)
a:emit("4c 8b 89 48 01 00 00 49 81 f9 00 00 01 00")
a:j("0f 86", fail)
for n, off in ipairs({0x88, 0x8c, 0x90}) do
local reg = n - 1
a:emit(string.format("f3 41 0f 10 %02x %02x 00 00 00", 0x81 + reg * 8, off))
a:emit(string.format("0f 2e %02x", 0xc0 + reg * 9))
a:j("0f 8a", fail)
end
for _, bound in ipairs({128, -128}) do
a:emit("b8"); a:bytes(memory.pack("f", bound)); a:emit("66 0f 6e e0")
for _, reg in ipairs({0, 2}) do
a:emit(string.format("0f 2f %02x", 0xc4 + reg * 8))
a:j(bound > 0 and "0f 87" or "0f 82", fail)
end
end
for _, bound in ipairs({3, -1}) do
a:emit("b8"); a:bytes(memory.pack("f", bound)); a:emit("66 0f 6e e0 0f 2f cc")
a:j(bound > 0 and "0f 87" or "0f 82", (bound > 0 and sw) and "bb_air" or fail)
end
if sw then
a:rip("83 3d", real.sw_on, "\0"); a:j("0f 84", "bb_ok")
a:rip("4c 8b 15", real.start); a:rip("4c 3b 15", real.sw_start); a:j("0f 85", "bb_ok")
a:j("e9", "bb_clamp")
a:mark("bb_air")
a:rip("83 3d", real.sw_on, "\0"); a:j("0f 84", fail)
a:rip("4c 8b 15", real.start); a:rip("4c 3b 15", real.sw_start); a:j("0f 85", fail)
a:emit("b8"); a:bytes(memory.pack("f", 60)); a:emit("66 0f 6e e0 0f 2f cc"); a:j("0f 87", fail)
a:mark("bb_clamp")
a:emit("b8"); a:bytes(memory.pack("f", 2.5)); a:emit("66 0f 6e e0 f3 0f 5d cc")
a:mark("bb_ok")
end
end
local function build_broadcast_clock(base)
local a = broadcast_assembler(base, real.clock_code)
a:emit("48 83 ec 28 48 8d 4c 24 20")
a:rip("ff 15", real.qpc)
a:emit("85 c0"); a:j("0f 84", "failed")
a:emit("48 8b 44 24 20 48 85 c0"); a:j("0f 88", "failed")
a:emit("f2 48 0f 2a c0")
a:rip("f2 48 0f 2a 0d", real.qpc_frequency)
a:emit("f2 0f 5e c1 b8 e8 03 00 00 f2 0f 2a c8 f2 0f 59 c1")
a:rip("f2 0f 11 05", real.precise_now)
a:emit("f2 48 0f 2c c0")
a:u32(real.clock_valid, 1)
a:emit("48 83 c4 28 c3")
a:mark("failed")
a:u32(real.clock_valid, 0)
a:rip("48 8b 05", real.now)
a:emit("48 83 c4 28 c3")
return a:finish()
end
local function build_broadcast_policy(base, guard_offset)
local a = broadcast_assembler(base, real.policy)
local function cut_window() a:j("e8", "cw_sub") end
local function clear_corner()
a:u32(real.corner_id, 0); a:u32(real.corner_used, 0)
a:u32(real.corner_hold, 0); a:u32(real.corner_ready, 0)
end
a:rip("83 3d", real.preset, "\x01"); a:j("0f 85", "tail")
broadcast_save(a)
a:rip("ff 15", real.clock)
a:rip("48 89 05", real.now)
a:emit("48 8b 8c 24 b0 00 00 00")
a:rip("83 3d", real.clock_valid, "\x01"); a:j("0f 85", "invalid_ball")
a:rip("48 2b 05", real.last)
a:emit("48 3d e8 03 00 00"); a:j("0f 87", "new_context")
a:rip("48 3b 0d", real.context); a:j("0f 84", "clock_ready")
a:rip("8b 05", real.sp_state)
a:rip("83 3d", real.ch_on, "\0"); a:j("0f 84", "new_context")
a:rip("83 3d", real.sp_kind, "\x08"); a:j("0f 84", "nc_kept")
a:mark("new_context")
a:emit("31 c0")
a:mark("nc_kept")
a:rip("89 05", real.sp_state)
a:rip("48 89 0d", real.context)
a:u32(real.active, 0); a:u32(real.request, 0); a:u32(real.attempts, 0)
a:u32(real.admitted, 0); a:u32(real.style_state, 0)
a:u32(real.pending_state, 0); a:u32(real.wide_valid, 0)
clear_corner()
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.wide)
a:rip("48 89 05", real.neutral)
a:mark("clock_ready")
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.last)
a:emit("e8"); a:bytes(memory.pack("i32", real.sp_code - real.policy - #a.code - 4))
a:emit("48 8b 8c 24 b0 00 00 00")
a:rip("83 3d", real.snap_pending, "\0"); a:j("0f 84", "no_snap")
a:u32(real.snap_pending, 0); a:emit("c6 41 24 01")
a:mark("no_snap")
a:emit("85 c0"); a:j("0f 84", "no_setpiece")
a:emit("89 41 78 c7 41 7c 5b 00 00 00")
a:rip("3b 05", real.active); a:j("0f 84", "setpiece_owned")
a:rip("89 05", real.active)
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.start)
cut_window()
a:mark("setpiece_owned")
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.neutral)
a:u32(real.admitted, 1); a:u32(real.pending_state, 0)
a:rip("8b 05", real.sp_forced); a:rip("89 05", 0x598)
clear_corner()
a:j("e9", "restore")
a:mark("no_setpiece")
a:rip("83 3d", real.sp_cutout, "\x01"); a:j("0f 84", "release")
a:rip("83 3d", real.frequency, "\0"); a:j("0f 84", "invalid_ball")
a:rip("e8", real.lv_speed); a:emit("85 c0"); a:j("0f 85", "restore")
a:emit("8b 51 78 83 fa 01"); a:j("0f 84", "candidate")
a:emit("83 fa 02"); a:j("0f 84", "candidate")
a:emit("83 fa 04"); a:j("0f 84", "candidate")
a:u32(real.pending_state, 0)
clear_corner()
a:rip("83 3d", real.active, "\0"); a:j("0f 84", "neutral")
a:u32(real.active, 0); a:u32(real.style_state, 0)
cut_window()
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.wide)
a:rip("48 89 05", real.neutral)
a:mark("neutral")
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.neutral)
a:emit("48 3d ee 02 00 00"); a:j("0f 82", "restore")
a:u32(real.request, 0); a:u32(real.admitted, 0)
a:j("e9", "restore")
a:mark("candidate")
broadcast_ball(a, "invalid_ball")
a:rip("83 3d", real.corner_enabled, "\x01"); a:j("0f 85", "outside_corner")
a:u32(real.corner_ready, 0)
for _, spec in ipairs({{0, 46, 53}, {2, 28, 34.5}}) do
a:emit(string.format("66 0f 7e %02x", 0xc0 + spec[1]*8))
a:emit("25 ff ff ff 7f 66 0f 6e d8")
for i=2,3 do
a:emit("b8"); a:bytes(memory.pack("f", spec[i]))
a:emit("66 0f 6e e0 0f 2f dc")
a:j(i==2 and "0f 82" or "0f 87", "outside_corner")
end
end
a:emit("66 41 0f 7e c0 41 c1 e8 1f 41 ff c0")
a:emit("66 41 0f 7e d2 41 c1 ea 1e 41 83 e2 02 45 01 d0")
a:rip("44 3b 05", real.corner_id); a:j("0f 84", "same_corner")
a:rip("44 89 05", real.corner_id)
a:u32(real.corner_used, 0); a:u32(real.corner_hold, 0)
a:j("e9", "corner_anchor")
a:mark("same_corner")
a:emit("0f 28 d8 0f 28 e2")
a:rip("f3 0f 5c 1d", real.corner_x); a:rip("f3 0f 5c 25", real.corner_z)
a:emit("f3 0f 59 db f3 0f 59 e4 f3 0f 58 dc b8")
a:bytes(memory.pack("f", 2.25)); a:emit("66 0f 6e e0 0f 2f dc")
a:j("0f 87", "corner_anchor")
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.corner_start)
a:emit("48 3d f4 01 00 00"); a:j("0f 82", "corner_done")
a:u32(real.corner_ready, 1); a:j("e9", "corner_done")
a:mark("corner_anchor")
a:rip("f3 0f 11 05", real.corner_x); a:rip("f3 0f 11 15", real.corner_z)
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.corner_start)
a:j("e9", "corner_done")
a:mark("outside_corner")
clear_corner()
a:mark("corner_done")
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.neutral)
a:rip("83 3d", real.active, "\0"); a:j("0f 84", "entry")
a:rip("3b 15", real.active); a:j("0f 85", "release")
a:rip("83 3d", real.corner_ready, "\x01"); a:j("0f 85", "corner_hold_check")
a:u32(real.corner_hold, 1); a:u32(real.corner_used, 1)
a:mark("corner_hold_check")
a:rip("83 3d", real.corner_hold, "\x01"); a:j("0f 84", "restore")
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.start)
a:rip("44 8b 15", real.hold); a:emit("4c 39 d0")
a:j("0f 83", "release")
a:j("e9", "restore")
a:mark("entry")
a:rip("83 3d", real.corner_ready, "\x01"); a:j("0f 85", "ordinary_entry")
a:rip("83 3d", real.corner_used, "\0"); a:j("0f 85", "ordinary_entry")
a:u32(real.corner_used, 1); a:u32(real.request, 0)
a:u32(real.admitted, 0); a:u32(real.pending_state, 0)
a:mark("ordinary_entry")
a:rip("3b 15", real.request); a:j("0f 84", "spacing")
a:rip("89 15", real.request); a:u32(real.admitted, 0)
a:rip("ff 05", real.attempts); a:rip("8b 05", real.attempts)
a:rip("3b 05", real.divisor); a:j("0f 82", "force_normal")
a:u32(real.attempts, 0); a:u32(real.admitted, 1)
a:mark("spacing")
a:rip("83 3d", real.admitted, "\0"); a:j("0f 84", "force_normal")
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.wide)
a:rip("44 8b 15", real.gap); a:emit("4c 39 d0")
a:j("0f 82", "force_normal")
a:rip("3b 15", real.pending_state); a:j("0f 85", "new_pending")
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.pending_last)
a:emit("48 3d 78 00 00 00"); a:j("0f 87", "new_pending")
a:j("e9", "pending_ready")
a:mark("new_pending")
a:rip("89 15", real.pending_state)
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.pending_start)
a:mark("pending_ready")
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.pending_last)
a:rip("48 2b 05", real.pending_start)
a:rip("44 8b 15", real.qualify_ms); a:emit("4c 39 d0")
a:j("0f 82", "force_normal")
a:emit("e8"); a:bytes(memory.pack("i32", guard_offset - real.policy - #a.code - 4))
a:emit("39 51 78"); a:j("0f 85", "restore_only")
a:rip("89 15", real.active)
cut_window()
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.start)
a:rip("83 3d", real.corner_ready, "\x01"); a:j("0f 85", "restore_only")
a:u32(real.corner_hold, 1); a:u32(real.corner_used, 1)
a:j("e9", "restore_only")
a:mark("invalid_ball")
clear_corner()
a:mark("release")
a:rip("83 3d", real.active, "\0"); a:j("0f 84", "disallow")
cut_window()
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.wide)
a:mark("disallow")
a:u32(real.active, 0); a:u32(real.admitted, 0); a:u32(real.style_state, 0)
a:u32(real.pending_state, 0)
a:u32(real.corner_hold, 0)
a:mark("force_normal")
a:emit("c7 41 78 00 00 00 00 c7 41 7c 5a 00 00 00")
a:mark("restore")
broadcast_restore(a)
a:mark("tail")
a:emit("e9"); a:bytes(memory.pack("i32", guard_offset - real.policy - #a.code - 4))
a:mark("restore_only")
broadcast_restore(a); a:emit("c3")
a:mark("cw_sub")
a:rip("48 8b 05", real.now); a:emit("48 05 2c 01 00 00"); a:rip("48 89 05", real.cut_until)
a:emit("c6 41 24 01 c3")
return a:finish()
end
local function build_broadcast_style(base, runtime_state)
local a = broadcast_assembler(base, real.style)
a:rip("83 3d", real.preset, "\x01"); a:j("0f 85", "return")
broadcast_save(a)
broadcast_ball(a, "restore", true)
a:emit("f3 0f 10 5a 30 0f 2e db"); a:j("0f 8a", "restore")
a:emit("0f 57 e4 0f 2f dc"); a:j("0f 86", "restore")
a:rip("8b 05", runtime_state)
a:emit("83 f8 04"); a:j("0f 84", "far_lens")
a:emit("83 f8 01"); a:j("0f 84", "low_lens")
a:emit("83 f8 02"); a:j("0f 85", "restore")
a:mark("low_lens")
a:rip("f3 0f 59 1d", real.low_scale)
a:rip("44 8b 15", real.low_min)
a:j("e9", "lens_limit")
a:mark("far_lens")
a:rip("f3 0f 59 1d", real.far_scale)
a:rip("44 8b 15", real.far_min)
a:mark("lens_limit")
a:emit("66 41 0f 6e e2 f3 0f 5f dc 41 ba")
a:bytes(memory.pack("f", 1.2))
a:emit("66 41 0f 6e e2 f3 0f 5d dc")
a:emit("41 ba"); a:bytes(memory.pack("f", 0.75))
a:emit("66 41 0f 6e e2 f3 0f 58 cc")
a:rip("3b 05", real.style_state); a:j("0f 85", "new_shot")
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.style_time)
a:emit("48 3d fa 00 00 00"); a:j("0f 87", "new_shot")
local function pan_delta()
a:rip("f2 0f 10 1d", real.precise_now)
a:rip("f2 0f 5c 1d", real.precise_style_time)
a:emit("66 0f 57 e4 f2 0f 5f dc f2 0f 5a db")
end
pan_delta()
a:emit("41 ba"); a:bytes(memory.pack("f", 35))
a:emit("66 41 0f 6e e2 f3 0f 58 e3 f3 0f 5e dc")
for n, off in ipairs({real.follow_x, real.follow_y, real.follow_z}) do
local reg = n - 1
a:rip(string.format("f3 0f 5c %02x", 0x05 + reg * 8), off)
a:emit(string.format("f3 0f 59 %02x", 0xc3 + reg * 8))
a:rip(string.format("f3 0f 58 %02x", 0x05 + reg * 8), off)
a:rip(string.format("f3 0f 11 %02x", 0x05 + reg * 8), off)
end
pan_delta()
a:emit("41 ba"); a:bytes(memory.pack("f", 55))
a:emit("66 41 0f 6e e2 f3 0f 58 e3 f3 0f 5e dc")
for n, off in ipairs({real.target_x, real.target_y, real.target_z}) do
local reg = n - 1
a:rip(string.format("f3 0f 5c %02x", 0x05 + reg * 8), off)
a:emit(string.format("f3 0f 59 %02x", 0xc3 + reg * 8))
a:rip(string.format("f3 0f 58 %02x", 0x05 + reg * 8), off)
end
for n, off in ipairs({real.follow_x, real.follow_y, real.follow_z}) do
local reg = n - 1
a:rip("f3 0f 10 25", off)
a:emit(string.format("f3 0f 5c %02x", 0xe0 + reg))
a:emit("41 ba"); a:bytes(memory.pack("f", -1)); a:emit("66 41 0f 6e ea f3 0f 5f e5")
a:emit("41 ba"); a:bytes(memory.pack("f", 1)); a:emit("66 41 0f 6e ea f3 0f 5d e5")
a:rip(string.format("f3 0f 10 %02x", 0x05 + reg * 8), off)
a:emit(string.format("f3 0f 5c %02x", 0xc4 + reg * 8))
end
a:j("e9", "store_aim")
a:mark("new_shot")
a:rip("83 3d", runtime_state, "\x04"); a:j("0f 85", "js_done")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.main_t)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 150)); a:j("0f 87", "js_done")
a:rip("f3 0f 10 25", real.main_lens); a:emit("0f 2e e4"); a:j("0f 8a", "js_done")
a:emit("41 ba"); a:bytes(memory.pack("f", 1 / 1.5)); a:emit("66 41 0f 6e ea f3 0f 59 ec")
a:emit("0f 2f dd"); a:j("0f 82", "js_done")
a:emit("41 ba"); a:bytes(memory.pack("f", 1 / 1.6)); a:emit("66 41 0f 6e ea f3 0f 59 e5")
a:rip("f3 0f 5f 25", real.far_min); a:emit("f3 0f 5d dc")
a:rip("ff 05", real.js_n)
a:mark("js_done")
a:rip("f3 0f 11 1d", real.shot_lens)
for n, off in ipairs({real.follow_x, real.follow_y, real.follow_z}) do
a:rip(string.format("f3 0f 11 %02x", 0x05 + (n-1)*8), off)
end
a:rip("83 3d", runtime_state, "\x04"); a:j("0f 85", "store_aim")
a:rip("83 3d", real.wide_valid, "\x01"); a:j("0f 85", "store_aim")
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.wide_time)
a:emit("48 3d 78 00 00 00"); a:j("0f 87", "store_aim")
for n, off in ipairs({real.wide_x, real.wide_y, real.wide_z}) do
a:rip("f3 0f 10 1d", off)
a:emit("0f 2e db"); a:j("0f 8a", "store_aim")
a:emit(string.format("f3 0f 5c %02x", 0xd8 + n-1))
for _, bound in ipairs({1, -1}) do
a:emit("41 ba"); a:bytes(memory.pack("f", bound))
a:emit("66 41 0f 6e e2 0f 2f dc")
a:j(bound > 0 and "0f 87" or "0f 82", "store_aim")
end
end
for n, off in ipairs({real.wide_x, real.wide_y, real.wide_z}) do
a:rip(string.format("f3 0f 10 %02x", 0x05 + (n-1)*8), off)
end
a:mark("store_aim")
a:rip("f3 0f 10 1d", real.shot_lens)
a:rip("83 3d", real.active, "\0"); a:j("0f 84", "lens_out")
a:rip("4c 8b 1d", real.start); a:rip("4c 3b 1d", real.pw_start); a:j("0f 85", "lens_out")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.pw_t)
a:emit("f3 49 0f 2a e3")
a:emit("41 ba"); a:bytes(memory.pack("f", 1 / 700)); a:emit("66 41 0f 6e ea f3 0f 59 e5")
a:emit("41 ba"); a:bytes(memory.pack("f", 1.0)); a:emit("66 41 0f 6e ea f3 0f 5d e5")
a:emit("0f 57 ed f3 0f 5f e5")
a:emit("41 ba"); a:bytes(memory.pack("f", 2.0)); a:emit("66 41 0f 6e ea f3 0f 5c ec f3 0f 59 e5")
a:emit("41 ba"); a:bytes(memory.pack("f", 1.0)); a:emit("66 41 0f 6e ea f3 0f 58 e5")
a:emit("f3 0f 59 e3")
a:emit("f3 0f 5d 62 30 0f 28 dc")
a:mark("lens_out")
a:emit("f3 0f 11 5a 30")
for n, off in ipairs({real.target_x, real.target_y, real.target_z}) do
local reg = n - 1
a:rip(string.format("f3 0f 11 %02x", 0x05 + reg * 8), off)
if reg == 0 then a:emit("f3 0f 11 02")
else a:emit(string.format("f3 0f 11 %02x %02x", 0x42 + reg * 8, reg * 4)) end
end
a:rip("8b 05", runtime_state); a:rip("89 05", real.style_state)
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.style_time)
a:rip("f2 0f 10 1d", real.precise_now)
a:rip("f2 0f 11 1d", real.precise_style_time)
a:mark("restore")
broadcast_restore(a)
a:mark("return"); a:emit("c3")
return a:finish()
end
local setpiece_view_rows = {
[1] = { 1, -4.5, 35.8, 1.6, 1, 1, -3.0, -12.0, 1.3, 9.0, 6.0, 4.0, 0, 0.15 },
[2] = { 1, -3.0, 2.0, 1.7, 0, 1, -1.0, -7.0, 1.3, 7.0, 5.0, 3.2, 0, 0.4 },
[3] = { 1, 14.0, 36.8, 1.6, 1, 1, 0.0, 0.0, 1.5, 4.0, 2.6, 1.6, 0, 0 },
[4] = { 2, 0.0, 36.8, 1.6, 1, 1, 0.0, 0.0, 1.5, 4.0, 2.6, 1.6, 0, 0 },
[5] = { 0, 0, 0, 0, 0, 1, 0.0, 0.0, 1.5, 4.5, 2.8, 1.7, 4, 0 },
[6] = { 0, 0, 0, 0, 0, 1, 0.8, 0.8, 1.2, 5.0, 3.0, 1.9, 4, 0 },
[7] = { 0, 0, 0, 0, 0, 1, -6.5, -27.0, 1.0, 16.0, 11.0, 8.0, 4, 1 },
[8] = { 2, 0.0, 36.8, 1.6, 1, 0, 0.0, 0.0, 0.0, 9.0, 6.0, 3.5, 0, 0 },
[9] = { 1, -14.0, 36.8, 1.6, 1, 1, 0.0, 0.0, 1.5, 4.0, 2.6, 1.6, 0, 0 },
[10] = { 1, 0.4, 2.8, 1.2, 0, 1, -0.5, -26.0, 1.0, 18.0, 14.0, 10.0, 0, 0.3 },
[11] = { 8, 2.4, 0.0, 1.55, 0, 1, 0.0, -6.0, 1.45, 3.0, 2.2, 1.6, 0, 0.1 },
[12] = { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0 },
[13] = { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
[16] = { 0, 0, 0, 0, 0, 1, 0.0, 0.0, 1.0, 7.0, 4.5, 3.0, 4, 0 },
[17] = { 1, 5.0, 1.8, 0.8, 0, 1, -8.0, -1.0, 1.0, 7.5, 7.0, 6.5, 0, 0.25 },
[18] = { 1, -9.0, 36.8, 1.5, 1, 1, 0.0, 0.0, 1.3, 3.2, 2.2, 1.5, 0, 0 },
[19] = { 0, 0, 0, 0, 0, 1, 0.0, 0.0, 1.0, 7.5, 5.0, 3.5, 4, 0.2 },
[20] = { 3, 20.0, 0.0, 3.2, 0, 3, 4.0, 0.0, 1.2, 11.0, 9.0, 7.5, 0, 1 },
[21] = { 4, -0.6, 6.5, 1.2, 0, 3, 1.0, 0.0, 1.4, 3.4, 2.3, 1.6, 0, 0 },
[22] = { 4, -1.0, 5.2, 1.2, 0, 2, -9.15, 0.0, 1.0, 4.5, 3.4, 2.6, 0, 1 },
[23] = { 1, -8.0, 36.8, 1.5, 1, 1, 0.0, 0.0, 1.5, 3.0, 2.0, 1.4, 0, 0 },
[24] = { 1, -10.0, 36.8, 1.6, 1, 2, -12.0, 0.0, 1.0, 9.0, 6.5, 4.5, 0, 0.55 },
[68] = { 1, -8.0, 36.8, 1.5, 1, 1, 0.0, 0.0, 1.55, 1.3, 1.3, 1.3, 0, 0 },
[69] = { 0, 0, 0, 0, 0, 1, -6.5, -17.0, 1.0, 26.0, 26.0, 26.0, 4, 1 },
[26] = { 1, 11.2, 5.5, 1.0, 0, 1, 0.0, 0.0, 1.0, 8.0, 6.0, 4.5, 0, 0.35 },
[27] = { 1, -12.5, 0.0, 4.0, 0, 1, 7.0, 0.0, 1.0, 13.7, 13.7, 13.7, 0, 1 },
[28] = { 0, 0, 0, 0, 0, 1, 5.0, 0.0, 1.2, 18.5, 18.5, 18.5, 4, 1 },
[29] = { 0, 0, 0, 0, 0, 3, 9.0, 0.0, 1.0, 14.0, 10.0, 7.5, 4, 1 },
[30] = { 1, 2.2, -31.6, 1.6, 0, 1, -9.0, -31.0, 1.2, 9.0, 7.0, 5.0, 0, 1 },
[14] = { 1, -11.0, 36.8, 1.8, 1, 1, -8.0, -31.0, 1.0, 11.0, 7.5, 5.0, 0, 1 },
[15] = { 1, 2.5, -33.2, 6.0, 0, 1, -10.75, -29.0, 1.0, 16.0, 12.0, 9.0, 0, 1 },
[32] = { 5, 8.0, 36.8, 1.5, 1, 1, 0.0, 0.0, 0.95, 2.1, 2.1, 2.1, 0, 0 },
[33] = { 5, 8.0, 36.8, 1.5, 1, 1, 0.0, 0.0, 1.35, 1.25, 1.25, 1.25, 0, 0 },
[34] = { 5, 8.0, 36.8, 1.5, 1, 1, 0.0, 0.0, 1.60, 0.8, 0.8, 0.8, 0, 0 },
[35] = { 5, 5.0, 37.0, 1.8, 1, 1, 0.0, 0.0, 0.95, 2.1, 2.1, 2.1, 0, 0 },
[36] = { 5, 5.0, 37.0, 1.8, 1, 1, 0.0, 0.0, 1.35, 1.25, 1.25, 1.25, 0, 0 },
[37] = { 5, 5.0, 37.0, 1.8, 1, 1, 0.0, 0.0, 1.60, 0.8, 0.8, 0.8, 0, 0 },
[38] = { 6, 53.6, 5.0, 1.7, 1, 1, 0.0, 0.0, 0.95, 2.1, 2.1, 2.1, 0, 0 },
[39] = { 6, 53.6, 5.0, 1.7, 1, 1, 0.0, 0.0, 1.35, 1.25, 1.25, 1.25, 0, 0 },
[40] = { 6, 53.6, 5.0, 1.7, 1, 1, 0.0, 0.0, 1.60, 0.8, 0.8, 0.8, 0, 0 },
[41] = { 1, 14.0, 36.8, 1.6, 1, 1, 0.0, 0.0, 1.5, 4.0, 2.6, 1.6, 0, 0 },
[42] = { 1, -3.0, 2.0, 1.7, 0, 1, -1.0, -7.0, 1.3, 7.0, 5.0, 3.2, 0, 0.4 },
[43] = { 1, -4.0, 1.2, 1.5, 0, 1, 0.0, 0.0, 1.6, 3.5, 2.4, 1.6, 0, 0, -1.0, 2.0 },
[44] = { 0, 0, 0, 0, 0, 1, 0.0, 0.0, 1.5, 4.5, 2.8, 1.7, 4, 0 },
[45] = { 0, 0, 0, 0, 0, 1, 0.0, 0.0, 1.2, 2.2, 2.2, 2.2, 4, 0 },
[46] = { 2, 0.0, 36.8, 3.0, 1, 1, 0.0, 0.0, 1.3, 1.6, 1.6, 1.6, 0, 0 },
[47] = { 6, 54.0, 0.0, 5.0, 1, 1, 0.0, 0.0, 1.3, 1.6, 1.6, 1.6, 0, 0 },
[48] = { 7, 6.0, 0.0, 1.5, 0, 1, 0.0, 0.0, 1.25, 2.0, 2.0, 2.0, 0, 0 },
[49] = { 7, 7.0, 0.0, 1.6, 0, 1, 0.0, 0.0, 1.15, 2.6, 2.6, 2.6, 0, 0 },
[50] = { 7, 7.5, 0.0, 1.7, 0, 1, 0.0, 0.0, 1.2, 3.0, 3.0, 3.0, 0, 0 },
[51] = { 0, 0, 0, 0, 0, 1, 0.0, 0.0, 1.0, 5.0, 5.0, 5.0, 4, 0 },
[52] = { 5, 6.0, 36.8, 1.5, 1, 1, 0.0, 0.0, 1.15, 2.6, 2.6, 2.6, 0, 0 },
[53] = { 7, 5.0, 0.0, 1.6, 0, 1, 0.0, 0.0, 1.35, 1.5, 1.5, 1.5, 0, 0 },
[54] = { 2, 36.0, 36.8, 1.6, 1, 0, 0.0, 0.0, 0.0, 8.0, 5.0, 3.8, 0, 0 },
[55] = { 2, -36.0, 36.8, 1.6, 1, 0, 0.0, 0.0, 0.0, 8.0, 5.0, 3.8, 0, 0 },
[56] = { 0, 0, 0, 0, 0, 5, 0.5, 0.0, 1.0, 4.0, 4.0, 4.0, 4, 1 },
[57] = { 1, 6.7, 5.5, 1.4, 0, 1, -14.0, -2.6, 1.0, 6.5, 6.0, 5.5, 0, 0.2 },
[25] = { 0, 0, 0, 0, 0, 1, 0.0, 0.0, 1.3, 1.45, 1.45, 1.45, 4, 0 },
[58] = { 5, 8.0, -36.8, 1.6, 1, 1, 0.0, 0.0, 0.95, 2.1, 2.1, 2.1, 0, 0 },
[59] = { 5, 8.0, -36.8, 1.6, 1, 1, 0.0, 0.0, 1.35, 1.25, 1.25, 1.25, 0, 0 },
[60] = { 5, 8.0, -36.8, 1.6, 1, 1, 0.0, 0.0, 1.60, 0.8, 0.8, 0.8, 0, 0 },
[61] = { 8, 2.0, 0.0, 1.55, 0, 1, -2.5, -33.2, 1.0, 9.0, 8.5, 8.0, 0, 0.45 },
[62] = { 8, 2.4, 0.0, 1.6, 0, 1, -2.5, -33.2, 1.3, 3.0, 2.2, 1.5, 0, 0 },
[63] = { 1, -14.0, 36.8, 1.7, 1, 1, 0.0, 0.0, 1.5, 2.2, 1.6, 1.1, 0, 0 },
[64] = { 1, 2.0, 36.8, 1.5, 1, 1, 0.0, 0.0, 1.62, 0.55, 0.55, 0.55, 0, 0 },
[65] = { 4, -2.4, 0.9, 1.3, 0, 3, 0.0, 0.0, 1.35, 1.7, 1.7, 1.7, 0, 0 },
[66] = { 2, 0.0, 36.8, 1.6, 1, 1, -41.56, 0.0, 1.3, 4.5, 4.5, 4.5, 0, 1 },
[67] = { 4, 9.0, 4.0, 1.6, 0, 3, -12.0, 5.0, 6.5, 4.0, 4.0, 4.0, 0, 1 },
[31] = { 1, -6.0, 36.8, 1.6, 1, 1, 0.0, 0.0, 1.35, 3.0, 2.1, 1.5, 0, 0 },
[70] = { 4, -1.5, 16.0, 1.4, 0, 1, 0.0, 0.0, 1.6, 1.4, 1.4, 1.4, 0, 0 },
[71] = { 4, -1.5, 16.0, 1.4, 0, 1, 0.0, 0.0, 1.6, 1.4, 1.4, 1.4, 0, 0 },
[76] = { 4, -1.5, 16.0, 1.4, 0, 1, 0.0, 0.0, 1.62, 1.4, 1.4, 1.4, 0, 0 },
[75] = { 4, -1.5, 16.0, 1.4, 0, 1, 0.0, 0.0, 1.62, 0.6, 0.6, 0.6, 0, 0 },
[72] = { 3, -1.6, 2.0, 0.35, 0, 2, 0.0, 0.0, 0.3, 1.3, 1.3, 1.3, 0, 0.6 },
[73] = { 4, -1.0, 3.0, 0.45, 0, 3, 4.0, -1.5, 1.1, 5.6, 5.6, 5.6, 0, 0.85 },
[74] = { 1, -22.0, 36.5, 13.0, 1, 1, 4.5, 0.0, 1.0, 15.0, 15.0, 15.0, 0, 1 },
[77] = { 1, 2.0, 36.8, 1.5, 1, 1, 0.0, 0.0, 1.5, 3.0, 2.0, 1.4, 0, 0 },
[78] = { 5, 8.0, 36.8, 1.5, 1, 1, 0.0, 0.0, 1.62, 0.45, 0.45, 0.45, 0, 0 },
[79] = { 5, 5.0, 37.0, 1.8, 1, 1, 0.0, 0.0, 1.62, 0.45, 0.45, 0.45, 0, 0 },
[80] = { 6, 53.6, 5.0, 1.7, 1, 1, 0.0, 0.0, 1.62, 0.45, 0.45, 0.45, 0, 0 },
[81] = { 5, 8.0, -36.8, 1.6, 1, 1, 0.0, 0.0, 1.62, 0.45, 0.45, 0.45, 0, 0 },
[82] = { 1, 1.4, -23.2, 1.5, 0, 1, 0.0, 0.0, 1.62, 0.6, 0.6, 0.6, 0, 0 },
[86] = { 1, -14.0, 36.8, 1.7, 1, 1, 0.0, 0.0, 1.62, 0.6, 0.6, 0.6, 0, 0 },
[87] = { 1, -9.0, 36.8, 1.5, 1, 1, 0.0, 0.0, 1.62, 0.6, 0.6, 0.6, 0, 0 },
[83] = { 2, 54.0, 37.0, 1.25, 1, 1, 0.0, 0.0, 1.35, 1.25, 1.25, 1.25, 0, 0 },
[94] = { 0, 0, 0, 0, 0, 1, 0.0, 0.0, 1.6, 0.8, 0.8, 0.8, 4, 0 },
[95] = { 0, 0, 0, 0, 0, 1, 0.0, 0.0, 1.62, 0.45, 0.45, 0.45, 4, 0 },
}
SP2.view_extra = {
[1] = { fg = 1 }, [6] = { fg = 1 }, [7] = { fg = 4, motion = 1, track = 2 }, [8] = { fg = 2 },
[10] = { fg = 1 }, [14] = { fg = 4, motion = 1, track = 2 }, [15] = { fg = 4, motion = 1, track = 2 },
[16] = { fg = 3 }, [17] = { fg = 3, hold = 2200 }, [18] = { fg = 3 },
[19] = { fg = 3 }, [20] = { fg = 3, hold = 1500 }, [21] = { fg = 3, track = 1 },
[22] = { fg = 3 }, [23] = { fg = 3 }, [24] = { fg = 3, near = 1, alt = 19 }, [25] = { fg = 3, track = 3, motion = 2 },
[26] = { fg = 3 }, [27] = { fg = 3, hold = 2000, kz = 1.5 }, [28] = { fg = 3, hold = 2200 },
[64] = { fg = 3 }, [65] = { fg = 3, track = 1 }, [66] = { fg = 3 }, [67] = { fg = 3 }, [68] = { fg = 3 },
[29] = { fg = 4, motion = 1, track = 2 }, [30] = { fg = 4, motion = 1, track = 2 },
[32] = { fg = 3, track = 3, motion = 2 }, [33] = { fg = 3, track = 3, motion = 2 },
[34] = { fg = 3, track = 3, motion = 2 },
[35] = { fg = 3, track = 3, slope = 0.11, motion = 2 }, [36] = { fg = 3, track = 3, slope = 0.11, motion = 2 },
[37] = { fg = 3, track = 3, slope = 0.11, motion = 2 },
[38] = { fg = 3, track = 3, motion = 2 }, [39] = { fg = 3, track = 3, motion = 2 },
[40] = { fg = 3, track = 3, motion = 2 },
[41] = { fg = 0, near = 1, alt = 44 }, [42] = { fg = 0, near = 1, alt = 44 },
[43] = { fg = 0, near = 1, alt = 44 }, [44] = { fg = 0 },
[45] = { fg = 3, track = 3, motion = 2 }, [46] = { fg = 3, track = 3 }, [47] = { fg = 3, track = 3 },
[48] = { fg = 3, track = 3, follow = 1, motion = 2 }, [49] = { fg = 3, track = 4, follow = 1 },
[50] = { fg = 3, track = 4, dir = 1 }, [51] = { fg = 3, track = 4 },
[52] = { fg = 3, track = 4, near = 1, alt = 51 }, [53] = { fg = 3, track = 3, follow = 1, motion = 2 },
[54] = { fg = 2 }, [55] = { fg = 2 }, [56] = { fg = 3, hold = 2200 }, [57] = { fg = 3, hold = 400 },
[58] = { fg = 3, track = 3, slope = 0.08 }, [59] = { fg = 3, track = 3, slope = 0.08 },
[60] = { fg = 3, track = 3, slope = 0.08 },
[11] = { fg = 0, orb = { 1.0, 0.25, 0.15, 1.0, 5000 } },
[61] = { fg = 1, orb = { 0.45, 0.9, 0.45, 0.9, 0 } },
[62] = { fg = 1, orb = { -0.9, 0.45, 0.45, 0.9, 5000 } },
[63] = { fg = 4, track = 3 }, [31] = { fg = 0 }, [69] = { fg = 3 },
[70] = { fg = 3, kz = 1.9, push = 14000 }, [71] = { fg = 3, kz = 2.8, push = 11000 },
[76] = { fg = 3, kz = 3.7, push = 12000 }, [75] = { fg = 3 },
[72] = { fg = 3 }, [73] = { fg = 3, track = 1 }, [74] = { fg = 3, hold = 2200, kz = 1.1 },
[77] = { fg = 3 },
[78] = { fg = 3, track = 3, motion = 2 }, [79] = { fg = 3, track = 3, slope = 0.11, motion = 2 },
[80] = { fg = 3, track = 3, motion = 2 },
[81] = { fg = 3, track = 3, slope = 0.08 }, [82] = { fg = 3 },
[86] = { fg = 4, track = 3 }, [87] = { fg = 3 },
[83] = { fg = 3, track = 3, motion = 2 }, [94] = { fg = 3, track = 3, motion = 2 },
[95] = { fg = 3, track = 3, motion = 2 },
}
function SP2.view_row(r, x)
local copy = {}
for i, v in ipairs(r) do copy[i] = v end
r = copy
if #r < 16 then r[15] = r[2]; r[16] = r[3] end
x = x or {}
r[17] = x.track or 0; r[18] = x.motion or 0; r[19] = x.near or 0
r[20] = x.alt or 0; r[21] = x.hold or 0; r[22] = x.fg or 0; r[23] = x.slope or 0
r[24] = x.dir or 0; r[25] = x.follow or 0
local o = x.orb or { 0, 0, 0, 0, 0 }
r[26] = o[1]; r[27] = o[2]; r[28] = o[3]; r[29] = o[4]; r[30] = o[5]
r[31] = x.kz or 0
r[32] = x.push or 0
local ints = { [1] = true, [5] = true, [6] = true, [13] = true, [17] = true,
[18] = true, [19] = true, [20] = true, [21] = true, [22] = true, [24] = true, [25] = true,
[32] = true }
local row = ""
for i, v in ipairs(r) do row = row .. memory.pack(ints[i] and "u32" or "f", v) end
return row .. string.rep("\0", 128 - #row)
end
local function setpiece_view_table()
local t = ""
for id = 0, 95 do
t = t .. SP2.view_row(setpiece_view_rows[id] or { 0,0,0,0,0,0,0,0,0,0,0,0,0,1 }, SP2.view_extra[id])
end
return t
end
function SP2.write_view(base, id, r, x)
memory.write(base + real.sp_views + id * 128, SP2.view_row(r, x))
end
SP2.FK_PUSH = { kz = 1.3, push = 8000 }
SP2.CORNER_PUSH = { kz = 1.25, push = 6000 }
SP2.EXTRA_KEYS = { "fg", "track", "motion", "near", "alt", "hold", "slope", "dir", "follow", "orb", "kz", "push" }
function SP2.push_extra(id, p)
local x, e = {}, SP2.view_extra[id] or {}
for _, k in ipairs(SP2.EXTRA_KEYS) do x[k] = e[k] end
if p then x.kz, x.push = p.kz, p.push end
return x
end
function SP2.push_write(base)
local bd = broadcast_defaults
SP2.fk_push_on = SP2.on(bd.fk_push, bd.mix_fk_push)
SP2.corner_push_on = SP2.on(bd.corner_push, bd.mix_corner_push)
local function u32(off) return memory.unpack("u32", memory.read(base + off, 4)) end
local air = u32(real.sp_state) ~= 0 and u32(real.sp_view)
for _, id in ipairs({ 23, 68 }) do
if id ~= air then SP2.write_view(base, id, setpiece_view_rows[id], SP2.push_extra(id, SP2.fk_push_on and SP2.FK_PUSH)) end
end
for _, id in ipairs({ 1, 10, 82 }) do
if id ~= air then SP2.write_view(base, id, setpiece_view_rows[id], SP2.push_extra(id, SP2.corner_push_on and SP2.CORNER_PUSH)) end
end
end
local function build_setpiece(base)
local a = broadcast_assembler(base, real.sp_code)
local function fconst(value)
a:emit("b8"); a:bytes(memory.pack("f", value)); a:emit("66 0f 6e e0")
end
local function now_minus(field)
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", field)
end
local function elapsed_at_least(field, ms, label)
now_minus(field); a:emit("49 81 fb"); a:bytes(memory.pack("u32", ms)); a:j("0f 83", label)
end
local function roll(chance, fail)
a:emit("0f 31 69 c0 b1 79 37 9e c1 e8 07 31 d2 41 b9 64 00 00 00 41 f7 f1")
a:rip("89 15", real.sp_roll)
if type(chance) == "table" then
a:emit("83 fa"); a:bytes(string.char(chance[1]))
else
a:rip("3b 15", chance)
end
a:j("0f 83", fail)
end
local function set_view(id) a:u32(real.sp_view, id) end
local rand_count = 0
local function rand100(mult)
a:emit("0f 31 69 c0"); a:bytes(memory.pack("u32", mult)); a:emit("c1 e8 0a 31 d2 41 b9 64 00 00 00 41 f7 f1")
end
local function rand_mod(mult, field)
rand_count = rand_count + 1
a:emit("0f 31 69 c0"); a:bytes(memory.pack("u32", mult)); a:emit("c1 e8 0a 31 d2")
a:rip("44 8b 0d", field); a:emit("45 85 c9"); a:j("0f 85", "rmod_ok" .. rand_count)
a:emit("41 b9 01 00 00 00")
a:mark("rmod_ok" .. rand_count)
a:emit("41 f7 f1")
end
local function cut_bookkeeping()
a:u32(real.style_state, 0); a:u32(real.sp_aim_valid, 0)
a:rip("4c 8b 1d", real.now); a:emit("49 81 c3 2c 01 00 00"); a:rip("4c 89 1d", real.cut_until)
a:u32(real.snap_pending, 1)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.vstart)
end
local activate_count = 0
local function activate()
a:u32(real.sp_state, 3)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.sp_astart)
a:rip("ff 05", real.sp_count)
a:emit("66 0f 7e c0 c1 e8 1f 41 b9 02 00 00 00 41 29 c1")
a:rip("44 89 0d", real.sp_side)
a:u32(real.sp_aim_valid, 0)
a:emit("0f 31 69 c0 b1 79 37 9e c1 e8 03"); a:rip("89 05", real.sp_pick)
a:u32(real.sp_hold_ms, 0)
a:rip("8b 05", real.sp_hold_mode); a:emit("83 f8 02"); a:j("0f 85", "hold_have_" .. activate_count)
a:rip("8b 05", real.sp_pick); a:emit("c1 e8 10 0f b6 c0 6b c0 64 c1 e8 08")
a:rip("3b 05", real.w_hold); a:emit("0f 92 c0 0f b6 c0")
a:mark("hold_have_" .. activate_count)
a:emit("85 c0"); a:j("0f 84", "hold_done_" .. activate_count)
a:u32(real.sp_hold_ms, 450)
a:mark("hold_done_" .. activate_count)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.vstart)
a:u32(real.kick_done, 0)
activate_count = activate_count + 1
end
local function handback() a:u32(real.sp_cutout, 1) end
local scan_n = 0
local function scan_nearest(cx, cz, lo, hi, maxd2, out)
scan_n = scan_n + 1
local L = "sn" .. scan_n .. "_"
a:emit("ba ff ff ff ff")
a:rip("4c 8b 0d", real.players); a:emit("4d 85 c9"); a:j("0f 84", L .. "done")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", L .. "done")
a:emit("51 b8"); a:bytes(memory.pack("f", maxd2)); a:rip("89 05", real.cu_best)
a:emit("b9"); a:bytes(memory.pack("u32", lo))
a:mark(L .. "scan")
a:emit("4d 8b 1c c9 49 81 fb 00 00 01 00"); a:j("0f 82", L .. "next")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", L .. "next")
a:emit("4d 39 13"); a:j("0f 85", L .. "next")
a:emit("f3 41 0f 10 a3 24 06 00 00 f3 41 0f 10 ab 2c 06 00 00")
a:emit("0f 2e e4"); a:j("0f 8a", L .. "next")
a:emit("0f 2e ed"); a:j("0f 8a", L .. "next")
a:rip("f3 0f 5c 25", cx); a:emit("f3 0f 59 e4")
a:rip("f3 0f 5c 2d", cz); a:emit("f3 0f 59 ed f3 0f 58 e5")
a:rip("0f 2f 25", real.cu_best); a:j("0f 83", L .. "next")
a:rip("f3 0f 11 25", real.cu_best); a:emit("89 ca")
a:mark(L .. "next")
a:emit("ff c1 81 f9"); a:bytes(memory.pack("u32", hi)); a:j("0f 82", L .. "scan")
a:emit("59")
a:mark(L .. "done")
if out then a:rip("89 15", out) end
end
local function slot_read(slot, xf, zf, fail)
if slot == "edx" then
elseif type(slot) == "number" and slot < 22 then
a:emit("ba"); a:bytes(memory.pack("u32", slot))
else
a:rip("8b 15", slot)
end
a:emit("83 fa 15"); a:j("0f 87", fail)
a:rip("4c 8b 0d", real.players); a:emit("4d 85 c9"); a:j("0f 84", fail)
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", fail)
a:emit("4d 8b 1c d1 49 81 fb 00 00 01 00"); a:j("0f 82", fail)
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", fail)
a:emit("4d 39 13"); a:j("0f 85", fail)
a:emit("f3 41 0f 10 a3 24 06 00 00 0f 2e e4"); a:j("0f 8a", fail)
a:emit("f3 41 0f 10 ab 2c 06 00 00 0f 2e ed"); a:j("0f 8a", fail)
if xf then a:rip("f3 0f 11 25", xf) end
if zf then a:rip("f3 0f 11 2d", zf) end
if xf == real.cu_px then a:rip("4c 89 1d", real.cu_pobj) end
end
local function cu_armed(fail)
a:rip("8b 05", real.cu_pending); a:emit("85 c0"); a:j("0f 84", fail)
a:rip("3b 05", real.cu_seq); a:j("0f 85", fail)
end
local cu_load_n = 0
local function cu_load(fail)
cu_load_n = cu_load_n + 1
local L = "cul" .. cu_load_n .. "_"
a:rip("8b 05", real.cu_idx); a:rip("3b 05", real.cu_n); a:j("0f 83", fail)
a:emit("83 f8 05"); a:j("0f 87", fail)
a:rip("4c 8d 1d", real.cu_slots); a:emit("41 8b 14 83")
slot_read("edx", real.cu_px, real.cu_pz, fail)
a:rip("8b 05", real.cu_idx)
a:rip("4c 8d 1d", real.cu_slots); a:emit("41 8b 14 83"); a:rip("89 15", real.cu_slot); a:rip("89 15", real.sp_slot)
a:rip("4c 8d 1d", real.cu_gss); a:emit("41 8b 14 83"); a:rip("89 15", real.cu_gs)
a:rip("4c 8d 1d", real.cu_lens); a:emit("41 8b 14 83"); a:rip("89 15", real.cu_len)
a:rip("4c 8d 1d", real.cu_views); a:emit("41 8b 14 83")
a:emit("83 fa 5f"); a:j("0f 87", fail)
a:rip("4c 8d 1d", real.sp_views); a:emit("41 89 d1 41 c1 e1 07 4d 01 d9")
a:emit("41 83 79 48 00"); a:j("0f 84", L .. "view")
a:rip("8b 05", real.cu_pz); a:emit("85 c0"); a:j("0f 89", L .. "view")
a:emit("41 8b 51 4c")
a:mark(L .. "view")
a:rip("89 15", real.sp_view)
end
a:u32(real.sp_forced, 0)
a:u32(real.sp_cutout, 0)
a:emit("48 8b 81 98 01 00 00 48 3d 00 00 01 00"); a:j("0f 86", "phase_unknown")
a:rip("48 89 05", real.sp_ms)
a:emit("8b 90 68 11 00 00"); a:rip("89 15", real.ms_half)
a:emit("8b 90 54 15 00 00"); a:rip("89 15", real.ms_kind)
a:emit("8b 80 6c 11 00 00"); a:j("e9", "phase_store")
a:mark("phase_unknown"); a:rip("48 c7 05", real.sp_ms, "\0\0\0\0"); a:emit("b8 ff ff ff ff")
a:rip("89 05", real.ms_half); a:rip("89 05", real.ms_kind)
a:mark("phase_store")
a:rip("8b 15", real.sp_phase); a:rip("89 15", real.cu_prev_phase)
a:rip("89 05", real.sp_phase)
a:rip("e8", real.ext_ko); a:emit("85 c0"); a:j("0f 85", "ret0")
a:rip("8b 05", real.sp_phase)
a:emit("83 f8 03"); a:j("0f 85", "probe_done")
a:rip("83 3d", real.sp_kind, "\x05"); a:j("0f 82", "probe_done")
a:rip("83 3d", real.sp_kind, "\x07"); a:j("0f 87", "probe_done")
a:emit("48 8b 81 98 01 00 00 48 3d 00 00 01 00"); a:j("0f 86", "probe_done")
a:emit("56 57 51 48 8d b0 00 10 00 00"); a:rip("48 8d 3d", real.probe_buf)
a:emit("b9 2e 00 00 00 f3 48 a5 59 5f 5e")
a:rip("ff 05", real.probe_seq)
a:rip("8b 05", real.sp_kind); a:rip("89 05", real.probe_kind)
a:mark("probe_done")
a:emit("4c 8b 89 48 01 00 00 49 81 f9 00 00 01 00"); a:j("0f 86", "idle_reset")
a:emit("f3 41 0f 10 81 88 00 00 00 f3 41 0f 10 89 8c 00 00 00 f3 41 0f 10 91 90 00 00 00")
for _, r in ipairs({"c0", "c9", "d2"}) do a:emit("0f 2e " .. r); a:j("0f 8a", "idle_reset") end
fconst(128)
a:emit("0f 2f c4"); a:j("0f 87", "idle_reset")
a:emit("0f 2f d4"); a:j("0f 87", "idle_reset")
fconst(-128)
a:emit("0f 2f c4"); a:j("0f 82", "idle_reset")
a:emit("0f 2f d4"); a:j("0f 82", "idle_reset")
fconst(8); a:emit("0f 2f cc"); a:j("0f 86", "ball_y_ok")
a:rip("83 3d", real.sp_phase, "\x02"); a:j("0f 84", "ball_y_8")
a:rip("e8", real.ext_sw_hi); a:emit("85 c0"); a:j("0f 84", "idle_reset")
a:mark("ball_y_8")
a:emit("0f 28 cc")
a:mark("ball_y_ok")
fconst(-1); a:emit("0f 2f cc"); a:j("0f 82", "idle_reset")
a:rip("f3 0f 11 05", real.sp_bx); a:rip("f3 0f 11 15", real.sp_bz)
a:rip("f3 0f 11 0d", real.cu_by)
a:emit("0f 28 e0"); a:rip("f3 0f 5c 25", real.sp_ax); a:emit("f3 0f 59 e4")
a:emit("0f 28 ea"); a:rip("f3 0f 5c 2d", real.sp_az); a:emit("f3 0f 59 ed f3 0f 58 ec")
a:emit("45 31 d2"); fconst(2.25); a:emit("0f 2f ec"); a:j("0f 87", "anchor_far")
a:emit("41 ba 01 00 00 00")
a:mark("anchor_far")
a:emit("66 0f 7e c0 25 ff ff ff 7f 66 0f 6e d8")
a:emit("66 0f 7e d0 25 ff ff ff 7f 66 0f 6e e8")
a:rip("83 3d", real.sp_phase, "\x02"); a:j("0f 84", "cut_out")
fconst(34.4); a:emit("0f 2f ec"); a:j("0f 87", "cut_out")
fconst(52.9); a:emit("0f 2f dc"); a:j("0f 86", "cut_done")
a:mark("cut_out")
a:rip("83 3d", real.sp_state, "\x04"); a:j("0f 85", "co_not_hold")
a:rip("83 3d", real.sp_kind, "\x05"); a:j("0f 82", "cut_do")
a:rip("83 3d", real.sp_kind, "\x07"); a:j("0f 84", "cut_done")
a:rip("4c 8d 1d", real.sp_views); a:rip("8b 05", real.sp_view)
a:emit("c1 e0 07 41 83 3c 03 00"); a:j("0f 84", "cut_done")
a:emit("0f 28 e3"); a:rip("f3 0f 5c 25", real.gl_x); a:rip("f3 0f 5f 25", real.gl_zero)
a:rip("f3 0f 59 25", real.gl_flare); a:rip("f3 0f 58 25", real.gl_post)
a:emit("0f 2f ec"); a:j("0f 87", "co_kick_end")
a:rip("0f 2f 0d", real.gl_bar); a:j("0f 87", "co_kick_end")
fconst(52.0); a:emit("0f 2f dc"); a:j("0f 82", "co_kick_end")
a:j("e9", "cut_done")
a:mark("co_kick_end")
a:rip("e8", real.ext_kick_end); a:emit("85 c0"); a:j("0f 84", "cut_done")
handback()
a:u32(real.sp_state, 0); a:u32(real.sp_kind, 0)
a:j("e9", "cut_done")
a:mark("co_not_hold")
a:rip("83 3d", real.sp_state, "\x03"); a:j("0f 85", "cut_do")
a:rip("83 3d", real.sp_kind, "\x08"); a:j("0f 84", "cut_done")
a:mark("cut_do")
handback()
a:mark("cut_done")
a:rip("8b 05", real.sp_throw); a:rip("0b 05", real.sp_corner); a:rip("0b 05", real.sp_mid)
a:rip("0b 05", real.early_chance); a:rip("0b 05", real.sp_box)
a:rip("0b 05", real.gk_chance); a:rip("0b 05", real.fk_chance); a:rip("0b 05", real.pk_chance)
a:rip("0b 05", real.cu_chance)
a:j("0f 84", "idle_reset")
a:emit("45 31 c0")
fconst(50.0); a:emit("0f 2f dc"); a:j("0f 82", "throw_test")
fconst(31.0); a:emit("0f 2f ec"); a:j("0f 82", "zone_done")
a:emit("41 b8 02 00 00 00"); a:j("e9", "zone_done")
a:mark("throw_test")
fconst(33.0); a:emit("0f 2f ec"); a:j("0f 82", "zone_done")
a:emit("41 b8 01 00 00 00")
a:mark("zone_done")
a:emit("41 83 f8 02"); a:j("0f 85", "zk_ok")
a:rip("83 3d", real.ms_kind, "\x02"); a:j("0f 85", "zk_ok")
a:emit("41 b8 01 00 00 00")
a:mark("zk_ok")
a:emit("41 83 f8 01"); a:j("0f 85", "not_throw")
a:rip("83 3d", real.sp_throw, "\0"); a:j("0f 85", "kind_ok")
a:emit("45 31 c0"); a:j("e9", "kind_ok")
a:mark("not_throw")
a:emit("41 83 f8 02"); a:j("0f 85", "kind_ok")
a:rip("83 3d", real.sp_corner, "\0"); a:j("0f 85", "kind_ok")
a:rip("83 3d", real.sp_box, "\0"); a:j("0f 85", "kind_ok")
a:emit("45 31 c0")
a:mark("kind_ok")
a:emit("45 85 c0"); a:j("0f 85", "kind_new_done")
fconst(0.4); a:emit("0f 2f cc"); a:j("0f 87", "kind_new_done")
fconst(32.5); a:emit("0f 2f ec"); a:j("0f 87", "kind_new_done")
fconst(0.3); a:emit("0f 2f dc"); a:j("0f 83", "not_kickoff")
a:emit("0f 2f ec"); a:j("0f 82", "kind_new_done")
a:mark("not_kickoff")
fconst(40.5); a:emit("0f 2f dc"); a:j("0f 82", "not_pen")
fconst(42.6); a:emit("0f 2f dc"); a:j("0f 87", "not_pen")
fconst(0.6); a:emit("0f 2f ec"); a:j("0f 87", "not_pen")
a:rip("83 3d", real.pk_chance, "\0"); a:j("0f 84", "kind_new_done")
a:emit("41 b8 07 00 00 00"); a:j("e9", "kind_new_done")
a:mark("not_pen")
fconst(45.5); a:emit("0f 2f dc"); a:j("0f 82", "not_gk")
fconst(9.5); a:emit("0f 2f ec"); a:j("0f 87", "not_gk")
a:rip("83 3d", real.gk_chance, "\0"); a:j("0f 84", "kind_new_done")
a:emit("41 b8 05 00 00 00"); a:j("e9", "kind_new_done")
a:mark("not_gk")
fconst(50.0); a:emit("0f 2f dc"); a:j("0f 83", "kind_new_done")
a:rip("83 3d", real.fk_chance, "\0"); a:j("0f 84", "kind_new_done")
a:emit("41 b8 06 00 00 00")
a:mark("kind_new_done")
a:rip("83 3d", real.sp_phase, "\x03"); a:j("0f 85", "ko_not")
a:emit("45 85 c0"); a:j("0f 85", "ko_not")
a:rip("83 3d", real.ko_cu, "\0"); a:j("0f 84", "ko_not")
a:rip("83 3d", real.ko_on, "\0"); a:j("0f 85", "dead")
fconst(0.3); a:emit("0f 2f dc"); a:j("0f 83", "ko_not")
a:emit("0f 2f ec"); a:j("0f 83", "ko_not")
a:rip("83 3d", real.ko_go, "\0"); a:j("0f 85", "ko_new")
a:rip("83 3d", real.sp_state, "\0"); a:j("0f 84", "ret0")
handback()
a:u32(real.sp_state, 0); a:u32(real.sp_kind, 0)
a:j("e9", "ret0")
a:mark("ko_new")
a:u32(real.ko_go, 0); a:u32(real.ko_on, 1)
a:rip("83 3d", real.sp_state, "\0"); a:j("0f 84", "ko_clear")
handback()
a:mark("ko_clear")
a:u32(real.sp_state, 0); a:u32(real.sp_kind, 0)
a:j("e9", "dead")
a:mark("ko_not")
a:rip("83 3d", real.ko_on, "\0"); a:j("0f 84", "ko_off")
a:rip("83 3d", real.sp_phase, "\x01"); a:j("0f 85", "ko_off")
a:rip("83 3d", real.sp_kind, "\x08"); a:j("0f 85", "ko_off")
a:rip("83 3d", real.sp_state, "\x03"); a:j("0f 85", "ko_off")
a:rip("4c 8b 1d", real.now); a:emit("49 81 c3"); a:bytes(memory.pack("u32", 200)); a:rip("4c 89 1d", real.ko_hold)
a:mark("ko_off")
a:u32(real.ko_on, 0)
a:rip("8b 05", real.sp_state)
a:rip("83 3d", real.sp_phase, "\x03"); a:j("0f 84", "restart")
a:rip("83 3d", real.sp_phase, "\x01"); a:j("0f 84", "live")
a:rip("83 3d", real.sp_phase, "\x02"); a:j("0f 84", "dead")
a:j("e9", "idle_reset")
a:mark("restart")
a:u32(real.cu_pending, 0)
a:rip("83 3d", real.own_throw, "\0"); a:j("0f 84", "grace_ask")
a:rip("8b 05", real.sp_bz); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 33.0)); a:j("0f 82", "grace_ask")
a:rip("8b 05", real.sp_bx); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 50.0)); a:j("0f 83", "grace_ask")
a:rip("e8", real.ext_own); a:emit("83 f8 02"); a:j("0f 84", "grace_done")
a:mark("grace_ask")
a:rip("e8", real.ext_cu_grace); a:emit("85 c0"); a:j("0f 85", "force")
a:mark("grace_done")
a:rip("8b 05", real.sp_state)
a:rip("83 3d", real.sp_kind, "\x08"); a:j("0f 84", "restart_early")
a:rip("83 3d", real.sp_kind, "\x09"); a:j("0f 84", "restart_early")
a:rip("83 3d", real.sp_kind, "\x04"); a:j("0f 84", "restart_early")
a:rip("83 3d", real.sp_kind, "\x03"); a:j("0f 85", "restart_kind_ok")
a:mark("restart_early")
a:rip("83 3d", real.sp_kind, "\x08"); a:j("0f 85", "re_not_cu")
a:emit("83 f8 03"); a:j("0f 85", "re_not_cu")
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.cu_ended)
a:j("e9", "end_shot")
a:mark("re_not_cu")
a:emit("83 f8 03"); a:j("0f 84", "end_shot")
a:u32(real.sp_state, 0); a:emit("31 c0")
a:mark("restart_kind_ok")
a:emit("83 f8 03"); a:j("0f 84", "held")
a:emit("83 f8 02"); a:j("0f 84", "ret0")
a:emit("83 f8 01"); a:j("0f 84", "settling")
a:j("e9", "idle")
a:mark("held")
elapsed_at_least(real.sp_astart, 30000, "end_lock")
a:rip("83 3d", real.sp_kind, "\x05"); a:j("0f 83", "seq_held")
a:rip("83 3d", real.sp_kind, "\x02"); a:j("0f 85", "force")
a:rip("e8", real.ext_cpl_step); a:emit("83 f8 02"); a:j("0f 84", "end_lock")
a:j("e9", "force")
a:mark("seq_held")
a:rip("83 3d", real.kick_done, "\0"); a:j("0f 85", "force")
a:rip("4c 8d 15", real.seq_tables); a:rip("8b 05", real.variant); a:emit("c1 e0 06 49 01 c2")
now_minus(real.kick_base); a:emit("41 8b 42 3c 49 39 c3"); a:j("0f 8d", "seq_kick")
now_minus(real.vstart); a:rip("8b 05", real.seq_len); a:emit("49 39 c3"); a:j("0f 82", "force")
now_minus(real.kick_base); a:emit("49 81 c3"); a:bytes(memory.pack("u32", 1500))
a:emit("41 8b 42 3c 49 39 c3"); a:j("0f 8d", "seq_kick")
a:mark("seq_pick")
a:rip("4c 8d 15", real.seq_tables); a:rip("8b 05", real.variant); a:emit("c1 e0 06 49 01 c2")
rand100(0x2c1b3c6d)
a:emit("31 c9")
a:mark("pk_loop")
a:emit("41 8b 44 8a 18 85 c0"); a:j("0f 84", "pk_wrap")
a:emit("39 c2"); a:j("0f 82", "pk_found")
a:emit("ff c1 83 f9 06"); a:j("0f 82", "pk_loop")
a:mark("pk_wrap")
a:emit("31 c9")
a:mark("pk_found")
a:emit("41 8b 04 8a 85 c0"); a:j("0f 84", "seq_kick")
a:emit("83 f8 1d"); a:j("0f 85", "pk_box_ok")
a:rip("83 3d", real.box_ok, "\0"); a:j("0f 84", "pk_again")
a:mark("pk_box_ok")
a:rip("3b 05", real.sp_view); a:j("0f 85", "pk_ok")
a:mark("pk_again")
a:emit("ff c1 83 f9 06"); a:j("0f 83", "pk_first")
a:emit("41 83 7c 8a 18 00"); a:j("0f 85", "pk_take")
a:mark("pk_first")
a:emit("31 c9")
a:mark("pk_take")
a:emit("41 8b 04 8a 85 c0"); a:j("0f 84", "seq_kick")
a:mark("pk_ok")
a:rip("4c 8d 1d", real.sp_views); a:emit("89 c1 c1 e1 07 4c 01 d9")
a:emit("83 79 48 00"); a:j("0f 84", "pk_side_ok")
a:rip("8b 15", real.sp_az); a:emit("85 d2"); a:j("0f 89", "pk_side_ok")
a:emit("8b 41 4c")
a:mark("pk_side_ok")
a:rip("3b 05", real.sp_view); a:j("0f 84", "pk_same")
a:rip("89 05", real.sp_view)
a:rip("83 3d", real.seq_first, "\0"); a:j("0f 84", "pk_cut")
a:u32(real.seq_first, 0)
a:j("e9", "pk_len")
a:mark("pk_cut")
cut_bookkeeping()
a:mark("pk_len")
a:rip("e8", real.ext_seq_new)
a:j("e9", "force")
a:mark("pk_same")
a:rip("e8", real.ext_seq_same)
a:j("e9", "force")
a:mark("seq_kick")
a:rip("8b 05", real.kick_view); a:emit("85 c0"); a:j("0f 84", "seq_handback")
a:u32(real.kick_done, 1)
a:rip("3b 05", real.sp_view); a:j("0f 84", "force")
a:rip("89 05", real.sp_view)
a:rip("83 3d", real.seq_first, "\0"); a:j("0f 84", "kick_cut")
a:u32(real.seq_first, 0)
a:j("e9", "force")
a:mark("kick_cut")
cut_bookkeeping()
a:j("e9", "force")
a:mark("seq_handback")
a:rip("83 3d", real.sp_kind, "\x07"); a:j("0f 84", "end_lock")
a:u32(real.glide_arm, 2)
a:mark("end_lock")
handback()
a:mark("lock")
a:u32(real.sp_state, 2); a:j("e9", "ret0")
a:mark("settling")
a:emit("45 85 c0"); a:j("0f 84", "idle_reset")
a:rip("44 3b 05", real.sp_kind); a:j("0f 85", "anchor")
a:emit("45 85 d2"); a:j("0f 84", "anchor")
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.cu_ended)
a:emit("48 3d"); a:bytes(memory.pack("u32", 1000)); a:j("0f 82", "dwell_ok")
now_minus(real.sp_start); a:rip("8b 05", real.sp_dwell)
a:emit("41 83 f8 05"); a:j("0f 82", "dwell_have")
a:rip("8b 05", real.dwell_new)
a:emit("41 83 f8 07"); a:j("0f 85", "dwell_have")
a:rip("8b 05", real.dwell_pk)
a:mark("dwell_have")
a:emit("49 39 c3"); a:j("0f 82", "ret0")
a:mark("dwell_ok")
a:emit("41 83 f8 05"); a:j("0f 83", "new_kind")
a:emit("41 83 f8 02"); a:j("0f 84", "corner_roll")
a:rip("83 3d", real.own_throw, "\0"); a:j("0f 84", "own_ok")
a:rip("e8", real.ext_own); a:emit("85 c0"); a:j("0f 84", "ret0")
a:emit("83 f8 02"); a:j("0f 84", "lock")
a:mark("own_ok")
a:rip("8b 05", real.sp_throw); a:rip("89 05", real.sp_chance)
roll(real.sp_chance, "lock")
a:j("e9", "rolled")
a:mark("corner_roll")
a:u32(real.sp_corner_go, 0); a:u32(real.sp_box_go, 0)
a:rip("8b 05", real.sp_corner); a:rip("89 05", real.sp_chance)
roll(real.sp_chance, "corner_no")
a:u32(real.sp_corner_go, 1)
a:mark("corner_no")
a:emit("0f 31 69 c0 6b ca eb 85 c1 e8 0b 31 d2 41 b9 64 00 00 00 41 f7 f1")
a:rip("3b 15", real.sp_box); a:j("0f 83", "box_no")
a:u32(real.sp_box_go, 1)
a:mark("box_no")
a:rip("8b 05", real.sp_corner_go); a:rip("0b 05", real.sp_box_go); a:j("0f 84", "lock")
a:mark("rolled")
activate()
a:u32(real.sp_boxstage, 0)
a:emit("66 0f 7e d0 c1 e8 1f 41 89 c1")
a:emit("41 83 f8 02"); a:j("0f 85", "throw_view")
a:rip("e8", real.ext_cpl_start); a:emit("85 c0"); a:j("0f 85", "lock")
a:j("e9", "force")
a:mark("throw_view")
a:emit("45 85 c9"); a:j("0f 84", "near_throw")
a:rip("8b 05", real.far_view); a:emit("85 c0"); a:j("0f 85", "far_view_have")
a:emit("b8 05 00 00 00")
a:mark("far_view_have")
a:rip("89 05", real.sp_view); a:j("e9", "force")
a:mark("near_throw")
a:rip("83 3d", real.sp_mid, "\x01"); a:j("0f 85", "no_halfway")
fconst(25.0); a:emit("0f 2f dc"); a:j("0f 87", "no_halfway")
set_view(4); a:j("e9", "force")
a:mark("no_halfway")
a:rip("8b 05", real.sp_close); a:emit("83 f8 03"); a:j("0f 85", "angle_have")
a:rip("8b 05", real.sp_pick); a:emit("c1 e8 08 0f b6 c0 6b c0 64 c1 e8 08")
a:rip("8b 15", real.w_line); a:emit("39 d0"); a:j("0f 82", "angle_line")
a:rip("03 15", real.w_behind); a:emit("39 d0"); a:j("0f 82", "angle_behind")
a:emit("b8 02 00 00 00"); a:j("e9", "angle_have")
a:mark("angle_line"); a:emit("31 c0"); a:j("e9", "angle_have")
a:mark("angle_behind"); a:emit("b8 01 00 00 00")
a:mark("angle_have")
a:emit("83 f8 01"); a:j("0f 85", "not_behind")
set_view(2); a:j("e9", "force")
a:mark("not_behind")
a:emit("83 f8 02"); a:j("0f 85", "line_view")
a:rip("0f 2f 1d", real.walk_minx); a:j("0f 82", "walk_far")
set_view(11); a:j("e9", "force")
a:mark("walk_far")
set_view(2); a:j("e9", "force")
a:mark("line_view")
set_view(3)
fconst(33.0); a:emit("0f 2f dc"); a:j("0f 86", "force")
set_view(9); a:j("e9", "force")
a:mark("new_kind")
a:rip("e8", real.xo_code); a:emit("85 c0"); a:j("0f 84", "ret0")
a:emit("83 f8 02"); a:j("0f 84", "lock")
a:emit("66 0f 7e c0 25 00 00 00 80 0d 00 00 52 42 66 0f 6e e0")
a:rip("f3 0f 11 25", real.goal_x)
a:u32(real.variant, 0)
a:emit("41 83 f8 05"); a:j("0f 84", "new_roll")
a:u32(real.variant, 4)
a:emit("41 83 f8 07"); a:j("0f 84", "new_roll")
a:u32(real.variant, 3); a:u32(real.fk_unknown, 1); a:u32(real.taker_slot, 0xffffffff)
now_minus(real.sp_start); a:rip("44 89 1d", real.fk_wait)
a:rip("4c 8b 0d", real.players); a:emit("4d 85 c9"); a:j("0f 84", "fk_classed")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", "fk_classed")
fconst(400.0); a:emit("0f 28 cc")
a:emit("ba ff ff ff ff 31 c9")
a:mark("tk_scan")
a:emit("4d 8b 1c c9 49 81 fb 00 00 01 00"); a:j("0f 82", "tk_next")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", "tk_next")
a:emit("4d 39 13"); a:j("0f 85", "tk_next")
a:emit("f3 41 0f 10 a3 24 06 00 00 f3 41 0f 10 ab 2c 06 00 00")
a:emit("0f 2e e4"); a:j("0f 8a", "tk_next")
a:emit("0f 2e ed"); a:j("0f 8a", "tk_next")
a:emit("f3 0f 5c e0 f3 0f 59 e4 f3 0f 5c ea f3 0f 59 ed f3 0f 58 e5")
a:emit("0f 2f e1"); a:j("0f 83", "tk_next")
a:emit("0f 28 cc 89 ca")
a:mark("tk_next")
a:emit("ff c1 83 f9 16"); a:j("0f 82", "tk_scan")
a:rip("f3 0f 11 0d", real.fk_d2)
a:emit("83 fa ff"); a:j("0f 84", "tk_wait")
fconst(42.25); a:emit("0f 2f cc"); a:j("0f 86", "tk_found")
a:mark("tk_wait")
now_minus(real.sp_start); a:emit("49 81 fb"); a:bytes(memory.pack("u32", 3000)); a:j("0f 82", "ret0")
a:j("e9", "fk_classed")
a:mark("tk_found")
a:rip("89 15", real.taker_slot)
a:emit("31 c9 83 fa 0b"); a:j("0f 82", "tk_team")
a:emit("b9 0b 00 00 00")
a:mark("tk_team")
a:emit("4d 8b 1c c9 49 81 fb 00 00 01 00"); a:j("0f 82", "fk_classed")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", "fk_classed")
a:emit("4d 39 13"); a:j("0f 85", "fk_classed")
a:emit("f3 41 0f 10 a3 24 06 00 00 0f 2e e4"); a:j("0f 8a", "fk_classed")
a:emit("0f 28 ec f3 0f 5c e8 66 0f 7e e8 89 c1 81 e1 ff ff ff 7f 81 f9 00 00 80 3f")
a:j("0f 83", "fk_dir")
a:emit("66 0f 7e e0")
a:mark("fk_dir")
a:emit("25 00 00 00 80 35 00 00 00 80 0d 00 00 52 42 66 0f 6e e0")
a:rip("f3 0f 11 25", real.goal_x)
a:u32(real.fk_unknown, 0)
a:rip("f3 0f 10 2d", real.goal_x); a:emit("f3 0f 5c e8 66 0f 7e e8 25 ff ff ff 7f 66 0f 6e e8")
fconst(55.0); a:emit("0f 2f ec"); a:j("0f 86", "fk_not_own")
a:emit("66 0f 7e d0 25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 24.0)); a:j("0f 83", "fk_classed")
a:j("e9", "fk_classed")
a:mark("fk_not_own")
fconst(40.0); a:emit("0f 2f ec"); a:j("0f 87", "fk_classed")
a:emit("66 0f 7e d0 25 ff ff ff 7f 66 0f 6e e8")
a:u32(real.variant, 1)
fconst(18.0); a:emit("0f 2f ec"); a:j("0f 86", "fk_classed")
a:u32(real.variant, 2)
a:mark("fk_classed")
a:rip("83 3d", real.variant, "\x03"); a:j("0f 85", "new_roll")
a:emit("66 0f 7e d0 25 ff ff ff 7f 66 0f 6e e8"); fconst(24.0); a:emit("0f 2f ec"); a:j("0f 82", "fk_not_line")
a:u32(real.variant, 5); a:j("e9", "new_roll")
a:mark("fk_not_line")
a:rip("83 3d", real.fk_unknown, "\0"); a:j("0f 85", "new_roll")
a:rip("83 3d", real.fk_deep, "\0"); a:j("0f 84", "lock")
a:mark("new_roll")
a:rip("8b 05", real.gk_chance)
a:emit("41 83 f8 05"); a:j("0f 84", "new_chance")
a:rip("8b 05", real.pk_chance)
a:emit("41 83 f8 07"); a:j("0f 84", "new_chance")
a:rip("8b 05", real.fk_chance)
a:rip("83 3d", real.variant, "\x05"); a:j("0f 85", "new_chance")
a:rip("8b 05", real.fk_tl_chance)
a:mark("new_chance")
a:rip("89 05", real.sp_chance)
roll(real.sp_chance, "lock")
activate()
a:rip("4c 8b 1d", real.sp_start); a:rip("8b 05", real.dwell_new)
a:emit("41 83 f8 07"); a:j("0f 85", "kb_have")
a:rip("8b 05", real.dwell_pk)
a:mark("kb_have")
a:emit("49 01 c3")
a:emit("41 83 f8 06"); a:j("0f 85", "kb_store")
a:rip("83 3d", real.fk_unknown, "\0"); a:j("0f 84", "kb_store")
a:rip("4c 8b 1d", real.now)
a:mark("kb_store")
a:rip("4c 89 1d", real.kick_base)
a:emit("0f 28 e0"); a:rip("f3 0f 5c 25", real.goal_x)
a:emit("0f 28 ea 0f 28 cc f3 0f 59 cc 0f 28 dd f3 0f 59 dd f3 0f 58 cb f3 0f 51 c9")
a:rip("f3 0f 11 0d", real.gdist)
a:emit("66 0f 7e c8 3d 00 00 00 3f"); a:j("0f 82", "axes_default")
a:emit("f3 0f 5e e1 f3 0f 5e e9")
a:j("e9", "axes_store")
a:mark("axes_default")
a:rip("8b 05", real.goal_x); a:emit("25 00 00 00 80 35 00 00 00 80 0d 00 00 80 3f 66 0f 6e e0 0f 57 ed")
a:mark("axes_store")
a:rip("f3 0f 11 25", real.ux); a:rip("f3 0f 11 2d", real.uz)
a:emit("66 0f 7e e0 89 c1 25 ff ff ff 7f"); a:rip("89 05", real.nz)
a:emit("66 0f 7e e8 81 e1 00 00 00 80 31 c8 35 00 00 00 80"); a:rip("89 05", real.nx)
a:rip("4c 8d 15", real.seq_tables); a:rip("8b 05", real.variant); a:emit("c1 e0 06 49 01 c2")
rand100(0x6c8e9cf5)
a:emit("41 8b 42 30 41 3b 52 38"); a:j("0f 83", "kick_set")
a:emit("41 8b 42 34")
a:mark("kick_set")
a:rip("e8", real.ext_kick)
a:rip("89 05", real.kick_view)
a:u32(real.sp_view, 0); a:u32(real.seq_first, 1)
a:j("e9", "seq_pick")
a:mark("idle")
a:emit("45 85 c0"); a:j("0f 84", "idle_reset")
a:mark("anchor")
a:rip("f3 0f 11 05", real.sp_ax); a:rip("f3 0f 11 15", real.sp_az)
a:rip("44 89 05", real.sp_kind)
a:u32(real.own_rd, 0)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.sp_start)
a:u32(real.sp_state, 1); a:j("e9", "ret0")
a:mark("live")
a:u32(real.cu_pending, 0); a:u32(real.fk_human, 0); a:u32(real.own_rd, 0)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.cu_last_live)
fconst(2.6); a:emit("0f 2f cc"); a:j("0f 87", "touch_done")
scan_nearest(real.sp_bx, real.sp_bz, 0, 22, 2.25)
a:emit("83 fa ff"); a:j("0f 84", "touch_done")
a:rip("3b 15", real.t_last); a:j("0f 84", "touch_same")
a:rip("8b 05", real.t_last); a:rip("89 05", real.t_prev); a:rip("89 15", real.t_last)
a:mark("touch_same")
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.t_time)
a:rip("8b 05", real.sp_bx); a:rip("89 05", real.t_bx)
a:rip("8b 05", real.sp_bz); a:rip("89 05", real.t_bz)
a:rip("4c 8b 1d", real.now)
a:emit("83 fa 0b"); a:j("0f 83", "touch_away")
a:rip("89 15", real.t_home); a:rip("4c 89 1d", real.t_home_time); a:j("e9", "touch_done")
a:mark("touch_away")
a:rip("89 15", real.t_away); a:rip("4c 89 1d", real.t_away_time)
a:mark("touch_done")
a:rip("e8", real.ext_touch)
a:rip("83 3d", real.sp_kind, "\x08"); a:j("0f 85", "live_not_cu")
a:rip("83 3d", real.sp_state, "\x03"); a:j("0f 85", "live_clear")
a:rip("4c 8b 1d", real.now); a:rip("4c 3b 1d", real.ko_hold); a:j("0f 83", "handback_now")
slot_read(real.cu_slot, real.cu_px, real.cu_pz, "handback_now")
a:j("e9", "force")
a:mark("live_not_cu")
now_minus(real.vel_time)
a:emit("49 83 fb 3c"); a:j("0f 82", "vel_done")
a:emit("49 81 fb 2c 01 00 00"); a:j("0f 87", "vel_reset")
fconst(1000.0); a:emit("f3 49 0f 2a eb f3 0f 5e e5")
a:emit("0f 28 e8"); a:rip("f3 0f 5c 2d", real.sp_px); a:emit("f3 0f 59 ec"); a:rip("f3 0f 11 2d", real.sp_vx)
a:emit("0f 28 ea"); a:rip("f3 0f 5c 2d", real.sp_pz); a:emit("f3 0f 59 ec"); a:rip("f3 0f 11 2d", real.sp_vz)
a:j("e9", "vel_store")
a:mark("vel_reset")
a:u32(real.sp_vx, 0); a:u32(real.sp_vz, 0)
a:mark("vel_store")
a:rip("f3 0f 11 05", real.sp_px); a:rip("f3 0f 11 15", real.sp_pz)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.vel_time)
a:mark("vel_done")
a:rip("8b 05", real.sp_state)
a:rip("83 3d", real.sp_kind, "\x04"); a:j("0f 84", "live_early")
a:rip("83 3d", real.sp_kind, "\x03"); a:j("0f 85", "live_not_mid")
a:emit("85 c0"); a:j("0f 85", "live_mid")
a:mark("live_not_mid")
a:rip("83 3d", real.sp_kind, "\x09"); a:j("0f 84", "live_keeper")
a:emit("83 f8 04"); a:j("0f 84", "release_hold")
a:emit("83 f8 03"); a:j("0f 85", "live_clear")
a:rip("83 3d", real.sp_kind, "\x02"); a:j("0f 85", "rel_not_corner")
a:rip("83 3d", real.sp_view, string.char(SP2.CORNER_WIDE)); a:j("0f 84", "rel_cw_on")
set_view(SP2.CORNER_WIDE)
cut_bookkeeping()
a:j("e9", "force")
a:mark("rel_cw_on")
a:rip("8b 05", real.cw_hold); a:rip("89 05", real.sp_hold_ms)
a:u32(real.sp_state, 4)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.sp_release)
a:j("e9", "force")
a:mark("rel_not_corner")
a:rip("83 3d", real.sp_kind, "\x05"); a:j("0f 82", "rel_classic")
a:rip("4c 8d 1d", real.sp_views); a:rip("8b 05", real.sp_view)
a:emit("c1 e0 07 4c 01 d8")
a:emit("83 38 00"); a:j("0f 85", "rel_own_eye")
a:emit("83 78 30 04"); a:j("0f 85", "rel_own_eye")
a:rip("83 3d", real.sp_kind, "\x07"); a:j("0f 84", "rel_own_eye")
a:rip("83 3d", real.sp_kind, "\x06"); a:j("0f 85", "rel_gk_glide")
a:rip("83 3d", real.kick_done, "\x01"); a:j("0f 85", "rel_gk_glide")
a:u32(real.sp_hold_ms, 1); a:j("e9", "rel_classic")
a:mark("rel_gk_glide")
a:u32(real.glide_arm, 2); a:j("e9", "handback_now")
a:mark("rel_own_eye")
a:emit("8b 40 50 85 c0"); a:j("0f 84", "rel_classic")
a:rip("89 05", real.sp_hold_ms)
a:mark("rel_classic")
a:rip("e8", real.ext_rel)
a:rip("83 3d", real.sp_hold_ms, "\0"); a:j("0f 84", "handback_now")
a:u32(real.sp_state, 4)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.sp_release)
a:j("e9", "force")
a:mark("release_hold")
a:rip("83 3d", real.sp_phase, "\x02"); a:j("0f 84", "handback_now")
a:rip("83 3d", real.sp_kind, "\x06"); a:j("0f 82", "rh_keeper_done")
a:rip("83 3d", real.sp_kind, "\x07"); a:j("0f 83", "rh_keeper_done")
a:rip("4c 8b 1d", real.t_time); a:rip("4c 3b 1d", real.sp_release); a:j("0f 86", "rh_keeper_done")
a:rip("83 3d", real.t_last, "\0"); a:j("0f 84", "rh_keeper")
a:rip("83 3d", real.t_last, "\x0b"); a:j("0f 85", "rh_keeper_done")
a:mark("rh_keeper")
a:rip("e8", real.ext_kick_end); a:emit("85 c0"); a:j("0f 85", "handback_now")
a:mark("rh_keeper_done")
a:rip("e8", real.ext_rel_follow); a:emit("85 c0"); a:j("0f 85", "handback_now")
now_minus(real.sp_release); a:rip("8b 05", real.sp_hold_ms); a:emit("49 39 c3"); a:j("0f 83", "rh_expired")
a:j("e9", "force")
a:mark("rh_expired")
a:rip("e8", real.ext_kw); a:emit("85 c0"); a:j("0f 85", "force")
a:rip("83 3d", real.sp_kind, "\x07"); a:j("0f 84", "rh_ease")
a:rip("83 3d", real.sp_kind, "\x06"); a:j("0f 84", "rh_ease")
a:rip("83 3d", real.sp_kind, "\x02"); a:j("0f 85", "handback_now")
a:mark("rh_ease")
a:rip("4c 8d 1d", real.sp_views); a:rip("8b 05", real.sp_view)
a:emit("c1 e0 07 41 83 3c 03 00"); a:j("0f 85", "handback_now")
a:rip("83 3d", real.sp_kind, "\x02"); a:j("0f 84", "rh_ease_x")
a:rip("8b 05", real.sp_bx); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 52.0)); a:j("0f 87", "handback_now")
a:mark("rh_ease_x")
a:rip("8b 05", real.sp_bz); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 34.0)); a:j("0f 87", "handback_now")
a:u32(real.glide_arm, 1)
a:mark("handback_now")
handback()
a:mark("live_clear")
a:u32(real.sp_state, 0); a:u32(real.sp_kind, 0)
a:rip("83 3d", real.keeper_chance, "\0"); a:j("0f 84", "keeper_no")
a:rip("83 3d", real.frequency, "\0"); a:j("0f 84", "keeper_no")
a:rip("83 3d", real.active, "\0"); a:j("0f 85", "keeper_no")
a:rip("4c 8b 1d", real.now); a:rip("4c 3b 1d", real.keeper_block); a:j("0f 82", "keeper_no")
now_minus(real.wide); a:emit("49 81 fb"); a:bytes(memory.pack("u32", 2000)); a:j("0f 82", "keeper_no")
a:rip("8b 15", real.t_last); a:emit("85 d2"); a:j("0f 84", "keeper_who")
a:emit("83 fa 0b"); a:j("0f 85", "keeper_reset")
a:mark("keeper_who")
a:rip("8b 05", real.t_prev); a:emit("83 f8 15"); a:j("0f 87", "keeper_opp")
a:emit("83 f8 0b 0f 93 c0 83 fa 0b 0f 93 c4 38 e0"); a:j("0f 85", "keeper_won")
a:mark("keeper_opp")
a:emit("85 d2"); a:j("0f 85", "keeper_opp_home")
now_minus(real.t_away_time); a:j("e9", "keeper_opp_t")
a:mark("keeper_opp_home")
now_minus(real.t_home_time)
a:mark("keeper_opp_t")
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 6000)); a:j("0f 87", "keeper_reset")
a:mark("keeper_won")
slot_read("edx", real.cu_px, real.cu_pz, "keeper_reset")
a:emit("66 0f 7e e0 25 ff ff ff 7f 66 0f 6e e0"); a:emit("0f 28 dc")
fconst(35.5); a:emit("0f 2f dc"); a:j("0f 82", "keeper_reset_x")
a:emit("66 0f 7e e8 25 ff ff ff 7f 66 0f 6e e8"); fconst(21.0); a:emit("0f 2f ec"); a:j("0f 87", "keeper_reset_x")
a:rip("f3 0f 10 25", real.cu_px); a:emit("f3 0f 5c e0 f3 0f 59 e4")
a:rip("f3 0f 10 2d", real.cu_pz); a:emit("f3 0f 5c ea f3 0f 59 ed f3 0f 58 ec")
fconst(1.96); a:emit("0f 2f ec"); a:j("0f 87", "keeper_reset_x")
a:rip("8b 05", real.cu_by); a:emit("3d"); a:bytes(memory.pack("f", 0.5)); a:j("0f 82", "keeper_reset_x")
a:emit("3d"); a:bytes(memory.pack("f", 2.5)); a:j("0f 87", "keeper_reset_x")
a:emit("66 0f 7e c0 25 ff ff ff 7f 66 0f 6e d8")
a:rip("48 83 3d", real.keeper_since, "\0"); a:j("0f 85", "keeper_held")
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.keeper_since); a:j("e9", "keeper_no")
a:mark("keeper_held")
now_minus(real.keeper_since); a:emit("49 81 fb 58 02 00 00"); a:j("0f 82", "keeper_no")
a:rip("48 c7 05", real.keeper_since, "\0\0\0\0")
a:rip("8b 05", real.keeper_chance); a:rip("89 05", real.sp_chance)
roll(real.sp_chance, "keeper_decline")
activate()
a:u32(real.sp_kind, 9)
a:rip("8b 05", real.t_last); a:rip("89 05", real.cu_slot); a:rip("89 05", real.sp_slot)
a:rip("8b 05", real.cu_px); a:emit("25 00 00 00 80 35 00 00 00 80 0d 00 00 80 3f")
a:rip("89 05", real.cu_gx); a:rip("89 05", real.cu_gs)
a:rip("8b 05", real.keeper_angle); a:emit("83 f8 03"); a:j("0f 85", "keeper_view")
rand100(0x5bd1e995)
a:emit("31 c0"); a:rip("3b 15", real.w_keeper_main); a:j("0f 82", "keeper_view")
a:rip("44 8b 0d", real.w_keeper_main); a:rip("44 03 0d", real.w_keeper_half)
a:emit("b8 01 00 00 00 44 39 ca"); a:j("0f 82", "keeper_view")
a:emit("b8 02 00 00 00")
a:mark("keeper_view")
a:emit("83 f8 01"); a:j("0f 85", "keeper_view_ok")
a:rip("8b 15", real.cu_px); a:emit("81 e2 ff ff ff 7f 81 fa"); a:bytes(memory.pack("f", 49.5))
a:j("0f 82", "keeper_view_ok")
a:emit("31 c0")
a:mark("keeper_view_ok")
a:emit("83 c0 2d"); a:rip("89 05", real.sp_view)
a:j("e9", "force")
a:mark("keeper_decline")
a:rip("4c 8b 1d", real.now); a:emit("49 81 c3 40 1f 00 00"); a:rip("4c 89 1d", real.keeper_block)
a:j("e9", "keeper_no")
a:mark("keeper_reset_x")
a:emit("66 0f 7e c0 25 ff ff ff 7f 66 0f 6e d8")
a:mark("keeper_reset")
a:rip("48 c7 05", real.keeper_since, "\0\0\0\0")
a:mark("keeper_no")
a:rip("83 3d", real.early_chance, "\0"); a:j("0f 84", "mid_idle")
a:rip("83 3d", real.frequency, "\0"); a:j("0f 84", "mid_idle")
a:rip("83 3d", real.active, "\0"); a:j("0f 85", "mid_idle")
a:rip("4c 8b 1d", real.now); a:rip("4c 3b 1d", real.early_block); a:j("0f 82", "mid_idle")
now_minus(real.wide); a:rip("8b 05", real.gap); a:emit("49 39 c3"); a:j("0f 82", "mid_idle")
fconst(6.0); a:emit("0f 2f cc"); a:j("0f 87", "mid_idle")
a:rip("f3 0f 10 25", real.sp_vx); a:emit("f3 0f 59 e4")
a:rip("f3 0f 10 2d", real.sp_vz); a:emit("f3 0f 59 ed f3 0f 58 e5")
a:emit("0f 28 ec"); fconst(25.0); a:emit("0f 2f ec"); a:j("0f 82", "mid_idle")
a:rip("f3 0f 10 2d", real.sp_vz); fconst(0.45); a:emit("f3 0f 59 ec f3 0f 58 ea")
fconst(-24.0); a:emit("0f 2f ec"); a:j("0f 87", "early_near")
fconst(-12.0); a:emit("0f 2f d4"); a:j("0f 87", "mid_idle")
a:rip("83 3d", real.far_off, "\0"); a:j("0f 85", "mid_idle")
a:u32(real.sp_nextview, 12); a:j("e9", "early_roll")
a:mark("early_near")
fconst(26.0); a:emit("0f 2f ec"); a:j("0f 82", "mid_idle")
a:rip("f3 0f 10 2d", real.sp_vx); fconst(0.45); a:emit("f3 0f 59 ec f3 0f 58 e8")
a:emit("66 0f 7e e8 25 ff ff ff 7f 66 0f 6e e8")
fconst(40.0); a:emit("0f 2f ec"); a:j("0f 82", "mid_idle")
a:u32(real.sp_nextview, 13)
a:mark("early_roll")
fconst(2.0); a:emit("0f 2f cc"); a:j("0f 87", "early_fail")
a:rip("f3 0f 10 2d", real.sp_vx); a:emit("f3 0f 59 ed")
a:rip("f3 0f 10 1d", real.sp_vz); a:emit("f3 0f 59 db f3 0f 58 eb f3 0f 51 ed")
fconst(0.12); a:emit("f3 0f 59 ec"); fconst(0.6); a:emit("f3 0f 58 ec")
fconst(2.5); a:emit("f3 0f 5d ec f3 0f 59 ed")
a:rip("f3 0f 11 2d", real.early_lim2)
a:rip("4c 8b 0d", real.players); a:emit("4d 85 c9"); a:j("0f 84", "early_fail")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", "early_fail")
a:emit("31 c9")
a:mark("early_scan")
a:emit("4d 8b 1c c9 49 81 fb 00 00 01 00"); a:j("0f 82", "early_next")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", "early_next")
a:emit("4d 39 13"); a:j("0f 85", "early_next")
a:emit("f3 41 0f 10 9b 24 06 00 00 0f 2e db"); a:j("0f 8a", "early_next")
a:emit("f3 0f 5c d8")
a:emit("f3 41 0f 10 a3 2c 06 00 00 0f 2e e4"); a:j("0f 8a", "early_next")
a:emit("f3 0f 5c e2")
a:emit("0f 28 eb"); a:rip("f3 0f 59 2d", real.sp_vx); a:rip("f3 0f 11 2d", real.early_tmp)
a:emit("0f 28 ec"); a:rip("f3 0f 59 2d", real.sp_vz); a:rip("f3 0f 58 2d", real.early_tmp)
a:emit("66 0f 7e e8 85 c0"); a:j("0f 8e", "early_next")
a:emit("f3 0f 59 db f3 0f 59 e4 f3 0f 58 dc")
a:rip("0f 2f 1d", real.early_lim2); a:j("0f 86", "early_found")
a:mark("early_next")
a:emit("ff c1 83 f9 16"); a:j("0f 82", "early_scan")
a:mark("early_fail")
a:emit("66 0f 7e c0 25 ff ff ff 7f 66 0f 6e d8")
a:j("e9", "mid_idle")
a:mark("early_found")
roll(real.early_chance, "early_decline")
activate()
a:u32(real.sp_kind, 4)
a:rip("8b 05", real.sp_nextview); a:rip("89 05", real.sp_view)
a:j("e9", "force")
a:mark("early_decline")
a:rip("4c 8b 1d", real.now); a:emit("49 81 c3 dc 05 00 00"); a:rip("4c 89 1d", real.early_block)
a:j("e9", "mid_idle")
a:mark("live_keeper")
a:emit("83 f8 03"); a:j("0f 85", "live_clear")
a:rip("e8", real.ext_kbc); a:emit("85 c0"); a:j("0f 85", "keeper_end")
a:rip("8b 05", real.t_last); a:rip("3b 05", real.cu_slot); a:j("0f 85", "keeper_end")
a:rip("8b 15", real.cu_slot); slot_read("edx", real.cu_px, real.cu_pz, "keeper_end")
now_minus(real.sp_astart); a:emit("49 81 fb"); a:bytes(memory.pack("u32", 4500)); a:j("0f 83", "keeper_end")
a:emit("f3 0f 5c e0 f3 0f 59 e4 f3 0f 5c ea f3 0f 59 ed f3 0f 58 ec")
fconst(9.0); a:emit("0f 2f ec"); a:j("0f 87", "keeper_end")
a:j("e9", "force")
a:mark("keeper_end")
handback()
a:rip("4c 8b 1d", real.now); a:emit("49 81 c3 e0 2e 00 00"); a:rip("4c 89 1d", real.keeper_block)
a:j("e9", "live_clear")
a:mark("live_early")
a:emit("83 f8 03"); a:j("0f 85", "live_clear")
now_minus(real.sp_astart); a:rip("8b 05", real.hold); a:emit("49 39 c3"); a:j("0f 83", "end_shot")
a:rip("0f 2f 0d", real.early_air); a:j("0f 87", "end_shot")
now_minus(real.sp_astart); a:emit("49 81 fb 58 02 00 00"); a:j("0f 82", "early_v_ok")
a:rip("f3 0f 10 25", real.sp_vx); a:emit("f3 0f 59 e4")
a:rip("f3 0f 10 2d", real.sp_vz); a:emit("f3 0f 59 ed f3 0f 58 e5")
a:rip("0f 2f 25", real.early_v2); a:j("0f 87", "end_shot")
a:mark("early_v_ok")
a:rip("e8", real.xe_code); a:emit("85 c0"); a:j("0f 85", "end_shot")
a:rip("83 3d", real.sp_view, "\x0c"); a:j("0f 85", "early_hold_near")
fconst(-14.0); a:emit("0f 2f d4"); a:j("0f 87", "end_shot")
a:j("e9", "force")
a:mark("early_hold_near")
fconst(22.0); a:emit("0f 2f d4"); a:j("0f 82", "end_shot")
a:j("e9", "force")
a:mark("live_mid")
a:rip("83 3d", real.sp_mid, "\x01"); a:j("0f 85", "idle_reset")
a:emit("31 c9")
fconst(3.0); a:emit("0f 2f cc"); a:j("0f 87", "hold_done")
a:rip("f3 0f 10 25", real.sp_mid_holdx); a:emit("0f 2f dc"); a:j("0f 87", "hold_done")
fconst(16.0); a:emit("0f 2f d4"); a:j("0f 82", "hold_done")
a:emit("b9 01 00 00 00")
a:mark("hold_done")
a:rip("8b 05", real.sp_state)
a:emit("83 f8 03"); a:j("0f 84", "mid_held")
a:emit("83 f8 02"); a:j("0f 84", "mid_declined")
a:emit("83 f8 01"); a:j("0f 84", "mid_settling")
a:j("e9", "mid_idle")
a:mark("mid_held")
a:rip("e8", real.ext_sw_mid); a:emit("83 f8 01"); a:j("0f 84", "force")
a:emit("83 f8 02"); a:j("0f 84", "end_shot")
a:rip("e8", real.ext_mid_min); a:emit("85 c0"); a:j("0f 85", "mid_touch_ok")
a:emit("85 c9"); a:j("0f 84", "end_shot")
elapsed_at_least(real.sp_astart, 5000, "end_lock")
a:rip("48 83 3d", real.players, "\0"); a:j("0f 84", "mid_touch_ok")
now_minus(real.t_time); a:emit("49 81 fb"); a:bytes(memory.pack("u32", 600)); a:j("0f 87", "end_shot")
a:mark("mid_touch_ok")
a:rip("e8", real.mp_code); a:emit("85 c0"); a:j("0f 85", "end_shot")
a:j("e9", "force")
a:mark("mid_declined")
a:emit("85 c9"); a:j("0f 84", "idle_reset")
a:j("e9", "ret0")
a:mark("mid_settling")
a:emit("85 c9"); a:j("0f 84", "idle_reset")
now_minus(real.sp_start); a:emit("49 81 fb"); a:bytes(memory.pack("u32", 400)); a:j("0f 82", "ret0")
a:rip("e8", real.ext_mid_ok); a:emit("85 c0"); a:j("0f 84", "ret0")
a:rip("83 3d", real.active, "\0"); a:j("0f 85", "ret0")
now_minus(real.wide); a:rip("8b 05", real.sp_mid_gap); a:emit("49 39 c3"); a:j("0f 82", "ret0")
a:rip("83 3d", real.sp_mid_fwd, "\x01"); a:j("0f 85", "fwd_ok")
a:rip("4c 8b 0d", real.players); a:emit("4d 85 c9"); a:j("0f 84", "fwd_ok")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", "fwd_ok")
fconst(100.0); a:emit("0f 28 cc")
a:emit("ba ff ff ff ff 31 c9")
a:mark("fwd_scan")
a:emit("4d 8b 1c c9 49 81 fb 00 00 01 00"); a:j("0f 82", "fwd_next")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", "fwd_next")
a:emit("4d 39 13"); a:j("0f 85", "fwd_next")
a:emit("f3 41 0f 10 a3 24 06 00 00 f3 41 0f 10 ab 2c 06 00 00")
a:emit("0f 2e e4"); a:j("0f 8a", "fwd_next")
a:emit("0f 2e ed"); a:j("0f 8a", "fwd_next")
a:emit("f3 0f 5c e0 f3 0f 59 e4 f3 0f 5c ea f3 0f 59 ed f3 0f 58 e5")
a:emit("0f 2f e1"); a:j("0f 83", "fwd_next")
a:emit("0f 28 cc 89 ca")
a:mark("fwd_next")
a:emit("ff c1 83 f9 16"); a:j("0f 82", "fwd_scan")
a:emit("83 fa ff"); a:j("0f 84", "fwd_ok")
a:emit("31 c9 83 fa 0b"); a:j("0f 82", "fwd_team")
a:emit("b9 0b 00 00 00")
a:mark("fwd_team")
a:emit("4d 8b 1c c9 49 81 fb 00 00 01 00"); a:j("0f 82", "fwd_ok")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", "fwd_ok")
a:emit("4d 39 13"); a:j("0f 85", "fwd_ok")
a:emit("f3 41 0f 10 a3 24 06 00 00 0f 2e e4"); a:j("0f 8a", "fwd_ok")
a:emit("0f 28 cc")
a:emit("66 0f 7e c8 25 ff ff ff 7f 66 0f 6e e8")
fconst(30.5); a:emit("0f 2f ec"); a:j("0f 82", "fwd_ok")
a:emit("0f 28 e8"); a:rip("f3 0f 5c 2d", real.sp_ax)
a:emit("0f 57 e4 0f 2f cc"); a:j("0f 86", "keeper_neg")
fconst(-1.5); a:emit("0f 2f ec"); a:j("0f 87", "ret0")
a:j("e9", "fwd_ok")
a:mark("keeper_neg")
fconst(1.5); a:emit("0f 2f ec"); a:j("0f 82", "ret0")
a:mark("fwd_ok")
roll(real.sp_mid_chance, "lock")
activate()
set_view(8)
a:rip("83 3d", real.mid_cams, "\x01"); a:j("0f 85", "force")
a:rip("8b 05", real.sp_ax); a:emit("25 ff ff ff 7f 66 0f 6e e8")
fconst(18.0); a:emit("0f 2f ec"); a:j("0f 86", "force")
a:rip("8b 05", real.sp_ax); a:emit("c1 e8 1f 83 c0 36"); a:rip("89 05", real.sp_view)
a:j("e9", "force")
a:mark("mid_idle")
a:rip("83 3d", real.sp_mid, "\x01"); a:j("0f 85", "idle_reset")
fconst(3.0); a:emit("0f 2f cc"); a:j("0f 87", "idle_reset")
a:rip("f3 0f 10 25", real.sp_mid_entry); a:emit("0f 2f dc"); a:j("0f 87", "idle_reset")
fconst(22.0); a:emit("0f 2f d4"); a:j("0f 82", "idle_reset")
a:rip("f3 0f 11 05", real.sp_ax); a:rip("f3 0f 11 15", real.sp_az)
a:u32(real.sp_kind, 3)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.sp_start)
a:u32(real.sp_state, 1); a:j("e9", "ret0")
a:mark("dead")
a:rip("83 3d", real.cu_prev_phase, "\x01"); a:j("0f 85", "dead_noevent")
now_minus(real.cu_last_live); a:emit("49 81 fb fa 00 00 00"); a:j("0f 87", "dead_noevent")
a:u32(real.cu_pending, 0)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.ev_time)
a:rip("f3 0f 11 05", real.ev_bx); a:rip("f3 0f 11 0d", real.ev_by); a:rip("f3 0f 11 15", real.ev_bz)
a:u32(real.k0ok, 0); a:u32(real.k11ok, 0)
slot_read(0, real.k0x, nil, "k0_done"); a:u32(real.k0ok, 1)
a:mark("k0_done")
slot_read(11, real.k11x, nil, "k11_done"); a:u32(real.k11ok, 1)
a:mark("k11_done")
scan_nearest(real.sp_bx, real.sp_bz, 0, 22, 64.0, real.near1)
a:u32(real.near2, 0xffffffff)
slot_read(real.near1, real.cu_cx, real.cu_cz, "near_done")
a:rip("83 3d", real.near1, "\x0b"); a:j("0f 83", "near_home")
scan_nearest(real.cu_cx, real.cu_cz, 11, 22, 25.0, real.near2)
a:j("e9", "near_done")
a:mark("near_home")
scan_nearest(real.cu_cx, real.cu_cz, 0, 11, 25.0, real.near2)
a:mark("near_done")
a:rip("ff 05", real.cu_seq)
a:mark("dead_noevent")
a:rip("8b 05", real.sp_state)
a:emit("83 f8 04"); a:j("0f 85", "dead_not_hold")
a:rip("83 3d", real.sp_kind, "\x05"); a:j("0f 82", "dead_end")
now_minus(real.sp_release); a:rip("8b 05", real.sp_hold_ms); a:emit("49 39 c3"); a:j("0f 82", "force")
cu_armed("dead_end")
a:j("e9", "cu_start")
a:mark("dead_not_hold")
a:emit("83 f8 03"); a:j("0f 85", "dead_wait")
a:rip("83 3d", real.sp_kind, "\x08"); a:j("0f 85", "dead_end")
slot_read(real.cu_slot, real.cu_px, real.cu_pz, "cu_time")
a:mark("cu_time")
now_minus(real.vstart); a:rip("8b 05", real.cu_len); a:emit("49 39 c3"); a:j("0f 82", "force")
a:mark("cu_next")
a:rip("4c 8b 1d", real.kick_eta); a:emit("4d 85 db"); a:j("0f 84", "cn_eta_ok")
a:rip("4c 2b 1d", real.now); a:emit("49 81 fb"); a:bytes(memory.pack("u32", 1700)); a:j("0f 8c", "cu_end")
a:mark("cn_eta_ok")
a:rip("ff 05", real.cu_idx)
cu_load("cu_next_more")
cut_bookkeeping()
a:j("e9", "force")
a:mark("cu_next_more")
a:rip("8b 05", real.cu_idx); a:rip("3b 05", real.cu_n); a:j("0f 82", "cu_next")
a:mark("cu_end")
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.cu_ended)
a:mark("dead_end")
handback()
a:u32(real.sp_kind, 0)
a:j("e9", "idle_reset")
a:mark("dead_wait")
a:u32(real.sp_state, 0)
cu_armed("ret0")
a:rip("4c 8b 1d", real.now); a:rip("4c 3b 1d", real.cu_due); a:j("0f 82", "ret0")
a:mark("cu_start")
a:rip("e8", real.ext_cu_clear); a:emit("85 c0"); a:j("0f 85", "cs_clear")
a:rip("83 3d", real.sp_state, "\x04"); a:j("0f 84", "dead_end")
a:j("e9", "ret0")
a:mark("cs_clear")
a:u32(real.cu_pending, 0); a:u32(real.cu_idx, 0)
a:rip("4c 8b 1d", real.kick_eta); a:emit("4d 85 db"); a:j("0f 84", "cs_eta_ok")
a:rip("4c 2b 1d", real.now); a:emit("49 81 fb"); a:bytes(memory.pack("u32", 1700)); a:j("0f 8c", "dead_end")
a:mark("cs_eta_ok")
a:mark("cu_first")
cu_load("cu_first_skip")
a:rip("f3 0f 10 05", real.sp_bx)
activate()
a:u32(real.sp_kind, 8)
cut_bookkeeping()
a:j("e9", "force")
a:mark("cu_first_skip")
a:rip("ff 05", real.cu_idx); a:rip("8b 05", real.cu_idx); a:rip("3b 05", real.cu_n); a:j("0f 82", "cu_first")
a:j("e9", "dead_end")
a:mark("end_shot")
handback()
a:mark("idle_reset")
a:u32(real.sp_state, 0)
a:mark("ret0")
a:emit("31 c0 c3")
a:mark("force")
a:rip("4c 8d 1d", real.sp_views)
a:rip("8b 05", real.sp_view); a:emit("c1 e0 07 49 01 c3 41 8b 43 30 85 c0"); a:j("0f 85", "row_ready")
a:rip("8b 05", real.sp_side)
a:mark("row_ready")
a:rip("89 05", real.sp_forced); a:emit("c3")
return a:finish()
end
local function build_setpiece_frame(base)
local a = broadcast_assembler(base, real.sp_frame_code)
local function fload(reg, value)
a:emit("b8"); a:bytes(memory.pack("f", value))
a:emit(string.format("66 0f 6e %02x", 0xc0 + reg * 8))
end
local hl_n = 0
local function hd_lift()
hl_n = hl_n + 1
local L = "hl" .. hl_n
a:emit("41 83 78 40 03"); a:j("0f 84", L .. "t")
a:rip("83 3d", real.hd_tk, "\x01"); a:j("0f 85", L)
a:mark(L .. "t")
a:rip("83 3d", real.hd_on, "\x01"); a:j("0f 85", L)
a:rip("83 3d", real.hd_ok, "\x01"); a:j("0f 85", L)
a:rip("f3 0f 58 0d", real.hd_y)
fload(4, 0.12); a:emit("f3 0f 5f cc")
a:mark(L)
end
a:rip("83 3d", real.preset, "\x01"); a:j("0f 85", "out")
a:rip("83 3d", real.sp_forced, "\0"); a:j("0f 84", "out")
a:emit("9c 50 51 41 50 41 51 41 52 41 53 48 81 ec a0 00 00 00")
for n = 0, 7 do a:emit(string.format("f3 0f 7f %02x 24 %02x", 0x44 + n * 8, n * 16)) end
a:u32(real.glide_on, 0); a:u32(real.glide_arm, 0)
a:u32(real.hd_tk, 0)
a:rip("4c 8d 05", real.sp_views)
a:rip("8b 05", real.sp_view); a:emit("83 f8 5f"); a:j("0f 87", "restore")
a:rip("3b 05", real.pv_view); a:j("0f 85", "pv_new")
a:rip("4c 8b 1d", real.sp_astart); a:rip("4c 3b 1d", real.pv_astart); a:j("0f 84", "pv_same")
a:mark("pv_new")
a:rip("89 05", real.pv_view); a:rip("4c 8b 1d", real.sp_astart); a:rip("4c 89 1d", real.pv_astart)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.pv_t)
a:mark("pv_same")
a:emit("c1 e0 07 49 01 c0")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sp_astart)
a:emit("f3 49 0f 2a f3"); fload(7, 1 / 4000); a:emit("f3 0f 59 f7")
fload(7, 1.0); a:emit("f3 0f 5d f7 0f 57 ff f3 0f 5f f7")
fload(7, -2.0); a:emit("f3 0f 59 fe"); fload(4, 3.0); a:emit("f3 0f 58 fc")
a:emit("f3 0f 59 fe f3 0f 59 fe 0f 28 f7")
a:rip("f3 0f 10 05", real.sp_ax); a:emit("0f 2e c0"); a:j("0f 8a", "restore")
a:emit("66 0f 7e c0 25 00 00 00 80 0d 00 00 80 3f 66 0f 6e d8")
a:rip("f3 0f 10 0d", real.sp_az); a:emit("0f 2e c9"); a:j("0f 8a", "restore")
a:emit("66 0f 7e c8 25 00 00 00 80 0d 00 00 80 3f 66 0f 6e d0")
a:emit("41 8b 00 85 c0"); a:j("0f 84", "eye_done")
a:emit("83 f8 05"); a:j("0f 83", "eye_cu")
a:emit("83 f8 03"); a:j("0f 82", "eye_classic")
a:j("0f 85", "eye_goalbase")
a:rip("f3 0f 10 0d", real.sp_ax); a:rip("f3 0f 10 2d", real.sp_az); a:j("e9", "eye_axes")
a:mark("eye_goalbase")
a:rip("f3 0f 10 0d", real.goal_x); a:emit("0f 57 ed")
a:mark("eye_axes")
a:emit("f3 41 0f 10 60 04"); a:rip("f3 0f 59 25", real.ux); a:emit("f3 0f 58 cc")
a:emit("f3 41 0f 10 60 08"); a:rip("f3 0f 59 25", real.nx); a:emit("f3 0f 58 cc")
a:emit("f3 41 0f 10 60 04"); a:rip("f3 0f 59 25", real.uz); a:emit("f3 0f 58 ec")
a:emit("f3 41 0f 10 60 08"); a:rip("f3 0f 59 25", real.nz); a:emit("f3 0f 58 ec")
fload(4, 54.5); a:emit("f3 0f 5d cc"); fload(4, -54.5); a:emit("f3 0f 5f cc")
a:emit("f3 0f 11 4a 0c"); a:rip("f3 0f 11 0d", real.sp_camx)
fload(4, 37.0); a:emit("f3 0f 5d ec"); fload(4, -37.0); a:emit("f3 0f 5f ec")
a:emit("f3 0f 11 6a 14 f3 41 0f 10 48 0c f3 0f 11 4a 10")
a:j("e9", "eye_done")
a:mark("eye_cu")
a:emit("83 f8 07"); a:j("0f 84", "eye_op")
a:emit("83 f8 08"); a:j("0f 84", "eye_orbit")
a:rip("83 3d", real.sp_aim_valid, "\x01"); a:j("0f 85", "eye_cu_new")
a:rip("f3 0f 10 0d", real.cu_eye_x); a:emit("f3 0f 11 4a 0c"); a:rip("f3 0f 11 0d", real.sp_camx)
a:rip("f3 0f 10 0d", real.cu_eye_y); a:emit("f3 0f 11 4a 10")
a:rip("f3 0f 10 0d", real.cu_eye_z); a:emit("f3 0f 11 4a 14")
a:j("e9", "eye_done")
a:mark("eye_cu_new")
a:emit("83 f8 06"); a:j("0f 84", "eye_cu_goal")
a:emit("f3 41 0f 10 48 04"); a:rip("f3 0f 59 0d", real.cu_gs); a:rip("f3 0f 58 0d", real.cu_px)
a:emit("f3 41 0f 10 68 08 0f 28 e5"); a:rip("f3 0f 5c 25", real.cu_pz)
a:emit("66 0f 7e e0 25 ff ff ff 7f 66 0f 6e e0")
a:emit("f3 41 0f 59 60 58 f3 41 0f 58 60 0c")
a:j("e9", "eye_cu_store")
a:mark("eye_cu_goal")
a:emit("f3 41 0f 10 48 04"); a:rip("f3 0f 59 0d", real.cu_gx)
a:rip("f3 0f 10 2d", real.cu_pz)
a:emit("66 0f 7e e8 89 c1 25 ff ff ff 7f 66 0f 6e e8")
fload(7, 0.5); a:emit("f3 0f 59 ef f3 41 0f 5f 68 08")
fload(7, 9.0); a:emit("f3 0f 5d ef")
a:emit("66 0f 7e e8 81 e1 00 00 00 80 09 c8 66 0f 6e e8")
a:emit("f3 41 0f 10 60 0c")
a:mark("eye_cu_store")
fload(7, 54.5); a:emit("f3 0f 5d cf"); fload(7, -54.5); a:emit("f3 0f 5f cf")
fload(7, 37.0); a:emit("f3 0f 5d ef"); fload(7, -37.0); a:emit("f3 0f 5f ef")
a:rip("f3 0f 11 0d", real.cu_eye_x); a:rip("f3 0f 11 25", real.cu_eye_y); a:rip("f3 0f 11 2d", real.cu_eye_z)
a:emit("f3 0f 11 4a 0c f3 0f 11 62 10 f3 0f 11 6a 14"); a:rip("f3 0f 11 0d", real.sp_camx)
a:j("e9", "eye_done")
a:mark("eye_op")
a:rip("83 3d", real.sp_aim_valid, "\x01"); a:j("0f 84", "eye_op_have")
a:rip("f3 0f 10 0d", real.cu_px); a:rip("f3 0f 10 2d", real.cu_pz)
a:emit("41 83 78 5c 01"); a:j("0f 84", "op_centre")
a:emit("66 0f 7e c8 25 00 00 00 80 0d 00 00 52 42 66 0f 6e f0")
a:emit("66 0f 7e e8 25 00 00 00 80 0d 00 00 08 42 66 0f 6e f8")
a:emit("f3 0f 5c f1 f3 0f 5c fd")
a:emit("0f 28 e6 f3 0f 59 e4 0f 28 cf f3 0f 59 c9 f3 0f 58 e1")
fload(1, 81.0); a:emit("0f 2f e1"); a:j("0f 83", "op_norm")
a:mark("op_centre")
fload(6, 0.0); a:rip("f3 0f 5c 35", real.cu_px)
fload(7, 0.0); a:rip("f3 0f 5c 3d", real.cu_pz)
a:emit("0f 28 e6 f3 0f 59 e4 0f 28 cf f3 0f 59 c9 f3 0f 58 e1")
fload(1, 0.25); a:emit("0f 2f e1"); a:j("0f 83", "op_norm")
fload(6, 0.0); fload(7, 1.0); fload(4, 1.0)
a:mark("op_norm")
a:emit("f3 0f 51 e4 f3 0f 5e f4 f3 0f 5e fc f3 41 0f 59 70 04 f3 41 0f 59 78 04")
a:rip("f3 0f 11 35", real.cu_off_x); a:rip("f3 0f 11 3d", real.cu_off_z)
a:rip("f3 0f 58 35", real.cu_px); a:rip("f3 0f 58 3d", real.cu_pz)
a:rip("f3 0f 11 35", real.cu_fe_x); a:rip("f3 0f 11 3d", real.cu_fe_z)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.cu_fe_time)
a:j("e9", "op_out")
a:mark("eye_op_have")
a:emit("41 83 78 60 00"); a:j("0f 84", "op_room")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.cu_fe_time)
a:emit("f3 49 0f 2a cb"); fload(4, 1 / 450); a:emit("f3 0f 59 cc"); fload(4, 1.0); a:emit("f3 0f 5d cc")
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.cu_fe_time)
a:rip("f3 0f 10 35", real.cu_px); a:rip("f3 0f 58 35", real.cu_off_x); a:rip("f3 0f 5c 35", real.cu_fe_x)
a:emit("f3 0f 59 f1"); a:rip("f3 0f 58 35", real.cu_fe_x); a:rip("f3 0f 11 35", real.cu_fe_x)
a:rip("f3 0f 10 3d", real.cu_pz); a:rip("f3 0f 58 3d", real.cu_off_z); a:rip("f3 0f 5c 3d", real.cu_fe_z)
a:emit("f3 0f 59 f9"); a:rip("f3 0f 58 3d", real.cu_fe_z); a:rip("f3 0f 11 3d", real.cu_fe_z)
a:mark("op_room")
a:rip("f3 0f 10 35", real.cu_fe_x); a:rip("f3 0f 5c 35", real.cu_px)
a:rip("f3 0f 10 3d", real.cu_fe_z); a:rip("f3 0f 5c 3d", real.cu_pz)
a:emit("0f 28 ce f3 0f 59 ce 0f 28 e7 f3 0f 59 e7 f3 0f 58 cc")
a:emit("f3 41 0f 10 60 04"); fload(5, 0.8); a:emit("f3 0f 59 e5")
a:emit("0f 28 ec f3 0f 59 ed 0f 2f cd"); a:j("0f 83", "op_out")
fload(5, 0.0001); a:emit("0f 2f cd"); a:j("0f 87", "op_scale")
a:rip("f3 0f 10 35", real.cu_off_x); a:rip("f3 0f 10 3d", real.cu_off_z)
a:emit("0f 28 ce f3 0f 59 ce 0f 28 ef f3 0f 59 ef f3 0f 58 cd")
fload(5, 0.0001); a:emit("0f 2f cd"); a:j("0f 86", "op_out")
a:mark("op_scale")
a:emit("f3 0f 51 c9 f3 0f 5e e1 f3 0f 59 f4 f3 0f 59 fc")
a:rip("f3 0f 58 35", real.cu_px); a:rip("f3 0f 11 35", real.cu_fe_x)
a:rip("f3 0f 58 3d", real.cu_pz); a:rip("f3 0f 11 3d", real.cu_fe_z)
a:mark("op_out")
a:rip("f3 0f 10 35", real.cu_fe_x); a:rip("f3 0f 10 3d", real.cu_fe_z)
fload(4, 52.0); a:emit("f3 0f 5d f4"); fload(4, -52.0); a:emit("f3 0f 5f f4")
fload(4, 35.0); a:emit("f3 0f 5d fc"); fload(4, -35.0); a:emit("f3 0f 5f fc")
a:emit("f3 0f 11 72 0c f3 41 0f 10 60 0c f3 0f 11 62 10 f3 0f 11 7a 14")
a:rip("f3 0f 11 35", real.sp_camx)
a:j("e9", "eye_done")
a:mark("eye_orbit")
a:rip("83 3d", real.sp_state, "\x04"); a:j("0f 85", "orb_live")
a:rip("83 3d", real.sp_aim_valid, "\x01"); a:j("0f 85", "orb_live")
a:rip("f3 0f 10 25", real.orb_fx); a:emit("f3 0f 11 62 0c"); a:rip("f3 0f 11 25", real.sp_camx)
a:rip("f3 0f 10 25", real.orb_fy); a:emit("f3 0f 11 62 10")
a:rip("f3 0f 10 25", real.orb_fz); a:emit("f3 0f 11 62 14")
a:j("e9", "eye_done")
a:mark("orb_live")
a:u32(real.orb_slot, 0xffffffff)
a:rip("4c 8b 0d", real.players); a:emit("4d 85 c9"); a:j("0f 84", "orb_first")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", "orb_first")
fload(7, 6.25)
a:rip("83 3d", real.sp_kind, "\x02"); a:j("0f 85", "orb_radius")
fload(7, 36.0)
a:mark("orb_radius")
a:emit("31 c9")
a:mark("orb_scan")
a:emit("4d 8b 1c c9 49 81 fb 00 00 01 00"); a:j("0f 82", "orb_next")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", "orb_next")
a:emit("4d 39 13"); a:j("0f 85", "orb_next")
a:emit("f3 41 0f 10 a3 24 06 00 00 f3 41 0f 10 ab 2c 06 00 00")
a:emit("0f 2e e4"); a:j("0f 8a", "orb_next")
a:emit("0f 2e ed"); a:j("0f 8a", "orb_next")
a:emit("0f 28 cc f3 0f 5c c8 f3 0f 59 c9")
a:emit("0f 28 f5"); a:rip("f3 0f 5c 35", real.sp_az); a:emit("f3 0f 59 f6 f3 0f 58 ce")
a:emit("0f 2f cf"); a:j("0f 83", "orb_next")
a:emit("0f 28 f9"); a:rip("89 0d", real.orb_slot)
a:mark("orb_next")
a:emit("ff c1 83 f9 16"); a:j("0f 82", "orb_scan")
local function orb_pos(slot_field, fail)
a:rip("8b 05", slot_field); a:emit("83 f8 15"); a:j("0f 87", fail)
a:emit("4d 8b 1c c1 49 81 fb 00 00 01 00"); a:j("0f 82", fail)
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", fail)
a:emit("4d 39 13"); a:j("0f 85", fail)
a:emit("f3 41 0f 10 8b 24 06 00 00 0f 2e c9"); a:j("0f 8a", fail)
a:emit("f3 41 0f 10 bb 2c 06 00 00 0f 2e ff"); a:j("0f 8a", fail)
end
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.orb_lt)
a:emit("49 83 fb 3c"); a:j("0f 87", "tp_keep")
orb_pos(real.orb_lslot, "tp_keep")
a:rip("f3 0f 5c 0d", real.orb_lx); a:emit("f3 0f 59 c9")
a:rip("f3 0f 5c 3d", real.orb_lz); a:emit("f3 0f 59 ff f3 0f 58 cf")
fload(7, 1.0); a:emit("0f 2f cf"); a:j("0f 86", "tp_keep")
a:u32(real.tp_hit, 1)
a:mark("tp_keep")
a:u32(real.orb_lslot, 0xffffffff)
orb_pos(real.orb_slot, "tp_done")
a:rip("8b 05", real.orb_slot); a:rip("89 05", real.orb_lslot)
a:rip("f3 0f 11 0d", real.orb_lx); a:rip("f3 0f 11 3d", real.orb_lz)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.orb_lt)
a:mark("tp_done")
a:mark("orb_first")
a:rip("83 3d", real.sp_aim_valid, "\x01"); a:j("0f 84", "orb_have")
a:rip("f3 0f 11 05", real.orb_cx)
a:rip("8b 05", real.sp_az); a:rip("89 05", real.orb_cz)
a:rip("4c 8b 1d", real.now); a:emit("49 81 eb"); a:bytes(memory.pack("u32", 100000)); a:rip("4c 89 1d", real.orb_time)
a:mark("orb_have")
a:rip("8b 05", real.orb_slot); a:emit("83 f8 15"); a:j("0f 87", "orb_prog")
a:rip("4c 8b 0d", real.players); a:emit("4d 85 c9"); a:j("0f 84", "orb_prog")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", "orb_prog")
a:emit("4d 8b 1c c1 49 81 fb 00 00 01 00"); a:j("0f 82", "orb_prog")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", "orb_prog")
a:emit("4d 39 13"); a:j("0f 85", "orb_prog")
a:emit("f3 41 0f 10 a3 24 06 00 00 0f 2e e4"); a:j("0f 8a", "orb_prog")
a:emit("f3 41 0f 10 ab 2c 06 00 00 0f 2e ed"); a:j("0f 8a", "orb_prog")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.orb_time)
a:emit("f3 49 0f 2a cb"); fload(7, 1 / 800); a:emit("f3 0f 59 cf"); fload(7, 1.0); a:emit("f3 0f 5d cf")
a:rip("f3 0f 5c 25", real.orb_cx); a:emit("f3 0f 59 e1"); a:rip("f3 0f 58 25", real.orb_cx); a:rip("f3 0f 11 25", real.orb_cx)
a:rip("f3 0f 5c 2d", real.orb_cz); a:emit("f3 0f 59 e9"); a:rip("f3 0f 58 2d", real.orb_cz); a:rip("f3 0f 11 2d", real.orb_cz)
a:mark("orb_prog")
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.orb_time)
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.vstart)
a:emit("f3 49 0f 2a cb f3 41 0f 10 78 74 0f 57 e4 0f 2f fc"); a:j("0f 87", "orb_div")
fload(1, 1.0); a:j("e9", "orb_clamp")
a:mark("orb_div")
a:emit("f3 0f 5e cf")
a:mark("orb_clamp")
fload(7, 1.0); a:emit("f3 0f 5d cf 0f 57 ff f3 0f 5f cf")
a:emit("0f 28 f9 f3 0f 59 f9 f3 0f 58 c9"); fload(4, 3.0); a:emit("f3 0f 5c e1 f3 0f 59 fc")
a:emit("f3 41 0f 10 48 6c f3 41 0f 10 60 64 f3 0f 5c cc f3 0f 59 cf f3 0f 58 cc f3 0f 59 cb")
a:emit("f3 41 0f 10 68 70 f3 41 0f 10 60 68 f3 0f 5c ec f3 0f 59 ef f3 0f 58 ec f3 0f 59 ea")
a:emit("0f 28 e1 f3 0f 59 e4 0f 28 fd f3 0f 59 ff f3 0f 58 e7")
fload(7, 0.0001); a:emit("0f 2f e7"); a:j("0f 87", "orb_norm")
a:emit("0f 57 c9 0f 28 ea"); fload(4, 1.0)
a:mark("orb_norm")
a:emit("f3 0f 51 e4 f3 41 0f 10 78 04 f3 0f 5e fc f3 0f 59 cf f3 0f 59 ef")
a:rip("f3 0f 58 0d", real.orb_cx); a:rip("f3 0f 58 2d", real.orb_cz)
fload(7, 54.5); a:emit("f3 0f 5d cf"); fload(7, -54.5); a:emit("f3 0f 5f cf")
fload(7, 37.0); a:emit("f3 0f 5d ef"); fload(7, -37.0); a:emit("f3 0f 5f ef")
a:emit("f3 0f 11 4a 0c"); a:rip("f3 0f 11 0d", real.sp_camx)
a:emit("f3 0f 11 6a 14 f3 41 0f 10 48 0c f3 0f 11 4a 10")
a:emit("f3 0f 10 62 0c"); a:rip("f3 0f 11 25", real.orb_fx)
a:emit("f3 0f 10 62 10"); a:rip("f3 0f 11 25", real.orb_fy)
a:emit("f3 0f 10 62 14"); a:rip("f3 0f 11 25", real.orb_fz)
a:j("e9", "eye_done")
a:mark("eye_classic")
a:emit("f3 41 0f 10 48 04 f3 41 0f 10 68 38 f3 0f 5c e9 f3 0f 59 ee f3 0f 58 cd")
a:emit("83 f8 02"); a:j("0f 84", "eye_x")
a:emit("f3 0f 59 cb f3 0f 58 c8")
a:mark("eye_x")
fload(4, 54.5); a:emit("f3 0f 5d cc"); fload(4, -54.5); a:emit("f3 0f 5f cc")
a:emit("f3 0f 11 4a 0c"); a:rip("f3 0f 11 0d", real.sp_camx)
a:emit("f3 41 0f 10 48 08 41 83 78 10 00"); a:j("0f 85", "eye_z")
a:emit("f3 41 0f 10 68 3c f3 0f 5c e9 f3 0f 59 ee f3 0f 58 cd")
a:emit("f3 0f 59 ca"); a:rip("f3 0f 58 0d", real.sp_az)
a:mark("eye_z")
fload(4, 37.0); a:emit("f3 0f 5d cc"); fload(4, -37.0); a:emit("f3 0f 5f cc")
a:emit("f3 0f 11 4a 14 f3 41 0f 10 48 0c f3 0f 11 4a 10")
a:mark("eye_done")
a:rip("83 3d", real.sp_state, "\x04"); a:j("0f 85", "not_frozen")
a:rip("83 3d", real.rel_on, "\x01"); a:j("0f 84", "follow_play")
a:rip("83 3d", real.sp_aim_valid, "\x01"); a:j("0f 85", "not_frozen")
a:rip("e8", real.fr_load); a:emit("85 c0"); a:j("0f 85", "restore")
a:rip("f3 0f 10 0d", real.sp_aim_x); a:emit("f3 0f 11 0a")
a:rip("f3 0f 10 0d", real.sp_aim_z); a:emit("f3 0f 11 4a 08")
a:emit("f3 41 0f 10 48 20"); hd_lift(); a:emit("f3 0f 11 4a 04")
a:rip("f3 0f 10 05", real.sp_lens); a:emit("0f 57 c9 0f 2f c1"); a:j("0f 86", "restore")
a:emit("f3 0f 11 42 30"); a:j("e9", "restore")
a:mark("follow_play")
a:rip("f3 0f 10 35", real.sp_bx); a:rip("f3 0f 10 3d", real.sp_bz)
a:j("e9", "have_target")
a:mark("not_frozen")
a:emit("41 83 78 14 00"); a:j("0f 84", "lens")
a:rip("83 3d", real.sp_state, "\x03"); a:j("0f 85", "lens")
a:emit("41 8b 40 14 83 f8 02"); a:j("0f 82", "tgt_classic")
a:emit("83 f8 05"); a:j("0f 84", "tgt_between")
a:emit("83 f8 02"); a:j("0f 85", "tgt_goalbase")
a:rip("f3 0f 10 0d", real.sp_ax); a:rip("f3 0f 10 2d", real.sp_az); a:j("e9", "tgt_axes")
a:mark("tgt_between")
a:rip("f3 0f 10 0d", real.goal_x); a:emit("0f 57 ed")
a:emit("f3 41 0f 10 60 18"); a:rip("f3 0f 59 25", real.gdist); a:rip("f3 0f 59 25", real.ux); a:emit("f3 0f 58 cc")
a:emit("f3 41 0f 10 60 18"); a:rip("f3 0f 59 25", real.gdist); a:rip("f3 0f 59 25", real.uz); a:emit("f3 0f 58 ec")
a:emit("f3 41 0f 10 60 1c"); a:rip("f3 0f 59 25", real.nx); a:emit("f3 0f 58 cc")
a:emit("f3 41 0f 10 60 1c"); a:rip("f3 0f 59 25", real.nz); a:emit("f3 0f 58 ec")
a:emit("f3 0f 11 8c 24 80 00 00 00 f3 0f 11 ac 24 84 00 00 00")
a:j("e9", "tgt_weight")
a:mark("tgt_goalbase")
a:rip("f3 0f 10 0d", real.goal_x); a:emit("0f 57 ed")
a:mark("tgt_axes")
a:emit("f3 41 0f 10 60 18"); a:rip("f3 0f 59 25", real.ux); a:emit("f3 0f 58 cc")
a:emit("f3 41 0f 10 60 1c"); a:rip("f3 0f 59 25", real.nx); a:emit("f3 0f 58 cc")
a:emit("f3 41 0f 10 60 18"); a:rip("f3 0f 59 25", real.uz); a:emit("f3 0f 58 ec")
a:emit("f3 41 0f 10 60 1c"); a:rip("f3 0f 59 25", real.nz); a:emit("f3 0f 58 ec")
a:emit("f3 0f 11 8c 24 80 00 00 00 f3 0f 11 ac 24 84 00 00 00")
a:j("e9", "tgt_weight")
a:mark("tgt_classic")
a:emit("f3 41 0f 10 48 18 f3 0f 59 cb f3 0f 58 c8 f3 0f 11 8c 24 80 00 00 00")
a:emit("f3 41 0f 10 48 1c f3 0f 59 ca"); a:rip("f3 0f 58 0d", real.sp_az)
a:emit("f3 0f 11 8c 24 84 00 00 00")
a:mark("tgt_weight")
a:emit("41 83 78 40 03"); a:j("0f 84", "tgt_cu")
a:emit("41 83 78 40 02"); a:j("0f 84", "tgt_crowd")
a:emit("41 83 78 40 04"); a:j("0f 84", "tgt_group")
a:emit("f3 41 0f 10 48 34"); fload(4, 1.0); a:emit("0f 2f cc"); a:j("0f 83", "no_player")
a:rip("4c 8b 0d", real.players); a:emit("4d 85 c9"); a:j("0f 84", "no_player")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", "no_player")
a:emit("41 83 78 40 01"); a:j("0f 85", "track_taker")
a:emit("b8"); a:bytes(memory.pack("f", 484.0)); a:emit("89 84 24 88 00 00 00")
a:emit("c7 84 24 8c 00 00 00 ff ff ff ff 31 c9")
a:mark("kscan")
a:emit("4d 8b 1c c9 49 81 fb 00 00 01 00"); a:j("0f 82", "knext")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", "knext")
a:emit("4d 39 13"); a:j("0f 85", "knext")
a:emit("f3 41 0f 10 b3 24 06 00 00 f3 41 0f 10 bb 2c 06 00 00")
a:emit("0f 2e f6"); a:j("0f 8a", "knext")
a:emit("0f 2e ff"); a:j("0f 8a", "knext")
a:emit("0f 28 ce"); a:rip("f3 0f 5c 0d", real.goal_x); a:emit("f3 0f 59 c9")
a:emit("0f 28 e7 f3 0f 59 e4 f3 0f 58 cc")
a:emit("0f 2f 8c 24 88 00 00 00"); a:j("0f 83", "knext")
a:emit("f3 0f 11 8c 24 88 00 00 00 89 8c 24 8c 00 00 00")
a:emit("f3 0f 11 b4 24 90 00 00 00 f3 0f 11 bc 24 94 00 00 00")
a:mark("knext")
a:emit("83 f9 0b"); a:j("0f 83", "scan_done")
a:emit("b9 0b 00 00 00"); a:j("e9", "kscan")
a:mark("track_taker")
a:emit("b8"); a:bytes(memory.pack("f", 64.0)); a:emit("89 84 24 88 00 00 00")
a:rip("83 3d", real.sp_kind, "\x07"); a:j("0f 85", "tt_radius")
a:rip("83 3d", real.ms_half, "\x09"); a:j("0f 85", "tt_radius")
a:emit("b8"); a:bytes(memory.pack("f", 2025.0)); a:emit("89 84 24 88 00 00 00")
a:mark("tt_radius")
a:emit("c7 84 24 8c 00 00 00 ff ff ff ff 31 c9")
a:rip("83 3d", real.sp_kind, "\x07"); a:j("0f 84", "tt_named")
a:rip("83 3d", real.sp_kind, "\x06"); a:j("0f 85", "scan")
a:mark("tt_named")
a:rip("8b 0d", real.pk_slot); a:emit("ff c9 83 f9 16"); a:j("0f 83", "scan_zero")
a:emit("b8"); a:bytes(memory.pack("f", 1.0e9)); a:emit("89 84 24 88 00 00 00")
a:j("e9", "tt_slot")
a:mark("scan_zero")
a:emit("31 c9")
a:mark("scan")
a:rip("83 3d", real.sp_kind, "\x07"); a:j("0f 85", "tt_slot")
a:rip("83 3d", real.ms_half, "\x09"); a:j("0f 85", "tt_slot")
a:emit("85 c9"); a:j("0f 84", "next")
a:emit("83 f9 0b"); a:j("0f 84", "next")
a:mark("tt_slot")
a:emit("4d 8b 1c c9 49 81 fb 00 00 01 00"); a:j("0f 82", "next")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", "next")
a:emit("4d 39 13"); a:j("0f 85", "next")
a:emit("f3 41 0f 10 b3 24 06 00 00 f3 41 0f 10 bb 2c 06 00 00")
a:emit("0f 2e f6"); a:j("0f 8a", "next")
a:emit("0f 2e ff"); a:j("0f 8a", "next")
a:emit("0f 28 ce f3 0f 5c c8 f3 0f 59 c9")
a:emit("0f 28 e7"); a:rip("f3 0f 5c 25", real.sp_az); a:emit("f3 0f 59 e4 f3 0f 58 cc")
a:emit("0f 2f 8c 24 88 00 00 00"); a:j("0f 83", "next")
a:emit("f3 0f 11 8c 24 88 00 00 00 89 8c 24 8c 00 00 00")
a:emit("f3 0f 11 b4 24 90 00 00 00 f3 0f 11 bc 24 94 00 00 00")
a:mark("next")
a:rip("83 3d", real.sp_kind, "\x07"); a:j("0f 84", "next_named")
a:rip("83 3d", real.sp_kind, "\x06"); a:j("0f 85", "next_go")
a:mark("next_named")
a:rip("8b 05", real.pk_slot); a:emit("ff c8 83 f8 16"); a:j("0f 82", "scan_done")
a:mark("next_go")
a:emit("ff c1 83 f9 16"); a:j("0f 82", "scan")
a:mark("scan_done")
a:emit("83 bc 24 8c 00 00 00 ff"); a:j("0f 84", "no_player")
a:emit("8b 84 24 8c 00 00 00"); a:rip("89 05", real.sp_slot)
a:emit("f3 0f 10 a4 24 90 00 00 00 f3 0f 10 ac 24 94 00 00 00")
a:emit("f3 41 0f 10 48 34")
a:emit("f3 0f 10 b4 24 80 00 00 00 f3 0f 5c f4 f3 0f 59 f1 f3 0f 58 f4")
a:emit("f3 0f 10 bc 24 84 00 00 00 f3 0f 5c fd f3 0f 59 f9 f3 0f 58 fd")
a:rip("8b 05", real.sp_kind); a:emit("83 f8 07"); a:j("0f 84", "hd_kind_ok")
a:emit("83 f8 06"); a:j("0f 84", "hd_kind_ok")
a:emit("83 f8 05"); a:j("0f 84", "hd_kind_ok")
a:emit("83 f8 02"); a:j("0f 85", "have_target")
a:mark("hd_kind_ok")
a:rip("83 3d", real.hd_on, "\x01"); a:j("0f 85", "have_target")
a:emit("41 83 78 40 00"); a:j("0f 85", "have_target")
a:emit("f3 41 0f 10 48 34 0f 57 e4 0f 2e cc"); a:j("0f 85", "have_target")
fload(4, 1.3); a:emit("f3 41 0f 10 48 20 0f 2f cc"); a:j("0f 82", "have_target")
a:emit("8b 84 24 8c 00 00 00 4d 8b 1c c1")
a:u32(real.hd_tk, 1)
a:rip("83 3d", real.sp_aim_valid, "\x01"); a:j("0f 84", "hd_obj")
a:u32(real.hd_ok, 0)
a:j("e9", "hd_obj")
a:mark("tgt_cu")
a:rip("f3 0f 10 35", real.cu_px); a:rip("f3 0f 10 3d", real.cu_pz)
a:rip("83 3d", real.hd_on, "\x01"); a:j("0f 85", "have_target")
a:rip("83 3d", real.sp_aim_valid, "\x01"); a:j("0f 84", "hd_read")
a:u32(real.hd_ok, 0)
a:mark("hd_read")
a:rip("4c 8b 1d", real.cu_pobj)
a:mark("hd_obj")
a:emit("49 81 fb 00 00 01 00"); a:j("0f 82", "hd_stamp")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", "hd_stamp")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", "hd_stamp")
a:emit("4d 39 13"); a:j("0f 85", "hd_stamp")
a:emit("41 80 bb c8 07 00 00 00"); a:j("0f 84", "hd_stamp")
a:emit("4d 8b 93 d8 07 00 00")
a:emit("49 81 fa 00 00 01 00"); a:j("0f 82", "hd_stamp")
a:emit("49 39 c2"); a:j("0f 87", "hd_stamp")
a:rip("4c 8b 0d", real.anime_vtable); a:emit("4d 85 c9"); a:j("0f 84", "hd_stamp")
a:emit("4d 39 0a"); a:j("0f 85", "hd_stamp")
a:emit("41 80 ba 04 0a 00 00 00"); a:j("0f 84", "hd_stamp")
a:emit("f3 41 0f 10 8a b4 05 00 00 0f 2e c9"); a:j("0f 8a", "hd_stamp")
fload(4, -0.2); a:emit("0f 2f cc"); a:j("0f 82", "hd_stamp")
fload(4, 2.6); a:emit("0f 2f cc"); a:j("0f 87", "hd_stamp")
a:rip("f3 0f 11 0d", real.hd_raw_y)
a:rip("f3 0f 5c 0d", real.hd_h0); a:rip("f3 0f 11 0d", real.hd_ry)
for _, c in ipairs({ { "b0 05 00 00", "f3 0f 5c ce", real.hd_rx }, { "b8 05 00 00", "f3 0f 5c cf", real.hd_rz } }) do
a:emit("f3 41 0f 10 8a " .. c[1] .. " 0f 2e c9"); a:j("0f 8a", "hd_stamp")
a:emit(c[2])
a:emit("66 0f 7e c8 25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 1.6)); a:j("0f 87", "hd_stamp")
a:rip("f3 0f 11 0d", c[3])
end
a:rip("83 3d", real.sp_aim_valid, "\x01"); a:j("0f 85", "hd_snap")
a:rip("83 3d", real.hd_ok, "\x01"); a:j("0f 84", "hd_ease")
a:u32(real.hd_x, 0); a:u32(real.hd_y, 0); a:u32(real.hd_z, 0); a:u32(real.hd_ok, 1)
a:mark("hd_ease")
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.hd_time)
a:emit("f3 48 0f 2a e0 0f 28 ec"); fload(1, 0.002); a:emit("f3 0f 59 e9")
fload(1, 1 / 250); a:emit("f3 0f 59 e1"); fload(1, 1.0); a:emit("f3 0f 5d e1")
for _, c in ipairs({ { real.hd_rx, real.hd_x }, { real.hd_ry, real.hd_y }, { real.hd_rz, real.hd_z } }) do
a:rip("f3 0f 10 0d", c[1]); a:rip("f3 0f 5c 0d", c[2]); a:emit("f3 0f 59 cc f3 0f 5d cd")
a:emit("66 0f 7e c8 35 00 00 00 80 66 0f 6e c8 f3 0f 5d cd 66 0f 7e c8 35 00 00 00 80 66 0f 6e c8")
a:rip("f3 0f 58 0d", c[2]); a:rip("f3 0f 11 0d", c[2])
end
a:j("e9", "hd_stamp")
a:mark("hd_snap")
for _, c in ipairs({ { real.hd_rx, real.hd_x }, { real.hd_ry, real.hd_y }, { real.hd_rz, real.hd_z } }) do
a:rip("8b 05", c[1]); a:rip("89 05", c[2])
end
a:u32(real.hd_ok, 1)
a:mark("hd_stamp")
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.hd_time)
a:rip("83 3d", real.hd_ok, "\x01"); a:j("0f 85", "have_target")
a:emit("f3 41 0f 10 48 20"); fload(4, 0.95); a:emit("f3 0f 5c cc")
fload(4, 1 / 0.65); a:emit("f3 0f 59 cc 0f 57 e4 f3 0f 5f cc")
fload(4, 1.0); a:emit("f3 0f 5d cc")
a:rip("f3 0f 10 25", real.hd_x); a:emit("f3 0f 59 e1 f3 0f 58 f4")
a:rip("f3 0f 10 25", real.hd_z); a:emit("f3 0f 59 e1 f3 0f 58 fc")
a:j("e9", "have_target")
local function crowd_pass(radius_field, fail, include_taker, min_count)
local L = "cp" .. radius_field .. "_"
fload(1, 1.0); a:emit("0f 57 d2 0f 57 db 0f 57 ed 31 c9")
a:mark(L .. "scan")
a:emit("4d 8b 1c c9 49 81 fb 00 00 01 00"); a:j("0f 82", L .. "next")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", L .. "next")
a:emit("4d 39 13"); a:j("0f 85", L .. "next")
a:emit("f3 41 0f 10 b3 24 06 00 00 f3 41 0f 10 bb 2c 06 00 00")
a:emit("0f 2e f6"); a:j("0f 8a", L .. "next")
a:emit("0f 2e ff"); a:j("0f 8a", L .. "next")
if not include_taker then
a:emit("0f 28 e6"); a:rip("f3 0f 5c 25", real.sp_ax); a:emit("f3 0f 59 e4"); a:rip("f3 0f 11 25", real.cr_tmp)
a:emit("0f 28 e7"); a:rip("f3 0f 5c 25", real.sp_az); a:emit("f3 0f 59 e4"); a:rip("f3 0f 58 25", real.cr_tmp)
a:rip("0f 2f 25", real.cr_ex); a:j("0f 82", L .. "next")
end
a:emit("0f 28 e6"); a:rip("f3 0f 5c 25", real.cr_cx); a:emit("f3 0f 59 e4"); a:rip("f3 0f 11 25", real.cr_tmp)
a:emit("0f 28 e7"); a:rip("f3 0f 5c 25", real.cr_cz); a:emit("f3 0f 59 e4"); a:rip("f3 0f 58 25", real.cr_tmp)
a:rip("0f 2f 25", radius_field); a:j("0f 87", L .. "next")
a:emit("f3 0f 58 d6 f3 0f 58 df f3 0f 58 e9")
a:mark(L .. "next")
a:emit("ff c1 83 f9 16"); a:j("0f 82", L .. "scan")
a:rip("f3 0f 11 2d", real.cr_n)
fload(4, min_count or 2.0); a:emit("0f 2f ec"); a:j("0f 82", fail)
a:emit("f3 0f 5e d5 f3 0f 5e dd"); a:rip("f3 0f 11 15", real.cr_cx); a:rip("f3 0f 11 1d", real.cr_cz)
end
a:mark("tgt_crowd")
a:rip("4c 8b 0d", real.players); a:emit("4d 85 c9"); a:j("0f 84", "no_player")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", "no_player")
a:emit("f3 0f 10 a4 24 80 00 00 00"); a:rip("f3 0f 11 25", real.cr_cx)
a:emit("f3 0f 10 a4 24 84 00 00 00"); a:rip("f3 0f 11 25", real.cr_cz)
crowd_pass(real.cr_r1, "no_player")
crowd_pass(real.cr_r2, "crowd_mean")
a:mark("crowd_mean")
a:rip("f3 0f 10 35", real.cr_cx)
a:emit("f3 0f 10 a4 24 80 00 00 00 f3 0f 5c e6"); a:rip("f3 0f 59 25", real.cr_blend); a:emit("f3 0f 58 f4")
a:rip("f3 0f 10 3d", real.cr_cz)
a:emit("f3 0f 10 a4 24 84 00 00 00 f3 0f 5c e7"); a:rip("f3 0f 59 25", real.cr_blend); a:emit("f3 0f 58 fc")
a:rip("83 3d", real.box_motion, "\0"); a:j("0f 84", "crowd_ease")
a:rip("83 3d", real.sp_state, "\x03"); a:j("0f 85", "crowd_ease")
a:rip("8b 05", real.box_target); a:emit("83 f8 15"); a:j("0f 87", "crowd_ease")
a:emit("4d 8b 1c c1 49 81 fb 00 00 01 00"); a:j("0f 82", "crowd_ease")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", "crowd_ease")
a:emit("4d 39 13"); a:j("0f 85", "crowd_ease")
a:emit("f3 41 0f 10 a3 24 06 00 00 0f 2e e4"); a:j("0f 8a", "crowd_ease")
a:emit("f3 41 0f 10 ab 2c 06 00 00 0f 2e ed"); a:j("0f 8a", "crowd_ease")
a:emit("f3 0f 5c f4"); a:rip("f3 0f 59 35", real.box_pull); a:emit("f3 0f 58 f4")
a:emit("f3 0f 5c fd"); a:rip("f3 0f 59 3d", real.box_pull); a:emit("f3 0f 58 fd")
a:mark("crowd_ease")
a:rip("83 3d", real.sp_aim_valid, "\x01"); a:j("0f 85", "crowd_snap")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sp_aim_time)
a:emit("f3 49 0f 2a cb"); a:rip("f3 0f 59 0d", real.cr_ease)
fload(4, 1.0); a:emit("f3 0f 5d cc")
a:rip("f3 0f 10 25", real.cr_x); a:emit("f3 0f 5c f4 f3 0f 59 f1 f3 0f 58 f4")
a:rip("f3 0f 10 25", real.cr_z); a:emit("f3 0f 5c fc f3 0f 59 f9 f3 0f 58 fc")
a:mark("crowd_snap")
a:rip("f3 0f 11 35", real.cr_x); a:rip("f3 0f 11 3d", real.cr_z)
a:u32(real.sp_slot, 0xfffffffe)
a:j("e9", "have_target")
a:mark("tgt_group")
a:rip("4c 8b 0d", real.players); a:emit("4d 85 c9"); a:j("0f 84", "tgt_cu")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", "tgt_cu")
a:rip("8b 05", real.cu_px); a:rip("89 05", real.cr_cx)
a:rip("8b 05", real.cu_pz); a:rip("89 05", real.cr_cz)
crowd_pass(real.cr_g, "tgt_cu", true, 1.0)
fload(4, 0.2)
a:rip("f3 0f 10 35", real.cr_cx); a:rip("f3 0f 5c 35", real.cu_px); a:emit("f3 0f 59 f4"); a:rip("f3 0f 58 35", real.cu_px)
a:rip("f3 0f 10 3d", real.cr_cz); a:rip("f3 0f 5c 3d", real.cu_pz); a:emit("f3 0f 59 fc"); a:rip("f3 0f 58 3d", real.cu_pz)
a:rip("83 3d", real.sp_aim_valid, "\x01"); a:j("0f 85", "crowd_snap")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sp_aim_time)
a:emit("f3 49 0f 2a cb"); fload(4, 1 / 200); a:emit("f3 0f 59 cc")
fload(4, 1.0); a:emit("f3 0f 5d cc")
a:rip("f3 0f 10 25", real.cr_x); a:emit("f3 0f 5c f4 f3 0f 59 f1 f3 0f 58 f4")
a:rip("f3 0f 10 25", real.cr_z); a:emit("f3 0f 5c fc f3 0f 59 f9 f3 0f 58 fc")
a:j("e9", "crowd_snap")
a:mark("no_player")
a:u32(real.sp_slot, 0xffffffff)
a:emit("f3 0f 10 b4 24 80 00 00 00 f3 0f 10 bc 24 84 00 00 00")
a:mark("have_target")
a:rip("83 3d", real.sp_aim_valid, "\x01"); a:j("0f 84", "smooth")
a:rip("f3 0f 11 35", real.sp_aim_x); a:rip("f3 0f 11 3d", real.sp_aim_z)
a:u32(real.sp_aim_valid, 1)
a:j("e9", "aim_time")
a:mark("smooth")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sp_aim_time)
a:emit("f3 49 0f 2a cb")
a:rip("83 3d", real.sp_state, "\x04"); a:j("0f 85", "pan_not_follow")
a:rip("83 3d", real.rel_on, "\x01"); a:j("0f 85", "pan_not_follow")
a:emit("f3 0f 11 8c 24 98 00 00 00")
fload(4, 1 / 450); a:emit("f3 0f 59 cc"); fload(4, 1.0); a:emit("f3 0f 5d cc")
a:rip("f3 0f 10 25", real.sp_aim_x); a:emit("f3 0f 5c f4 f3 0f 59 f1")
a:rip("f3 0f 10 2d", real.sp_aim_z); a:emit("f3 0f 5c fd f3 0f 59 f9")
a:rip("f3 0f 10 25", real.sp_aim_x); a:emit("f3 0f 5c 62 0c"); a:rip("f3 0f 11 25", real.fol_ux)
a:rip("f3 0f 10 2d", real.sp_aim_z); a:emit("f3 0f 5c 6a 14"); a:rip("f3 0f 11 2d", real.fol_uz)
a:emit("f3 0f 59 e4 f3 0f 59 ed f3 0f 58 e5 f3 0f 51 e4"); fload(5, 0.001); a:emit("f3 0f 5f e5")
a:rip("f3 0f 10 2d", real.fol_ux); a:emit("f3 0f 5e ec"); a:rip("f3 0f 11 2d", real.fol_ux)
a:rip("f3 0f 10 2d", real.fol_uz); a:emit("f3 0f 5e ec"); a:rip("f3 0f 11 2d", real.fol_uz)
fload(5, 0.5); a:emit("f3 0f 5f e5 f3 0f 11 a4 24 9c 00 00 00")
a:emit("0f 28 ce"); a:rip("f3 0f 59 0d", real.fol_ux); a:emit("0f 28 e7"); a:rip("f3 0f 59 25", real.fol_uz)
a:emit("f3 0f 58 cc"); a:rip("f3 0f 11 0d", real.fol_p)
a:rip("f3 0f 10 25", real.fol_ux); a:emit("f3 0f 59 e1 f3 0f 5c f4")
a:rip("f3 0f 10 25", real.fol_uz); a:emit("f3 0f 59 e1 f3 0f 5c fc")
a:emit("0f 28 ce f3 0f 59 c9 0f 28 e7 f3 0f 59 e7 f3 0f 58 cc f3 0f 51 c9")
fload(5, math.rad(180) / 1e6); a:emit("f3 0f 59 ac 24 98 00 00 00"); a:rip("f3 0f 58 2d", real.fol_v)
fload(4, math.rad(60) / 1000); a:emit("f3 0f 5d ec")
a:emit("f3 0f 59 ac 24 98 00 00 00 f3 0f 59 ac 24 9c 00 00 00")
a:emit("0f 2f cd"); a:j("0f 86", "fol_step_ok")
a:emit("0f 28 e5 f3 0f 5e e9 f3 0f 59 f5 f3 0f 59 fd 0f 28 cc")
a:mark("fol_step_ok")
fload(4, 1.0); a:emit("0f 2f a4 24 98 00 00 00"); a:j("0f 87", "fol_rate_kept")
fload(4, 0.001); a:emit("f3 0f 10 ac 24 98 00 00 00 f3 0f 5f ec f3 0f 59 ac 24 9c 00 00 00 f3 0f 5e cd")
a:rip("f3 0f 11 0d", real.fol_v)
a:mark("fol_rate_kept")
a:rip("f3 0f 10 0d", real.fol_p)
a:rip("f3 0f 10 25", real.fol_ux); a:emit("f3 0f 59 e1 f3 0f 58 f4")
a:rip("f3 0f 10 25", real.fol_uz); a:emit("f3 0f 59 e1 f3 0f 58 fc")
a:rip("f3 0f 58 35", real.sp_aim_x); a:rip("f3 0f 11 35", real.sp_aim_x)
a:rip("f3 0f 58 3d", real.sp_aim_z); a:rip("f3 0f 11 3d", real.sp_aim_z)
a:j("e9", "aim_time")
a:mark("pan_not_follow")
a:u32(real.fol_v, 0)
a:emit("41 83 78 44 02"); a:j("0f 84", "pan_fast")
a:emit("41 83 78 44 00"); a:j("0f 84", "pan_quick")
a:rip("f3 0f 59 0d", real.box_pan_inv); a:j("e9", "pan_have")
a:mark("pan_fast"); fload(4, 1 / 70); a:emit("f3 0f 59 cc"); a:j("e9", "pan_have")
a:mark("pan_quick"); fload(4, 1 / 140); a:emit("f3 0f 59 cc")
a:mark("pan_have")
fload(4, 1.0); a:emit("f3 0f 5d cc")
a:rip("f3 0f 10 25", real.sp_aim_x); a:emit("f3 0f 5c f4 f3 0f 59 f1 f3 0f 58 f4")
a:rip("f3 0f 11 35", real.sp_aim_x)
a:rip("f3 0f 10 2d", real.sp_aim_z); a:emit("f3 0f 5c fd f3 0f 59 f9 f3 0f 58 fd")
a:rip("f3 0f 11 3d", real.sp_aim_z)
a:mark("aim_time")
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.sp_aim_time)
a:rip("f3 0f 10 0d", real.sp_aim_x); a:emit("f3 0f 11 0a")
a:rip("f3 0f 10 0d", real.sp_aim_z); a:emit("f3 0f 11 4a 08")
a:emit("f3 41 0f 10 48 20"); hd_lift(); a:emit("f3 0f 11 4a 04")
a:mark("lens")
a:emit("41 8b 40 54")
a:emit("83 f8 02"); a:j("0f 84", "tight_mid")
a:emit("83 f8 01"); a:j("0f 84", "tight_corner")
a:emit("83 f8 03"); a:j("0f 84", "tight_sp2")
a:emit("83 f8 04"); a:j("0f 84", "tight_box")
a:rip("8b 05", real.sp_tight); a:j("e9", "tight_have")
a:mark("tight_mid"); a:rip("8b 05", real.sp_mid_tight); a:j("e9", "tight_have")
a:mark("tight_sp2")
a:rip("83 3d", real.sp_kind, "\x05"); a:j("0f 85", "tight_sp2_pk")
a:rip("8b 05", real.gk_tight); a:j("e9", "tight_have")
a:mark("tight_sp2_pk")
a:rip("83 3d", real.sp_kind, "\x07"); a:j("0f 85", "tight_sp2_fk")
a:rip("8b 05", real.pk_tight); a:j("e9", "tight_have")
a:mark("tight_sp2_fk")
a:rip("8b 05", real.sp2_tight); a:j("e9", "tight_have")
a:mark("tight_box"); a:rip("8b 05", real.box_tight); a:j("e9", "tight_have")
a:mark("tight_corner"); a:rip("8b 05", real.sp_corner_tight)
a:mark("tight_have")
a:emit("83 f8 03"); a:j("0f 85", "not_mixed")
a:rip("8b 05", real.sp_pick); a:emit("0f b6 c0 6b c0 64 c1 e8 08")
a:rip("8b 0d", real.w_throw_tv)
a:emit("41 83 78 54 04"); a:j("0f 85", "mix_nb")
a:rip("8b 0d", real.w_box_tv); a:j("e9", "mix_w")
a:mark("mix_nb")
a:emit("41 83 78 54 01"); a:j("0f 84", "mix_cw")
a:emit("41 83 78 54 03"); a:j("0f 85", "mix_w")
a:mark("mix_cw")
a:rip("8b 0d", real.w_corner_tv)
a:mark("mix_w")
a:emit("39 c8"); a:j("0f 83", "mix_tight")
a:emit("b8 02 00 00 00"); a:j("e9", "not_mixed")
a:mark("mix_tight"); a:emit("b8 01 00 00 00")
a:mark("not_mixed")
a:emit("83 f8 02"); a:j("0f 86", "tight_ok")
a:emit("31 c0")
a:mark("tight_ok")
a:emit("f3 41 0f 10 44 80 24")
a:emit("41 83 78 14 05"); a:j("0f 85", "h_have")
a:rip("f3 0f 10 0d", real.gdist); a:rip("f3 0f 59 0d", real.kick_hk); a:emit("f3 0f 58 c1")
a:rip("f3 0f 5d 05", real.kick_hmax)
a:mark("h_have")
a:emit("f3 41 0f 10 48 78 0f 57 e4 0f 2f cc"); a:j("0f 86", "kz_no")
a:emit("41 83 78 7c 00"); a:j("0f 84", "kz_kick")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.pv_t); a:j("0f 8c", "kz_no")
a:emit("f3 49 0f 2a e3 f3 41 0f 2a 68 7c f3 0f 5e e5"); fload(5, 1.0); a:emit("f3 0f 5d e5")
a:j("e9", "kz_curve")
a:mark("kz_kick")
a:rip("48 83 3d", real.pk_zoom_at, "\0"); a:j("0f 84", "kz_no")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.pk_zoom_at); a:j("0f 8c", "kz_no")
a:emit("f3 49 0f 2a e3"); fload(5, 1 / 1100); a:emit("f3 0f 59 e5"); fload(5, 1.0); a:emit("f3 0f 5d e5")
a:mark("kz_curve")
a:emit("0f 28 ec f3 0f 59 ec"); a:rip("f3 0f 11 2d", real.kz_tmp)
fload(5, 3.0); a:emit("f3 0f 58 e4 f3 0f 5c ec"); a:rip("f3 0f 59 2d", real.kz_tmp)
fload(4, 1.0); a:emit("f3 0f 5c cc f3 0f 59 cd f3 0f 58 cc f3 0f 5e c1")
a:mark("kz_no")
a:emit("0f 57 c9 0f 2f c1"); a:j("0f 86", "restore")
a:rip("83 3d", real.sp_state, "\x04"); a:j("0f 85", "h_follow_no")
a:rip("83 3d", real.rel_on, "\x01"); a:j("0f 85", "h_follow_no")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sp_release)
a:emit("f3 49 0f 2a cb"); fload(4, 1 / 1000); a:emit("f3 0f 59 cc"); fload(4, 1.2); a:emit("f3 0f 5d cc")
fload(4, 1.0); a:emit("f3 0f 58 cc f3 0f 59 c1")
a:mark("h_follow_no")
a:rip("83 3d", real.sw_on, "\x02"); a:j("0f 85", "sw_h_no")
a:rip("4c 8b 1d", real.start); a:rip("4c 3b 1d", real.sw_start); a:j("0f 85", "sw_h_no")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sw_t); a:j("0f 8c", "sw_h_no")
a:emit("f3 49 0f 2a cb"); fload(4, 1 / 700); a:emit("f3 0f 59 cc"); fload(4, 1.0); a:emit("f3 0f 5d cc")
fload(4, 2.0); a:emit("f3 0f 5c e1 f3 0f 59 e1")
fload(1, 1.0); a:emit("f3 0f 58 cc f3 0f 59 c1")
a:mark("sw_h_no")
a:emit("41 83 78 44 01"); a:j("0f 85", "motion_done")
a:rip("83 3d", real.box_motion, "\0"); a:j("0f 84", "motion_done")
a:rip("83 3d", real.sp_state, "\x03"); a:j("0f 85", "motion_done")
local function tri_smooth()
a:emit("f3 0f 2c c1 f3 0f 2a e0 f3 0f 5c cc f3 0f 58 c9")
fload(4, 1.0); a:emit("f3 0f 5c cc")
a:emit("66 0f 7e c8 25 ff ff ff 7f 66 0f 6e c8")
fload(4, 1.0); a:emit("f3 0f 5c e1")
a:emit("0f 28 cc f3 0f 59 cc f3 0f 58 e4")
fload(2, 3.0); a:emit("f3 0f 5c d4 f3 0f 59 ca")
end
a:rip("83 3d", real.box_sweep, "\x01"); a:j("0f 85", "sweep_no")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.vstart)
a:emit("f3 49 0f 2a eb")
a:emit("0f 28 cd"); a:rip("f3 0f 5e 0d", real.mo_pan_ms)
tri_smooth()
a:emit("f3 0f 58 c9"); fload(4, 1.0); a:emit("f3 0f 5c cc")
a:rip("f3 0f 59 0d", real.mo_pan)
a:emit("f3 0f 58 4a 08 f3 0f 11 4a 08")
a:emit("0f 28 cd"); a:rip("f3 0f 5e 0d", real.mo_zoom_ms)
tri_smooth()
a:rip("f3 0f 59 0d", real.mo_zoom)
fload(4, 1.0); a:emit("f3 0f 5c e1 f3 0f 59 c4")
a:j("e9", "motion_done")
a:mark("sweep_no")
a:rip("4c 8b 1d", real.vstart); a:rip("4c 3b 1d", real.bx_vstart); a:j("0f 84", "bx_ease")
a:rip("4c 89 1d", real.bx_vstart)
a:rip("8b 05", real.box_tzoom); a:rip("89 05", real.bx_zoom)
a:j("e9", "bx_time")
a:mark("bx_ease")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.bx_time)
a:emit("f3 49 0f 2a cb"); a:rip("f3 0f 59 0d", real.box_zoom_inv)
fload(4, 1.0); a:emit("f3 0f 5d cc")
a:rip("f3 0f 10 25", real.box_tzoom); a:rip("f3 0f 5c 25", real.bx_zoom)
a:emit("f3 0f 59 e1"); a:rip("f3 0f 58 25", real.bx_zoom); a:rip("f3 0f 11 25", real.bx_zoom)
a:mark("bx_time")
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.bx_time)
a:rip("f3 0f 10 0d", real.bx_zoom); fload(4, 0.4); a:emit("f3 0f 5f cc")
fload(4, 1.3); a:emit("f3 0f 5d cc f3 0f 59 c1")
a:mark("motion_done")
a:rip("83 3d", real.op_level, "\0"); a:j("0f 84", "drift_done")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.op_time)
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.op_time)
a:emit("49 81 fb c8 00 00 00"); a:j("0f 86", "dt_ok")
a:emit("41 bb c8 00 00 00")
a:mark("dt_ok")
a:rip("48 8b 05", real.now); a:rip("48 3b 05", real.op_next); a:j("0f 82", "no_new")
a:emit("52 0f 31 5a 69 c0 b1 79 37 9e 41 89 c2")
a:emit("c1 e8 09 25 ff 7f 00 00 f3 0f 2a c8")
fload(4, 2 / 32767); a:emit("f3 0f 59 cc"); fload(4, 1.0); a:emit("f3 0f 5c cc")
a:rip("f3 0f 11 0d", real.op_tx)
a:emit("44 89 d0 25 ff 7f 00 00 f3 0f 2a c8")
fload(4, 2 / 32767); a:emit("f3 0f 59 cc"); fload(4, 1.0); a:emit("f3 0f 5c cc")
a:rip("f3 0f 11 0d", real.op_ty)
a:emit("44 89 d0 c1 e8 18 8d 04 40 05 8a 02 00 00")
a:rip("48 03 05", real.now); a:rip("48 89 05", real.op_next)
a:mark("no_new")
a:emit("f3 49 0f 2a e3"); fload(5, 1 / 350); a:emit("f3 0f 59 e5")
fload(5, 1.0); a:emit("f3 0f 5d e5")
for _, chain in ipairs({{real.op_tx, real.op_vx, real.op_x}, {real.op_ty, real.op_vy, real.op_y}}) do
for stage = 1, 2 do
a:rip("f3 0f 10 0d", chain[stage]); a:rip("f3 0f 5c 0d", chain[stage + 1])
a:emit("f3 0f 59 cc"); a:rip("f3 0f 58 0d", chain[stage + 1]); a:rip("f3 0f 11 0d", chain[stage + 1])
end
end
a:rip("83 3d", real.op_level, "\x02"); a:j("0f 84", "handheld")
a:rip("83 3d", real.op_level, "\x03"); a:j("0f 85", "op_subtle")
a:rip("f6 05", real.vstart, "\x10"); a:j("0f 85", "handheld")
a:mark("op_subtle")
fload(5, 0.035); a:j("e9", "amp")
a:mark("handheld"); fload(5, 0.075)
a:mark("amp"); fload(4, 4.0); a:emit("f3 0f 5d e0 f3 0f 59 ec")
a:rip("f3 0f 10 0d", real.op_x); a:emit("f3 0f 59 cd f3 0f 58 0a f3 0f 11 0a")
a:rip("f3 0f 10 0d", real.op_x); a:emit("f3 0f 59 cd"); fload(4, 0.3)
a:emit("f3 0f 59 cc f3 0f 58 4a 08 f3 0f 11 4a 08")
a:rip("f3 0f 10 0d", real.op_y); a:emit("f3 0f 59 cd"); fload(4, 0.6)
a:emit("f3 0f 59 cc f3 0f 58 4a 04 f3 0f 11 4a 04")
a:mark("drift_done")
a:emit("f3 0f 10 4a 0c f3 0f 5c 0a f3 0f 59 c9")
a:emit("f3 0f 10 52 10 f3 0f 5c 52 04 f3 0f 59 d2 f3 0f 58 ca")
a:emit("f3 0f 10 52 14 f3 0f 5c 52 08 f3 0f 59 d2 f3 0f 58 ca f3 0f 51 c9")
fload(2, 0.5); a:emit("f3 0f 5f ca")
a:emit("f3 0f 5e c1 0f 2e c0"); a:j("0f 8a", "restore")
fload(2, 1.2); a:emit("f3 0f 5d c2")
fload(2, 0.004); a:emit("f3 0f 5f c2")
a:rip("83 3d", real.sp_state, "\x04"); a:j("0f 85", "lens_not_follow")
a:rip("83 3d", real.rel_on, "\x01"); a:j("0f 85", "lens_not_follow")
a:rip("f3 0f 10 0d", real.sp_lens); a:emit("0f 2e c9"); a:j("0f 8a", "lens_store")
fload(2, 0.004); a:emit("0f 2f ca"); a:j("0f 82", "lens_store")
fload(2, 0.05)
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sp_release)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 1200)); a:j("0f 82", "lens_follow_k")
fload(2, 0.012)
a:mark("lens_follow_k")
a:emit("f3 0f 5c c1 f3 0f 59 c2 f3 0f 58 c1")
a:j("e9", "lens_store")
a:mark("lens_not_follow")
a:emit("41 83 78 60 00"); a:j("0f 84", "lens_store")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.vstart)
a:emit("49 83 fb 50"); a:j("0f 82", "lens_store")
a:rip("f3 0f 10 0d", real.sp_lens); a:emit("0f 2e c9"); a:j("0f 8a", "lens_store")
a:emit("f3 0f 5c c1"); fload(2, 0.06); a:emit("f3 0f 59 c2 f3 0f 58 c1")
a:mark("lens_store")
a:rip("f3 0f 11 05", real.sp_lens)
a:emit("f3 0f 11 42 30")
a:mark("restore")
a:u32(real.glide_last_ok, 0)
a:rip("8b 05", real.sp_view); a:emit("83 f8 5f"); a:j("0f 87", "cap_done")
a:emit("c1 e0 07"); a:rip("4c 8d 1d", real.sp_views); a:emit("4c 01 d8")
a:emit("83 38 00"); a:j("0f 85", "cap_done")
a:emit("83 78 30 04"); a:j("0f 85", "cap_done")
for i, off in ipairs({ 0, 4, 8, 0x0c, 0x10, 0x14, 0x30 }) do
a:emit(string.format("8b 42 %02x", off)); a:rip("89 05", real.glide_last + (i - 1) * 4)
end
a:u32(real.glide_last_ok, 1)
a:mark("cap_done")
a:rip("e8", real.fr_save)
for n = 0, 7 do a:emit(string.format("f3 0f 6f %02x 24 %02x", 0x44 + n * 8, n * 16)) end
a:emit("48 81 c4 a0 00 00 00 41 5b 41 5a 41 59 41 58 59 58 9d")
a:mark("out"); a:emit("c3")
return a:finish()
end
local function build_extension(base)
local a = broadcast_assembler(base, real.ext_code)
local function entry(name) real["ext_" .. name] = real.ext_code + #a.code end
entry("touch")
a:emit("51 52 41 51 41 52 41 53 48 83 ec 28 f3 0f 7f 64 24 00 f3 0f 7f 6c 24 10")
a:rip("f3 0f 10 25", real.cu_by); a:rip("0f 2f 25", real.touch_h)
a:j("0f 87", "t_done"); a:j("0f 8a", "t_done")
a:rip("4c 8b 0d", real.players); a:emit("4d 85 c9"); a:j("0f 84", "t_done")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", "t_done")
for team = 0, 1 do
local L = "t" .. team .. "_"
a:emit("b8"); a:bytes(memory.pack("f", 2.25)); a:rip("89 05", real.cu_best)
a:emit("ba ff ff ff ff b9"); a:bytes(memory.pack("u32", team * 11))
a:mark(L .. "scan")
a:emit("4d 8b 1c c9 49 81 fb 00 00 01 00"); a:j("0f 82", L .. "next")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", L .. "next")
a:emit("4d 39 13"); a:j("0f 85", L .. "next")
a:emit("f3 41 0f 10 a3 24 06 00 00 0f 2e e4"); a:j("0f 8a", L .. "next")
a:emit("f3 41 0f 10 ab 2c 06 00 00 0f 2e ed"); a:j("0f 8a", L .. "next")
a:rip("f3 0f 5c 25", real.sp_bx); a:emit("f3 0f 59 e4")
a:rip("f3 0f 5c 2d", real.sp_bz); a:emit("f3 0f 59 ed f3 0f 58 e5")
a:rip("0f 2f 25", real.cu_best); a:j("0f 83", L .. "next")
a:rip("f3 0f 11 25", real.cu_best); a:emit("89 ca")
a:mark(L .. "next")
a:emit("ff c1 83 f9"); a:bytes(string.char(team * 11 + 11)); a:j("0f 82", L .. "scan")
a:emit("83 fa ff"); a:j("0f 84", L .. "none")
a:rip("89 15", team == 0 and real.t_home or real.t_away)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", team == 0 and real.t_home_time or real.t_away_time)
a:mark(L .. "none")
end
a:mark("t_done")
a:rip("e8", real.tc_code)
a:emit("f3 0f 6f 64 24 00 f3 0f 6f 6c 24 10 48 83 c4 28 41 5b 41 5a 41 59 5a 59 c3")
entry("kick")
a:rip("83 3d", real.variant, "\x01"); a:j("0f 82", "k_out")
a:rip("83 3d", real.variant, "\x02"); a:j("0f 87", "k_out")
a:emit("85 c0"); a:j("0f 84", "k_out")
a:emit("48 83 ec 18 f3 0f 7f 64 24 00")
a:rip("f3 0f 10 25", real.gdist); a:rip("0f 2f 25", real.kick_range); a:j("0f 87", "k_far")
a:emit("41 3b 42 34"); a:j("0f 85", "k_restore")
a:rip("f3 0f 10 25", real.sp_az); a:emit("f3 0f 59 e4"); a:rip("0f 2f 25", real.kick_wide)
a:j("0f 86", "k_restore")
a:emit("41 8b 42 30"); a:j("e9", "k_restore")
a:mark("k_far")
a:emit("31 c0")
a:mark("k_restore")
a:emit("f3 0f 6f 64 24 00 48 83 c4 18")
a:mark("k_out")
a:emit("c3")
entry("kick_end")
a:rip("8b 05", real.kick_end_ms); a:emit("85 c0"); a:j("0f 84", "ke_now")
a:emit("41 53")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sp_release); a:emit("49 01 c3")
a:rip("44 3b 1d", real.sp_hold_ms); a:j("0f 83", "ke_keep")
a:rip("44 89 1d", real.sp_hold_ms)
a:mark("ke_keep")
a:emit("41 5b 31 c0 c3")
a:mark("ke_now")
a:emit("b8 01 00 00 00 c3")
entry("ko")
a:rip("e8", real.ch_code)
a:emit("41 53")
a:rip("4c 8b 1d", real.now); a:rip("4c 3b 1d", real.ko_blend_until); a:j("0f 83", "ko_keep_done")
a:rip("4c 8b 1d", real.context); a:emit("41 c6 83 a0 00 00 00 00")
a:mark("ko_keep_done")
a:rip("83 3d", real.sp_kind, "\x08"); a:j("0f 85", "ko_none")
a:rip("83 3d", real.sp_state, "\0"); a:j("0f 85", "ko_none")
a:rip("83 3d", real.ko_on, "\0"); a:j("0f 85", "ko_cut")
a:rip("4c 8b 1d", real.now); a:rip("4c 3b 1d", real.ko_hold); a:j("0f 83", "ko_none")
a:mark("ko_cut")
a:u32(real.style_state, 0); a:u32(real.sp_aim_valid, 0)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.vstart)
a:emit("49 81 c3"); a:bytes(memory.pack("u32", 1500))
a:rip("4c 89 1d", real.cut_until); a:rip("4c 89 1d", real.ko_blend_until)
a:u32(real.snap_pending, 1); a:u32(real.sp_cutout, 1)
a:u32(real.sp_kind, 0); a:u32(real.ko_on, 0)
a:rip("4c 8b 1d", real.context); a:emit("41 c6 83 a0 00 00 00 00")
a:emit("41 5b b8 01 00 00 00 c3")
a:mark("ko_none")
a:emit("41 5b 31 c0 c3")
entry("kbc")
a:rip("83 3d", real.keeper_bc, "\0"); a:j("0f 84", "kbc_no")
a:emit("41 53")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sp_astart)
a:rip("8b 05", real.sp_astart); a:emit("25 ff 03 00 00 05"); a:bytes(memory.pack("u32", 2300))
a:emit("49 39 c3"); a:j("0f 83", "kbc_yes")
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 1200)); a:j("0f 82", "kbc_keep")
a:rip("8b 05", real.cu_by); a:emit("3d"); a:bytes(memory.pack("f", 0.45)); a:j("0f 82", "kbc_yes")
a:emit("3d"); a:bytes(memory.pack("f", 2.6)); a:j("0f 87", "kbc_yes")
a:mark("kbc_keep")
a:emit("41 5b")
a:mark("kbc_no")
a:emit("31 c0 c3")
a:mark("kbc_yes")
a:emit("41 5b b8 01 00 00 00 c3")
local function cut_now()
a:u32(real.style_state, 0); a:u32(real.sp_aim_valid, 0)
a:emit("41 53")
a:rip("4c 8b 1d", real.now); a:emit("49 81 c3 2c 01 00 00"); a:rip("4c 89 1d", real.cut_until)
a:u32(real.snap_pending, 1)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.vstart)
a:emit("41 5b")
end
local pos_n = 0
local function slot_pos(xf, zf, fail)
pos_n = pos_n + 1
local L = "spos" .. pos_n .. "_"
a:emit("41 51 41 52 41 53")
a:emit("83 f8 15"); a:j("0f 87", L .. "f")
a:rip("4c 8b 0d", real.players); a:emit("4d 85 c9"); a:j("0f 84", L .. "f")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", L .. "f")
a:emit("4d 8b 1c c1 49 81 fb 00 00 01 00"); a:j("0f 82", L .. "f")
a:emit("49 b9 ff ff ff ff ff 7f 00 00 4d 39 cb"); a:j("0f 87", L .. "f")
a:emit("4d 39 13"); a:j("0f 85", L .. "f")
for i, off in ipairs({ 0x624, 0x62c }) do
a:emit("45 8b 8b"); a:bytes(memory.pack("u32", off))
a:emit("45 89 ca 41 81 e2 00 00 80 7f 41 81 fa 00 00 80 7f"); a:j("0f 84", L .. "f")
a:rip("44 89 0d", i == 1 and xf or zf)
end
if xf == real.cu_px or xf == real.cg_x then a:rip("4c 89 1d", real.cu_pobj) end
a:emit("41 5b 41 5a 41 59"); a:j("e9", L .. "ok")
a:mark(L .. "f")
a:emit("41 5b 41 5a 41 59"); a:j("e9", fail)
a:mark(L .. "ok")
end
entry("cpl_start")
a:emit("51 52 41 50 41 51 41 52 41 53")
a:rip("4c 8d 15", real.cpl_near_v); a:rip("8b 0d", real.cpl_near_n)
a:emit("45 85 c9"); a:j("0f 84", "cs_have")
a:rip("4c 8d 15", real.cpl_far_v); a:rip("8b 0d", real.cpl_far_n)
a:mark("cs_have")
a:emit("83 f9 06"); a:j("0f 86", "cs_n_ok")
a:emit("b9 06 00 00 00")
a:mark("cs_n_ok")
a:rip("4c 8d 05", real.cpl_v)
a:emit("31 d2 45 31 db")
a:mark("cs_loop")
a:emit("44 39 d9"); a:j("0f 86", "cs_done")
a:emit("43 8b 04 9a")
a:emit("80 fc 01"); a:j("0f 85", "cs_not_taker")
a:rip("83 3d", real.sp_corner_go, "\0"); a:j("0f 84", "cs_next")
a:j("e9", "cs_keep")
a:mark("cs_not_taker")
a:emit("80 fc 04"); a:j("0f 85", "cs_not_wait")
a:rip("83 3d", real.box_ready, "\0"); a:j("0f 85", "cs_next")
a:j("e9", "cs_keep")
a:mark("cs_not_wait")
a:emit("80 fc 02"); a:j("0f 82", "cs_zero")
a:rip("83 3d", real.sp_box_go, "\0"); a:j("0f 84", "cs_next")
a:j("e9", "cs_keep")
a:mark("cs_zero")
a:emit("85 d2"); a:j("0f 84", "cs_next")
a:mark("cs_keep")
a:emit("85 d2"); a:j("0f 84", "cs_add")
a:emit("41 3a 44 90 fc"); a:j("0f 85", "cs_add")
a:emit("50 43 8b 44 9a 18 41 01 44 90 14 58")
a:j("e9", "cs_next")
a:mark("cs_add")
a:emit("41 89 04 90 50 43 8b 44 9a 18 41 89 44 90 18 58 ff c2")
a:mark("cs_next")
a:emit("41 ff c3"); a:j("e9", "cs_loop")
a:mark("cs_done")
a:emit("85 d2"); a:j("0f 84", "cs_nothing")
a:emit("41 8b 44 90 fc 80 fc 02"); a:j("0f 82", "cs_tail_ok")
a:emit("83 fa 06"); a:j("0f 83", "cs_tail_ok")
a:emit("41 c7 04 90"); a:bytes(memory.pack("u32", SP2.CORNER_WIDE)); a:emit("41 c7 44 90 18 00 00 00 00 ff c2")
a:mark("cs_tail_ok")
a:rip("89 15", real.cpl_n); a:u32(real.cpl_i, 0); a:u32(real.tp_hit, 0)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.cpl_t0)
a:emit("41 8b 00 0f b6 c0"); a:rip("89 05", real.sp_view)
a:rip("4c 8b 1d", real.kick_eta); a:emit("4d 85 db"); a:j("0f 84", "cs_ret")
a:rip("4c 2b 1d", real.now)
a:rip("8b 05", real.cw_lead); a:emit("05"); a:bytes(memory.pack("u32", 1500))
a:emit("49 39 c3"); a:j("0f 8f", "cs_ret")
a:emit("83 fa 02"); a:j("0f 82", "cs_ret")
a:emit("41 8b 44 90 fc 84 c0"); a:j("0f 84", "cs_ret")
a:emit("8d 4a ff"); a:rip("89 0d", real.cpl_i)
a:emit("0f b6 c0"); a:rip("89 05", real.sp_view)
a:mark("cs_ret")
a:emit("41 5b 41 5a 41 59 41 58 5a 59 31 c0 c3")
a:mark("cs_nothing")
a:u32(real.cpl_n, 0)
a:emit("41 5b 41 5a 41 59 41 58 5a 59 b8 01 00 00 00 c3")
entry("cpl_step")
a:emit("51 52 41 52")
a:rip("8b 0d", real.cpl_i); a:rip("8b 15", real.cpl_n)
a:emit("85 d2"); a:j("0f 84", "cp_stay")
a:emit("39 d1"); a:j("0f 83", "cp_stay")
a:rip("4c 8d 15", real.cpl_v)
a:emit("41 8b 04 8a 80 fc 03"); a:j("0f 85", "cp_timer")
a:rip("8b 05", real.bxc_slot); slot_pos(real.cu_px, real.cu_pz, "cp_timer")
a:mark("cp_timer")
a:emit("8d 42 ff 39 c1"); a:j("0f 83", "cp_stay")
a:rip("83 3d", real.tp_hit, "\0"); a:j("0f 84", "cp_no_tp")
a:emit("41 8b 04 8a 80 fc 01"); a:j("0f 85", "cp_tp_clear")
a:emit("41 53"); a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.cpl_t0)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 600)); a:emit("41 5b"); a:j("0f 82", "cp_no_tp")
a:u32(real.tp_hit, 0); a:rip("ff 05", real.tp_n); a:j("e9", "cp_next")
a:mark("cp_tp_clear")
a:u32(real.tp_hit, 0)
a:mark("cp_no_tp")
a:emit("41 8b 04 8a 80 fc 01"); a:j("0f 85", "cp_have_tk")
a:rip("83 3d", real.sp_slot, "\xff"); a:j("0f 85", "cp_have_tk")
a:rip("48 83 3d", real.players, "\0"); a:j("0f 84", "cp_have_tk")
a:emit("41 53"); a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.cpl_t0)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 600)); a:j("0f 82", "cp_tk_pop")
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 1500)); a:j("0f 83", "cp_tk_pop")
a:emit("41 5b"); a:j("e9", "cp_next")
a:mark("cp_tk_pop")
a:emit("41 5b")
a:mark("cp_have_tk")
a:emit("41 53")
a:rip("4c 8b 1d", real.kick_eta); a:emit("4d 85 db"); a:j("0f 84", "cp_no_eta")
a:rip("4c 2b 1d", real.now)
a:rip("8b 05", real.cw_lead); a:emit("49 39 c3"); a:j("0f 8f", "cp_no_eta")
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 600)); a:j("0f 8c", "cp_eta_go")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.cpl_t0)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 1500)); a:j("0f 82", "cp_no_eta")
a:mark("cp_eta_go")
a:emit("41 5b 8d 4a fe"); a:j("e9", "cp_next")
a:mark("cp_no_eta")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.cpl_t0)
a:emit("41 8b 04 8a 80 fc 04"); a:j("0f 85", "cp_plain")
a:rip("83 3d", real.box_ready, "\0"); a:j("0f 84", "cp_plain")
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 1500)); a:j("0f 82", "cp_plain")
a:emit("41 5b"); a:j("e9", "cp_next")
a:mark("cp_plain")
a:emit("41 8b 44 8a 18 49 39 c3 41 5b"); a:j("0f 82", "cp_stay")
a:mark("cp_next")
a:emit("ff c1")
a:emit("8d 42 ff 39 c1"); a:j("0f 83", "cn_store")
a:emit("41 53")
a:rip("4c 8b 1d", real.kick_eta); a:emit("4d 85 db"); a:j("0f 84", "cn_pop")
a:rip("4c 2b 1d", real.now)
a:rip("8b 05", real.cw_lead); a:emit("05"); a:bytes(memory.pack("u32", 1500))
a:emit("49 39 c3"); a:j("0f 8f", "cn_pop")
a:emit("8d 4a ff")
a:mark("cn_pop")
a:emit("41 5b")
a:mark("cn_store")
a:rip("89 0d", real.cpl_i); a:u32(real.tp_hit, 0)
a:emit("41 53"); a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.cpl_t0); a:emit("41 5b")
a:emit("41 8b 04 8a 84 c0"); a:j("0f 84", "cp_main")
a:emit("80 fc 03"); a:j("0f 85", "cp_set")
a:emit("50"); a:rip("8b 05", real.bxc_slot); slot_pos(real.cu_px, real.cu_pz, "cp_skip"); a:emit("58")
a:j("e9", "cp_set")
a:mark("cp_skip")
a:emit("58 8d 42 ff 39 c1"); a:j("0f 82", "cp_next")
a:j("e9", "cp_stay")
a:mark("cp_set")
a:emit("0f b6 c0"); a:rip("89 05", real.sp_view)
cut_now()
a:mark("cp_stay")
a:emit("41 5a 5a 59 31 c0 c3")
a:mark("cp_main")
a:emit("41 5a 5a 59 b8 02 00 00 00 c3")
entry("seq_new")
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.vstart)
entry("seq_same")
a:rip("4c 8d 15", real.seq_timing); a:rip("8b 05", real.variant); a:emit("c1 e0 03 49 01 c2")
a:emit("0f 31 69 c0 39 2d 7a 29 c1 e8 0a 31 d2 45 8b 4a 04 45 85 c9"); a:j("0f 85", "sq_len_ok")
a:emit("41 b9 01 00 00 00")
a:mark("sq_len_ok")
a:emit("41 f7 f1 41 03 12")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.vstart); a:emit("44 01 da")
a:rip("89 15", real.seq_len)
a:emit("c3")
entry("rel")
a:u32(real.rel_on, 0)
a:rip("83 3d", real.sp_kind, "\x01"); a:j("0f 85", "rl_out")
a:rip("83 3d", real.sp_view, "\x03"); a:j("0f 84", "rl_nohold")
a:rip("83 3d", real.sp_view, "\x09"); a:j("0f 84", "rl_nohold")
a:rip("83 3d", real.sp_view, "\x1f"); a:j("0f 84", "rl_nohold")
a:rip("83 3d", real.sp_view, "\x0b"); a:j("0f 85", "rl_hold_ok")
a:mark("rl_nohold")
a:u32(real.sp_hold_ms, 0)
a:mark("rl_hold_ok")
a:rip("83 3d", real.rel_follow, "\0"); a:j("0f 84", "rl_out")
a:rip("8b 05", real.sp_az); a:emit("85 c0"); a:j("0f 88", "rl_out")
a:rip("8b 05", real.follow_ms); a:rip("89 05", real.sp_hold_ms)
a:u32(real.rel_on, 1)
a:mark("rl_out")
a:emit("c3")
entry("rel_follow")
a:rip("83 3d", real.rel_on, "\x01"); a:j("0f 85", "rf_no")
a:emit("41 53")
a:rip("4c 8b 1d", real.t_time); a:rip("4c 3b 1d", real.sp_release); a:j("0f 83", "rf_t_ok")
a:rip("4c 8b 1d", real.sp_release)
a:mark("rf_t_ok")
a:emit("49 f7 db"); a:rip("4c 03 1d", real.now)
a:rip("8b 05", real.fol_touch); a:emit("49 39 c3 41 5b"); a:j("0f 87", "rf_yes")
a:rip("8b 05", real.sp_bz); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 22.0)); a:j("0f 82", "rf_yes")
a:emit("48 83 ec 18 f3 0f 7f 64 24 00")
a:rip("f3 0f 10 25", real.sp_bx); a:rip("f3 0f 5c 25", real.sp_camx)
a:emit("66 0f 7e e0 25 ff ff ff 7f f3 0f 6f 64 24 00 48 83 c4 18 3d"); a:bytes(memory.pack("f", 30.0))
a:j("0f 87", "rf_yes")
a:mark("rf_no")
a:emit("31 c0 c3")
a:mark("rf_yes")
a:emit("b8 01 00 00 00 c3")
entry("cu_grace")
a:rip("83 3d", real.sp_kind, "\x08"); a:j("0f 85", "cg_no")
a:rip("83 3d", real.sp_state, "\x03"); a:j("0f 85", "cg_no")
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.cu_last_live)
a:emit("48 3d"); a:bytes(memory.pack("u32", 1250)); a:j("0f 82", "cg_no")
a:emit("41 53")
a:rip("4c 8b 1d", real.vstart); a:rip("4c 3b 1d", real.cg_vs); a:j("0f 84", "cg_have")
a:rip("4c 89 1d", real.cg_vs); a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.cg_t0)
a:u32(real.cg_tp, 0)
a:mark("cg_have")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.vstart)
a:rip("8b 05", real.cu_min); a:emit("49 39 c3 41 5b"); a:j("0f 83", "cg_no")
a:rip("8b 05", real.cu_slot); slot_pos(real.cg_x, real.cg_z, "cg_no")
a:emit("48 83 ec 28 f3 0f 7f 64 24 00 f3 0f 7f 6c 24 10")
a:rip("f3 0f 10 25", real.cg_x); a:rip("f3 0f 5c 25", real.cu_px); a:emit("f3 0f 59 e4")
a:rip("f3 0f 10 2d", real.cg_z); a:rip("f3 0f 5c 2d", real.cu_pz); a:emit("f3 0f 59 ed f3 0f 58 e5")
a:emit("b8"); a:bytes(memory.pack("f", 1.0)); a:emit("66 0f 6e e8 0f 2f e5")
a:emit("f3 0f 6f 6c 24 10 f3 0f 6f 64 24 00 48 8d 64 24 28")
a:j("0f 87", "cg_moved")
a:rip("8b 05", real.cg_x); a:rip("89 05", real.cu_px)
a:rip("8b 05", real.cg_z); a:rip("89 05", real.cu_pz)
a:emit("b8 01 00 00 00 c3")
a:mark("cg_moved")
a:u32(real.cg_tp, 1); a:rip("ff 05", real.tp_n)
a:mark("cg_no")
a:emit("31 c0 c3")
entry("own")
a:emit("41 53 52")
a:rip("4c 8b 1d", real.sp_ms)
a:emit("49 81 fb 00 00 01 00"); a:j("0f 82", "own_cpu")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", "own_cpu")
a:emit("41 80 bb b2 11 00 00 00"); a:j("0f 84", "own_wait")
a:emit("41 8b 83 98 11 00 00")
a:rip("83 3d", real.own_rd, "\0"); a:j("0f 85", "own_seen")
a:rip("89 05", real.own_rd); a:j("e9", "own_wait")
a:mark("own_seen")
a:emit("89 c2"); a:rip("2b 15", real.own_rd)
a:emit("83 fa 06"); a:j("0f 82", "own_wait")
a:rip("2b 05", real.aiw_frame)
a:emit("83 f8 04"); a:j("0f 86", "own_cpu")
a:emit("b8 02 00 00 00"); a:j("e9", "own_out")
a:mark("own_cpu")
a:emit("b8 01 00 00 00"); a:j("e9", "own_out")
a:mark("own_wait")
a:emit("31 c0")
a:mark("own_out")
a:emit("5a 41 5b c3")
entry("mid_ok")
a:emit("41 53 48 83 ec 28 f3 0f 7f 64 24 00 f3 0f 7f 6c 24 10")
a:emit("31 c0")
a:emit("b8"); a:bytes(memory.pack("f", 1.0)); a:emit("66 0f 6e e0 31 c0 0f 2f cc"); a:j("0f 87", "mo_out")
a:j("0f 8a", "mo_out")
a:emit("b8"); a:bytes(memory.pack("f", 19.0)); a:emit("66 0f 6e e0 31 c0 0f 2f d4"); a:j("0f 82", "mo_out")
a:j("0f 8a", "mo_out")
a:rip("48 83 3d", real.players, "\0"); a:j("0f 84", "mo_speed")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.t_time)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 300)); a:j("0f 87", "mo_out")
a:rip("8b 05", real.t_last); a:rip("3b 05", real.mid_ps); a:j("0f 84", "mo_same")
a:rip("89 05", real.mid_ps); a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.mid_pt)
a:emit("31 c0"); a:j("e9", "mo_out")
a:mark("mo_same")
a:emit("31 c0")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.mid_pt)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", SP2.MID_CARRY_MS)); a:j("0f 82", "mo_out")
a:mark("mo_speed")
a:rip("f3 0f 10 2d", real.sp_vx); a:emit("f3 0f 59 ed")
a:rip("f3 0f 10 25", real.sp_vz); a:emit("f3 0f 59 e4 f3 0f 58 ec")
a:emit("b8"); a:bytes(memory.pack("f", 144.0)); a:emit("66 0f 6e e0 31 c0 0f 2f ec"); a:j("0f 87", "mo_out")
a:emit("b8 01 00 00 00")
a:mark("mo_out")
a:emit("f3 0f 6f 64 24 00 f3 0f 6f 6c 24 10 48 83 c4 28 41 5b c3")
entry("mid_min")
a:emit("41 53 48 83 ec 18 f3 0f 7f 24 24 31 c0")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sp_astart)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 1100)); a:j("0f 83", "mm_out")
a:emit("b8"); a:bytes(memory.pack("f", 10.0)); a:emit("66 0f 6e e0 31 c0 0f 2f d4"); a:j("0f 82", "mm_out")
a:j("0f 8a", "mm_out")
a:emit("b8"); a:bytes(memory.pack("f", 3.0)); a:emit("66 0f 6e e0 31 c0 0f 2f cc"); a:j("0f 87", "mm_out")
a:j("0f 8a", "mm_out")
a:emit("b8 01 00 00 00 85 c9"); a:j("0f 85", "mm_out")
a:rip("ff 05", real.mid_min_n)
a:mark("mm_out")
a:emit("f3 0f 6f 24 24 48 83 c4 18 41 5b c3")
entry("cu_clear")
a:emit("52")
a:emit("b8 01 00 00 00")
a:rip("48 83 3d", real.tk_oopd, "\0"); a:j("0f 84", "cc_out")
a:rip("83 3d", real.ko_on, "\0"); a:j("0f 85", "cc_out")
a:rip("8b 15", real.tk_frames); a:rip("2b 15", real.tk_nip_f)
a:emit("83 fa 18"); a:j("0f 82", "cc_wait")
a:rip("48 8b 15", real.now); a:rip("48 2b 15", real.cu_due)
a:emit("48 81 fa"); a:bytes(memory.pack("u32", 5000)); a:j("0f 8c", "cc_out")
a:emit("31 c0"); a:u32(real.cu_pending, 0); a:rip("ff 05", real.cu_stale_n); a:j("e9", "cc_out")
a:mark("cc_wait")
a:emit("31 c0")
a:rip("8b 15", real.cu_seq); a:rip("3b 15", real.cg_seq); a:j("0f 84", "cc_out")
a:rip("89 15", real.cg_seq); a:rip("ff 05", real.cg_n)
a:mark("cc_out")
a:emit("5a c3")
entry("kw")
a:emit("51 41 53 48 83 ec 38 f3 0f 7f 64 24 00 f3 0f 7f 6c 24 10 f3 0f 7f 74 24 20")
a:rip("83 3d", real.sp_kind, "\x02"); a:j("0f 84", "kw_kind")
a:rip("83 3d", real.sp_kind, "\x06"); a:j("0f 85", "kw_go_plain")
a:mark("kw_kind")
a:rip("4c 8d 1d", real.sp_views); a:rip("8b 0d", real.sp_view)
a:emit("83 f9 5f"); a:j("0f 87", "kw_go_plain")
a:emit("c1 e1 07 4c 01 d9")
a:emit("83 39 00"); a:j("0f 85", "kw_go_plain")
a:emit("83 79 30 04"); a:j("0f 85", "kw_go_plain")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sp_release)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 6000)); a:j("0f 83", "kw_go")
a:rip("f3 0f 10 25", real.sp_bx); a:rip("f3 0f 10 2d", real.sp_bz)
a:emit("b9 02 00 00 00")
a:mark("kw_zone")
a:emit("66 0f 7e e0 25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 30.0)); a:j("0f 82", "kw_next")
a:emit("66 0f 7e e8 25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 24.0)); a:j("0f 86", "kw_go")
a:mark("kw_next")
a:emit("ff c9"); a:j("0f 84", "kw_far")
a:emit("b8"); a:bytes(memory.pack("f", 0.35)); a:emit("66 0f 6e f0")
a:rip("f3 0f 10 25", real.sp_vx); a:emit("f3 0f 59 e6"); a:rip("f3 0f 58 25", real.sp_bx)
a:rip("f3 0f 10 2d", real.sp_vz); a:emit("f3 0f 59 ee"); a:rip("f3 0f 58 2d", real.sp_bz)
a:emit("0f 2e e4"); a:j("0f 8a", "kw_far")
a:emit("0f 2e ed"); a:j("0f 8a", "kw_far")
a:j("e9", "kw_zone")
a:mark("kw_far")
a:rip("f3 0f 10 25", real.sp_bx); a:rip("f3 0f 5c 25", real.sp_ax); a:emit("f3 0f 59 e4")
a:rip("f3 0f 10 2d", real.sp_bz); a:rip("f3 0f 5c 2d", real.sp_az); a:emit("f3 0f 59 ed f3 0f 58 e5")
a:emit("b8"); a:bytes(memory.pack("f", 144.0)); a:emit("66 0f 6e f0 0f 2f e6"); a:j("0f 87", "kw_go")
a:emit("b8 01 00 00 00"); a:j("e9", "kw_out")
a:mark("kw_go")
a:u32(real.glide_short, 1); a:rip("ff 05", real.kw_n)
a:mark("kw_go_plain")
a:emit("31 c0")
a:mark("kw_out")
a:emit("f3 0f 6f 64 24 00 f3 0f 6f 6c 24 10 f3 0f 6f 74 24 20 48 83 c4 38 41 5b 59 c3")
local function fl5(value) a:emit("b8"); a:bytes(memory.pack("f", value)); a:emit("66 0f 6e e8") end
local ABS4, ABS5 = "66 0f 7e e0 25 ff ff ff 7f 66 0f 6e e0", "66 0f 7e e8 25 ff ff ff 7f 66 0f 6e e8"
entry("sw_mid")
a:emit("51 41 53 48 83 ec 28 f3 0f 7f 64 24 00 f3 0f 7f 6c 24 10")
a:rip("83 3d", real.sw_on, "\x02"); a:j("0f 85", "sm_new")
a:rip("4c 8b 1d", real.start); a:rip("4c 3b 1d", real.sw_start); a:j("0f 84", "sm_on")
a:u32(real.sw_on, 0); a:j("e9", "sm_new")
a:mark("sm_on")
a:rip("83 3d", real.sp_cutout, "\x01"); a:j("0f 84", "sm_end")
a:rip("f3 0f 10 25", real.cu_by)
fl5(2.0); a:emit("0f 2f e5"); a:j("0f 82", "sm_low")
a:u32(real.sw_hi, 1)
a:mark("sm_low")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sw_t)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 4500)); a:j("0f 83", "sm_end")
a:rip("83 3d", real.sw_hi, "\0"); a:j("0f 84", "sm_rising")
fl5(1.2); a:emit("0f 2f e5"); a:j("0f 82", "sm_end")
a:j("e9", "sm_keep")
a:mark("sm_rising")
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 800)); a:j("0f 83", "sm_end")
a:mark("sm_keep")
a:emit("b8 01 00 00 00"); a:j("e9", "sm_out")
a:mark("sm_end")
a:u32(real.sw_on, 0); a:emit("b8 02 00 00 00"); a:j("e9", "sm_out")
a:mark("sm_new")
a:rip("83 3d", real.sw_chance, "\0"); a:j("0f 84", "sm_zero")
a:rip("4c 8b 1d", real.start); a:rip("4c 3b 1d", real.sw_start); a:j("0f 84", "sm_zero")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.start)
a:emit("49 83 fb 64"); a:j("0f 82", "sm_zero")
a:rip("f3 0f 10 25", real.sp_vx); a:emit("f3 0f 59 e4")
a:rip("f3 0f 10 2d", real.sp_vz); a:emit("f3 0f 59 ed f3 0f 58 e5")
fl5(196.0); a:emit("0f 2f e5"); a:j("0f 86", "sm_zero")
a:rip("f3 0f 10 25", real.cu_by); fl5(0.5); a:emit("0f 2f e5"); a:j("0f 82", "sm_zero")
a:rip("0f 2f 25", real.sw_py); a:j("0f 86", "sm_zero")
a:rip("f3 0f 10 25", real.sp_vx); a:emit(ABS4); fl5(0.8); a:emit("f3 0f 59 e5")
a:rip("f3 0f 10 2d", real.sp_vz); a:emit(ABS5); a:emit("0f 2f ec"); a:j("0f 82", "sm_zero")
a:rip("f3 0f 10 25", real.sp_bx); a:emit(ABS4); fl5(32.0); a:emit("0f 2f e5"); a:j("0f 87", "sm_zero")
a:rip("f3 0f 10 25", real.sp_bz); a:emit(ABS4); fl5(10.0); a:emit("0f 2f e5"); a:j("0f 82", "sm_side")
a:rip("f3 0f 10 25", real.sp_bz); a:rip("f3 0f 59 25", real.sp_vz)
a:emit("0f 57 ed 0f 2f e5"); a:j("0f 87", "sm_zero")
a:mark("sm_side")
a:rip("4c 8b 1d", real.start); a:rip("4c 89 1d", real.sw_start)
a:rip("ff 05", real.sw_seen)
a:rip("4c 8b 1d", real.now); a:emit("44 89 d8 69 c0 6b ca eb 85 41 89 c3 4d 6b db 64 49 c1 eb 20")
a:rip("44 3b 1d", real.sw_chance); a:j("0f 83", "sm_zero")
a:u32(real.sw_on, 2); a:u32(real.sw_hi, 0)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.sw_t)
a:rip("ff 05", real.sw_n)
a:emit("b8 01 00 00 00"); a:j("e9", "sm_out")
a:mark("sm_zero")
a:emit("31 c0")
a:mark("sm_out")
a:rip("44 8b 1d", real.cu_by); a:rip("44 89 1d", real.sw_py)
a:emit("f3 0f 6f 64 24 00 f3 0f 6f 6c 24 10 48 83 c4 28 41 5b 59 c3")
entry("sw_hi")
a:emit("41 53 31 c0")
a:rip("83 3d", real.sw_on, "\x02"); a:j("0f 85", "sh_out")
a:rip("83 3d", real.sp_kind, "\x03"); a:j("0f 85", "sh_out")
a:rip("83 3d", real.sp_state, "\x03"); a:j("0f 85", "sh_out")
a:rip("4c 8b 1d", real.start); a:rip("4c 3b 1d", real.sw_start); a:j("0f 85", "sh_out")
a:emit("b8 01 00 00 00")
a:mark("sh_out")
a:emit("41 5b c3")
local function fl(reg, value)
a:emit("b8"); a:bytes(memory.pack("f", value)); a:emit(string.format("66 0f 6e %02x", 0xc0 + reg * 8))
end
entry("dof")
a:emit("51 41 50 41 51 48 83 ec 60")
for i = 0, 5 do a:emit(i == 0 and "f3 0f 7f 04 24" or string.format("f3 0f 7f %02x 24 %02x", 0x44 + i * 8, i * 16)) end
a:j("e8", "df_body")
for i = 0, 5 do a:emit(i == 0 and "f3 0f 6f 04 24" or string.format("f3 0f 6f %02x 24 %02x", 0x44 + i * 8, i * 16)) end
a:emit("48 83 c4 60 41 59 41 58 59 c3")
a:mark("df_body")
a:rip("4c 8b 05", real.tk_G); a:emit("4d 85 c0"); a:j("0f 84", "df_ret")
a:emit("48 8b 0b 48 85 c9"); a:j("0f 84", "df_ret")
a:rip("48 83 3d", real.tk_oopd, "\0"); a:j("0f 84", "df_ret")
a:emit("48 8b 01")
a:rip("48 3b 05", real.tk_plo); a:j("0f 82", "df_other")
a:rip("48 3b 05", real.tk_phi); a:j("0f 83", "df_other")
a:rip("83 3d", real.dof_mode, "\0"); a:j("0f 84", "df_off")
a:rip("83 3d", real.dof_scope, "\0"); a:j("0f 84", "df_go")
a:rip("83 3d", real.sp_phase, "\x01"); a:j("0f 84", "df_off")
a:mark("df_go")
a:emit("f3 41 0f 10 00 f3 41 0f 5c 40 0c f3 0f 59 c0")
a:emit("f3 41 0f 10 48 04 f3 41 0f 5c 48 10 f3 0f 59 c9 f3 0f 58 c1")
a:emit("f3 41 0f 10 48 08 f3 41 0f 5c 48 14 f3 0f 59 c9 f3 0f 58 c1")
a:emit("f3 0f 51 c0 f3 41 0f 10 48 30")
a:emit("0f 2e c9"); a:j("0f 8a", "df_skip")
fl(5, 0.003); a:emit("0f 2f cd"); a:j("0f 82", "df_skip")
a:emit("45 31 c9"); fl(5, 0.2); a:emit("0f 2f cd"); a:j("0f 83", "df_wide")
a:emit("41 b9 01 00 00 00")
a:mark("df_wide")
a:emit("0f 28 d1 f3 0f 59 d1"); fl(5, 1 / 12); a:emit("f3 0f 59 d5")
fl(3, 1.0); a:emit("f3 0f 5c da"); fl(2, 0.024); a:emit("f3 0f 5e d1 f3 0f 59 d3")
a:emit("0f 28 d8 f3 0f 5c da"); fl(5, 0.5); a:emit("0f 2f dd"); a:j("0f 82", "df_skip")
a:emit("0f 28 e2 f3 0f 59 e2"); fl(5, 49090.9 * 6); a:emit("f3 0f 59 e5")
fl(5, 8.0); a:emit("f3 0f 58 e8 f3 0f 59 eb f3 0f 5e e5")
a:rip("8b 05", real.dof_mode); a:emit("f3 0f 2a e8")
fl(2, 8.0); a:emit("f3 0f 5e d5")
fl(3, 6.0)
a:emit("45 85 c9"); a:j("0f 84", "df_cap")
a:rip("83 3d", real.dof_mode, "\x04"); a:j("0f 82", "df_cap")
fl(3, SP2.DOF_CLOSE_CAP)
a:mark("df_cap")
a:emit("f3 0f 59 dd 0f 28 cc f3 0f 5e cb f3 0f 5f d1")
a:emit("45 85 c9"); a:j("0f 84", "df_nofloor")
fl(3, 1.5); a:emit("f3 0f 59 dd 0f 28 cc f3 0f 5e cb f3 0f 5d d1")
a:mark("df_nofloor")
fl(3, 0.05); a:emit("f3 0f 5f d3")
fl(3, 0.4); a:emit("f3 0f 59 d8"); fl(5, 1.5); a:emit("f3 0f 5f dd"); fl(5, 30.0); a:emit("f3 0f 5d dd")
a:emit("f3 41 0f 11 50 50 f3 41 0f 11 58 58 41 c7 40 5c"); a:bytes(memory.pack("f", 2.0))
a:emit("41 c6 40 4a 01"); a:u32(real.dof_was, 1); a:j("e9", "df_mb")
a:mark("df_skip")
a:emit("41 c6 40 4a 00"); a:j("e9", "df_mb")
a:mark("df_off")
a:rip("83 3d", real.dof_was, "\0"); a:j("0f 84", "df_mb")
a:emit("41 c6 40 4a 00"); a:u32(real.dof_was, 0)
a:mark("df_mb")
a:rip("83 3d", real.mb_on, "\0"); a:j("0f 84", "df_mb_off")
a:emit("48 8b 4b 10 48 85 c9"); a:j("0f 84", "df_ret")
a:emit("c6 41 7c 01"); a:rip("8b 05", real.mb_amt); a:emit("89 81 80 00 00 00")
a:emit("41 c6 40 67 01 41 89 40 68")
a:u32(real.mb_was, 1); a:j("e9", "df_ret")
a:mark("df_mb_off")
a:rip("83 3d", real.mb_was, "\0"); a:j("0f 84", "df_ret")
a:emit("48 8b 4b 10 48 85 c9"); a:j("0f 84", "df_ret")
a:emit("c6 41 7c 00 41 c6 40 67 00"); a:u32(real.mb_was, 0); a:j("e9", "df_ret")
a:mark("df_other")
a:u32(real.mb_was, 0)
a:rip("83 3d", real.dof_was, "\0"); a:j("0f 84", "df_ret")
a:emit("41 80 78 4a 00"); a:j("0f 85", "df_o_own")
a:emit("41 c7 40 50"); a:bytes(memory.pack("f", 5.6))
a:emit("41 c7 40 58"); a:bytes(memory.pack("f", 1.0))
a:emit("41 c7 40 5c"); a:bytes(memory.pack("f", 1.0))
a:mark("df_o_own")
a:u32(real.dof_was, 0)
a:mark("df_ret")
a:emit("c3")
return a:finish()
end
local function build_glide(base)
local a = broadcast_assembler(base, real.glide_code)
local function fload(reg, value)
a:emit("b8"); a:bytes(memory.pack("f", value))
a:emit(string.format("66 0f 6e %02x", 0xc0 + reg * 8))
end
a:rip("83 3d", real.preset, "\x01"); a:j("0f 85", "out")
a:emit("9c 50 41 53 48 83 ec 40")
for n = 0, 3 do a:emit(string.format("f3 0f 7f %02x 24 %02x", 0x44 + n * 8, n * 16)) end
a:rip("83 3d", real.glide_arm, "\0"); a:j("0f 84", "not_armed")
a:rip("83 3d", real.glide_arm, "\x02"); a:j("0f 85", "arm_go")
a:rip("83 3d", real.glide_ok, "\0"); a:j("0f 85", "arm_go")
a:u32(real.glide_arm, 0); a:j("e9", "armed_done")
a:mark("arm_go")
a:u32(real.glide_arm, 0)
a:rip("83 3d", real.glide_last_ok, "\x01"); a:j("0f 85", "armed_done")
for i = 0, 6 do a:rip("8b 05", real.glide_last + i * 4); a:rip("89 05", real.glide_from + i * 4) end
a:u32(real.glide_on, 1); a:u32(real.glide_first, 1)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.glide_start)
a:rip("8b 05", real.glide_ms); a:rip("89 05", real.glide_len)
a:rip("8b 05", real.glide_inv); a:rip("89 05", real.glide_linv)
a:rip("83 3d", real.glide_short, "\0"); a:j("0f 84", "armed_done")
a:rip("8b 05", real.glide_ms2); a:rip("89 05", real.glide_len)
a:rip("8b 05", real.glide_inv2); a:rip("89 05", real.glide_linv)
a:mark("not_armed")
a:mark("armed_done")
a:u32(real.glide_short, 0)
a:rip("83 3d", real.glide_on, "\0"); a:j("0f 84", "restore")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.glide_start)
a:emit("4d 85 db"); a:j("0f 88", "stop")
a:rip("44 3b 1d", real.glide_len); a:j("0f 83", "stop")
a:rip("83 3d", real.glide_first, "\0"); a:j("0f 84", "go")
a:u32(real.glide_first, 0)
a:emit("f3 0f 10 42 0c"); a:rip("f3 0f 5c 05", real.glide_from + 12); a:emit("f3 0f 59 c0")
a:emit("f3 0f 10 4a 10"); a:rip("f3 0f 5c 0d", real.glide_from + 16); a:emit("f3 0f 59 c9 f3 0f 58 c1")
a:emit("f3 0f 10 4a 14"); a:rip("f3 0f 5c 0d", real.glide_from + 20); a:emit("f3 0f 59 c9 f3 0f 58 c1")
a:rip("f3 0f 11 05", real.glide_d2)
a:rip("0f 2f 05", real.glide_eye2); a:j("0f 8a", "refuse"); a:j("0f 87", "refuse")
fload(1, 625.0); a:emit("0f 2f c1"); a:j("0f 86", "len_ok")
a:emit("f3 0f 51 c0"); fload(1, 1 / 25); a:emit("f3 0f 59 c1"); fload(1, 2.5); a:emit("f3 0f 5d c1")
a:rip("f3 0f 2a 0d", real.glide_len); a:emit("f3 0f 59 c8 f3 0f 2c c1"); a:rip("89 05", real.glide_len)
fload(0, 1.0); a:emit("f3 0f 5e c1"); a:rip("f3 0f 11 05", real.glide_linv)
a:mark("len_ok")
a:emit("f3 0f 10 4a 30 0f 57 c0 0f 2f c8"); a:j("0f 86", "stop")
a:rip("f3 0f 10 05", real.glide_from + 24); a:emit("f3 0f 5e c1")
a:rip("0f 2f 05", real.glide_hi); a:j("0f 87", "stop")
a:rip("0f 2f 05", real.glide_lo); a:j("0f 82", "stop")
a:mark("go")
a:emit("f3 49 0f 2a c3"); a:rip("f3 0f 59 05", real.glide_linv)
fload(1, 1.0); a:emit("f3 0f 5d c1")
a:emit("0f 28 c8 f3 0f 59 c8")
fload(2, -2.0); a:emit("f3 0f 59 d0"); fload(3, 3.0); a:emit("f3 0f 58 d3 f3 0f 59 ca")
for _, off in ipairs({ 0, 4, 8, 0x0c, 0x10, 0x14, 0x30 }) do
local from = real.glide_from + (off == 0x30 and 24 or off)
a:emit(string.format("f3 0f 10 42 %02x", off)); a:rip("f3 0f 5c 05", from)
a:emit("f3 0f 59 c1"); a:rip("f3 0f 58 05", from)
a:emit(string.format("f3 0f 11 42 %02x", off))
end
a:j("e9", "restore")
a:mark("refuse")
a:rip("ff 05", real.glide_rf)
a:mark("stop")
a:u32(real.glide_on, 0)
a:mark("restore")
a:emit("8b 42 30"); a:rip("89 05", real.main_lens)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.main_t)
for n = 0, 3 do a:emit(string.format("f3 0f 6f %02x 24 %02x", 0x44 + n * 8, n * 16)) end
a:emit("48 83 c4 40 41 5b 58 9d")
a:mark("out"); a:emit("c3")
return a:finish()
end
local function build_broadcast_handoff(base, final_hook_addr)
local p = broadcast_assembler(base, real.prepare_code)
broadcast_save(p)
p:u32(real.handoff_ready, 0)
p:rip("83 3d", real.preset, "\x01"); p:j("0f 85", "reset")
p:rip("83 3d", real.cf_on, "\0"); p:j("0f 84", "nb_done")
p:rip("48 3b 0d", real.context); p:j("0f 85", "nb_done")
p:emit("c6 81 a0 00 00 00 00")
p:mark("nb_done")
p:rip("80 3d", 0x500, "\0"); p:j("0f 84", "reset")
p:rip("83 3d", real.frequency, "\0"); p:j("0f 84", "reset")
p:rip("83 3d", real.clock_valid, "\x01"); p:j("0f 85", "reset")
p:rip("48 3b 0d", real.context); p:j("0f 85", "reset")
p:rip("48 3b 0d", 0x518); p:j("0f 85", "reset")
p:rip("48 3b 15", 0x538); p:j("0f 85", "reset")
p:emit("83 79 08 03"); p:j("0f 84", "supported")
p:emit("83 79 08 06"); p:j("0f 85", "reset")
p:mark("supported")
p:emit("80 79 24 00"); p:j("0f 85", "reset")
for _, off in ipairs({0,4,8,12,16,20,48}) do
p:emit("8b 42"); p:bytes(string.char(off))
if off == 48 then
p:emit("85 c0"); p:j("0f 8e", "reset")
p:emit("3d"); p:bytes(memory.pack("f", 3.2))
else
p:emit("25 ff ff ff 7f 3d"); p:bytes(memory.pack("f", 10000))
end
p:j("0f 83", "reset")
end
p:rip("8b 05", 0x508)
p:emit("85 c0"); p:j("0f 84", "exit_frame")
p:emit("83 f8 01"); p:j("0f 84", "close_frame")
p:emit("83 f8 02"); p:j("0f 84", "close_frame")
p:emit("83 f8 04"); p:j("0f 85", "reset")
p:mark("close_frame")
p:rip("3b 05", real.active); p:j("0f 85", "reset")
p:rip("3b 05", real.style_state); p:j("0f 85", "reset")
p:rip("48 8b 05", real.precise_now)
p:rip("48 3b 05", real.precise_style_time); p:j("0f 85", "reset")
p:rip("48 89 0d", real.handoff_context)
p:emit("8b 41 08"); p:rip("89 05", real.handoff_camera)
p:rip("48 8b 05", real.now); p:rip("48 89 05", real.handoff_time)
p:j("e9", "eligible")
p:mark("exit_frame")
p:rip("48 3b 0d", real.handoff_context); p:j("0f 85", "reset")
p:emit("8b 41 08"); p:rip("3b 05", real.handoff_camera); p:j("0f 85", "reset")
p:rip("48 8b 05", real.now); p:rip("48 2b 05", real.handoff_time)
p:emit("48 3d 78 00 00 00"); p:j("0f 87", "reset")
p:mark("eligible")
p:emit("80 b9 a0 00 00 00 00"); p:j("0f 84", "return")
p:u32(real.handoff_ready, 1); p:j("e9", "return")
p:mark("reset")
p:rip("48 c7 05", real.handoff_context, string.rep("\0",4))
p:mark("return")
broadcast_restore(p); p:emit("c3")
local c = broadcast_assembler(base, real.cleanup_code)
c:emit(real.cleanup_hex)
c:emit("e9"); c:bytes(memory.pack("i32", real.handoff_code-real.cleanup_code-#c.code-4))
local s = broadcast_assembler(base, real.handoff_code)
s:u32(real.rec_ok, 0)
s:rip("83 3d", real.preset, "\x01"); s:j("0f 85", "no_cut")
s:rip("48 3b 0d", real.context); s:j("0f 85", "no_cut")
s:u32(real.rec_ok, 1)
s:rip("4c 8b 1d", real.now); s:rip("4c 3b 1d", real.cut_until); s:j("0f 83", "no_cut")
s:emit("c6 81 a0 00 00 00 00")
s:mark("no_cut")
s:emit("53 48 83 ec 40 48 8b da")
for i,off in ipairs({0,4,8,12,16,20,48}) do
s:emit("8b 42"); s:bytes(string.char(off))
s:emit("89 44 24"); s:bytes(string.char(0x20+(i-1)*4))
end
s:u32(real.handoff_ready, 0)
s:emit("48 b8"); s:bytes(memory.pack("u64", final_hook_addr + 0xf6))
s:emit("ff d0")
s:emit("45 33 c0")
for i,off in ipairs({0,4,8,12,16,20,48}) do
s:emit("44 8b 4c 24"); s:bytes(string.char(0x20+(i-1)*4))
s:emit("44 39 4b"); s:bytes(string.char(off))
s:emit("41 0f 95 c2 45 0f b6 d2 45 09 d0")
s:emit("44 89 4b"); s:bytes(string.char(off))
end
s:emit("45 85 c0"); s:j("0f 84", "return")
s:rip("ff 05", real.handoff_count)
s:mark("return")
s:rip("83 3d", real.rec_ok, "\x01"); s:j("0f 85", "rec_done")
s:emit("50")
s:rip("8b 05", real.ring_pos); s:rip("ff 05", real.ring_pos)
s:emit("83 e0 3f 8d 04 40 c1 e0 04")
s:rip("4c 8d 15", real.ring); s:emit("4c 01 d0 49 89 c2")
s:rip("8b 05", real.now); s:emit("41 89 02")
s:rip("8b 05", 0x508); s:emit("41 89 42 04")
for i, off in ipairs({0x0c, 0x10, 0x14, 0x00, 0x04, 0x08, 0x30}) do
s:emit(string.format("8b 43 %02x 41 89 42 %02x", off, 8 + (i - 1) * 4))
end
s:emit("31 c0"); s:rip("4c 8b 1d", real.now); s:rip("4c 3b 1d", real.cut_until)
s:emit("0f 92 c0 41 89 42 24 58")
s:mark("rec_done")
s:emit("48 83 c4 40 5b c3")
return p:finish(), c:finish(), s:finish()
end
local INI_NAME = "modules\\" .. m.file .. ".ini"
local INI_NAME_OLD = "modules\\AutoBroadcastCuts.ini"
local cfg = { enabled = true, low_position = "previous", clear_view = true }
local low_positions = {
previous = { inset = 1.25, label = "PREVIOUS" },
touchline = { inset = 3.55, label = "TOUCHLINE TEST" },
}
local sider_ctx
local hook_ready = false
local cave_addr
local enabled_addr
local camera_addr
local state_addr
local ticks_addr
local count_addr
local object_addr
local output_addr
local broadcast_table_addr
local trace_count_addr
local gate_addr
local ball_a_addr
local ball_b_addr
local pitch_a_addr
local pitch_b_addr
local last_count = 0
local last_trace_count = 0
local last_seen_ms = 0
local last_diagnostic_ms = 0
local current_camera = -1
local current_state = -1
local current_ticks = 0
local current_gate = -1
local current_ball_a = 0
local current_ball_b = 0
local current_pitch_a = 0
local current_pitch_b = 0
local setpiece_last_log = ""
local player_tracking = false
local recorder_seen_cut = 0
local recorder_dump_at = 0
local BRIDGE_CODE_OFFSET = 0x20
local TRACE_CODE_OFFSET = 0x280
local FINAL_CODE_OFFSET = 0x2400
local ENABLED_OFFSET = 0x500
local CAMERA_OFFSET = 0x504
local STATE_OFFSET = 0x508
local TICKS_OFFSET = 0x50c
local COUNT_OFFSET = 0x510
local OBJECT_OFFSET = 0x518
local TRACE_COUNT_OFFSET = 0x520
local GATE_OFFSET = 0x524
local BALL_A_OFFSET = 0x528
local BALL_B_OFFSET = 0x52c
local PITCH_A_OFFSET = 0x530
local PITCH_B_OFFSET = 0x534
local OUTPUT_OFFSET = 0x538
local TRACKING_CORRECTION_OFFSET = 0x540
local TRACKING_STATE_OFFSET = 0x544
local ENTRY_PREVIOUS_STATE_OFFSET = 0x548
local ENTRY_TARGET_X_OFFSET = 0x550
local ENTRY_TARGET_Y_OFFSET = 0x554
local ENTRY_TARGET_Z_OFFSET = 0x558
local HIGH_TARGET_X_OFFSET = 0x55c
local HIGH_TARGET_Y_OFFSET = 0x560
local HIGH_TARGET_Z_OFFSET = 0x564
local HIGH_TRACK_ALPHA_OFFSET = 0x568
local LIVE_BALL_A_OFFSET = 0x56c
local LIVE_BALL_B_OFFSET = 0x570
local LIVE_BALL_VALID_OFFSET = 0x574
local LOW_POSITION_INSET_OFFSET = 0x578
local LIVE_BALL_CODE_OFFSET = 0x700
local CAVE_SIZE = 0x19000
local MARKER = "ABCAST_REAL_1019"
local guard = {
code = 0x800, enabled = 0x57c, requested = 0x580, status = 0x584,
context = 0x588, waiting = 0x590, clear_ticks = 0x594,
admitted = 0x598, held = 0x59c, slots = 0x5a0, vtable = 0x5a8,
rows = 0x5b0, bound = 0x5b8, negative_bound = 0x5bc,
epsilon = 0x5c0, depth = 0x5c4, cone = 0x5c8, margin = 0x5cc,
player_prevented = 0x5d0, player_code = 0xc00,
early_prevented = 0x5d4, last_slot = 0x5d8, last_key = 0x5dc,
last_variant = 0x5e0, early_code = 0xc40,
early_delta = -849892, reject_delta = -847671,
early_original = "\x44\x0f\xbf\xf8\x66\x44\x89\x7c\x24\x62",
reject_original = "\x32\xc0\x4c\x8d\x9c\x24\x60\x01\x00\x00",
last_early = 0, last_late = 0,
}
local HEADER = "\xeb\x1e" .. MARKER
local LEGACY_BLOCK_ORIGINAL =
"\xf3\x0f\x10\x05\xeb\x08\xd4\x01" ..
"\xf3\x0f\x11\x45\xc7\x83\xf8\x06"
local ANCHOR =
"\x0f\x85\x45\x02\x00\x00\xf3\x0f\x10\x43\x10\x0f\x57\xdb"
local WRAPPER_ENTRY_DELTA = -0xbd
local WRAPPER_ENTRY_ORIGINAL =
"\x48\x8b\xc4" ..
"\x48\x89\x58\x18" ..
"\x55" ..
"\x48\x8d\x68\xa1" ..
"\x48\x81\xec\xb0\x00\x00\x00"
local WRAPPER_ENTRY_PATCH_SIZE = #WRAPPER_ENTRY_ORIGINAL
local CALCULATOR_DELTA = 0x370
local STATE_UPDATER_DELTA = -0x26790
local FINAL_OUTPUT_DELTA_FROM_WRAPPER = -0x26446
local STATE_ROW_SIZE = 0x58
local CALCULATOR_SIGNATURE = "\x48\x8b\xc4\x48\x89\x58\x20\x55"
local STATE_UPDATER_SIGNATURE = "\x48\x89\x5c\x24\x18\x55\x57\x41"
local BALL_HISTORY_DELTA = 0x1c7780
local BALL_HISTORY_ORIGINAL =
"\x81\xfa\xfa\x00\x00\x00\x73\x0f\x8b\xc2" ..
"\x48\x8d\x04\x80\x48\x8d\x40\x11\x48\x8d\x04\xc1\xc3"
local STATE_TRACE_ORIGINAL =
"\x8b\x4b\x78" ..
"\xf3\x0f\x10\x4d\x1c" ..
"\xf3\x0f\x10\x55\x10" ..
"\x85\xc9"
local FINAL_OUTPUT_ORIGINAL =
"\x8b\x45\x08" ..
"\x83\xf8\x02" ..
"\x75\x0a" ..
"\x41\xc7\x47\x34\x00\x00\x70\x42"
local FINAL_OUTPUT_PATCH_SIZE = #FINAL_OUTPUT_ORIGINAL
local PLAYER_MOTION_CALL_DELTA = -0xcf222
local SET_MOTION_DELTA = -0x1b4880
SP2.GAMES = {
{
name = "FL26", exe = "SP Football Life 2026 (FL_2026.exe)",
legacy_block = "\xf3\x0f\x10\x05\xeb\x08\xd4\x01\xf3\x0f\x11\x45\xc7\x83\xf8\x06",
to_state_trace = -0x26792, to_table = 0x2bfa813,
ball_accessor = { 0x1b2010, "\x33\xd2\xe9\x69\x57\x01\x00" },
motion_call = "\xe8\x9d\xa9\xf1\xff",
linesman = {
"\x48\x8d\x05\x86\x95\xc0\x01", "\x48\x89\x35\x86\xb2\xcb\x02",
"\x48\x89\x35\x75\xb2\xcb\x02", "\x48\x8d\x96\x24\x06\x00\x00",
},
tk_sig = "\x48\x8b\x01\x48\x8d\x15\x8c\x51\x94\x01\xff\x50\x20",
blend_rel = { "0e 3e 5d 01", "9e a7 d8 01", "39 8d d0 01", "18 61 ce 01", "14 b9 ce 01",
"57 90 d1 01", "2b c9 d1 01", "4a 37 21 00", "ac 60 ce 01" },
},
{
name = "PES 2021", exe = "eFootball PES 2021 (PES2021.exe)",
legacy_block = "\xf3\x0f\x10\x05\x6b\x92\xd4\x01\xf3\x0f\x11\x45\xc7\x83\xf8\x06",
to_state_trace = -0x265a2, to_table = 0x2c080d3,
ball_accessor = { 0x1b1fa0, "\x33\xd2\xe9\xc9\x56\x01\x00" },
motion_call = "\xe8\x7d\xa9\xf1\xff",
linesman = {
"\x48\x8d\x05\xf6\x1f\xc1\x01", "\x48\x89\x35\x96\x90\xcc\x02",
"\x48\x89\x35\x85\x90\xcc\x02", "\x48\x8d\x96\x24\x06\x00\x00",
},
tk_sig = "\x48\x8b\x01\x48\x8d\x15\x7c\xaa\x94\x01\xff\x50\x20",
blend_rel = { "2e c0 5d 01", "4e 2f d9 01", "09 14 d1 01", "e8 e7 ce 01", "e4 3f cf 01",
"07 18 d2 01", "db 50 d2 01", "ba 33 21 00", "7c e7 ce 01" },
moved = {
[-0x1c53e8] = -0x1c5258, [-0x1b64d0] = -0x1b6390, [-0x1b4880] = -0x1b4740,
[-0x1ad23c] = -0x1ad0fc, [-0x1ad0bd] = -0x1acf7d, [-0xcf7e4] = -0xcf684,
[-0xcf222] = -0xcf0c2, [-0xcef37] = -0xcedd7, [-0x2ba81] = -0x2b861,
[-0x2ae1a] = -0x2abfa, [-0x26790] = -0x265a0, [-0x26446] = -0x26256,
[0x370] = 0x370, [0x18fba] = 0x18fea, [0x79246] = 0x79176, [0x79521] = 0x79451,
[0x7faf5] = 0x7fa25, [0x7fc05] = 0x7fb35, [0x7fc13] = 0x7fb43,
[0x14be6e] = 0x14bd5e, [0x14c703] = 0x14c5f3,
[0x1935cb] = 0x1934bb, [0x1935fb] = 0x1934eb, [0x193614] = 0x193504, [0x19361b] = 0x19350b,
[0x1c7780] = 0x1c7670,
[0x12598e0] = 0x125e9e0, [0x1259900] = 0x125ea00, [0x12599b0] = 0x125eab0,
[0x1259fe0] = 0x125f0e0, [0x125b120] = 0x1260220, [0x125b360] = 0x1260460,
[0x125b3b0] = 0x12604b0, [0x125b76b] = 0x126086b,
[0x160a0ba] = 0x161250a, [0x160f9b0] = 0x1617df0, [0x1613df0] = 0x161c270,
[0x1614dc0] = 0x161d240, [0x16165c0] = 0x161ea40, [0x16197c0] = 0x1621c40,
[0x18904bb] = 0x189841b,
[-0x4a3b5b] = -0x4a424b, [0x170ac0f] = 0x17134af, [0x17435d8] = 0x174bb38, [0x181b5cd] = 0x182356d,
[0x181b709] = 0x18236a9, [0x181d882] = 0x1825892, [0x18436df] = 0x184b81f, [0x18439e3] = 0x184bb23,
[0x182ab85] = 0x1832c15, [0x1a31e0] = 0x1a3090,
[0x183e974] = 0x1846a54, [0x183ecce] = 0x1846dbe, [0x183ee68] = 0x1846f58,
[0x1a3c98] = 0x1a3b48,
[0x1d3dce8] = 0x1d46668, [0x1d3dd28] = 0x1d466a8,
[0x1d63960] = 0x1d6c300, [0x1d639a8] = 0x1d6c348, [0x1d64218] = 0x1d6cbb8,
[0x1d64438] = 0x1d6cdd8, [0x1d64c38] = 0x1d6d5d8, [0x1d64c40] = 0x1d6d5e0,
[0x1d9cb58] = 0x1da54b8, [0x2215050] = 0x22201c0, [0x230b5a0] = 0x2316fa0,
[0x232e490] = 0x2339c10, [0x232e5b0] = 0x2339d30, [0x232e608] = 0x2339d88,
[0x2e4e5d8] = 0x2e5c2d8, [0x2e4e888] = 0x2e5c588, [0x2f50560] = 0x2f5e2a0,
[0x1109f20] = 0x110f1d0, [0x110c810] = 0x1111ac0, [0x11067ef] = 0x110ba9f,
},
},
}
SP2.game = SP2.GAMES[1]
function SP2.G(o)
local moved = SP2.game.moved
if not moved then return o end
local v = moved[o]
if not v then error(string.format("no %s place for FL26 offset %s0x%x", SP2.game.name, o < 0 and "-" or "", math.abs(o))) end
return v
end
local state_names = {
[0] = "NORMAL BROADCAST",
[1] = "FOREGROUND / GROUND - END A",
[2] = "FOREGROUND / GROUND - END B",
[3] = "LEGACY HIDDEN STATE",
[4] = "BACKGROUND / ELEVATED",
}
if ffi then
ffi.cdef[[
        uint8_t* VirtualAlloc(void* lpAddress, uint64_t dwSize,
            uint32_t flAllocationType, uint32_t flProtect);
        unsigned long long GetTickCount64(void);
        int QueryPerformanceCounter(int64_t* value);
        int QueryPerformanceFrequency(int64_t* value);
        int ReadProcessMemory(void* hProcess, const void* lpBaseAddress, void* lpBuffer,
            size_t nSize, size_t* lpNumberOfBytesRead);
        typedef int (*abc_rpm_fn)(void*, const void*, void*, size_t, size_t*);
    ]]
end
local function now_ms()
if not ffi then return 0 end
return tonumber(ffi.C.GetTickCount64())
end
local function addr_number(value)
if type(value) == "number" then return value end
return tonumber(ffi.cast("uint64_t", value))
end
local function safe_read(addr, length)
if not addr then return nil end
local data = memory.read(addr, length)
if type(data) ~= "string" or #data ~= length then return nil end
return data
end
local function read_u32(addr)
local data = safe_read(addr, 4)
if not data then return nil end
return tonumber(memory.unpack("u32", data))
end
local function read_u64(addr)
local data = safe_read(addr, 8)
if not data then return nil end
return tonumber(memory.unpack("u64", data))
end
local function read_float(addr)
local data = safe_read(addr, 4)
if not data then return nil end
local value = memory.unpack("f", data)
if value ~= value or value < -100000 or value > 100000 then return nil end
return value
end
function SP2.game_read(addr, n)
if not addr or addr < 0x10000 or addr > 0x7fffffffffff or n > 64 then return nil end
if SP2.rpm == nil then
SP2.rpm = false
if ffi and ffi.new and ffi.string and ffi.C and ffi.C.ReadProcessMemory then
SP2.rpm = ffi.cast("abc_rpm_fn", ffi.C.ReadProcessMemory)
SP2.rpm_buf, SP2.rpm_got = ffi.new("uint8_t[64]"), ffi.new("size_t[1]")
SP2.rpm_self = ffi.cast("void*", -1)
end
end
if not SP2.rpm then return safe_read(addr, n) end
if SP2.rpm(SP2.rpm_self, ffi.cast("const void*", addr), SP2.rpm_buf, n, SP2.rpm_got) == 0 or
tonumber(SP2.rpm_got[0]) ~= n then
return nil
end
return ffi.string(SP2.rpm_buf, n)
end
function SP2.game_u64(addr)
local d = SP2.game_read(addr, 8)
return d and tonumber(memory.unpack("u64", d))
end
function SP2.game_u32(addr)
local d = SP2.game_read(addr, 4)
return d and tonumber(memory.unpack("u32", d))
end
function SP2.game_f32(addr)
local d = SP2.game_read(addr, 4)
local v = d and memory.unpack("f", d)
if not v or v ~= v or v < -100000 or v > 100000 then return nil end
return v
end
local function rip_displacement(instruction_addr, instruction_size, target_addr)
local delta = addr_number(target_addr) -
(addr_number(instruction_addr) + instruction_size)
if delta < -0x80000000 or delta > 0x7fffffff then return nil end
return memory.pack("i32", delta)
end
local function absolute_jump(target_addr)
return "\xff\x25\x00\x00\x00\x00" ..
memory.pack("u64", addr_number(target_addr))
end
local function relative_call(source_addr, target_addr)
local displacement = rip_displacement(source_addr, 5, target_addr)
if not displacement then return nil end
return "\xe8" .. displacement
end
local function ini_path(ctx)
return ctx.sider_dir .. "\\" .. INI_NAME
end
local function parse_bool(value, fallback)
value = value:lower()
if value == "1" or value == "true" or value == "on" then return true end
if value == "0" or value == "false" or value == "off" then return false end
return fallback
end
local function load_ini(ctx)
local file = io.open(ini_path(ctx), "rt") or
io.open(ctx.sider_dir .. "\\" .. INI_NAME_OLD, "rt")
if not file then return end
for line in file:lines() do
local key, value = line:match("^%s*([%w_]+)%s*=%s*([^;%s#]+)")
if key == "enabled" and value then
cfg.enabled = parse_bool(value, cfg.enabled)
elseif key == "clear_view" and value then
cfg.clear_view = parse_bool(value, cfg.clear_view)
elseif key == "low_position" and value and low_positions[value:lower()] then
cfg.low_position = value:lower()
end
end
file:close()
end
local function save_ini(ctx)
local file, err = io.open(ini_path(ctx), "wt")
if not file then
log(m.tag .. "unable to save " .. INI_NAME .. ": " .. tostring(err))
return false
end
file:write("# " .. m.name .. " " .. VERSION .. ": camera cuts on/off and the PES Legacy options.\n")
file:write("# Created by " .. m.author .. " - patreon.com/JeremiahOsoba\n")
file:write("# Select Live Broadcast or Stadium Camera in the game. The Real Broadcast options\n")
file:write("# are in " .. m.file .. " - Options.ini.\n\n")
file:write(string.format("enabled = %d\n", cfg.enabled and 1 or 0))
file:write("# previous = earlier placement; touchline = 2.30 m closer to the pitch.\n")
file:write("low_position = " .. cfg.low_position .. "\n")
file:write("# Delay obstructed low-cut entries; existing shots stay uninterrupted.\n")
file:write(string.format("clear_view = %d\n", cfg.clear_view and 1 or 0))
file:close()
return true
end
local function write_diagnostic(ctx, message)
local file = io.open(ctx.sider_dir .. "\\" .. m.file .. ".log", "at")
if not file then return end
file:write(tostring(now_ms()) .. " | " .. message .. "\n")
file:close()
end
function SP2.opt_busy(base)
local st = read_u32(base + real.sp_state)
if st == 3 or st == 4 then return true end
return (st == 1 or st == 2) and read_u32(base + real.sp_phase) == 3
end
local function set_runtime_options()
if cave_addr then
local sig = broadcast_defaults.preset .. tostring(cfg.enabled) .. tostring(cfg.clear_view) ..
tostring(cfg.low_position)
if SP2.opt_sig == sig and SP2.opt_busy(cave_addr) then SP2.opt_pending = true; return end
SP2.opt_sig = sig; SP2.opt_pending = nil
end
if enabled_addr then
memory.write(enabled_addr, string.char(cfg.enabled and 1 or 0))
end
if cave_addr then
memory.write(cave_addr + LOW_POSITION_INSET_OFFSET,
memory.pack("f", broadcast_defaults.preset == "real" and
low_positions.previous.inset or low_positions[cfg.low_position].inset))
memory.write(cave_addr + guard.enabled, memory.pack("u32", cfg.clear_view and 1 or 0))
memory.write(cave_addr + guard.requested, string.rep("\x00", 28))
apply_broadcast_options(cave_addr)
end
end
local function validate_broadcast_table(table_addr)
local row_a = table_addr + STATE_ROW_SIZE
local row_b = table_addr + STATE_ROW_SIZE * 2
local zoom_a = read_float(row_a + 0x04)
local zoom_b = read_float(row_b + 0x04)
local end_a = read_float(row_a + 0x4c)
local end_b = read_float(row_b + 0x4c)
local height_a = read_float(row_a + 0x50)
local distance_a = read_float(row_a + 0x54)
if not zoom_a or not zoom_b or not end_a or not end_b or
not height_a or not distance_a or
math.abs(zoom_a - 34.0) > 0.01 or
math.abs(zoom_b - 34.0) > 0.01 or
math.abs(end_a + 42.98) > 0.1 or
math.abs(end_b - 42.98) > 0.1 or
math.abs(height_a - 1.41) > 0.02 or
math.abs(distance_a - 38.05) > 0.02 then
error(SP2.game.name .. " native Broadcast-state table validation failed")
end
end
local function allocate_cave(near_addr)
local allocation_flags = 0x1000 + 0x2000
local execute_readwrite = 0x40
local aligned = math.floor(addr_number(near_addr) / 0x10000) * 0x10000
for index = 0, 95 do
local distance = 0x10000000 + index * 0x1000000
for _, candidate in ipairs({aligned + distance, aligned - distance}) do
if candidate >= 0x10000 then
local ptr = ffi.C.VirtualAlloc(ffi.cast("void*", candidate),
CAVE_SIZE, allocation_flags, execute_readwrite)
if ptr ~= nil and addr_number(ptr) ~= 0 then return ptr end
end
end
end
error("unable to allocate the nearby native Broadcast code cave")
end
local function validate_linesman_layout(wrapper)
local bytes = SP2.game.linesman
for i, o in ipairs({ 0x1935cb, 0x1935fb, 0x193614, 0x19361b }) do
if safe_read(wrapper + SP2.G(o), #bytes[i]) ~= bytes[i] then
error(SP2.game.name .. " linesman read-only layout validation failed")
end
end
end
local function build_clear_guard(base)
local code, labels, fixups = "", {}, {}
local origin = addr_number(base) + guard.code
local function emit(s) code = code .. s end
local function label(s) labels[s] = #code end
local function rip(op, offset, tail)
tail = tail or ""
local n = #op + 4 + #tail
emit(op .. memory.pack("i32", addr_number(base) + offset - (origin + #code + n)) .. tail)
end
local function branch(op, name)
fixups[#fixups + 1] = {pos = #code + #op, finish = #code + #op + 4, name = name}
emit(op .. "\x00\x00\x00\x00")
end
local function zero(offset) rip("\xc7\x05", offset, "\x00\x00\x00\x00") end
local function checked_float(reg)
emit("\x0f\x2e" .. string.char(0xc0 + reg * 9))
branch("\x0f\x8a", "unavailable")
rip("\x0f\x2f" .. string.char(0x05 + reg * 8), guard.bound)
branch("\x0f\x87", "unavailable")
rip("\x0f\x2f" .. string.char(0x05 + reg * 8), guard.negative_bound)
branch("\x0f\x82", "unavailable")
end
emit("\x44\x8b\x51\x78")
rip("\x44\x89\x15", guard.requested)
zero(guard.status)
rip("\x83\x3d", guard.enabled, "\x00")
branch("\x0f\x84", "reset")
rip("\x48\x3b\x0d", guard.context)
branch("\x0f\x84", "same_context")
zero(guard.waiting); zero(guard.clear_ticks); zero(guard.admitted)
rip("\x48\x89\x0d", guard.context)
label("same_context")
emit("\x41\x83\xfa\x01")
branch("\x0f\x84", "low")
emit("\x41\x83\xfa\x02")
branch("\x0f\x85", "reset")
label("low")
rip("\x44\x3b\x15", guard.admitted)
branch("\x0f\x84", "return")
zero(guard.admitted)
rip("\x44\x3b\x15", guard.waiting)
branch("\x0f\x84", "candidate")
zero(guard.waiting); zero(guard.clear_ticks)
label("candidate")
rip("\x48\x8b\x05", guard.slots)
emit("\x4c\x8b\x48\x08")
emit("\x49\x81\xf9\x00\x00\x01\x00")
branch("\x0f\x86", "unavailable")
emit("\x49\x8b\x01")
rip("\x48\x3b\x05", guard.vtable)
branch("\x0f\x85", "unavailable")
emit("\x48\x8b\x81\x48\x01\x00\x00")
emit("\x48\x3d\x00\x00\x01\x00")
branch("\x0f\x86", "unavailable")
emit("\xf3\x0f\x10\x80\x88\x00\x00\x00")
emit("\xf3\x0f\x10\x88\x90\x00\x00\x00")
emit("\xf3\x41\x0f\x10\x91\x24\x06\x00\x00")
emit("\xf3\x41\x0f\x10\x99\x2c\x06\x00\x00")
for r = 0, 3 do checked_float(r) end
emit("\x4d\x6b\xc2\x58")
rip("\x4c\x03\x05", guard.rows)
emit("\xf3\x41\x0f\x5c\x40\x4c")
emit("\xf3\x41\x0f\x5c\x50\x4c")
emit("\xf3\x41\x0f\x10\x60\x54")
rip("\xf3\x0f\x5c\x25", LOW_POSITION_INSET_OFFSET)
emit("\xf3\x0f\x5c\xcc\xf3\x0f\x5c\xdc")
emit("\x0f\x28\xe8\xf3\x0f\x59\xe8")
emit("\x0f\x28\xe1\xf3\x0f\x59\xe1\xf3\x0f\x58\xec")
rip("\x0f\x2f\x2d", guard.epsilon)
branch("\x0f\x86", "unavailable")
emit("\xf3\x0f\x51\xed\xf3\x0f\x5e\xc5\xf3\x0f\x5e\xcd")
emit("\x0f\x28\xea\xf3\x0f\x59\xe8")
emit("\x0f\x28\xe3\xf3\x0f\x59\xe1\xf3\x0f\x58\xec")
emit("\x0f\x57\xe4\x0f\x2f\xec")
branch("\x0f\x86", "clear")
rip("\x0f\x2f\x2d", guard.depth)
branch("\x0f\x83", "clear")
emit("\xf3\x0f\x59\xd1\xf3\x0f\x59\xd8\xf3\x0f\x5c\xd3")
emit("\x66\x0f\x7e\xd0\x25\xff\xff\xff\x7f\x66\x0f\x6e\xd0")
rip("\xf3\x0f\x59\x2d", guard.cone)
rip("\xf3\x0f\x58\x2d", guard.margin)
emit("\x0f\x2f\xd5")
branch("\x0f\x87", "clear")
rip("\xc7\x05", guard.status, "\x01\x00\x00\x00")
branch("\xe9", "blocked")
label("unavailable")
rip("\xc7\x05", guard.status, "\x03\x00\x00\x00")
label("blocked")
rip("\x44\x89\x15", guard.waiting)
zero(guard.clear_ticks)
branch("\xe9", "hold")
label("clear")
rip("\x44\x3b\x15", guard.waiting)
branch("\x0f\x85", "admit")
rip("\xff\x05", guard.clear_ticks)
rip("\x83\x3d", guard.clear_ticks, "\x0f")
branch("\x0f\x83", "admit")
rip("\xc7\x05", guard.status, "\x02\x00\x00\x00")
label("hold")
emit("\xc7\x41\x78\x00\x00\x00\x00\xc7\x41\x7c\x5a\x00\x00\x00")
rip("\xff\x05", guard.held)
branch("\xe9", "return")
label("admit")
rip("\x44\x89\x15", guard.admitted)
zero(guard.waiting); zero(guard.clear_ticks)
branch("\xe9", "return")
label("reset")
zero(guard.admitted); zero(guard.waiting); zero(guard.clear_ticks)
label("return")
emit("\xc3")
for _, f in ipairs(fixups) do
code = code:sub(1, f.pos) .. memory.pack("i32", labels[f.name] - f.finish) .. code:sub(f.pos + 5)
end
return code
end
local function build_player_motion_guard(base, set_motion_addr)
local origin = addr_number(base) + guard.player_code
local counter = addr_number(base) + guard.player_prevented
local code =
"\x85\xd2" ..
"\x75\x13" ..
"\x0f\xb6\x81\x58\x24\x00\x00" ..
"\x83\xf8\x15" ..
"\x77\x07" ..
"\xff\x05" .. memory.pack("i32", counter - (origin + 22)) ..
"\xc3" ..
absolute_jump(set_motion_addr)
if #code ~= 37 then error("player motion guard layout mismatch") end
return code
end
local function build_early_motion_guard(base, wrapper_entry)
local origin = addr_number(base) + guard.early_code
local code, labels, fixups = "", {}, {}
local function emit(s) code = code .. s end
local function label(name) labels[name] = #code end
local function branch(op, name)
emit(op)
fixups[#fixups + 1] = {pos = #code, finish = #code + 4, name = name}
emit("\x00\x00\x00\x00")
end
local function store(op, offset)
emit(op .. memory.pack("i32", addr_number(base) + offset -
(origin + #code + #op + 4)))
end
emit("\x9c\x50")
emit("\x66\x85\xc0")
branch("\x0f\x85", "allow")
emit("\x48\xb8" .. memory.pack("u64", addr_number(wrapper_entry) + SP2.G(0x1d3dce8)))
emit("\x48\x39\x07")
branch("\x0f\x85", "allow")
emit("\x0f\xb6\x87\x58\x24\x00\x00\x83\xf8\x15")
branch("\x0f\x87", "allow")
store("\x89\x05", guard.last_slot)
emit("\x8b\x44\x24\x78")
store("\x89\x05", guard.last_key)
emit("\x8b\x85\xb8\x00\x00\x00")
store("\x89\x05", guard.last_variant)
store("\xf0\xff\x05", guard.early_prevented)
emit("\x58\x9d")
emit(absolute_jump(addr_number(wrapper_entry) + SP2.G(guard.reject_delta)))
label("allow")
emit("\x58\x9d" .. guard.early_original)
emit(absolute_jump(addr_number(wrapper_entry) + SP2.G(guard.early_delta) +
#guard.early_original))
for _, f in ipairs(fixups) do
code = code:sub(1, f.pos) .. memory.pack("i32", labels[f.name] - f.finish) ..
code:sub(f.pos + 5)
end
return code
end
local function early_motion_patch(site, base)
local call = relative_call(site, addr_number(base) + guard.early_code)
if not call then error("early motion guard is outside the jump range") end
return "\xe9" .. call:sub(2) .. string.rep("\x90", #guard.early_original - 5)
end
function SP2.build_cfilter(base)
local a = broadcast_assembler(base, real.cf_code)
local OFF = { 0, 4, 8, 0x0c, 0x10, 0x14, 0x30 }
local function fload(reg, value)
a:emit("b8"); a:bytes(memory.pack("f", value))
a:emit(string.format("66 0f 6e %02x", 0xc0 + reg * 8))
end
local function fabs0() a:emit("66 0f 7e c0 25 ff ff ff 7f 66 0f 6e c0") end
local function out_to(dst)
for i, off in ipairs(OFF) do a:emit(string.format("8b 42 %02x", off)); a:rip("89 05", dst + (i - 1) * 4) end
end
local function to_out(src)
for i, off in ipairs(OFF) do a:rip("8b 05", src + (i - 1) * 4); a:emit(string.format("89 42 %02x", off)) end
end
local function above(ref, i, limit, label)
a:emit(string.format("f3 0f 10 42 %02x", OFF[i + 1])); a:rip("f3 0f 5c 05", ref + i * 4)
fabs0(); fload(1, limit); a:emit("0f 2f c1"); a:j("0f 87", label)
end
local function zoom_out(ref, lo, hi, label)
a:emit("f3 0f 10 42 30"); a:rip("f3 0f 5e 05", ref + 24)
fload(1, hi); a:emit("0f 2f c1"); a:j("0f 87", label)
fload(1, lo); a:emit("0f 2f c1"); a:j("0f 82", label)
end
a:emit("9c 50 41 52 41 53 48 83 ec 60")
for n = 0, 5 do a:emit(string.format("f3 0f 7f %02x 24 %02x", 0x44 + n * 8, n * 16)) end
a:rip("83 3d", real.preset, "\x01"); a:j("0f 85", "invalid")
a:rip("83 3d", real.cf_on, "\0"); a:j("0f 84", "invalid")
a:rip("48 3b 0d", real.context); a:j("0f 85", "invalid")
for _, off in ipairs(OFF) do
a:emit(string.format("8b 42 %02x", off))
if off == 0x30 then
a:emit("85 c0"); a:j("0f 8e", "invalid")
a:emit("3d"); a:bytes(memory.pack("f", 3.2)); a:j("0f 83", "invalid")
else
a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 10000)); a:j("0f 83", "invalid")
end
end
a:emit("8b 42 30"); a:rip("89 05", real.cf_rawn)
a:rip("4c 8b 1d", real.now)
a:rip("83 3d", real.sp_phase, "\x03"); a:j("0f 85", "ph3_no"); a:rip("4c 89 1d", real.cf_ph3_t)
a:mark("ph3_no")
a:rip("83 3d", real.cf_valid, "\x01"); a:j("0f 85", "take")
a:emit("4d 89 da"); a:rip("4c 2b 15", real.cf_t); a:j("0f 82", "take")
a:emit("49 83 fa 64"); a:j("0f 87", "take")
a:emit("49 83 fa 05"); a:j("0f 83", "dt_ok"); a:emit("41 ba 11 00 00 00")
a:mark("dt_ok")
a:rip("4c 89 1d", real.cf_t)
a:rip("83 3d", real.cf_dh, "\0"); a:j("0f 84", "no_dh")
a:rip("83 3d", real.cf_dh, "\x02"); a:j("0f 85", "dh_one")
a:rip("48 8b 05", real.vstart); a:rip("48 3b 05", real.cf_vs); a:j("0f 84", "eh_same")
a:rip("48 89 05", real.cf_vs); a:j("e9", "dh_release")
a:mark("eh_same")
a:rip("83 3d", real.sp_state, "\x02"); a:j("0f 84", "dh_release")
a:emit("4d 89 da"); a:rip("4c 2b 15", real.cf_dh_t0)
a:emit("49 81 fa"); a:bytes(memory.pack("u32", 120)); a:j("0f 87", "dh_release")
a:j("e9", "dh_keep")
a:mark("dh_one")
a:rip("83 3d", real.sp_state, "\x03"); a:j("0f 85", "dh_time")
a:rip("83 3d", real.sp_kind, "\x08"); a:j("0f 84", "dh_release")
a:mark("dh_time")
a:emit("4d 89 da"); a:rip("4c 2b 15", real.cf_dh_t0)
a:emit("49 81 fa"); a:bytes(memory.pack("u32", 1200)); a:j("0f 87", "dh_release")
a:rip("48 8b 05", real.ev_time); a:emit("48 05"); a:bytes(memory.pack("u32", 500))
a:rip("48 3b 05", real.cf_dh_t0); a:j("0f 82", "dh_undecided")
a:rip("8b 05", real.cf_dh_dec); a:rip("3b 05", real.cu_seq); a:j("0f 85", "dh_undecided")
a:rip("8b 05", real.cu_pending); a:emit("85 c0"); a:j("0f 84", "dh_release")
a:rip("3b 05", real.cu_seq); a:j("0f 85", "dh_release")
a:rip("48 8b 05", real.cu_due); a:rip("48 2b 05", real.cf_dh_t0)
a:emit("48 3d"); a:bytes(memory.pack("u32", 1100)); a:j("0f 8f", "dh_release")
a:j("e9", "dh_keep")
a:mark("dh_undecided")
a:emit("49 81 fa"); a:bytes(memory.pack("u32", 450)); a:j("0f 87", "dh_release")
a:mark("dh_keep")
a:j("e9", "show_last")
a:mark("dh_release")
a:u32(real.cf_dh, 0); a:j("e9", "cut_go")
a:mark("no_dh")
a:rip("83 3d", real.cf_kg, "\0"); a:j("0f 84", "no_kg")
a:rip("48 8b 05", real.vstart); a:rip("48 3b 05", real.cf_vs); a:j("0f 85", "kg_end")
a:emit("4c 89 d8"); a:rip("48 2b 05", real.cf_kg_t0)
a:emit("48 3d"); a:bytes(memory.pack("u32", 1800)); a:j("0f 83", "kg_end")
a:emit("f3 48 0f 2a c0"); fload(1, 1 / 1800); a:emit("f3 0f 59 c1")
a:emit("0f 28 c8 f3 0f 59 c8")
fload(2, -2.0); a:emit("f3 0f 59 d0"); fload(3, 3.0); a:emit("f3 0f 58 d3 f3 0f 59 ca")
for i, off in ipairs(OFF) do
local from = real.cf_kgf + (i - 1) * 4
a:emit(string.format("f3 0f 10 42 %02x", off)); a:rip("f3 0f 5c 05", from)
a:emit("f3 0f 59 c1"); a:rip("f3 0f 58 05", from)
a:emit(string.format("f3 0f 11 42 %02x", off))
end
out_to(real.cf_last); a:u32(real.cf_zv, 0); a:j("e9", "done")
a:mark("kg_end")
a:u32(real.cf_kg, 0)
a:mark("no_kg")
a:rip("83 3d", real.cf_hold, "\0"); a:j("0f 84", "check")
for i = 3, 5 do above(real.cf_pend, i, 0.6, "unsettled") end
for i = 0, 2 do above(real.cf_pend, i, 2.0, "unsettled") end
zoom_out(real.cf_pend, 0.9, 1.11, "unsettled")
a:rip("83 3d", real.cf_hold, "\x06"); a:j("0f 83", "show_new")
a:emit("4c 89 d8"); a:rip("48 2b 05", real.ko_hold); a:emit("48 3d"); a:bytes(memory.pack("u32", 250)); a:j("0f 86", "show_new")
for i = 3, 5 do above(real.cf_last, i, 0.3, "show_new") end
for i = 0, 2 do above(real.cf_last, i, 3.0, "eye_wait") end
a:mark("show_new")
a:u32(real.cf_hold, 0); a:u32(real.cf_zv, 0); a:u32(real.cf_vouch, 1)
out_to(real.cf_last)
a:mark("snap")
a:rip("48 8b 05", real.cf_snap); a:emit("48 85 c0"); a:j("0f 84", "done")
a:emit("c6 00 01"); a:rip("ff 05", real.cf_snapped); a:j("e9", "done")
a:mark("unsettled")
a:rip("83 3d", real.cf_hold, "\x03"); a:j("0f 83", "show_new")
out_to(real.cf_pend); a:rip("ff 05", real.cf_hold)
a:j("e9", "show_last")
a:mark("eye_wait")
out_to(real.cf_pend); a:rip("ff 05", real.cf_hold)
a:j("e9", "show_last")
a:mark("check")
a:rip("48 8b 05", real.vstart); a:rip("48 3b 05", real.cf_vs); a:j("0f 84", "no_vs")
a:rip("48 89 05", real.cf_vs); a:j("e9", "cut_dir")
a:mark("no_vs")
for i = 3, 5 do above(real.cf_last, i, 2.0, "cut") end
for i = 0, 2 do above(real.cf_last, i, 3.0, "cut") end
zoom_out(real.cf_rawl - 24, 0.83, 1.2, "cut")
a:emit("45 31 db")
a:emit("f3 49 0f 2a ea"); fload(4, 0.05); a:emit("f3 0f 59 ec")
a:emit("0f 28 e5"); fload(3, -1.0); a:emit("f3 0f 59 e3")
for i = 0, 2 do
a:emit(string.format("f3 0f 10 42 %02x", OFF[i + 1])); a:rip("f3 0f 5c 05", real.cf_last + i * 4)
a:emit("0f 28 c8 f3 0f 5d cd f3 0f 5f cc 0f 2e c1")
a:j("0f 84", "aim_ok" .. i); a:emit("41 bb 01 00 00 00")
a:mark("aim_ok" .. i)
a:rip("f3 0f 58 0d", real.cf_last + i * 4)
a:emit(string.format("f3 0f 11 4a %02x", OFF[i + 1])); a:rip("f3 0f 11 0d", real.cf_last + i * 4)
end
for i = 3, 5 do a:emit(string.format("8b 42 %02x", OFF[i + 1])); a:rip("89 05", real.cf_last + i * 4) end
a:emit("f3 0f 10 42 30"); a:rip("f3 0f 5e 05", real.cf_last + 24)
fload(1, 1.0); a:emit("0f 28 d0 f3 0f 5c d1 f3 0f 58 c1 f3 0f 5e d0")
fload(3, 0.14); a:emit("f3 0f 59 d3")
a:emit("f3 49 0f 2a ea"); fload(4, 0.010 / 18.5); a:emit("f3 0f 59 ec")
a:emit("0f 57 e4 f3 0f 5c e5 f3 0f 5d d5 f3 0f 5f d4")
a:rip("f3 0f 10 1d", real.cf_zv); a:emit("f3 0f 5c d3"); fload(4, 0.3); a:emit("f3 0f 59 d4 f3 0f 58 da")
a:rip("f3 0f 11 1d", real.cf_zv)
a:emit("f3 0f 58 d9"); a:rip("f3 0f 59 1d", real.cf_last + 24)
a:emit("f3 0f 11 5a 30"); a:rip("f3 0f 11 1d", real.cf_last + 24)
a:emit("45 85 db"); a:j("0f 84", "done")
a:rip("ff 05", real.cf_snaps); a:j("e9", "done")
a:mark("cut")
a:u32(real.fz_on, 0)
a:rip("83 3d", real.sp_phase, "\x03"); a:j("0f 85", "ko_chk")
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.cu_ended)
a:emit("48 3d"); a:bytes(memory.pack("u32", 150)); a:j("0f 87", "ko_chk")
a:rip("8b 05", real.sp_bx); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 6.0)); a:j("0f 87", "eh_start")
a:rip("8b 05", real.sp_bz); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 6.0)); a:j("0f 86", "ko_chk")
a:mark("eh_start")
a:rip("83 3d", real.cg_tp, "\0"); a:j("0f 84", "eh_hold")
a:rip("48 8b 05", real.vstart); a:rip("48 3b 05", real.cg_vs); a:j("0f 84", "ko_chk")
a:mark("eh_hold")
a:u32(real.cf_dh, 2); a:rip("4c 89 1d", real.cf_dh_t0); a:rip("ff 05", real.cf_dholds)
a:j("e9", "show_last")
a:mark("ko_chk")
a:rip("83 3d", real.sp_phase, "\x01"); a:j("0f 85", "cut_dir")
a:emit("4c 89 d8"); a:rip("48 2b 05", real.cf_ph3_t); a:emit("48 3d"); a:bytes(memory.pack("u32", 500)); a:j("0f 87", "cut_dir")
a:emit("4c 89 d8"); a:rip("48 2b 05", real.ko_hold); a:emit("48 3d"); a:bytes(memory.pack("u32", 150)); a:j("0f 86", "cut_dir")
a:rip("8b 05", real.sp_bx); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 6.0)); a:j("0f 87", "cut_dir")
a:rip("8b 05", real.sp_bz); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 6.0)); a:j("0f 87", "cut_dir")
for i = 3, 5 do above(real.cf_last, i, 25.0, "cut_dir") end
for i = 0, 6 do a:rip("8b 05", real.cf_last + i * 4); a:rip("89 05", real.cf_kgf + i * 4) end
a:u32(real.cf_kg, 1); a:rip("4c 89 1d", real.cf_kg_t0); a:rip("ff 05", real.cf_kgs)
a:j("e9", "show_last")
a:mark("cut_dir")
a:u32(real.fz_on, 0)
a:rip("83 3d", real.cf_dh_on, "\0"); a:j("0f 84", "cut_go")
a:rip("83 3d", real.sp_state, "\x03"); a:j("0f 85", "dh_out")
a:rip("83 3d", real.sp_kind, "\x08"); a:j("0f 84", "cut_go")
a:mark("dh_out")
a:rip("83 3d", real.sp_phase, "\x02"); a:j("0f 84", "dh_start")
a:rip("83 3d", real.sp_phase, "\x01"); a:j("0f 85", "cut_go")
a:rip("8b 05", real.sp_bz); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 34.4)); a:j("0f 87", "dh_start")
a:rip("8b 05", real.sp_bx); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 52.9)); a:j("0f 87", "dh_start")
a:j("e9", "cut_go")
a:mark("dh_start")
a:u32(real.cf_dh, 1); a:rip("4c 89 1d", real.cf_dh_t0); a:rip("ff 05", real.cf_dholds)
a:j("e9", "show_last")
a:mark("cut_go")
out_to(real.cf_pend); a:u32(real.cf_hold, 1); a:rip("ff 05", real.cf_cuts)
a:mark("show_last")
to_out(real.cf_last); a:j("e9", "done")
a:mark("take")
out_to(real.cf_last); a:u32(real.cf_valid, 1); a:u32(real.cf_hold, 0); a:u32(real.cf_zv, 0)
a:u32(real.cf_dh, 0); a:u32(real.cf_kg, 0)
a:rip("48 8b 05", real.vstart); a:rip("48 89 05", real.cf_vs)
a:rip("4c 89 1d", real.cf_t); a:j("e9", "snap")
a:mark("invalid")
a:u32(real.cf_valid, 0); a:u32(real.cf_hold, 0); a:u32(real.cf_dh, 0); a:u32(real.cf_kg, 0)
a:mark("done")
a:rip("e8", real.fz_code)
a:rip("8b 05", real.cf_rawn); a:rip("89 05", real.cf_rawl)
for n = 0, 5 do a:emit(string.format("f3 0f 6f %02x 24 %02x", 0x44 + n * 8, n * 16)) end
a:emit("48 83 c4 60 41 5b 41 5a 58 9d c3")
return a:finish()
end
function SP2.build_lvhelp(base)
local a = broadcast_assembler(base, real.lv_speed)
a:rip("83 3d", real.far_off, "\0"); a:j("0f 84", "far_ok")
a:emit("83 79 78 04"); a:j("0f 85", "far_ok")
a:rip("83 3d", real.active, "\0"); a:j("0f 84", "far_norm")
a:rip("83 3d", real.active, "\x04"); a:j("0f 85", "far_ok")
a:rip("48 8b 05", real.now); a:emit("48 05 2c 01 00 00"); a:rip("48 89 05", real.cut_until)
a:emit("c6 41 24 01")
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.wide)
a:mark("far_norm")
a:u32(real.active, 0); a:u32(real.admitted, 0); a:u32(real.style_state, 0)
a:u32(real.pending_state, 0); a:u32(real.corner_hold, 0)
a:emit("c7 41 78 00 00 00 00 c7 41 7c 5a 00 00 00")
a:emit("b8 01 00 00 00 c3")
a:mark("far_ok")
a:rip("83 3d", real.cf_on, "\0"); a:j("0f 84", "zero")
broadcast_ball(a, "fb_reset")
a:rip("48 83 3d", real.fb_t, "\0"); a:j("0f 84", "fb_first")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.fb_t)
a:emit("49 83 fb 05"); a:j("0f 82", "fb_done")
a:emit("49 83 fb 3c"); a:j("0f 87", "fb_first")
a:emit("0f 28 d8"); a:rip("f3 0f 5c 1d", real.fb_x)
a:emit("0f 28 e2"); a:rip("f3 0f 5c 25", real.fb_z)
a:emit("f3 0f 59 db f3 0f 59 e4 f3 0f 58 dc")
a:emit("f3 49 0f 2a e3 f3 0f 59 e4")
a:emit("b8"); a:bytes(memory.pack("f", 0.012 * 0.012)); a:emit("66 0f 6e e8 f3 0f 59 e5")
a:emit("0f 2f dc"); a:j("0f 86", "fb_slow")
a:rip("83 3d", real.fb_ms, "\0"); a:j("0f 85", "fb_add")
a:rip("f3 0f 11 05", real.sw_x0); a:rip("f3 0f 11 0d", real.sw_y0); a:rip("f3 0f 11 15", real.sw_z0)
a:mark("fb_add")
a:rip("44 01 1d", real.fb_ms); a:j("e9", "fb_store")
a:mark("fb_first")
a:u32(real.fb_ms, 0); a:j("e9", "fb_store")
a:mark("fb_slow")
a:u32(real.fb_ms, 0); a:j("e9", "fb_store")
a:mark("fb_reset")
a:u32(real.fb_ms, 0)
a:rip("48 c7 05", real.fb_t, "\0\0\0\0"); a:j("e9", "fb_done")
a:mark("fb_store")
a:rip("f3 0f 11 05", real.fb_x); a:rip("f3 0f 11 15", real.fb_z)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.fb_t)
a:mark("fb_done")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.lv_last)
a:emit("49 83 fb 3c"); a:j("0f 86", "lv_cont")
a:u32(real.lv_native, 0)
a:mark("lv_cont")
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.lv_last)
a:rip("83 3d", real.active, "\0"); a:j("0f 85", "lv_on_air")
a:u32(real.lv_native, 1); a:j("e9", "zero")
a:mark("lv_on_air")
a:rip("83 3d", real.lv_native, "\0"); a:j("0f 84", "zero")
local function fl(reg, value)
a:emit("b8"); a:bytes(memory.pack("f", value)); a:emit(string.format("66 0f 6e %02x", 0xc0 + reg * 8))
end
local function absx(reg)
a:emit(string.format("66 0f 7e %02x 25 ff ff ff 7f 66 0f 6e %02x", 0xc0 + reg * 8, 0xc0 + reg * 8))
end
a:rip("83 3d", real.sw_on, "\x01"); a:j("0f 85", "sw_none")
a:rip("4c 8b 1d", real.start); a:rip("4c 3b 1d", real.sw_start); a:j("0f 85", "sw_drop")
a:emit("4c 8b 89 48 01 00 00 49 81 f9 00 00 01 00"); a:j("0f 86", "sw_end")
a:emit("f3 41 0f 10 89 8c 00 00 00 0f 2e c9"); a:j("0f 8a", "sw_end")
fl(4, 60.0); a:emit("0f 2f cc"); a:j("0f 87", "sw_end")
fl(4, 2.0); a:emit("0f 2f cc"); a:j("0f 82", "sw_low")
a:u32(real.sw_hi, 1)
a:mark("sw_low")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sw_t)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 4500)); a:j("0f 83", "sw_end")
a:rip("83 3d", real.sw_hi, "\0"); a:j("0f 84", "sw_rising")
fl(4, 1.2); a:emit("0f 2f cc"); a:j("0f 82", "sw_end")
a:j("e9", "sw_hold")
a:mark("sw_rising")
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 800)); a:j("0f 83", "sw_end")
a:j("e9", "sw_hold")
a:mark("sw_end")
a:u32(real.sw_on, 0); a:j("e9", "pw_cut")
a:mark("sw_drop")
a:u32(real.sw_on, 0)
a:mark("sw_none")
a:rip("81 3d", real.fb_ms, memory.pack("u32", 40)); a:j("0f 82", "not_away")
a:rip("81 3d", real.fb_ms, memory.pack("u32", 110)); a:j("0f 82", "sw_no")
a:rip("83 3d", real.sw_lv, "\0"); a:j("0f 84", "sw_no")
a:rip("4c 8b 1d", real.start); a:rip("4c 3b 1d", real.sw_start); a:j("0f 84", "sw_no")
fl(4, 0.7); a:emit("0f 2f cc"); a:j("0f 82", "sw_no")
a:emit("0f 28 e1"); a:rip("f3 0f 5c 25", real.sw_y0); fl(5, 0.35); a:emit("0f 2f e5"); a:j("0f 82", "sw_no")
a:emit("0f 28 e0"); a:rip("f3 0f 5c 25", real.sw_x0); absx(4); fl(5, 0.8); a:emit("f3 0f 59 e5")
a:emit("0f 28 ea"); a:rip("f3 0f 5c 2d", real.sw_z0); absx(5)
a:emit("0f 2f ec"); a:j("0f 82", "sw_no")
a:rip("f3 0f 10 25", real.sw_x0); absx(4); fl(5, 32.0); a:emit("0f 2f e5"); a:j("0f 87", "sw_no")
a:rip("f3 0f 10 25", real.sw_z0); absx(4); fl(5, 10.0); a:emit("0f 2f e5"); a:j("0f 82", "sw_side")
a:emit("0f 28 ea"); a:rip("f3 0f 5c 2d", real.sw_z0); a:rip("f3 0f 59 2d", real.sw_z0)
a:emit("0f 57 e4 0f 2f ec"); a:j("0f 87", "sw_no")
a:mark("sw_side")
a:rip("4c 8b 1d", real.start); a:rip("4c 89 1d", real.sw_start)
a:rip("ff 05", real.sw_seen)
a:rip("4c 8b 1d", real.now); a:emit("44 89 d8 69 c0 6b ca eb 85 41 89 c1 4d 6b c9 64 49 c1 e9 20")
a:rip("44 3b 0d", real.sw_lv); a:j("0f 83", "sw_no")
a:u32(real.sw_on, 1); a:u32(real.sw_hi, 0)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.sw_t)
a:rip("ff 05", real.sw_n)
a:rip("4c 8b 1d", real.start); a:rip("4c 3b 1d", real.pw_start); a:j("0f 84", "sw_hold")
a:rip("4c 89 1d", real.pw_start)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.pw_t)
a:mark("sw_hold")
a:rip("8b 05", real.active); a:emit("89 41 78 c7 41 7c 5b 00 00 00")
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.neutral)
a:emit("b8 01 00 00 00 c3")
a:mark("sw_no")
a:rip("8b 05", real.pw_early); a:emit("85 c0"); a:j("0f 85", "pw_window")
a:emit("b8"); a:bytes(memory.pack("u32", 1500))
a:mark("pw_window")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.start)
a:emit("49 39 c3"); a:j("0f 82", "early_pass")
a:rip("81 3d", real.fb_ms, memory.pack("u32", 110)); a:j("0f 82", "not_away")
a:rip("83 3d", real.pw_chance, "\0"); a:j("0f 84", "pw_cut")
a:rip("4c 8b 1d", real.start); a:rip("4c 3b 1d", real.pw_start); a:j("0f 85", "pw_roll")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.pw_t)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 1500)); a:j("0f 82", "not_away")
a:j("e9", "pw_cut")
a:mark("pw_roll")
a:rip("4c 8b 1d", real.now); a:emit("44 89 d8 69 c0 b1 79 37 9e 41 89 c1 4d 6b c9 64 49 c1 e9 20")
a:rip("44 3b 0d", real.pw_chance); a:j("0f 82", "early_pass")
a:mark("pw_cut")
a:rip("ff 05", real.cf_fast)
a:rip("48 8b 05", real.now); a:emit("48 05 2c 01 00 00"); a:rip("48 89 05", real.cut_until)
a:emit("c6 41 24 01")
a:rip("48 8b 05", real.now); a:rip("48 89 05", real.wide)
a:u32(real.active, 0); a:u32(real.admitted, 0); a:u32(real.style_state, 0)
a:u32(real.pending_state, 0); a:u32(real.corner_hold, 0)
a:emit("c7 41 78 00 00 00 00 c7 41 7c 5a 00 00 00")
a:emit("b8 01 00 00 00 c3")
a:mark("early_pass")
a:rip("4c 8b 1d", real.start); a:rip("4c 3b 1d", real.pw_start); a:j("0f 84", "not_away")
a:rip("4c 89 1d", real.pw_start)
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.pw_t)
a:rip("ff 05", real.pw_n)
a:mark("not_away")
a:emit("8b 41 78"); a:rip("3b 05", real.active); a:j("0f 84", "zero")
a:rip("83 3d", real.pw_chance, "\0"); a:j("0f 84", "hold_18")
a:rip("4c 8b 1d", real.start); a:rip("4c 3b 1d", real.pw_start); a:j("0f 85", "hold_18")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.pw_t)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 1500)); a:j("0f 82", "hold_it")
a:mark("hold_18")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.start)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 1800)); a:j("0f 83", "zero")
a:mark("hold_it")
a:rip("8b 05", real.active); a:emit("89 41 78 c7 41 7c 5b 00 00 00")
a:rip("4c 8b 1d", real.now); a:rip("4c 89 1d", real.neutral)
a:rip("ff 05", real.cf_holds)
a:emit("b8 01 00 00 00 c3")
a:mark("zero")
a:emit("31 c0 c3")
return a:finish()
end
function SP2.build_fz(base)
local a = broadcast_assembler(base, real.fz_code)
local function fload(reg, value)
a:emit("b8"); a:bytes(memory.pack("f", value))
a:emit(string.format("66 0f 6e %02x", 0xc0 + reg * 8))
end
a:rip("8b 05", real.cf_hold); a:rip("0b 05", real.cf_dh); a:rip("0b 05", real.cf_kg); a:j("0f 84", "fz_fresh")
a:rip("f3 0f 10 05", real.fz_shown); fload(1, 1.0); a:emit("0f 2f c1"); a:j("0f 86", "fz_ret")
a:emit("f3 0f 10 4a 30 f3 0f 5e c8 f3 0f 11 4a 30 c3")
a:mark("fz_fresh")
a:rip("83 3d", real.fz_lock, "\0"); a:j("0f 84", "fz_live")
a:rip("83 3d", real.sp_phase, "\x01"); a:j("0f 85", "fz_dead")
a:rip("83 3d", real.fz_on, "\0"); a:j("0f 85", "fz_live")
a:j("e9", "fz_unlock")
a:mark("fz_dead")
a:rip("83 3d", real.sp_phase, "\x02"); a:j("0f 85", "fz_live")
a:rip("83 3d", real.cf_valid, "\0"); a:j("0f 84", "fz_unlock")
a:rip("83 3d", real.active, "\0"); a:j("0f 85", "fz_unlock")
a:rip("f3 0f 10 05", real.fz_cur); fload(1, 1.0); a:emit("0f 2f c1"); a:j("0f 86", "fz_none")
a:emit("f3 0f 10 4a 30 f3 0f 5e c8 f3 0f 11 4a 30"); a:rip("f3 0f 11 05", real.fz_shown); a:emit("c3")
a:mark("fz_unlock")
a:u32(real.fz_lock, 0); a:j("e9", "fz_none")
a:mark("fz_live")
a:rip("83 3d", real.fz_on, "\0"); a:j("0f 84", "fz_none")
a:rip("83 3d", real.cf_valid, "\0"); a:j("0f 84", "fz_none")
a:rip("83 3d", real.active, "\0"); a:j("0f 85", "fz_none")
a:rip("83 3d", real.sp_state, "\0"); a:j("0f 84", "fz_go")
a:rip("83 3d", real.fz_kind, "\x02"); a:j("0f 85", "fz_none")
a:rip("83 3d", real.sp_state, "\x03"); a:j("0f 83", "fz_none")
a:mark("fz_go")
a:rip("48 83 3d", real.fz_rel, "\0"); a:j("0f 84", "fz_norel")
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.fz_rel); a:j("0f 8c", "fz_norel")
a:rip("f3 0f 10 05", real.fz_ramt); a:emit("0f 57 c9 0f 2f c1"); a:j("0f 83", "fz_rel_have")
a:rip("f3 0f 10 05", real.fz_cur); fload(1, 1.0); a:emit("f3 0f 5c c1 0f 57 c9 f3 0f 5f c1")
a:rip("f3 0f 11 05", real.fz_ramt)
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.fz_rel)
a:mark("fz_rel_have")
a:emit("0f 57 c9 0f 2f c1"); a:j("0f 86", "fz_end")
a:rip("44 8b 15", real.fz_rout); a:emit("4c 39 d0"); a:j("0f 83", "fz_end")
a:emit("f3 48 0f 2a c0 f3 49 0f 2a ca f3 0f 5e c1")
a:emit("0f 28 c8 f3 0f 59 c8 f3 0f 58 c0"); fload(2, 3.0)
a:emit("f3 0f 5c d0 f3 0f 59 ca"); fload(0, 1.0); a:emit("f3 0f 5c c1")
a:rip("f3 0f 59 05", real.fz_ramt); a:j("e9", "fz_apply_r")
a:mark("fz_norel")
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.fz_t0); a:j("0f 8c", "fz_none")
a:rip("44 8b 15", real.fz_in); a:emit("4c 39 d0"); a:j("0f 83", "fz_in_done")
a:emit("f3 48 0f 2a c0 f3 49 0f 2a ca f3 0f 5e c1")
a:rip("83 3d", real.fz_shape, "\x01"); a:j("0f 84", "fz_acc")
a:rip("83 3d", real.fz_shape, "\x02"); a:j("0f 84", "fz_dec")
a:emit("0f 28 c8 f3 0f 59 c8 f3 0f 58 c0"); fload(2, 3.0)
a:emit("f3 0f 5c d0 f3 0f 59 ca 0f 28 c1"); a:j("e9", "fz_apply")
a:mark("fz_acc")
a:emit("f3 0f 59 c0"); a:j("e9", "fz_apply")
a:mark("fz_dec")
a:emit("0f 28 c8"); fload(2, 2.0); a:emit("f3 0f 5c d0 f3 0f 59 ca 0f 28 c1"); a:j("e9", "fz_apply")
a:mark("fz_in_done")
a:emit("4c 29 d0"); a:rip("44 8b 15", real.fz_hold); a:emit("4c 39 d0"); a:j("0f 83", "fz_hold_done")
fload(0, 1.0); a:j("e9", "fz_apply")
a:mark("fz_hold_done")
a:emit("4c 29 d0"); a:rip("44 8b 15", real.fz_out); a:emit("4c 39 d0"); a:j("0f 83", "fz_end")
a:emit("f3 48 0f 2a c0 f3 49 0f 2a ca f3 0f 5e c1")
a:emit("0f 28 c8 f3 0f 59 c8 f3 0f 58 c0"); fload(2, 3.0)
a:emit("f3 0f 5c d0 f3 0f 59 ca"); fload(0, 1.0); a:emit("f3 0f 5c c1")
a:j("e9", "fz_apply")
a:mark("fz_end")
a:u32(real.fz_on, 0); a:j("e9", "fz_none")
a:mark("fz_apply")
a:rip("f3 0f 59 05", real.fz_amt)
a:rip("83 3d", real.fz_kind, "\x02"); a:j("0f 85", "fz_apply_r")
a:rip("48 8b 05", real.now); a:emit("49 89 c2"); a:rip("48 2b 05", real.fz_btl); a:rip("4c 89 15", real.fz_btl)
a:emit("48 83 f8 64"); a:j("0f 86", "fz_lp_ok"); a:emit("b8 64 00 00 00")
a:mark("fz_lp_ok")
a:emit("f3 48 0f 2a c8"); fload(2, 1 / 150); a:emit("f3 0f 59 ca"); fload(2, 1.0); a:emit("f3 0f 5d ca")
a:rip("f3 0f 10 15", real.fz_bcur); a:emit("f3 0f 5c c2 f3 0f 59 c1 f3 0f 58 c2")
a:rip("f3 0f 11 05", real.fz_bcur)
a:mark("fz_apply_r")
fload(1, 1.0); a:emit("f3 0f 58 c1")
a:rip("f3 0f 11 05", real.fz_cur); a:rip("f3 0f 11 05", real.fz_shown)
a:emit("f3 0f 10 4a 30 f3 0f 5e c8 f3 0f 11 4a 30")
a:emit("c3")
a:mark("fz_none")
a:rip("c7 05", real.fz_shown, memory.pack("f", 1.0))
a:mark("fz_ret")
a:emit("c3")
return a:finish()
end
function SP2.build_xo(base)
local a = broadcast_assembler(base, real.xo_code)
a:emit("41 83 f8 06"); a:j("0f 85", "xo_gk")
a:rip("83 3d", real.fk_human, "\0"); a:j("0f 85", "xo_lock")
a:mark("xo_go")
a:emit("b8 01 00 00 00 c3")
a:mark("xo_gk")
a:emit("41 83 f8 05"); a:j("0f 85", "xo_go")
a:rip("83 3d", real.own_gk, "\0"); a:j("0f 84", "xo_go")
a:rip("e8", real.ext_own); a:emit("85 c0"); a:j("0f 85", "xo_dec")
a:u32(real.xo_wait, 1); a:emit("c3")
a:mark("xo_dec")
a:rip("83 3d", real.xo_wait, "\0"); a:j("0f 84", "xo_ret")
a:u32(real.xo_wait, 0)
a:emit("50")
a:rip("8b 05", real.now); a:rip("2b 05", real.dwell_new); a:rip("89 05", real.sp_start)
a:rip("8b 05", real.now + 4); a:emit("83 d8 00"); a:rip("89 05", real.sp_start + 4)
a:emit("58")
a:mark("xo_ret")
a:emit("c3")
a:mark("xo_lock")
a:emit("b8 02 00 00 00 c3")
return a:finish()
end
function SP2.build_xe(base)
local a = broadcast_assembler(base, real.xe_code)
local function fl(reg, value)
a:emit("b8"); a:bytes(memory.pack("f", value)); a:emit(string.format("66 0f 6e %02x", 0xc0 + reg * 8))
end
a:emit("51 52 41 52 41 53 48 83 ec 28 f3 0f 7f 24 24 f3 0f 7f 6c 24 10")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sp_astart)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 400)); a:j("0f 82", "xe_no")
a:rip("48 83 3d", real.players, "\0"); a:j("0f 84", "xe_no")
a:rip("48 83 3d", real.player_vtable, "\0"); a:j("0f 84", "xe_no")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.t_time)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", 800)); a:j("0f 86", "xe_no")
a:rip("f3 0f 10 25", real.sp_vx); a:emit("f3 0f 59 e4")
a:rip("f3 0f 10 2d", real.sp_vz); a:emit("f3 0f 59 ed f3 0f 58 e5")
fl(5, 81.0); a:emit("0f 2f e5"); a:j("0f 83", "xe_no"); a:j("0f 8a", "xe_no")
a:rip("4c 8b 15", real.players); a:rip("48 8b 15", real.player_vtable)
a:emit("31 c9")
a:mark("xe_scan")
a:emit("4d 8b 1c ca 49 81 fb 00 00 01 00"); a:j("0f 82", "xe_next")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", "xe_next")
a:emit("49 39 13"); a:j("0f 85", "xe_next")
a:emit("f3 41 0f 10 a3 24 06 00 00"); a:rip("f3 0f 5c 25", real.sp_bx); a:emit("f3 0f 59 e4")
a:emit("f3 41 0f 10 ab 2c 06 00 00"); a:rip("f3 0f 5c 2d", real.sp_bz); a:emit("f3 0f 59 ed f3 0f 58 e5")
fl(5, 12.25); a:emit("0f 2f e5"); a:j("0f 82", "xe_no")
a:mark("xe_next")
a:emit("ff c1 83 f9 16"); a:j("0f 82", "xe_scan")
a:rip("ff 05", real.xe_n)
a:emit("b8 01 00 00 00"); a:j("e9", "xe_out")
a:mark("xe_no")
a:emit("31 c0")
a:mark("xe_out")
a:emit("f3 0f 6f 24 24 f3 0f 6f 6c 24 10 48 83 c4 28 41 5b 41 5a 5a 59 c3")
return a:finish()
end
function SP2.build_fr_save(base)
local a = broadcast_assembler(base, real.fr_save)
a:rip("83 3d", real.sp_view, "\x5f"); a:j("0f 87", "fs_done")
a:emit("48 8b 02"); a:rip("48 89 05", real.fr_last)
a:emit("48 8b 42 08"); a:rip("48 89 05", real.fr_last + 8)
a:emit("48 8b 42 10"); a:rip("48 89 05", real.fr_last + 16)
a:emit("8b 42 30"); a:rip("89 05", real.fr_last + 24)
a:rip("48 8b 05", real.vstart); a:rip("48 89 05", real.fr_vs)
a:mark("fs_done")
a:emit("c3")
return a:finish()
end
function SP2.build_fr_load(base)
local a = broadcast_assembler(base, real.fr_load)
a:rip("48 8b 05", real.vstart); a:rip("48 3b 05", real.fr_vs); a:j("0f 85", "fl_no")
a:rip("48 8b 05", real.fr_last); a:emit("48 89 02")
a:rip("48 8b 05", real.fr_last + 8); a:emit("48 89 42 08")
a:rip("48 8b 05", real.fr_last + 16); a:emit("48 89 42 10")
a:rip("8b 05", real.fr_last + 24); a:emit("89 42 30")
a:emit("b8 01 00 00 00 c3")
a:mark("fl_no")
a:emit("31 c0 c3")
return a:finish()
end
function SP2.build_ch(base)
local a = broadcast_assembler(base, real.ch_code)
a:rip("8b 05", real.sp_phase); a:rip("89 05", real.ch_gph)
a:rip("83 3d", real.ch_on, "\0"); a:j("0f 84", "ch_ret")
a:emit("83 f8 03"); a:j("0f 84", "ch_go")
a:emit("83 f8 01"); a:j("0f 85", "ch_ret")
a:u32(real.ch_on, 0); a:u32(real.ch_frame, 0); a:emit("c3")
a:mark("ch_go")
a:emit("41 51 41 52 41 53")
a:rip("8b 05", real.ms_kind); a:emit("83 e8 02 83 f8 03"); a:j("0f 87", "ch_off")
a:rip("83 3d", real.sp_kind, "\x08"); a:j("0f 85", "ch_armed")
a:rip("83 3d", real.sp_state, "\x03"); a:j("0f 84", "ch_list")
a:mark("ch_armed")
a:rip("8b 05", real.cu_pending); a:emit("85 c0"); a:j("0f 84", "ch_off")
a:rip("3b 05", real.cu_seq); a:j("0f 85", "ch_off")
a:mark("ch_list")
a:rip("4c 8b 1d", real.now); a:rip("4c 3b 1d", real.ch_until); a:j("0f 83", "ch_off")
a:rip("e8", real.ext_own); a:emit("83 f8 02"); a:j("0f 85", "ch_cpu")
a:rip("8b 05", real.ms_kind)
a:emit("83 f8 02"); a:j("0f 85", "ch_k3"); a:rip("83 3d", real.own_throw, "\0"); a:j("0f 85", "ch_off")
a:mark("ch_k3")
a:emit("83 f8 03"); a:j("0f 85", "ch_k4"); a:rip("83 3d", real.own_gk, "\0"); a:j("0f 85", "ch_off")
a:mark("ch_k4")
a:emit("83 f8 04"); a:j("0f 85", "ch_k5"); a:rip("83 3d", real.own_cor, "\0"); a:j("0f 85", "ch_off")
a:mark("ch_k5")
a:emit("83 f8 05"); a:j("0f 85", "ch_hold"); a:rip("83 3d", real.fk_human, "\0"); a:j("0f 85", "ch_off")
a:j("e9", "ch_hold")
a:mark("ch_cpu")
a:rip("4c 8b 15", real.sp_ms); a:emit("49 81 fa 00 00 01 00"); a:j("0f 82", "ch_hold")
a:emit("45 8b 92 98 11 00 00"); a:rip("44 89 15", real.ch_frame)
a:mark("ch_hold")
a:rip("83 3d", real.sp_kind, "\x08"); a:j("0f 85", "ch_keep")
a:rip("83 3d", real.sp_state, "\x03"); a:j("0f 85", "ch_keep")
a:rip("8b 05", real.cu_slot); a:emit("83 f8 15"); a:j("0f 87", "ch_last")
a:rip("4c 8b 0d", real.players); a:emit("4d 85 c9"); a:j("0f 84", "ch_last")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", "ch_last")
a:emit("4d 8b 1c c1 49 81 fb 00 00 01 00"); a:j("0f 82", "ch_last")
a:emit("49 b9 ff ff ff ff ff 7f 00 00 4d 39 cb"); a:j("0f 87", "ch_last")
a:emit("4d 39 13"); a:j("0f 85", "ch_last")
a:emit("48 83 ec 28 f3 0f 7f 24 24 f3 0f 7f 6c 24 10")
a:emit("f3 41 0f 10 a3 24 06 00 00"); a:rip("f3 0f 5c 25", real.cu_px); a:emit("f3 0f 59 e4")
a:emit("f3 41 0f 10 ab 2c 06 00 00"); a:rip("f3 0f 5c 2d", real.cu_pz); a:emit("f3 0f 59 ed f3 0f 58 e5")
a:emit("b8"); a:bytes(memory.pack("f", 1.0)); a:emit("66 0f 6e e8 0f 2f e5")
a:emit("f3 0f 6f 6c 24 10 f3 0f 6f 24 24 48 8d 64 24 28")
a:j("0f 86", "ch_last")
a:u32(real.cu_len, 0); a:rip("ff 05", real.ch_tp)
a:mark("ch_last")
a:rip("8b 05", real.cu_idx); a:emit("ff c0"); a:rip("3b 05", real.cu_n); a:j("0f 82", "ch_keep")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.vstart); a:rip("8b 05", real.cu_len)
a:emit("49 39 c3"); a:j("0f 83", "ch_off")
a:mark("ch_keep")
a:u32(real.sp_phase, 2)
a:rip("ff 05", real.ch_f)
a:emit("41 5b 41 5a 41 59 c3")
a:mark("ch_off")
a:u32(real.ch_on, 0); a:u32(real.ch_frame, 0)
a:emit("41 5b 41 5a 41 59")
a:mark("ch_ret")
a:emit("c3")
return a:finish()
end
function SP2.build_hz(base)
local a = broadcast_assembler(base, real.hz_code)
local function f32(v) a:bytes(memory.pack("f", v)) end
a:rip("83 3d", real.hz_mode, "\0"); a:j("0f 84", "hz_ret")
a:rip("48 8b 15", real.tk_G)
a:emit("48 8b 0b 48 8b 01")
a:rip("48 3b 05", real.tk_plo); a:j("0f 82", "hz_other")
a:rip("48 3b 05", real.tk_phi); a:j("0f 82", "hz_play")
a:mark("hz_other")
a:rip("83 3d", real.hz_mode, "\x02"); a:j("0f 85", "hz_ret")
a:j("e9", "hz_tilt")
a:mark("hz_play")
a:emit("8b 4a 24 0b 4a 28 0b 4a 2c 0b 4a 3c"); a:j("0f 84", "hz_dof_clean")
a:emit("31 c9 89 4a 24 89 4a 28 89 4a 2c 89 4a 3c")
a:rip("8b 0d", real.nr_far); a:emit("85 c9"); a:j("0f 84", "hz_far_done")
a:emit("89 4a 38")
a:mark("hz_far_done")
a:rip("ff 05", real.nr_n)
a:j("e9", "hz_near")
a:mark("hz_dof_clean")
a:emit("8b 4a 38"); a:rip("89 0d", real.nr_far)
a:mark("hz_near")
a:emit("8b 4a 34 81 f9"); f32(1.0); a:j("0f 87", "hz_near_big")
a:rip("89 0d", real.nr_near); a:j("e9", "hz_tilt")
a:mark("hz_near_big")
a:rip("48 3b 05", real.tk_vip); a:j("0f 85", "hz_near_fix")
a:emit("81 f9"); f32(20.0); a:j("0f 84", "hz_tilt")
a:emit("81 f9"); f32(60.0); a:j("0f 84", "hz_tilt")
a:mark("hz_near_fix")
a:rip("8b 0d", real.nr_near); a:emit("85 c9"); a:j("0f 85", "hz_near_set")
a:emit("b9"); f32(0.9)
a:mark("hz_near_set")
a:emit("89 4a 34")
a:rip("ff 05", real.nr_n)
a:mark("hz_tilt")
a:emit("81 7a 1c"); f32(1.0); a:j("0f 84", "hz_ret")
a:emit("c7 42 18 00 00 00 00 c7 42 1c 00 00 80 3f c7 42 20 00 00 00 00")
a:rip("ff 05", real.hz_n)
a:mark("hz_ret")
a:emit("c3")
return a:finish()
end
function SP2.build_nb(base)
local a = broadcast_assembler(base, real.nb_code)
a:rip("83 3d", real.cf_on, "\0"); a:j("0f 84", "nb_done")
a:rip("83 3d", real.preset, "\x01"); a:j("0f 85", "nb_done")
a:rip("48 8b 15", real.tk_G); a:emit("31 c9")
for i = 0, 5 do
local off = i < 3 and i * 4 or 0x0c + (i - 3) * 4
a:emit(string.format("f3 0f 10 42 %02x", off)); a:rip("f3 0f 5c 05", real.tk_le + i * 4)
a:emit("66 0f 7e c0 25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", i < 3 and 3.0 or 1.5))
a:j("0f 86", "nb_ok" .. i); a:emit("b9 01 00 00 00")
a:mark("nb_ok" .. i)
a:emit(string.format("44 8b 42 %02x", off)); a:rip("44 89 05", real.tk_le + i * 4)
end
a:emit("85 c9"); a:j("0f 84", "nb_done")
a:rip("48 8b 05", real.cf_snap); a:emit("48 85 c0"); a:j("0f 84", "nb_done")
a:emit("c6 00 01"); a:rip("ff 05", real.tk_nb)
a:mark("nb_done")
a:emit("c3")
return a:finish()
end
function SP2.build_tc(base)
local a = broadcast_assembler(base, real.tc_code)
local function fl5(v) a:emit("b8"); a:bytes(memory.pack("f", v)); a:emit("66 0f 6e e8") end
local function since(field, ms, over)
a:emit("4c 89 d8"); a:rip("48 2b 05", field); a:emit("48 3d"); a:bytes(memory.pack("u32", ms)); a:j("0f 87", over)
end
a:rip("f3 0f 10 25", real.cu_by); a:rip("0f 2f 25", real.touch_h); a:j("0f 87", "tc_kick"); a:j("0f 8a", "tc_kick")
a:rip("4c 8b 0d", real.players); a:emit("4d 85 c9"); a:j("0f 84", "tc_kick")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", "tc_kick")
for _, f in ipairs({ real.tc_b, real.tc_bh, real.tc_ba }) do a:rip("c7 05", f, memory.pack("f", 2.25)) end
for _, f in ipairs({ real.tc_s, real.tc_sh, real.tc_sa }) do a:rip("c7 05", f, memory.pack("u32", 0xffffffff)) end
a:emit("31 c9")
a:mark("tc_scan")
a:emit("4d 8b 1c c9 49 81 fb 00 00 01 00"); a:j("0f 82", "tc_next")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", "tc_next")
a:emit("4d 39 13"); a:j("0f 85", "tc_next")
a:emit("f3 41 0f 10 a3 24 06 00 00 0f 2e e4"); a:j("0f 8a", "tc_next")
a:emit("f3 41 0f 10 ab 2c 06 00 00 0f 2e ed"); a:j("0f 8a", "tc_next")
a:rip("f3 0f 5c 25", real.sp_bx); a:emit("f3 0f 59 e4")
a:rip("f3 0f 5c 2d", real.sp_bz); a:emit("f3 0f 59 ed f3 0f 58 e5")
a:rip("0f 2f 25", real.tc_b); a:j("0f 83", "tc_t1")
a:rip("f3 0f 11 25", real.tc_b); a:rip("89 0d", real.tc_s)
a:mark("tc_t1")
a:emit("83 f9 0b"); a:j("0f 83", "tc_away")
a:rip("0f 2f 25", real.tc_bh); a:j("0f 83", "tc_next")
a:rip("f3 0f 11 25", real.tc_bh); a:rip("89 0d", real.tc_sh); a:j("e9", "tc_next")
a:mark("tc_away")
a:rip("0f 2f 25", real.tc_ba); a:j("0f 83", "tc_next")
a:rip("f3 0f 11 25", real.tc_ba); a:rip("89 0d", real.tc_sa)
a:mark("tc_next")
a:emit("ff c1 83 f9 16"); a:j("0f 82", "tc_scan")
a:rip("4c 8b 1d", real.now)
a:rip("8b 05", real.tc_s); a:emit("83 f8 ff"); a:j("0f 84", "tc_teams")
a:rip("3b 05", real.c_last); a:j("0f 84", "tc_same")
a:rip("89 05", real.c_last); a:rip("4c 89 1d", real.c_since)
a:mark("tc_same")
a:rip("4c 89 1d", real.c_time)
a:rip("8b 15", real.sp_bx); a:rip("89 15", real.c_bx); a:rip("8b 15", real.sp_bz); a:rip("89 15", real.c_bz)
a:mark("tc_teams")
a:rip("8b 05", real.tc_sh); a:emit("83 f8 ff"); a:j("0f 84", "tc_t2")
a:rip("89 05", real.c_home); a:rip("4c 89 1d", real.c_home_t)
a:mark("tc_t2")
a:rip("8b 05", real.tc_sa); a:emit("83 f8 ff"); a:j("0f 84", "tc_kick")
a:rip("89 05", real.c_away); a:rip("4c 89 1d", real.c_away_t)
a:mark("tc_kick")
a:rip("4c 8b 1d", real.now)
a:rip("8b 05", real.sp_vx); a:rip("3b 05", real.tc_lvx); a:j("0f 85", "tc_new")
a:rip("8b 05", real.sp_vz); a:rip("3b 05", real.tc_lvz); a:j("0f 84", "tc_held")
a:mark("tc_new")
a:rip("f3 0f 10 25", real.sp_vx); a:rip("f3 0f 5c 25", real.tc_lvx); a:emit("f3 0f 59 e4")
a:rip("f3 0f 10 2d", real.sp_vz); a:rip("f3 0f 5c 2d", real.tc_lvz); a:emit("f3 0f 59 ed f3 0f 58 e5")
a:rip("8b 05", real.sp_vx); a:rip("89 05", real.tc_lvx); a:rip("8b 05", real.sp_vz); a:rip("89 05", real.tc_lvz)
fl5(4.0); a:emit("0f 2f e5"); a:j("0f 8a", "tc_held"); a:j("0f 83", "tc_go")
a:mark("tc_held")
a:rip("83 3d", real.c_last, "\x15"); a:j("0f 87", "tc_ret")
since(real.c_time, 100, "tc_ret")
a:emit("4c 89 d8"); a:rip("48 2b 05", real.c_since); a:emit("48 3d"); a:bytes(memory.pack("u32", 400)); a:j("0f 82", "tc_ret")
a:rip("f3 0f 10 25", real.sp_vx); a:emit("f3 0f 59 e4"); a:rip("f3 0f 10 2d", real.sp_vz); a:emit("f3 0f 59 ed f3 0f 58 e5")
fl5(4.0); a:emit("0f 2f e5"); a:j("0f 8a", "tc_ret"); a:j("0f 83", "tc_ret")
a:mark("tc_go")
since(real.c_time, 250, "tc_gh")
a:rip("8b 05", real.c_last); a:rip("3b 05", real.k_last); a:j("0f 84", "tc_ks")
a:rip("8b 15", real.k_last); a:rip("89 15", real.k_prev); a:rip("89 05", real.k_last)
a:mark("tc_ks")
a:rip("4c 89 1d", real.k_time)
a:rip("8b 15", real.c_bx); a:rip("89 15", real.k_bx); a:rip("8b 15", real.c_bz); a:rip("89 15", real.k_bz)
a:mark("tc_gh")
since(real.c_home_t, 250, "tc_ga")
a:rip("8b 05", real.c_home); a:rip("89 05", real.k_home); a:rip("4c 89 1d", real.k_home_t)
a:mark("tc_ga")
since(real.c_away_t, 250, "tc_ret")
a:rip("8b 05", real.c_away); a:rip("89 05", real.k_away); a:rip("4c 89 1d", real.k_away_t)
a:mark("tc_ret")
a:emit("c3")
return a:finish()
end
function SP2.build_mp(base)
local a = broadcast_assembler(base, real.mp_code)
a:emit("41 53 48 83 ec 28 f3 0f 7f 64 24 00 f3 0f 7f 6c 24 10")
a:rip("f3 0f 10 2d", real.sp_vx); a:emit("f3 0f 59 ed")
a:rip("f3 0f 10 25", real.sp_vz); a:emit("f3 0f 59 e4 f3 0f 58 ec")
a:emit("b8"); a:bytes(memory.pack("f", 196.0)); a:emit("66 0f 6e e0 0f 2f ec"); a:j("0f 86", "mp_zero")
a:rip("4c 8b 1d", real.now); a:rip("4c 2b 1d", real.sp_astart)
a:emit("49 81 fb"); a:bytes(memory.pack("u32", SP2.MID_PASS_MS)); a:j("0f 83", "mp_one")
a:emit("b8"); a:bytes(memory.pack("f", 400.0)); a:emit("66 0f 6e e0 0f 2f ec"); a:j("0f 87", "mp_one")
a:j("0f 8a", "mp_one")
a:emit("b8"); a:bytes(memory.pack("f", 1.5)); a:emit("66 0f 6e e0 0f 2f cc"); a:j("0f 87", "mp_one")
a:j("0f 8a", "mp_one")
a:rip("ff 05", real.mid_pass_n)
a:mark("mp_zero")
a:emit("31 c0"); a:j("e9", "mp_out")
a:mark("mp_one")
a:emit("b8 01 00 00 00")
a:mark("mp_out")
a:emit("f3 0f 6f 64 24 00 f3 0f 6f 6c 24 10 48 83 c4 28 41 5b c3")
return a:finish()
end
function SP2.build_rp(base)
local a = broadcast_assembler(base, real.rp_code)
local function fl(reg, value)
a:emit("b8"); a:bytes(memory.pack("f", value)); a:emit(string.format("66 0f 6e %02x", 0xc0 + reg * 8))
end
local function fput(field, value) a:rip("c7 05", field, memory.pack("f", value)) end
local function side(v, field, lbl, src)
fl(0, v); a:rip("f3 0f 10 0d", src or real.rp_az); a:emit("0f 57 d2 0f 2f ca"); a:j("0f 83", lbl)
a:emit("0f 57 c9 f3 0f 5c c8 0f 28 c1")
a:mark(lbl)
a:rip("f3 0f 11 05", field)
end
local function pick(k, h, lmin, lmax, near)
fput(real.rp_k, k); fput(real.rp_h, h); fput(real.rp_lmin, lmin); fput(real.rp_lmax, lmax); fput(real.rp_near, near)
a:j("e9", "rp_apply")
end
local function tdist2()
a:rip("f3 0f 10 05", real.rp_tx); a:rip("f3 0f 5c 05", real.rp_ex); a:emit("f3 0f 59 c0")
a:rip("f3 0f 10 0d", real.rp_tz); a:rip("f3 0f 5c 0d", real.rp_ez); a:emit("f3 0f 59 c9 f3 0f 58 c1")
end
local function graze(T, fail, p)
a:rip("83 3d", real.rp_ang, "\x0c"); a:j("0f 84", p .. "_ok")
a:rip("8b 05", real.rp_ex); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 52.5)); a:j("0f 86", p .. "_s")
a:emit("66 0f 6e c0")
a:rip("8b 05", real.rp_ex); a:emit("25 00 00 00 80 0d 00 00 80 3f 66 0f 6e c8")
a:rip("f3 0f 10 15", real.rp_tx); a:emit("f3 0f 59 d1 f3 0f 5c c2")
a:rip("f3 0f 10 15", real.rp_tz); a:rip("f3 0f 5c 15", real.rp_ez)
a:j("e9", p .. "_c")
a:mark(p .. "_s")
a:rip("8b 05", real.rp_ez); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 34.0)); a:j("0f 86", p .. "_ok")
a:emit("66 0f 6e c0")
a:rip("8b 05", real.rp_ez); a:emit("25 00 00 00 80 0d 00 00 80 3f 66 0f 6e c8")
a:rip("f3 0f 10 15", real.rp_tz); a:emit("f3 0f 59 d1 f3 0f 5c c2")
a:rip("f3 0f 10 15", real.rp_tx); a:rip("f3 0f 5c 15", real.rp_ex)
a:mark(p .. "_c")
fl(1, 0.5); a:emit("0f 2f c1"); a:j("0f 86", fail)
a:emit("66 0f 7e d0 25 ff ff ff 7f 66 0f 6e d0")
fl(1, T); a:emit("f3 0f 59 c1 0f 2f d0"); a:j("0f 87", fail)
a:mark(p .. "_ok")
end
local function framed(fail, p, F, kf)
F = F or { ang = real.rp_ang, ex = real.rp_ex, ez = real.rp_ez, ax = real.rp_ax, az = real.rp_az }
a:rip("f3 0f 10 05", real.rp_tx); a:rip("f3 0f 59 05", real.rp_gx); fl(1, 51.5); a:emit("0f 2f c1"); a:j("0f 82", p .. "_ng")
a:rip("8b 05", real.rp_tz); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 4.5)); a:j("0f 86", p .. "_ok")
a:mark(p .. "_ng")
a:rip("f3 0f 10 05", F.ax); a:rip("f3 0f 5c 05", F.ex)
a:rip("f3 0f 10 0d", F.az); a:rip("f3 0f 5c 0d", F.ez)
a:rip("f3 0f 10 15", real.rp_tx); a:rip("f3 0f 5c 15", F.ex)
a:rip("f3 0f 10 1d", real.rp_tz); a:rip("f3 0f 5c 1d", F.ez)
a:emit("0f 28 e0 f3 0f 59 e2 0f 28 e9 f3 0f 59 eb f3 0f 58 e5")
a:emit("f3 0f 59 c3 f3 0f 59 ca f3 0f 5c c1")
a:emit("66 0f 7e c0 25 ff ff ff 7f 66 0f 6e c0")
fl(1, 0.25); a:emit("0f 2f e1"); a:j("0f 86", fail)
for _, c in ipairs(SP2.RP_GOALCAM_IDS) do
a:rip("83 3d", F.ang, string.char(c)); a:j("0f 85", p .. "_k" .. c)
fl(1, SP2.rp_goal_k(c) * (kf or 1)); a:j("e9", p .. "_kk")
a:mark(p .. "_k" .. c)
end
a:emit("0f 57 c9")
a:mark(p .. "_kk")
a:rip("f3 0f 10 15", real.rp_tx); a:rip("f3 0f 59 15", real.rp_gx); fl(3, 47.0); a:emit("0f 2f d3"); a:j("0f 82", p .. "_na")
a:rip("8b 05", real.rp_tz); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 9.2)); a:j("0f 87", p .. "_na")
a:emit("f3 0f 58 c9")
a:mark(p .. "_na")
a:emit("f3 0f 59 cc 0f 2f c1"); a:j("0f 87", fail)
a:mark(p .. "_ok")
end
local function target()
a:emit("f3 0f 10 02"); fl(1, -55.0); a:emit("f3 0f 5f c8"); fl(2, 55.0); a:emit("f3 0f 5d d1")
a:rip("f3 0f 11 15", real.rp_tx)
fput(real.rp_ty, SP2.RP_AIM_Y)
a:emit("f3 0f 10 42 08"); fl(1, -35.5); a:emit("f3 0f 5f c8"); fl(2, 35.5); a:emit("f3 0f 5d d1")
a:rip("f3 0f 11 15", real.rp_tz)
end
a:emit("51 52 41 50 41 51 48 83 ec 68")
for i = 0, 5 do a:emit(i == 0 and "f3 0f 7f 04 24" or string.format("f3 0f 7f %02x 24 %02x", 0x44 + i * 8, i * 16)) end
a:j("e8", "rp_body")
for i = 0, 5 do a:emit(i == 0 and "f3 0f 6f 04 24" or string.format("f3 0f 6f %02x 24 %02x", 0x44 + i * 8, i * 16)) end
a:emit("48 83 c4 68 41 59 41 58 5a 59 c3")
a:mark("rp_body")
a:rip("83 3d", real.preset, "\x01"); a:j("0f 85", "rp_ret")
a:rip("48 8b 15", real.tk_G); a:emit("48 85 d2"); a:j("0f 84", "rp_ret")
a:emit("48 8b 0b 48 85 c9"); a:j("0f 84", "rp_ret")
a:rip("48 83 3d", real.tk_oopd, "\0"); a:j("0f 84", "rp_ret")
a:emit("48 8b 01")
a:rip("48 3b 05", real.tk_plo); a:j("0f 82", "rp_np")
a:rip("48 3b 05", real.tk_phi); a:j("0f 83", "rp_np")
a:rip("83 3d", real.sp_phase, "\x01"); a:j("0f 85", "rp_ret")
a:u32(real.rp_on, 0); a:j("e9", "rp_ret")
a:mark("rp_np")
a:rip("48 3b 05", real.tk_vts + 8); a:j("0f 84", "rp_is")
a:rip("48 3b 05", real.rp_vlow); a:j("0f 85", "rp_ret")
a:mark("rp_is")
a:rip("83 3d", real.rp_on, "\0"); a:j("0f 84", "rp_ret")
a:rip("8b 05", real.tk_frames); a:rip("2b 05", real.rp_t)
a:emit("3d"); a:bytes(memory.pack("u32", 7200)); a:j("0f 86", "rp_fresh")
a:u32(real.rp_on, 0); a:j("e9", "rp_ret")
a:mark("rp_fresh")
a:rip("8b 05", real.tk_frames); a:rip("2b 05", real.rp_gap)
a:emit("3d 96 00 00 00"); a:j("0f 87", "rp_first_run")
a:rip("48 3b 0d", real.rp_cam); a:j("0f 84", "rp_same")
a:rip("8b 05", real.rp_pass); a:emit("ff c0"); a:j("e9", "rp_pn")
a:mark("rp_first_run")
a:u32(real.rp_gw, 0); a:u32(real.rp_gwp, 0)
a:emit("31 c0")
a:mark("rp_pn")
a:u32(real.rp_rxon, 0)
a:rip("48 89 0d", real.rp_cam)
a:rip("89 05", real.rp_pass)
a:rip("44 8b 05", real.tk_frames); a:rip("44 89 05", real.rp_gap)
a:emit("45 31 c0 85 c0"); a:j("0f 85", "rp_p1")
a:rip("44 8b 05", real.rp_a0); a:j("e9", "rp_pa")
a:mark("rp_p1")
a:emit("83 f8 01"); a:j("0f 85", "rp_p2")
a:rip("44 8b 05", real.rp_a1); a:j("e9", "rp_pa")
a:mark("rp_p2")
a:rip("44 8b 05", real.rp_a2)
a:mark("rp_pa")
a:rip("44 89 05", real.rp_ang)
a:emit("45 85 c0"); a:j("0f 84", "rp_ret")
a:emit("41 83 f8 0e"); a:j("0f 86", "rp_in")
a:emit("41 83 f8 11"); a:j("0f 82", "rp_bad")
a:emit(string.format("41 83 f8 %02x", SP2.RP_GOALCAM_MAX)); a:j("0f 87", "rp_bad")
a:mark("rp_in")
for i = 0, 8, 4 do a:emit(string.format("f3 0f 10 42 %02x 0f 2e c0", i)); a:j("0f 8a", "rp_bad") end
a:emit("f3 0f 10 42 0c f3 0f 5c 02 f3 0f 59 c0 f3 0f 10 4a 10 f3 0f 5c 4a 04 f3 0f 59 c9 f3 0f 58 c1")
a:emit("f3 0f 10 4a 14 f3 0f 5c 4a 08 f3 0f 59 c9 f3 0f 58 c1 f3 0f 51 c0 f3 0f 59 42 30")
fl(1, 5.0); a:emit("0f 2f c1"); a:j("0f 87", "rp_wide")
a:rip("83 3d", real.rp_rx, "\0"); a:j("0f 85", "rp_rx_on")
a:mark("rp_rx_game")
a:rip("ff 05", real.rp_cl); a:j("e9", "rp_bad")
a:mark("rp_rx_on")
a:rip("83 3d", real.rp_pass, "\0"); a:j("0f 84", "rp_rxg_no")
a:rip("83 3d", real.rp_rxg, "\0"); a:j("0f 85", "rp_rx_game")
a:mark("rp_rxg_no")
fl(1, 1.4); a:emit("f3 0f 59 c1"); fl(1, 2.8); a:emit("f3 0f 5f c1"); a:rip("f3 0f 11 05", real.rp_h)
a:u32(real.rp_rxon, 1)
a:rip("44 8b 05", real.rp_rxc); a:emit("45 85 c0"); a:j("0f 85", "rp_rxc_ok"); a:emit("41 b8 0f 00 00 00")
a:mark("rp_rxc_ok")
a:rip("83 3d", real.rp_pass, "\0"); a:j("0f 84", "rp_rx2_no")
a:rip("83 3d", real.rp_rx2, "\0"); a:j("0f 84", "rp_rx2_no")
a:rip("44 8b 05", real.rp_rx2)
a:mark("rp_rx2_no")
a:rip("44 89 05", real.rp_ang)
a:mark("rp_wide")
a:rip("ff 05", real.rp_n)
a:u32(real.rp_back, 0); a:u32(real.rp_okn, 0)
a:mark("rp_restart")
a:u32(real.rp_first, 1)
a:u32(real.rp_tl, 0); a:u32(real.rp_tl + 4, 0)
a:u32(real.rp_fs, 0x3f800000)
a:u32(real.rp_pend, 0); a:u32(real.rp_vx, 0); a:u32(real.rp_vz, 0); a:u32(real.rp_e, 0)
a:u32(real.rp_hold, 0); a:u32(real.rp_tvx, 0); a:u32(real.rp_tvz, 0)
target()
for i = 0, 8, 4 do a:rip("8b 05", real.rp_tx + i); a:rip("89 05", real.rp_ax + i); a:rip("89 05", real.rp_mx + i) end
a:rip("8b 05", real.rp_tx); a:rip("89 05", real.rp_ptx); a:rip("8b 05", real.rp_tz); a:rip("89 05", real.rp_ptz)
a:emit("41 83 f8 01"); a:j("0f 84", "rp_B")
a:emit("41 83 f8 02"); a:j("0f 84", "rp_C")
a:emit("41 83 f8 03"); a:j("0f 84", "rp_D")
a:emit("41 83 f8 05"); a:j("0f 84", "rp_J")
a:emit("41 83 f8 06"); a:j("0f 84", "rp_K")
a:emit("41 83 f8 07"); a:j("0f 84", "rp_L")
a:emit("41 83 f8 08"); a:j("0f 84", "rp_DR")
a:emit("41 83 f8 0f"); a:j("0f 84", "rp_R")
a:emit("41 83 f8 11"); a:j("0f 83", "rp_G")
a:emit("41 83 f8 09"); a:j("0f 83", "rp_P")
a:rip("f3 0f 10 05", real.rp_gx); fl(1, 53.0); a:emit("f3 0f 59 c1"); a:rip("f3 0f 11 05", real.rp_ex)
fput(real.rp_ey, 0.45)
side(4.3, real.rp_ez, "rp_es")
pick(0.12, 6.0, 0.06, 0.45, 0.5)
a:mark("rp_G")
for _, c in ipairs(SP2.RP_GOALCAM_IDS) do
local P = SP2.RP_GOALCAM[c]
a:emit(string.format("41 83 f8 %02x", c)); a:j("0f 85", "rp_G_n" .. c)
if P.dyn then
a:rip("8b 05", real.rp_sex); a:rip("89 05", real.rp_ex); fput(real.rp_ey, P.ey)
a:rip("8b 05", real.rp_sez); a:rip("89 05", real.rp_ez)
else
a:rip("f3 0f 10 05", real.rp_gx); fl(1, P.ex); a:emit("f3 0f 59 c1"); a:rip("f3 0f 11 05", real.rp_ex)
fput(real.rp_ey, P.ey)
side(P.ez, real.rp_ez, "rp_G_es" .. c)
a:rip("f3 0f 10 05", real.rp_gx); fl(1, P.ax); a:emit("f3 0f 59 c1")
a:rip("f3 0f 11 05", real.rp_ax); a:rip("f3 0f 11 05", real.rp_mx)
fput(real.rp_ay, P.ay); fput(real.rp_mx + 4, P.ay)
side(P.az, real.rp_az, "rp_G_as" .. c); a:rip("8b 05", real.rp_az); a:rip("89 05", real.rp_mx + 8)
end
pick(P.pan and 0.08 or 0.0, P.h, P.lmin, P.lmax, P.near)
a:mark("rp_G_n" .. c)
end
a:j("e9", "rp_bad")
a:mark("rp_B")
a:rip("f3 0f 10 25", real.rp_ax); a:rip("f3 0f 10 2d", real.rp_az)
a:rip("83 3d", real.rp_fk, "\0"); a:j("0f 84", "rp_bs")
a:rip("f3 0f 10 25", real.rp_sx); a:rip("f3 0f 10 2d", real.rp_sz)
a:mark("rp_bs")
a:rip("f3 0f 10 05", real.rp_gx); fl(1, 52.5); a:emit("f3 0f 59 c1 f3 0f 5c c4")
a:emit("0f 57 c9 f3 0f 5c cd")
a:emit("0f 28 d0 f3 0f 59 d2 0f 28 d9 f3 0f 59 db f3 0f 58 d3 f3 0f 51 d2")
fl(3, 1.0); a:emit("f3 0f 5f d3")
fl(3, 30.0); a:emit("f3 0f 5e da f3 0f 59 c3 f3 0f 59 cb")
a:emit("f3 0f 5c e0 f3 0f 5c e9")
fl(0, -32.5); a:emit("f3 0f 5f e0"); fl(0, 32.5); a:emit("f3 0f 5d e0")
fl(0, -33.0); a:emit("f3 0f 5f e8"); fl(0, 33.0); a:emit("f3 0f 5d e8")
a:rip("f3 0f 11 25", real.rp_ex); a:rip("f3 0f 11 2d", real.rp_ez)
fput(real.rp_ey, 9.0)
pick(0.08, 14.0, 0.03, 0.6, 0.9)
a:mark("rp_C")
a:rip("f3 0f 10 05", real.rp_gx); a:rip("f3 0f 59 05", real.rp_cx); a:rip("f3 0f 11 05", real.rp_ex)
fput(real.rp_ey, 13.0)
a:rip("83 3d", real.rp_cy, "\0"); a:j("0f 84", "rp_cy_no")
a:rip("8b 05", real.rp_cy); a:rip("89 05", real.rp_ey)
a:mark("rp_cy_no")
a:rip("f3 0f 10 05", real.rp_az); fl(1, 0.35); a:emit("f3 0f 59 c1")
fl(1, -8.0); a:emit("f3 0f 5f c1"); fl(1, 8.0); a:emit("f3 0f 5d c1")
a:rip("f3 0f 11 05", real.rp_ez)
fput(real.rp_k, 0.08); a:rip("8b 05", real.rp_ch); a:rip("89 05", real.rp_h)
fput(real.rp_lmin, 0.05); fput(real.rp_lmax, 0.6); a:rip("8b 05", real.rp_cn); a:rip("89 05", real.rp_near)
a:j("e9", "rp_apply")
for _, d in ipairs({ { "rp_D", 36.8 }, { "rp_DR", -36.8 } }) do
a:mark(d[1])
a:rip("83 3d", real.rp_dfix, "\0"); a:j("0f 84", d[1] .. "_sub")
a:rip("f3 0f 10 05", real.rp_dx); a:j("e9", d[1] .. "_x")
a:mark(d[1] .. "_sub")
a:rip("f3 0f 10 0d", real.rp_gx); fl(2, 8.0); a:emit("f3 0f 59 ca")
a:rip("f3 0f 10 05", real.rp_ax); a:emit("f3 0f 5c c1")
fl(1, -50.0); a:emit("f3 0f 5f c1"); fl(1, 50.0); a:emit("f3 0f 5d c1")
a:mark(d[1] .. "_x")
a:rip("f3 0f 11 05", real.rp_ex)
fput(real.rp_ey, 1.3); fput(real.rp_ez, d[2])
a:rip("8b 05", real.rp_dh); a:rip("89 05", real.rp_h)
a:mark(d[1] .. "_tail")
fput(real.rp_k, 0.15); fput(real.rp_lmin, 0.05); fput(real.rp_lmax, 0.32); fput(real.rp_near, 0.9)
a:j("e9", "rp_apply")
end
a:mark("rp_J")
a:rip("f3 0f 10 05", real.rp_gx); fl(1, 36.0); a:emit("f3 0f 59 c1"); a:rip("f3 0f 11 05", real.rp_ex)
fput(real.rp_ey, 14.0); fput(real.rp_ez, 40.0)
pick(0.08, 22.0, 0.03, 0.6, 5.0)
a:mark("rp_K")
a:rip("f3 0f 10 05", real.rp_ax); fl(1, 0.5); a:emit("f3 0f 59 c1")
fl(1, -25.0); a:emit("f3 0f 5f c1"); fl(1, 25.0); a:emit("f3 0f 5d c1")
a:rip("f3 0f 11 05", real.rp_ex)
fput(real.rp_ey, 26.0); fput(real.rp_ez, 50.0)
pick(0.06, 34.0, 0.03, 0.9, 14.0)
a:mark("rp_L")
a:rip("f3 0f 10 05", real.rp_ax); fl(1, 0.3); a:emit("f3 0f 59 c1")
fl(1, -15.0); a:emit("f3 0f 5f c1"); fl(1, 15.0); a:emit("f3 0f 5d c1")
a:rip("f3 0f 11 05", real.rp_ex)
fput(real.rp_ey, 16.0); fput(real.rp_ez, 50.0)
pick(0.10, 8.0, 0.05, 0.30, 12.0)
a:mark("rp_same")
a:rip("8b 05", real.tk_frames); a:rip("89 05", real.rp_gap)
a:rip("83 3d", real.rp_ang, "\0"); a:j("0f 84", "rp_ret")
a:rip("83 3d", real.rp_pend, "\0"); a:j("0f 84", "rp_go")
a:rip("44 8b 05", real.rp_ang); a:j("e9", "rp_restart")
a:mark("rp_go")
a:emit("52"); a:rip("ff 15", real.clock); a:emit("5a")
a:u32(real.rp_f, 0x3f800000)
a:rip("83 3d", real.clock_valid, "\x01"); a:j("0f 85", "rp_f1")
a:rip("f2 0f 10 05", real.precise_now); a:emit("66 0f 28 c8")
a:rip("f2 0f 5c 05", real.rp_tl); a:rip("f2 0f 11 0d", real.rp_tl); a:emit("f2 0f 5a c0")
a:rip("8b 05", real.rp_pass); a:emit("83 f8 02 76 05 b8 02 00 00 00 c1 e0 04")
a:rip("48 8d 0d", real.rp_st); a:emit("48 01 c1 ff 01")
fl(1, 100.0); a:emit("0f 2f c1"); a:j("0f 87", "rp_f1")
fl(1, 0.0); a:emit("0f 2f c1"); a:j("0f 82", "rp_f1")
a:emit("f3 0f 10 49 04 f3 0f 58 c8 f3 0f 11 49 04")
fl(1, 2.0); a:emit("0f 2f c1 73 03 ff 41 08")
fl(1, 25.0); a:emit("0f 2f c1 76 03 ff 41 0c")
fl(1, 0.06); a:emit("f3 0f 59 c1"); fl(1, 3.0); a:emit("f3 0f 5d c1")
a:rip("f3 0f 10 0d", real.rp_fs); a:emit("f3 0f 5c c1"); fl(2, 0.1); a:emit("f3 0f 59 c2 f3 0f 58 c1")
a:rip("f3 0f 11 05", real.rp_fs)
a:rip("f3 0f 11 05", real.rp_f)
a:mark("rp_f1")
target()
a:rip("f3 0f 10 05", real.rp_tx); a:rip("f3 0f 5c 05", real.rp_ptx); a:emit("f3 0f 59 c0")
a:rip("f3 0f 10 0d", real.rp_tz); a:rip("f3 0f 5c 0d", real.rp_ptz); a:emit("f3 0f 59 c9 f3 0f 58 c1")
fl(1, 9.0); a:emit("0f 2f c1"); a:j("0f 82", "rp_nj")
a:rip("8b 05", real.rp_pass); a:emit("83 f8 02 76 05 b8 02 00 00 00")
a:rip("48 8d 0d", real.rp_jmp); a:emit("ff 04 81")
a:rip("83 3d", real.rp_hold, "\0"); a:j("0f 85", "rp_nj")
a:rip("8b 05", real.rp_ptx); a:rip("89 05", real.rp_hx); a:rip("8b 05", real.rp_ptz); a:rip("89 05", real.rp_hz)
a:u32(real.rp_hold, SP2.RP_HOLD_N)
a:mark("rp_nj")
a:rip("8b 05", real.rp_tx); a:rip("89 05", real.rp_ptx); a:rip("8b 05", real.rp_tz); a:rip("89 05", real.rp_ptz)
a:rip("83 3d", real.rp_hold, "\0"); a:j("0f 84", "rp_hd")
a:rip("f3 0f 10 05", real.rp_tx); a:rip("f3 0f 5c 05", real.rp_hx); a:emit("f3 0f 59 c0")
a:rip("f3 0f 10 0d", real.rp_tz); a:rip("f3 0f 5c 0d", real.rp_hz); a:emit("f3 0f 59 c9 f3 0f 58 c1")
fl(1, 9.0); a:emit("0f 2f c1"); a:j("0f 82", "rp_hoff")
a:rip("ff 0d", real.rp_hold); a:j("0f 84", "rp_hnew")
a:rip("8b 05", real.rp_hx); a:rip("89 05", real.rp_tx); a:rip("8b 05", real.rp_hz); a:rip("89 05", real.rp_tz)
a:j("e9", "rp_hd")
a:mark("rp_hnew")
a:rip("83 3d", real.rp_rxon, "\0"); a:j("0f 84", "rp_rxj_n")
a:rip("83 3d", real.rp_rxh, "\0"); a:j("0f 84", "rp_rxj_n")
a:u32(real.rp_rxon, 0)
a:rip("8b 05", real.rp_rxw); a:rip("89 05", real.rp_h); a:rip("8b 05", real.rp_rxwl); a:rip("89 05", real.rp_lmin)
a:mark("rp_rxj_n")
a:rip("8b 05", real.rp_tx); a:rip("89 05", real.rp_mx); a:rip("8b 05", real.rp_tz); a:rip("89 05", real.rp_mx + 8)
a:u32(real.rp_tvx, 0); a:u32(real.rp_tvz, 0)
a:j("e9", "rp_hd")
a:mark("rp_hoff")
a:u32(real.rp_hold, 0)
a:mark("rp_hd")
a:rip("83 3d", real.rp_gw, "\0"); a:j("0f 84", "rp_gw_no")
a:rip("8b 05", real.rp_pass); a:emit("ff c0"); a:rip("3b 05", real.rp_gwp); a:j("0f 85", "rp_gw_off")
a:rip("ff 05", real.rp_gwc); a:rip("83 3d", real.rp_gwc, string.char(SP2.RP_GOAL_WAIT_N)); a:j("0f 82", "rp_gw_no")
for _, c in ipairs(SP2.RP_GOALCAM_IDS) do
local P = SP2.RP_GOALCAM[c]
a:rip("83 3d", real.rp_gw, string.char(c)); a:j("0f 85", "rp_gw_n" .. c)
if P.pan then
a:rip("f3 0f 10 05", real.rp_tx); a:rip("f3 0f 59 05", real.rp_gx); fl(1, 52.5 - P.zone + SP2.RP_GOAL_CUT_IN); a:emit("0f 2f c1")
a:j("0f 82", "rp_gw_no")
a:j("e9", "rp_gw_go")
elseif P.dyn then
for _, f in ipairs({ { real.rp_sex, real.rp_gex }, { real.rp_sez, real.rp_gez }, { real.rp_sax, real.rp_gax }, { real.rp_saz, real.rp_gaz } }) do
a:rip("8b 05", f[1]); a:rip("89 05", f[2])
end
else
a:rip("f3 0f 10 05", real.rp_gx); fl(1, P.ex); a:emit("f3 0f 59 c1"); a:rip("f3 0f 11 05", real.rp_gex)
side(P.ez, real.rp_gez, "rp_gw_es" .. c, real.rp_tz)
a:rip("f3 0f 10 05", real.rp_gx); fl(1, P.ax); a:emit("f3 0f 59 c1"); a:rip("f3 0f 11 05", real.rp_gax)
side(P.az, real.rp_gaz, "rp_gw_as" .. c, real.rp_tz)
end
a:j("e9", "rp_gw_geo")
a:mark("rp_gw_n" .. c)
end
a:j("e9", "rp_gw_off")
a:mark("rp_gw_geo")
a:rip("f3 0f 10 05", real.rp_tx); a:rip("f3 0f 5c 05", real.rp_gex); a:emit("f3 0f 59 c0")
a:rip("f3 0f 10 0d", real.rp_tz); a:rip("f3 0f 5c 0d", real.rp_gez); a:emit("f3 0f 59 c9 f3 0f 58 c1")
fl(1, (SP2.RP_GOAL_CUT_M - SP2.RP_GOAL_CUT_IN) ^ 2); a:emit("0f 2f c1"); a:j("0f 87", "rp_gw_no")
fl(1, SP2.RP_GOAL_CUT_MIN ^ 2); a:emit("0f 2f c1"); a:j("0f 82", "rp_gw_no")
framed("rp_gw_no", "rp_gww", { ang = real.rp_gw, ex = real.rp_gex, ez = real.rp_gez, ax = real.rp_gax, az = real.rp_gaz }, SP2.RP_GOAL_CUT_KF)
a:mark("rp_gw_go")
a:rip("8b 05", real.rp_gw); a:rip("89 05", real.rp_ang); a:u32(real.rp_gw, 0); a:u32(real.rp_pend, 1); a:rip("ff 05", real.rp_gwn)
a:j("e9", "rp_G_no")
a:mark("rp_gw_off")
a:u32(real.rp_gw, 0)
a:mark("rp_gw_no")
a:rip("83 3d", real.rp_blk, "\0"); a:j("0f 84", "rp_blk_n")
a:emit("50"); a:rip("8b 05", real.rp_blk); a:rip("3b 05", real.rp_n); a:j("0f 85", "rp_blk_p")
a:rip("8b 05", real.rp_ang); a:rip("3b 05", real.rp_fb); a:j("0f 84", "rp_blk_p")
a:emit("58"); a:j("e9", "rp_blk_go")
a:mark("rp_blk_p")
a:emit("58"); a:j("e9", "rp_blk_n")
a:mark("rp_blk_go")
a:u32(real.rp_blk, 0); a:j("e9", "rp_lv_back")
a:mark("rp_blk_n")
a:rip("83 3d", real.rp_ang, "\x11"); a:j("0f 82", "rp_G_no")
a:rip("83 3d", real.rp_ang, string.char(SP2.RP_GOALCAM_LOCKED_MAX)); a:j("0f 86", "rp_G_same")
a:mark("rp_G_no")
local F, q = SP2.RP_FOLLOW, 0
local function per_pass(reg, key)
q = q + 1
fl(reg, F[1][key]); a:rip("83 3d", real.rp_pass, "\0"); a:j("0f 84", "rp_q" .. q); fl(reg, F[2][key])
a:mark("rp_q" .. q)
end
per_pass(1, "k"); a:rip("f3 0f 59 0d", real.rp_f); fl(2, 0.6); a:emit("f3 0f 5d ca")
per_pass(4, "kv"); a:rip("f3 0f 59 25", real.rp_f); fl(5, 0.5); a:emit("f3 0f 5d e5")
fl(5, 1.0); a:emit("f3 0f 5c ec 0f 28 e5")
per_pass(5, "kv60")
for j, i in ipairs({ 0, 8 }) do
a:emit("0f 57 db")
a:rip("f3 0f 10 05", real.rp_tx + i); a:emit("0f 2e c0"); a:j("0f 8a", "rp_e" .. i)
a:rip("f3 0f 5c 05", real.rp_mx + i); a:emit("f3 0f 59 c1 0f 28 d8")
a:rip("f3 0f 58 05", real.rp_mx + i); a:rip("f3 0f 11 05", real.rp_mx + i)
a:mark("rp_e" .. i)
local tv = j == 1 and real.rp_tvx or real.rp_tvz
a:rip("f3 0f 10 05", tv); a:emit("f3 0f 59 c4 f3 0f 59 dd f3 0f 58 c3"); a:rip("f3 0f 11 05", tv)
end
a:rip("8b 05", real.rp_ty); a:rip("89 05", real.rp_ay); a:rip("89 05", real.rp_mx + 4)
local SS = { mov = "10", add = "58", mul = "59", sub = "5c", min = "5d", div = "5e", max = "5f", sqrt = "51" }
local function rr(op, d, r) a:emit(string.format("f3 0f %s %02x", SS[op], 0xc0 + d * 8 + r)) end
local function rm(op, d, field) a:rip(string.format("f3 0f %s %02x", SS[op], 0x05 + d * 8), field) end
local function st(field, r) a:rip(string.format("f3 0f 11 %02x", 0x05 + r * 8), field) end
local function cp(d, r) a:emit(string.format("0f 28 %02x", 0xc0 + d * 8 + r)) end
local function abs_(r) a:emit(string.format("66 0f 7e %02x 25 ff ff ff 7f 66 0f 6e %02x", 0xc0 + r * 8, 0xc0 + r * 8)) end
local function shares()
cp(2, 0); rm("mul", 2, real.rp_ux); cp(4, 1); rm("mul", 4, real.rp_uz); rr("add", 2, 4)
cp(3, 1); rm("mul", 3, real.rp_ux); cp(4, 0); rm("mul", 4, real.rp_uz); rr("sub", 3, 4)
abs_(2); abs_(3); fl(4, 1e-6); rr("max", 2, 4); rr("max", 3, 4)
end
rm("mov", 0, real.rp_ax); rm("sub", 0, real.rp_ex); rm("mov", 1, real.rp_az); rm("sub", 1, real.rp_ez)
cp(2, 0); rr("mul", 2, 2); cp(3, 1); rr("mul", 3, 3); rr("add", 2, 3); rr("sqrt", 2, 2)
fl(3, 1.0); rr("max", 2, 3); rr("div", 0, 2); rr("div", 1, 2)
st(real.rp_ux, 0); st(real.rp_uz, 1)
rm("mov", 2, real.rp_mx); rm("sub", 2, real.rp_ax); rm("mov", 3, real.rp_mx + 8); rm("sub", 3, real.rp_az)
st(real.rp_gdx, 2); st(real.rp_gdz, 3)
cp(4, 2); rr("mul", 4, 0); cp(5, 3); rr("mul", 5, 1); rr("add", 4, 5); st(real.rp_er, 4)
cp(5, 3); rr("mul", 5, 0); rr("mul", 1, 2); rr("sub", 5, 1); abs_(5); st(real.rp_e, 5)
rr("mul", 2, 2); rr("mul", 3, 3); rr("add", 2, 3); rr("sqrt", 2, 2); st(real.rp_L, 2)
rm("mov", 3, real.rp_ax); rm("sub", 3, real.rp_ex); rr("mul", 3, 3)
rm("mov", 4, real.rp_ay); rm("sub", 4, real.rp_ey); rr("mul", 4, 4); rr("add", 3, 4)
rm("mov", 4, real.rp_az); rm("sub", 4, real.rp_ez); rr("mul", 4, 4); rr("add", 3, 4)
rr("sqrt", 3, 3); fl(4, 3.0); rr("max", 3, 4); st(real.rp_D, 3)
rm("mov", 0, real.rp_ey); rm("sub", 0, real.rp_ay); abs_(0); fl(1, 0.1); rr("max", 0, 1)
cp(1, 3); rr("mul", 1, 1); rr("div", 1, 0)
per_pass(2, "at"); rr("mul", 2, 1); st(real.rp_ar, 2)
per_pass(2, "wt"); rr("mul", 2, 1); st(real.rp_wr, 2)
per_pass(2, "a"); rr("mul", 2, 3); st(real.rp_amax, 2)
per_pass(2, "w"); rr("mul", 2, 3)
rm("mov", 4, real.rp_h); fl(5, SP2.RP_PAN_W * 16 / 9); rr("mul", 4, 5); rr("min", 2, 4)
st(real.rp_vmax, 2)
rm("mov", 0, real.rp_e); fl(2, 1e-4); rr("max", 0, 2)
rm("mov", 1, real.rp_er); abs_(1); rr("max", 1, 2)
rm("mov", 2, real.rp_amax); rr("div", 2, 0); rm("mov", 3, real.rp_ar); rr("div", 3, 1); rr("min", 2, 3)
per_pass(3, "g"); rr("div", 3, 0); per_pass(4, "gr"); rr("div", 4, 1); rr("min", 3, 4)
rm("mov", 4, real.rp_L); rr("mul", 3, 4); rr("mul", 3, 4)
rr("mul", 2, 4); fl(5, 1.62); rr("mul", 2, 5); rr("mul", 2, 4); rr("sqrt", 2, 2)
rr("min", 3, 2)
fl(5, 0.001); a:emit("0f 2f e5"); a:j("0f 87", "rp_vd")
a:emit("0f 57 db"); a:j("e9", "rp_vd2")
a:mark("rp_vd")
rr("div", 3, 4)
a:mark("rp_vd2")
rm("mov", 0, real.rp_gdx); rr("mul", 0, 3); rm("add", 0, real.rp_tvx)
rm("mov", 1, real.rp_gdz); rr("mul", 1, 3); rm("add", 1, real.rp_tvz)
shares()
rm("mov", 4, real.rp_wr); rr("div", 4, 2); rm("mov", 5, real.rp_vmax); rr("div", 5, 3); rr("min", 4, 5)
fl(5, 1.0); rr("min", 4, 5); rr("mul", 0, 4); rr("mul", 1, 4)
rm("sub", 0, real.rp_vx); rm("sub", 1, real.rp_vz)
shares()
rm("mov", 4, real.rp_ar); rr("div", 4, 2); rm("mov", 5, real.rp_amax); rr("div", 5, 3); rr("min", 4, 5)
fl(5, 1.0 / 60.0); rm("mul", 5, real.rp_f); rr("mul", 4, 5)
fl(5, 1.0); rr("min", 4, 5); rr("mul", 0, 4); rr("mul", 1, 4)
rm("add", 0, real.rp_vx); st(real.rp_vx, 0); rm("add", 1, real.rp_vz); st(real.rp_vz, 1)
fl(5, 1.0 / 60.0); rm("mul", 5, real.rp_f); rr("mul", 0, 5); rr("mul", 1, 5)
rm("add", 0, real.rp_ax); st(real.rp_ax, 0); rm("add", 1, real.rp_az); st(real.rp_az, 1)
a:rip("f3 0f 10 05", real.rp_ey); fl(1, 3.0); a:emit("0f 2f c1"); a:j("0f 83", "rp_lv_ok")
for _, c in ipairs(SP2.RP_GOALCAM_IDS) do
if SP2.RP_GOALCAM[c].pan then a:rip("83 3d", real.rp_ang, string.char(c)); a:j("0f 84", "rp_lv_ok") end
end
a:rip("f3 0f 10 05", real.rp_D); fl(1, SP2.RP_ESCAPE); a:emit("f3 0f 59 c1")
a:rip("f3 0f 10 0d", real.rp_e); a:emit("0f 2f c8"); a:j("0f 87", "rp_lv_back")
tdist2(); fl(1, SP2.RP_LEAVE_M * SP2.RP_LEAVE_M); a:emit("0f 2f c1"); a:j("0f 87", "rp_lv_back")
graze(SP2.RP_GRAZE_OUT, "rp_lv_back", "rp_go")
a:j("e9", "rp_lv_ok")
a:mark("rp_G_same")
a:rip("83 3d", real.rp_ghold, "\0"); a:j("0f 85", "rp_lv_ok")
framed("rp_lv_back", "rp_gs")
a:j("e9", "rp_lv_ok")
a:mark("rp_lv_back")
a:rip("8b 05", real.rp_fb); a:emit("85 c0"); a:j("0f 84", "rp_lv_game")
a:rip("83 3d", real.rp_ang, "\x0f"); a:j("0f 85", "rp_lv_fb"); a:rip("8b 05", real.rp_rxf)
a:emit("85 c0"); a:j("0f 85", "rp_lv_fb"); a:emit("b8 07 00 00 00")
a:mark("rp_lv_fb")
a:rip("89 05", real.rp_ang); a:u32(real.rp_pend, 1); a:rip("ff 05", real.rp_fbn); a:j("e9", "rp_lv_ok")
a:mark("rp_lv_game")
a:u32(real.rp_pend, 1); a:u32(real.rp_back, 1); a:u32(real.rp_okn, 0)
a:rip("48 8b 05", real.cf_snap); a:emit("48 85 c0"); a:j("0f 84", "rp_ret")
a:emit("c6 00 01"); a:j("e9", "rp_ret")
a:mark("rp_lv_ok")
a:mark("rp_apply")
a:rip("83 3d", real.rp_rxon, "\0"); a:j("0f 84", "rp_rx_n")
a:rip("83 3d", real.rp_rxh, "\0"); a:j("0f 84", "rp_rx_n")
a:rip("f3 0f 10 05", real.rp_ey); fl(1, 3.0); a:emit("0f 2f c1")
a:rip("f3 0f 10 0d", real.rp_rxh); a:j("0f 82", "rp_rx_lo")
a:rip("f3 0f 10 0d", real.rp_rxhh)
a:mark("rp_rx_lo")
a:rip("f3 0f 11 0d", real.rp_h)
a:rip("f3 0f 10 0d", real.rp_rxl); a:rip("f3 0f 11 0d", real.rp_lmin)
a:mark("rp_rx_n")
a:rip("83 3d", real.rp_first, "\0"); a:j("0f 84", "rp_pn_ok")
a:rip("f3 0f 10 05", real.rp_ey); fl(1, 3.0); a:emit("0f 2f c1"); a:j("0f 83", "rp_pn_ok")
a:rip("83 3d", real.rp_ang, "\x11"); a:j("0f 82", "rp_gfb")
a:rip("83 3d", real.rp_ang, string.char(SP2.RP_GOALCAM_MAX)); a:j("0f 87", "rp_gfb")
for _, c in ipairs(SP2.RP_GOALCAM_IDS) do
local P = SP2.RP_GOALCAM[c]
if P.pan then
a:rip("83 3d", real.rp_ang, string.char(c)); a:j("0f 85", "rp_gfp" .. c)
a:rip("f3 0f 10 05", real.rp_tx); a:rip("f3 0f 59 05", real.rp_gx); fl(1, 52.5 - P.zone); a:emit("0f 2f c1")
a:j("0f 82", "rp_pn_wait")
a:j("e9", "rp_gfc")
a:mark("rp_gfp" .. c)
end
end
tdist2(); fl(1, SP2.RP_GOAL_CUT_M * SP2.RP_GOAL_CUT_M); a:emit("0f 2f c1"); a:j("0f 87", "rp_pn_wait")
framed("rp_pn_wait", "rp_gf")
a:j("e9", "rp_gfc")
a:mark("rp_gfb")
tdist2(); fl(1, SP2.RP_NEAR_M * SP2.RP_NEAR_M); a:emit("0f 2f c1"); a:j("0f 87", "rp_pn_wait")
graze(SP2.RP_GRAZE_IN, "rp_pn_wait", "rp_gi")
a:mark("rp_gfc")
a:rip("83 3d", real.rp_back, "\0"); a:j("0f 84", "rp_pn_ok")
a:rip("ff 05", real.rp_okn); a:rip("83 3d", real.rp_okn, string.char(SP2.RP_BACK_N)); a:j("0f 83", "rp_pn_ok")
a:u32(real.rp_pend, 1); a:j("e9", "rp_ret")
a:mark("rp_pn_wait")
a:rip("83 3d", real.rp_back, "\0"); a:j("0f 85", "rp_pn_game")
a:rip("8b 05", real.rp_fb); a:emit("85 c0"); a:j("0f 84", "rp_pn_game")
a:rip("83 3d", real.rp_ang, "\x0f"); a:j("0f 85", "rp_pn_fb"); a:rip("8b 05", real.rp_rxf)
a:emit("85 c0"); a:j("0f 85", "rp_pn_fb"); a:emit("b8 07 00 00 00")
a:mark("rp_pn_fb")
a:rip("3b 05", real.rp_ang); a:j("0f 84", "rp_pn_game")
a:rip("83 3d", real.rp_ang, "\x11"); a:j("0f 82", "rp_pw_ng")
a:rip("83 3d", real.rp_ang, string.char(SP2.RP_GOALCAM_MAX)); a:j("0f 87", "rp_pw_ng")
a:emit("50"); a:rip("8b 05", real.rp_pass); a:emit("ff c0"); a:rip("3b 05", real.rp_gwp); a:j("0f 84", "rp_pw_ng0")
a:rip("89 05", real.rp_gwp); a:rip("8b 05", real.rp_ang); a:rip("89 05", real.rp_gw); a:u32(real.rp_gwc, 0)
a:mark("rp_pw_ng0")
a:emit("58")
a:mark("rp_pw_ng")
a:rip("89 05", real.rp_ang); a:rip("ff 05", real.rp_fbn); a:u32(real.rp_pend, 0)
a:emit("44 8b c0"); a:j("e9", "rp_restart")
a:mark("rp_pn_game")
a:u32(real.rp_okn, 0); a:u32(real.rp_pend, 1); a:j("e9", "rp_ret")
a:mark("rp_pn_ok")
a:rip("f3 0f 10 05", real.rp_ay); fl(1, 0.8); a:emit("f3 0f 5f c1"); fl(1, 4.0); a:emit("f3 0f 5d c1")
a:rip("f3 0f 11 05", real.rp_ay)
a:rip("f3 0f 10 05", real.rp_mx + 4); fl(1, 0.8); a:emit("f3 0f 5f c1"); fl(1, 4.0); a:emit("f3 0f 5d c1")
a:rip("f3 0f 11 05", real.rp_mx + 4)
for i = 0, 8, 4 do a:rip("8b 05", real.rp_ax + i); a:emit(string.format("89 42 %02x", i)) end
for i = 0, 8, 4 do a:rip("8b 05", real.rp_ex + i); a:emit(string.format("89 42 %02x", 0x0c + i)) end
a:rip("f3 0f 10 05", real.rp_ey); fl(1, 8.0); a:emit("0f 2f c1"); a:j("0f 82", "rp_ld_ok")
fl(1, SP2.RP_KEEP_OUT); a:emit("f3 0f 59 c1")
a:rip("f3 0f 10 15", real.rp_ex); a:emit("f3 0f 10 1a")
fl(1, 45.0); a:emit("0f 2f d1"); a:j("0f 83", "rp_ld_pos")
fl(1, -45.0); a:emit("0f 2f d1"); a:j("0f 8a", "rp_ld_ok"); a:j("0f 87", "rp_ld_ok")
a:emit("f3 0f 58 d0 f3 0f 5f da"); a:j("e9", "rp_ld_set")
a:mark("rp_ld_pos")
a:emit("f3 0f 5c d0 f3 0f 5d da")
a:mark("rp_ld_set")
a:emit("f3 0f 11 1a")
a:mark("rp_ld_ok")
a:emit("c7 42 18 00 00 00 00 c7 42 1c 00 00 80 3f c7 42 20 00 00 00 00")
a:rip("f3 0f 10 05", real.rp_ax); a:rip("f3 0f 5c 05", real.rp_ex); a:emit("f3 0f 59 c0")
a:rip("f3 0f 10 0d", real.rp_ay); a:rip("f3 0f 5c 0d", real.rp_ey); a:emit("f3 0f 59 c9 f3 0f 58 c1")
a:rip("f3 0f 10 0d", real.rp_az); a:rip("f3 0f 5c 0d", real.rp_ez); a:emit("f3 0f 59 c9 f3 0f 58 c1")
a:emit("f3 0f 51 c0"); fl(1, 0.5); a:emit("f3 0f 5f c1")
a:rip("f3 0f 10 0d", real.rp_e); fl(2, SP2.RP_WIDEN); a:emit("f3 0f 59 ca"); a:rip("f3 0f 5f 0d", real.rp_h)
a:emit("f3 0f 5e c8")
a:rip("f3 0f 5f 0d", real.rp_lmin); a:rip("f3 0f 5d 0d", real.rp_lmax)
a:rip("83 3d", real.rp_first, "\0"); a:j("0f 84", "rp_lez")
a:rip("f3 0f 11 0d", real.rp_lmid); a:j("e9", "rp_lset")
a:mark("rp_lez")
fl(2, 0.08)
a:rip("83 3d", real.rp_pass, "\0"); a:j("0f 84", "rp_lk0"); fl(2, 0.035); a:mark("rp_lk0")
a:rip("f3 0f 59 15", real.rp_f)
fl(3, 0.5); a:emit("f3 0f 5d d3")
a:rip("f3 0f 5c 0d", real.rp_lmid); a:emit("f3 0f 59 ca"); a:rip("f3 0f 58 0d", real.rp_lmid)
a:rip("f3 0f 11 0d", real.rp_lmid)
a:rip("f3 0f 5c 0d", real.rp_lcur); a:emit("f3 0f 59 ca")
per_pass(3, "zr"); a:rip("f3 0f 59 1d", real.rp_f); a:rip("f3 0f 59 1d", real.rp_lcur)
a:emit("0f 57 e4 f3 0f 5c e3 f3 0f 5d cb f3 0f 5f cc")
a:rip("f3 0f 58 0d", real.rp_lcur)
a:mark("rp_lset")
a:rip("f3 0f 11 0d", real.rp_lcur)
a:emit("f3 0f 11 4a 30")
a:rip("8b 05", real.rp_near); a:emit("89 42 34")
a:rip("8b 05", real.nr_far); a:emit("85 c0"); a:j("0f 84", "rp_far")
a:emit("89 42 38")
a:mark("rp_far")
a:emit("8b 42 24 0b 42 28 0b 42 2c"); a:j("0f 84", "rp_foc")
for i = 0, 8, 4 do a:rip("8b 05", real.rp_ax + i); a:emit(string.format("89 42 %02x", 0x24 + i)) end
a:mark("rp_foc")
a:rip("83 3d", real.rp_first, "\0"); a:j("0f 84", "rp_ret")
a:u32(real.rp_first, 0)
a:rip("48 8b 05", real.cf_snap); a:emit("48 85 c0"); a:j("0f 84", "rp_ret")
a:emit("c6 00 01"); a:j("e9", "rp_ret")
a:mark("rp_P")
a:rip("4c 8d 0d", real.rp_pp)
a:rip("83 3d", real.rp_pass, "\0"); a:j("0f 84", "rp_P0")
a:emit("49 83 c1 30")
a:mark("rp_P0")
a:rip("f3 0f 10 05", real.rp_gx); a:emit("f3 41 0f 59 01 f3 41 0f 58 41 28"); a:rip("f3 0f 11 05", real.rp_ex)
a:emit("41 8b 41 04"); a:rip("89 05", real.rp_ey)
a:rip("f3 0f 10 05", real.rp_az); a:emit("f3 41 0f 59 41 08 f3 41 0f 58 41 2c f3 41 0f 5f 41 0c f3 41 0f 5d 41 10")
a:rip("f3 0f 11 05", real.rp_ez)
for _, f in ipairs({ { 0x14, real.rp_k }, { 0x18, real.rp_h }, { 0x1c, real.rp_lmin }, { 0x20, real.rp_lmax },
{ 0x24, real.rp_near } }) do
a:emit(string.format("41 8b 41 %02x", f[1])); a:rip("89 05", f[2])
end
a:j("e9", "rp_apply")
a:mark("rp_R")
a:rip("f3 0f 10 0d", real.rp_gx); fl(2, 6.0); a:emit("f3 0f 59 ca")
a:rip("f3 0f 10 05", real.rp_ax); a:emit("f3 0f 5c c1")
fl(1, -50.0); a:emit("f3 0f 5f c1"); fl(1, 50.0); a:emit("f3 0f 5d c1")
a:rip("f3 0f 11 05", real.rp_ex)
fput(real.rp_ey, 1.4)
fl(0, 36.8); a:rip("f3 0f 10 0d", real.rp_az); fl(2, -4.0); a:emit("0f 2f ca"); a:j("0f 83", "rp_R_near")
fl(0, -36.8)
a:mark("rp_R_near")
a:rip("f3 0f 11 05", real.rp_ez)
a:j("e9", "rp_D_tail")
a:mark("rp_bad")
a:u32(real.rp_ang, 0)
a:mark("rp_ret")
a:emit("c3")
return a:finish()
end
function SP2.build_csn(base)
local a = broadcast_assembler(base, real.csn_code)
local B0, shorts = 0x4100, {}
local function m(op, reg, field, tail)
local d = field - B0
assert(d >= -128 and d <= 127, "the celebration scene's field out of reach")
a:emit(op); a:bytes(string.char(0x41 + reg * 8, d % 256) .. (tail or ""))
end
local function put(field, v) m("c7", 0, field, memory.pack("u32", v)) end
local function js(op, label) a:emit(op); shorts[#shorts + 1] = { pos = #a.code, label = label }; a:bytes("\0") end
local function fl(reg, value)
a:emit("b8"); a:bytes(memory.pack("f", value)); a:emit(string.format("66 0f 6e %02x", 0xc0 + reg * 8))
end
local function sgn(field, reg)
m("8b", 0, field); a:emit("25 00 00 00 80 0d 00 00 80 3f"); a:emit(string.format("66 0f 6e %02x", 0xc0 + reg * 8))
end
local function dist(eye, aim)
a:emit("0f 57 c0")
for i = 0, 8, 4 do m("f3 0f 10", 1, aim + i); m("f3 0f 5c", 1, eye + i); a:emit("f3 0f 59 c9 f3 0f 58 c1") end
a:emit("f3 0f 51 c0")
end
local function params()
for _, p in ipairs({ { 0x20, real.csn_k }, { 0x28, real.csn_lmax }, { 0x2c, real.csn_near } }) do
a:emit(string.format("41 8b 40 %02x", p[1])); m("89", 0, p[2])
end
end
local function fput(field, v) m("c7", 0, field, memory.pack("f", v)) end
local dgn = 0
local function dg(kind)
dgn = dgn + 1
local l = "csn_dg" .. dgn
a:rip("8b 05", real.csn_sn)
a:mark(l); a:emit("83 f8 03"); a:j("0f 82", l .. "_i"); a:emit("83 e8 03"); a:j("e9", l)
a:mark(l .. "_i")
a:emit("c1 e0 05"); a:rip("4c 8d 05", real.csn_dg); a:emit("49 01 c0")
a:emit("41 c7 00"); a:bytes(memory.pack("u32", kind))
for k, f in ipairs({ real.csn_hx, real.csn_hx + 8, real.csn_gx, real.csn_gx + 4, real.csn_gx + 8, real.csn_gh }) do
m("8b", 0, f); a:emit(string.format("41 89 40 %02x", k * 4))
end
a:rip("ff 05", real.csn_sn)
end
local function slot_obj(fail, rx, rz)
a:emit("4c 8b 1c f7 49 81 fb 00 00 01 00"); a:j("0f 82", fail)
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c3"); a:j("0f 87", fail)
a:emit("4d 39 13"); a:j("0f 85", fail)
a:emit(string.format("f3 41 0f 10 %02x 24 06 00 00 0f 2e %02x", 0x83 + rx * 8, 0xc0 + rx * 9)); a:j("0f 8a", fail)
a:emit(string.format("f3 41 0f 10 %02x 2c 06 00 00 0f 2e %02x", 0x83 + rz * 8, 0xc0 + rz * 9)); a:j("0f 8a", fail)
end
a:emit("51 52 41 50 41 51 41 52 41 53 56 57 48 81 ec 88 00 00 00")
for i = 0, 7 do a:emit(i == 0 and "f3 0f 7f 04 24" or string.format("f3 0f 7f %02x 24 %02x", 0x44 + i * 8, i * 16)) end
a:j("e8", "csn_body")
for i = 0, 7 do a:emit(i == 0 and "f3 0f 6f 04 24" or string.format("f3 0f 6f %02x 24 %02x", 0x44 + i * 8, i * 16)) end
a:emit("48 81 c4 88 00 00 00 5f 5e 41 5b 41 5a 41 59 41 58 5a 59 c3")
a:mark("csn_r0"); a:emit("c3")
a:mark("csn_body")
a:rip("83 3d", real.preset, "\x01"); js("75", "csn_r0")
a:rip("48 8d 0d", B0)
m("83", 7, real.csn_on, "\0"); js("74", "csn_r0")
m("8b", 0, real.csn_n); a:emit("ff c8 83 f8 03"); js("77", "csn_r0")
a:rip("48 8b 15", real.tk_G); a:emit("48 85 d2"); js("74", "csn_r0")
a:emit("48 8b 03 48 85 c0"); js("74", "csn_r0")
a:emit("48 8b 00"); a:rip("48 3b 05", real.tk_vts); js("75", "csn_r0")
a:rip("8b 05", real.tk_frames)
m("83", 7, real.csn_go, "\0"); js("74", "csn_cont")
a:emit("41 89 c0"); m("44 2b", 0, real.csn_t); a:emit("41 83 f8 1e"); js("76", "csn_cont")
put(real.csn_on, 0); a:emit("c3")
a:mark("csn_away")
put(real.csn_away, 1); put(real.csn_go, 1); a:emit("c3")
a:mark("csn_cont")
m("89", 0, real.csn_t)
for _, c in ipairs({ { 0x00, 55.0 }, { 0x04, 4.0 }, { 0x08, 36.5 }, { 0x0c, 10000.0 }, { 0x10, 10000.0 }, { 0x14, 10000.0 } }) do
a:emit(string.format("8b 42 %02x 25 ff ff ff 7f 3d", c[1])); a:bytes(memory.pack("f", c[2])); js("77", "csn_away")
end
a:emit("8b 42 30 85 c0"); js("7e", "csn_away")
a:emit("3d"); a:bytes(memory.pack("f", 3.2)); js("73", "csn_away")
a:emit("45 31 c9")
m("83", 7, real.csn_go, "\0"); a:j("0f 84", "csn_nocmp")
for _, c in ipairs({ { 0x0c, real.csn_gx, 4.0 }, { 0x00, real.csn_hx, 9.0 } }) do
a:emit("0f 57 c0")
for i = 0, 8, 4 do
a:emit(string.format("f3 0f 10 4a %02x", c[1] + i)); m("f3 0f 5c", 1, c[2] + i); a:emit("f3 0f 59 c9 f3 0f 58 c1")
end
fl(1, c[3]); a:emit("0f 2f c1"); js("76", "csn_nc" .. c[1]); a:emit("41 b9 01 00 00 00")
a:mark("csn_nc" .. c[1])
end
a:mark("csn_nocmp")
for i = 0, 8, 4 do
a:emit(string.format("8b 42 %02x", 0x0c + i)); m("89", 0, real.csn_gx + i)
a:emit(string.format("8b 42 %02x", i)); m("89", 0, real.csn_hx + i)
end
a:emit("0f 57 c0")
for i = 0, 8, 4 do a:emit(string.format("f3 0f 10 4a %02x f3 0f 5c 4a %02x f3 0f 59 c9 f3 0f 58 c1", 0x0c + i, i)) end
a:emit("f3 0f 51 c0 f3 0f 59 42 30"); m("f3 0f 11", 0, real.csn_gh)
a:rip("83 3d", real.csn_cl, "\2"); a:j("0f 84", "csn_tv0")
a:emit("f3 0f 10 42 04"); fl(1, 3.0); a:emit("0f 2f c1"); a:j("0f 83", "csn_tv1")
a:emit("f3 0f 10 42 10"); fl(1, 8.0); a:emit("0f 2f c1"); a:j("0f 83", "csn_tv1")
for _, c in ipairs({ { 0x0c, 52.8 }, { 0x14, 34.3 } }) do
a:emit(string.format("8b 42 %02x 25 ff ff ff 7f 3d", c[1])); a:bytes(memory.pack("f", c[2])); a:j("0f 83", "csn_tv1")
end
a:mark("csn_tvw")
m("f3 0f 10", 0, real.csn_gh); fl(1, SP2.CSN_WIDE_M); a:emit("0f 2f c1"); a:j("0f 87", "csn_tv1")
a:rip("83 3d", real.csn_cl, "\1"); a:j("0f 85", "csn_tv0")
for _, c in ipairs({ { 0x00, 49.5 }, { 0x08, 31.0 } }) do
a:emit(string.format("8b 42 %02x 25 ff ff ff 7f 3d", c[1])); a:bytes(memory.pack("f", c[2])); a:j("0f 83", "csn_tv1")
end
a:mark("csn_tv0")
a:emit("45 31 c0"); a:j("e9", "csn_tvd")
a:mark("csn_tv1")
a:emit("41 b8 01 00 00 00")
a:mark("csn_tvd")
m("83", 7, real.csn_go, "\0"); a:j("0f 84", "csn_tvf")
a:rip("83 3d", real.csn_own, "\0"); a:j("0f 84", "csn_tvo")
a:rip("83 3d", real.csn_lim, "\0"); a:j("0f 84", "csn_tvq")
a:u32(real.csn_lim, 0); a:j("e9", "csn_tvn")
a:mark("csn_tvq")
a:emit("45 85 c9"); a:j("0f 85", "csn_tvc")
m("83", 7, real.csn_away, "\0"); a:j("0f 84", "csn_r0")
a:mark("csn_tvc")
a:emit("45 85 c0"); a:j("0f 84", "csn_tvn")
put(real.csn_away, 0); a:emit("c3")
a:mark("csn_tvn")
a:u32(real.csn_own, 0); put(real.csn_away, 1); a:j("e9", "csn_tvz")
a:mark("csn_tvo")
a:emit("45 85 c0"); a:j("0f 84", "csn_tvz")
a:emit("45 85 c9"); a:j("0f 85", "csn_tvk")
m("83", 7, real.csn_away, "\0"); a:j("0f 84", "csn_tvz")
a:mark("csn_tvk")
put(real.csn_away, 0); a:u32(real.csn_own, 1); a:rip("ff 05", real.csn_own_n); dg(2); a:emit("c3")
a:mark("csn_tvf")
a:emit("45 85 c0"); a:j("0f 84", "csn_tvz")
m("83", 7, real.csn_blend, "\2"); a:j("0f 84", "csn_tvz")
put(real.csn_go, 1); put(real.csn_i, 0); put(real.csn_away, 0); put(real.csn_bl, 0)
a:u32(real.csn_own, 1); a:rip("ff 05", real.csn_own_n); dg(2); a:emit("c3")
a:mark("csn_tvz")
a:rip("83 3d", real.csn_lk, "\0"); a:j("0f 84", "csn_nop")
a:rip("48 8b 3d", real.players); a:emit("48 85 ff"); a:j("0f 84", "csn_nop")
a:rip("4c 8b 15", real.player_vtable); a:emit("4d 85 d2"); a:j("0f 84", "csn_nop")
a:rip("8b 05", real.csn_ps); a:emit("85 c0"); a:j("0f 84", "csn_pick")
a:emit("45 85 c9"); a:j("0f 85", "csn_pick")
m("83", 7, real.csn_go, "\0"); a:j("0f 84", "csn_pick")
a:emit("8d 70 ff"); slot_obj("csn_pick", 0, 1)
a:emit("f3 0f 5c 02 f3 0f 59 c0 f3 0f 5c 4a 08 f3 0f 59 c9 f3 0f 58 c1")
fl(1, 36.0); a:emit("0f 2f c1"); a:j("0f 86", "csn_have")
a:mark("csn_pick")
a:u32(real.csn_ps, 0); fl(5, 2.25); a:emit("31 f6")
a:mark("csn_scan")
slot_obj("csn_snext", 0, 1)
a:emit("f3 0f 5c 02 f3 0f 59 c0 f3 0f 5c 4a 08 f3 0f 59 c9 f3 0f 58 c1")
a:emit("0f 2f c5"); a:j("0f 83", "csn_snext")
a:emit("0f 28 e8 8d 46 01"); a:rip("89 05", real.csn_ps)
a:mark("csn_snext")
a:emit("ff c6 83 fe 16"); a:j("0f 82", "csn_scan")
a:rip("8b 05", real.csn_ps); a:emit("85 c0"); a:j("0f 84", "csn_nop")
a:emit("8d 70 ff"); slot_obj("csn_nop", 0, 1)
a:mark("csn_have")
a:emit("f3 41 0f 10 83 24 06 00 00 f3 41 0f 10 8b 2c 06 00 00")
a:emit("41 80 bb c8 07 00 00 00"); a:j("0f 84", "csn_hd_no")
a:emit("4d 8b 83 d8 07 00 00 49 81 f8 00 00 01 00"); a:j("0f 82", "csn_hd_no")
a:emit("48 b8 ff ff ff ff ff 7f 00 00 49 39 c0"); a:j("0f 87", "csn_hd_no")
a:rip("48 8b 05", real.anime_vtable); a:emit("48 85 c0"); a:j("0f 84", "csn_hd_no")
a:emit("49 39 00"); a:j("0f 85", "csn_hd_no")
a:emit("41 80 b8 04 0a 00 00 00"); a:j("0f 84", "csn_hd_no")
a:emit("f3 41 0f 10 b0 b4 05 00 00 0f 2e f6"); a:j("0f 8a", "csn_hd_no")
fl(7, -0.2); a:emit("0f 2f f7"); a:j("0f 82", "csn_hd_no")
fl(7, 2.6); a:emit("0f 2f f7"); a:j("0f 87", "csn_hd_no")
a:emit("f3 41 0f 10 a8 b0 05 00 00 0f 2e ed"); a:j("0f 8a", "csn_hd_no")
a:emit("f3 41 0f 10 b8 b8 05 00 00 0f 2e ff"); a:j("0f 8a", "csn_hd_no")
a:emit("0f 28 dd f3 0f 5c d8 f3 0f 59 db 0f 28 e7 f3 0f 5c e1 f3 0f 59 e4 f3 0f 58 dc")
fl(4, 2.56); a:emit("0f 2f dc"); a:j("0f 87", "csn_hd_no")
a:emit("0f 28 dd 0f 28 e7 0f 28 d6"); a:j("e9", "csn_hd_ok")
a:mark("csn_hd_no")
a:emit("0f 28 d8 0f 28 e1"); fl(2, 1.7)
a:mark("csn_hd_ok")
a:rip("f3 0f 11 1d", real.csn_tx); a:rip("f3 0f 11 25", real.csn_tz); a:rip("f3 0f 11 15", real.csn_hy)
a:emit("0f 57 ed 31 f6")
a:mark("csn_gscan")
a:emit("8d 46 01"); a:rip("3b 05", real.csn_ps); a:j("0f 84", "csn_gnext")
slot_obj("csn_gnext", 6, 7)
a:emit("f3 0f 5c f0 f3 0f 59 f6 f3 0f 5c f9 f3 0f 59 ff f3 0f 58 f7")
fl(7, 6.25); a:emit("0f 2f f7"); a:j("0f 87", "csn_gnext")
a:emit("f3 0f 5f ee")
a:mark("csn_gnext")
a:emit("ff c6 83 fe 16"); a:j("0f 82", "csn_gscan")
a:emit("f3 0f 51 ed"); a:rip("f3 0f 11 2d", real.csn_gr)
a:j("e9", "csn_tdone")
a:mark("csn_nop")
a:u32(real.csn_ps, 0)
for i = 0, 8, 4 do a:emit(string.format("8b 42 %02x", i)); a:rip("89 05", real.csn_tx + i) end
a:mark("csn_tdone")
m("83", 7, real.csn_go, "\0"); a:j("0f 85", "csn_run")
put(real.csn_go, 1); put(real.csn_i, 0); put(real.csn_away, 0); put(real.csn_bl, 0)
if not SP2.CSN_CARRY then a:j("e9", "csn_new") end
m("83", 7, real.csn_blend, "\0"); a:j("0f 84", "csn_new")
a:rip("4c 8d 05", real.cf_last)
a:emit("41 8b 40 18 85 c0"); a:j("0f 8e", "csn_new")
a:emit("3d"); a:bytes(memory.pack("f", 1.5)); a:j("0f 83", "csn_new")
a:emit("f3 0f 10 02 f3 41 0f 5c 00 f3 0f 59 c0 f3 0f 10 4a 08 f3 41 0f 5c 48 08 f3 0f 59 c9 f3 0f 58 c1")
fl(1, 49.0); a:emit("0f 2f c1"); a:j("0f 8a", "csn_new"); a:j("0f 87", "csn_new")
for i = 0, 8, 4 do
a:emit(string.format("41 8b 40 %02x", 12 + i)); m("89", 0, real.csn_ex + i)
a:emit(string.format("41 8b 40 %02x", i)); m("89", 0, real.csn_ax + i); a:rip("89 05", real.csn_mx + i)
end
a:emit("41 8b 40 18"); m("89", 0, real.csn_l)
dist(real.csn_ex, real.csn_ax); m("f3 0f 59", 0, real.csn_l)
m("f3 0f 11", 0, real.csn_hlo); a:rip("f3 0f 11 05", real.csn_ht)
fl(1, SP2.CSN_CARRY_MAX); a:emit("f3 0f 59 c1"); m("f3 0f 11", 0, real.csn_hhi)
a:rip("4c 8d 05", real.csn_b); params()
put(real.csn_bl, 1); put(real.csn_f, 0); put(real.csn_cuts, 1)
a:emit("45 31 c9"); a:j("e9", "csn_ease")
a:mark("csn_run")
m("83", 7, real.csn_away, "\0"); js("74", "csn_ra")
put(real.csn_away, 0); js("eb", "csn_next")
a:mark("csn_ra")
m("8b", 0, real.csn_f); m("3b", 0, real.csn_maxf); js("73", "csn_next")
a:emit("45 85 c9"); a:j("0f 84", "csn_same")
m("3b", 0, real.csn_minf); js("73", "csn_next")
a:j("e8", "csn_fin")
for i = 0, 8, 4 do a:rip("8b 05", real.csn_tx + i); m("89", 0, real.csn_ax + i); a:rip("89 05", real.csn_mx + i) end
a:j("e9", "csn_pic")
a:mark("csn_next")
m("83", 7, real.csn_cuts, "\0"); js("74", "csn_new")
m("8b", 0, real.csn_i); a:emit("ff c0"); m("3b", 0, real.csn_n); js("72", "csn_ni")
a:emit("31 c0")
a:mark("csn_ni")
m("89", 0, real.csn_i)
a:mark("csn_new")
a:rip("4c 8d 05", real.csn_b); m("8b", 0, real.csn_i); a:emit("6b c0 30 49 01 c0")
a:emit("f3 41 0f 10 40 24"); m("f3 0f 11", 0, real.csn_hlo)
fl(1, SP2.CSN_HMAX); a:emit("f3 0f 59 c1"); m("f3 0f 11", 0, real.csn_hhi)
a:j("e8", "csn_fin")
for i = 0, 8, 4 do a:rip("8b 05", real.csn_tx + i); m("89", 0, real.csn_ax + i); a:rip("89 05", real.csn_mx + i) end
m("f3 0f 10", 0, real.csn_ax); a:emit("f3 41 0f 59 00")
sgn(real.csn_ax, 1); a:emit("f3 41 0f 59 48 04 f3 0f 58 c1")
a:emit("f3 41 0f 10 48 08 f3 0f 5d c1 0f 57 d2 f3 0f 5c d1 f3 0f 5f c2")
m("f3 0f 11", 0, real.csn_ex)
a:emit("41 8b 40 0c"); m("89", 0, real.csn_ey)
m("f3 0f 10", 0, real.csn_az); a:emit("f3 41 0f 59 40 10")
sgn(real.csn_az, 1); a:emit("f3 41 0f 59 48 14 f3 0f 58 c1 f3 41 0f 58 40 18")
a:emit("f3 41 0f 10 48 1c f3 0f 5d c1 0f 57 d2 f3 0f 5c d1 f3 0f 5f c2")
m("f3 0f 11", 0, real.csn_ez)
m("f3 0f 10", 0, real.csn_ex); m("f3 0f 5c", 0, real.csn_ax)
m("f3 0f 10", 1, real.csn_ez); m("f3 0f 5c", 1, real.csn_az)
a:emit("0f 28 d0 f3 0f 59 d2 0f 28 d9 f3 0f 59 db f3 0f 58 d3 f3 0f 51 d2")
m("f3 0f 10", 3, real.csn_mind); a:emit("0f 2f d3"); js("73", "csn_far")
fl(4, 0.05); a:emit("0f 2f d4"); js("72", "csn_tiny")
a:emit("f3 0f 5e da f3 0f 59 c3 f3 0f 59 cb")
m("f3 0f 58", 0, real.csn_ax); m("f3 0f 58", 1, real.csn_az)
m("f3 0f 11", 0, real.csn_ex); m("f3 0f 11", 1, real.csn_ez); js("eb", "csn_far")
a:mark("csn_tiny")
sgn(real.csn_ax, 0); a:emit("f3 0f 59 c3"); m("f3 0f 10", 1, real.csn_ax); a:emit("f3 0f 5c c8")
m("f3 0f 11", 1, real.csn_ex)
a:mark("csn_far")
params()
m("f3 0f 10", 0, real.csn_ey); fl(1, 4.0); a:emit("0f 2f c1"); a:j("0f 83", "csn_cf_ok")
m("8b", 0, real.csn_ax); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 44.0)); a:j("0f 86", "csn_cf_ok")
m("8b", 0, real.csn_az); a:emit("25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", 26.0)); a:j("0f 86", "csn_cf_ok")
m("f3 0f 10", 0, real.csn_ax); fl(1, 0.6); a:emit("f3 0f 59 c1")
fl(1, -30.0); a:emit("f3 0f 5f c1"); fl(1, 30.0); a:emit("f3 0f 5d c1"); m("f3 0f 11", 0, real.csn_ex)
fput(real.csn_ey, 16.0); fput(real.csn_ez, 50.0)
fput(real.csn_k, 0.15); fput(real.csn_lmax, 0.45); fput(real.csn_near, 8.0)
a:mark("csn_cf_ok")
a:rip("8b 05", real.csn_th); a:rip("89 05", real.csn_ht)
put(real.csn_f, 0); m("ff", 0, real.csn_cuts); put(real.csn_bl, 0)
a:emit("41 b9 01 00 00 00"); a:j("e9", "csn_pic")
a:mark("csn_same")
m("ff", 0, real.csn_f)
a:emit("45 31 c9")
a:mark("csn_ease")
a:j("e8", "csn_fin")
m("f3 0f 10", 1, real.csn_k)
for i = 0, 8, 4 do
a:rip("f3 0f 10 05", real.csn_tx + i)
a:rip("f3 0f 5c 05", real.csn_mx + i); a:emit("f3 0f 59 c1")
a:rip("f3 0f 58 05", real.csn_mx + i); a:rip("f3 0f 11 05", real.csn_mx + i)
m("f3 0f 5c", 0, real.csn_ax + i); a:emit("f3 0f 59 c1")
m("f3 0f 58", 0, real.csn_ax + i); m("f3 0f 11", 0, real.csn_ax + i)
end
a:rip("f3 0f 10 15", real.csn_ht); fl(3, 0.3); a:emit("f3 0f 59 d3 0f 57 db f3 0f 5c da")
for _, i in ipairs({ 0, 8 }) do
m("f3 0f 10", 0, real.csn_ax + i)
a:rip("f3 0f 5c 05", real.csn_tx + i); a:emit("f3 0f 5d c2 f3 0f 5f c3"); a:rip("f3 0f 58 05", real.csn_tx + i)
m("f3 0f 11", 0, real.csn_ax + i)
a:rip("f3 0f 10 05", real.csn_mx + i)
a:rip("f3 0f 5c 05", real.csn_tx + i); a:emit("f3 0f 5d c2 f3 0f 5f c3"); a:rip("f3 0f 58 05", real.csn_tx + i)
a:rip("f3 0f 11 05", real.csn_mx + i)
end
a:mark("csn_pic")
m("f3 0f 10", 0, real.csn_ay); fl(1, 0.3); a:emit("f3 0f 5f c1"); fl(1, 2.4); a:emit("f3 0f 5d c1")
m("f3 0f 11", 0, real.csn_ay)
for i = 0, 8, 4 do
m("8b", 0, real.csn_ax + i); a:emit(string.format("89 42 %02x", i))
m("8b", 0, real.csn_ex + i); a:emit(string.format("89 42 %02x", 0x0c + i))
end
a:emit("c7 42 18 00 00 00 00 c7 42 1c 00 00 80 3f c7 42 20 00 00 00 00")
dist(real.csn_ex, real.csn_ax); fl(1, 1.0); a:emit("f3 0f 5f c1 0f 28 c8")
a:rip("f3 0f 10 05", real.csn_th)
a:rip("f3 0f 11 05", real.csn_ht)
a:emit("f3 0f 5e c1")
fl(1, 0.008); a:emit("f3 0f 5f c1"); m("f3 0f 5d", 0, real.csn_lmax)
a:emit("45 85 c9"); js("75", "csn_lset")
m("f3 0f 10", 1, real.csn_l); a:emit("f3 0f 5c c1"); fl(2, 0.06); a:emit("f3 0f 59 c2 f3 0f 58 c1")
a:mark("csn_lset")
m("f3 0f 11", 0, real.csn_l); a:emit("f3 0f 11 42 30")
m("8b", 0, real.csn_near); a:emit("89 42 34")
a:rip("8b 05", real.nr_far); a:emit("85 c0"); js("74", "csn_nf")
a:emit("89 42 38")
a:mark("csn_nf")
a:emit("8b 42 24 0b 42 28 0b 42 2c"); js("74", "csn_foc")
for i = 0, 8, 4 do m("8b", 0, real.csn_ax + i); a:emit(string.format("89 42 %02x", 0x24 + i)) end
a:mark("csn_foc")
a:emit("45 85 c9"); js("74", "csn_ret")
dg(1)
a:rip("48 8b 05", real.cf_snap); a:emit("48 85 c0"); js("74", "csn_ret")
a:emit("c6 00 01")
a:mark("csn_ret")
a:emit("c3")
a:mark("csn_fin")
a:rip("83 3d", real.csn_ps, "\0"); a:j("0f 85", "csn_fin_p")
a:emit("8b 42 04"); a:rip("89 05", real.csn_ty)
m("f3 0f 10", 5, real.csn_gh); m("f3 0f 5f", 5, real.csn_hlo); m("f3 0f 5d", 5, real.csn_hhi)
a:rip("f3 0f 11 2d", real.csn_th); a:emit("c3")
a:mark("csn_fin_p")
m("f3 0f 10", 5, real.csn_hlo)
fl(6, 0.5); a:emit("f3 0f 59 f5"); fl(7, 0.3); a:emit("f3 0f 5c f7")
a:rip("f3 0f 10 3d", real.csn_hy); a:emit("f3 0f 5c fe")
fl(6, 0.45); a:emit("f3 0f 59 f5 f3 0f 5f fe"); a:rip("f3 0f 5d 3d", real.csn_hy)
a:rip("f3 0f 11 3d", real.csn_ty)
a:rip("f3 0f 10 3d", real.csn_gr); a:emit("f3 0f 58 ff"); fl(6, 1.0); a:emit("f3 0f 58 fe")
fl(6, 0.625); a:emit("f3 0f 59 fe f3 0f 5f fd")
fl(6, 2.6); a:emit("f3 0f 59 f5"); fl(5, 2.4); a:emit("f3 0f 5f f5 f3 0f 5d fe")
a:rip("f3 0f 11 3d", real.csn_th); a:emit("c3")
local code = a:finish()
for _, s in ipairs(shorts) do
local d = a.labels[s.label] - (s.pos + 1)
assert(d >= -128 and d <= 127, "the celebration scene: short jump to " .. s.label)
code = code:sub(1, s.pos) .. string.char(d % 256) .. code:sub(s.pos + 2)
end
return code
end
function SP2.build_holder_hook(base)
local a = broadcast_assembler(base, real.tk_code)
a:emit("48 8b 01"); a:rip("48 89 05", real.tk_vt); a:rip("ff 05", real.tk_frames)
a:rip("48 3b 05", real.tk_oopd); a:j("0f 84", "nip")
a:rip("48 3b 05", real.tk_plo); a:j("0f 82", "nip")
a:rip("48 3b 05", real.tk_phi); a:j("0f 82", "nip_done")
a:mark("nip")
a:rip("8b 15", real.tk_frames); a:rip("89 15", real.tk_nip_f)
a:mark("nip_done")
a:rip("48 8b 15", real.tk_G); a:emit("ff 50 20")
local AE = { 0, 4, 8, 0x0c, 0x10, 0x14 }
a:rip("83 3d", real.cf_on, "\0"); a:j("0f 84", "ph_off")
a:rip("83 3d", real.preset, "\x01"); a:j("0f 85", "ph_off")
a:emit("48 8b 0b 48 8b 01")
for i = 0, 3 do a:rip("48 3b 05", real.tk_vts + i * 8); a:j("0f 84", "ph_off") end
a:rip("48 3b 05", real.tk_plo); a:j("0f 82", "ph_off")
a:rip("48 3b 05", real.tk_phi); a:j("0f 83", "ph_off")
a:rip("48 8b 05", real.now); a:rip("48 2b 05", real.tk_ph_t); a:rip("48 8b 0d", real.now); a:rip("48 89 0d", real.tk_ph_t)
a:emit("48 83 f8 64"); a:j("0f 87", "ph_fresh")
a:rip("48 8b 15", real.tk_G)
a:emit("48 8b 0b 48 8b 01"); a:rip("48 3b 05", real.tk_oopd); a:j("0f 85", "oh_no")
a:rip("48 8b 05", real.now); a:rip("48 3b 05", real.pk_oop_until); a:j("0f 83", "oh_no")
a:rip("83 3d", real.tk_ph_ok, "\0"); a:j("0f 84", "oh_no")
a:rip("ff 05", real.pk_oop_n); a:j("e9", "ph_show_old")
a:mark("oh_no")
a:rip("83 3d", real.tk_ph_ok, "\0"); a:j("0f 84", "ph_take")
a:emit("45 31 c0")
for i, off in ipairs(AE) do
a:emit(string.format("f3 0f 10 42 %02x", off)); a:rip("f3 0f 5c 05", real.tk_ph_last + off)
a:emit("66 0f 7e c0 25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", i <= 3 and 3.0 or 1.5))
a:j("0f 86", "phc" .. i); a:emit("41 b8 01 00 00 00")
a:mark("phc" .. i)
end
a:emit("45 85 c0"); a:j("0f 84", "ph_take")
a:rip("83 3d", real.tk_ph_hold, "\0"); a:j("0f 85", "ph_more")
a:u32(real.tk_ph_vch, 0)
a:rip("83 3d", real.cf_vouch, "\0"); a:j("0f 84", "ph_nov"); a:u32(real.tk_ph_vch, 1)
a:mark("ph_nov")
a:u32(real.tk_ph_hold, 1); a:u32(real.tk_ph_stab, 0); a:rip("ff 05", real.tk_ph_n)
for _, off in ipairs(AE) do a:emit(string.format("8b 42 %02x", off)); a:rip("89 05", real.tk_ph_pend + off) end
a:j("e9", "ph_show_old")
a:mark("ph_more")
a:rip("83 3d", real.cf_hold, "\0"); a:j("0f 85", "ph_show_old")
a:rip("83 3d", real.cf_dh, "\0"); a:j("0f 85", "ph_show_old")
a:rip("83 3d", real.cf_vouch, "\0"); a:j("0f 84", "ph_nov2"); a:u32(real.tk_ph_vch, 1)
a:mark("ph_nov2")
a:emit("45 31 c0")
for i, off in ipairs(AE) do
a:emit(string.format("f3 0f 10 42 %02x", off)); a:rip("f3 0f 5c 05", real.tk_ph_pend + off)
a:emit("66 0f 7e c0 25 ff ff ff 7f 3d"); a:bytes(memory.pack("f", i <= 3 and 2.0 or 0.6))
a:j("0f 86", "phs" .. i); a:emit("41 b8 01 00 00 00")
a:mark("phs" .. i)
a:emit(string.format("8b 42 %02x", off)); a:rip("89 05", real.tk_ph_pend + off)
end
a:rip("ff 05", real.tk_ph_hold)
a:emit("45 85 c0"); a:j("0f 85", "ph_unstable")
a:rip("ff 05", real.tk_ph_stab); a:j("e9", "ph_count")
a:mark("ph_unstable")
a:u32(real.tk_ph_stab, 0)
a:mark("ph_count")
a:rip("83 3d", real.tk_ph_vch, "\0"); a:j("0f 84", "ph_need3")
a:rip("83 3d", real.tk_ph_stab, "\x01"); a:j("0f 83", "ph_take")
a:mark("ph_need3")
a:rip("83 3d", real.tk_ph_stab, "\x03"); a:j("0f 83", "ph_take")
a:rip("83 3d", real.tk_ph_hold, "\x07"); a:j("0f 87", "ph_take")
a:mark("ph_show_old")
for i = 0, 3 do a:rip("0f 10 05", real.tk_ph_last + i * 16); a:emit(i == 0 and "0f 11 02" or string.format("0f 11 42 %02x", i * 16)) end
a:j("e9", "ph_done")
a:mark("ph_take")
for i = 0, 3 do a:emit(i == 0 and "0f 10 02" or string.format("0f 10 42 %02x", i * 16)); a:rip("0f 11 05", real.tk_ph_last + i * 16) end
a:u32(real.tk_ph_hold, 0); a:u32(real.tk_ph_ok, 1); a:u32(real.cf_vouch, 0)
a:j("e9", "ph_done")
a:mark("ph_fresh")
a:rip("48 8b 15", real.tk_G); a:j("e9", "ph_take")
a:mark("ph_off")
a:u32(real.tk_ph_ok, 0); a:u32(real.tk_ph_hold, 0)
a:mark("ph_done")
a:rip("e8", real.nb_code)
a:rip("e8", real.rp_code)
a:rip("e8", real.csn_code)
a:rip("e8", real.hz_code)
a:rip("e8", real.ext_dof)
a:rip("e8", real.sm_code)
a:rip("83 3d", real.tk_on, "\0"); a:j("0f 84", "back")
a:emit("48 8b 0b 48 8b 01 41 b8 10 00 00 00")
for i, bit in ipairs({ 1, 2, 4, 8 }) do
a:rip("48 3b 05", real.tk_vts + (i - 1) * 8); a:j("0f 85", "cls" .. i)
a:emit("41 b8"); a:bytes(memory.pack("u32", bit)); a:j("e9", "cls_done")
a:mark("cls" .. i)
end
a:mark("cls_done")
a:rip("44 89 05", real.tk_cls); a:rip("44 09 05", real.tk_seen)
a:emit("41 f7 c0 07 00 00 00"); a:j("0f 84", "back")
a:rip("48 89 0d", real.tk_camp)
a:rip("48 8b 15", real.tk_G)
for i = 0, 3 do
a:emit(i == 0 and "0f 10 02" or string.format("0f 10 42 %02x", i * 16))
a:rip("0f 11 05", real.tk_out + i * 16)
end
a:mark("back")
a:rip("ff 25", real.tk_back)
return a:finish()
end
SP2.SM_X, SP2.SM_Z = 58.0, 38.5
SP2.LG_FAR_PES21 = memory.pack("f", 1.0) .. memory.pack("f", 0.0) .. memory.pack("f", 1.0e9)
SP2.SM_FOV_MAX = 0x3F333333
SP2.SM_ON_N = 3
function SP2.build_sm_f(base)
local a = broadcast_assembler(base, real.sm_code)
a:emit("31 c0")
a:rip("48 8b 15", real.tk_G); a:emit("48 85 d2"); a:j("0f 84", "off")
a:emit("8b 4a 30 81 f9"); a:bytes(memory.pack("u32", SP2.SM_FOV_MAX)); a:j("0f 86", "fov_ok")
a:emit("c7 42 30"); a:bytes(memory.pack("u32", SP2.SM_FOV_MAX))
a:mark("fov_ok")
a:rip("83 3d", real.sm_on, "\0"); a:j("0f 84", "off")
a:emit("8b 4a 0c 81 e1 ff ff ff 7f 81 f9"); a:bytes(memory.pack("f", SP2.SM_X)); a:j("0f 87", "off")
a:emit("8b 4a 14 81 e1 ff ff ff 7f 81 f9"); a:bytes(memory.pack("f", SP2.SM_Z)); a:j("0f 87", "off")
a:emit("b0 01")
a:mark("off")
a:rip("0f b6 0d", real.sm_prev)
a:emit("84 c0"); a:j("0f 84", "sm_zero")
a:emit("83 f9"); a:bytes(string.char(SP2.SM_ON_N)); a:j("0f 83", "sm_store")
a:emit("ff c1"); a:j("e9", "sm_store")
a:mark("sm_zero")
a:emit("31 c9")
a:mark("sm_store")
a:rip("88 0d", real.sm_prev)
a:emit("31 c0 83 f9"); a:bytes(string.char(SP2.SM_ON_N)); a:emit("0f 93 c0")
a:rip("88 05", real.sm_force)
a:emit("c3")
return a:finish()
end
function SP2.build_sm_a(base)
local a = broadcast_assembler(base, real.sm_a_code)
a:rip("89 3d", real.sm_lk); a:rip("44 89 05", real.sm_ld); a:rip("44 89 0d", real.sm_lg)
a:emit("44 85 40 38 0f 95 c2")
a:emit("88 50 4a 80 48 4a a0 c6 40 4b 5a")
a:emit("41 83 f8 ff"); a:j("0f 84", "ret")
a:emit("c6 40 4b a5")
a:emit("84 d2"); a:j("0f 84", "ret")
a:rip("80 3d", real.sm_force, "\0"); a:j("0f 84", "ret")
a:emit("b2 00 80 48 4a 02")
a:rip("ff 05", real.sm_na)
a:mark("ret")
a:emit("c3")
return a:finish()
end
function SP2.build_sm_b(base)
local a = broadcast_assembler(base, real.sm_b_code)
a:emit("80 7b 4b a5"); a:j("0f 85", "orig")
a:emit("0f b6 43 4a 89 c1 83 e1 fc 81 f9 a0 00 00 00"); a:j("0f 85", "orig")
a:emit("a8 01"); a:j("0f 84", "orig")
a:rip("80 3d", real.sm_force, "\0"); a:j("0f 84", "off")
a:emit("a8 02"); a:j("0f 85", "orig")
a:emit("80 4b 4a 02 c6 43 48 00 c6 43 49 01")
a:rip("ff 05", real.sm_nb)
a:j("e9", "orig")
a:mark("off")
a:emit("a8 02"); a:j("0f 84", "orig")
a:emit("80 63 4a fd c6 43 48 01 c6 43 49 01")
a:mark("orig")
a:emit("40 38 7b 49"); a:j("0f 84", "skip")
a:rip("ff 25", real.sm_bk1)
a:mark("skip")
a:rip("ff 25", real.sm_bk2)
return a:finish()
end
function SP2.build_aiw(base)
local a = broadcast_assembler(base, real.aiw_code)
a:emit("8b 83 98 11 00 00 2b 41 08")
a:rip("89 05", real.aiw_raw)
a:emit("8b 93 98 11 00 00"); a:rip("89 15", real.aiw_frame)
a:emit("8b 93 68 11 00 00"); a:rip("89 15", real.aiw_half)
a:emit("8b 55 4c"); a:rip("89 15", real.aiw_ai)
a:emit("8b 93 54 15 00 00"); a:rip("89 15", real.aiw_kind)
a:emit("44 8b 41 08"); a:rip("44 3b 05", real.aiw_id); a:j("0f 84", "have")
a:rip("44 89 05", real.aiw_id)
a:emit("45 31 c0")
a:emit("83 fa 07"); a:j("0f 87", "latch")
a:emit("83 fa 06"); a:j("0f 85", "look")
a:emit("83 bb 68 11 00 00 09"); a:j("0f 85", "look")
a:emit("ba 07 00 00 00")
a:mark("look")
a:rip("4c 8d 05", real.aiw_table); a:emit("45 8b 04 90")
a:mark("latch")
a:rip("44 89 05", real.aiw_cur)
a:rip("44 89 05", real.aiw_t0)
a:mark("have")
a:rip("8b 15", real.ch_frame); a:emit("85 d2"); a:j("0f 84", "cur")
a:emit("f7 da 03 93 98 11 00 00 83 fa 03"); a:j("0f 87", "cur")
a:rip("44 8b 05", real.aiw_t0); a:emit("41 01 c0"); a:rip("44 89 05", real.aiw_cur)
a:mark("cur")
a:rip("44 8b 05", real.aiw_cur)
a:rip("44 89 05", real.aiw_used)
a:rip("ff 05", real.aiw_seq)
a:emit("45 85 c0"); a:j("0f 8e", "store")
a:emit("44 29 c0"); a:j("0f 89", "store")
a:emit("31 c0")
a:mark("store")
a:emit("89 45 40")
a:rip("ff 25", real.aiw_back)
return a:finish()
end
local function fg_snapshot(a, flag, dest, p)
a:emit("b8 01 00 00 00 b9 03 00 00 00")
a:rip("f0 0f b1 0d", flag); a:j("0f 85", p .. "done")
a:emit("8b 43 18"); a:rip("89 05", dest)
a:rip("89 35", dest + 4); a:rip("44 89 05", dest + 8); a:rip("89 3d", dest + 0xc)
a:emit("0f 10 44 24 20"); a:rip("0f 11 05", dest + 0x10)
a:emit("0f 10 44 24 30"); a:rip("0f 11 05", dest + 0x20)
a:emit("31 f6")
a:mark(p .. "clip")
a:emit("49 8b cc 8b d6"); a:rip("ff 15", real.fg_clip)
a:rip("48 8d 0d", dest + 0x30); a:emit("89 04 b1 ff c6 83 fe 08"); a:j("0f 82", p .. "clip")
a:emit("48 8b b3 38 09 00 00 48 83 c6 28"); a:rip("48 8d 3d", dest + 0x50)
a:emit("b9 18 01 00 00 f3 a4")
for i, off in ipairs({ 0x50, 0x54, 0x58, 0x5c, 0x148, 0x178, 0x17c }) do
a:emit("41 8b 84 24"); a:bytes(memory.pack("u32", off)); a:rip("89 05", dest + 0x168 + (i - 1) * 4)
end
a:emit("49 8b 84 24 88 00 00 00 48 85 c0"); a:j("0f 84", p .. "nonode")
a:emit("48 8b 40 10 48 85 c0"); a:j("0f 84", p .. "nonode")
a:emit("8b 48 40"); a:rip("89 0d", dest + 0x184); a:emit("8b 48 44"); a:rip("89 0d", dest + 0x188)
a:mark(p .. "nonode")
a:emit("8b 44 24 60"); a:rip("89 05", dest + 0x18c); a:emit("8b 44 24 64"); a:rip("89 05", dest + 0x190)
a:u32(flag, 2)
a:mark(p .. "done")
end
function SP2.build_oc(base)
local a = broadcast_assembler(base, real.oc_code)
a:rip("f0 ff 05", real.oc_hits)
a:rip("83 3d", real.oc_flag, "\0"); a:j("0f 85", "corner")
a:rip("ff 25", real.oc_game)
a:mark("corner")
a:rip("ff 25", real.oc_corner)
return a:finish()
end
function SP2.build_fguard(base)
local a = broadcast_assembler(base, real.fguard_code)
local c = real.fguard_code + 0x10
a:j("e9", "code")
a:bytes(string.rep("\x90", 0x10 - #a.code))
a:bytes(string.rep(memory.pack("u32", 0x7fffffff), 4) .. string.rep(memory.pack("f", 0.06), 4) ..
memory.pack("f", 0.64) .. memory.pack("f", 1.44) .. memory.pack("f", 0.45) .. memory.pack("f", 1 / 54) ..
string.rep(memory.pack("f", 1.5), 4))
a:mark("code")
a:emit("48 8b 8b 38 09 00 00 48 85 c9"); a:j("0f 84", "join")
a:emit("48 83 bb d0 07 00 00 00"); a:j("0f 84", "join")
a:emit("48 83 ec 70 48 89 74 24 40 48 89 7c 24 48 4c 89 64 24 50")
a:emit("48 8b c1 45 33 c9 31 c9")
a:rip("83 3d", real.fg_enforce, "\0"); a:j("0f 84", "san_end")
a:mark("san")
a:emit("0f b6 94 08 81 00 00 00 81 ea a6 00 00 00 83 fa 0e"); a:j("0f 86", "san_ok")
a:emit("83 bc 88 88 00 00 00 00"); a:j("0f 84", "san_ok")
a:emit("c7 84 88 88 00 00 00 00 00 00 00 41 0f ab c9")
a:mark("san_ok")
a:emit("ff c1 83 f9 04"); a:j("0f 82", "san")
a:mark("san_end")
a:emit("44 89 4c 24 58 45 85 c9"); a:j("0f 84", "apply")
a:rip("f0 ff 05", real.fg_fixed)
a:mark("apply")
a:emit("48 8b 8b 38 09 00 00"); a:rip("ff 15", real.fg_apply)
a:rip("83 3d", real.fg_enforce, "\0"); a:j("0f 84", "eval0")
for i, off in ipairs({ 0, 8, 0x10 }) do
local nxt = i < 3 and ("wake" .. i) or "eval0"
a:emit("48 8b 8b 38 09 00 00"); a:emit(string.format("48 8b 49 %02x 48 85 c9", off)); a:j("0f 84", nxt)
a:emit("48 8b 01"); a:rip("48 3b 05", real.fg_gac_vt); a:j("0f 85", nxt)
a:emit("83 79 5c 00"); a:j("0f 85", nxt)
a:emit("f6 81 48 01 00 00 01"); a:j("0f 85", nxt)
a:emit("f6 81 7c 01 00 00 02"); a:j("0f 85", nxt)
a:emit("48 8b 81 88 00 00 00 48 85 c0"); a:j("0f 84", nxt)
a:emit("48 8b 40 10 48 85 c0"); a:j("0f 84", nxt)
a:emit("f7 40 40 00 04 00 00"); a:j("0f 84", nxt)
a:emit("31 d2"); a:rip("ff 15", real.fg_unpause); a:rip("f0 ff 05", real.fg_unp)
if i < 3 then a:mark(nxt) end
end
a:mark("eval0")
a:emit("48 8b 8b 38 09 00 00 0f 57 c9"); a:rip("ff 15", real.fg_eval)
a:emit("31 ff 31 f6 45 33 c0")
a:emit("48 8b 83 38 09 00 00 48 83 78 40 00"); a:j("0f 84", "asgame")
a:emit("4c 8b 20 4d 85 e4"); a:j("0f 84", "asgame")
a:emit("49 8b 84 24 00 01 00 00 48 85 c0"); a:j("0f 84", "asgame")
a:emit("48 83 78 20 00"); a:j("0f 84", "asgame")
a:rip("48 83 3d", real.fg_ttab, "\0"); a:j("0f 84", "asgame")
a:emit("49 8b cc"); a:rip("ff 15", real.fg_count)
a:emit("8b f8 41 b8 04 00 00 00 83 ff 20"); a:j("0f 87", "bad")
a:emit("c7 44 24 60 00 00 00 00 c7 44 24 64 00 00 00 40")
a:mark("loop")
a:emit("39 fe"); a:j("0f 8d", "good")
a:emit("49 8b cc 8b d6 4c 8d 44 24 20 45 33 c9"); a:rip("ff 15", real.fg_gett)
a:emit("48 63 c6 48 c1 e0 04"); a:rip("48 03 05", real.fg_ttab)
a:emit("0f 10 44 24 20 0f 10 08 0f 5c c1"); a:rip("0f 54 05", c)
a:emit("83 fe 1e"); a:j("0f 84", "b30")
a:emit("f3 0f 16 d8 f3 0f 5f d8 0f 12 e0 f3 0f 5f dc f3 0f 5f 5c 24 60 f3 0f 11 5c 24 60")
a:rip("0f c2 05", c + 0x10, "\x02"); a:j("e9", "tcmp")
a:mark("b30")
a:rip("0f c2 05", c + 0x30, "\x02")
a:mark("tcmp")
a:emit("0f 50 c0 41 b8 01 00 00 00 83 f8 0f"); a:j("0f 85", "bad")
a:emit("49 8b cc 8b d6 4c 8d 44 24 30 45 33 c9"); a:rip("ff 15", real.fg_getr)
a:emit("48 63 c6 48 c1 e0 04"); a:rip("48 03 05", real.fg_rtab)
a:emit("0f 10 44 24 30 0f 10 08 0f 28 d0 0f 59 d0 f2 0f 7c d2 f2 0f 7c d2")
a:emit("0f 59 c1 f2 0f 7c c0 f2 0f 7c c0 41 b8 02 00 00 00")
a:rip("0f 2f 15", c + 0x20); a:j("0f 82", "bad")
a:rip("0f 2f 15", c + 0x24); a:j("0f 87", "bad")
a:emit("41 b8 03 00 00 00"); a:rip("0f 54 05", c)
a:emit("f3 0f 10 5c 24 64 f3 0f 5d d8 f3 0f 11 5c 24 64")
a:rip("0f 2f 05", c + 0x28); a:j("0f 82", "bad")
a:emit("ff c6"); a:j("e9", "loop")
a:mark("bad")
a:rip("f0 ff 05", real.fg_held)
a:emit("8b 44 24 58 c1 e0 08 44 0b c0")
fg_snapshot(a, real.fg_snap, real.fg_hs, "h_")
a:emit("45 33 c0"); a:rip("83 3d", real.fg_enforce, "\0"); a:j("0f 84", "push")
a:emit("8b 43 18 83 f8 40"); a:j("0f 83", "neutral")
a:rip("48 8d 0d", real.fg_hold); a:emit("c6 04 01 1e")
a:mark("neutral")
a:emit("41 b8 01 00 00 00"); a:j("e9", "push")
a:mark("good")
a:rip("83 3d", real.fg_enforce, "\0"); a:j("0f 84", "good_go")
a:emit("8b 43 18 83 f8 40"); a:j("0f 83", "good_go")
a:rip("48 8d 0d", real.fg_hold); a:emit("80 3c 01 00"); a:j("0f 84", "good_go")
a:emit("fe 0c 01"); a:rip("f0 ff 05", real.fg_held); a:j("e9", "neutral")
a:mark("good_go")
a:emit("8b 44 24 58 c1 e0 08 41 89 c0")
fg_snapshot(a, real.fg_snap_ok, real.fg_os, "o_")
a:mark("send")
a:rip("f0 ff 05", real.fg_sent)
a:emit("45 33 c0")
a:j("e9", "push")
a:mark("asgame")
a:emit("45 33 c0")
a:mark("push")
a:emit("48 8b 93 38 09 00 00 48 8b 8b d0 07 00 00"); a:rip("ff 15", real.fg_push)
a:emit("48 8b 74 24 40 48 8b 7c 24 48 4c 8b 64 24 50 48 83 c4 70")
a:mark("join")
a:rip("ff 25", real.fg_join)
return a:finish()
end
local function build_cave(base, wrapper_entry, calculator_addr,
updater_addr, table_addr, state_hook_addr, final_hook_addr)
local code_addr = addr_number(base) + BRIDGE_CODE_OFFSET
local ext_code = build_extension(addr_number(base))
local trace_code_addr = addr_number(base) + TRACE_CODE_OFFSET
local final_code_addr = addr_number(base) + FINAL_CODE_OFFSET
local runtime_enabled = addr_number(base) + ENABLED_OFFSET
local runtime_camera = addr_number(base) + CAMERA_OFFSET
local runtime_state = addr_number(base) + STATE_OFFSET
local runtime_ticks = addr_number(base) + TICKS_OFFSET
local runtime_count = addr_number(base) + COUNT_OFFSET
local runtime_object = addr_number(base) + OBJECT_OFFSET
local runtime_output = addr_number(base) + OUTPUT_OFFSET
local runtime_trace_count = addr_number(base) + TRACE_COUNT_OFFSET
local runtime_gate = addr_number(base) + GATE_OFFSET
local runtime_ball_a = addr_number(base) + BALL_A_OFFSET
local runtime_ball_b = addr_number(base) + BALL_B_OFFSET
local runtime_pitch_a = addr_number(base) + PITCH_A_OFFSET
local runtime_pitch_b = addr_number(base) + PITCH_B_OFFSET
local runtime_tracking_correction = addr_number(base) +
TRACKING_CORRECTION_OFFSET
local runtime_tracking_state = addr_number(base) + TRACKING_STATE_OFFSET
local runtime_entry_previous_state = addr_number(base) +
ENTRY_PREVIOUS_STATE_OFFSET
local runtime_entry_target_x = addr_number(base) + ENTRY_TARGET_X_OFFSET
local runtime_entry_target_y = addr_number(base) + ENTRY_TARGET_Y_OFFSET
local runtime_entry_target_z = addr_number(base) + ENTRY_TARGET_Z_OFFSET
local runtime_high_target_x = addr_number(base) + HIGH_TARGET_X_OFFSET
local runtime_high_target_y = addr_number(base) + HIGH_TARGET_Y_OFFSET
local runtime_high_target_z = addr_number(base) + HIGH_TARGET_Z_OFFSET
local runtime_high_track_alpha = addr_number(base) +
HIGH_TRACK_ALPHA_OFFSET
local live_code_addr = addr_number(base) + LIVE_BALL_CODE_OFFSET
local runtime_live_ball_a = addr_number(base) + LIVE_BALL_A_OFFSET
local runtime_live_ball_b = addr_number(base) + LIVE_BALL_B_OFFSET
local runtime_live_ball_valid = addr_number(base) + LIVE_BALL_VALID_OFFSET
local runtime_low_position_inset = addr_number(base) + LOW_POSITION_INSET_OFFSET
local code = ""
local labels = {}
local fixups = {}
local function emit(bytes) code = code .. bytes end
local function mark(name) labels[name] = #code end
local function displacement(size, target)
local result = rip_displacement(code_addr + #code, size, target)
if not result then error("native Broadcast bridge is outside RIP range") end
return result
end
local function emit_jcc(opcode, label)
local start = #code
emit(opcode .. "\x00\x00\x00\x00")
fixups[#fixups + 1] = {
pos = start + #opcode + 1,
finish = start + #opcode + 4,
label = label,
}
end
emit("\x48\x89\x15" .. displacement(7, runtime_output))
emit("\x8b\x41\x08")
emit("\x89\x05" .. displacement(6, runtime_camera))
emit("\x83\xf8\x03")
emit_jcc("\x0f\x84", "supported")
emit("\x83\xf8\x06")
emit_jcc("\x0f\x85", "normal")
mark("supported")
emit("\x80\x3d" .. displacement(7, runtime_enabled) .. "\x00")
emit_jcc("\x0f\x84", "normal")
emit("\x50\xe8" .. rip_displacement(code_addr + #code + 1, 5,
addr_number(base) + real.policy) .. "\x58")
emit("\x8b\x41\x78")
emit("\x89\x05" .. displacement(6, runtime_state))
emit("\x48\x89\x0d" .. displacement(7, runtime_object))
emit("\xff\x05" .. displacement(6, runtime_count))
emit("\xff\x41\x7c")
emit("\x8b\x41\x7c")
emit("\x89\x05" .. displacement(6, runtime_ticks))
emit("\x8b\x41\x78")
emit("\x83\xf8\x01")
emit_jcc("\x0f\x84", "exact_low")
emit("\x83\xf8\x02")
emit_jcc("\x0f\x84", "exact_low")
mark("normal")
emit(WRAPPER_ENTRY_ORIGINAL)
emit(absolute_jump(addr_number(wrapper_entry) + WRAPPER_ENTRY_PATCH_SIZE))
mark("exact_low")
emit("\x53")
emit("\x56")
emit("\x48\x83\xec\x28")
emit("\x48\x8b\xd9")
emit("\x48\x8b\xf2")
emit("\x48\x63\x43\x78")
emit("\x4c\x6b\xc0\x58")
emit("\x48\xb8" .. memory.pack("u64", addr_number(table_addr)))
emit("\x49\x01\xc0")
emit("\x48\xb8" .. memory.pack("u64", addr_number(calculator_addr)))
emit("\xff\xd0")
emit("\xe8" .. displacement(5, live_code_addr))
emit("\x48\x63\x43\x78")
emit("\x4c\x6b\xc0\x58")
emit("\x48\xb8" .. memory.pack("u64", addr_number(table_addr)))
emit("\x49\x01\xc0")
emit("\xf3\x41\x0f\x10\x40\x0c")
emit("\xf3\x0f\x11\x46\x04")
emit("\x8b\x43\x7c")
emit("\x83\xf8\x02")
emit_jcc("\x0f\x86", "reset_tracking")
emit("\x48\x63\x43\x78")
emit("\x3b\x05" .. displacement(6, runtime_tracking_state))
emit_jcc("\x0f\x84", "tracking_state_ready")
mark("reset_tracking")
emit("\x8b\x43\x78")
emit("\x89\x05" .. displacement(6, runtime_tracking_state))
emit("\xc7\x05" .. displacement(10, runtime_tracking_correction) ..
"\x00\x00\x00\x00")
mark("tracking_state_ready")
emit("\xf3\x0f\x10\x06")
emit("\x83\x3d" .. displacement(7, runtime_live_ball_valid) .. "\x00")
emit_jcc("\x0f\x84", "decay_tracking")
emit("\x48\x63\x43\x78")
emit("\x83\xf8\x01")
emit_jcc("\x0f\x84", "end_a_check")
emit("\xf3\x0f\x10\x0d" .. displacement(8, runtime_live_ball_a))
emit("\xb8\x00\x00\x20\x42")
emit("\x66\x0f\x6e\xd0")
emit("\x0f\x2f\xca")
emit_jcc("\x0f\x86", "decay_tracking")
emit("\xf3\x0f\x5c\xca")
emit_jcc("\xe9", "have_zone_depth")
mark("end_a_check")
emit("\xf3\x0f\x10\x0d" .. displacement(8, runtime_live_ball_a))
emit("\xb8\x00\x00\x20\xc2")
emit("\x66\x0f\x6e\xd0")
emit("\x0f\x2f\xca")
emit_jcc("\x0f\x83", "decay_tracking")
emit("\xf3\x0f\x5c\xd1")
emit("\x0f\x28\xca")
mark("have_zone_depth")
emit("\xb8\x00\x00\xe0\x40")
emit("\x66\x0f\x6e\xd0")
emit("\xf3\x0f\x5d\xca")
emit("\xb8\x25\x49\x12\x3e")
emit("\x66\x0f\x6e\xd0")
emit("\xf3\x0f\x59\xca")
emit("\x0f\x28\xe1")
emit("\xf3\x0f\x10\x0d" .. displacement(8, runtime_live_ball_a))
emit("\xf3\x0f\x5c\xc8")
emit("\xf3\x0f\x59\xcc")
emit_jcc("\xe9", "update_tracking")
mark("decay_tracking")
emit("\x0f\x57\xc9")
mark("update_tracking")
emit("\xf3\x0f\x10\x15" ..
displacement(8, runtime_tracking_correction))
emit("\x0f\x28\xe1")
emit("\xf3\x0f\x59\xe4")
emit("\x0f\x28\xea")
emit("\xf3\x0f\x59\xed")
emit("\x0f\x2f\xe5")
emit_jcc("\x0f\x86", "release_tracking")
emit("\xb8\x9a\x99\x19\x3e")
emit_jcc("\xe9", "tracking_rate_ready")
mark("release_tracking")
emit("\xb8\xcd\xcc\x4c\x3d")
mark("tracking_rate_ready")
emit("\xf3\x0f\x5c\xca")
emit("\x66\x0f\x6e\xd8")
emit("\xf3\x0f\x59\xcb")
emit("\xf3\x0f\x58\xd1")
emit("\xf3\x0f\x11\x15" ..
displacement(8, runtime_tracking_correction))
emit("\xb8\x00\x00\x40\x3f")
emit("\x66\x0f\x6e\xc8")
emit("\xf3\x0f\x59\xd1")
emit("\xf3\x0f\x58\xc2")
emit("\xf3\x0f\x11\x06")
emit("\xf3\x41\x0f\x10\x40\x4c")
emit("\xf3\x0f\x11\x46\x0c")
emit("\xf3\x41\x0f\x10\x40\x50")
emit("\xf3\x0f\x11\x46\x10")
emit("\xf3\x41\x0f\x10\x40\x54")
emit("\xf3\x0f\x5c\x05" .. displacement(8, runtime_low_position_inset))
emit("\xf3\x0f\x11\x46\x14")
emit("\xf3\x0f\x10\x46\x30")
emit("\xb8\xcd\xcc\x4c\x3e")
emit("\x66\x0f\x6e\xc8")
emit("\xf3\x0f\x5c\xc1")
emit("\xf3\x0f\x11\x46\x30")
emit("\xc7\x46\x34\x66\x66\x66\x3f")
emit("\x48\x8b\xcb")
emit("\x48\xb8" .. memory.pack("u64", addr_number(base) + real.low_finish))
emit("\xff\xd0")
emit("\x48\x83\xc4\x28")
emit("\x5e")
emit("\x5b")
emit("\xc3")
for _, fixup in ipairs(fixups) do
local target = labels[fixup.label]
if not target then error("missing native bridge label") end
local relative = target - fixup.finish
local packed = memory.pack("i32", relative)
code = code:sub(1, fixup.pos - 1) .. packed ..
code:sub(fixup.pos + 4)
end
local trace_code = ""
local function trace_emit(bytes) trace_code = trace_code .. bytes end
local function trace_displacement(size, target)
local result = rip_displacement(trace_code_addr + #trace_code,
size, target)
if not result then error("native evaluator trace is outside RIP range") end
return result
end
trace_emit("\x89\x35" .. trace_displacement(6, runtime_gate))
trace_emit("\xf3\x0f\x11\x35" .. trace_displacement(8, runtime_ball_a))
trace_emit("\xf3\x0f\x11\x3d" .. trace_displacement(8, runtime_ball_b))
trace_emit("\xf3\x0f\x10\x45\x10")
trace_emit("\xf3\x0f\x11\x05" .. trace_displacement(8, runtime_pitch_a))
trace_emit("\xf3\x0f\x10\x45\x1c")
trace_emit("\xf3\x0f\x11\x05" .. trace_displacement(8, runtime_pitch_b))
trace_emit("\xff\x05" .. trace_displacement(6, runtime_trace_count))
trace_emit(STATE_TRACE_ORIGINAL)
trace_emit(absolute_jump(addr_number(state_hook_addr) +
#STATE_TRACE_ORIGINAL))
local final_code = ""
local final_labels = {}
local final_fixups = {}
local function final_emit(bytes) final_code = final_code .. bytes end
local function final_mark(name) final_labels[name] = #final_code end
local function final_displacement(size, target)
local result = rip_displacement(final_code_addr + #final_code,
size, target)
if not result then error("native entry alignment is outside RIP range") end
return result
end
local function final_emit_jcc(opcode, label)
local start = #final_code
final_emit(opcode .. "\x00\x00\x00\x00")
final_fixups[#final_fixups + 1] = {
pos = start + #opcode + 1,
finish = start + #opcode + 4,
label = label,
}
end
local function capture_entry_target(offset, target)
if offset == 0 then
final_emit("\xf3\x41\x0f\x10\x07")
else
final_emit("\xf3\x41\x0f\x10\x47" .. string.char(offset))
end
final_emit("\xf3\x0f\x11\x05" .. final_displacement(8, target))
end
local function restore_entry_target(offset, target)
final_emit("\xf3\x0f\x10\x05" .. final_displacement(8, target))
if offset == 0 then
final_emit("\xf3\x41\x0f\x11\x07")
else
final_emit("\xf3\x41\x0f\x11\x47" .. string.char(offset))
end
end
local function capture_high_target(offset, target)
capture_entry_target(offset, target)
end
local function damp_high_target(offset, target)
if offset == 0 then
final_emit("\xf3\x41\x0f\x10\x07")
else
final_emit("\xf3\x41\x0f\x10\x47" .. string.char(offset))
end
final_emit("\xf3\x0f\x5c\x05" .. final_displacement(8, target))
final_emit("\xf3\x0f\x59\x05" ..
final_displacement(8, runtime_high_track_alpha))
final_emit("\xf3\x0f\x58\x05" .. final_displacement(8, target))
final_emit("\xf3\x0f\x11\x05" .. final_displacement(8, target))
if offset == 0 then
final_emit("\xf3\x41\x0f\x11\x07")
else
final_emit("\xf3\x41\x0f\x11\x47" .. string.char(offset))
end
end
final_emit("\x80\x3d" ..
final_displacement(7, runtime_enabled) .. "\x00")
final_emit_jcc("\x0f\x84", "camera_dispatch")
final_emit("\x8b\x45\x08")
final_emit("\x83\xf8\x03")
final_emit_jcc("\x0f\x84", "supported_output")
final_emit("\x83\xf8\x06")
final_emit_jcc("\x0f\x85", "camera_dispatch")
final_mark("supported_output")
final_emit("\x8b\x05" .. final_displacement(6, runtime_state))
final_emit("\x83\xf8\x00")
final_emit_jcc("\x0f\x84", "normal_output")
final_emit("\x83\xf8\x04")
final_emit_jcc("\x0f\x84", "high_output")
final_emit("\x89\x05" ..
final_displacement(6, runtime_entry_previous_state))
final_emit_jcc("\xe9", "camera_dispatch")
final_mark("normal_output")
capture_entry_target(0x00, addr_number(base) + real.wide_x)
capture_entry_target(0x04, addr_number(base) + real.wide_y)
capture_entry_target(0x08, addr_number(base) + real.wide_z)
final_emit("\x48\x8b\x05" .. final_displacement(7, addr_number(base) + real.now))
final_emit("\x48\x89\x05" .. final_displacement(7, addr_number(base) + real.wide_time))
final_emit("\xc7\x05" .. final_displacement(10, addr_number(base) + real.wide_valid) .. "\x01\x00\x00\x00")
capture_entry_target(0x00, runtime_entry_target_x)
capture_entry_target(0x04, runtime_entry_target_y)
capture_entry_target(0x08, runtime_entry_target_z)
final_emit("\xc7\x05" ..
final_displacement(10, runtime_entry_previous_state) ..
"\x00\x00\x00\x00")
final_emit("\x51\x52\x48\x83\xec\x20\x48\x8b\xcd\x49\x8b\xd7")
final_emit("\xe8" .. final_displacement(5, addr_number(base) + real.glide_code))
final_emit("\x48\x83\xc4\x20\x5a\x59")
final_emit_jcc("\xe9", "camera_dispatch")
final_mark("high_output")
final_emit("\x83\x3d" .. final_displacement(7,
addr_number(base) + real.preset) .. "\x01")
final_emit_jcc("\x0f\x85", "pes_high_output")
final_emit("\x51\x52\x48\x83\xec\x20\x48\x8b\xcd\x49\x8b\xd7")
final_emit("\xe8" .. final_displacement(5, addr_number(base) + real.style))
final_emit("\xe8" .. final_displacement(5, addr_number(base) + real.sp_frame_code))
final_emit("\x48\x83\xc4\x20\x5a\x59")
final_emit("\xc7\x05" .. final_displacement(10, runtime_entry_previous_state) ..
"\xff\xff\xff\xff")
final_emit_jcc("\xe9", "camera_dispatch")
final_mark("pes_high_output")
final_emit("\xf3\x41\x0f\x10\x47\x30")
final_emit("\xf3\x0f\x59\x05" .. final_displacement(8, addr_number(base) + real.lg_far))
final_emit("\xf3\x0f\x5f\x05" .. final_displacement(8, addr_number(base) + real.lg_far + 4))
final_emit("\xf3\x0f\x5d\x05" .. final_displacement(8, addr_number(base) + real.lg_far + 8))
final_emit("\xf3\x41\x0f\x11\x47\x30")
final_emit("\x83\x3d" ..
final_displacement(7, runtime_entry_previous_state) .. "\x04")
final_emit_jcc("\x0f\x84", "damp_high_output")
capture_high_target(0x00, runtime_high_target_x)
capture_high_target(0x04, runtime_high_target_y)
capture_high_target(0x08, runtime_high_target_z)
final_emit_jcc("\xe9", "mark_high_output")
final_mark("damp_high_output")
damp_high_target(0x00, runtime_high_target_x)
damp_high_target(0x04, runtime_high_target_y)
damp_high_target(0x08, runtime_high_target_z)
final_mark("mark_high_output")
final_emit("\xc7\x05" ..
final_displacement(10, runtime_entry_previous_state) ..
"\x04\x00\x00\x00")
final_mark("camera_dispatch")
final_emit("\x51\x52\x48\x83\xec\x20\x48\x8b\xcd\x49\x8b\xd7")
final_emit("\xe8" .. final_displacement(5, addr_number(base) + real.prepare_code))
final_emit("\x48\x83\xc4\x20\x5a\x59")
final_emit("\x8b\x45\x08")
final_emit("\x83\xf8\x02")
final_emit_jcc("\x0f\x85", "camera_four")
final_emit("\x41\xc7\x47\x34\x00\x00\x70\x42")
final_emit_jcc("\xe9", "final_return")
final_mark("camera_four")
final_emit("\x83\xf8\x04")
final_emit_jcc("\x0f\x85", "camera_three")
final_emit("\x41\xc7\x47\x34\x00\x00\xa0\x41")
final_emit_jcc("\xe9", "final_return")
final_mark("camera_three")
final_emit("\x83\xf8\x03")
final_emit_jcc("\x0f\x84", "final_return")
final_emit("\x41\xc7\x47\x34\x66\x66\x66\x3f")
final_mark("final_return")
final_emit("\x51\x52\x48\x83\xec\x20\x48\x8b\xcd\x49\x8b\xd7")
final_emit("\xe8" .. final_displacement(5, addr_number(base) + real.cf_code))
final_emit("\x48\x83\xc4\x20\x5a\x59")
final_emit("\x83\x3d" .. final_displacement(7,
addr_number(base) + real.handoff_ready) .. "\x01")
final_emit_jcc("\x0f\x85", "native_final_return")
final_emit(absolute_jump(addr_number(base) + real.cleanup_code))
final_mark("native_final_return")
final_emit(absolute_jump(addr_number(final_hook_addr) + 0x2e))
for _, fixup in ipairs(final_fixups) do
local target = final_labels[fixup.label]
if not target then error("missing native entry-alignment label") end
local relative = target - fixup.finish
local packed = memory.pack("i32", relative)
final_code = final_code:sub(1, fixup.pos - 1) .. packed ..
final_code:sub(fixup.pos + 4)
end
local live_code, live_fixups = "", {}
local function live_emit(bytes) live_code = live_code .. bytes end
local function live_disp(size, target)
local result = rip_displacement(live_code_addr + #live_code, size, target)
if not result then error("live ball sampler is outside RIP range") end
return result
end
local function live_invalid(opcode)
local start = #live_code
live_emit(opcode .. "\x00\x00\x00\x00")
live_fixups[#live_fixups + 1] = start
end
live_emit("\xc7\x05" .. live_disp(10, runtime_live_ball_valid) .. "\x00\x00\x00\x00")
live_emit("\x48\x8b\x83\x48\x01\x00\x00")
live_emit("\x48\x3d\x00\x00\x01\x00")
live_invalid("\x0f\x86")
live_emit("\xf3\x0f\x10\x88\x88\x00\x00\x00")
live_emit("\xf3\x0f\x10\x90\x90\x00\x00\x00")
live_emit("\x0f\x2e\xc9")
live_invalid("\x0f\x8a")
live_emit("\x0f\x2e\xd2")
live_invalid("\x0f\x8a")
live_emit("\xb8\x00\x00\x00\x43\x66\x0f\x6e\xd8")
live_emit("\x0f\x2f\xcb")
live_invalid("\x0f\x87")
live_emit("\x0f\x2f\xd3")
live_invalid("\x0f\x87")
live_emit("\xb8\x00\x00\x00\xc3\x66\x0f\x6e\xd8")
live_emit("\x0f\x2f\xcb")
live_invalid("\x0f\x82")
live_emit("\x0f\x2f\xd3")
live_invalid("\x0f\x82")
live_emit("\xf3\x0f\x11\x0d" .. live_disp(8, runtime_live_ball_a))
live_emit("\xf3\x0f\x11\x15" .. live_disp(8, runtime_live_ball_b))
live_emit("\xc7\x05" .. live_disp(10, runtime_live_ball_valid) .. "\x01\x00\x00\x00")
local live_return = #live_code
live_emit("\xc3")
for _, start in ipairs(live_fixups) do
live_code = live_code:sub(1, start + 2) ..
memory.pack("i32", live_return - (start + 6)) ..
live_code:sub(start + 7)
end
local image = HEADER
image = image .. string.rep("\x90", BRIDGE_CODE_OFFSET - #image) .. code
if #image > TRACE_CODE_OFFSET then
error("native Broadcast bridge overlaps evaluator trace")
end
image = image .. string.rep("\x90", TRACE_CODE_OFFSET - #image) ..
trace_code
if #image > ENABLED_OFFSET then
error("native evaluator trace overlaps status block")
end
image = image .. string.rep("\x90", ENABLED_OFFSET - #image)
image = image .. string.char(cfg.enabled and 1 or 0) .. "\x00\x00\x00"
image = image .. memory.pack("u32", 0xffffffff)
image = image .. memory.pack("u32", 0xffffffff)
image = image .. memory.pack("u32", 0)
image = image .. memory.pack("u32", 0)
image = image .. memory.pack("u32", 0)
image = image .. memory.pack("u64", 0)
image = image .. memory.pack("u32", 0)
image = image .. memory.pack("u32", 0)
image = image .. memory.pack("f", 0) .. memory.pack("f", 0)
image = image .. memory.pack("u64", 0)
image = image .. memory.pack("f", 0) .. memory.pack("f", 0)
image = image .. memory.pack("f", 0)
image = image .. memory.pack("u32", 0xffffffff)
image = image .. memory.pack("u32", 0xffffffff)
image = image .. memory.pack("u32", 0)
image = image .. memory.pack("f", 0) .. memory.pack("f", 0)
image = image .. memory.pack("f", 0)
image = image .. memory.pack("f", 0) .. memory.pack("f", 0)
image = image .. memory.pack("f", 0) .. memory.pack("f", 0.40)
image = image .. memory.pack("f", 0) .. memory.pack("f", 0)
image = image .. memory.pack("u32", 0)
if #image > LIVE_BALL_CODE_OFFSET then error("status overlaps live ball sampler") end
if #image ~= LOW_POSITION_INSET_OFFSET then error("low position field is misaligned") end
image = image .. memory.pack("f", low_positions[cfg.low_position].inset)
if #image ~= guard.enabled then error("clear-view data misaligned") end
image = image .. memory.pack("u32", cfg.clear_view and 1 or 0)
image = image .. string.rep("\x00", guard.slots - #image)
image = image .. memory.pack("u64", addr_number(wrapper_entry) + SP2.G(0x2e4e888))
image = image .. memory.pack("u64", addr_number(wrapper_entry) + SP2.G(0x1d9cb58))
image = image .. memory.pack("u64", addr_number(table_addr))
for _, v in ipairs({128, -128, 0.0001, 4, 0.65, 0.45}) do
image = image .. memory.pack("f", v)
end
if #image ~= guard.player_prevented then
error("player safeguard counter is misaligned")
end
image = image .. string.rep("\x00", guard.last_variant + 4 - #image)
image = image .. string.rep("\0", LIVE_BALL_CODE_OFFSET - #image) .. live_code
if #image > guard.code then error("live ball sampler overlaps clear-view helper") end
image = image .. string.rep("\x90", guard.code - #image) .. build_clear_guard(base)
if #image > guard.player_code then error("clear-view helper overlaps player guard") end
image = image .. string.rep("\x90", guard.player_code - #image) ..
build_player_motion_guard(base, wrapper_entry + SP2.G(SET_MOTION_DELTA))
if #image > guard.early_code then error("late guard overlaps early guard") end
image = image .. string.rep("\x90", guard.early_code - #image) ..
build_early_motion_guard(base, wrapper_entry)
if #image > real.preset then error("native guards overlap broadcast data") end
image = image .. string.rep("\x90", real.preset - #image)
image = image .. string.rep("\0", real.policy - #image)
image = image .. build_broadcast_policy(addr_number(base), guard.code)
if #image > real.style then error("broadcast policy overlaps style by " .. (#image - real.style)) end
image = image .. string.rep("\x90", real.style - #image)
image = image .. build_broadcast_style(addr_number(base), STATE_OFFSET)
if #image > real.low_finish then error("broadcast style overlaps low finish") end
image = image .. string.rep("\x90", real.low_finish - #image)
image = image .. "\x48\x83\xec\x28\x48\x89\x54\x24\x20\x48\x8b\xd6\xe8" ..
memory.pack("i32", real.style - real.low_finish - 17) .. "\xe8" ..
memory.pack("i32", real.sp_frame_code - real.low_finish - 22) ..
"\x48\x8b\x54\x24\x20\x48\x83\xc4\x28" ..
absolute_jump(addr_number(updater_addr))
if #image > FINAL_CODE_OFFSET then error("broadcast style overlaps final output") end
image = image .. string.rep("\x90", FINAL_CODE_OFFSET - #image) .. final_code
local prepare, cleanup, handoff = build_broadcast_handoff(addr_number(base), addr_number(final_hook_addr))
if #image > real.cleanup_code then error("final output overlaps native cleanup") end
image = image .. string.rep("\x90", real.cleanup_code - #image) .. cleanup
if #image > real.prepare_code then error("native cleanup overlaps handoff preparation") end
image = image .. string.rep("\x90", real.prepare_code - #image) .. prepare
if #image > real.clock_code then error("handoff preparation overlaps precise clock") end
image = image .. string.rep("\x90", real.clock_code - #image) ..
build_broadcast_clock(addr_number(base))
if #image > real.handoff_code then error("precise clock overlaps handoff") end
image = image .. string.rep("\x90", real.handoff_code - #image) .. handoff
if #image > real.cu_chance then error("handoff overlaps the 0.9.21 data block") end
image = image .. string.rep("\x90", real.cu_chance - #image)
image = image .. string.rep("\0", real.sp_code - #image) .. build_setpiece(addr_number(base))
if #image > real.cf_code then error("director overlaps its spare block") end
image = image .. string.rep("\x90", real.cf_code - #image) .. SP2.build_cfilter(addr_number(base))
if #image > real.tk_code then error("the clean-cut filter overlaps the holder hook") end
image = image .. string.rep("\x90", real.tk_code - #image) .. SP2.build_holder_hook(addr_number(base))
if #image > real.lv_speed then error("the holder hook overlaps the clean-cut helper") end
image = image .. string.rep("\x90", real.lv_speed - #image) .. SP2.build_lvhelp(addr_number(base))
if #image > real.sp_frame_code then error("the clean-cut helper overlaps the set-piece framing") end
image = image .. string.rep("\x90", real.sp_frame_code - #image) .. build_setpiece_frame(addr_number(base))
if #image > real.ext_code then error("set-piece framing overlaps the extension") end
image = image .. string.rep("\x90", real.ext_code - #image) .. ext_code
if #image > real.glide_code then error(string.format("the extension overlaps the glide (%d bytes over)", #image - real.glide_code)) end
image = image .. string.rep("\x90", real.glide_code - #image) .. build_glide(addr_number(base))
if #image > real.fz_code then error("the glide overlaps the delivery zoom") end
image = image .. string.rep("\x90", real.fz_code - #image) .. SP2.build_fz(addr_number(base))
if #image > real.hz_code then error("the delivery zoom overlaps the level horizon") end
image = image .. string.rep("\x90", real.hz_code - #image) .. SP2.build_hz(addr_number(base))
if #image > real.nb_code then error("the level horizon overlaps the no-blending switch") end
image = image .. string.rep("\x90", real.nb_code - #image) .. SP2.build_nb(addr_number(base))
if #image > real.aiw_code then error("the no-blending switch overlaps the CPU set-piece wait") end
image = image .. string.rep("\x90", real.aiw_code - #image) .. SP2.build_aiw(addr_number(base))
if #image > real.fguard_code then error("the CPU set-piece wait overlaps the face guard") end
image = image .. string.rep("\x90", real.fguard_code - #image) .. SP2.build_fguard(addr_number(base))
if #image > real.ch_code then error("the face guard overlaps the close-up hold") end
image = image .. string.rep("\x90", real.ch_code - #image) .. SP2.build_ch(addr_number(base))
if #image > real.oc_code then error("the close-up hold overlaps your own corners' switch") end
image = image .. string.rep("\x90", real.oc_code - #image) .. SP2.build_oc(addr_number(base))
if #image > real.fr_save then error("your own corners' switch overlaps the picture kept") end
image = image .. string.rep("\x90", real.fr_save - #image) .. SP2.build_fr_save(addr_number(base))
if #image > real.fr_load then error("the picture kept overlaps its put-back") end
image = image .. string.rep("\x90", real.fr_load - #image) .. SP2.build_fr_load(addr_number(base))
if #image > real.xe_code then error("your own corners' switch overlaps the loose-ball check") end
image = image .. string.rep("\x90", real.xe_code - #image) .. SP2.build_xe(addr_number(base))
if #image > real.xo_code then error("the loose-ball check overlaps the own set-piece check") end
image = image .. string.rep("\x90", real.xo_code - #image) .. SP2.build_xo(addr_number(base))
if #image > real.sp_views then error("the game hooks overlap the view table") end
image = image .. string.rep("\x90", real.sp_views - #image) .. setpiece_view_table()
if #image > real.tc_code then error("the view table overlaps the touches") end
image = image .. string.rep("\x90", real.tc_code - #image) .. SP2.build_tc(addr_number(base))
if #image > real.tc_data then error("the touches overlap their data") end
image = image .. string.rep("\x90", real.tc_data - #image) .. string.rep("\0", real.rp_pp - real.tc_data)
if #image > real.rp_pp then error("the touches' data overlaps the replays' cameras' settings") end
image = image .. string.rep("\0", real.credit - real.rp_pp)
if #image > real.credit then error("the view table overlaps the credit") end
image = image .. string.rep("\x90", real.credit - #image) .. m.credit
if #image > real.fr_last then error("the credit overlaps the last picture") end
image = image .. string.rep("\x90", real.fr_last - #image)
if #image > real.csn_code then error("the last picture's data overlaps the celebration scene") end
image = image .. string.rep("\0", real.csn_code - #image) .. SP2.build_csn(addr_number(base))
if #image > real.mp_code then error("the celebration scene overlaps the halfway camera's pass check") end
image = image .. string.rep("\0", real.mp_code - #image) .. SP2.build_mp(addr_number(base))
if #image > real.rp_code then error("the halfway camera's pass check overlaps the replays") end
image = image .. string.rep("\0", real.rp_code - #image) .. SP2.build_rp(addr_number(base))
if #image > real.rp_gw then error("the replays overlap their goal cameras' data") end
image = image .. string.rep("\0", real.sm_code - #image) .. SP2.build_sm_f(addr_number(base))
if #image > real.sm_a_code then error("the stadium switch overlaps its mask check") end
image = image .. string.rep("\x90", real.sm_a_code - #image) .. SP2.build_sm_a(addr_number(base))
if #image > real.sm_b_code then error("the stadium mask check overlaps its part update") end
image = image .. string.rep("\x90", real.sm_b_code - #image) .. SP2.build_sm_b(addr_number(base))
if #image > real.sm_on then error("the stadium code overlaps its data") end
image = image .. string.rep("\0", real.lg_far - #image) .. memory.pack("f", 0.5) .. memory.pack("f", 0.055) .. memory.pack("f", 1.2)
if #image > CAVE_SIZE then error("native helpers exceed code allocation") end
image = image .. string.rep("\0", CAVE_SIZE - #image)
return image
end
local function prepare_broadcast_clock()
local value = ffi.new("int64_t[1]")
if ffi.C.QueryPerformanceFrequency(value) == 0 then
error("Real Broadcast high-resolution clock frequency unavailable; no hooks installed")
end
local frequency = tonumber(value[0])
local pointer = tonumber(ffi.cast("uint64_t", ffi.C.QueryPerformanceCounter))
if not frequency or frequency <= 0 or frequency > 9007199254740991 or
not pointer or pointer <= 0x10000 or
ffi.C.QueryPerformanceCounter(value) == 0 or tonumber(value[0]) < 0 then
error("Real Broadcast high-resolution clock validation failed; no hooks installed")
end
return { pointer = pointer, frequency = frequency }
end
SP2.face_sites = {
{ -0x1ad0bd, "\x48\x8b\x07\x48\x8b\xcf\x8b\x9e\x20\x04\x00\x00\xff\x50\x30\xc6\x44\x24\x28\x00\x3b\xeb\x44\x89\x74\x24\x20",
0x13, "\0", "\1" },
{ -0x1ad23c, "\x44\x0f\xb6\x8e\xe6\x27\x00\x00\x0f\x28\xd0\xc6\x44\x24\x28\x00", 0x0f, "\0", "\1" },
{ 0x7faf5, "\x40\x38\xbe\x7c\x13\x00\x00\x0f\x85\xb6\x00\x00\x00\x83\xbe\x68\x11\x00\x00\x09", 0x08, "\x85", "\x83" },
{ 0x7fc05, "\x3b\x6b\x18\x74\x09\x83\xbe\x68\x11\x00\x00\x09\x75\x3e", 0x0d, "\x3e", "\0" },
}
SP2.aiw_sig = "\x48\x8b\xc8\x83\x38\x37\x74\x0c\x8b\x83\x98\x11\x00\x00\x2b\x41\x08\x89\x45\x40"
function SP2.sig_at(addr, pat)
local want = {}
for b in pat:gmatch("%S+") do want[#want + 1] = b end
local cur = safe_read(addr, #want)
if not cur then return false end
for i, b in ipairs(want) do
if b ~= "??" and cur:byte(i) ~= tonumber(b, 16) then return false end
end
return true
end
SP2.face_rt = {
eval = { 0x1613df0, "40 53 48 83 ec 30 48 8b d9 0f 29 74 24 20 48 8b 09 0f 28 f1 e8 ?? ?? ?? ?? 48 8b 4b 08 0f 28 ce e8 ?? ?? ?? ?? 48 8b 4b 10 0f 28 ce e8 ?? ?? ?? ?? 48 8b 0b 48 8b 01 ff 50 38" },
push = { 0x16197c0, "48 85 d2 74 50 48 89 5c 24 08 48 89 74 24 10 57 48 83 ec 20 48 83 b9 48 01 00 00 00 41 8b f0 48 8b fa 48 8b d9 74 1f 48 8b 01 ff 50 10 84 c0 74 15 48 8b 93 48 01 00 00 45 33 c9 44 8b c6 48 8b cf e8 ?? ?? ?? ??" },
send = { 0x16165c0, "48 89 5c 24 18 44 88 4c 24 20 48 89 54 24 10 48 89 4c 24 08 55 56 57 41 54 41 55 41 56 41 57 48 83 ec 40 48 8b f1 33 db 48 8b 49 40 45 8b e8 48 85 c9 0f 84 ?? ?? ?? ?? 4c 8b 26 4d 85 e4 0f 84 ?? ?? ?? ?? e8 ?? ?? ?? ?? 49 8b cc 48 89 44 24 20 48 8b e8 e8 ?? ?? ?? ?? 48 85 ed 0f 84 ?? ?? ?? ?? 4c 63 f8 8b fb 85 c0 0f 8e ?? ?? ?? ?? 8b eb 8b f3 48 8b 5c 24 20 0f 1f 84 00 00 00 00 00 4c 8b 73 10 41 8d 45 ff 4c 03 f5 83 f8 01 76 23 45 33 c9 4d 8d 46 10 8b d7 49 8b cc e8 ?? ?? ?? ?? 45 33 c9 4d 8b c6 8b d7 49 8b cc e8 ?? ?? ?? ?? eb 5e 48 8d 15 ?? ?? ?? ?? 8b 84 16 ?? ?? ?? ?? 41 89 46 10 8b 84 16 ?? ?? ?? ?? 41 89 06" },
gett = { 0x125b360, "48 8b 81 88 00 00 00 44 8b d2 4d 03 d2 48 8b 50 50 42 0f 28 0c d2 45 84 c9 74 0e 48 8b 81 10 01 00 00 0f 58 88 d0 00 00 00 f2 41 0f 11 08 66 0f 73 d9 08 66 41 0f 7e 48 08 41 c7 40 0c 00 00 80 3f c3" },
getr = { 0x125b3b0, "4c 8b dc 55 49 8d 6b a1 48 81 ec f0 00 00 00 48 8b 05 ?? ?? ?? ?? 48 33 c4 48 89 45 a7 4c 8b d1 45 84 c9 0f 84 92 03 00 00" },
getr2 = { 0x125b3b0 + 0x3bb, "49 8b 42 20 8b ca 48 03 c9 0f 10 04 c8 41 0f 11 00" },
count = { 0x12598e0, "48 8b 81 00 01 00 00 48 8b 48 20 48 85 c9 75 06 33 c0 8b 40 58 c3 8b 81 f8 00 00 00 c3" },
clip = { 0x1259900, "48 8b c1 39 51 78 77 04 83 c8 ff c3 48 8b 80 80 00 00 00 8b ca 8b 04 88 c3" },
unpause = { 0x1259fe0, "40 57 48 83 ec 30 48 c7 44 24 20 fe ff ff ff 48 89 5c 24 48 0f b6 fa 48 8b d9 f6 81 48 01 00 00 01 0f 85 ?? ?? ?? ?? 8b 81 7c 01 00 00 d1 e8 24 01 84 d2 0f 85 ?? ?? ?? ?? 84 c0 0f 85 ?? ?? ?? ?? 48 8b 91 88 00 00 00 48 8b 42 10 8b 48 40 c1 e9 0a f6 c1 01 0f 84 ?? ?? ?? ?? 81 60 40 ff fb ff ff" },
}
SP2.face_gac = { vt = 0x2215050, pre = 0x12599b0, eval = 0x125b120 }
function SP2.face_routines(we, cave, g_site, g_cur)
local function call_to(at) return at + 5 + memory.unpack("i32", safe_read(at + 1, 4)) end
local R = SP2.face_rt
for _, k in ipairs({ "eval", "push", "send", "gett", "getr", "getr2", "count", "clip", "unpause" }) do
if not SP2.sig_at(we + SP2.G(R[k][1]), R[k][2]) then return false end
end
local G = SP2.face_gac
if read_u64(we + SP2.G(G.vt) + 0x10) ~= we + SP2.G(G.pre) or
read_u64(we + SP2.G(G.vt) + 0x38) ~= we + SP2.G(G.eval) then return false end
if g_cur:sub(13, 22) ~= "\x48\x8b\x8b\x38\x09\x00\x00\x0f\x57\xc9" or g_cur:byte(23) ~= 0xe8 or
g_cur:sub(28, 44) ~= "\x48\x8b\x93\x38\x09\x00\x00\x45\x33\xc0\x48\x8b\x8b\xd0\x07\x00\x00" or
g_cur:byte(45) ~= 0xe8 or g_cur:sub(50, 51) ~= "\xeb\x0b" or
call_to(g_site + 0x16) ~= we + SP2.G(R.eval[1]) or call_to(g_site + 0x2c) ~= we + SP2.G(R.push[1]) then
return false
end
local send = we + SP2.G(R.send[1])
if call_to(we + SP2.G(R.push[1]) + 0x41) ~= send or call_to(send + 0x54) ~= we + SP2.G(R.count[1]) or
call_to(send + 0x9c) ~= we + SP2.G(R.gett[1]) or call_to(send + 0xac) ~= we + SP2.G(R.getr[1]) then
return false
end
local image = send + 0xba + memory.unpack("i32", safe_read(send + 0xb6, 4))
local ttab = image + memory.unpack("i32", safe_read(send + 0xbd, 4))
local rtab = image + memory.unpack("i32", safe_read(send + 0xc8, 4))
if not safe_read(ttab, 0x200) or not safe_read(rtab, 0x200) then return false end
for _, e in ipairs({ { "eval", real.fg_eval }, { "push", real.fg_push }, { "gett", real.fg_gett },
{ "getr", real.fg_getr }, { "count", real.fg_count }, { "clip", real.fg_clip }, { "unpause", real.fg_unpause } }) do
memory.write(cave + e[2], memory.pack("u64", we + SP2.G(R[e[1]][1])))
end
memory.write(cave + real.fg_gac_vt, memory.pack("u64", we + SP2.G(G.vt)))
memory.write(cave + real.fg_ttab, memory.pack("u64", ttab) .. memory.pack("u64", rtab))
return true
end
function SP2.bind_game(wrapper_entry)
local we = addr_number(wrapper_entry)
local cave = addr_number(cave_addr)
local addrs = {}
for i, f in ipairs(SP2.face_sites) do
local cur = safe_read(we + SP2.G(f[1]), #f[2])
local on_sig = f[2]:sub(1, f[3]) .. f[5] .. f[2]:sub(f[3] + 2)
if cur ~= f[2] and cur ~= on_sig then addrs = nil; break end
addrs[i] = we + SP2.G(f[1]) + f[3]
end
if addrs then
local g_site = we + SP2.G(0x7fc13)
local g_orig = "\x48\x8b\x8b\x38\x09\x00\x00\xe8" .. memory.pack("i32", (we + SP2.G(0x1614dc0)) - (g_site + 12))
local g_patch = "\x48\xb8" .. memory.pack("u64", cave + real.fguard_code) .. "\xff\xe0"
local g_code = SP2.build_fguard(cave)
local g_cur = safe_read(g_site, 0x3e)
if not g_cur or not SP2.face_routines(we, cave, g_site, g_cur) or
(g_cur:sub(1, 12) ~= g_orig and g_cur:sub(1, 12) ~= g_patch) then
for i, f in ipairs(SP2.face_sites) do
if safe_read(addrs[i], 1) ~= f[4] then memory.write(addrs[i], f[4]) end
end
if g_cur and g_cur:sub(1, 12) == g_patch then memory.write(g_site, g_orig) end
addrs = nil
else
if g_cur:sub(1, 12) == g_patch and safe_read(cave + real.fguard_code, #g_code) ~= g_code then
memory.write(g_site, g_orig)
g_cur = g_orig
end
memory.write(cave + real.fg_apply, memory.pack("u64", we + SP2.G(0x1614dc0)))
memory.write(cave + real.fg_join, memory.pack("u64", g_site + 0x3e))
if safe_read(cave + real.fguard_code, #g_code) ~= g_code then memory.write(cave + real.fguard_code, g_code) end
if g_cur:sub(1, 12) ~= g_patch then memory.write(g_site, g_patch) end
if safe_read(g_site, 12) ~= g_patch then addrs = nil end
end
end
SP2.face_addr = addrs
SP2.aiw_on = false
local site = we + SP2.G(0x18904bb)
local cur = safe_read(site, 20)
local patch = "\x48\xb8" .. memory.pack("u64", cave + real.aiw_code) .. "\xff\xe0"
local code = SP2.build_aiw(cave)
if cur and cur:sub(1, 8) == SP2.aiw_sig:sub(1, 8) and
(cur:sub(9) == SP2.aiw_sig:sub(9) or cur:sub(9) == patch) then
if cur:sub(9) == patch and safe_read(cave + real.aiw_code, #code) ~= code then
memory.write(site + 8, SP2.aiw_sig:sub(9))
cur = SP2.aiw_sig
end
memory.write(cave + real.aiw_back, memory.pack("u64", site + 20))
memory.write(cave + real.aiw_table, string.rep("\0", 32))
if safe_read(cave + real.aiw_code, #code) ~= code then memory.write(cave + real.aiw_code, code) end
if safe_read(cave + real.aiw_code, #code) == code then
if cur:sub(9) ~= patch then memory.write(site + 8, patch) end
SP2.aiw_on = safe_read(site + 8, 12) == patch
end
end
SP2.head_ok = false
local vt = 0
local vt_at, bone_at, copy_at = we + SP2.G(-0x1c53e8), we + SP2.G(0x160f9b0), we + SP2.G(0x14c703)
local vt_site = safe_read(vt_at, 10)
local bone = safe_read(bone_at, 0x36)
local copy = safe_read(copy_at, 11)
if vt_site and vt_site:sub(1, 3) == "\x48\x8d\x05" and vt_site:sub(8, 10) == "\x48\x89\x06" and
safe_read(we + SP2.G(0x18fba), 7) == "\x48\x89\x83\xd8\x07\x00\x00" and
safe_read(we + SP2.G(0x14be6e), 20) == "\x40\x38\xa9\xc8\x07\x00\x00\x0f\x84\xe0\x02\x00\x00\x48\x39\xa9\xd8\x07\x00\x00" and
bone and bone:sub(1, 28) == "\x33\xc0\x48\x89\x02\x89\x42\x08\x38\x81\x04\x0a\x00\x00\x74\x3b\x41\x83\xf8\x13\x7d\x35\x49\x63\xc0\x4c\x8d\x05" and
bone:sub(33, 54) == "\x42\x80\x3c\x00\x00\x74\x24\x48\x8d\x04\x40\x48\x8d\x0c\x81\x48\x81\xc1\x38\x05\x00\x00" and
copy and copy:sub(1, 7) == "\x41\xb8\x0a\x00\x00\x00\xe8" and
copy_at + 11 + memory.unpack("i32", copy:sub(8, 11)) == bone_at then
local flag = safe_read(bone_at + 0x20 + memory.unpack("i32", bone:sub(29, 32)) + 10, 1)
if flag and flag ~= "\0" then
vt = vt_at + 7 + memory.unpack("i32", vt_site:sub(4, 7))
SP2.head_ok = true
end
end
memory.write(cave + real.anime_vtable, memory.pack("u64", vt))
memory.write(cave + real.hd_ok, memory.pack("u32", 0))
SP2.bind_holder_hook(we, cave)
SP2.sm_bind(we, cave)
if sider_ctx then
write_diagnostic(sider_ctx, string.format("stadium: the stands and roof on our pitch-level cameras %s",
SP2.sm_ok and "ready" or (SP2.sm_why or "UNAVAILABLE (bytes differ)")))
write_diagnostic(sider_ctx, string.format("game switches: faces in play %s, CPU set-piece wait %s, close-up head %s",
SP2.face_addr and "ready" or "UNAVAILABLE (bytes differ)", SP2.aiw_on and "ready" or "UNAVAILABLE (bytes differ)",
SP2.head_ok and "ready" or "UNAVAILABLE (layout differs)"))
write_diagnostic(sider_ctx, string.format("game cameras: recorder %s, your own corners %s, unblended cuts %s",
SP2.tk_ok and "ready" or "UNAVAILABLE (bytes differ)", SP2.oc and "ready" or "UNAVAILABLE (bytes differ)",
SP2.snap_ok and "ready" or "UNAVAILABLE (bytes differ)"))
end
end
SP2.tk_sig = "\x48\x8b\x01\x48\x8d\x15\x8c\x51\x94\x01\xff\x50\x20"
SP2.oc_p1 = "\x83\xf8\x04\x75\x43\x83\xfb\x0e\x0f\x84\x7b\x02\x00\x00"
SP2.oc_p2 = "\x83\xef\x03\x0f\x84\x0a\x01\x00\x00\x83\xef\x01\x0f\x84\xb2\x00\x00\x00\x83\xef\x01\x74\x5b"
SP2.snap_sig = "0f 2f 15 ?? ?? ?? ?? 73 15 80 3d ?? ?? ?? ?? 00 75 0c b2 01 48 8b cb e8 ?? ?? ?? ?? eb 11 33 d2 48 8b cb e8 ?? ?? ?? ?? c6 05 ?? ?? ?? ?? 00"
function SP2.snap_bind(site, cave)
local at, flag = site + 0x226, 0
if SP2.sig_at(at, SP2.snap_sig) then
local f1 = at + 9 + 7 + memory.unpack("i32", safe_read(at + 11, 4))
local f2 = at + 0x28 + 7 + memory.unpack("i32", safe_read(at + 0x2a, 4))
local thr = at + 7 + memory.unpack("i32", safe_read(at + 3, 4))
if f1 == f2 and safe_read(f1, 1) and safe_read(thr, 4) == memory.pack("f", 16) then flag = f1 end
end
memory.write(cave + real.cf_snap, memory.pack("u64", flag))
SP2.snap_ok = flag ~= 0
end
SP2.cam_lo, SP2.cam_hi, SP2.cam_oopd = 0x1d63960, 0x1d64c40, 0x1d64218
function SP2.bind_cam_range(we, cave, hooked)
local ok = hooked and true or false
for _, o in ipairs({ 0x1d63960, 0x1d64218, 0x1d64438, 0x1d64c38 }) do
local f = we and read_u64(we + SP2.G(o) + 0x20)
if not f or f < we - 0x2000000 or f > we + 0x3000000 then ok = false end
end
local t = memory.pack("u64", 0) .. string.rep("\255", 8) .. memory.pack("u64", 0)
if ok then
t = memory.pack("u64", we + SP2.G(SP2.cam_lo)) .. memory.pack("u64", we + SP2.G(SP2.cam_hi)) ..
memory.pack("u64", we + SP2.G(SP2.cam_oopd))
end
memory.write(cave + real.tk_plo, t)
memory.write(cave + real.tk_vip, memory.pack("u64", ok and (we + SP2.G(0x1d64438)) or 0))
SP2.villa_dof = not SP2.game.moved and safe_read(we + 0x10E22D1, 1) == "\xe9"
memory.write(cave + real.tk_nip_f, memory.pack("u32", 0))
SP2.cam_range_ok = ok
end
function SP2.aim_vts_bind(we)
SP2.aim_vts = {}
local moved = SP2.game and SP2.game.moved
for _, o in ipairs({ 0x1d63960, 0x1d639a8, 0x1d639f0, 0x1d63a38 }) do
if not moved or moved[o] then SP2.aim_vts[#SP2.aim_vts + 1] = we + SP2.G(o) end
end
end
function SP2.is_aim_cam(base)
local vt = read_u64(base + real.tk_vt)
if not vt or not SP2.aim_vts then return false end
for _, v in ipairs(SP2.aim_vts) do if v == vt then return true end end
return false
end
function SP2.bind_holder_hook(we, cave)
SP2.tk_ok = false
SP2.aim_vts_bind(we)
local site = we + SP2.G(0x160a0ba)
local cur = safe_read(site, 13)
local patch = "\x48\xb8" .. memory.pack("u64", cave + real.tk_code) .. "\xff\xe0\x90"
local code = SP2.build_holder_hook(cave)
local vts = { 0x230b5a0, 0x232e5b0, 0x232e608, 0x1d639a8 }
local ok_vt = true
for _, o in ipairs(vts) do
local f = read_u64(we + SP2.G(o) + 0x20)
if not f or f < we - 0x2000000 or f > we + 0x3000000 then ok_vt = false end
end
if cur and ok_vt and (cur == SP2.tk_sig or cur == patch) then
memory.write(cave + real.tk_on, string.rep("\0", 8))
memory.write(cave + real.tk_G, memory.pack("u64", site + 10 + memory.unpack("i32", SP2.tk_sig:sub(7, 10))))
memory.write(cave + real.tk_back, memory.pack("u64", site + 13))
local t = ""
for _, o in ipairs(vts) do t = t .. memory.pack("u64", we + SP2.G(o)) end
memory.write(cave + real.tk_vts, t)
local low = we + SP2.G(0x232e490)
local lf = read_u64(low + 0x20)
memory.write(cave + real.rp_vlow, memory.pack("u64", (lf and lf >= we - 0x2000000 and lf <= we + 0x3000000) and low or 0))
SP2.bind_cam_range(we, cave, false)
if safe_read(cave + real.tk_code, #code) ~= code then
if cur == patch then memory.write(site, SP2.tk_sig); cur = SP2.tk_sig end
memory.write(cave + real.tk_code, code)
end
if safe_read(cave + real.tk_code, #code) == code then
if cur ~= patch then memory.write(site, patch) end
SP2.tk_ok = safe_read(site, 13) == patch
end
end
SP2.bind_cam_range(we, cave, SP2.tk_ok)
SP2.snap_bind(site, cave)
SP2.dc_ptr = we + SP2.G(0x2f50560); SP2.g_ptr = we + SP2.G(0x2e4e5d8)
SP2.st_bind(we)
local p1, p2 = we + SP2.G(-0x2ba81), we + SP2.G(-0x2ae1a)
local c1, c2 = safe_read(p1, 14), safe_read(p2, 23)
local function same(c, sig, at, new)
return c == sig or c == sig:sub(1, at) .. new .. sig:sub(at + #new + 1)
end
local stub, ours = nil, false
local rel = cave + real.oc_code - (p2 + 18)
if rel >= -0x80000000 and rel <= 0x7fffffff then stub = memory.pack("i32", rel) end
if c2 and #c2 == 23 then
local t = p2 + 18 + memory.unpack("i32", c2:sub(15, 18))
ours = t >= cave and t < cave + CAVE_SIZE
end
SP2.oc_chained = false
if c2 and #c2 == 23 and c2:byte(1) == 0xe9 and c2:sub(6, 9) == "\x90\x90\x90\x90" then
c2 = SP2.oc_p2:sub(1, 9) .. c2:sub(10)
SP2.oc_chained = true
end
if c1 and c2 and same(c1, SP2.oc_p1, 8, "\x90\xe9") and (same(c2, SP2.oc_p2, 14, "\x4c\x01\x00\x00") or
(ours and c2:sub(1, 14) == SP2.oc_p2:sub(1, 14) and c2:sub(19) == SP2.oc_p2:sub(19))) then
local code = SP2.build_oc(cave)
if stub then
memory.write(cave + real.oc_flag, memory.pack("u32", 0))
memory.write(cave + real.oc_game, memory.pack("u64", p2 + 18 + 0x14c))
memory.write(cave + real.oc_corner, memory.pack("u64", p2 + 18 + 0xb2))
if safe_read(cave + real.oc_code, #code) ~= code then
if ours then memory.write(p2 + 14, "\xb2\x00\x00\x00") end
memory.write(cave + real.oc_code, code)
end
if safe_read(cave + real.oc_code, #code) ~= code then stub = nil end
end
SP2.oc = { { p1 + 8, "\x0f\x84", "\x90\xe9" }, { p2 + 14, "\xb2\x00\x00\x00", "\x4c\x01\x00\x00", stub } }
SP2.oc_set("game")
if SP2.oc_chained and sider_ctx then
write_diagnostic(sider_ctx, string.format("your own corners: the switch at 0x%x works behind " ..
"another module's jump at 0x%x (BroadCastCam's free kick / corner hook)", p2 + 14, p2))
end
else
SP2.oc = nil
end
SP2.ofk_bind(p2)
end
SP2.sm_fa, SP2.sm_fb, SP2.sm_ct = 0x1109f20, 0x110c810, 0x11067ef
SP2.sm_sig_a = "48 89 5c 24 08 48 89 7c 24 10 4c 8b 99 a0 00 00 00 8b fa 44 8b 91 98 00 00 00 48 8b d9 4f 8d 14 d3 " ..
"4d 3b da 74 49 49 8b 03 85 78 3c 74 27 44 85 48 44 74 21 ?? ?? ?? ?? ?? ?? ?? 80 78 49 00 75 09 38 50 48 75 04 " ..
"33 c9 eb 05 b9 01 00 00 00 88 48 49 88 50 48 8b 8b 98 00 00 00 49 83 c3 08 48 8b 83 a0 00 00 00 48 8d 0c c8 " ..
"4c 3b d9 75 b7 48 8b 5c 24 08 48 8b 7c 24 10 c3"
SP2.sm_sig_b = "40 53 48 83 ec 20 48 8b d9 48 8b 49 20 48 85 c9 0f 84 8e 01 00 00 83 c8 ff 48 89 7c 24 40 33 ff 45 84 " ..
"c0 0f 45 c7 89 81 ac 01 00 00 48 8b cb e8 fc 14 00 00 ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? 48 89 74 24 38 40 88 7b 49 40"
SP2.sm_sig_c = "4c 89 63 38 44 89 63 40 bf 01 00 00 00 89 7b 44 ?? ?? ?? ?? ?? 44 89 63 4c 66 44 89 63 50 c7 43 54"
function SP2.sm_bind(we, cave)
SP2.sm_ok, SP2.sm_why = false, nil
memory.write(cave + real.sm_force, memory.pack("u32", 0))
if not SP2.tk_ok or not we then return end
local fa, fb, ct = we + SP2.G(SP2.sm_fa), we + SP2.G(SP2.sm_fb), we + SP2.G(SP2.sm_ct)
if not (SP2.sig_at(fa, SP2.sm_sig_a) and SP2.sig_at(fb, SP2.sm_sig_b) and SP2.sig_at(ct, SP2.sm_sig_c)) then return end
local sa, sb, sc = fa + 0x34, fb + 0x34, ct + 0x10
local ra, rb = cave + real.sm_a_code - (sa + 5), cave + real.sm_b_code - (sb + 5)
if ra < -0x80000000 or ra > 0x7fffffff or rb < -0x80000000 or rb > 0x7fffffff then return end
local a_orig, a_patch = "\x44\x85\x40\x38\x0f\x95\xc2", "\xe8" .. memory.pack("i32", ra) .. "\x90\x90"
local b_orig = "\x40\x38\x7b\x49\x0f\x84\x61\x01\x00\x00"
local b_patch = "\xe9" .. memory.pack("i32", rb) .. "\x0f\x1f\x44\x00\x00"
local c_orig, c_patch = "\x66\x44\x89\x63\x48", "\x44\x89\x63\x48\x90"
local ca, cb, cc = safe_read(sa, 7), safe_read(sb, 10), safe_read(sc, 5)
if (ca ~= a_orig and ca ~= a_patch) or (cb ~= b_orig and cb ~= b_patch) or (cc ~= c_orig and cc ~= c_patch) then
if ca and ca:byte(1) == 0xe9 and cb == b_orig then SP2.sm_why = "left to BroadCastCam's stadium fix (it keeps every part drawn)" end
return
end
local code_a, code_b = SP2.build_sm_a(cave), SP2.build_sm_b(cave)
if safe_read(cave + real.sm_a_code, #code_a) ~= code_a or safe_read(cave + real.sm_b_code, #code_b) ~= code_b then return end
memory.write(cave + real.sm_bk1, memory.pack("u64", fb + 0x3e))
memory.write(cave + real.sm_bk2, memory.pack("u64", fb + 0x19f))
if cc ~= c_patch then memory.write(sc, c_patch) end
if cb ~= b_patch then memory.write(sb, b_patch) end
if ca ~= a_patch then memory.write(sa, a_patch) end
SP2.sm_ok = safe_read(sa, 7) == a_patch and safe_read(sb, 10) == b_patch and safe_read(sc, 5) == c_patch
end
SP2.SM_SIDES = { "front", "back", "left", "right", "centre", "default" }
function SP2.sm_sides(m)
if m == 0 then return "none" end
if m == 0xffffffff then return "all" end
local t = {}
for i, n in ipairs(SP2.SM_SIDES) do if m % (2 ^ i) >= 2 ^ (i - 1) then t[#t + 1] = n end end
if m >= 64 then t[#t + 1] = string.format("+0x%x", m - m % 64) end
return table.concat(t, " ")
end
function SP2.sm_poll(base, tick)
if not SP2.sm_ok or not sider_ctx then return end
local k, d, g = read_u32(base + real.sm_lk), read_u32(base + real.sm_ld), read_u32(base + real.sm_lg)
if not (k and d and g) or (k == 0 and d == 0 and g == 0) then return end
local key = string.format("%x/%x/%x", k, d, g)
SP2.sm_seen = SP2.sm_seen or {}
if SP2.sm_seen[key] or (SP2.sm_nseen or 0) >= 24 then return end
SP2.sm_seen[key] = true; SP2.sm_nseen = (SP2.sm_nseen or 0) + 1
write_diagnostic(sider_ctx, string.format("stadium: the game leaves out the sides %s of its parts (kinds 0x%x, groups 0x%x); " ..
"parts brought back for our cameras so far: %d as the game set them, %d as our camera came on",
SP2.sm_sides(d), k, g, read_u32(base + real.sm_na) or 0, read_u32(base + real.sm_nb) or 0))
end
SP2.OFK = {
{ "fk", 0x76, "\x0f\x84\x05\x01\x00\x00", "\x90\xe9\xe2\x00\x00\x00", 0x72, "\x41\x83\xfc\x0d", "own_freekick" },
{ "gk", 0x117, "\x74\x68", "\xeb\x45", 0x113, "\x41\x83\xfc\x0f", "own_goalkick" } }
function SP2.ofk_bind(p2)
SP2.ofk = nil
if not p2 then return end
local t = {}
for _, e in ipairs(SP2.OFK) do
local pre = safe_read(p2 + e[5], #e[6])
local cur = safe_read(p2 + e[2], #e[3])
if pre == e[6] and (cur == e[3] or cur == e[4]) then
t[e[1]] = { addr = p2 + e[2], game = e[3], cuts = e[4], id = e[7], k = e[1] }
if cur ~= e[3] then memory.write(p2 + e[2], e[3]) end
end
end
if t.fk or t.gk then SP2.ofk = t end
if sider_ctx then
write_diagnostic(sider_ctx, string.format("your own free kicks / goal kicks on the main camera: %s / %s",
t.fk and "ready" or "not found", t.gk and "ready" or "not found"))
end
end
SP2.ofk_roll = {}
function SP2.ofk_poll(base)
if not SP2.ofk then return end
local ph = read_u32(base + real.sp_phase) or 0
if ph ~= 1 then SP2.ofk_ph = ph; return end
if SP2.ofk_ph and SP2.ofk_ph ~= 1 then SP2.ofk_roll = {} end
SP2.ofk_ph = 1
local bd = broadcast_defaults
local on = bd.preset == "real" and cfg.enabled
for _, k in ipairs({ "fk", "gk" }) do
local e = SP2.ofk[k]
if e then
local v = bd[e.id]
if v == "mixed" then
SP2.ofk_roll[k] = SP2.ofk_roll[k] or (math.random(1, 100) <= 50 and "cuts" or "main")
v = SP2.ofk_roll[k]
end
local want = (on and v == "cuts") and e.cuts or e.game
if safe_read(e.addr, #want) ~= want then memory.write(e.addr, want) end
e.on = want == e.cuts
end
end
end
function SP2.oc_set(mode)
if not SP2.oc then return end
if mode == true then mode = "cuts" elseif not mode then mode = "game" end
local p2 = SP2.oc[2]
if mode == "players" and not p2[4] then mode = "cuts" end
local w1 = mode == "game" and SP2.oc[1][2] or SP2.oc[1][3]
local w2 = (mode == "game" and p2[2]) or (mode == "players" and p2[4]) or p2[3]
if safe_read(SP2.oc[1][1], #w1) ~= w1 then memory.write(SP2.oc[1][1], w1) end
if safe_read(p2[1], #w2) ~= w2 then memory.write(p2[1], w2) end
SP2.oc_on = mode
end
function SP2.game_apply(base)
local bd = broadcast_defaults
if SP2.face_addr then
local on = bd.faces == "on"
for i, f in ipairs(SP2.face_sites) do
local want = on and f[5] or f[4]
if safe_read(SP2.face_addr[i], 1) ~= want then memory.write(SP2.face_addr[i], want) end
end
end
memory.write(base + real.fg_enforce, memory.pack("u32", (SP2.face_addr and bd.faces == "on") and 1 or 0))
memory.write(base + real.hd_h0, memory.pack("f", 1.58))
memory.write(base + real.hd_on, memory.pack("u32", (SP2.head_ok and bd.head_follow == "on") and 1 or 0))
SP2.own_write(base)
memory.write(base + real.cf_valid, memory.pack("u32", 0) .. memory.pack("u32", 0))
memory.write(base + real.cf_on, memory.pack("u32", bd.clean_cuts == "off" and 0 or 1))
memory.write(base + real.far_off, memory.pack("u32", bd.far_zoom == "off" and 1 or 0))
local pz = ({ cut = 0, early = 0, zoom = 100 })[bd.pass_zoom] or math.max(0, math.min(100, bd.mix_pass_zoom or 50))
memory.write(base + real.pw_chance, memory.pack("u32", pz))
memory.write(base + real.pw_early, memory.pack("u32", bd.pass_zoom == "cut" and 500 or 0))
memory.write(base + real.sw_chance, memory.pack("u32", ({ cut = 0, follow = 100 })[bd.pass_switch] or
math.max(0, math.min(100, bd.mix_pass_switch or 25))))
memory.write(base + real.sw_lv, memory.pack("u32", 0))
SP2.picture_write(base)
if bd.replays == "game" or bd.preset ~= "real" or not cfg.enabled then
memory.write(base + real.rp_on, memory.pack("u32", 0))
end
if bd.celebration_scene == "game" or bd.preset ~= "real" or not cfg.enabled then
memory.write(base + real.csn_on, memory.pack("u32", 0)); SP2.csn = nil
end
memory.write(base + real.hz_mode, memory.pack("u32", SP2.roll("replay_level") == "game" and 1 or 2))
memory.write(base + real.cf_dh_on, memory.pack("u32", (bd.clean_cuts ~= "off" and bd.closeup_cam ~= "off") and 1 or 0))
SP2.aiw_roll(base)
end
function SP2.zone_write(base)
local key = broadcast_defaults.halfway_zone
if key == "mixed" or not SP2.zones[key] then key = ({ "middle", "wide", "touchline" })[math.random(3)] end
local zone = SP2.zones[key]
memory.write(base + real.sp_mid_entry, memory.pack("f", zone[2]))
memory.write(base + real.sp_mid_holdx, memory.pack("f", zone[3]))
memory.write(base + real.mid_cams, memory.pack("u32", zone[4]))
end
function SP2.own_write(base)
local v = broadcast_defaults.own_throwin
local main = v == "main" or (v == "mixed" and math.random(100) <= 50)
memory.write(base + real.own_throw, memory.pack("u32", (SP2.aiw_on and main) and 1 or 0))
local bd = broadcast_defaults
if bd.own_goalkick == "mixed" and SP2.ofk_roll.gk then SP2.now.own_goalkick = SP2.ofk_roll.gk else SP2.roll("own_goalkick") end
if bd.own_freekick == "mixed" and SP2.ofk_roll.fk then SP2.now.own_freekick = SP2.ofk_roll.fk else SP2.roll("own_freekick") end
memory.write(base + real.own_gk, memory.pack("u32", (SP2.aiw_on and SP2.cur("own_goalkick") == "main") and 1 or 0))
end
local function bind_player_table(wrapper_entry)
local players, vtable = 0, 0
local we = addr_number(wrapper_entry)
local vt_at, tb_at = we + SP2.G(0x79246), we + SP2.G(0x79521)
local vt_site = safe_read(vt_at, 7)
local tb_site = safe_read(tb_at, 11)
if vt_site and tb_site and vt_site:sub(1, 3) == "\x48\x8d\x05" and
tb_site:sub(1, 3) == "\x48\x8d\x05" and tb_site:sub(8) == "\x48\x89\x1c\xc8" then
vtable = vt_at + 7 + memory.unpack("i32", vt_site:sub(4, 7))
players = tb_at + 7 + memory.unpack("i32", tb_site:sub(4, 7))
end
memory.write(cave_addr + real.players, memory.pack("u64", players))
memory.write(cave_addr + real.player_vtable, memory.pack("u64", vtable))
return players ~= 0
end
local function bind_runtime_status(clock_info, wrapper_entry)
player_tracking = bind_player_table(wrapper_entry)
enabled_addr = cave_addr + ENABLED_OFFSET
camera_addr = cave_addr + CAMERA_OFFSET
state_addr = cave_addr + STATE_OFFSET
ticks_addr = cave_addr + TICKS_OFFSET
count_addr = cave_addr + COUNT_OFFSET
object_addr = cave_addr + OBJECT_OFFSET
output_addr = cave_addr + OUTPUT_OFFSET
trace_count_addr = cave_addr + TRACE_COUNT_OFFSET
gate_addr = cave_addr + GATE_OFFSET
ball_a_addr = cave_addr + BALL_A_OFFSET
ball_b_addr = cave_addr + BALL_B_OFFSET
pitch_a_addr = cave_addr + PITCH_A_OFFSET
pitch_b_addr = cave_addr + PITCH_B_OFFSET
memory.write(cave_addr + real.qpc, memory.pack("u64", clock_info.pointer))
memory.write(cave_addr + real.qpc_frequency, memory.pack("u64", clock_info.frequency))
memory.write(cave_addr + real.clock, memory.pack("u64", addr_number(cave_addr) + real.clock_code))
last_count = read_u32(count_addr) or 0
last_trace_count = read_u32(trace_count_addr) or 0
SP2.bind_game(wrapper_entry)
set_runtime_options()
hook_ready = true
end
local function discover_native_broadcast()
if not ffi then error("FFI is unavailable") end
local clock_info = prepare_broadcast_clock()
local anchor_addr = memory.search_process(ANCHOR)
local legacy_block_addr = anchor_addr and anchor_addr - #LEGACY_BLOCK_ORIGINAL
local wrapper_entry = legacy_block_addr and legacy_block_addr + WRAPPER_ENTRY_DELTA
local found
for _, g in ipairs(wrapper_entry and SP2.GAMES or {}) do
local acc = g.ball_accessor
if not found and safe_read(wrapper_entry + acc[1], #acc[2]) == acc[2] then found = g end
end
if not found then
local names = {}
for i, g in ipairs(SP2.GAMES) do names[i] = g.exe end
error("Broadcast camera code not found: this module supports " ..
table.concat(names, " and ") .. " only")
end
SP2.game, SP2.tk_sig = found, found.tk_sig
local game = found
local calculator_addr = wrapper_entry + SP2.G(CALCULATOR_DELTA)
local updater_addr = wrapper_entry + SP2.G(STATE_UPDATER_DELTA)
local state_hook_addr = legacy_block_addr + game.to_state_trace
local final_hook_addr = wrapper_entry + SP2.G(FINAL_OUTPUT_DELTA_FROM_WRAPPER)
local motion_call_addr = wrapper_entry + SP2.G(PLAYER_MOTION_CALL_DELTA)
local early_addr = wrapper_entry + SP2.G(guard.early_delta)
local early_current = safe_read(early_addr, #guard.early_original)
local table_addr = legacy_block_addr + game.to_table
broadcast_table_addr = table_addr
local wrapper_current = safe_read(wrapper_entry, WRAPPER_ENTRY_PATCH_SIZE)
local legacy_current = safe_read(legacy_block_addr, #game.legacy_block)
local state_current = safe_read(state_hook_addr, #STATE_TRACE_ORIGINAL)
local final_current = safe_read(final_hook_addr, FINAL_OUTPUT_PATCH_SIZE)
local motion_current = safe_read(motion_call_addr, #game.motion_call)
if not wrapper_current or not legacy_current or not state_current or
not final_current or not motion_current then
error("unable to read " .. game.name .. " native Broadcast routines")
end
if legacy_current ~= game.legacy_block then
error(game.name .. " Broadcast wrapper conflicts with an older module build")
end
if safe_read(calculator_addr, #CALCULATOR_SIGNATURE) ~=
CALCULATOR_SIGNATURE then
error(game.name .. " Broadcast calculator validation failed")
end
if safe_read(updater_addr, #STATE_UPDATER_SIGNATURE) ~=
STATE_UPDATER_SIGNATURE then
error(game.name .. " Broadcast state-updater validation failed")
end
local expected_cleanup = broadcast_assembler(0,0)
expected_cleanup:emit(real.cleanup_hex .. " e9 06 00 00 00")
local expected_blend = broadcast_assembler(0,0)
expected_blend:emit([[48 89 5c 24 08 57 48 83 ec 40 80 b9 a0 00 00 00 00 48 8b fa 48 8b d9 0f 84 58 01 00 00
      e8 0e 3e 5d 01 f3 0f 59 05 9e a7 d8 01 0f 57 c9 8b 83 80 00 00 00 f3 0f 5e 05 39 8d d0 01
      f3 48 0f 2a c8 f3 0f 59 05 18 61 ce 01 0f 2f c8 0f 87 24 01 00 00 0f 57 c9 0f 29 74 24 30 ff c0
      0f 29 7c 24 20 f3 0f 10 3d 14 b9 ce 01 89 83 80 00 00 00 f3 48 0f 2a c8 f3 0f 5e c8 0f 28 c7
      f3 0f 5c c1 0f 28 cf f3 0f 59 05 57 90 d1 01 f3 0f 58 05 2b c9 d1 01 e8 4a 37 21 00
      f3 0f 10 6f 0c 0f 28 f0 f3 0f 10 67 10 f3 0f 58 f7 f3 0f 10 5f 14 f3 0f 59 35 ac 60 ce 01
      f3 0f 5c fe f3 0f 59 ee f3 0f 59 e6 f3 0f 59 de 0f 28 c7 0f 28 cf f3 0f 59 83 84 00 00 00
      0f 28 d7 f3 0f 59 8b 88 00 00 00 f3 0f 59 93 8c 00 00 00 f3 0f 58 e8 f3 0f 58 e1
      0f 28 c7 0f 28 cf f3 0f 58 da 0f 28 d7 f3 0f 11 6f 0c f3 0f 10 2f f3 0f 11 67 10
      f3 0f 10 67 04 f3 0f 11 5f 14 f3 0f 59 83 90 00 00 00 f3 0f 59 8b 94 00 00 00
      f3 0f 59 93 98 00 00 00 f3 0f 10 5f 08 f3 0f 59 ee f3 0f 59 e6 f3 0f 59 de f3 0f 58 e8
      f3 0f 59 77 30 f3 0f 58 e1 f3 0f 58 da f3 0f 11 2f f3 0f 11 67 04 f3 0f 11 5f 08
      f3 0f 59 bb 9c 00 00 00 f3 0f 58 fe 0f 28 74 24 30 f3 0f 11 7f 30 0f 28 7c 24 20
      48 8b 5c 24 50 48 83 c4 40 5f c3]])
if game ~= SP2.GAMES[1] then
local blend = expected_blend.code
for i, fl26 in ipairs(SP2.GAMES[1].blend_rel) do
local a, b = broadcast_assembler(0, 0), broadcast_assembler(0, 0)
a:emit(fl26); b:emit(game.blend_rel[i])
local at = blend:find(a.code, 1, true)
if not at then error(game.name .. " final camera handoff layout differs; no hooks installed") end
blend = blend:sub(1, at - 1) .. b.code .. blend:sub(at + #a.code)
end
expected_blend.code = blend
end
if safe_read(final_hook_addr+0x2e,#expected_cleanup.code) ~= expected_cleanup.code or
safe_read(final_hook_addr+0xf6,#expected_blend.code) ~= expected_blend.code then
error(game.name .. " final camera handoff validation failed; no hooks installed")
end
if safe_read(wrapper_entry + SP2.G(BALL_HISTORY_DELTA), #BALL_HISTORY_ORIGINAL) ~=
BALL_HISTORY_ORIGINAL then
error(game.name .. " live ball-position layout validation failed")
end
validate_broadcast_table(table_addr)
validate_linesman_layout(wrapper_entry)
if safe_read(early_addr - 5, 5) ~= "\xe8\x24\x5b\xed\xff" or
safe_read(wrapper_entry + SP2.G(0x1d3dd28), 8) ~=
memory.pack("u64", addr_number(wrapper_entry) + SP2.G(-0x1b64d0)) or
safe_read(wrapper_entry + SP2.G(-0x1b64d0), 18) ~=
"\x66\x3b\x51\x28\x74\x0b\x66\x89\x51\x28\xc6\x81\xa6\x2c\x00\x00\x01\xc3" then
error(game.name .. " early motion lookup/current-motion setter validation failed")
end
if safe_read(wrapper_entry + SP2.G(guard.reject_delta), #guard.reject_original) ~=
guard.reject_original then error("native move rejection exit validation failed") end
if wrapper_current == WRAPPER_ENTRY_ORIGINAL then
if state_current ~= STATE_TRACE_ORIGINAL then
error("native state evaluator is already modified")
end
if final_current ~= FINAL_OUTPUT_ORIGINAL then
error("native final Broadcast output is already modified")
end
if motion_current ~= game.motion_call then
error(game.name .. " player-animation route is already modified")
end
if early_current ~= guard.early_original then
error(game.name .. " early player-motion route is already modified")
end
cave_addr = allocate_cave(wrapper_entry)
local early_patch = early_motion_patch(early_addr, cave_addr)
local motion_patch = relative_call(motion_call_addr,
addr_number(cave_addr) + guard.player_code)
if not motion_patch then
error("nearby code cave is outside the player-guard call range")
end
local image = build_cave(cave_addr, wrapper_entry, calculator_addr,
updater_addr, table_addr, state_hook_addr, final_hook_addr)
memory.write(cave_addr, image)
if game.name == "PES 2021" then
memory.write(cave_addr + real.lg_far, SP2.LG_FAR_PES21)
end
if safe_read(cave_addr, #HEADER) ~= HEADER then
error("unable to initialize native Broadcast code cave")
end
local wrapper_patch = absolute_jump(
addr_number(cave_addr) + BRIDGE_CODE_OFFSET) ..
string.rep("\x90", WRAPPER_ENTRY_PATCH_SIZE - 14)
memory.write(wrapper_entry, wrapper_patch)
if safe_read(wrapper_entry, #wrapper_patch) ~= wrapper_patch then
error("unable to install native Broadcast bridge")
end
local state_patch = absolute_jump(
addr_number(cave_addr) + TRACE_CODE_OFFSET) .. "\x90"
memory.write(state_hook_addr, state_patch)
if safe_read(state_hook_addr, #state_patch) ~= state_patch then
error("unable to install native evaluator trace")
end
local final_patch = absolute_jump(
addr_number(cave_addr) + FINAL_CODE_OFFSET) ..
string.rep("\x90", FINAL_OUTPUT_PATCH_SIZE - 14)
memory.write(final_hook_addr, final_patch)
if safe_read(final_hook_addr, #final_patch) ~= final_patch then
error("unable to install native tracking polish")
end
memory.write(motion_call_addr, motion_patch)
if safe_read(motion_call_addr, #motion_patch) ~= motion_patch then
error("unable to install player animation safeguard")
end
memory.write(early_addr, early_patch)
if safe_read(early_addr, #early_patch) ~= early_patch then
error("unable to install early player-move safeguard")
end
elseif wrapper_current:sub(1, 6) == "\xff\x25\x00\x00\x00\x00" then
local code = tonumber(memory.unpack("u64", wrapper_current:sub(7, 14)))
local possible_cave = code and (code - BRIDGE_CODE_OFFSET) or nil
if not possible_cave or safe_read(possible_cave, #HEADER) ~= HEADER then
error(game.name .. " native Broadcast wrapper is already modified")
end
cave_addr = ffi.cast("uint8_t*", possible_cave)
local expected_early_patch = early_motion_patch(early_addr, cave_addr)
local expected_early_code = build_early_motion_guard(cave_addr, wrapper_entry)
if early_current ~= expected_early_patch or
safe_read(cave_addr + guard.early_code, #expected_early_code) ~= expected_early_code then
error("resident early player-move safeguard validation failed; restart the game")
end
local expected_motion_patch = relative_call(motion_call_addr,
possible_cave + guard.player_code)
if not expected_motion_patch then
error("resident code cave is outside the player-guard call range")
end
local expected_state_patch = absolute_jump(
possible_cave + TRACE_CODE_OFFSET) .. "\x90"
if state_current == STATE_TRACE_ORIGINAL then
memory.write(state_hook_addr, expected_state_patch)
elseif state_current ~= expected_state_patch then
error("native state evaluator is already modified")
end
local expected_final_patch = absolute_jump(
possible_cave + FINAL_CODE_OFFSET) ..
string.rep("\x90", FINAL_OUTPUT_PATCH_SIZE - 14)
if final_current == FINAL_OUTPUT_ORIGINAL then
memory.write(final_hook_addr, expected_final_patch)
elseif final_current ~= expected_final_patch then
error("native final Broadcast output is already modified")
end
if motion_current == game.motion_call then
memory.write(motion_call_addr, expected_motion_patch)
elseif motion_current ~= expected_motion_patch then
error(game.name .. " player-animation route is already modified")
end
if safe_read(motion_call_addr, #expected_motion_patch) ~=
expected_motion_patch then
error("unable to verify player animation safeguard")
end
else
error(game.name .. " native Broadcast entry validation failed")
end
bind_runtime_status(clock_info, wrapper_entry)
end
SP2.oc_names = { game = "GAME CORNER CAMERA", cuts = "CUTS (like the CPU's)",
players = "THE PLAYERS, THEN THE GAME'S CORNER CAMERA", mixed = "MIXED" }
SP2.ok_names = { game = "GAME CAMERA (close-ups only when the CPU kicks off)", cuts = "CLOSE-UPS (like the CPU's)",
players = "THE PLAYERS, THEN THE GAMEPLAY CAMERA", mixed = "MIXED (ANY OF THE THREE, EACH KICK-OFF)" }
SP2.oc_next = { cuts = "players", players = "mixed", mixed = "game", game = "cuts" }
SP2.rec_next = { off = "on", on = "off" }
function SP2.rec_vec(raw, off)
return memory.unpack("f", raw:sub(off + 1, off + 4)), memory.unpack("f", raw:sub(off + 5, off + 8)),
memory.unpack("f", raw:sub(off + 9, off + 12))
end
function SP2.rec_write(text)
local R = SP2.rec
if R.bytes > 20000000 then return end
if not R.f then
R.f = io.open(SP2.rec_path, "a")
if not R.f then R.bytes = 1e9; R.failed = true; return end
R.f:write(string.format("# " .. m.name .. " %s recorder: t_ms seen cls scene ri_state ri_cut ri_speed " ..
"shot mode target target2 | aim | eye | focus | fov\n", VERSION))
end
R.f:write(text, "\n"); R.bytes = R.bytes + #text + 1
local t = now_ms()
if t - (R.flushed or 0) > 2000 then R.f:flush(); R.flushed = t end
end
function SP2.rec_poll(base, tick)
if not SP2.tk_ok then return end
local on = broadcast_defaults.recorder == "on" and SP2.rec_path ~= nil
memory.write(base + real.tk_on, memory.pack("u32", on and 1 or 0))
if not on then
if SP2.rec and SP2.rec.f then SP2.rec.f:close(); SP2.rec.f = nil end
return
end
SP2.rec = SP2.rec or { bytes = 0, last = 0, plast = 0 }
local R = SP2.rec
local seen = read_u32(base + real.tk_seen) or 0
if seen % 8 == 0 or tick - R.last < 33 then return end
memory.write(base + real.tk_seen, memory.pack("u32", 0))
R.last = tick
local dc = SP2.dc_ptr and SP2.game_u64(SP2.dc_ptr)
local scene = (dc and dc > 0x10000) and (SP2.game_u32(dc + 0x5248) or 0) or 0
local g = SP2.g_ptr and SP2.game_u64(SP2.g_ptr)
local ri = (g and g > 0x10000) and SP2.game_u64(g + 0x388)
local ri_raw = (ri and ri > 0x10000) and SP2.game_read(ri, 0x14)
local shot = "-"
local cls = read_u32(base + real.tk_cls) or 0
local camp = read_u64(base + real.tk_camp)
if (cls == 2 or cls == 4) and camp and camp > 0x10000 then
local e = SP2.game_read(camp + 0x48, 4)
if e then shot = string.format("%d %d %d %d", e:byte(1), e:byte(2), e:byte(3), e:byte(4)) end
end
local pic = safe_read(base + real.tk_out, 0x40)
if not pic then return end
local function v3(off) return string.format("%.2f %.2f %.2f", SP2.rec_vec(pic, off)) end
SP2.rec_write(string.format("%d %d %d %x %s %s | %s | %s | %s | %.4f",
tick, seen, cls, scene,
ri_raw and string.format("%d %d %.3f", ri_raw:byte(1), memory.unpack("u32", ri_raw:sub(13, 16)),
memory.unpack("f", ri_raw:sub(17, 20))) or "- - -",
shot, v3(0), v3(12), v3(0x24), memory.unpack("f", pic:sub(0x31, 0x34))))
if tick - R.plast >= 500 then
R.plast = tick
local t = { "P", tostring(tick) }
for slot = 0, 21 do
local x, z = SP2.player_pos(base, slot)
t[#t + 1] = (x and z) and string.format("%.1f,%.1f", x, z) or "-"
end
t[#t + 1] = string.format("ball %.1f,%.1f", read_float(base + real.sp_bx) or 0, read_float(base + real.sp_bz) or 0)
SP2.rec_write(table.concat(t, " "))
end
end
function SP2.oc_poll(base, tick)
if not SP2.oc then return end
local bd = broadcast_defaults
local phase = read_u32(base + real.sp_phase) or 0
local want_mode = (bd.preset == "real" and cfg.enabled) and bd.own_corner or "game"
if phase ~= 1 then
if SP2.game_phase(base) == 3 and read_u32(base + real.ms_kind) == 4 then SP2.oc_used = true end
if SP2.oc_on == "players" then SP2.oc_handback(base, phase, tick or now_ms()) end
return
end
SP2.oc_hb = nil
if (read_u32(base + real.oc_flag) or 0) ~= 0 then memory.write(base + real.oc_flag, memory.pack("u32", 0)) end
if SP2.oc_used or SP2.oc_roll == nil or SP2.oc_mode ~= want_mode then
SP2.oc_used = false; SP2.oc_mode = want_mode
local m = want_mode
if m == "mixed" then m = ({ "game", "cuts", "players" })[math.random(1, 3)] end
SP2.oc_roll = m
end
if SP2.oc_on ~= SP2.oc_roll then SP2.oc_set(SP2.oc_roll) end
local cor = SP2.oc_roll ~= "cuts" and 1 or 0
if SP2.own_cor_w ~= cor then memory.write(base + real.own_cor, memory.pack("u32", cor)); SP2.own_cor_w = cor end
end
function SP2.oc_handback(base, phase, tick)
local H = SP2.oc_hb
local hits = read_u32(base + real.oc_hits) or 0
if not H then H = { hits = hits }; SP2.oc_hb = H end
if phase ~= 3 or H.done or read_u32(base + real.ms_kind) ~= 4 then return end
if not H.own then
if hits == H.hits then return end
H.own = tick
end
local kind, st, view = read_u32(base + real.sp_kind) or 0, read_u32(base + real.sp_state) or 0, read_u32(base + real.sp_view) or 0
if st == 3 and kind == 2 and view ~= SP2.CORNER_WIDE then H.other = true end
local at_kick = st == 3 and kind == 2 and view == SP2.CORNER_WIDE and H.other
local busy = st == 1 or (st == 3 and not at_kick)
if busy then H.idle = nil elseif not at_kick then H.idle = H.idle or tick end
if not at_kick and (busy or tick - H.idle < 400) and tick - H.own < 15000 then return end
memory.write(base + real.oc_flag, memory.pack("u32", 1)); H.done = true
if sider_ctx then
write_diagnostic(sider_ctx, string.format("your corner: the players, then the game's corner camera (%.1f s after it was ready%s)",
(tick - H.own) / 1000, busy and ", our shots cut short" or ""))
end
end
SP2.CORNER_AI_WAIT, SP2.CORNER_RUNUP = 3.5, 800
SP2.CORNER_TAKER_M = 5.0
function SP2.corner_poll(base, tick)
local phase = read_u32(base + real.sp_phase) or 0
local bx, bz = read_float(base + real.sp_bx) or 0, read_float(base + real.sp_bz) or 0
local at_corner = phase == 3 and math.abs(bx) > 50 and math.abs(bz) > 31
local n, tk = 0, 99.0
if at_corner then
for slot = 0, 21 do
local x, z = SP2.player_pos(base, slot)
if x and z and x * bx > 0 and math.abs(x) >= 36 and math.abs(z) <= 20.2 then n = n + 1 end
if x and z then tk = math.min(tk, (x - bx) ^ 2 + (z - bz) ^ 2) end
end
end
memory.write(base + real.box_ready, memory.pack("u32", (n >= 9 and tk <= SP2.CORNER_TAKER_M ^ 2) and 1 or 0))
local eta = 0
local a = SP2.aiw_st and SP2.aiw_st.active
local at_ko = phase == 3 and math.abs(bx) < 1.5 and math.abs(bz) < 1.5
local w = (at_corner and a and a.kind == 4) and { SP2.CORNER_AI_WAIT, SP2.CORNER_RUNUP } or
((at_ko and a and a.kind == 1) and { 0.5, 200 } or nil)
if w and (a.ai or 0) > 0 and a.raw and a.t1 and tick - a.t1 < 1000 then
local fps = SP2.aiw_fps or 54
local left = (w[1] * 54 + (a.used or 0) - a.raw) / fps * 1000 + w[2]
eta = (read_u64(base + real.now) or 0) + math.max(0, math.floor(left - (tick - a.t1)))
end
memory.write(base + real.kick_eta, memory.pack("u64", eta))
end
function SP2.stop_poll(base)
local phase = read_u32(base + real.sp_phase) or 0
if phase == 2 and SP2.last_phase == 1 then
if broadcast_defaults.halfway_zone == "mixed" then SP2.zone_write(base) end
local bd = broadcast_defaults
if bd.own_throwin == "mixed" or bd.own_goalkick == "mixed" or bd.own_freekick == "mixed" then SP2.own_write(base) end
end
SP2.last_phase = phase
end
function SP2.aiw_roll(base)
if not SP2.aiw_on then return end
if broadcast_defaults.ai_wait == "game" then memory.write(base + real.aiw_cur, memory.pack("u32", 0)) end
local fps = SP2.aiw_fps or 54
local w = (SP2.ai_waits[broadcast_defaults.ai_wait] or SP2.ai_waits.game)[2]
local t = ""
for k = 0, 7 do
if broadcast_defaults.ai_wait == "mixed" then w = SP2.ai_waits[({ "short", "tv", "long" })[math.random(3)]][2] end
local r, frames = w[k], 0
if r then frames = math.floor((r[1] + math.random() * (r[2] - r[1])) * fps + 0.5) end
t = t .. memory.pack("u32", frames)
end
memory.write(base + real.aiw_table, t)
end
function SP2.aiw_poll(base, tick)
if not SP2.aiw_on then return end
local st = SP2.aiw_st
local seq = read_u32(base + real.aiw_seq) or 0
if not st then SP2.aiw_st = { seq = seq }; return end
if seq ~= st.seq then
st.seq = seq; st.last = tick
local id = read_u32(base + real.aiw_id) or 0
local raw = read_u32(base + real.aiw_raw) or 0
if raw >= 0x80000000 then raw = raw - 0x100000000 end
local frame = read_u32(base + real.aiw_frame) or 0
local a = st.active
if not a or a.id ~= id then
if a then SP2.aiw_done(a) end
a = { id = id, kind = read_u32(base + real.aiw_kind) or 0, t0 = tick, f0 = frame,
half = read_u32(base + real.aiw_half) or 0, ai = 0, cf = 0, ct = 0 }
st.active = a
SP2.aiw_roll(base)
elseif tick - a.t1 < 500 and frame > a.f1 then
a.cf, a.ct = a.cf + frame - a.f1, a.ct + tick - a.t1
end
a.raw, a.f1, a.t1 = raw, frame, tick
a.ai = math.max(a.ai, read_u32(base + real.aiw_ai) or 0)
a.used = read_u32(base + real.aiw_used) or 0
elseif st.active and tick - st.last > 1500 and
(read_u32(base + real.sp_phase) ~= 3 or tick - st.last > 60000) then
SP2.aiw_done(st.active)
st.active = nil
end
end
function SP2.aiw_done(a)
local span_t, span_f = a.ct or 0, a.cf or 0
if span_t >= 1500 and span_f > 0 then
local fps = span_f * 1000 / span_t
if fps >= 40 and fps <= 75 then SP2.aiw_fps = SP2.aiw_fps and (SP2.aiw_fps * 0.7 + fps * 0.3) or fps end
end
local fps = SP2.aiw_fps or 54
local k = (a.kind == 6 and a.half == 9) and 7 or a.kind
local text = string.format("%s (%s): %.1f s after it was ready, %.1f s of it extra",
SP2.kind_names[k] or ("kind " .. tostring(a.kind)), (a.ai or 0) > 0 and "CPU" or "not the CPU",
math.max(0, a.raw or 0) / fps, (a.used or 0) / fps)
SP2.aiw_last = text
if sider_ctx then
write_diagnostic(sider_ctx, string.format("set piece wait: %s (%d frames, extra %d; %.1f frames a second)",
text, a.raw or 0, a.used or 0, fps))
end
end
function SP2.head_poll(base)
if not SP2.head_ok or not sider_ctx or read_u32(base + real.hd_on) ~= 1 then return end
local view = read_u32(base + real.sp_view) or 0
local x = SP2.view_extra[view]
if read_u32(base + real.sp_state) ~= 3 or not x or x.track ~= 3 then return end
local vstart = read_u64(base + real.vstart) or 0
if SP2.hd_seen == vstart or (read_u64(base + real.now) or 0) - vstart < 800 then return end
SP2.hd_seen = vstart
local hy = read_float(base + real.hd_raw_y) or 0
write_diagnostic(sider_ctx, (read_u32(base + real.hd_ok) or 0) ~= 1 and
string.format("head in the shot (%s): not readable", SP2.view_names[view] or view) or
string.format("head in the shot (%s): %.2f m%s", SP2.view_names[view] or view, hy,
hy < 0.6 and " (on the ground)" or (hy < 1.2 and " (low: bending, kneeling)" or "")))
end
function SP2.match_half(base)
local h = read_u32(base + real.ms_half)
if not h or h == 0xffffffff then return nil end
return h
end
function SP2.pen_shot_log(base, P, tick)
if not sider_ctx then return end
local L = P.log
if not L or L.astart ~= P.astart then
L = { astart = P.astart, t0 = tick, n = 0, cuts = read_u32(base + real.cf_cuts) or 0 }
P.log = L
end
if L.n >= 16 then return end
local view = read_u32(base + real.sp_view) or 0
local vs = read_u64(base + real.vstart) or 0
local cuts = read_u32(base + real.cf_cuts) or 0
if view == L.view and cuts == L.cuts then L.vs = vs; return end
L.n = L.n + 1
local shot = view ~= L.view
write_diagnostic(sider_ctx, string.format("penalty build-up +%d ms: %s %s (view %d, lens %.3f)%s",
tick - L.t0, shot and "shot" or "the picture cut within the shot", SP2.view_names[view] or "?", view,
read_float(base + real.sp_lens) or 0, (read_u32(base + real.kick_done) or 0) ~= 0 and ", the kick view" or ""))
L.view, L.vs, L.cuts = view, vs, cuts
end
function SP2.pk_show(base, P, view, tick)
if view == P.view then return end
local t = SP2.seq_table({ { view, 100 } }, 0, 0, 0, 0)
memory.write(base + real.seq_tables + 4 * 0x40, t:sub(1, 0x30))
memory.write(base + real.seq_len, memory.pack("u32", 0))
P.view, P.st0 = view, tick
end
function SP2.pk_filler(P)
local nxt = 0
for i = (P.si or 1), #P.plan do
if P.plan[i].kind == "K" and i ~= P.si then nxt = P.plan[i].view; break end
end
for _ = 1, 8 do
local v = SP2.pk_keeper(P.view or 0)
if v ~= nxt then return v end
end
return SP2.pk_keeper(P.view or 0)
end
SP2.PK_BOOTS_R2 = 9
function SP2.pk_resolve(base, P, si, slot)
local step = P.plan[si]
if step.kind ~= "B" then return step.view end
slot = slot or P.taker
local x, z
if slot then x, z = SP2.player_pos(base, slot) end
local bx, bz = read_float(base + real.sp_ax) or 0, read_float(base + real.sp_az) or 0
if x and z and (x - bx) * (x - bx) + (z - bz) * (z - bz) <= SP2.PK_BOOTS_R2 then return 72 end
step.kind = "F"; step.view = SP2.pk_face(P.plan[si + 1])
return step.view
end
function SP2.pk_step(base, P, si, tick)
P.si = si
local step = P.plan[si]
P.waiting = step.taker and not P.taker
SP2.pk_show(base, P, P.waiting and SP2.pk_filler(P) or SP2.pk_resolve(base, P, si), tick)
if not P.waiting and (step.kind == "T" or step.kind == "F") then P.seen_t = true end
P.st0 = tick
end
SP2.PK_TAKER_R2 = 64
function SP2.pk_near(base, r2)
local bx, bz = read_float(base + real.sp_ax) or 0, read_float(base + real.sp_az) or 0
local best, who = r2 or SP2.PK_TAKER_R2, nil
for slot = 1, 21 do
if slot ~= 11 then
local x, z = SP2.player_pos(base, slot)
if x and z and (x - bx) * (x - bx) + (z - bz) * (z - bz) < best then
best = (x - bx) * (x - bx) + (z - bz) * (z - bz); who = slot
end
end
end
return who
end
SP2.PK_MARK_R2, SP2.PK_MARK_MS, SP2.PK_MARK_BALL_R2, SP2.PK_MARK_V = 0.36, 1000, 20.25, 0.8
function SP2.pk_left_mark(P, x, z, bx, bz, tick, ball_r2)
local t = P.track or {}
P.track = t
local last = t[#t]
local lim = last and math.max(0.8, 0.008 * (tick - last[1]))
if last and (x - last[2]) * (x - last[2]) + (z - last[3]) * (z - last[3]) > lim * lim then
for i = #t, 1, -1 do t[i] = nil end
P.mark = nil
end
t[#t + 1] = { tick, x, z }
while #t > 1 and tick - t[1][1] > 250 do table.remove(t, 1) end
local f = t[1]
local v = tick - f[1] >= 100 and
math.sqrt((x - f[2]) * (x - f[2]) + (z - f[3]) * (z - f[3])) * 1000 / (tick - f[1]) or 0
local m = P.mark
if v < 0.5 then
if not m then P.mark = { x, z, tick, tick } else m[4] = tick end
return false
end
if not m or (x - m[1]) * (x - m[1]) + (z - m[2]) * (z - m[2]) <= SP2.PK_MARK_R2 then return false end
P.mark = nil
if m[4] - m[3] < SP2.PK_MARK_MS then return false end
if (m[1] - bx) * (m[1] - bx) + (m[2] - bz) * (m[2] - bz) > (ball_r2 or SP2.PK_MARK_BALL_R2) then return false end
return v >= SP2.PK_MARK_V, v
end
function SP2.pk_plan_poll(base, P, tick)
local step = P.plan[P.si]
if not step then return end
if (P.closing or 0) >= 2.2 or P.cut then return end
local on = tick - (P.st0 or tick)
if P.waiting then
if P.taker and on >= 1500 and tick - (P.taker_t or tick) >= 300 then
P.waiting = false; SP2.pk_show(base, P, SP2.pk_resolve(base, P, P.si), tick); P.st0 = tick
if step.kind == "T" or step.kind == "F" then P.seen_t = true end
elseif not P.taker and on >= 3000 then
SP2.pk_show(base, P, SP2.pk_filler(P), tick)
end
return
end
if not P.seen_t and on >= 1500 and step.kind ~= "T" and step.kind ~= "F" then
local left = P.cpu_kick and P.cpu_kick - tick
if tick - (P.t_on or tick) >= 4500 or (left and left < 3500) then
for j = P.si + 1, #P.plan do
local k = P.plan[j].kind
if k == "T" or k == "F" then SP2.pk_step(base, P, j, tick); return end
end
end
end
if step.ms > 0 then
if on >= step.ms and P.plan[P.si + 1] then
local nxt = P.si + 1
if not P.seen_t and tick - (P.t_on or tick) >= 3000 then
for j = P.si + 1, #P.plan do
local k = P.plan[j].kind
if k == "T" or k == "F" then nxt = j; break end
end
end
SP2.pk_step(base, P, nxt, tick)
end
return
end
local limit = (SP2.PK_PUSH_MS[step.view] or 5500) + 1500
if on >= limit and (P.loops or 0) < 3 then
P.loops = (P.loops or 0) + 1
local back = step.kind == "T" and step.view or SP2.pk_taker_view()
step.ms = 1
P.plan[#P.plan + 1] = { kind = "K", view = SP2.pk_keeper(P.view), ms = math.random(2200, 3000) }
P.plan[#P.plan + 1] = { kind = "T", view = back, ms = 0, taker = true }
SP2.pk_step(base, P, P.si + 1, tick)
end
end
SP2.PK_TAKER_VIEWS = { [23] = true, [70] = true, [71] = true, [76] = true, [77] = true }
function SP2.pk_hold_poll(base, P, tick)
local mode = SP2.cur("penalty_hold")
if mode ~= "long" and mode ~= "runup" then return end
local v = read_u32(base + real.sp_view) or 0
if not P.hold_v then
if SP2.PK_TAKER_VIEWS[v] then
P.hold_v, P.hold_t = v, tick
P.hold_ms = mode == "long" and math.random(6000, 8000) or 0
local t = SP2.seq_table({ { v, 100 } }, 0, 0, 0, 0)
memory.write(base + real.seq_tables + 4 * 0x40, t:sub(1, 0x30))
end
elseif P.hold_ms > 0 and tick - P.hold_t >= P.hold_ms then
P.hold_ms = 0
local t = SP2.pk_table(P.so)
memory.write(base + real.seq_tables + 4 * 0x40, t:sub(1, 0x30))
memory.write(base + real.seq_len, memory.pack("u32", 0))
end
end
function SP2.pen_poll(base, tick)
local P = SP2.pen
if not P then P = {}; SP2.pen = P end
local bd = broadcast_defaults
local runup = SP2.cur("penalty_cut") ~= "timed"
if read_u32(base + real.sp_kind) == 7 then SP2.pk_on_air = tick end
if read_u32(base + real.sp_kind) ~= 7 or read_u32(base + real.sp_state) ~= 3 then
local half = SP2.match_half(base) or read_u32(base + real.aiw_half) or 0
if P.astart ~= false or P.half ~= half then
P.astart = false; P.half = half
P.after_last = SP2.cur("penalty_after")
for _, id in ipairs({ "penalty_hold", "penalty_cut", "penalty_after" }) do SP2.roll(id) end
runup = SP2.cur("penalty_cut") ~= "timed"
local shootout = half == 9
P.plan = bd.penalty_angle == "tv" and SP2.pk_plan(P.last_tpl) or nil
local t1
if P.plan then
P.last_tpl = P.plan.id
P.si, P.view, P.first_real = 1, 0, false
P.first = P.plan[1].view; P.stand_in = P.plan[1].taker and SP2.pk_filler(P) or nil
if P.stand_in then P.first = P.stand_in end
t1 = SP2.seq_table({ { P.first, 100 } }, SP2.pk_kick(shootout))
else
t1 = SP2.pk_table(shootout, true)
end
P.full = P.plan ~= nil or not t1; P.so = shootout
memory.write(base + real.seq_tables + 4 * 0x40, t1 or SP2.pk_table(shootout))
memory.write(base + real.pk_slot, memory.pack("u32", 0))
local stay = SP2.cur("penalty_after") == "stay"
for _, h in ipairs({ { 28, shootout and 1500 or 2200 }, { 27, shootout and 1500 or 2000 },
{ 74, shootout and 1500 or 2200 } }) do
memory.write(base + real.sp_views + h[1] * 128 + 0x50, memory.pack("u32", stay and 1 or h[2]))
end
end
if P.plan and P.stand_in and read_u32(base + real.sp_kind) == 7 and read_u32(base + real.sp_state) ~= 4 then
local slot = SP2.pk_near(base)
local first = slot and SP2.pk_resolve(base, P, 1, slot) or P.stand_in
P.first_real = slot ~= nil
if first ~= P.first then
P.first = first
local t = SP2.seq_table({ { first, 100 } }, 0, 0, 0, 0)
memory.write(base + real.seq_tables + 4 * 0x40, t:sub(1, 0x30))
end
end
return
end
local astart = read_u64(base + real.sp_astart) or 0
local now = read_u64(base + real.now) or 0
if P.astart ~= astart then
P.astart = astart; P.paced = false; P.zoomed = false; P.taker = nil; P.hist = {}
P.si, P.st0, P.view, P.waiting, P.loops, P.slot_set, P.closing = 1, tick, P.first, nil, 0, nil, 0
P.t_on, P.taker_t, P.cpu_kick, P.seen_t, P.hold_v, P.hslot = tick, nil, nil, false, nil, nil
P.mark, P.cut, P.track = nil, nil, {}
if P.plan then
local k = P.plan[1].kind
P.waiting = P.plan[1].taker and not P.first_real
P.seen_t = not P.waiting and (k == "T" or k == "F")
end
memory.write(base + real.pk_zoom_at, memory.pack("u64", 0))
local ready = SP2.PK_NEVER
if not runup or SP2.cur("penalty_cut") == "yours" then
ready = math.max(0, astart - (read_u64(base + real.kick_base) or astart) + (P.so and 6500 or 4000))
end
memory.write(base + real.seq_tables + 4 * 0x40 + 0x3c, memory.pack("u32", ready))
end
local kicked = (read_u32(base + real.kick_done) or 0) ~= 0
if kicked and P.reset ~= astart then
P.reset = astart
memory.write(base + real.seq_tables + 4 * 0x40 + 0x3c, memory.pack("u32", SP2.PK_NEVER))
end
if P.full == false then
local v = read_u32(base + real.sp_view) or 0
if SP2.PK_FIRST[v] or kicked then
P.full = true
local t = SP2.pk_table(P.so)
local keep = safe_read(base + real.seq_tables + 4 * 0x40 + 0x30, 0x10)
memory.write(base + real.seq_tables + 4 * 0x40, t:sub(1, 0x30) .. (keep or t:sub(0x31)))
end
end
local bx, bz = read_float(base + real.sp_ax) or 0, read_float(base + real.sp_az) or 0
if not P.taker then
P.taker = SP2.pk_near(base)
if P.taker then P.taker_t = tick end
end
if P.taker and not P.slot_set then
P.slot_set = true
memory.write(base + real.pk_slot, memory.pack("u32", P.taker + 1))
end
local who = P.taker or SP2.pk_near(base, 225)
if who ~= P.hslot then P.hslot = who; P.hist = {}; P.closing = 0 end
local d, h, tx, tz = nil, P.hist, nil, nil
if who then
local x, z = SP2.player_pos(base, who)
if x and z then
local dd = math.sqrt((x - bx) * (x - bx) + (z - bz) * (z - bz))
if h[#h] and math.abs(h[#h][2] - dd) > math.max(0.8, 0.008 * (tick - h[#h][1])) then
for i = #h, 1, -1 do h[i] = nil end
end
h[#h + 1] = { tick, dd }
while #h > 1 and tick - h[1][1] > 250 do table.remove(h, 1) end
P.closing = (tick - h[1][1] >= 100) and (h[1][2] - dd) * 1000 / (tick - h[1][1]) or 0
if who == P.taker then d, tx, tz = dd, x, z end
end
end
if P.plan and not kicked then SP2.pk_plan_poll(base, P, tick) end
if not P.plan and not kicked then SP2.pk_hold_poll(base, P, tick) end
SP2.pen_shot_log(base, P, tick)
local a = SP2.aiw_st and SP2.aiw_st.active
if a and tick - (SP2.aiw_st.last or 0) > 300 then a = nil end
if not P.paced and a and a.kind == 6 and (a.ai or 0) > 0 and a.raw and a.t1 then
P.paced = true
local fps = SP2.aiw_fps or 54
local kick = now + ((54 + (a.used or 0)) - a.raw) * 1000 / fps - (tick - a.t1)
local lead = (read_u32(base + real.kick_view) or 0) == 27 and math.random(5500, 8000) or math.random(3800, 5200)
local ready = math.max(1200, math.floor(kick - lead - (read_u64(base + real.kick_base) or 0)))
P.cpu_kick = tick + (kick - now)
if runup then ready = SP2.PK_NEVER end
if not kicked then memory.write(base + real.seq_tables + 4 * 0x40 + 0x3c, memory.pack("u32", ready)) end
if sider_ctx then
write_diagnostic(sider_ctx, string.format("penalty build-up: the CPU kicks in %.1f s; %s",
(kick - now) / 1000, runup and "the kick view as its taker runs up" or
string.format("the kick view %d ms after the start", ready)))
end
end
if not d then return end
if not P.cut and not P.zoomed and not kicked then
local left, v = SP2.pk_left_mark(P, tx, tz, bx, bz, tick)
if left then
P.cut = true
memory.write(base + real.seq_tables + 4 * 0x40 + 0x3c, memory.pack("u32", 0))
if sider_ctx then write_diagnostic(sider_ctx, string.format(
"penalty: the taker left his mark (slot %d, %.1f m from the ball, %.1f m/s): kick view now", P.taker, d, v)) end
end
end
if P.zoomed then return end
if d < 4.0 and tick - h[1][1] >= 120 and (h[1][2] - d) * 1000 / (tick - h[1][1]) >= 3.0 then
P.zoomed = true
local view = read_u32(base + real.sp_view) or 0
local on = view == 27 or view == 28 or view == 74
if on then
memory.write(base + real.pk_zoom_at, memory.pack("u64", now + 100))
else
memory.write(base + real.seq_tables + 4 * 0x40 + 0x3c, memory.pack("u32", 0))
memory.write(base + real.pk_zoom_at, memory.pack("u64", now + 450))
end
if sider_ctx then write_diagnostic(sider_ctx, string.format("penalty run-up (slot %d, %.1f m from the ball): kick view%s",
P.taker, d, on and " pushes in" or " now")) end
end
end
SP2.FK_FACE, SP2.FK_BOX = 84, 85
SP2.fk_templates = {
{ w = 14, "F", "W", "K", "T" }, { w = 12, "T", "K", "F" }, { w = 10, "W", "F", "K", "T" },
{ w = 10, "K", "F", "W", "T" }, { w = 10, "F", "K", "T" }, { w = 8, "M", "F", "W", "T" },
{ w = 8, "W", "K", "F" }, { w = 8, "T", "W", "K" }, { w = 7, "K", "T", "W", "F" },
{ w = 7, "M", "K", "T" }, { w = 6, "W", "K", "T" } }
SP2.FK_KIND_OF = { [68] = "T", [23] = "T", [24] = "T", [22] = "W", [21] = "K", [19] = "M", [29] = "B",
[SP2.FK_FACE] = "F", [SP2.FK_BOX] = "B", [1] = "T", [90] = "T", [91] = "T" }
SP2.FK_FLAG = 90
function SP2.fk_near_corner(bx, bz)
return bx and bz and bz >= 21.0 and math.abs(bx) >= 38.0
end
function SP2.fk_corner_view()
local bd = broadcast_defaults
local ang = bd.corner_angle
if ang == "mixed" then
local r = math.random(1, 100)
ang = (r <= bd.mix_corner_goal_line and "goalline") or
(r <= bd.mix_corner_goal_line + SP2.CORNER_FACE_PCT and "face") or "touchline"
end
return ({ touchline = SP2.FK_LINE, goalline = SP2.FK_FLAG, face = SP2.FK_FACE })[ang] or SP2.FK_LINE
end
SP2.FK_AI_WAIT, SP2.FK_RUNUP = 3.0, 700
function SP2.fk_place(base)
local bx, bz = read_float(base + real.sp_ax), read_float(base + real.sp_az)
if not bx or not bz or math.abs(bx) < 7.5 then return end
local g = bx >= 0 and 1 or -1
local side = bz >= -1.0 and 1 or -1
local fz = math.abs(bz) <= 18 and side * 13.0 or side * math.min(15.0, math.max(9.0, math.abs(bz) * 0.45))
SP2.write_view(base, SP2.FK_FACE, { 2, g * 53.6, fz, 1.5, 1, 1, 0.0, 0.0, 1.62, 0.6, 0.6, 0.6, 0, 0 },
{ fg = 3, kz = SP2.fk_push_on and SP2.FK_PUSH.kz or nil, push = SP2.fk_push_on and SP2.FK_PUSH.push or nil })
SP2.write_view(base, SP2.FK_BOX, { 2, g * 36.0, 36.8, 1.8, 1, 3, 11.0, 0.0, 1.0, 11.0, 7.5, 5.0, 0, 1 },
{ fg = 4, motion = 1, track = 2 })
local cp = SP2.fk_push_on and SP2.CORNER_PUSH or {}
SP2.write_view(base, SP2.FK_FLAG, { 2, g * 52.9, 35.2, 1.25, 1, 3, 12.0, 0.0, 1.0, 9.0, 7.5, 6.0, 0, 0.2 },
{ fg = 3, kz = cp.kz, push = cp.push })
SP2.write_view(base, SP2.FK_BOX_HIGH, { 2, g * 54.5, 0.0, 6.0, 1, 3, 11.0, 0.0, 1.0, 16.0, 12.0, 9.0, 0, 1 },
{ fg = 4, motion = 1, track = 2 })
SP2.write_view(base, SP2.FK_BOX_NET, { 2, g * 54.4, side * 1.6, 1.6, 1, 3, 9.5, 0.0, 1.2, 9.0, 7.0, 5.0, 0, 1 },
{ fg = 4, motion = 1, track = 2 })
SP2.write_view(base, SP2.FK_LINE, { 1, -4.5, 36.8, 1.6, 1, 1, -3.0, -12.0, 1.3, 9.0, 6.0, 4.0, 0, 0.15 },
{ fg = 1, kz = cp.kz, push = cp.push })
SP2.write_view(base, SP2.FK_CU, { 2, g * 38.5, 36.8, 1.7, 1, 1, 0.0, 0.0, 1.5, 2.2, 1.6, 1.1, 0, 0 },
{ fg = 4, track = 3 })
SP2.write_view(base, SP2.FK_CU_FACE, { 2, g * 38.5, 36.8, 1.7, 1, 1, 0.0, 0.0, 1.62, 0.6, 0.6, 0.6, 0, 0 },
{ fg = 4, track = 3 })
local st0 = read_u64(base + real.sp_start) or 0
if SP2.fk_cv_t ~= st0 then SP2.fk_cv_t, SP2.fk_cv = st0, SP2.fk_corner_view() end
local near = SP2.fk_near_corner(bx, bz) and SP2.cur("fk_wide") ~= "same"
local want = near and (SP2.fk_cv == SP2.FK_FACE and SP2.FK_LINE or SP2.fk_cv) or 24
local tb = base + real.seq_tables + 2 * 0x40
for i = 0, 5 do
local v = read_u32(tb + i * 4)
if (v == 24 or v == SP2.FK_LINE or v == SP2.FK_FLAG) and v ~= want then memory.write(tb + i * 4, memory.pack("u32", want)) end
end
end
SP2.FK_BOX_HIGH, SP2.FK_BOX_NET = 88, 89
SP2.FK_LINE, SP2.FK_CU, SP2.FK_CU_FACE = 91, 92, 93
function SP2.fk_box_view()
return ({ [7] = 29, [14] = SP2.FK_BOX, [15] = SP2.FK_BOX_HIGH, [30] = SP2.FK_BOX_NET })[SP2.box_view_pick()] or 29
end
function SP2.fk_step(kind)
local bd = broadcast_defaults
if kind == "F" then return { kind = "F", view = SP2.FK_FACE, ms = math.random(2400, 3000), taker = true } end
if kind == "T" then
local fr = SP2.fv("freekick_framing")
local v = (fr == "standard" or fr == "tight") and 23 or 68
return { kind = "T", view = v, ms = math.random(3000, 3800), taker = true }
end
if kind == "W" then return { kind = "W", view = 22, ms = math.random(2400, 3000) } end
if kind == "K" then return { kind = "K", view = 21, ms = math.random(2400, 3200) } end
if kind == "M" then return { kind = "M", view = 19, ms = math.random(2800, 3400) } end
if kind == "C" then
return { kind = "C", view = SP2.sp_face("box_framing") and SP2.FK_CU_FACE or SP2.FK_CU, ms = math.random(2400, 3000) }
end
return { kind = "B", view = SP2.fk_box_view(), ms = math.random(3000, 3800) }
end
function SP2.fk_plan(var, first, bx, bz)
local bd = broadcast_defaults
local k0 = SP2.FK_KIND_OF[first] or "M"
local kinds
local flag = false
if var == 2 and SP2.cur("fk_wide") ~= "same" then
local o = bd.corner_order
if o == "mixed" then o = ({ "box", "taker", "taker_box_taker", "box_taker_box" })[math.random(4)] end
kinds = ({ box = { "B", "F" }, taker = { "T", "B" }, taker_box_taker = { "T", "B", "F" },
box_taker_box = { "B", "F", "B2" } })[o] or { "B", "F" }
if (kinds[1] == "B") ~= (k0 == "B") then kinds[1] = k0 end
flag = SP2.fk_near_corner(bx, bz)
if SP2.fk_box_go == false then
for i = #kinds, 2, -1 do if kinds[i] == "B" or kinds[i] == "B2" then table.remove(kinds, i) end end
for i = #kinds, 2, -1 do if kinds[i] == kinds[i - 1] then table.remove(kinds, i) end end
if #kinds == 1 then kinds[2] = kinds[1] == "F" and "T" or "F" end
elseif math.random(1, 100) <= setpiece_chances[bd.box_closeup].chance then
for i = 1, #kinds do
if kinds[i] == "B" or kinds[i] == "B2" then table.insert(kinds, i + 1, "C"); break end
end
if kinds[#kinds] == "C" then kinds[#kinds + 1] = "T" end
end
elseif bd.freekick_angle == "tv" then
local set = (SP2.fk_orders[bd.fk_order] or SP2.fk_orders.varied)[2]
local total, pick = 0, nil
local last = SP2.fk_last_tpl
local function ok(i) return (not set or set[i]) and i ~= last end
for i, t in ipairs(SP2.fk_templates) do if ok(i) then total = total + t.w end end
if total == 0 then last = nil; for i, t in ipairs(SP2.fk_templates) do if ok(i) then total = total + t.w end end end
local r = math.random() * total
for i, t in ipairs(SP2.fk_templates) do
if ok(i) then r = r - t.w; if r < 0 then pick = t; SP2.fk_last_tpl = i; break end end
end
pick = pick or SP2.fk_templates[1]
kinds = {}
for _, k in ipairs(pick) do kinds[#kinds + 1] = k end
if kinds[1] ~= k0 then table.insert(kinds, 1, k0) end
for i = #kinds, 2, -1 do if kinds[i] == kinds[i - 1] then table.remove(kinds, i) end end
else
return nil
end
local face = SP2.sp_face("freekick_framing")
if face then
local ts, has = {}, false
for i = 2, #kinds do
if kinds[i] == "T" then ts[#ts + 1] = i elseif kinds[i] == "F" then has = true end
end
if not has and #ts > 0 then kinds[ts[math.random(1, #ts)]] = "F" end
for i = #kinds, 2, -1 do if kinds[i] == kinds[i - 1] then table.remove(kinds, i) end end
end
local plan, box1 = {}, nil
local cview = flag and not face and (SP2.fk_cv or SP2.fk_corner_view())
for i, k in ipairs(kinds) do
local st = SP2.fk_step(k == "B2" and "B" or k)
if k == "B2" and st.view == box1 then st.view = box1 == 29 and SP2.FK_BOX or 29 end
if st.kind == "B" then box1 = box1 or (i == 1 and first or st.view) end
if cview and i > 1 and st.taker then st.view = cview end
if i == 1 then st.view = first end
plan[#plan + 1] = st
end
for i = 2, #plan do
if plan[i].kind == "B" and plan[i - 1].kind == "B" and plan[i].view == plan[i - 1].view then
plan[i].view = plan[i].view == 29 and SP2.FK_BOX or 29
end
end
plan[#plan].ms = 0
return plan
end
function SP2.fk_show(base, Q, view)
if view == Q.view then return end
local t = SP2.seq_table({ { view, 100 } }, 0, 0, 0, 0)
memory.write(base + real.seq_tables + Q.var * 0x40, t:sub(1, 0x30))
memory.write(base + real.seq_len, memory.pack("u32", 0))
Q.view = view
end
function SP2.fk_cu_follow(base)
return SP2.fk_slot_follow(base, SP2.bxc and SP2.bxc.slot)
end
function SP2.fk_slot_follow(base, slot)
local obj = slot and SP2.player_obj(base, slot)
local x, z = nil, nil
if obj then x, z = SP2.player_pos(base, slot) end
if not x then return false end
memory.write(base + real.cu_px, memory.pack("f", x) .. memory.pack("f", z))
memory.write(base + real.cu_pobj, memory.pack("u64", obj))
return true
end
function SP2.fk_plan_poll(base, Q, tick)
if Q.cut or (Q.closing or 0) >= 2.2 then return end
local step = Q.plan[Q.si]
if not step then return end
local on = tick - Q.st0
local function follow(st) if st.kind == "S" then return SP2.fk_slot_follow(base, st.slot) end return SP2.fk_cu_follow(base) end
if step.kind == "C" or step.kind == "S" then follow(step) end
if step.ms > 0 then
if on >= step.ms and Q.plan[Q.si + 1] then
local nxt = Q.plan[Q.si + 1]
if (nxt.kind == "C" or nxt.kind == "S") and not follow(nxt) then
table.remove(Q.plan, Q.si + 1)
if not Q.plan[Q.si + 1] then step.ms = 0; return end
nxt = Q.plan[Q.si + 1]
end
Q.si = Q.si + 1; Q.st0 = tick
SP2.fk_show(base, Q, (nxt.taker and not Q.taker) and (Q.view == 22 and 21 or 22) or nxt.view)
end
return
end
if on >= 7000 and (Q.loops or 0) < 3 then
Q.loops = (Q.loops or 0) + 1
step.ms = 1
local away = SP2.fk_step(Q.loops % 2 == 1 and "K" or "W")
local back = SP2.fk_step(Q.loops % 2 == 1 and "F" or "T")
back.ms = 0
Q.plan[#Q.plan + 1] = away; Q.plan[#Q.plan + 1] = back
end
end
function SP2.fk_add_player(base, tick, Q, slot)
if Q.cut or (Q.closing or 0) >= 2.2 then return "nothing (the free kick about to be taken)" end
local step = Q.plan[Q.si]
if not step then return "nothing (a set piece's own shots)" end
for i = Q.si, #Q.plan do
if Q.plan[i].kind == "S" then return "already in the free kick's shots" end
end
if not SP2.fk_slot_follow(base, slot) then return "nothing (he can't be read)" end
if step.kind == "C" then SP2.fk_cu_follow(base) end
local _, pz = SP2.player_pos(base, slot)
local face = (pz or 0) >= -10
local ms = math.random(3800, 4800)
table.insert(Q.plan, Q.si + 1, { kind = "S", view = face and 86 or 63, ms = ms, slot = slot })
if step.ms == 0 then
table.insert(Q.plan, Q.si + 2, { kind = step.kind, view = step.view, ms = 0, taker = step.taker })
end
step.ms = math.max(tick - Q.st0, 1200)
return string.format("in the free kick's shots next, %s v%d %.1fs", SP2.slot_name(slot), face and 86 or 63, ms / 1000)
end
function SP2.rs_add_player(base, tick, slot, var)
local astart = read_u64(base + real.sp_astart) or 0
local G = SP2.rsp
if G and G.astart == astart then return "already in the restart's shots" end
if (read_u32(base + real.kick_done) or 0) ~= 0 then return "nothing (the restart taken)" end
local tb = base + real.seq_tables + var * 0x40
local now = read_u64(base + real.now) or 0
local on = now - (read_u64(base + real.kick_base) or now)
local ready = read_u32(tb + 0x3c) or 0
if on >= ready then return "nothing (the kick view on air)" end
local keep = safe_read(tb, 0x40)
if not keep or not SP2.fk_slot_follow(base, slot) then return "nothing (he can't be read)" end
if not SP2.aiw_on then return "nothing (the CPU's restart can't be held for it)" end
local _, pz = SP2.player_pos(base, slot)
local face = (pz or 0) >= -10
local ms = math.random(3800, 4800)
SP2.rsp = { astart = astart, slot = slot, t0 = tick, ms = ms, var = var, keep = keep }
memory.write(tb, SP2.seq_table({ { face and 86 or 63, 100 } }, 0, 0, 0, 0):sub(1, 0x30))
memory.write(tb + 0x3c, memory.pack("u32", math.max(ready, math.max(on, 0) + ms + 300)))
memory.write(base + real.seq_len, memory.pack("u32", 0))
return string.format("in the %s's shots next, %s v%d %.1fs", var == 0 and "goal kick" or "free kick", SP2.slot_name(slot),
face and 86 or 63, ms / 1000)
end
function SP2.rsp_poll(base, tick)
local G = SP2.rsp
if not G then return end
local kind, st = read_u32(base + real.sp_kind), read_u32(base + real.sp_state)
local tb = base + real.seq_tables + G.var * 0x40
if st ~= 3 or (kind ~= 5 and kind ~= 6) or (read_u64(base + real.sp_astart) or 0) ~= G.astart or tick - G.t0 > 20000 then
memory.write(tb, G.keep); SP2.rsp = nil
return
end
local st_ = SP2.aiw_st
local aw = st_ and st_.active
if tick - G.t0 < G.ms + 300 and aw and tick - (st_.last or 0) <= 300 and (aw.ai or 0) > 0 then
local raw = read_u32(base + real.aiw_raw) or 0
if raw >= 0x80000000 then raw = raw - 0x100000000 end
local cur = read_u32(base + real.aiw_cur) or 0
if not G.seen then G.seen = math.max(0, raw - cur) end
if raw - G.seen > cur then memory.write(base + real.aiw_cur, memory.pack("u32", raw - G.seen)) end
end
if tick - G.t0 < G.ms then SP2.fk_slot_follow(base, G.slot)
elseif not G.back then
G.back = true
memory.write(tb, G.keep:sub(1, 0x30)); memory.write(base + real.seq_len, memory.pack("u32", 0))
end
end
SP2.CB_NEAR, SP2.CB_STILL, SP2.CB_STILL_MS, SP2.CB_CLEAR, SP2.CB_OTHERS, SP2.CB_AWAY = 5.0, 0.6, 700, 1.6, 1.2, 1.3
function SP2.cb_eye(ax, az, cx, cz)
local dx, dz = 0.45 * (ax >= 0 and 1 or -1), 0.9 * (az >= 0 and 1 or -1)
local n = math.sqrt(dx * dx + dz * dz)
return math.max(-54.5, math.min(54.5, cx + 2.0 * dx / n)), math.max(-37.0, math.min(37.0, cz + 2.0 * dz / n))
end
function SP2.cb_poll(base, tick)
local kind, st = read_u32(base + real.sp_kind), read_u32(base + real.sp_state)
if kind ~= 2 or st ~= 3 then SP2.cb = nil; return end
local astart = read_u64(base + real.sp_astart) or 0
local C = SP2.cb
if not C or C.astart ~= astart then
C = { astart = astart, want = SP2.cb_near, logged = {} }
SP2.cb = C
end
local ax, az = read_float(base + real.sp_ax), read_float(base + real.sp_az)
if not C.want or not ax or not az or az < 0 then return end
local function log(k, t)
if sider_ctx and not C.logged[k] then C.logged[k] = true; write_diagnostic(sider_ctx, "corner, behind the taker: " .. t) end
end
local pos, tk, d2 = {}, nil, 36.0
for slot = 0, 21 do
local x, z = SP2.player_pos(base, slot)
if x then
pos[slot] = { x, z }
local d = (x - ax) ^ 2 + (z - az) ^ 2
if d < d2 then tk, d2 = slot, d end
end
end
if tk ~= C.tk then C.tk, C.px, C.pz, C.pt, C.still = tk, nil, nil, nil, nil end
if tk then
local x, z = pos[tk][1], pos[tk][2]
if not C.pt then C.px, C.pz, C.pt = x, z, tick
elseif tick - C.pt >= 100 then
local v = math.sqrt((x - C.px) ^ 2 + (z - C.pz) ^ 2) * 1000 / (tick - C.pt)
if v < SP2.CB_STILL then C.still = C.still or C.pt else C.still = nil end
C.px, C.pz, C.pt = x, z, tick
end
end
local function clear(ex, ez, lim, skip)
for slot = 0, 21 do
local p = pos[slot]
if p and slot ~= skip and (p[1] - ex) ^ 2 + (p[2] - ez) ^ 2 < lim * lim then return slot end
end
end
local why
local ex, ez
if not tk then why = "nobody at the ball"
elseif math.sqrt(d2) > SP2.CB_NEAR then
why = string.format("the taker %.1f m from the ball, at (%.1f, %.1f)", math.sqrt(d2), pos[tk][1], pos[tk][2])
elseif not C.still or tick - C.still < SP2.CB_STILL_MS then why = "the taker still walking"
else
ex, ez = SP2.cb_eye(ax, az, pos[tk][1], pos[tk][2])
local dt = math.sqrt((pos[tk][1] - ex) ^ 2 + (pos[tk][2] - ez) ^ 2)
if dt < SP2.CB_CLEAR then
why = string.format("the operator's spot %.1f m from him (the boards; he is at (%.1f, %.1f))", dt, pos[tk][1], pos[tk][2])
elseif clear(ex, ez, SP2.CB_OTHERS, tk) then why = "another player by the operator's spot" end
end
local i, n = read_u32(base + real.cpl_i) or 0, read_u32(base + real.cpl_n) or 0
if n > 6 then return end
local cv = i < n and (read_u32(base + real.cpl_v + i * 4) or 0) or 0
if not why and not C.ins and i < n - 1 and (n < 6 or i < n - 2) and cv % 256 == 1 and math.floor(cv / 256) % 256 == 1 then
C.ins, C.ins_j, C.ins_old = true, i + 1, nil
if n < 6 then
for j = n - 1, i + 1, -1 do
memory.write(base + real.cpl_v + (j + 1) * 4, memory.pack("u32", read_u32(base + real.cpl_v + j * 4) or 0))
memory.write(base + real.cpl_ms + (j + 1) * 4, memory.pack("u32", read_u32(base + real.cpl_ms + j * 4) or 0))
end
memory.write(base + real.cpl_ms + (i + 1) * 4, memory.pack("u32", math.random(2600, 3400)))
memory.write(base + real.cpl_n, memory.pack("u32", n + 1)); n = n + 1
else
C.ins_old = read_u32(base + real.cpl_v + (i + 1) * 4) or 0
end
memory.write(base + real.cpl_v + (i + 1) * 4, memory.pack("u32", SP2.CORNER_BEHIND + 256))
memory.write(base + real.tp_hit, memory.pack("u32", 1))
log("after", "next, after the touchline shot of him (he stood at the ball for 0.7 s)")
end
if C.ins_j and C.ins_j ~= i + 1 then C.ins_j = nil end
if why and C.ins_j and C.ins_j < n then
local j0 = C.ins_j
if C.ins_old then
memory.write(base + real.cpl_v + j0 * 4, memory.pack("u32", C.ins_old))
else
for j = j0, n - 2 do
memory.write(base + real.cpl_v + j * 4, memory.pack("u32", read_u32(base + real.cpl_v + (j + 1) * 4) or 0))
memory.write(base + real.cpl_ms + j * 4, memory.pack("u32", read_u32(base + real.cpl_ms + (j + 1) * 4) or 0))
end
memory.write(base + real.cpl_n, memory.pack("u32", n - 1)); n = n - 1
end
C.ins_j = nil
log("undo", "taken out again before it came on (" .. why .. ")")
end
for j = i + 1, n - 2 do
local e = read_u32(base + real.cpl_v + j * 4) or 0
if math.floor(e / 256) % 256 == 1 and (e % 256 == 1 or e % 256 == SP2.CORNER_BEHIND) then
local want = (why and 1 or SP2.CORNER_BEHIND) + 256
if e ~= want then memory.write(base + real.cpl_v + j * 4, memory.pack("u32", want)) end
end
end
local cur = i < n and (read_u32(base + real.cpl_v + i * 4) or 0) % 256
if cur == SP2.CORNER_BEHIND then
log("on", string.format("on air (he had stood at the ball for 0.7 s, %.1f m from it)", math.sqrt(d2)))
local ocx, ocz = read_float(base + real.orb_cx), read_float(base + real.orb_cz)
if ocx and ocz then
local oex, oez = SP2.cb_eye(ax, az, ocx, ocz)
local who = clear(oex, oez, SP2.CB_AWAY)
if who and (read_u32(base + real.tp_hit) or 0) == 0 then
memory.write(base + real.tp_hit, memory.pack("u32", 1))
log("away", string.format("%s within %.1f m of the operator - the next shot", SP2.slot_name(who), SP2.CB_AWAY))
end
end
elseif cur == 1 and why and i > 0 then
log("not", "the touchline side instead (" .. why .. ")")
end
end
function SP2.fk_poll(base, tick)
local Q = SP2.fkq
if not Q then Q = {}; SP2.fkq = Q end
local kind, st = read_u32(base + real.sp_kind), read_u32(base + real.sp_state)
if kind == 6 and st == 1 then SP2.fk_place(base) end
if kind == 6 and st ~= 3 then SP2.tl_table(base) end
if kind ~= 6 or st ~= 3 then
if Q.astart then
Q.astart, Q.plan = nil, nil
if Q.slot_set then memory.write(base + real.pk_slot, memory.pack("u32", 0)); Q.slot_set = nil end
memory.write(base + real.seq_tables + Q.var * 0x40, SP2.fk_table(Q.var))
end
return
end
local var = read_u32(base + real.variant)
if var ~= 1 and var ~= 2 then return end
local astart = read_u64(base + real.sp_astart) or 0
local now = read_u64(base + real.now) or 0
local tables = base + real.seq_tables + var * 0x40
if Q.astart ~= astart then
Q.astart, Q.var, Q.t_on, Q.st0, Q.si, Q.loops = astart, var, tick, tick, 1, 0
Q.taker, Q.slot_set, Q.cut, Q.paced, Q.closing = nil, nil, nil, nil, 0
Q.hist, Q.mark, Q.track = {}, nil, {}
SP2.fk_place(base)
memory.write(tables + 0x3c, memory.pack("u32", SP2.FK_MAX_MS))
Q.view = read_u32(base + real.sp_view) or 0
Q.plan = SP2.fk_plan(var, Q.view, read_float(base + real.sp_ax), read_float(base + real.sp_az))
if Q.plan then
memory.write(tables, SP2.seq_table({ { Q.view, 100 } }, 0, 0, 0, 0):sub(1, 0x30))
elseif SP2.fv("freekick_framing") == "face" then
memory.write(tables, SP2.seq_table(SP2.fk_firsts(broadcast_defaults, true)[var == 2 and 2 or 1],
0, 0, 0, 0):sub(1, 0x30))
end
if sider_ctx then
local names = {}
for i, e in ipairs(Q.plan or {}) do names[i] = e.kind end
write_diagnostic(sider_ctx, string.format("free kick build-up (%s): %s", var == 2 and "wide" or "central",
Q.plan and table.concat(names, " ") or "the shots of Before the kick in turn"))
end
end
local kicked = (read_u32(base + real.kick_done) or 0) ~= 0
if kicked then return end
local bx, bz = read_float(base + real.sp_ax) or 0, read_float(base + real.sp_az) or 0
if not Q.taker then
Q.taker = SP2.pk_near(base, 42.25)
if Q.taker then Q.taker_t = tick end
end
if Q.taker and not Q.slot_set then
Q.slot_set = true
memory.write(base + real.pk_slot, memory.pack("u32", Q.taker + 1))
end
if Q.plan then SP2.fk_plan_poll(base, Q, tick) end
local a = SP2.aiw_st and SP2.aiw_st.active
if a and tick - (SP2.aiw_st.last or 0) > 300 then a = nil end
if not Q.paced and a and a.kind == 5 and (a.ai or 0) > 0 and a.raw and a.t1 then
Q.paced = true
local fps = SP2.aiw_fps or 54
local kick = now + (SP2.FK_AI_WAIT * 54 + (a.used or 0) - a.raw) * 1000 / fps + SP2.FK_RUNUP - (tick - a.t1)
local ready = math.max(0, math.floor(kick - math.random(2600, 3600) - (read_u64(base + real.kick_base) or 0)))
memory.write(tables + 0x3c, memory.pack("u32", ready))
if sider_ctx then
write_diagnostic(sider_ctx, string.format("free kick build-up: the CPU kicks in %.1f s; the kick view %d ms after the start",
(kick - now) / 1000, ready))
end
end
if Q.cut then return end
local why, dwhy
local hs = Q.hist
Q.closing = 0
for slot = 1, 21 do
local x, z = nil, nil
if slot ~= 11 then x, z = SP2.player_pos(base, slot) end
local d = x and z and math.sqrt((x - bx) * (x - bx) + (z - bz) * (z - bz))
if d and d < 7.0 then
local h = hs[slot]
if not h then h = {}; hs[slot] = h end
if h[#h] and math.abs(h[#h][2] - d) > math.max(0.8, 0.008 * (tick - h[#h][1])) then
for k = #h, 1, -1 do h[k] = nil end
end
h[#h + 1] = { tick, d }
while #h > 1 and tick - h[1][1] > 250 do table.remove(h, 1) end
local c = (tick - h[1][1] >= 120) and (h[1][2] - d) * 1000 / (tick - h[1][1]) or 0
if c > Q.closing then Q.closing = c end
if not why and c >= 2.5 and d < 6.0 then why = string.format("runs at the ball (%.1f m/s)", c); dwhy = d end
if not why and slot == Q.taker then
local left, v = SP2.pk_left_mark(Q, x, z, bx, bz, tick, 36.0)
if left then why = string.format("leaves his mark (%.1f m/s)", v); dwhy = d end
end
else
hs[slot] = nil
end
end
if why then
Q.cut = true
memory.write(tables + 0x3c, memory.pack("u32", 0))
if sider_ctx then
write_diagnostic(sider_ctx, string.format("free kick: the taker %s, %.1f m from the ball: kick view now", why, dwhy))
end
end
end
function SP2.offline(base, tick)
SP2.off_since = SP2.off_since or tick
if SP2.off_done or tick - SP2.off_since < 1000 then return end
SP2.off_done = true
for _, off in ipairs({ real.sp_ms, real.cu_pobj, real.tk_camp, real.kick_eta }) do
memory.write(base + off, string.rep("\0", 8))
end
memory.write(base + real.ms_half, string.rep("\255", 8))
memory.write(base + real.box_ready, memory.pack("u32", 0))
memory.write(base + real.sp_state, memory.pack("u32", 0))
SP2.fp, SP2.face_pct = nil, nil
SP2.kp = nil
if SP2.rsp then memory.write(base + real.seq_tables + SP2.rsp.var * 0x40, SP2.rsp.keep); SP2.rsp = nil end
SP2.st_on, SP2.cb, SP2.ev_on, SP2.st_from = nil, nil, nil, nil
memory.write(base + real.fg_snap, string.rep("\0", 8))
memory.write(base + real.tk_ph_ok, memory.pack("u32", 0))
if SP2.opt_pending then set_runtime_options() end
end
function SP2.face_text(base, at, held)
local function f(o) return read_float(base + at + o) or 0 end
local function u(o) return read_u32(base + at + o) or 0 end
local s = safe_read(base + at + 0x50, 0x118) or string.rep("\0", 0x118)
local function b(o) return s:byte(o + 1) end
local function sf(o) return memory.unpack("f", s:sub(o + 1, o + 4)) end
local function layer(name, c, w, t)
return string.format("%s clips %d %d %d %d weights %.2f %.2f %.2f %.2f times %.2f %.2f %.2f %.2f", name,
b(c), b(c + 1), b(c + 2), b(c + 3), sf(w), sf(w + 4), sf(w + 8), sf(w + 12), sf(t), sf(t + 4), sf(t + 8), sf(t + 12))
end
local what, bone, bones = u(8) % 256, u(4), u(0xc)
local clips = {}
for i = 0, 7 do clips[#clips + 1] = tostring(memory.unpack("i32", memory.pack("u32", u(0x30 + 4 * i)))) end
local head
if held then
local why = ({ "translation", "rotation length", "rotation angle", "bone count" })[what] or "?"
local tt, rt = read_u64(base + real.fg_ttab) or 0, read_u64(base + real.fg_rtab) or 0
local function v4(a) local r = {} for i = 0, 3 do r[#r + 1] = string.format("%.3f", read_float(a + 4 * i) or 0) end return table.concat(r, " ") end
head = string.format("face pose unsound (player %d, bone %d of %d: %s): translation %s (neutral %s), rotation %s (neutral %s)",
u(0), bone, bones, why, v4(base + at + 0x10), bone < 32 and v4(tt + 16 * bone) or "-",
v4(base + at + 0x20), bone < 32 and v4(rt + 16 * bone) or "-")
else
local d = math.min(1, math.max(0, f(0x190)))
head = string.format("face pose sound (player %d, %d bones; moves up to %.1f cm and %.0f degrees from the neutral face)",
u(0), bones, 100 * f(0x18c), math.deg(2 * math.acos(d)))
end
local fixed = math.floor(u(8) / 256)
local ctl = string.format("; control %x %x %x %x %x %x %x node %x %.3f", u(0x168), u(0x16c), u(0x170),
u(0x174), u(0x178), u(0x17c), u(0x180), u(0x184), f(0x188))
return string.format("%s; motion %d; %s; %s; hands %s / %s; layers in the game %s%s%s", head,
b(0) + 256 * b(1), layer("base", 0x29, 0x30, 0x40), layer("add", 0x59, 0x60, 0x70),
layer("L", 0x89, 0x90, 0xa0), layer("R", 0xb9, 0xc0, 0xd0), table.concat(clips, " "),
fixed > 0 and string.format("; add layers set to 0 (no add clip): mask %d", fixed) or "", ctl)
end
function SP2.face_poll(base, tick)
if not SP2.face_addr then return end
local enf = (broadcast_defaults.faces == "on" and SP2.match_half(base) ~= 9) and 1 or 0
if read_u32(base + real.fg_enforce) ~= enf then memory.write(base + real.fg_enforce, memory.pack("u32", enf)) end
if not sider_ctx then return end
local F = SP2.fp
if not F then
F = { t = tick, n = 0, n_ok = 0, sent = read_u32(base + real.fg_sent) or 0, held = read_u32(base + real.fg_held) or 0,
fixed = read_u32(base + real.fg_fixed) or 0, unp = read_u32(base + real.fg_unp) or 0 }
SP2.fp = F
end
local on = broadcast_defaults.faces == "on" or SP2.match_half(base) == 9
if not on then F.n, F.n_ok = 0, 0; return end
local due = not F.arm or tick - F.arm >= 5000
for _, e in ipairs({ { real.fg_snap, real.fg_hs, true, "n" }, { real.fg_snap_ok, real.fg_os, false, "n_ok" } }) do
local st = read_u32(base + e[1])
if st == 2 then
if F[e[4]] < 8 and SP2.dev_menu then write_diagnostic(sider_ctx, SP2.face_text(base, e[2], e[3])); F[e[4]] = F[e[4]] + 1 end
memory.write(base + e[1], memory.pack("u32", 0))
elseif st == 0 and F[e[4]] < 8 and due and SP2.dev_menu then
memory.write(base + e[1], memory.pack("u32", 1))
end
end
if due then F.arm = tick end
if tick - F.t >= 30000 then
local sent, held, fixed = read_u32(base + real.fg_sent) or 0, read_u32(base + real.fg_held) or 0, read_u32(base + real.fg_fixed) or 0
local unp = read_u32(base + real.fg_unp) or 0
local ds, dh = sent - (F.sent or sent), held - (F.held or held)
if ds + dh > 0 then
SP2.face_pct = math.floor(100 * ds / (ds + dh) + 0.5)
write_diagnostic(sider_ctx, string.format("faces: %d poses sound, %d not (%s), %d with add layers set to 0, %d paused faces woken",
ds, dh, enf == 1 and "the neutral face instead" or "shown as the game makes them",
fixed - (F.fixed or fixed), unp - (F.unp or unp)))
end
F.t, F.sent, F.held, F.fixed, F.unp = tick, sent, held, fixed, unp
end
end
function SP2.keeper_poll(base, tick)
if not sider_ctx or (read_u32(base + real.keeper_chance) or 0) == 0 then return end
local K = SP2.kp
if not K then K = { n = 0 }; SP2.kp = K end
if K.n >= 12 or (read_u32(base + real.sp_phase) or 0) ~= 1 then K.slot, K.t0 = nil, nil; return end
local tl = read_u32(base + real.t_last)
if tl ~= 0 and tl ~= 11 then K.slot, K.t0, K.done = nil, nil, nil; return end
if K.slot ~= tl then K.slot, K.t0, K.done = tl, nil, nil end
local kind, st = read_u32(base + real.sp_kind) or 0, read_u32(base + real.sp_state) or 0
local kx, kz = SP2.player_pos(base, tl)
local bx, bz, by = read_float(base + real.sp_bx) or 0, read_float(base + real.sp_bz) or 0, read_float(base + real.cu_by) or 0
local who = string.format("%s keeper", tl == 0 and "home" or "away")
if kind == 9 and st == 3 then
if not K.done then
K.done, K.n = true, K.n + 1
write_diagnostic(sider_ctx, string.format("keeper with the ball (%s at %.1f, %.1f): the keeper shot (view %d)",
who, kx or 0, kz or 0, read_u32(base + real.sp_view) or 0))
end
return
end
local ok = kx and kz and math.abs(kx) >= 35.5 and math.abs(kz) <= 21 and (bx - kx) ^ 2 + (bz - kz) ^ 2 <= 1.96 and
by >= 0.5 and by <= 2.5
if not ok then K.t0 = nil; return end
K.t0 = K.t0 or tick
if K.done or tick - K.t0 < 1200 then return end
K.done, K.n = true, K.n + 1
local why = {}
local now = read_u64(base + real.now) or 0
if (read_u32(base + real.frequency) or 0) == 0 then why[#why + 1] = "the cut frequency (F) is off" end
local active = read_u32(base + real.active) or 0
if active ~= 0 then why[#why + 1] = string.format("another shot of ours on air (%d, kind %d, state %d)", active, kind, st) end
if kind == 3 and st ~= 0 then why[#why + 1] = string.format("the halfway camera (state %d)", st) end
local since = now - (read_u64(base + real.wide) or 0)
if since < 2000 then why[#why + 1] = string.format("our last shot ended %d ms before", since) end
local block = (read_u64(base + real.keeper_block) or 0) - now
if block > 0 then why[#why + 1] = string.format("held off %d ms more (a roll declined, or the last keeper shot)", block) end
local tp = read_u32(base + real.t_prev) or 99
local opp_t = read_u64(base + (tl == 0 and real.t_away_time or real.t_home_time)) or 0
if (tp > 21 or (tp >= 11) == (tl >= 11)) and now - opp_t > 6000 then
why[#why + 1] = string.format("not won from the other team (%s before him, the other team's last touch %.1f s before)",
tp <= 21 and SP2.slot_name(tp) or "nobody known", (now - opp_t) / 1000)
end
if #why == 0 then why[1] = "the roll (its frequency) declined it" end
write_diagnostic(sider_ctx, string.format("keeper with the ball (%s at %.1f, %.1f, the ball %.1f m up, %.1f s): no keeper shot - %s",
who, kx, kz, by, (tick - K.t0) / 1000, table.concat(why, "; ")))
end
function SP2.game_poll(base, tick)
SP2.aiw_poll(base, tick)
SP2.rp_poll(base, tick)
SP2.csn_poll(base, tick)
if broadcast_defaults.preset == "real" then SP2.occl_poll(base) end
SP2.head_poll(base)
SP2.face_poll(base, tick)
SP2.sm_poll(base, tick)
if broadcast_defaults.preset == "real" then
SP2.pen_poll(base, tick); SP2.fk_poll(base, tick); SP2.keeper_poll(base, tick)
SP2.cb_poll(base, tick)
SP2.rsp_poll(base, tick)
end
SP2.stop_poll(base); SP2.rec_poll(base, tick); SP2.oc_poll(base, tick); SP2.ofk_poll(base); SP2.corner_poll(base, tick)
if SP2.opt_pending and not SP2.opt_busy(base) then set_runtime_options() end
end
SP2.cu_events = { "GOAL", "OVER THE GOAL LINE", "OUT OF PLAY", "WHISTLE" }
function SP2.slot_name(s)
if not s then return "-" end
if s == 0 or s == 11 then return (s == 0 and "home" or "away") .. " keeper" end
return (s < 11 and "home slot " .. s) or ("away slot " .. (s - 11))
end
SP2.cu_framing_next = { standard = "tight", tight = "tv_close", tv_close = "face", face = "mixed", mixed = "tv",
tv = "standard" }
function SP2.cu_tv_frame()
local r = math.random(1, 100)
return (r <= 55 and 2) or (r <= 85 and 1) or (r <= 93 and 4) or 0
end
SP2.CU_FACE = { [0] = 78, [1] = 79, [2] = 80 }
SP2.CU_ALONG = { [32] = true, [33] = true, [34] = true, [35] = true, [36] = true, [37] = true, [52] = true,
[78] = true, [79] = true }
function SP2.cu_view(cam, f)
if f >= 3 then return SP2.CU_FACE[cam] or 78 end
return 32 + cam * 3 + f
end
function SP2.cu_wider(f) return f >= 3 and 2 or math.max(f - 1, 0) end
function SP2.cu_closer(f) return f >= 2 and 4 or f + 1 end
SP2.CEL_HT = { [0] = 45, [1] = 25, [2] = 94, [3] = 95 }
SP2.CEL_CORNER = 83
function SP2.cel_frame()
local v = broadcast_defaults.celebration_framing
local f = ({ standard = 0, tight = 1, tv_close = 2, face = 3 })[v]
if f then return f end
local r = math.random(1, 100)
if v == "mixed" then return (r <= 20 and 0) or (r <= 50 and 1) or (r <= 80 and 2) or 3 end
return (r <= 45 and 2) or (r <= 75 and 1) or 3
end
function SP2.cel_heading(c)
local vx, vz = c.vx or 0, c.vz or 0
local sp = math.sqrt(vx * vx + vz * vz)
local hx, hz = c.fx or 0, c.fz or 0
if sp >= 1.5 then hx, hz = vx / sp, vz / sp end
local x, z, g = c.x or 0, c.z or 0, c.G
local where = "side"
if (x * g > 28 and z > 4 and hz > -0.3 and hx * g > -0.3) or (x * g > 44 and z > 22) then where = "corner"
elseif hz > 0.35 then where = "near"
elseif hz < -0.35 then where = "far" end
return where, hx, hz, sp
end
function SP2.cel_corner(base, g, f)
local h1 = ({ [0] = 2.1, 1.25, 0.8, 0.45 })[f] or 1.25
local h0 = ({ [0] = 2.1, 2.0, 1.6, 1.25 })[f] or 2.0
local aim = ({ [0] = 0.95, 1.35, 1.5, 1.6 })[f] or 1.35
local k = h0 / h1
SP2.write_view(base, SP2.CEL_CORNER, { 2, g * 54.0, 37.0, 1.25, 1, 1, 0.0, 0.0, aim, h0, h0, h0, 0, 0 },
{ fg = 3, track = 3, motion = 2, kz = k > 1.01 and k or nil, push = k > 1.01 and 3500 or nil })
end
function SP2.cel_pick(c, j)
local role = c.roles[j]
local where, hx, hz, sp = SP2.cel_heading(c)
local w
if role == "S3" then
w = where == "far" and { { "ht", 100 } } or { { "psl", 70 }, { "ht", 30 } }
elseif c.sky and role == "S1" then
w = where == "corner" and { { "ht", 100 } } or
(where == "far" and { { "ht", 100 } } or { { "ht", 85 }, { "psl", 15 } })
elseif where == "corner" and role ~= "S1" then
w = { { "psl", 55 }, { "ht", 45 } }
elseif where == "corner" then
w = { { "ht", 100 } }
elseif where == "near" then
w = c.sky and { { "ht", 60 }, { "psl", 40 } } or { { "psl", 60 }, { "ht", 40 } }
elseif where == "far" then
w = { { "ht", 100 } }
else
w = { { "ht", 50 }, { "psl", 50 } }
end
local total, keep = 0, {}
for _, e in ipairs(w) do
if e[1] ~= c.kinds[j - 1] and not (c.shootout and e[1] ~= "ht") then keep[#keep + 1] = e; total = total + e[2] end
end
if #keep == 0 then keep = { { (c.kinds[j - 1] == "ht" and where ~= "far" and not c.shootout) and "psl" or "ht", 1 } }; total = 1 end
local r, kind = (c.r[j] or 0.5) * total, keep[#keep][1]
for _, e in ipairs(keep) do
r = r - e[2]
if r < 0 then kind = e[1]; break end
end
local f = c.f[j] or 2
if f >= 3 and sp >= 4.5 then f = 2 end
if f >= 3 and (c.z or 0) < -10 then f = 2 end
if f >= 3 and kind == "ht" then
if where ~= "far" and c.kinds[j - 1] ~= "psl" and not c.shootout and not (c.sky and role == "S1") and
not (where == "corner" and role == "S1") then
kind = "psl"
else
f = 2
end
end
if kind == "ht" then
if where == "far" and role ~= "S3" then f = math.min(f, 1) end
return kind, SP2.CEL_HT[f], c.G, f
elseif kind == "corner" then
return kind, SP2.CEL_CORNER, c.G, f
elseif kind == "hh" then
return kind, f >= 1 and 53 or 48, c.G, f
end
local gs = (hx >= 0 and 1 or -1) * 1.6
if hz > 0.25 then gs = math.max(-2.5, math.min(2.5, hx * (36.8 - (c.z or 0)) / hz / 8.0)) end
local x0, z0 = c.x or 0, c.z or 0
if SP2.flag_in_way(x0 + 8.0 * gs, 36.8, x0, z0) then
if not SP2.flag_in_way(x0 - 8.0 * gs, 36.8, x0, z0) then gs = -gs
else
if f >= 3 then f = 2 end
return "ht", SP2.CEL_HT[f], c.G, f
end
end
return kind, SP2.cu_view(0, f), gs, f
end
function SP2.cel_build(base, seq, list, add, p1, p2, G, sky, shootout, timing)
local c = { seq = seq, slot = p1, G = G, sky = sky, shootout = shootout, t0 = now_ms(),
roles = {}, f = {}, r = {}, kinds = {}, views = {}, gss = {} }
c.x, c.z = SP2.player_pos(base, p1)
c.fx, c.fz = SP2.player_facing(base, p1)
local opp = p2
if p2 and math.random(1, 100) <= 65 and c.x then
local best, d2 = nil, 256
local lo = p1 < 11 and 12 or 1
for s = lo, lo + 9 do
local x, z = SP2.player_pos(base, s)
if x and (x - c.x) ^ 2 + (z - c.z) ^ 2 < d2 then best, d2 = s, (x - c.x) ^ 2 + (z - c.z) ^ 2 end
end
opp = best or p2
end
local function scorer(role, lo, hi)
local j = #list + 1
c.roles[j], c.f[j], c.r[j] = role, SP2.cel_frame(), math.random()
local kind, view, gs, f = SP2.cel_pick(c, j)
c.kinds[j], c.views[j], c.gss[j] = kind, view, gs
if kind == "corner" and not c.row83 then SP2.cel_corner(base, G, f); c.row83 = f end
list[j] = { p1, view, gs, math.random(lo, hi) }
end
local function other(role, x, view, lo, hi)
add(x, view, lo, hi)
c.roles[#list] = role; c.kinds[#list] = role
end
local function group(lo, hi)
local r = math.random(1, 100)
local v = (shootout and (r <= 70 and 50 or 51)) or (sky and (r <= 80 and 50 or 52)) or
(r <= 60 and 50 or 52)
other("G", p1, v, lo, hi)
end
local function beaten(lo, hi)
local f = SP2.cel_frame()
local cam_ = sky and 1 or math.random(0, 1)
if f >= 3 then cam_ = 0 end
if opp then other("O", opp, shootout and SP2.CEL_HT[math.min(f, 2)] or SP2.cu_view(cam_, f), lo, hi) end
end
local delay
if sky then
scorer("S1", 3000, 3800); group(2800, 3400); scorer("S2", 2800, 3400)
if math.random(1, 100) <= 50 then beaten(1800, 2400) end
scorer("S3", 2800, 3600)
delay = timing == "instant" and (350 + math.random(0, 150)) or (600 + math.random(0, 300))
else
scorer("S1", 2600, 3400); scorer("S2", 2200, 3000); beaten(1800, 2400)
group(2800, 3400); scorer("S3", 2600, 3400)
delay = timing == "instant" and (180 + math.random(0, 100)) or (250 + math.random(0, 150))
end
c.n = #list
SP2.cel = c
return delay
end
SP2.WHIP_DEG = 50
SP2.LOST_MS, SP2.LOST_ON_MS = 300, 800
function SP2.whip_poll(base, tick)
if read_u32(base + real.sp_kind) ~= 8 or read_u32(base + real.sp_state) ~= 3 then SP2.whip = nil; return end
local vs = read_u64(base + real.fr_vs) or 0
local raw = vs ~= 0 and vs == (read_u64(base + real.vstart) or 0) and safe_read(base + real.fr_last, 28)
if not raw then return end
local function f(o) return tonumber(memory.unpack("f", raw:sub(o + 1, o + 4))) end
local dx, dz = f(0) - f(12), f(8) - f(20)
if not (dx == dx and dz == dz) or dx * dx + dz * dz < 0.01 or dx * dx + dz * dz > 1e8 then return end
local yaw = math.atan2(dx, dz)
local W = SP2.whip
if not W or W.vs ~= vs then SP2.whip = { vs = vs, yaw = yaw, t = tick }; return end
if W.done then return end
local L = f(24)
local slot = L and L > 0.001 and L < 10 and read_u32(base + real.cu_slot)
local px, pz = nil, nil
if slot and slot < 22 then px, pz = SP2.player_pos(base, slot) end
if px and pz then
local ux, uz = dx / math.sqrt(dx * dx + dz * dz), dz / math.sqrt(dx * dx + dz * dz)
local qx, qz = px - f(12), pz - f(20)
local fwd, side = qx * ux + qz * uz, math.abs(qx * uz - qz * ux)
local out = fwd < 0.5 or side > 0.9 * 0.5 * (16 / 9) * L * fwd
if out then W.out = W.out or tick else W.out = nil end
if W.out and tick - W.out >= SP2.LOST_MS and tick - W.t >= SP2.LOST_ON_MS then
memory.write(base + real.cu_len, memory.pack("u32", 0)); W.done = true
SP2.lost_n = (SP2.lost_n or 0) + 1
if sider_ctx then
write_diagnostic(sider_ctx, string.format("a close-up's player ran out of the picture (%s, %.1f m off its middle " ..
"at %.0f m): the next shot", SP2.slot_name(slot), side, fwd))
end
return
end
end
local turned = math.abs((yaw - W.yaw + math.pi) % (2 * math.pi) - math.pi)
if turned > math.rad(SP2.WHIP_DEG) and tick - W.t >= 250 then
memory.write(base + real.cu_len, memory.pack("u32", 0)); W.done = true
SP2.whip_n = (SP2.whip_n or 0) + 1
if sider_ctx then
write_diagnostic(sider_ctx, string.format("a close-up's camera turned %.0f degrees after its player (he ran past " ..
"it): the next shot", math.deg(turned)))
end
end
end
SP2.CHB_MIN, SP2.CHB_MAX = 3000, 8000
function SP2.chb_poll(base, tick, live)
local c = SP2.chb
if not c then return end
local ph = SP2.game_phase(base)
if (read_u32(base + real.cu_seq) or 0) ~= c.seq or tick - c.t0 > 60000 or (live and ph ~= 2 and ph ~= 3) then
SP2.chb = nil
return
end
local frames, nip = read_u32(base + real.tk_frames), read_u32(base + real.tk_nip_f)
local ours = live and (not (SP2.tk_ok and frames and nip) or (frames - nip) % 4294967296 >= 24)
local k, st = read_u32(base + real.sp_kind), read_u32(base + real.sp_state)
local on = k == 8 and st == 3
if not ours and (SP2.is_aim_cam(base) or SP2.fk_cam) then c.aim = true end
if not c.cut then
if on and ours then
c.on = c.on or tick; c.last = tick; c.idx = read_u32(base + real.cu_idx) or 0
elseif not ours then
c.cut = tick; c.aired = c.on and (c.last - c.on) or 0
elseif c.on then
SP2.chb = nil
end
return
end
if not ours then return end
if c.aim then
SP2.chb = nil
if sider_ctx then write_diagnostic(sider_ctx, "after the game's own camera for your restart: no close-ups back at your kick") end
return
end
if on then c.cut = nil; return end
local function log(s) if sider_ctx then write_diagnostic(sider_ctx, "after the game's replay or scene: " .. s) end end
local rem = math.min(SP2.CHB_MAX, c.held - c.aired)
if (st or 0) > 1 then SP2.chb = nil; return log("the restart's own shot is on") end
if rem < SP2.CHB_MIN or #c.list == 0 then
SP2.chb = nil
return log(string.format("the close-ups had run (%.1f of %.1f s)", c.aired / 1000, c.held / 1000))
end
local new, n = {}, #c.list
local first = (c.on and math.random(1, 100) > 50) and (c.idx or 0) + 1 or 0
for j = 0, (rem >= 6000 and 2 or 1) - 1 do
local e = c.list[(first + j) % n + 1]
new[#new + 1] = { e[1], e[2], e[3], e[4] }
end
local held = SP2.cu_stretch(new, rem, function() return false end)
if not held then SP2.chb = nil; return end
local function w32(off, v) memory.write(base + off, memory.pack("u32", v)) end
for i, e in ipairs(new) do
w32(real.cu_slots + (i - 1) * 4, e[1]); w32(real.cu_views + (i - 1) * 4, e[2])
memory.write(base + real.cu_gss + (i - 1) * 4, memory.pack("f", e[3])); w32(real.cu_lens + (i - 1) * 4, e[4])
end
w32(real.cu_n, #new)
local now = read_u64(base + real.now) or 0
memory.write(base + real.cu_due, memory.pack("u64", now + 100))
memory.write(base + real.ch_until, memory.pack("u64", now + math.min(20000, held + 3000)))
w32(real.ch_on, 1)
w32(real.cu_pending, c.seq)
local shots = {}
for i, e in ipairs(new) do shots[i] = string.format("%s v%d %.1fs", SP2.slot_name(e[1]), e[2], e[4] / 1000) end
log(string.format("back to the players, %s (%.1f s, the restart held)", table.concat(shots, ", "), held / 1000))
c.n = (c.n or 0) + 1
if c.n >= 2 then SP2.chb = nil; return end
c.list, c.held, c.on, c.last, c.cut, c.aired, c.idx = new, held, nil, nil, nil, nil, nil
end
SP2.ST_SITES = {
{ "ml", -0x4a3b5b, "48 89 05 ?? ?? ?? ?? 48 85 c0" },
{ "vt_ml", 0x170ac0f, "48 8d 05 ?? ?? ?? ?? 48 89 03" },
{ "mgr", 0x17435d8, "48 89 83 c0 8e 01 00" },
{ "vt_mgr", 0x181b5cd, "48 8d 05 ?? ?? ?? ?? 49 89 04 24" },
{ "sd", 0x181b709, "49 8d 8c 24 18 18 00 00" },
{ "scr", 0x181d882, "48 8d 9f e0 10 00 00" },
{ "vt_ps", 0x18436df, "48 8d 05 ?? ?? ?? ?? 49 89 06 bf 03 00 00 00 49 8d 5e 50" },
{ "req", 0x18439e3, "41 0f 10 00 0f 11 47 48" },
{ "focus", 0x182ab85, "48 89 84 fb f8 0a 00 00" },
{ "lineup", 0x1a31e0, "83 fa 02 73 12 48 63 c2 48 05 a3 00 00 00 48 8d 04 80 48 8b 04 c1 c3 48 8b 81 78 19 00 00" },
{ "vt_ev", 0x183e974, "48 8d 05 ?? ?? ?? ?? 48 89 07", card = true },
{ "ev_card", 0x183ecce, "48 8d 7b 50 8b 07 89 45 cb 8b 73 54 83 f8 02", card = true },
{ "ev_kind", 0x183ee68, "8b 4b 4c 83 e9 01 41 b0 01 0f 84", card = true },
{ "lu_fill", 0x1a3c98, "48 83 7f 60 00 75 10 48 8b 47 58 48 8b 48 10 48 83 c1 08 48 89 4f 60", node = true },
}
SP2.ST_KINDS = { [0] = "kind 0", [1] = "passes", [2] = "shots", [3] = "crosses", [4] = "tackles", [5] = "interceptions",
[6] = "kind 6", [7] = "distance covered", [8] = "saves" }
function SP2.st_bind(we)
SP2.st = nil
local got, why, card, node = {}, nil, true, true
for _, s in ipairs(SP2.ST_SITES) do
local at = we + SP2.G(s[2])
local want = {}
for h in s[3]:gmatch("%S+") do want[#want + 1] = h end
local cur = safe_read(at, #want)
local bad = not cur and (s[1] .. " unreadable")
for i, h in ipairs(want) do
if not bad and h ~= "??" and cur:byte(i) ~= tonumber(h, 16) then bad = s[1] .. " differs" end
end
local skip = bad and (s.card or s.node)
if skip and s.card then card = false end
if skip and s.node then node = false end
if skip then bad = nil end
why = why or bad
if why then break end
if not skip and (s[3]:sub(1, 5) == "48 89" and s[3]:sub(7, 8) == "05" or s[3]:sub(1, 8) == "48 8d 05") then
got[s[1]] = at + 7 + memory.unpack("i32", cur:sub(4, 7))
end
end
if not why and not SP2.g_ptr then why = "no match context" end
if sider_ctx then
write_diagnostic(sider_ctx, "game stats pop-up: " .. (why and ("UNAVAILABLE (" .. why .. ")") or
string.format("ready (listener %x %x, HUD %x, panel %x)", got.ml, got.vt_ml, got.vt_mgr, got.vt_ps)) ..
(why and "" or (card and string.format("; card pop-up: ready (%x)", got.vt_ev) or "; card pop-up: UNAVAILABLE")) ..
(why and "" or (node and "; lineups: through their node" or "; lineups: the game's copy only")))
end
if why then SP2.st_why = why; return false end
SP2.st = { ml = got.ml, vt_ml = got.vt_ml, vt_mgr = got.vt_mgr, vt_ps = got.vt_ps, vt_ev = card and got.vt_ev or nil, node = node }
SP2.st_why = nil
return true
end
function SP2.st_panel(id, vt)
local S = SP2.st
if not S then return nil end
local function obj(p, v) return p and p >= 0x10000 and p <= 0x7fffffff0000 and SP2.game_u64(p) == v end
local ml = SP2.game_u64(S.ml)
if not obj(ml, S.vt_ml) then return nil end
local mgr = SP2.game_u64(ml + 0x18ec0)
if not obj(mgr, S.vt_mgr) then return nil end
local scr = SP2.game_u64(mgr + 0x10e0 + 8 * (id or 4))
if not vt and id then return nil end
if not obj(scr, vt or S.vt_ps) then return nil end
return mgr, scr, SP2.game_u32(scr + 8)
end
function SP2.st_lineup(g, team)
local S = SP2.st
local copy = SP2.game_u64(g + 0x1978 + team * 0x28)
local node = S and S.node and SP2.game_u64(g + 0x1970 + team * 0x28)
local blk = node and node >= 0x10000 and SP2.game_u64(node + 0x10)
local tries = { blk and blk >= 0x10000 and blk + 8 or false, copy or false }
for i, lu in ipairs(tries) do
local raw = lu and lu >= 0x10000 and SP2.game_read(lu, 48)
if raw and memory.unpack("u32", raw:sub(1, 4)) == team then
local seen, ok = {}, true
for s = 0, 10 do
local m = memory.unpack("u32", raw:sub(5 + 4 * s, 8 + 4 * s))
if m >= 40 or seen[m] then ok = false; break end
seen[m] = true
end
if ok then return raw:sub(5), i == 1 and "its order-info node" or "its copy" end
end
end
return nil, string.format("no lineup (its copy %x, node %x, block %x)", copy or 0, node or 0, blk or 0)
end
function SP2.st_slot(base, team, member)
if team > 1 or member > 39 then return nil, "no player" end
local g = SP2.g_ptr and SP2.game_u64(SP2.g_ptr)
if not g or g < 0x10000 then return nil, "no match context" end
local ms = SP2.game_u64(g + 0x270)
local um = ms and ms >= 0x10000 and SP2.game_read(ms + 0x1777, 1)
if um and um:byte(1) ~= 0 then return nil, "a player mode (the rows are its own)" end
local raw, from = SP2.st_lineup(g, team)
if not raw then return nil, from end
if from ~= SP2.st_from and sider_ctx then
SP2.st_from = from
write_diagnostic(sider_ctx, "the player behind a pop-up: the lineup read from " .. from)
end
for s = 0, 10 do
if memory.unpack("u32", raw:sub(s * 4 + 1, s * 4 + 4)) == member then
local slot = team * 11 + s
local o = SP2.player_obj(base, slot)
if not o then return nil, "slot " .. slot .. " unreadable" end
if SP2.game_u32(o + 0x18) ~= slot then return nil, "slot " .. slot .. " is another player" end
return slot
end
end
return nil, string.format("squad no. %d not on the pitch", member)
end
function SP2.st_request(scr)
local a, b = SP2.game_read(scr + 0x48, 0x30), SP2.game_read(scr + 0x78, 0x14)
if not a or not b then return nil end
local raw = a .. b
local r = { kind = memory.unpack("u32", raw:sub(1, 4)), mode = memory.unpack("u32", raw:sub(5, 8)), rows = {} }
for i = 0, 2 do
local o = 8 + i * 0x14
r.rows[i + 1] = { memory.unpack("u32", raw:sub(o + 1, o + 4)), memory.unpack("u32", raw:sub(o + 5, o + 8)),
memory.unpack("f", raw:sub(o + 13, o + 16)) }
end
if r.kind > 8 or r.mode > 1 then return nil end
return r
end
SP2.ST_MIN, SP2.ST_MAX, SP2.ST_AFTER = 1200, 9000, 1000
function SP2.st_shot(base, slot)
local x, z = SP2.player_pos(base, slot)
local f = 4
local cam = SP2.cu_angles[broadcast_defaults.closeup_angle][1]
if cam >= 2 then cam = math.random(1, 100) <= 55 and 0 or 1 end
if f >= 3 and z and z < -10 then f = 2 end
local view = SP2.cu_view(cam, f)
local kx = SP2.player_pos(base, slot < 11 and 0 or 11)
local gs = (kx and math.abs(kx) >= 20) and (kx > 0 and -1 or 1) or ((x or 0) >= 0 and -1 or 1)
if SP2.CU_ALONG[view] then gs = gs * (0.6 + math.random() * 0.9) end
return { slot, view, gs, math.random(4200, 5600) }
end
function SP2.st_poll(base, tick, live)
local S = SP2.st
if not S then return end
local phase = read_u32(base + real.sp_phase)
if phase == 1 and tick - (SP2.st_t or 0) < 250 then return end
SP2.st_t = tick
SP2.ev_poll(base, tick)
local mgr, scr, state = SP2.st_panel()
local A = SP2.st_on
if not scr or (state ~= 2 and state ~= 3) then
if A and not A.gone then A.gone = tick end
if not scr then SP2.st_on = nil end
return
end
local tm = SP2.game_f32(scr + 0x24)
if A and A.scr == scr and not A.gone and not (state == 3 and A.st == 3 and tm and A.tm and tm + 0.05 < A.tm) then
A.st, A.tm = state, tm
SP2.st_again(base, tick, A, "stats pop-up")
SP2.st_hold(base, A)
return
end
local r = SP2.st_request(scr)
if not r then SP2.st_on = { scr = scr, st = state, tm = tm }; return end
local fd = SP2.game_read(mgr + 0x1818 + 0xaf8 + 8 * r.kind, 8)
local ft, fm = fd and memory.unpack("u32", fd:sub(1, 4)), fd and memory.unpack("u32", fd:sub(5, 8))
local team, member
for i = 1, r.mode == 1 and 3 or 2 do
if r.rows[i][1] == ft and r.rows[i][2] == fm then team, member = ft, fm end
end
if not team and r.mode == 1 then team, member = r.rows[1][1], r.rows[1][2] end
local slot, why
if team then slot, why = SP2.st_slot(base, team, member) else why = "its player is not in its rows" end
A = { scr = scr, slot = slot, t0 = tick, seq = read_u32(base + real.cu_seq) or 0, st = state, tm = tm }
SP2.st_on = A
local rows = {}
for i = 1, r.mode == 1 and 3 or 2 do
local w = r.rows[i]
rows[i] = w[1] <= 1 and string.format("%s no.%d %.1f", w[1] == 0 and "home" or "away", w[2], w[3]) or "-"
end
local did = "nothing (" .. (why or "?") .. ")"
if slot then did, A.wait = SP2.st_cut(base, tick, A) end
if sider_ctx then
write_diagnostic(sider_ctx, string.format("stats pop-up: %s (%s: %s), %s no.%d -> %s: %s",
SP2.ST_KINDS[r.kind] or "?", r.mode == 1 and "his team's top three" or "the two teams' leaders",
table.concat(rows, ", "), ({ [0] = "home", [1] = "away" })[team or ft or 9] or "?", member or fm or -1,
slot and SP2.slot_name(slot) or "-", did))
end
end
function SP2.st_again(base, tick, A, what)
if not A.wait or A.mine or not A.slot then return end
local did
did, A.wait = SP2.st_cut(base, tick, A)
if not A.wait and sider_ctx then
write_diagnostic(sider_ctx, string.format("%s (%s), after the game's own camera: %s", what, SP2.slot_name(A.slot), did))
end
end
SP2.EV_KINDS = { "a yellow card", "a second yellow card", "a red card" }
function SP2.ev_poll(base, tick)
local S = SP2.st
if not S or not S.vt_ev then return end
local _, scr, state = SP2.st_panel(16, S.vt_ev)
local E = SP2.ev_on
if not scr or (state ~= 2 and state ~= 3) then
if E and not E.gone then E.gone = tick end
if not scr then SP2.ev_on = nil end
return
end
local raw = SP2.game_read(scr + 0x4c, 12)
if not raw then return end
local kind, team, member = memory.unpack("u32", raw:sub(1, 4)), memory.unpack("u32", raw:sub(5, 8)),
memory.unpack("u32", raw:sub(9, 12))
local key = string.format("%x:%d:%d:%d", scr, kind, team, member)
if E and E.key == key and not E.gone then
SP2.st_again(base, tick, E, "card pop-up")
SP2.st_hold(base, E)
return
end
E = { key = key, scr = scr, t0 = tick, seq = read_u32(base + real.cu_seq) or 0 }
SP2.ev_on = E
if kind < 1 or kind > 3 then return end
local slot, why = SP2.st_slot(base, team, member)
E.slot = slot
local did = "nothing (" .. (why or "?") .. ")"
if slot then did, E.wait = SP2.st_cut(base, tick, E) end
if sider_ctx then
write_diagnostic(sider_ctx, string.format("card pop-up: %s, %s no.%d -> %s: %s", SP2.EV_KINDS[kind],
({ [0] = "home", [1] = "away" })[team] or "?", member, slot and SP2.slot_name(slot) or "-", did))
end
end
function SP2.st_cut(base, tick, A)
local bd = broadcast_defaults
if bd.stats_cut ~= "on" then return "nothing (Player stats pop-up off, P)" end
if bd.preset ~= "real" or not cfg.enabled then return "nothing (Real Broadcast cuts off)" end
if setpiece_chances[bd.closeup_cam].chance == 0 then return "nothing (close-ups after stoppages off, J)" end
local function u32(off) return read_u32(base + off) or 0xffffffff end
local function w32(off, v) memory.write(base + off, memory.pack("u32", v)) end
if u32(real.sp_phase) == 3 and u32(real.sp_kind) == 6 and u32(real.sp_state) == 3 and (u32(real.variant) == 1 or u32(real.variant) == 2) then
local Q = SP2.fkq
if not Q or Q.astart ~= (read_u64(base + real.sp_astart) or 0) then
return "nothing (the free kick's shots not read yet)", true
end
if not Q.plan then return "nothing (a set piece's own shots)" end
local did = SP2.fk_add_player(base, tick, Q, A.slot)
if did:sub(1, 7) ~= "nothing" then A.fk = true end
return did
end
local ph, kd = u32(real.sp_phase), u32(real.sp_kind)
if ph == 3 and (kd == 5 or kd == 6) then
if u32(real.sp_state) ~= 3 then return "nothing yet (the restart being set up)", true end
local var = u32(real.variant)
if var == 1 or var == 2 then return "nothing (the free kick's shots not read yet)", true end
if var ~= 0 and var ~= 3 and var ~= 5 then return "nothing (a set piece's own shots)" end
local did = SP2.rs_add_player(base, tick, A.slot, var)
if did:sub(1, 7) ~= "nothing" then A.fk = true end
return did
end
if u32(real.sp_phase) ~= 2 then return "nothing (not a stoppage now)" end
if SP2.cel or SP2.run_wait or u32(real.ko_go) ~= 0 then return "nothing (a goal's own shots)" end
if (SP2.pk_on_air and tick - SP2.pk_on_air < 15000) or (SP2.match_half(base) or 0) == 9 then
return "nothing (a penalty)"
end
local now = read_u64(base + real.now) or 0
local seq, kind, state = u32(real.cu_seq), u32(real.sp_kind), u32(real.sp_state)
local n, idx = u32(real.cu_n), u32(real.cu_idx)
local function entry(i)
return { u32(real.cu_slots + i * 4), u32(real.cu_views + i * 4), read_float(base + real.cu_gss + i * 4) or 1,
u32(real.cu_lens + i * 4) }
end
local function put(i, e)
w32(real.cu_slots + i * 4, e[1]); w32(real.cu_views + i * 4, e[2])
memory.write(base + real.cu_gss + i * 4, memory.pack("f", e[3])); w32(real.cu_lens + i * 4, e[4])
end
local function hold(ms)
if not SP2.aiw_on then return end
local cap = (read_u64(base + real.ev_time) or now) + 20000
local u = math.min(cap, now + ms)
if u32(real.ch_on) ~= 1 or (read_u64(base + real.ch_until) or 0) < u then
memory.write(base + real.ch_until, memory.pack("u64", u)); w32(real.ch_on, 1)
end
end
local shot = SP2.st_shot(base, A.slot)
local what = string.format("%s v%d %.1fs", SP2.slot_name(A.slot), shot[2], shot[4] / 1000)
if kind == 8 and state == 3 and n <= 6 and idx < n and (idx < 5 or u32(real.cu_slot) == A.slot) then
if u32(real.cu_slot) == A.slot then
A.mine = true; SP2.st_hold(base, A)
return "already on him (held while it shows)"
end
local tail = { shot }
for i = idx + 1, n - 1 do
local e = entry(i)
if e[1] ~= A.slot and #tail < 3 and idx + 2 + #tail <= 6 then tail[#tail + 1] = e end
end
for i, e in ipairs(tail) do put(idx + i, e) end
w32(real.cu_n, idx + 1 + #tail)
local on = now - (read_u64(base + real.vstart) or now)
w32(real.cu_len, math.max(on, SP2.ST_MIN))
A.mine = true; hold(math.max(0, SP2.ST_MIN - on) + shot[4] + 1500)
return "next on air, " .. what
end
if kind == 8 and state == 3 then return "nothing (the close-ups on air have no room for him)" end
if state ~= 0 and state ~= 4 then return "nothing (a set piece's own shots)" end
local frames, nip = read_u32(base + real.tk_frames), read_u32(base + real.tk_nip_f)
if SP2.tk_ok and frames and nip and (frames - nip) % 4294967296 < 24 then return "nothing yet (the game's own camera)", true end
if u32(real.cu_pending) == seq and seq ~= 0 and n >= 1 and n <= 6 then
local list = { shot }
for i = 0, n - 1 do
local e = entry(i)
if e[1] ~= A.slot and #list < 4 then list[#list + 1] = e end
end
for i, e in ipairs(list) do put(i - 1, e) end
w32(real.cu_n, #list)
A.mine = true; hold(math.max(0, (read_u64(base + real.cu_due) or now) - now) + shot[4] + 1500)
return "first in the close-ups to come, " .. what
end
put(0, shot); w32(real.cu_n, 1)
local due = math.max(now + 300, (read_u64(base + real.ev_time) or 0) + 1000)
memory.write(base + real.cu_due, memory.pack("u64", due))
hold(due - now + shot[4] + 1500)
w32(real.cu_pending, seq)
A.mine = true
return "a close-up of him, " .. what
end
function SP2.st_hold(base, A)
if not A.mine or not A.slot then return end
if read_u32(base + real.sp_kind) ~= 8 or read_u32(base + real.sp_state) ~= 3 or read_u32(base + real.cu_slot) ~= A.slot then
return
end
local now = read_u64(base + real.now) or 0
local on = now - (read_u64(base + real.vstart) or now)
local want = math.min(SP2.ST_MAX, on + SP2.ST_AFTER)
if (read_u32(base + real.cu_len) or 0) < want then
memory.write(base + real.cu_len, memory.pack("u32", want))
if read_u32(base + real.ch_on) == 1 and (read_u64(base + real.ch_until) or 0) < now + SP2.ST_AFTER + 500 then
memory.write(base + real.ch_until, memory.pack("u64", now + SP2.ST_AFTER + 500))
end
end
end
function SP2.cel_poll(base, tick)
local c = SP2.cel
if not c then return end
if (read_u32(base + real.cu_seq) or 0) ~= c.seq or tick - c.t0 > 60000 or read_u32(base + real.sp_phase) ~= 2 or
(read_u32(base + real.ko_go) or 0) ~= 0 then
SP2.cel = nil
return
end
local x, z = SP2.player_pos(base, c.slot)
if x then
if c.pt and tick - c.pt >= 60 then
local dt = (tick - c.pt) / 1000
local vx, vz = (x - c.px) / dt, (z - c.pz) / dt
if c.vx then vx, vz = c.vx + (vx - c.vx) * 0.5, c.vz + (vz - c.vz) * 0.5 end
if vx * vx + vz * vz > 144 or tick - c.pt > 1000 then vx, vz = nil, nil end
c.vx, c.vz, c.px, c.pz, c.pt = vx, vz, x, z, tick
elseif not c.pt then
c.px, c.pz, c.pt = x, z, tick
end
c.x, c.z = x, z
c.fx, c.fz = SP2.player_facing(base, c.slot)
end
local j
if (read_u32(base + real.cu_pending) or 0) == c.seq then
j = 1
elseif read_u32(base + real.sp_state) == 3 and read_u32(base + real.sp_kind) == 8 then
c.on = true
j = (read_u32(base + real.cu_idx) or 0) + 2
else
if c.on then SP2.cel = nil end
return
end
if j > c.n or (c.roles[j] or ""):sub(1, 1) ~= "S" or not x then return end
local kind, view, gs, f = SP2.cel_pick(c, j)
if view == c.views[j] and kind == c.kinds[j] and math.abs(gs - (c.gss[j] or 0)) < 0.05 and
(kind ~= "corner" or c.row83 == f) then return end
if kind == "corner" and c.row83 ~= f and read_u32(base + real.sp_view) ~= SP2.CEL_CORNER then
SP2.cel_corner(base, c.G, f); c.row83 = f
end
memory.write(base + real.cu_gss + (j - 1) * 4, memory.pack("f", gs))
memory.write(base + real.cu_views + (j - 1) * 4, memory.pack("u32", view))
local was = c.views[j]
c.kinds[j], c.views[j], c.gss[j] = kind, view, gs
if sider_ctx and was ~= view and tick - (c.logt or -1000) >= 500 then
c.logt = tick
local where = SP2.cel_heading(c)
write_diagnostic(sider_ctx, string.format("celebration shot %d: v%d (%s, he %s, %.1f m/s)", j, view,
SP2.view_names[view] or kind, ({ corner = "heads for the near corner", near = "comes towards the near side",
far = "runs to the far side", side = "runs along the pitch" })[where],
math.sqrt((c.vx or 0) ^ 2 + (c.vz or 0) ^ 2)))
end
end
function SP2.cu_len_mode(ev, moment, foul)
local v = broadcast_defaults.closeup_length
if v == "normal" or not SP2.aiw_on or not SP2.cu_lengths[v] then return "normal" end
if v == "long" or v == "longest" then return v end
if v == "big" then return moment and "longest" or (foul and "long" or "normal") end
local r = math.random(1, 100)
if moment then return r <= 60 and "longest" or "long" end
if foul then return r <= 50 and "long" or "normal" end
return r <= 25 and "long" or "normal"
end
function SP2.cu_stretch(list, target, more)
local function total()
local t = 0
for _, e in ipairs(list) do t = t + e[4] end
return t
end
while #list < 6 and total() < target * 0.8 do
if not more() then break end
end
local t = total()
if t <= 0 then return nil end
local sum = 0
for _, e in ipairs(list) do
e[4] = math.max(2200, math.min(6500, math.floor(e[4] * target / t + 0.5)))
sum = sum + e[4]
end
return sum
end
function SP2.cu_decide(base, ctx)
local bd = broadcast_defaults
local function u32(off) return read_u32(base + off) or 0xffffffff end
local function fl(off) return read_float(base + off) or 0 end
local seq = u32(real.cu_seq)
local bx, by, bz = fl(real.ev_bx), fl(real.ev_by), fl(real.ev_bz)
local tl, tp = u32(real.k_last), u32(real.k_prev)
local tbx, tbz = fl(real.k_bx), fl(real.k_bz)
local k0 = u32(real.k0ok) == 1 and fl(real.k0x)
local k11 = u32(real.k11ok) == 1 and fl(real.k11x)
local n1, n2 = u32(real.near1), u32(real.near2)
local ev = 4
if math.abs(bx) >= 52.3 then
local depth = math.max(0, math.abs(bx) - 52.5)
ev = (math.abs(bz) <= 3.66 + 0.35 * depth and by <= 2.44) and 1 or 2
elseif math.abs(bz) >= 34.0 then
ev = 3
end
if ev == 2 and SP2.pk_on_air and now_ms() - SP2.pk_on_air < 4000 and u32(real.kick_done) == 1 then
memory.write(base + real.pk_oop_until, memory.pack("u64", (read_u64(base + real.now) or 0) + 6000))
SP2.pk_oop_set = (SP2.pk_oop_set or 0) + 1
end
local G = bx >= 0 and 1 or -1
SP2.rp_arm(base, (ev ~= 4 or (n1 < 22 and n2 < 22)) and ev or 0, G, tl < 22 and { x = tbx, z = tbz } or nil)
SP2.csn_arm(base, ev, (SP2.match_half(base) or read_u32(base + real.aiw_half) or 0) == 9, n1 < 22 and n2 < 22)
local hdef = 0
if k0 and k11 and math.abs(k0 - k11) >= 10 then hdef = k0 > k11 and 1 or -1
elseif k0 and math.abs(k0) >= 20 then hdef = k0 > 0 and 1 or -1
elseif k11 and math.abs(k11) >= 20 then hdef = k11 > 0 and -1 or 1 end
local function ok(x) return x <= 21 end
local function team(x) return x < 11 and 0 or 1 end
local function defends(x)
if hdef == 0 then return 0 end
return team(x) == 0 and hdef or -hdef
end
local keeper_g = hdef ~= 0 and (hdef == G and 0 or 11) or nil
local att = hdef ~= 0 and (hdef == G and 1 or 0) or nil
local evt = read_u64(base + real.ev_time) or 0
local function attacker(ms)
if not att then return nil end
local s = u32(att == 0 and real.k_home or real.k_away)
local t = read_u64(base + (att == 0 and real.k_home_t or real.k_away_t)) or 0
if ok(s) and team(s) == att and t > 0 and evt >= t and evt - t <= ms then return s end
end
local p1, p2, shooter, own_goal
if ev == 1 then
if ok(tl) and defends(tl) == -G then p1 = tl
elseif attacker(3000) then p1 = attacker(3000)
elseif ok(tl) then p1 = tl; own_goal = hdef ~= 0 end
shooter = p1; p2 = keeper_g
elseif ev == 2 then
if ok(tl) and (tl == 0 or tl == 11) and ok(tp) and team(tp) ~= team(tl) then
p1, p2, shooter = tp, tl, tp
if SP2.pk_on_air and now_ms() - SP2.pk_on_air < 15000 then p1, p2 = tl, tp end
elseif ok(tl) and defends(tl) == G and math.abs(bz) <= 16 and attacker(3000) then
shooter = attacker(3000); p1 = shooter; p2 = keeper_g
elseif ok(tl) then
p1 = tl
if defends(tl) == -G and math.abs(G * 52.5 - tbx) <= 40 and math.abs(tbz) <= 24 then
shooter = tl; p2 = keeper_g
end
end
elseif ev == 3 then
if ok(tl) then p1 = tl end
else
if ok(n1) then p1 = n1 elseif ok(tl) then p1 = tl end
if ok(n2) then p2 = n2 end
local pen = SP2.pk_on_air and now_ms() - SP2.pk_on_air < 15000
if not pen and (p1 == 0 or p1 == 11) and p2 and p2 ~= 0 and p2 ~= 11 then p1, p2 = p2, p1 end
end
if p2 == p1 then p2 = nil end
if not p1 then p1, p2 = p2, nil end
local moment = ev == 1 or shooter ~= nil
local level = SP2.cu_moments[bd.closeup_moments][1]
local wanted = moment or (level >= 1 and ev == 4) or level == 2 or
(level == 3 and math.random(1, 100) <= bd.mix_closeup_all)
local chance = setpiece_chances[bd.closeup_cam].chance
local roll = math.random(0, 99)
local result
if chance == 0 then result = "close-ups off"
elseif not p1 then result = "nobody to show"
elseif not wanted then result = "not chosen (" .. SP2.cu_moments[bd.closeup_moments][2] .. ")"
elseif own_goal and (p1 == 0 or p1 == 11) then result = "the keeper's own goal: left to the game's own scene"
elseif roll >= chance then result = string.format("skipped (roll %d, %d%%)", roll, chance)
elseif u32(real.sp_phase) ~= 2 or u32(real.cu_seq) ~= seq then result = "too late, play went on"
elseif ((SP2.pen and SP2.pen.after_last) or SP2.cur("penalty_after")) == "stay" and SP2.pk_on_air and
now_ms() - SP2.pk_on_air < 6000 then
result = "after a penalty: your match camera stays (After the kick, Q)"
end
local v1, v2
local lmode, held
memory.write(base + real.ch_on, memory.pack("u32", 0))
SP2.chb = nil
if not result then
if bd.closeup_second == "off" or (bd.closeup_second == "mixed" and
math.random(1, 100) > bd.mix_closeup_second) then p2 = nil end
local function roll_frame()
if bd.closeup_framing == "tv" then return SP2.cu_tv_frame() end
local f = framing_index[bd.closeup_framing]
if f ~= 3 then return f end
local r = math.random(1, 100)
if r <= 15 then return 0 end
if r <= 35 then return 4 end
return math.random(1, 100) <= bd.mix_closeup_tv_close and 2 or 1
end
local fr = roll_frame()
local function cam(x)
local angle = SP2.cu_angles[bd.closeup_angle][1]
if angle < 2 then return angle end
if x == shooter and ev == 2 and math.random(1, 100) <= bd.mix_closeup_behind_goal then return 2 end
return math.random(1, 100) <= 55 and 0 or 1
end
local function side(x)
if x == shooter then return G end
local d = defends(x)
if d ~= 0 then return -d end
if ev <= 2 then return x == keeper_g and -G or G end
return bx >= 0 and -1 or 1
end
local function frame_for(x, f)
f = f or fr
if ev ~= 1 and (x == 0 or x == 11) and f >= 3 then return 0 end
if ev == 4 or (ev == 1 and x == p1) then return SP2.cu_wider(f) end
return f
end
local c1, f1 = cam(p1), frame_for(p1)
v1 = SP2.cu_view(c1, f1)
v2 = p2 and SP2.cu_view(cam(p2), frame_for(p2, roll_frame())) or v1
local list = {}
local function add(x, view, lo, hi)
local gs = side(x)
if view == 78 or view == 79 then
local _, pz = SP2.player_pos(base, x)
if pz and pz < -10 then view = view == 79 and 37 or 34 end
end
if SP2.CU_ALONG[view] then gs = gs * (0.6 + math.random() * 0.9) end
list[#list + 1] = { x, view, gs, math.random(lo, hi) }
end
local delay
local cel = bd.celebration_cam
if cel == "mixed" then cel = math.random(1, 100) <= bd.mix_celebration and "broadcast" or "off" end
local celebrate = ev == 1 and not own_goal and (cel == "broadcast" or cel == "sky")
local shootout = (SP2.match_half(base) or read_u32(base + real.aiw_half) or 0) == 9
local timing = bd.closeup_timing
if timing == "mixed" then
local pick = ev == 1 and { "instant", "quick", "later", "run" } or { "instant", "quick", "later" }
timing = pick[math.random(1, #pick)]
end
local instant = timing == "instant"
local late = (timing == "later" or timing == "run") and (ev == 1 or ev == 4)
local run = timing == "run" and ev == 1
if celebrate then
delay = SP2.cel_build(base, seq, list, add, p1, p2, G, cel == "sky", shootout, timing)
run = false
local f = SP2.rp_spot
if f and f.k == 6 and now_ms() - f.t <= 6000 and timing ~= "instant" then delay = 900 + math.random(0, 400) end
local cd = SP2.CEL_DELAYS[SP2.cel_timing_pick()] or SP2.CEL_DELAYS.two
if cd and cd[2] > 0 then delay = math.max(delay, math.random(cd[1], cd[2])) end
else
local closer = (bd.closeup_framing == "face" or bd.closeup_framing == "mixed" or
bd.closeup_framing == "tv") and math.random(1, 100) <= 40
if closer and f1 >= 4 then f1 = 2; v1 = SP2.cu_view(c1, f1) end
local closer_v = closer and SP2.cu_view(c1 == 1 and 0 or 1, SP2.cu_closer(f1))
if p2 then
add(p1, v1, 2900, 3600)
add(p2, v2, 3000, 3800)
if closer then
add(p1, closer_v, 2600, 3200)
elseif ev == 4 and bd.closeup_angle == "mixed" and math.random(1, 100) <= 40 then
add(p1, 50, 2800, 3600)
elseif ev == 4 or ev == 1 then
add(p1, SP2.cu_view(cam(p1), frame_for(p1, roll_frame())), 2800, 3600)
end
else
add(p1, v1, closer and 2700 or 3700, closer and 3300 or 4900)
if closer then add(p1, closer_v, 2700, 3300) end
end
delay = late and (1800 + math.random(0, 600)) or (650 + math.random(0, 350))
if ev == 2 or ev == 3 then delay = 350 + math.random(0, 250) end
if instant then delay = 150 + math.random(0, 150) end
if ev == 2 then delay = 880 + math.random(0, 120) end
if run then delay = 9000 end
lmode = SP2.cu_len_mode(ev, moment, ev == 4 and n1 < 22 and n2 < 22)
if lmode ~= "normal" and not run and ev ~= 1 then
local target = lmode == "long" and math.random(5000, 8000) or math.random(8000, 10000)
local k = 0
held = SP2.cu_stretch(list, target, function()
k = k + 1
local x = p1
if p2 then x = (list[#list] and list[#list][1] == p1) and p2 or p1 end
local function shots(s)
local n = 0
for _, e in ipairs(list) do if e[1] == s then n = n + 1 end end
return n
end
if shots(x) >= 2 then x = (x == p1) and p2 or p1 end
if not x or shots(x) >= 2 then return false end
local v = SP2.cu_view(cam(x), frame_for(x, roll_frame()))
local last = list[#list]
if last and last[1] == x and last[2] == v then
v = SP2.cu_view(cam(x) == 1 and 0 or 1, frame_for(x, roll_frame()))
end
add(x, v, 3000, 4200)
return true
end)
end
end
SP2.relevant_add(p1, ev == 1 and not own_goal and 3 or 1); SP2.relevant_add(p2, 1)
local function w32(off, v) memory.write(base + off, memory.pack("u32", v)) end
local function wf(off, v) memory.write(base + off, memory.pack("f", v)) end
for i, e in ipairs(list) do
w32(real.cu_slots + (i - 1) * 4, e[1]); w32(real.cu_views + (i - 1) * 4, e[2])
wf(real.cu_gss + (i - 1) * 4, e[3]); w32(real.cu_lens + (i - 1) * 4, e[4])
end
w32(real.cu_n, #list); wf(real.cu_gx, G)
memory.write(base + real.cu_due, memory.pack("u64", (read_u64(base + real.ev_time) or 0) + delay))
if held then
memory.write(base + real.ch_until, memory.pack("u64", (read_u64(base + real.ev_time) or 0) +
math.min(20000, delay + held + 2500)))
w32(real.ch_on, 1)
local copy = {}
for i, e in ipairs(list) do copy[i] = { e[1], e[2], e[3], e[4] } end
SP2.chb = ev == 4 and { seq = seq, list = copy, held = held, mode = lmode, t0 = now_ms() } or nil
end
w32(real.cu_pending, seq)
SP2.cu_armed_seq = seq
SP2.run_wait = run and { seq = seq, slot = p1, t0 = now_ms() } or nil
local shots = {}
for i, e in ipairs(list) do shots[i] = string.format("%s v%d %.1fs", SP2.slot_name(e[1]), e[2], e[4] / 1000) end
result = string.format("%s after %s: %s%s", celebrate and (cel == "sky" and "Sky celebration" or "celebration") or
(own_goal and "own goal, close-up" or "close-up"), run and "the run (9 s at most)" or (delay .. " ms"),
table.concat(shots, ", "), held and string.format(" (%s: %.1f s, the restart held)", lmode, held / 1000) or "")
end
SP2.cu_last = string.format("%s - %s", SP2.cu_events[ev], result)
memory.write(base + real.cf_dh_dec, memory.pack("u32", seq))
if ev == 1 then SP2.goal_key, SP2.goal_time = p1, now_ms() end
local text = string.format("stoppage #%d %s ball=(%.2f,%.2f,%.2f) last=%s prev=%s touch=(%.1f,%.1f) " ..
"keepers=(%s,%s) home_goal=%+d near=%s/%s -> %s", seq, SP2.cu_events[ev], bx, by, bz,
ok(tl) and tl or -1, ok(tp) and tp or -1, tbx, tbz, k0 and string.format("%.1f", k0) or "?",
k11 and string.format("%.1f", k11) or "?", hdef, ok(n1) and n1 or -1, ok(n2) and n2 or -1, result)
if ctx then write_diagnostic(ctx, text) end
return text, p1, p2, v1, v2
end
function SP2.class_name(vt)
local img = SP2.image
if not vt or vt < img.base or vt >= img.base + img.size then return string.format("?%x", vt or 0) end
if SP2.sw_names[vt] then return SP2.sw_names[vt] end
local name = string.format("vt+%x", vt - img.base)
local col = read_u64(vt - 8)
if col and col >= img.base and col < img.base + img.size - 0x18 then
local td = read_u32(col + 12)
if td and td > 0 and td < img.size - 0x60 then
local raw = safe_read(img.base + td + 16, 0x50)
local text = raw and raw:match("^([^%z]+)")
if text then name = text:gsub("^%.%?AV", ""):gsub("@@$", "") .. string.format("(vt+%x)", vt - img.base) end
end
end
SP2.sw_names[vt] = name
return name
end
function SP2.gk_pic_poll(ctx)
local P = SP2.gk_pic
if not P or not cave_addr or P.n >= 20 then return end
local t = now_ms()
if t - P.t < 1000 then return end
P.t = t; P.n = P.n + 1
local g = read_u64(cave_addr + real.tk_G)
local pic = g and g > 0x10000 and safe_read(g, 0x50)
if not pic then return end
local ax, ay, az = SP2.rec_vec(pic, 0)
local ex, ey, ez = SP2.rec_vec(pic, 12)
local rest = {}
for o = 0x18, 0x4c, 4 do rest[#rest + 1] = string.format("%.3f", memory.unpack("f", pic:sub(o + 1, o + 4))) end
write_diagnostic(ctx, string.format("goal kick camera: looks at (%.1f, %.1f, %.1f), stands at (%.1f, %.1f, %.1f): " ..
"%.1f m from it, %.1f m from the centre spot; ball (%.1f, %.1f); +0x18..+0x4c %s",
ax, ay, az, ex, ey, ez, math.sqrt((ax - ex) ^ 2 + (ay - ey) ^ 2 + (az - ez) ^ 2), math.sqrt(ex * ex + ez * ez),
read_float(cave_addr + real.sp_bx) or 0, read_float(cave_addr + real.sp_bz) or 0, table.concat(rest, " ")))
end
function SP2.switch_poll(ctx)
if SP2.image == false then return end
local rec = ctx.penalty_selection_recorder_v1
if type(rec) ~= "table" or not rec.buffer then return end
if not SP2.image then
SP2.image = false
local info = memory.get_process_info and memory.get_process_info()
local base = info and info.base and addr_number(info.base)
local pe = base and read_u32(base + 0x3c)
local size = pe and pe < 0x1000 and read_u32(base + pe + 0x50)
if not size or size < 0x100000 then return end
SP2.image = { base = base, size = size }
SP2.sw_names = {}; SP2.sw_callers = {}
end
local img = SP2.image
local ring = addr_number(rec.buffer)
local count = read_u64(ring)
if not count then return end
if SP2.sw_seen == nil or count < SP2.sw_seen then SP2.sw_seen = count; return end
if count - SP2.sw_seen > 64 then SP2.sw_seen = count - 64 end
while SP2.sw_seen < count do
local seq = SP2.sw_seen + 1
local bytes = safe_read(ring + 16 + ((seq - 1) % 64) * 64, 64)
if not bytes or tonumber(memory.unpack("u64", bytes:sub(1, 8))) ~= seq then break end
local function field(off) return tonumber(memory.unpack("u64", bytes:sub(off + 1, off + 8))) end
local caller = field(48)
local in_image = caller and caller >= img.base + 0x100 and caller < img.base + img.size - 0x40
local new_name = SP2.class_name(field(40))
local old_name = SP2.class_name(field(24))
SP2.gk_pic = new_name:find("^GoalKickCamera") and { t = 0, n = 0 } or nil
if new_name:find("^FreeKickCamera") then SP2.fk_cam = now_ms()
elseif old_name:find("^FreeKickCamera") then
if SP2.fk_cam and now_ms() - SP2.fk_cam >= 400 and cave_addr and SP2.cur("own_freekick") ~= "cuts" then
memory.write(cave_addr + real.fk_human, memory.pack("u32", 1))
end
SP2.fk_cam = nil
end
write_diagnostic(ctx, string.format("camera switch #%d %s -> %s caller=%s phase=%s kind=%s stoppage=%s",
seq, old_name, new_name,
in_image and string.format("+%x", caller - img.base) or string.format("?%x", caller or 0),
tostring(read_u32(cave_addr + real.sp_phase)), tostring(read_u32(cave_addr + real.sp_kind)),
tostring(read_u32(cave_addr + real.cu_seq))))
if in_image and not SP2.sw_callers[caller] then
SP2.sw_callers[caller] = true
local code = safe_read(caller - 0x100, 0x140)
if code then
write_diagnostic(ctx, string.format("camera switch caller +%x code from +%x: %s", caller - img.base,
caller - 0x100 - img.base, (code:gsub(".", function(c) return string.format("%02x", c:byte()) end))))
end
end
SP2.sw_seen = seq
end
end
function SP2.relevant_add(slot, weight)
if not slot or slot > 21 then return end
SP2.relevant = SP2.relevant or {}
for _, r in ipairs(SP2.relevant) do
if r[1] == slot then r[2] = r[2] + weight; return end
end
SP2.relevant[#SP2.relevant + 1] = { slot, weight }
end
SP2.FLAGS = { { 52.5, 34.0 }, { 52.5, -34.0 }, { -52.5, 34.0 }, { -52.5, -34.0 } }
function SP2.flag_in_way(ex, ez, px, pz)
local dx, dz = ex - px, ez - pz
local L = math.sqrt(dx * dx + dz * dz)
if L < 2 then return false end
dx, dz = dx / L, dz / L
for _, f in ipairs(SP2.FLAGS) do
local rx, rz = f[1] - px, f[2] - pz
local along = rx * dx + rz * dz
if along > 0.3 and along < L - 1.0 and math.abs(rx * dz - rz * dx) < 0.5 + 0.4 * along / L then return true end
end
return false
end
function SP2.ko_blocked(base, slot, ex, ez)
local px, pz = SP2.player_pos(base, slot)
if not px then return false end
if SP2.flag_in_way(ex, ez, px, pz) then return true, -1 end
local dx, dz = ex - px, ez - pz
local L = math.sqrt(dx * dx + dz * dz)
if L < 3 then return false end
dx, dz = dx / L, dz / L
for s = 0, 21 do
if s ~= slot then
local x, z = SP2.player_pos(base, s)
if x then
local rx, rz = x - px, z - pz
local along = rx * dx + rz * dz
if along > 0.6 and along < L - 1.5 and math.abs(rx * dz - rz * dx) < 0.35 + 0.4 * (L - along) / L then
return true, s
end
end
end
end
return false
end
SP2.OCCL_HIGH = { [32] = 25, [33] = 25, [34] = 94, [35] = 25, [36] = 25, [37] = 94, [52] = 25, [58] = 25, [59] = 25,
[60] = 94, [78] = 95, [79] = 95, [81] = 95 }
function SP2.occl_poll(base)
local n = read_u32(base + real.cu_n) or 0
if n == 0 or n > 8 then return end
local pend = read_u32(base + real.cu_pending) or 0
local i
if read_u32(base + real.sp_kind) == 8 and read_u32(base + real.sp_state) == 3 then
i = (read_u32(base + real.cu_idx) or 0) + 1
elseif pend ~= 0 then
i = 0
end
if not i or i >= n then return end
local slot = read_u32(base + real.cu_slots + i * 4)
local view = read_u32(base + real.cu_views + i * 4)
local gs = read_float(base + real.cu_gss + i * 4)
local row = view and setpiece_view_rows[view]
if not (row and row[1] == 5 and slot and slot <= 21 and gs) then return end
local key = string.format("%d:%d:%d:%d:%.3f", pend, read_u32(base + real.cu_seq) or 0, i, view, gs)
if SP2.occl_done == key then return end
SP2.occl_done = key
local px = SP2.player_pos(base, slot)
if not px then return end
local blocked, by = SP2.ko_blocked(base, slot, px + row[2] * gs, row[3])
if not blocked then return end
local how
if not SP2.ko_blocked(base, slot, px - row[2] * gs, row[3]) then
memory.write(base + real.cu_gss + i * 4, memory.pack("f", -gs)); how = "from his other side"
SP2.occl_done = string.format("%d:%d:%d:%d:%.3f", pend, read_u32(base + real.cu_seq) or 0, i, view, -gs)
else
local v2 = SP2.OCCL_HIGH[view] or 25
memory.write(base + real.cu_views + i * 4, memory.pack("u32", v2)); how = "the high tight camera (v" .. v2 .. ")"
SP2.occl_done = string.format("%d:%d:%d:%d:%.3f", pend, read_u32(base + real.cu_seq) or 0, i, v2, gs)
end
SP2.occl_n = (SP2.occl_n or 0) + 1
if sider_ctx then
write_diagnostic(sider_ctx, string.format("close-up %d of %s: %s in the way of v%d - %s", i + 1,
SP2.slot_name(slot), by == -1 and "the corner flag" or SP2.slot_name(by), view, how))
end
end
function SP2.goal_net(base, tick)
local ph = read_u32(base + real.sp_phase)
local seq = read_u32(base + real.cu_seq) or 0
if ph == 2 and SP2.gn_ph == 1 and SP2.gn_live then
SP2.gn = { seq = SP2.gn_live, t = tick, bx = read_float(base + real.sp_bx), bz = read_float(base + real.sp_bz),
by = read_float(base + real.cu_by) }
end
if ph == 1 then SP2.gn_live = seq end
SP2.gn_ph = ph
local G = SP2.gn
if not G or tick - G.t < 600 then return end
SP2.gn = nil
if seq ~= G.seq or ph ~= 2 then return end
local bx, by, bz = G.bx, G.by, G.bz
if not (bx and bz and by and math.abs(bx) >= 52.3 and math.abs(bx) <= 56.0 and math.abs(bz) <= 3.9 and by <= 2.6) then return end
local k = read_u32(base + real.k_last)
if not (k and k <= 21) then return end
SP2.goal_key, SP2.goal_time = k, now_ms()
if sider_ctx then
write_diagnostic(sider_ctx, string.format("a goal with no stoppage recorded (ball at %.1f, %.1f): %s the scorer for the kick-off",
bx, bz, SP2.slot_name(k)))
end
end
function SP2.arm_players(base, seq, first, n, skip, label, high, pool_high, taker, taker_ms)
local bd = broadcast_defaults
local function on_pitch(slot)
local x, z = SP2.player_pos(base, slot)
return not x or (math.abs(x) <= 54.0 and math.abs(z) <= 35.5)
end
if first and not on_pitch(first) then first = nil end
local pool = {}
for _, r in ipairs(SP2.relevant or {}) do
if r[1] ~= skip and r[1] ~= first and on_pitch(r[1]) then pool[#pool + 1] = r end
end
local list, last = {}, nil
local own_fr = bd.kickoff_framing ~= "same" and bd.kickoff_framing
local kfr = own_fr or bd.closeup_framing
local function add(slot, lo, hi, want_kind, want_f, flip)
local f = want_f or framing_index[kfr] or SP2.cu_tv_frame()
if f == 3 then f = math.random(1, 100) <= 25 and 0 or (math.random(1, 100) <= bd.mix_closeup_tv_close and 2 or 1) end
local px, pz = SP2.player_pos(base, slot)
local fx, fz = SP2.player_facing(base, slot)
local kind = pz and pz >= 0 and "far" or "near"
if fz and math.abs(fz) >= 0.3 then kind = fz > 0 and "near" or "far" end
if want_kind == "high" or want_kind == "taker" then kind = want_kind end
if f == 2 and kind ~= "high" and not own_fr then f = 1 end
last = kind
local view
if SP2.ko_tnt and not want_f and not own_fr then f = math.random(1, 100) <= 60 and 1 or 2 end
if kind == "near" then
local angle = SP2.cu_angles[bd.closeup_angle][1]
if angle >= 2 then angle = math.random(0, 1) end
if SP2.ko_tnt then angle = 0 end
view = SP2.cu_view(angle, f)
elseif kind == "far" then
view = f >= 3 and 81 or 58 + f
elseif kind == "taker" then
view = 45
else
view = 25
end
if pz and (((view == 78 or view == 79) and pz < -20) or (view == 81 and pz > 20)) then
view = view == 79 and 37 or (view == 78 and 34 or 60)
end
local side = (px and px > 2 and -1) or (px and px < -2 and 1) or (math.random(0, 1) * 2 - 1)
if fx and math.abs(fx) >= 0.3 then side = fx > 0 and 1 or -1 end
local along = 0.6 + math.random() * 0.9
if flip then side = flip; along = 0.5 + math.random() * 0.4 end
if px and (kind == "near" or kind == "far") then
local ez = kind == "near" and 36.8 or -36.8
if SP2.ko_blocked(base, slot, px + side * along * 7.0, ez) then
if not SP2.ko_blocked(base, slot, px - side * along * 7.0, ez) then
side = -side
else
view = 25
end
end
end
list[#list + 1] = { slot, view, side * along, math.random(lo, hi) }
end
local function closer(slot)
local fr = kfr
if (fr == "face" or fr == "mixed" or fr == "tv") and (last == "near" or last == "far") and math.random(1, 100) <= 50 then
add(slot, 2400, 3000, last, 4, list[#list][3] > 0 and -1 or 1)
return true
end
end
local function second(slot, pct)
if pct and pct > 0 and math.random(1, 100) <= pct and not closer(slot) then add(slot, 3000, 3800, "high") end
end
if first and first <= 21 then
add(first, 3600, 4400, "line", not own_fr and 1 or nil)
second(first, high)
end
for _ = 1, math.min(n, #pool) do
local total = 0
for _, r in ipairs(pool) do total = total + r[2] end
local pick, acc = math.random() * total, 0
local k = #pool
for i, r in ipairs(pool) do
acc = acc + r[2]
if pick <= acc then k = i; break end
end
local slot = table.remove(pool, k)[1]
add(slot, 3000, 4200)
second(slot, pool_high)
end
if taker and taker <= 21 then add(taker, taker_ms or 15000, taker_ms or 15000, "taker") end
if #list == 0 then return nil end
for i, e in ipairs(list) do
memory.write(base + real.cu_slots + (i - 1) * 4, memory.pack("u32", e[1]))
memory.write(base + real.cu_views + (i - 1) * 4, memory.pack("u32", e[2]))
memory.write(base + real.cu_gss + (i - 1) * 4, memory.pack("f", e[3]))
memory.write(base + real.cu_lens + (i - 1) * 4, memory.pack("u32", e[4]))
end
memory.write(base + real.cu_n, memory.pack("u32", #list))
memory.write(base + real.cu_due, memory.pack("u64", (read_u64(base + real.now) or 0) + 100))
SP2.cel = nil
memory.write(base + real.cu_pending, memory.pack("u32", seq))
if sider_ctx then
local shots = {}
for i, e in ipairs(list) do shots[i] = string.format("%s v%d %.1fs", SP2.slot_name(e[1]), e[2], e[4] / 1000) end
write_diagnostic(sider_ctx, label .. table.concat(shots, ", "))
end
return list
end
function SP2.player_obj(base, slot)
if not slot or slot > 21 then return nil end
local arr, vt = read_u64(base + real.players), read_u64(base + real.player_vtable)
if not arr or arr < 0x10000 or arr > 0x7fffffff0000 or not vt or vt == 0 then return nil end
local obj = SP2.game_u64(arr + slot * 8)
if not obj or obj < 0x10000 or obj > 0x7fffffff0000 or SP2.game_u64(obj) ~= vt then return nil end
return obj
end
function SP2.player_pos(base, slot)
local obj = SP2.player_obj(base, slot)
if not obj then return nil end
local x, z = SP2.game_f32(obj + 0x624), SP2.game_f32(obj + 0x62c)
if not x or not z then return nil end
return x, z
end
function SP2.player_facing(base, slot)
local obj = SP2.player_obj(base, slot)
local yaw = obj and SP2.game_f32(obj + 0x61c)
if not yaw or yaw ~= yaw or yaw < 0 or yaw >= 360 then return nil end
return math.sin(math.rad(yaw)), math.cos(math.rad(yaw))
end
function SP2.run_poll(base, tick)
local w = SP2.run_wait
if not w then return end
if (read_u32(base + real.cu_pending) or 0) ~= w.seq or read_u32(base + real.sp_phase) ~= 2 then
SP2.run_wait = nil
return
end
local x, z = SP2.player_pos(base, w.slot)
if not x or not z then return end
if not w.t then w.x, w.z, w.t = x, z, tick; return end
if tick - w.t < 50 then return end
local v = math.sqrt((x - w.x) * (x - w.x) + (z - w.z) * (z - w.z)) * 1000 / (tick - w.t)
w.x, w.z, w.t = x, z, tick
if v < 2.5 then w.slow = w.slow or tick else w.slow = nil end
if tick - w.t0 >= 1500 and w.slow and tick - w.slow >= 400 then
memory.write(base + real.cu_due, memory.pack("u64", read_u64(base + real.now) or 0))
SP2.run_wait = nil
if sider_ctx then
write_diagnostic(sider_ctx, string.format("the scorer has stopped running: close-ups now (%.1f s after the goal)",
(tick - w.t0) / 1000))
end
end
end
function SP2.ko_taker(base)
local best, d2best = nil, 9.0
for slot = 1, 21 do
if slot ~= 11 then
local x, z = SP2.player_pos(base, slot)
if x and z and x * x + z * z < d2best then best, d2best = slot, x * x + z * z end
end
end
return best
end
function SP2.game_phase(base)
local g = read_u32(base + real.ch_gph) or 0
if g >= 1 and g <= 3 then return g end
return read_u32(base + real.sp_phase)
end
function SP2.fz_poll(base, tick)
local F = SP2.fz
if not F then F = {}; SP2.fz = F end
local ph = SP2.game_phase(base)
local now = read_u64(base + real.now) or 0
if ph == 3 then
F.kind = read_u32(base + real.ms_kind)
F.bx = read_float(base + real.sp_bx) or 0; F.bz = read_float(base + real.sp_bz) or 0
F.kick = nil; F.w = nil
elseif ph == 1 and F.prev == 3 and (F.kind == 4 or F.kind == 5) then
F.kick = now; F.set = F.kind == 4 and "corner" or "fk"; F.armed = false
F.last_kick = now
end
F.prev = ph
if F.w then SP2.fz_watch(base, F, ph, now, tick) end
if not F.kick then return end
local bd = broadcast_defaults
local age = now - F.kick
if not F.armed then
if age > 600 or ph ~= 1 then F.kick = nil; return end
if read_u32(base + real.sp_state) ~= 0 or read_u32(base + real.active) ~= 0 then return end
local v = F.set == "corner" and bd.corner_zoom or bd.fk_zoom
if v == "mixed" then
local r = math.random(1, 100)
for _, e in ipairs(SP2.fz_mix) do
r = r - e[2]
if r <= 0 then v = e[1]; break end
end
end
local st = SP2.fz_styles[F.set][v]
if not st or (F.set == "fk" and math.abs(F.bx) < 7.5) then F.kick = nil; return end
local amt = st[3]
local sp = (SP2.bz_speeds[F.set == "corner" and bd.corner_zoom_speed or bd.fk_zoom_speed] or SP2.bz_speeds.standard)[1]
st = { st[1], math.floor(st[2] * sp), st[3], st[4] }
if F.set == "corner" and F.bz < 0 then amt = amt * 0.6 end
memory.write(base + real.fz_t0, memory.pack("u64", F.kick + st[1]))
memory.write(base + real.fz_in, memory.pack("u32", st[2]))
memory.write(base + real.fz_hold, memory.pack("u32", F.set == "corner" and 2000 or 2500))
memory.write(base + real.fz_out, memory.pack("u32", 3000))
memory.write(base + real.fz_amt, memory.pack("f", amt))
memory.write(base + real.fz_shape, memory.pack("u32", st[4]))
memory.write(base + real.fz_rel, memory.pack("u64", 0))
memory.write(base + real.fz_ramt, memory.pack("f", -1))
memory.write(base + real.fz_cur, memory.pack("f", 1))
memory.write(base + real.fz_lock, memory.pack("u32", 1))
memory.write(base + real.fz_kind, memory.pack("u32", 1))
memory.write(base + real.fz_on, memory.pack("u32", 1))
memory.write(base + real.fz_n, memory.pack("u32", (read_u32(base + real.fz_n) or 0) + 1))
F.armed = true
F.w = { kick = F.kick, t = {} }
if sider_ctx then
write_diagnostic(sider_ctx, string.format("%s: the delivery zoom %s (x%.2f over %.1f s from %.2f s after the strike)",
F.set == "corner" and "corner" or "free kick", v:upper(), 1 + amt, st[2] / 1000, st[1] / 1000))
end
end
if age >= 150 then
local bx, bz = read_float(base + real.sp_bx) or F.bx, read_float(base + real.sp_bz) or F.bz
if (bx - F.bx) ^ 2 + (bz - F.bz) ^ 2 < 1.8 * 1.8 then
memory.write(base + real.fz_on, memory.pack("u32", 0))
F.w = nil
if sider_ctx then write_diagnostic(sider_ctx, "the delivery zoom: a short one, no zoom") end
end
F.kick = nil
end
end
SP2.FZ_OUT_MS, SP2.FZ_WAIT_MS, SP2.FZ_MIN_MS = 2500, 1500, 3500
SP2.FZ_OUT_RANGE, SP2.FZ_BEAT = { 2200, 3400 }, { 100, 400 }
function SP2.fz_release(base, F, now, ms, why)
if ms == SP2.FZ_OUT_MS then
ms = math.random(SP2.FZ_OUT_RANGE[1], SP2.FZ_OUT_RANGE[2])
now = now + math.random(SP2.FZ_BEAT[1], SP2.FZ_BEAT[2])
end
memory.write(base + real.fz_rout, memory.pack("u32", ms))
memory.write(base + real.fz_ramt, memory.pack("f", -1))
memory.write(base + real.fz_rel, memory.pack("u64", now))
F.w = nil
if sider_ctx then write_diagnostic(sider_ctx, "the delivery zoom eases out: " .. why) end
end
function SP2.fz_later(base, F, now, why)
local w = F.w
local t0 = read_u64(base + real.fz_t0) or 0
if now < t0 + 400 then return SP2.fz_release(base, F, now, 800, why .. ", before the push got going") end
w.pend = { at = math.max(now + SP2.FZ_WAIT_MS, w.kick + SP2.FZ_MIN_MS), why = why }
end
function SP2.fz_watch(base, F, ph, now, tick)
local w = F.w
if read_u32(base + real.fz_on) ~= 1 then F.w = nil; return end
if ph ~= 1 then
F.w = nil
if sider_ctx then
local bx, by, bz = read_float(base + real.sp_bx) or 0, read_float(base + real.cu_by) or 0, read_float(base + real.sp_bz) or 0
local goal = math.abs(bx) >= 52.3 and math.abs(bz) <= 4.2 and by <= 2.6
write_diagnostic(sider_ctx, "the delivery zoom holds: " .. (goal and "the ball is in the net" or "the ball is dead") ..
(w.pend and " (no easing out)" or ""))
end
return
end
if w.pend then
if now >= w.pend.at then return SP2.fz_release(base, F, now, SP2.FZ_OUT_MS, w.pend.why) end
return
end
local bx, bz = read_float(base + real.sp_bx), read_float(base + real.sp_bz)
if not bx or not bz then return end
local age = now - w.kick
local t = w.t
t[#t + 1] = { tick, bx, bz }
while #t > 1 and tick - t[1][1] > 150 do table.remove(t, 1) end
if not w.dx and age >= 180 then
local dx, dz = bx - F.bx, bz - F.bz
local d = math.sqrt(dx * dx + dz * dz)
if d >= 1.0 then w.dx, w.dz = dx / d, dz / d end
end
local f = t[1]
if age < 350 or not w.dx or tick - f[1] < 80 then return end
local vx, vz = (bx - f[2]) * 1000 / (tick - f[1]), (bz - f[3]) * 1000 / (tick - f[1])
local v = math.sqrt(vx * vx + vz * vz)
if v < 3.0 then return SP2.fz_later(base, F, now, string.format("the ball stopped (%.1f m/s)", v)) end
if vx * w.dx + vz * w.dz < -0.5 * v then
return SP2.fz_later(base, F, now, "the ball came back (blocked, headed or cleared)")
end
end
function SP2.bz_goal_cap(base, G)
local raw = safe_read(base + real.cf_last, 28)
if not raw then return nil end
local function f(i) return memory.unpack("f", raw:sub(i * 4 + 1, i * 4 + 4)) end
local ax, az, ex, ez, lens = f(0), f(2), f(3), f(5), f(6)
local fx, fz = ax - ex, az - ez
local n = math.sqrt(fx * fx + fz * fz)
if not (n == n) or n < 1 or not (lens == lens) or lens <= 0.005 or lens > 1.5 then return nil end
fx, fz = fx / n, fz / n
local half = math.tan(lens / 2) * 16 / 9 * 0.85
local worst = 0
for _, pz in ipairs({ -3.66, 3.66 }) do
local vx, vz = G * 52.5 - ex, pz - ez
local fwd, side = vx * fx + vz * fz, vz * fx - vx * fz
if fwd <= 1 then return nil end
worst = math.max(worst, math.abs(side / fwd))
end
if worst <= 1e-4 then return nil end
local zmax = half / worst
if zmax < 1 then return 0.02 end
return zmax - 1
end
function SP2.bz_team_goal(base, B, slot)
local x0 = SP2.player_pos(base, 0)
local x11 = SP2.player_pos(base, 11)
if x0 and x11 and math.abs(x0 - x11) >= 10 then B.hdef = x0 > x11 and 1 or -1 end
if not B.hdef then return nil end
return slot < 11 and -B.hdef or B.hdef
end
function SP2.bz_poll(base, tick)
local bd = broadcast_defaults
local B = SP2.bz
if not B then B = {}; SP2.bz = B end
local ph = read_u32(base + real.sp_phase)
local now = read_u64(base + real.now) or 0
local fz_on = read_u32(base + real.fz_on) == 1
if ph == 3 then B.rk = read_u32(base + real.ms_kind)
elseif ph == 1 and B.rk then
if B.rk == 6 then SP2.bz_pk_t = now end
B.rk = nil
end
if ph ~= 1 or bd.box_zoom == "off" then
B.pick = nil
local A = B.on
if ph == 3 and B.rk == 6 and fz_on then
memory.write(base + real.fz_on, memory.pack("u32", 0))
B.on = nil
if sider_ctx then write_diagnostic(sider_ctx, "the attacking zoom: off for the penalty") end
return
end
if A and not fz_on then B.on = nil
elseif A and not A.rel and (ph == 3 or bd.box_zoom == "off") then
memory.write(base + real.fz_rout, memory.pack("u32", 2000))
memory.write(base + real.fz_ramt, memory.pack("f", -1))
memory.write(base + real.fz_rel, memory.pack("u64", now))
A.rel = true
end
return
end
local F = SP2.fz
if F and (F.w or F.kick or (F.last_kick and now - F.last_kick < 8000)) then return end
local bx, bz = read_float(base + real.sp_bx), read_float(base + real.sp_bz)
local vx, vz = read_float(base + real.sp_vx) or 0, read_float(base + real.sp_vz) or 0
local tl, tt = read_u32(base + real.t_last) or 99, read_u64(base + real.t_time) or 0
if not bx or not bz or tl > 21 then return end
local A = B.on
if A then
if not fz_on then
B.on, B.cool = nil, now + 3000
return
end
if A.rel then return end
local d = 52.5 - A.G * bx
local inbox = d <= 16.5 and math.abs(bz) <= 20.16
local want = A.amt * (inbox and 1 or SP2.BZ_STAGE1)
local cap = SP2.bz_goal_cap(base, A.G)
if cap then want = math.min(want, cap) end
local dt = math.max(0, math.min(100, now - (A.lt or now)))
A.lt = now
local step = A.amt * dt / A.ms
if A.cur < want then A.cur = math.min(want, A.cur + step) else A.cur = math.max(want, A.cur - step * 0.6) end
memory.write(base + real.fz_amt, memory.pack("f", A.cur))
if (tl < 11) ~= (A.slot < 11) then A.lost_t = A.lost_t or now else A.lost_t = nil end
local lost = A.lost_t ~= nil and now - A.lost_t >= 300
if d > A.st[1] + 6 or math.abs(bz) > 34 or lost then
memory.write(base + real.fz_rout, memory.pack("u32", A.st[5]))
memory.write(base + real.fz_ramt, memory.pack("f", -1))
memory.write(base + real.fz_rel, memory.pack("u64", now + A.st[4]))
A.rel = true
if sider_ctx then
write_diagnostic(sider_ctx, string.format("the attacking zoom eases out: %s", lost and "the other team has the ball" or
"the ball went back"))
end
end
return
end
if fz_on or (B.cool and now < B.cool) then return end
if now - tt > 2500 then return end
local G = SP2.bz_team_goal(base, B, tl)
if not G then return end
local d = 52.5 - G * bx
local P = B.pick
if P then
if (tl < 11) ~= (P.slot < 11) then P.lost_t = P.lost_t or now else P.lost_t = nil end
if d > 46 or (P.lost_t and now - P.lost_t >= 1500) then B.pick, P = nil, nil end
end
if not P then
if d < 0 or d > 40 then return end
local style = bd.box_zoom
if style == "mixed" then
local m = SP2.O.box_zoom.mixes
style = m[math.random(1, #m)]
end
local st_ = SP2.bz_styles[style]
P = { slot = G == SP2.bz_team_goal(base, B, 0) and 0 or 11, style = style, st = st_,
none = st_ ~= nil and math.random(1, 100) <= st_[6] }
B.pick = P
if P.none and sider_ctx then write_diagnostic(sider_ctx, "the attacking zoom: none this attack (as TV, now and then)") end
end
local st, style = P.st, P.style
if P.none or not st or d < 0 or d > st[1] or math.abs(bz) > 30 then return end
if SP2.bz_pk_t and now - SP2.bz_pk_t < 6000 then return end
if vx * G < -4 or vx * vx + vz * vz > 14 * 14 then return end
if (read_u32(base + real.active) or 1) ~= 0 or (read_u32(base + real.sp_state) or 3) >= 3 then return end
local sp = (SP2.bz_speeds[bd.box_zoom_speed] or SP2.bz_speeds.standard)[1]
local amt = math.min(st[2], SP2.BZ_MAX)
memory.write(base + real.fz_t0, memory.pack("u64", now))
memory.write(base + real.fz_in, memory.pack("u32", 1))
memory.write(base + real.fz_hold, memory.pack("u32", 120000))
memory.write(base + real.fz_out, memory.pack("u32", st[5]))
memory.write(base + real.fz_amt, memory.pack("f", 0))
memory.write(base + real.fz_shape, memory.pack("u32", 0))
memory.write(base + real.fz_rel, memory.pack("u64", 0))
memory.write(base + real.fz_ramt, memory.pack("f", -1))
memory.write(base + real.fz_cur, memory.pack("f", 1))
memory.write(base + real.fz_lock, memory.pack("u32", 1))
memory.write(base + real.fz_kind, memory.pack("u32", 2))
memory.write(base + real.fz_bcur, memory.pack("f", 0)); memory.write(base + real.fz_btl, memory.pack("u64", 0))
memory.write(base + real.fz_on, memory.pack("u32", 1))
B.on = { G = G, slot = P.slot, st = st, t = now, amt = amt, cur = 0, lt = now, ms = math.max(500, st[3] * sp) }
B.n = (B.n or 0) + 1
if sider_ctx then
write_diagnostic(sider_ctx, string.format("the attacking zoom %s: x%.2f in the box, x%.2f on the way (%.1f s), " ..
"the ball %.0f m from goal", style:upper(), 1 + amt, 1 + amt * SP2.BZ_STAGE1, st[3] * sp / 1000, d))
end
end
function SP2.ko_poll(base, tick)
local phase = read_u32(base + real.sp_phase)
local bx, bz = read_float(base + real.sp_bx) or 99, read_float(base + real.sp_bz) or 99
local kickoff = phase == 3 and math.abs(bx) < 0.3 and math.abs(bz) < 0.3
if not kickoff then SP2.ko_seen, SP2.ko_wait = nil, nil; return end
local bd = broadcast_defaults
if SP2.ko_seen then return end
if SP2.ko_first then
SP2.ko_first = nil
local fk = bd.first_kickoff
if fk == "mixed" then fk = SP2.ko_first_roll or "ours" end
if fk == "spidercam" and SP2.bcc then
SP2.ko_seen, SP2.ko_wait = true, nil
if sider_ctx then write_diagnostic(sider_ctx, "the match's first kick-off: left to SpiderCam (BroadCastCam)") end
return
end
if fk == "spidercam" and sider_ctx then
write_diagnostic(sider_ctx, "the match's first kick-off: BroadCastCam isn't loaded, so the close-ups")
end
end
if bd.kickoff_cam == "off" or bd.preset ~= "real" then return end
local own = false
local own_ko = SP2.cur("own_kickoff")
if own_ko ~= "cuts" and SP2.aiw_on then
local W = SP2.ko_wait
if not W then SP2.ko_wait = { t = tick }; return end
local a = SP2.aiw_st and SP2.aiw_st.active
if not (a and a.kind == 1 and (a.ai or 0) > 0 and a.t0 >= W.t - 300) then
if tick - W.t < 700 then return end
SP2.ko_wait = nil
if own_ko ~= "players" then
SP2.ko_seen = true
SP2.goal_key, SP2.goal_time = nil, nil
if sider_ctx then write_diagnostic(sider_ctx, "before the kick-off: your own - the game's camera") end
return
end
own = true
end
SP2.ko_wait = nil
end
SP2.ko_seen = true
local seq = read_u32(base + real.cu_seq) or 0
local goal = SP2.goal_time and tick - SP2.goal_time <= 240000 and SP2.goal_key
local first, n = nil, 3
if goal then first, n = goal, 0 end
local all = bd.kickoff_cam == "mixed_all"
local high = (all or bd.kickoff_cam == "mixed") and bd.mix_kickoff_high or 0
local taker = bd.kickoff_cam == "taker" and SP2.ko_taker(base) or nil
if bd.kickoff_cam == "taker" then n = 0 end
SP2.ko_tnt = bd.kickoff_cam == "tnt"
if SP2.ko_tnt then n = goal and 1 or 3; high = 0 end
local list = SP2.arm_players(base, seq, first, n, nil,
own and "before the kick-off (yours: then the gameplay camera): " or "before the kick-off: ", high,
all and bd.mix_kickoff_high or 0, taker, own and math.random(3200, 4000) or nil)
SP2.ko_tnt = nil
if list then
memory.write(base + real.ko_go, memory.pack("u32", 1))
else
memory.write(base + real.cu_pending, memory.pack("u32", 0))
end
SP2.goal_key, SP2.goal_time = nil, nil
end
function SP2.mix_poll(base, tick)
local bd = broadcast_defaults
local active = read_u32(base + real.active) or 0
if active == 0 and (SP2.mix_active or 0) ~= 0 then SP2.write_mixed(base) end
SP2.mix_active = active
local phase = read_u32(base + real.sp_phase)
if phase ~= SP2.mix_phase then
if (phase == 2 or phase == 3) and SP2.mix_phase == 1 then
memory.write(base + real.fk_deep, memory.pack("u32", SP2.on(bd.freekick_deep, bd.mix_freekick_deep) and 1 or 0))
memory.write(base + real.kick_end_ms, memory.pack("u32", SP2.kick_end_ms()))
SP2.reroll(base)
end
SP2.mix_phase = phase
end
if SP2.fk_cam and (phase == 1 or tick - SP2.fk_cam > 30000) then SP2.fk_cam = nil end
if SP2.fk_cam and tick - SP2.fk_cam >= 400 and SP2.cur("own_freekick") ~= "cuts" then
memory.write(base + real.fk_human, memory.pack("u32", 1))
end
end
SP2.box_views = { [7] = true, [14] = true, [15] = true, [29] = true, [30] = true,
[85] = true, [88] = true, [89] = true }
function SP2.box_poll(base, tick)
local bd = broadcast_defaults
if read_u32(base + real.sp_phase) == 3 and tick - (SP2.box_count_t or -1000) >= 100 then
SP2.box_count_t = tick
local gx, n = read_float(base + real.goal_x) or 0, 0
for slot = 1, 21 do
if slot ~= 11 and gx ~= 0 then
local x, z = SP2.player_pos(base, slot)
if x and z and x * gx > 0 and math.abs(x) >= 36.0 and math.abs(z) <= 20.2 then n = n + 1 end
end
end
local ok = n >= 4 and 1 or 0
if ok ~= SP2.box_ok_v then SP2.box_ok_v = ok; memory.write(base + real.box_ok, memory.pack("u32", ok)) end
end
local function set(target, zoom)
memory.write(base + real.box_target, memory.pack("u32", target))
memory.write(base + real.box_tzoom, memory.pack("f", zoom))
end
local view = read_u32(base + real.sp_view)
if bd.box_motion == "off" or read_u32(base + real.sp_state) ~= 3 or not SP2.box_views[view] then
if SP2.bx then SP2.bx = nil; set(0xffffffff, 1.0); memory.write(base + real.box_sweep, memory.pack("u32", 0)) end
return
end
local vstart = read_u64(base + real.vstart) or 0
local b = SP2.bx
if not b or b.vstart ~= vstart then
local mode = bd.box_motion
if mode == "mixed" then
mode = math.random(1, 100) <= bd.mix_box_roaming and "roaming" or
(math.random(0, 1) == 0 and "panning" or "subtle")
end
SP2.bx = { vstart = vstart, mode = mode, next = tick + math.random(1300, 1900), target = -1, last = -1 }
set(0xffffffff, 1.0)
memory.write(base + real.box_sweep, memory.pack("u32", mode == "panning" and 1 or 0))
return
end
if b.mode == "panning" then return end
if tick < b.next then return end
if b.mode == "subtle" then
set(0xffffffff, 0.86); b.next = tick + 600000
return
end
if b.target >= 0 then b.next = tick + 600000; return end
local gx = (read_u32(base + real.sp_kind) or 0) >= 5 and (read_float(base + real.goal_x) or 0) or
((read_float(base + real.sp_bx) or 0) >= 0 and 52.5 or -52.5)
local pool, total = {}, 0
for slot = 0, 21 do
if slot ~= b.last then
local x, z = SP2.player_pos(base, slot)
if x and z and x * gx > 0 and math.abs(x) >= 43.0 and math.abs(z) <= 10.0 then
local w = (slot == 0 or slot == 11) and 1 or 3
pool[#pool + 1] = { slot, w }; total = total + w
end
end
end
if #pool == 0 then b.next = tick + 800; return end
local pick, acc, slot = math.random() * total, 0, pool[#pool][1]
for _, e in ipairs(pool) do
acc = acc + e[2]
if pick <= acc then slot = e[1]; break end
end
b.target, b.last = slot, slot
set(slot, 0.74); b.next = tick + 600000
end
function SP2.bxc_poll(base, tick)
local bx, bz = read_float(base + real.sp_bx) or 0, read_float(base + real.sp_bz) or 0
local fkw = read_u32(base + real.sp_kind) == 6 and read_u32(base + real.variant) == 2
if read_u32(base + real.sp_phase) ~= 3 or (not fkw and (math.abs(bx) < 50.5 or math.abs(bz) < 31.5)) then
if SP2.bxc then
SP2.bxc = nil
memory.write(base + real.bxc_slot, memory.pack("u32", 0xffffffff))
end
return
end
local c = SP2.bxc
if not c then c = { t = -1000 }; SP2.bxc = c end
local astart = read_u64(base + real.sp_astart) or 0
if read_u32(base + real.sp_kind) == 2 and read_u32(base + real.sp_state) == 3 and c.logged ~= astart then
c.logged = astart
local kinds = { [0] = "main camera", "taker", "box", "close-up" }
local parts = {}
for i = 0, math.min(read_u32(base + real.cpl_n) or 0, 6) - 1 do
local e = read_u32(base + real.cpl_v + i * 4) or 0
local view, kind = e % 256, math.floor(e / 256) % 256
parts[#parts + 1] = string.format("%s%s %.1fs", kinds[kind] or "?",
view > 0 and (" (" .. (SP2.view_names[view] or ("view " .. view)) .. ")") or "",
(read_u32(base + real.cpl_ms + i * 4) or 0) / 1000)
end
if sider_ctx then write_diagnostic(sider_ctx, "corner shots: " .. table.concat(parts, ", ")) end
end
if tick - c.t < 250 then return end
c.t = tick
local gx = bx >= 0 and 52.5 or -52.5
if c.slot then
local x, z = SP2.player_pos(base, c.slot)
if x and z and x * gx > 0 and math.abs(x) >= 36.0 and math.abs(z) <= 20.2 then return end
c.slot = nil
memory.write(base + real.bxc_slot, memory.pack("u32", 0xffffffff))
end
local pos, taker, d2 = {}, nil, 16.0
for slot = 0, 21 do
local x, z = SP2.player_pos(base, slot)
if x and z then
pos[slot] = { x, z }
local d = (x - bx) * (x - bx) + (z - bz) * (z - bz)
if slot ~= 0 and slot ~= 11 and d < d2 then taker, d2 = slot, d end
end
end
if not taker then return end
local att = taker < 11 and 0 or 11
local def = 11 - att
local pool, total = {}, 0
for slot = att + 1, att + 10 do
local p = pos[slot]
if slot ~= taker and p and p[1] * gx > 0 and math.abs(p[1]) >= 41.5 and math.abs(p[2]) <= 13.0 then
local marked = false
for d = def, def + 10 do
local q = pos[d]
if q and (q[1] - p[1]) * (q[1] - p[1]) + (q[2] - p[2]) * (q[2] - p[2]) <= 3.24 then marked = true; break end
end
local w = (marked and 4 or 1) * ((math.abs(p[2]) <= 9.0 and math.abs(p[1]) >= 45.0) and 2 or 1)
pool[#pool + 1] = { slot, w }; total = total + w
end
end
if #pool == 0 then return end
local pick, acc, slot = math.random() * total, 0, pool[#pool][1]
for _, e in ipairs(pool) do
acc = acc + e[2]
if pick <= acc then slot = e[1]; break end
end
c.slot = slot
memory.write(base + real.bxc_slot, memory.pack("u32", slot))
end
local function poll_native_state()
if not hook_ready then return end
local count = read_u32(count_addr)
if count and count ~= last_count then
last_count = count
current_camera = read_u32(camera_addr) or -1
current_state = read_u32(state_addr) or -1
current_ticks = read_u32(ticks_addr) or 0
last_seen_ms = now_ms()
end
local trace_count = read_u32(trace_count_addr)
if trace_count and trace_count ~= last_trace_count then
last_trace_count = trace_count
current_gate = read_u32(gate_addr) or -1
current_ball_a = read_float(ball_a_addr) or 0
current_ball_b = read_float(ball_b_addr) or 0
current_pitch_a = read_float(pitch_a_addr) or 0
current_pitch_b = read_float(pitch_b_addr) or 0
end
local tick = now_ms()
local live = tick - last_seen_ms <= 500
if not live then SP2.offline(cave_addr, tick) else SP2.off_since, SP2.off_done = nil, nil end
local sp_now = string.format("%s/%s/%s",
tostring(read_u32(cave_addr + real.sp_state)),
tostring(read_u32(cave_addr + real.sp_kind)),
tostring(read_u32(cave_addr + real.sp_phase)))
if sider_ctx and sp_now ~= setpiece_last_log then
setpiece_last_log = sp_now
local taker = read_u32(cave_addr + real.taker_slot) or 0xffffffff
write_diagnostic(sider_ctx, string.format(
"setpiece state/kind/phase=%s view=%d lens=%.4f shots=%d roll=%d ball=(%.2f,%.2f) camx=%.2f var=%d gx=%.1f taker=%d" ..
" fk_nearest=%.1fm fk_wait=%dms dir=%s slot=%d",
sp_now, read_u32(cave_addr + real.sp_view) or 0, read_float(cave_addr + real.sp_lens) or 0,
read_u32(cave_addr + real.sp_count) or 0,
read_u32(cave_addr + real.sp_roll) or 0,
read_float(cave_addr + real.sp_bx) or 0, read_float(cave_addr + real.sp_bz) or 0,
read_float(cave_addr + real.sp_camx) or 0, read_u32(cave_addr + real.variant) or 0,
read_float(cave_addr + real.goal_x) or 0, taker <= 21 and taker or -1,
math.sqrt(math.max(0, read_float(cave_addr + real.fk_d2) or 0)),
read_u32(cave_addr + real.fk_wait) or 0,
(read_u32(cave_addr + real.fk_unknown) or 0) == 1 and "unknown" or "known",
(function(v) return v and v <= 21 and v or -1 end)(read_u32(cave_addr + real.sp_slot))))
end
local cu_seq = read_u32(cave_addr + real.cu_seq) or 0
if SP2.cu_seen == nil then SP2.cu_seen = cu_seq end
if cu_seq ~= SP2.cu_seen then
SP2.cu_seen = cu_seq
if live then SP2.cu_decide(cave_addr, sider_ctx) end
end
if live then SP2.goal_net(cave_addr, tick) end
SP2.chb_poll(cave_addr, tick, live)
if live then SP2.st_poll(cave_addr, tick, live) end
local phase_now = read_u32(cave_addr + real.sp_phase)
if phase_now ~= 1 and phase_now ~= 2 and phase_now ~= 3 then SP2.relevant = nil end
if live then
SP2.ko_poll(cave_addr, tick)
SP2.run_poll(cave_addr, tick)
SP2.cel_poll(cave_addr, tick)
SP2.whip_poll(cave_addr, tick)
local rf_, gs_ = read_u32(cave_addr + real.glide_rf), read_u64(cave_addr + real.glide_start)
if rf_ and (rf_ ~= SP2.glide_rf_seen or gs_ ~= SP2.glide_gs_seen) then
local d_ = math.sqrt(math.max(0, read_float(cave_addr + real.glide_d2) or 0))
if SP2.glide_rf_seen and sider_ctx and d_ == d_ then
if rf_ ~= SP2.glide_rf_seen then
write_diagnostic(sider_ctx, string.format("the ease back to the main camera: its camera %.0f m from ours " ..
"(more than 60 m) - a cut", d_))
elseif d_ > 25 then
write_diagnostic(sider_ctx, string.format("the ease back to the main camera: over %.1f s (its camera %.0f m " ..
"from ours)", (read_u32(cave_addr + real.glide_len) or 0) / 1000, d_))
end
end
SP2.glide_rf_seen, SP2.glide_gs_seen = rf_, gs_
end
local stale_ = read_u32(cave_addr + real.cu_stale_n)
if stale_ and stale_ ~= SP2.stale_seen then
if SP2.stale_seen and sider_ctx then
write_diagnostic(sider_ctx, "a close-up list dropped: more than 5 s past its time (the game's own camera had " ..
"taken over - its cutscene, a replay)")
end
SP2.stale_seen = stale_
end
if broadcast_defaults.preset == "real" then
SP2.mix_poll(cave_addr, tick); SP2.box_poll(cave_addr, tick); SP2.bxc_poll(cave_addr, tick)
SP2.fz_poll(cave_addr, tick)
SP2.bz_poll(cave_addr, tick)
end
end
if sider_ctx then SP2.switch_poll(sider_ctx); SP2.gk_pic_poll(sider_ctx) end
if live then SP2.game_poll(cave_addr, tick) end
local cut_until = read_u64(cave_addr + real.cut_until) or 0
if cut_until ~= recorder_seen_cut then
recorder_seen_cut = cut_until
recorder_dump_at = tick + 500
end
if sider_ctx and recorder_dump_at > 0 and tick >= recorder_dump_at then
recorder_dump_at = 0
local pos = read_u32(cave_addr + real.ring_pos) or 0
local out = {}
for back = math.min(pos, 48), 1, -1 do
local rec = cave_addr + real.ring + ((pos - back) % 64) * 48
local raw = safe_read(rec, 40)
if raw then
local t = memory.unpack("u32", raw:sub(1, 4))
local st = memory.unpack("u32", raw:sub(5, 8))
local f = {}
for i = 0, 6 do f[#f + 1] = memory.unpack("f", raw:sub(9 + i * 4, 12 + i * 4)) end
local flag = memory.unpack("u32", raw:sub(37, 40))
out[#out + 1] = string.format("%d s%d eye(%.2f,%.2f,%.2f) aim(%.2f,%.2f,%.2f) lens=%.4f%s",
t, st, f[1], f[2], f[3], f[4], f[5], f[6], f[7], flag == 1 and " CUT" or "")
end
end
if #out > 0 then write_diagnostic(sider_ctx, "cutframes " .. #out .. "\n    " .. table.concat(out, "\n    ")) end
end
local early = read_u32(cave_addr + guard.early_prevented) or 0
local late = read_u32(cave_addr + guard.player_prevented) or 0
if sider_ctx and (early ~= guard.last_early or late ~= guard.last_late) then
guard.last_early, guard.last_late = early, late
write_diagnostic(sider_ctx, string.format(
"motion_guard early=%d late=%d last_slot=%d key=%d variant=%d",
early, late, read_u32(cave_addr + guard.last_slot) or 0,
read_u32(cave_addr + guard.last_key) or 0,
read_u32(cave_addr + guard.last_variant) or 0))
end
if sider_ctx and tick - last_diagnostic_ms >= (SP2.dev_menu and 2000 or 30000) and last_count ~= SP2.diag_count then
last_diagnostic_ms, SP2.diag_count = tick, last_count
write_diagnostic(sider_ctx, string.format(
"camera=%d state=%d ticks=%d evaluator=%d gate=%d " ..
"ball=(%.3f,%.3f) pitch=(%.3f,%.3f) motion_guard_early=%d late=%d calls=%d phase=%d" ..
" clean=%d cuts/%d jumps/%d held/%d played away/%d unblended/%d kept to a close-up/%d game cuts unblended/%d new pictures held (pop guard)/%d kick-offs eased/%d shots widened on a pass/%d players moved by the game (cut away)/%d high close cuts made closer/%d corner and free kick zooms/%d close-ups left to the game's camera/%d delivery zooms/%d pictures levelled/%d replay settings cleared/%d long passes in the air followed (of %d seen)/%d stale close-up lists dropped/%d halfway frames kept (first 1.1 s)/%d halfway frames carried on after a pass",
current_camera, current_state, current_ticks, last_trace_count,
current_gate, current_ball_a, current_ball_b,
current_pitch_a, current_pitch_b, early, late, last_count,
read_u32(cave_addr + real.sp_phase) or -1,
read_u32(cave_addr + real.cf_cuts) or 0, read_u32(cave_addr + real.cf_snaps) or 0,
read_u32(cave_addr + real.cf_holds) or 0, read_u32(cave_addr + real.cf_fast) or 0,
read_u32(cave_addr + real.cf_snapped) or 0, read_u32(cave_addr + real.cf_dholds) or 0,
read_u32(cave_addr + real.tk_nb) or 0, read_u32(cave_addr + real.tk_ph_n) or 0, read_u32(cave_addr + real.cf_kgs) or 0,
read_u32(cave_addr + real.pw_n) or 0, read_u32(cave_addr + real.tp_n) or 0, read_u32(cave_addr + real.js_n) or 0,
read_u32(cave_addr + real.kw_n) or 0, read_u32(cave_addr + real.cg_n) or 0,
read_u32(cave_addr + real.fz_n) or 0, read_u32(cave_addr + real.hz_n) or 0,
read_u32(cave_addr + real.nr_n) or 0,
read_u32(cave_addr + real.sw_n) or 0, read_u32(cave_addr + real.sw_seen) or 0,
read_u32(cave_addr + real.cu_stale_n) or 0, read_u32(cave_addr + real.mid_min_n) or 0,
read_u32(cave_addr + real.mid_pass_n) or 0))
end
end
function m.display_frame(ctx, filename)
poll_native_state()
end
SP2.view_names = { [1] = "near corner", [2] = "near throw / behind thrower",
[3] = "near throw / down the line", [4] = "near throw / halfway camera",
[5] = "far throw", [6] = "far corner", [7] = "penalty box cam / main",
[8] = "halfway camera", [9] = "near throw / down the line",
[10] = "near corner / goal line", [11] = "near throw / handheld walk-round",
[12] = "early far", [13] = "early near", [14] = "penalty box cam / pitch-side",
[15] = "penalty box cam / behind goal", [16] = "goal kick / main camera",
[17] = "goal kick / beside the post", [18] = "goal kick / keeper close-up",
[19] = "free kick / takers", [20] = "free kick / behind the ball",
[21] = "keeper / beside the post", [22] = "free kick / the wall",
[23] = "taker close-up", [24] = "free kick / touchline camera",
[26] = "penalty / beside the post", [27] = "penalty / behind the taker",
[28] = "penalty / main camera", [29] = "free kick / main camera on the box",
[30] = "penalty box cam / net cam", [32] = "close-up / pitch-side", [33] = "close-up / pitch-side",
[34] = "close-up / pitch-side", [35] = "close-up / high", [36] = "close-up / high",
[37] = "close-up / high", [38] = "close-up / beside the goal", [39] = "close-up / beside the goal",
[40] = "close-up / beside the goal", [41] = "free kick / down the line", [42] = "free kick / behind the taker",
[43] = "free kick / handheld", [44] = "free kick / far cut", [45] = "keeper / main camera",
[46] = "keeper / halfway camera", [47] = "keeper / far end", [48] = "celebration / following the scorer",
[49] = "celebration / following the group", [50] = "celebration / behind the group",
[51] = "celebration / far cut", [52] = "celebration / touchline camera",
[53] = "celebration / close on the scorer", [54] = "touchline camera / 18-yard line",
[55] = "touchline camera / 18-yard line", [56] = "free kick / main camera, ball to goal",
[57] = "goal kick / low behind the keeper", [25] = "kick-off / high tight",
[58] = "kick-off / far touchline", [59] = "kick-off / far touchline", [60] = "kick-off / far touchline",
[61] = "near corner / behind the taker", [62] = "near corner / handheld walk-round",
[63] = "penalty box / close-up", [31] = "far throw / low across the pitch",
[64] = "penalty / the taker's face", [65] = "penalty / keeper through the net",
[70] = "penalty / the taker, pushing in slowly", [71] = "penalty / the taker, pushing in",
[76] = "penalty / the taker, pushing in to his face", [75] = "penalty / the taker's face, three-quarters on",
[72] = "penalty / the ball and the taker's boots", [73] = "penalty / the keeper from inside the goal, wide",
[74] = "penalty / the main camera, angled", [77] = "penalty / the taker from beside the box",
[78] = "close-up / pitch-side, his face", [79] = "close-up / high, his face", [80] = "close-up / beside the goal, his face",
[81] = "kick-off / far touchline, his face", [82] = "corner / the taker's face",
[84] = "free kick / the taker's face", [85] = "free kick / the box from the touchline",
[90] = "free kick / from the corner flag", [88] = "free kick / the box from behind the goal",
[91] = "free kick / the touchline side of the flag", [92] = "free kick / close-up in the box",
[93] = "free kick / close-up in the box (his face)",
[89] = "free kick / the box from the net cam",
[86] = "penalty box / close-up, his face", [87] = "goal kick / the keeper's face",
[66] = "shoot-out / players waiting", [67] = "penalty / fans behind the goal",
[68] = "free kick / taker TV close", [69] = "corner / the wide camera on the box",
[83] = "celebration / low behind the corner flag", [94] = "celebration / high tight, TV close",
[95] = "celebration / high tight, his face" }
function SP2.corner_angle_text()
local bd = broadcast_defaults
local g = bd.mix_corner_goal_line
return (corner_angles[bd.corner_angle] or corner_angles.touchline)[2] .. (bd.corner_angle == "mixed" and
string.format(" (%d%% goal line, %d%% his face, %d%% behind him, %d%% touchline)", g, SP2.CORNER_FACE_PCT,
math.min(SP2.CORNER_BEHIND_PCT, math.max(0, 100 - g - SP2.CORNER_FACE_PCT)),
math.max(0, 100 - g - SP2.CORNER_FACE_PCT - SP2.CORNER_BEHIND_PCT)) or "")
end
function SP2.release_text()
local bd = broadcast_defaults
return release_modes[bd.release][2] .. (bd.release == "mixed" and
string.format(" (%d%% follow play, else %d%% brief hold)", bd.mix_release_follow, bd.mix_release_hold) or "")
end
SP2.O, SP2.O_file = {}, {}
function SP2.def(o)
o.ini = o.ini or o.id
o.home = broadcast_defaults[o.id]
o.game = true
for _, k in ipairs(QUICK_KEYS) do if k == o.id then o.game = nil end end
SP2.O[o.id] = o; SP2.O_file[o.ini] = o; SP2.O_file[o.id] = o
end
function SP2.framing_txt(v, w, face, kind)
if v == "tv" and kind then return SP2.TV_LABEL[kind] end
if v == "mixed" and face then return string.format("MIXED (%d%% TV Close, his face %d%%)", w, face) end
return (framing_labels[v] or tostring(v):upper()) .. (v == "mixed" and string.format(" (%d%% TV Close)", w) or "")
end
SP2.SP_FRAMING_HELP = "standard / tight / tv_close / face (his face filling the picture, as the penalty and " ..
"close-up face shots) / mixed (his face now and then, else Tight or TV Close by the weight) / tv (TV MIX: TV " ..
"Close, Tight, his face now and then, as the broadcasts cut them; picked at every stoppage)"
function SP2.chance_txt(_, v) return setpiece_chances[v].label end
SP2.CHANCE_HELP = "off / sometimes (35%) / often (70%) / always"
SP2.FRAMING_HELP = "standard / tight / tv_close / mixed (the weight below: share in TV Close, else Tight) / tv (TV MIX: " ..
"TV Close mostly, Tight, now and then standard, as the broadcasts cut them)"
SP2.def { id = "frequency", key = "F", name = "Cuts to closer cameras",
nxt = { off = "rare", rare = "balanced", balanced = "frequent", frequent = "off" },
show = function(_, v) return frequencies[v].label end,
help = "how often play cuts to a closer camera: off / rare / balanced / frequent" }
SP2.def { id = "early_cuts", key = "E", name = "Cut timing", nxt = early_next,
show = function(_, v) return v == "on" and "EARLY (as the pass arrives)" or early_modes[v][2] end,
help = "off (the game's timing) / on (early, as the pass arrives) / mixed" }
SP2.def { id = "near_zoom", key = "N", name = "Near zoom", nxt = framing_next, mix = { "mix_near_tv_close" },
show = function(bd, v) return SP2.framing_txt(v, bd.mix_near_tv_close, nil, "open") end,
help = "how close the cuts at the near end are: " .. SP2.FRAMING_HELP }
SP2.def { id = "far_zoom", key = "H", name = "Far zoom", mix = { "mix_far_tv_close" },
nxt = { standard = "tight", tight = "tv_close", tv_close = "mixed", mixed = "tv", tv = "off", off = "standard" },
show = function(bd, v)
if v == "off" then return "OFF (open play stays on the main camera)" end
return SP2.framing_txt(v, bd.mix_far_tv_close, nil, "open")
end,
help = "how close the cuts at the far end are: " .. SP2.FRAMING_HELP .. " / off (never cut to it)" }
SP2.def { id = "corner_hold", key = "K", name = "Hold by the corner flag", nxt = SP2.onoff_next,
mix = { "mix_corner_hold" },
show = function(bd, v) return SP2.onoff_label(v, bd.mix_corner_hold) end,
help = "on = a close shot of play by a corner flag stays until play moves away / off / mixed" }
SP2.def { id = "halfway_cam", key = "M", name = "Touchline camera", nxt = halfway_next, old = { on = "follow" },
show = function(_, v) return v == "follow" and "AS OFTEN AS THE CUTS (F)" or halfway_levels[v].label end,
help = "the low camera on the near touchline in open play: off / follow (as often as the cuts) / " ..
"rare / balanced / frequent / always" }
SP2.def { id = "halfway_zone", key = "L", name = "Touchline camera zone", nxt = SP2.zone_next,
show = function(_, v) return v == "mixed" and "MIXED (picked at every stoppage)" or SP2.zones[v][1] end,
help = "middle (20 m either side of halfway) / wide (32 m) / touchline (the whole near touchline, " ..
"from the halfway and 18-yard cameras) / mixed" }
SP2.def { id = "halfway_forward", key = "D", name = "Touchline camera, forward runs only", nxt = SP2.onoff_next,
mix = { "mix_halfway_forward" },
show = function(bd, v) return v == "off" and "OFF (any direction)" or SP2.onoff_label(v, bd.mix_halfway_forward) end,
help = "on / off (any direction) / mixed" }
SP2.def { id = "operator_motion", key = "X", name = "Operator motion", nxt = operator_next,
show = function(_, v) return v:upper() end,
help = "how the close cameras move with play: off / subtle / handheld / mixed" }
SP2.pass_zooms = { cut = "CUT AT THE PASS", early = "ZOOM OUT IF THE SHOT HAS ONLY JUST STARTED, ELSE CUT",
zoom = "ZOOM OUT, THEN CUT", mixed = "MIXED" }
SP2.def { id = "pass_zoom", key = "O", name = "A pass during a close camera cut",
nxt = { cut = "early", early = "zoom", zoom = "mixed", mixed = "cut" },
mix = { "mix_pass_zoom" },
show = function(bd, v) return v == "mixed" and string.format("MIXED (%d%% zoom out)", bd.mix_pass_zoom) or SP2.pass_zooms[v] end,
help = "cut (a pass cuts straight back to the main camera; only a pass in the shot's first 0.5 s zooms out, so " ..
"the cut is never a flash) / early (the shot zooms out on a pass in its first 1.5 s; later, the cut) / zoom (it " ..
"zooms out on any pass, held 1.5 s, then the cut) / mixed (the weight below: the share zooming out)" }
SP2.pass_switches = { cut = "CUT, AS FOR ANY PASS", follow = "STAY ON THE BALL UNTIL IT LANDS", mixed = "MIXED" }
SP2.def { id = "pass_switch", key = "P", name = "Long pass in the air across the pitch",
nxt = { cut = "follow", follow = "mixed", mixed = "cut" },
mix = { "mix_pass_switch" },
show = function(bd, v)
return v == "mixed" and string.format("MIXED (%d%% stay on the ball)", bd.mix_pass_switch) or SP2.pass_switches[v]
end,
help = "a long ball in the air from one side of the pitch to the other while a close camera is on: cut (back " ..
"to the main camera, as for any pass) / follow (the close camera stays on the ball, a little wider, until it " ..
"comes down to the player, then the cut) / mixed (the weight below: the share followed). Passes along the " ..
"ground always cut",
about = "while a close camera is on and the ball is hit long in the air from one side of the pitch to the other: " ..
"CUT goes back to the main camera like any pass; STAY ON THE BALL keeps the close camera on it, a little " ..
"wider, until it lands with the player, then cuts; MIXED does that now and then. Passes along the ground " ..
"always cut. (On the game's own close cameras it needs Clean cuts ON, the game page)" }
SP2.bz_styles = { gentle = { 20, 0.08, 3000, 2000, 3500, 30 }, standard = { 25, 0.16, 4200, 1500, 3000, 20 },
big = { 27, 0.30, 5000, 900, 2500, 10 }, huge = { 28, 0.45, 4500, 900, 2500, 5 } }
SP2.BZ_STAGE1 = 0.35
SP2.bz_speeds = { slow = { 1.4, "SLOW" }, standard = { 1.0, "AS ON TV" }, quick = { 0.7, "QUICK" },
very_quick = { 0.45, "VERY QUICK" } }
SP2.BZ_MAX = 0.6
SP2.def { id = "box_zoom", key = "Z", name = "Attacking zoom (into the box)", mixes = { "gentle", "standard", "big" },
nxt = { off = "gentle", gentle = "standard", standard = "big", big = "huge", huge = "mixed", mixed = "off" },
show = function(_, v)
if v == "off" then return "OFF" end
if v == "mixed" then return "MIXED (GENTLE, STANDARD OR BIG, PICKED EACH ATTACK)" end
local st = SP2.bz_styles[v]
return string.format("%s (x%.2f IN THE BOX, FROM %d M OUT)", v:upper(), 1 + st[2], st[1])
end,
help = "the main camera pushes in as an attack comes towards the box, as the Sky and TNT main cameras do (one " ..
"attack in five or so without it): a little on the way to the box, the rest once the ball is in it, the goal " ..
"always kept in the picture; it widens back out once the ball has gone back or been cleared: off / gentle " ..
"(x1.08 from 20 m out) / standard (x1.16 from 25 m) / big (x1.30 from 27 m) / huge (x1.45 from 28 m) / mixed",
about = "the main camera pushes in as an attack comes towards the box, as the Sky and TNT main cameras do: a " ..
"little on the way (from 20-28 m out), the rest once the ball is in the box, never so far that the goal " ..
"leaves the picture; it widens back out once the ball goes back or is cleared. GENTLE x1.08, STANDARD x1.16, " ..
"BIG x1.30 or HUGE x1.45 in the box; MIXED picks gentle, standard or big each attack. How fast: I" }
SP2.def { id = "box_zoom_speed", key = "I", name = "Attacking zoom speed",
nxt = { slow = "standard", standard = "quick", quick = "very_quick", very_quick = "slow" },
show = function(_, v) return (SP2.bz_speeds[v] or SP2.bz_speeds.standard)[2] end,
help = "how fast the attacking zoom pushes in: slow / standard (as on TV: 3-5 s) / quick / very_quick",
about = "how fast the attacking zoom (Z) pushes in: SLOW, AS ON TV (3-5 s, the bigger the push the longer), QUICK " ..
"or VERY QUICK" }
SP2.def { id = "throwin_cam", key = "J", name = "Throw-in cameras", nxt = setpiece_next, show = SP2.chance_txt,
help = "how often a throw-in gets cameras of its own: " .. SP2.CHANCE_HELP }
SP2.def { id = "throwin_angle", key = "O", name = "Near throw-ins", nxt = throw_angle_next,
mix = { "mix_throw_line", "mix_throw_behind" },
show = function(bd, v)
if v ~= "mixed" then return throw_angles[v][2] end
local behind = math.min(bd.mix_throw_behind, 100 - bd.mix_throw_line)
return string.format("MIXED (%d%% down the line, %d%% behind, %d%% walking round)", bd.mix_throw_line,
behind, 100 - bd.mix_throw_line - behind)
end,
help = "line (down the line) / behind (behind the thrower) / handheld (walking round him) / " ..
"mixed (weights below; the rest walks round)" }
SP2.def { id = "setpiece_framing", key = "T", name = "Framing", nxt = framing_next, mix = { "mix_throw_tv_close" },
show = function(bd, v) return SP2.framing_txt(v, bd.mix_throw_tv_close, nil, "throw") end, help = SP2.FRAMING_HELP }
SP2.def { id = "far_throw", key = "A", name = "Far throw-ins", nxt = SP2.far_throw_next, mix = { "mix_far_throw_low" },
show = function(bd, v)
return SP2.far_throws[v][2] .. (v == "mixed" and string.format(" (%d%% low across the pitch)",
bd.mix_far_throw_low) or "")
end,
help = "main (the main camera) / low (a low long lens across the pitch) / mixed" }
SP2.def { id = "release", key = "Q", name = "After the throw", nxt = release_next,
mix = { "mix_release_follow", "mix_release_hold" },
show = function() return SP2.release_text() end,
help = "cut (straight back to the main camera) / hold (a brief hold) / follow (the camera stays " ..
"with play) / mixed" }
SP2.def { id = "own_throwin", key = "P", name = "Your own throw-ins", nxt = SP2.own_next,
show = function(_, v)
if not SP2.aiw_on then return "not available in this game (cuts like the CPU's)" end
return v == "main" and "GAMEPLAY CAMERA (no cuts, to aim)" or (v == "mixed" and
"MIXED (the gameplay camera or the cuts, picked each time)" or "CUTS (like the CPU's)")
end,
help = "cuts (like the CPU's) / main (the gameplay camera, to aim) / mixed" }
SP2.def { id = "corner_cam", key = "L", name = "Corner cameras", nxt = setpiece_next, show = SP2.chance_txt,
help = "how often a corner gets cameras of its own: " .. SP2.CHANCE_HELP }
SP2.def { id = "corner_order", key = "O", name = "Shot order", nxt = SP2.corner_order_next,
old = { main = "taker" }, mix = { "mix_corner_box_first" },
show = function(bd, v)
return SP2.corner_orders[v][2] .. (v == "mixed" and string.format(" (any of the four orders, %d%% box first)",
bd.mix_corner_box_first) or "") .. " - the kick on the wide camera"
end,
help = "box (the box first, then the taker) / taker (the taker first, then the box) / taker_box_taker (the taker, " ..
"the box, back to his face) / box_taker_box (the box, the taker, back to the box) / mixed (any of the four; " ..
"the weight below: share starting on the box); the kick is on the wide camera" }
SP2.def { id = "corner_angle", key = "U", name = "Near corners", nxt = corner_angle_next,
old = { walkround = "touchline" }, mix = { "mix_corner_goal_line" },
show = function() return SP2.corner_angle_text() end,
help = "touchline (the taker from the touchline side of the flag) / goalline (from the goal line) / face (his " ..
"face, a long lens from beside the goal) / behind (a handheld over his shoulder from behind the flag, the box " ..
"beyond, once he stands at the ball; the touchline side until then) / mixed (the weight below: share from the " ..
"goal line; his face 25%; behind him 15%; else touchline)" }
SP2.def { id = "corner_framing", key = "Y", name = "Framing", nxt = SP2.sp_framing_next, mix = { "mix_corner_tv_close" },
show = function(bd, v) return SP2.framing_txt(v, bd.mix_corner_tv_close, SP2.SP_FACE_PCT, "face") end,
help = SP2.SP_FRAMING_HELP }
SP2.def { id = "own_corner", key = "P", name = "Your own corners", nxt = SP2.oc_next,
show = function(_, v)
if not SP2.oc then return "not available in this game" end
return SP2.oc_names[v] .. (SP2.oc_chained and " (with BroadCastCam's corner hook)" or "")
end,
help = "cuts (like the CPU's) / players (our shots in the corner order, then the game's corner camera to aim) / " ..
"mixed (one of the three for each corner) / game (the game's own corner camera)" }
SP2.fz_styles = {
fk = { gentle = { 300, 2000, 0.12, 0 }, standard = { 300, 2000, 0.20, 0 },
quick = { 250, 1400, 0.22, 0 }, big = { 300, 2400, 0.32, 0 } },
corner = { gentle = { 100, 2600, 0.20, 2 }, standard = { 100, 3000, 0.45, 0 },
quick = { 80, 1700, 0.35, 2 }, big = { 100, 3400, 0.75, 0 } } }
SP2.fz_mix = { { "gentle", 25 }, { "standard", 45 }, { "quick", 15 }, { "big", 15 } }
SP2.fz_next = { off = "gentle", gentle = "standard", standard = "quick", quick = "big", big = "mixed", mixed = "off" }
function SP2.fz_txt(set, v)
if v == "off" then return "OFF" end
if v == "mixed" then return "MIXED (picked each kick)" end
local st = SP2.fz_styles[set][v]
if not st then return tostring(v):upper() end
return string.format("%s (x%.2f over %.1f s)", v:upper(), 1 + st[3], st[2] / 1000)
end
SP2.def { id = "corner_zoom", key = "Z", name = "Zoom in on the delivery", nxt = SP2.fz_next,
show = function(_, v) return SP2.fz_txt("corner", v) end,
help = "a push-in on top of the corner's own (the wide shot of the box easing into the main camera) as the ball " ..
"goes in (Premier League 2017-26: about x1.5, less on the far side), holding when the ball is dead and easing " ..
"slowly back out once it is headed away or caught and play goes on: off (as before) / gentle / standard / " ..
"quick / big / mixed" }
SP2.speed_next = { slow = "standard", standard = "quick", quick = "very_quick", very_quick = "slow" }
for _, e in ipairs({ { "corner_zoom_speed", "corner_zoom", "corner", "N", "Delivery zoom speed" },
{ "fk_zoom_speed", "fk_zoom", "free kick", "B", "Delivery zoom speed" } }) do
SP2.def { id = e[1], key = e[4], name = e[5], nxt = SP2.speed_next,
show = function(_, v) return (SP2.bz_speeds[v] or SP2.bz_speeds.standard)[2] end,
when = function(bd) return bd[e[2]] ~= "off" end, when_txt = "used with Zoom in on the delivery (Z)",
help = "how fast the zoom in on the " .. e[3] .. " delivery (Z) pushes in: slow / standard (as on TV) / quick / very_quick",
about = "how fast the main camera zooms in as the " .. e[3] .. " is delivered (Z): SLOW, AS ON TV, QUICK or VERY QUICK" }
end
SP2.def { id = "corner_push", key = "I", name = "Camera zooming in on the taker", nxt = SP2.onoff_next,
mix = { "mix_corner_push" },
show = function(bd, v)
if v == "on" then return "ON (THE CAMERA ZOOMS IN SLOWLY ON HIM, x1.25 OVER 6 S, AS TNT)" end
return SP2.onoff_label(v, bd.mix_corner_push)
end,
help = "on (the taker's shots before a corner on your side zoom in slowly: x1.25 over 6 s) / off (still " ..
"shots) / mixed (the weight below: the share of corners)" }
SP2.def { id = "corner_box_shot", ini = "penalty_box_cam", key = "B", name = "Penalty box cam",
nxt = setpiece_next, old = { on = "always" }, show = SP2.chance_txt,
help = "a shot of the players in the box before a corner, and before a free kick out wide that is covered " ..
"like a corner: " .. SP2.CHANCE_HELP }
SP2.def { id = "box_angle", ini = "penalty_box_angle", key = "A", name = "Angle", nxt = box_angle_next,
mix = { "mix_box_main", "mix_box_pitchside", "mix_box_behindgoal" },
show = function(bd, v)
if v ~= "mixed" then return box_angles[v][2] end
local side = math.min(bd.mix_box_pitchside, 100 - bd.mix_box_main)
local high = math.min(bd.mix_box_behindgoal, 100 - bd.mix_box_main - side)
return string.format("MIXED (%d%% main, %d%% pitch-side, %d%% behind goal, %d%% net cam)",
bd.mix_box_main, side, high, 100 - bd.mix_box_main - side - high)
end,
help = "main / pitchside / behindgoal / netcam / mixed (weights below; the rest net cam)" }
SP2.def { id = "box_motion", key = "I", name = "Motion", nxt = SP2.box_motion_next, mix = { "mix_box_roaming" },
show = function(bd, v)
return SP2.box_motions[v][2] .. (v == "mixed" and string.format(" (%d%% roaming, else panning or subtle)",
bd.mix_box_roaming) or "")
end,
help = "off / subtle (a slow push-in) / roaming (from the group to a player) / panning (one slow pan " ..
"across the goal mouth) / mixed" }
SP2.def { id = "box_framing", key = "T", name = "Framing", nxt = SP2.sp_framing_next, mix = { "mix_box_tv_close" },
show = function(bd, v) return SP2.framing_txt(v, bd.mix_box_tv_close, SP2.SP_FACE_PCT, "face") end,
help = SP2.SP_FRAMING_HELP }
SP2.def { id = "box_closeup", key = "U", name = "Close-up in the box", nxt = setpiece_next, show = SP2.chance_txt,
help = "a close-up of a player in the box after the box shot (corners, and wide free kicks covered like a " ..
"corner): " .. SP2.CHANCE_HELP }
SP2.own_sp_txt = function(_, v)
if not SP2.aiw_on and not (SP2.ofk and SP2.ofk.gk) then return "not available in this game (cuts like the CPU's)" end
return v == "main" and "THE GAME'S GOAL KICK CAMERA (no cuts)" or (v == "mixed" and
"MIXED (the game's goal kick camera or the cuts, picked each time)" or
"CUTS (like the CPU's: you take it on the main camera)")
end
function SP2.kick_txt(v, behind, short, w)
if v == "mixed" then return string.format("MIXED (%d%% %s)", w, short) end
return v == "behind" and behind or SP2.kick_modes[v][1]
end
SP2.def { id = "goalkick_cam", key = "J", name = "Goal kick cameras", nxt = setpiece_next, show = SP2.chance_txt,
help = SP2.CHANCE_HELP }
SP2.def { id = "goalkick_angle", key = "O", name = "Before the kick", nxt = SP2.gk_angle_next,
show = function(_, v) return SP2.gk_angles[v][1] end,
help = "main / behind (beside the post) / keeper (keeper close-up) / goal (low behind the keeper) / mixed" }
SP2.def { id = "goalkick_kick", key = "Q", name = "The kick seen from", nxt = SP2.kick_next,
mix = { "mix_goalkick_behind" },
show = function(bd, v)
return SP2.kick_txt(v, "LOW BEHIND THE KEEPER", "low behind the keeper", bd.mix_goalkick_behind)
end,
help = "main (the main camera) / behind (from behind the goal) / mixed" }
SP2.def { id = "own_goalkick", key = "P", name = "Your own goal kicks", nxt = SP2.own_next, show = SP2.own_sp_txt,
mixes = { "cuts", "main" },
help = "cuts (like the CPU's, no goal kick camera: you take it on the main camera) / main (the game's own goal " ..
"kick camera: the goal kick's shots wait until the game shows whose it is, and none once it is yours) / mixed" }
SP2.def { id = "freekick_cam", key = "L", name = "Free kick cameras", nxt = setpiece_next, show = SP2.chance_txt,
help = SP2.CHANCE_HELP }
SP2.def { id = "freekick_angle", key = "U", name = "Before the kick", nxt = SP2.fk_angle_next,
show = function(_, v) return (SP2.fk_angles[v] or SP2.fk_angles.mixed)[1] end,
help = "tv (as TV builds one up: the taker's face, the wall, the keeper, back to the taker - in the order M asks) / " ..
"takers / keeper (the keeper and the wall) / mixed (all of them in turn); every one plays its shots until the " ..
"taker starts his run-up (or the CPU's kick is 3 s away), then the kick camera" }
SP2.def { id = "fk_order", key = "M", name = "TV sequence order", nxt = SP2.fk_order_next,
show = function(_, v) return (SP2.fk_orders[v] or SP2.fk_orders.varied)[1] end,
when = function(bd) return bd.freekick_angle == "tv" end, when_txt = "used with TV SEQUENCE only",
help = "with Before the kick on TV SEQUENCE: varied (a different order each time) / taker (his face or him " ..
"first) / keeper (the wall or the keeper first); usually back on the taker at the end, never the same order twice " ..
"running" }
SP2.def { id = "fk_wide", key = "A", name = "Wide free kicks", nxt = SP2.fk_wide_next, mixes = { "corner", "same" },
show = function(_, v) return SP2.fk_wides[v] or SP2.fk_wides.corner end,
help = "corner (a free kick out wide, from near the corner of the box: covered like a corner - the box and the " ..
"players in it, the taker, his face - in the corners' shot order, O on the corners page) / same (as the " ..
"other free kicks) / mixed (either, picked for each free kick)" }
SP2.def { id = "freekick_kick", key = "T", name = "The kick seen from", nxt = SP2.kick_next,
mix = { "mix_freekick_behind" },
show = function(bd, v)
return v == "main" and "MAIN CAMERA" or SP2.kick_txt(v, "BEHIND THE BALL (in shooting range)",
"behind the ball, in shooting range", bd.mix_freekick_behind)
end,
help = "main (the main camera) / behind (behind the ball, in shooting range) / mixed" }
SP2.def { id = "freekick_deep", key = "D", name = "Free kicks far from goal (40 m+)", nxt = SP2.onoff_next,
mix = { "mix_freekick_deep" },
show = function(bd, v) return SP2.onoff_label(v, bd.mix_freekick_deep) end,
help = "on = cameras for free kicks far from goal too (in his own half: the taker, often the keeper, from high on the main side) / off / mixed" }
SP2.def { id = "fk_zoom", key = "Z", name = "Zoom in on the delivery", nxt = SP2.fz_next,
show = function(_, v) return SP2.fz_txt("fk", v) end,
help = "the main camera pushes in smoothly from half a second after the strike, as the Premier League's does, " ..
"and holds when the ball goes in or out of play; it eases back out slowly only once the ball is blocked, " ..
"headed away or caught and play goes on: off / gentle / standard / quick (a shorter push) / big / mixed" }
SP2.def { id = "fk_push", key = "P", name = "Camera zooming in on the taker", nxt = SP2.onoff_next,
mix = { "mix_fk_push" },
show = function(bd, v)
if v == "on" then return "ON (THE CAMERA ZOOMS IN SLOWLY ON HIM, x1.3 OVER 8 S, AS TNT)" end
return SP2.onoff_label(v, bd.mix_fk_push)
end,
help = "on (the taker's shots before a free kick zoom in slowly, as the penalty taker's: x1.3 over 8 s, the " ..
"shot held until the kick the most) / off (still shots) / mixed (the weight below: the share of free kicks)" }
SP2.def { id = "own_freekick", key = "Y", name = "Your own free kicks", nxt = SP2.own_next,
show = function(_, v)
return v == "main" and "THE GAME'S FREE KICK CAMERA (behind the ball, to aim)" or (v == "mixed" and
"MIXED (the game's free kick camera or the cuts, picked each time)" or
"CUTS (like the CPU's: the build-up, then you take it on the main camera)")
end,
mixes = { "cuts", "main" },
help = "main (the game's free kick camera behind the ball, to aim: none of our shots once it is yours) / cuts (the " ..
"build-up like the CPU's and no free kick camera: you take it on the main camera) / mixed" }
for _, e in ipairs({ { "goalkick_framing", "the keeper's close-up" }, { "freekick_framing", "the taker's shots" },
{ "penalty_framing", "the taker's shots" } }) do
SP2.def { id = e[1], key = "X", name = "Framing", nxt = SP2.sp_framing_next,
show = function(bd, v)
if e[1] == "goalkick_framing" and v == "mixed" then return "MIXED (FULL FIGURE MOSTLY, OR TIGHT - AS ON TV)" end
return SP2.framing_txt(v, bd.mix_corner_tv_close, SP2.SP_FACE_PCT, SP2.TV_KIND[e[1]])
end,
help = SP2.SP_FRAMING_HELP .. "; face: " .. e[2] .. " of his face" ..
(e[1] == "goalkick_framing" and " (mixed: the full figure mostly, or tight, as the broadcasts show a keeper)" or "") }
end
SP2.def { id = "kick_end", key = "K", name = "After a save or a miss", nxt = SP2.kick_end_next,
mix = { "mix_kick_end_hold" },
show = function(bd, v)
return SP2.kick_ends[v][1] .. (v == "mixed" and string.format(" (%d%% a moment longer)",
bd.mix_kick_end_hold) or "")
end,
help = "a kick seen from behind the ball: cut (straight back) / hold (a moment longer) / mixed" }
SP2.def { id = "penalty_cam", key = "B", name = "Penalty cameras", nxt = setpiece_next, show = SP2.chance_txt,
help = SP2.CHANCE_HELP }
SP2.def { id = "penalty_angle", key = "A", name = "Before the kick", nxt = SP2.pk_angle_next,
show = function(_, v) return SP2.pk_angles[v][1] end,
help = "tv (as TV builds a penalty up, a different order each time: the keeper, the ball at the taker's feet, " ..
"his face, the fans, then the taker - or the keeper - until the run-up) / closeups (the taker, his face, the " ..
"keeper) / post (beside the post) / mixed" }
SP2.def { id = "penalty_push", key = "U", name = "Camera zooming in on the taker", nxt = SP2.pk_push_next,
show = function(_, v) return (SP2.pk_push[v] or SP2.pk_push.off)[1] end,
help = "the shot of the taker before the kick: the camera zooms in on him slowly, from his chest towards his " ..
"face, never still - off (a still shot of him) / slow / standard / close (right in to his face) / mixed " ..
"(one of the three each penalty); how long that shot stays on: L" }
SP2.def { id = "penalty_build", key = "M", name = "TV sequence order", nxt = SP2.pk_build_next,
show = function(_, v) return (SP2.pk_builds[v] or SP2.pk_builds.varied)[1] end,
when = function(bd) return bd.penalty_angle == "tv" end, when_txt = "used with TV SEQUENCE only",
help = "with Before the kick on TV SEQUENCE: varied (all the orders, never the same twice running) / keeper " ..
"(the keeper first, then the taker) / taker (the ball at his feet, his face or him first) / simple (the " ..
"keeper, then the taker held until his run-up)" }
SP2.def { id = "penalty_hold", key = "L", name = "A shot of the taker lasts", nxt = SP2.pk_hold_next,
mixes = { "standard", "long", "runup" },
show = function(_, v) return (SP2.pk_holds[v] or SP2.pk_holds.standard)[1] end,
help = "a shot of the taker (his push-in or his face) with another shot after it: standard (about 4 s) / long " ..
"(6-8 s) / runup (held until his run-up; the TV sequence then ends on it) / mixed (any of the three, picked for each penalty)" }
SP2.def { id = "penalty_cut", key = "O", name = "Cut to the kick camera", nxt = SP2.pk_cut_next,
mixes = { "runup", "timed", "yours" },
show = function(_, v) return SP2.pk_cuts[v] or SP2.pk_cuts.runup end,
help = "runup (as the taker starts his run-up - walking back off his mark, or running at the ball - as TV; your " ..
"own too, however long you wait) / timed (1-5 s before the kick, as before 1.1: you see the goal sooner on " ..
"your own penalties) / yours (the CPU's at the run-up; your own 4 s after the first shot, 6.5 s in a " ..
"shoot-out, or at your run-up if that is sooner) / mixed (any of the three, picked for each penalty)" }
SP2.def { id = "penalty_kick", key = "Y", name = "The kick seen from", nxt = SP2.pk_kick_next,
mix = { "mix_penalty_behind" },
show = function(bd, v)
if v == "behind" then return "BEHIND THE TAKER (UEFA, WORLD CUP)" end
if v == "main" then return "THE MAIN CAMERA, FRAMED AS TV (THE BOX, STEADY - NOT YOUR CAMERA'S OWN ZOOM)" end
if v == "mixed" then
return string.format("MIXED (%d%% behind the taker, else the main camera framed as TV)", bd.mix_penalty_behind)
end
return "THE MAIN CAMERA, FRAMED AS TV (THE BOX, STEADY - NOT YOUR CAMERA'S OWN ZOOM)"
end,
old = { angled = "main", game = "main" },
help = "main (the main camera framed as TV frames a penalty: the box from your match camera's place, 24 m " ..
"across, steady) / behind (behind the taker, as UEFA and the World Cup) / mixed (behind the taker for its " ..
"share, else the main camera framed as TV)" }
SP2.def { id = "penalty_after", key = "Q", name = "After the kick", nxt = SP2.pk_after_next, mixes = { "tv", "stay" },
show = function(_, v) return SP2.pk_afters[v] or SP2.pk_afters.tv end,
help = "tv (the close-ups after it, as after any shot: the scorer, the keeper's save) / stay (your match camera " ..
"from the moment he shoots, and nothing of ours after it: no close-ups or celebration shots; a kick seen " ..
"from behind the taker cuts to your match camera as the ball is struck) / mixed (either, picked for each penalty)" }
SP2.def { id = "penalty_extras", key = "P", name = "Fans behind the goal (penalties, goal kicks)", nxt = SP2.pk_extras_next,
show = function(_, v) return SP2.pk_extras[v][1] end,
help = "a shot of the fans before a penalty, and now and then at a goal kick: off / sometimes / often" }
SP2.def { id = "closeup_cam", key = "J", name = "Close-ups after stoppages", nxt = setpiece_next,
show = SP2.chance_txt, help = SP2.CHANCE_HELP }
SP2.def { id = "closeup_moments", key = "O", name = "Moments", nxt = SP2.cu_moment_next, mix = { "mix_closeup_all" },
show = function(bd, v)
if v == "mixed" then return string.format("MIXED (SHOTS, SAVES & FOULS; THE REST %d%%)", bd.mix_closeup_all) end
return SP2.cu_moments[v][2]
end,
help = "shots (misses, saves, goals) / shots_fouls (and whistles) / all (every stoppage) / mixed (shots, saves and " ..
"fouls always; the other stoppages by the weight below)" }
SP2.def { id = "closeup_timing", key = "D", name = "Timing", nxt = SP2.timing_next,
show = function(_, v) return SP2.timings[v][1] end,
help = "instant / quick (straight away) / later (after a moment) / run (goals: after the scorer's run) / mixed " ..
"(instant: 0.15-0.3 s; over the goal line always 0.9-1 s, after the game's own camera). A goal with the " ..
"celebration sequences (B) always starts straight away: the game's own celebration scene comes 1-8 s in" }
SP2.cu_lengths = {
normal = "AS BEFORE (until the restart is set up)",
long = "LONGER (5-8 s, the restart waits)",
longest = "LONGEST (8-10 s, the restart waits; back after the game's replay)",
big = "LONGER AFTER BIG MOMENTS (8-10 s after shots and saves, 5-8 s after fouls)",
mixed = "MIXED (as before, longer or longest, picked each time; longer after big moments)",
}
SP2.cu_length_next = { normal = "long", long = "longest", longest = "big", big = "mixed", mixed = "normal" }
SP2.def { id = "closeup_length", key = "L", name = "Length", nxt = SP2.cu_length_next,
show = function(_, v)
if v ~= "normal" and not SP2.aiw_on then return "AS BEFORE (longer ones need the CPU set-piece wait: not in this game)" end
return SP2.cu_lengths[v] or SP2.cu_lengths.normal
end,
help = "normal (as before: they end as the restart is set up) / long (5-8 s) / longest (8-10 s) / big (8-10 s " ..
"after shots and saves, 5-8 s after fouls, as before for the rest) / mixed. Cut off by the game's replay or " ..
"its foul scene, they come back after it for the rest of their length. Longer close-ups hold the " ..
"CPU's restart until they end; for your own you take it when you want (that ends them), and Your own " ..
"throw-ins / goal kicks / free kicks on the gameplay camera end them as before. Penalties and kick-offs are " ..
"never held" }
SP2.def { id = "closeup_angle", key = "U", name = "Angle", nxt = SP2.cu_angle_next,
mix = { "mix_closeup_behind_goal" },
show = function(_, v) return SP2.cu_angles[v][2] end,
help = "pitchside / high / mixed (mixed also films shooters from beside the goal: the weight below)" }
SP2.def { id = "closeup_framing", key = "T", name = "Framing", nxt = SP2.cu_framing_next, mix = { "mix_closeup_tv_close" },
show = function(bd, v) return SP2.framing_txt(v, bd.mix_closeup_tv_close, 20) end,
help = "standard / tight / tv_close / face (his face filling the picture) / mixed (a full figure now and then, " ..
"his face 20%, else TV Close by the weight below or Tight; with face or mixed, now and then a closer second " ..
"look at him from another camera) / tv (TV MIX, as the Sky, TNT and UEFA close-ups: TV Close 55%, Tight 30%, " ..
"his face 8%, a full figure 7%) - the stoppage and kick-off close-ups" }
SP2.def { id = "closeup_second", key = "Y", name = "Second player", nxt = SP2.second_next,
mix = { "mix_closeup_second" },
show = function(bd, v)
return SP2.seconds[v][1] .. (v == "mixed" and string.format(" (%d%%)", bd.mix_closeup_second) or "")
end,
help = "on = a second player too (the keeper, an opponent) when there is time / off / mixed" }
SP2.def { id = "head_follow", key = "H", name = "Follow the head", nxt = SP2.onoff2_next,
show = function(_, v)
if not SP2.head_ok then return "not available in this game" end
return v == "on" and "ON (a player on the ground is framed where he lies)" or "OFF"
end,
help = "on = close-ups follow the player's head (a player on the ground, bending; 1.1: a penalty taker's " ..
"shots too) / off" }
SP2.def { id = "stats_cut", key = "P", name = "Player stats pop-up", nxt = SP2.onoff2_next,
show = function(_, v)
if not SP2.st then return "not available in this game" end
return v == "on" and "ON (a close-up of the player while the game shows his stats or his card)" or "OFF (as before)"
end,
help = "on = when the game's stats panel pops up for a player at a stoppage (his shots, saves, passes, distance " ..
"covered...), or its card graphic for a booked player, his face or a TV close-up (from the side of the pitch or " ..
"high, as J sets the close-ups' camera) while it shows - at a stoppage, a goal kick or a free kick being set up, " ..
"as TV puts a caption on the player / off" }
SP2.def { id = "celebration_cam", key = "B", name = "Goal celebrations", nxt = SP2.celebration_next,
mix = { "mix_celebration" },
show = function(bd, v)
return SP2.celebrations[v][2] .. (v == "mixed" and string.format(" (%d%% broadcast)", bd.mix_celebration) or "")
end,
help = "broadcast (as TNT covers a goal) / sky (as Sky does) / off (the scorer and the keeper) / mixed" }
SP2.def { id = "celebration_framing", key = "T", name = "Celebration framing", nxt = SP2.cel_framing_next,
show = function(_, v) return SP2.cel_framings[v] or SP2.cel_framings.tv end,
when = function(bd) return bd.celebration_cam ~= "off" end, when_txt = "used with the broadcast sequences (B)",
help = "how close the scorer's shots are in a goal celebration: tv (TV MIX: TV Close, Tight and his face) / " ..
"standard / tight / tv_close / face / mixed (all four sizes, a full figure too). His face comes from the " ..
"pitch-side camera in front of him; a scorer sprinting is taken one size wider, and from behind (running to " ..
"the far side) waist up" }
SP2.cel_timings = { quick = "STRAIGHT AWAY (0.3-0.7 S AFTER THE BALL GOES IN)",
one = "A SECOND AFTER THE BALL HITS THE NET", two = "2-3 SECONDS AFTER (THE MAIN CAMERA ON HIS RUN)",
late = "3-4 SECONDS AFTER (THE MAIN CAMERA UNTIL HE STOPS)", mixed = "MIXED (ONE, 2-3 OR 3-4 S, PICKED EACH GOAL)",
tv = "TV MIX (2-3 S MOSTLY, NOW AND THEN A SECOND OR 3-4 S - PICKED EACH GOAL)" }
SP2.CEL_TV = { { "one", 25 }, { "two", 55 }, { "late", 20 } }
function SP2.cel_timing_pick()
if broadcast_defaults.celebration_timing ~= "tv" then return SP2.roll("celebration_timing") end
local r = math.random(1, 100)
for _, e in ipairs(SP2.CEL_TV) do r = r - e[2]; if r <= 0 then SP2.now.celebration_timing = e[1]; return e[1] end end
return "two"
end
SP2.CEL_DELAYS = { quick = { 0, 0 }, one = { 1000, 1400 }, two = { 1900, 2800 }, late = { 2900, 3800 } }
SP2.def { id = "celebration_timing", key = "D", name = "Celebration's first cut",
nxt = { quick = "one", one = "two", two = "late", late = "mixed", mixed = "tv", tv = "quick" },
old = { run = "one" }, mixes = { "one", "two", "late" },
show = function(_, v) return SP2.cel_timings[v] or SP2.cel_timings.one end,
when = function(bd) return bd.celebration_cam ~= "off" end, when_txt = "used with the broadcast sequences (B)",
help = "quick (the first cut straight away) / one (a second after the ball hits the net) / two (2-3 s: the main " ..
"camera on his run first) / late (3-4 s) / mixed (one, two or late, a third each, picked each goal) / tv (TV MIX: " ..
"2-3 s mostly, now and then a second or 3-4 s)",
about = "when the celebration's first cut comes after a goal: STRAIGHT AWAY, A SECOND after the ball hits the net, " ..
"2-3 SECONDS (the main camera stays on the goal and his run), or 3-4 SECONDS; MIXED picks each goal. The game's " ..
"own celebration scene can still start 1-8 s after the goal (TV CAMERAS for it: the replays page)" }
SP2.def { id = "kickoff_cam", key = "K", name = "Close-ups before kick-offs", nxt = SP2.kickoff_next,
old = { on = "one", two = "one" }, mix = { "mix_kickoff_high" },
show = function(bd, v)
return SP2.kickoffs[v][1] .. ((v == "mixed" or v == "mixed_all") and
string.format(" (%d%%)", bd.mix_kickoff_high) or "")
end,
help = "one (one shot each: the scorer, the players of the match) / mixed (the scorer sometimes " ..
"again from high) / mixed_all (every player) / taker (as Sky: the taker from high) / off" }
SP2.def { id = "kickoff_framing", key = "X", name = "Kick-off close-ups framing",
nxt = { same = "standard", standard = "tight", tight = "tv_close", tv_close = "face", face = "mixed", mixed = "tv", tv = "same" },
show = function(_, v)
if v == "same" then return "AS THE CLOSE-UPS (T, the close-ups page)" end
if v == "tv" then return "TV MIX (TV CLOSE MOSTLY, TIGHT, HIS FACE NOW AND THEN)" end
if v == "mixed" then return "MIXED (A FULL FIGURE NOW AND THEN, TV CLOSE OR TIGHT; NOW AND THEN A CLOSER LOOK)" end
return framing_labels[v] or v:upper()
end,
help = "how close the shots before a kick-off are: same (as the close-ups' framing) / standard / tight / " ..
"tv_close / face / mixed / tv (TV MIX)",
about = "how close the shots of the players before a kick-off are: AS THE CLOSE-UPS (their framing, T on the " ..
"close-ups page), STANDARD, TIGHT, TV CLOSE, his FACE, MIXED, or TV MIX (TV Close mostly, as the broadcasts)" }
SP2.def { id = "own_kickoff", key = "Y", name = "Your own kick-offs", nxt = { game = "players", players = "cuts", cuts = "mixed", mixed = "game" },
mixes = { "game", "players", "cuts" },
show = function(_, v)
if not SP2.aiw_on then return "not available in this game" end
return SP2.ok_names[v]
end,
help = "game (no close-ups before your kick-off: you see who you pass to) / players (the close-ups K picks, " ..
"then the gameplay camera before you kick off) / cuts (like the CPU's) / mixed (any of the three, picked for each kick-off)" }
SP2.def { id = "first_kickoff", key = "P", name = "The match's first kick-off",
nxt = { ours = "spidercam", spidercam = "mixed", mixed = "ours" },
show = function(_, v)
local note = SP2.bcc and "" or ": BroadCastCam isn't loaded, so close-ups are used"
if v == "spidercam" then return "SPIDERCAM (BroadCastCam's sweep instead of close-ups)" .. note end
if v == "mixed" then return "MIXED (close-ups or SpiderCam, one each match)" .. note end
return "PLAYER CLOSE-UPS (as K sets them)"
end,
help = "close-ups (the players, as K sets them, as at every kick-off) / spidercam (left to BroadCastCam's " ..
"SpiderCam sweep: none of our close-ups before it) / mixed (one or the other, rolled for each match). " ..
"The other kick-offs are always as K says. SpiderCam itself is switched on and off in BroadCastCam; " ..
"without BroadCastCam the close-ups are used" }
SP2.def { id = "keeper_cam", key = "L", name = "Keeper camera (keeper with the ball)", nxt = setpiece_next, show = SP2.chance_txt,
help = "a close-up of the keeper with the ball in open play: " .. SP2.CHANCE_HELP }
SP2.def { id = "keeper_angle", key = "A", name = "Keeper camera angle", nxt = SP2.keeper_angle_next,
mix = { "mix_keeper_main", "mix_keeper_halfway" },
show = function(_, v) return SP2.keeper_angles[v][2] end,
help = "main (as Sky: on him until he plays it) / halfway / farend / mixed (weights below) / " ..
"broadcast (as TNT: the high camera, back before he plays it)" }
SP2.def { id = "faces", key = "J", name = "Facial animations in gameplay", nxt = SP2.onoff2_next, any = true,
show = function(_, v)
if not SP2.face_addr then return "not available in this game" end
return v == "on" and "ON (the players' faces move in play)" or "OFF (as the game)"
end,
help = "on = the game's own facial animation in play, as in its cutscenes / off" }
SP2.def { id = "ai_wait", key = "L", name = "CPU set-piece wait", nxt = SP2.ai_wait_next, any = true,
show = function(_, v)
if not SP2.aiw_on then return "not available in this game" end
local w = SP2.ai_waits[v]
if v == "mixed" then return "MIXED (SHORT, TV or LONG, picked for each set piece)" end
if v == "game" then return w[1] end
local function r(k) return string.format("%g-%g s", w[2][k][1], w[2][k][2]) end
return w[1] .. " (extra: corners " .. r(4) .. ", free kicks " .. r(5) .. ", penalties " .. r(6) ..
", throw-ins " .. r(2) .. ", goal kicks " .. r(3) .. ", kick-offs " .. r(1) .. ")"
end,
help = "the CPU's extra wait before it takes a set piece: game / short / tv / long / mixed" }
SP2.def { id = "clean_cuts", key = "U", name = "Clean cuts (no camera swoops)", nxt = SP2.onoff2_next,
show = function(_, v)
if v == "off" then return "OFF (the game sweeps the camera from one shot to the next)" end
local cuts = cave_addr and read_u32(cave_addr + real.cf_cuts) or 0
local snaps = cave_addr and read_u32(cave_addr + real.cf_snaps) or 0
return string.format("ON (every change of camera is a straight cut, as on TV: %d cuts, %d jumps smoothed so far)", cuts, snaps)
end,
help = "on = every change of camera is a straight cut, as on TV, instead of the game sweeping the camera across from one shot to the next; one-frame jumps smoothed / off" }
SP2.back_cuts = { cut = "CUT STRAIGHT TO THE MATCH CAMERA (AS TV)", ease = "ZOOM SMOOTHLY BACK OUT TO THE MATCH CAMERA", mixed = "MIXED" }
SP2.back_cut_next = { cut = "ease", ease = "mixed", mixed = "cut" }
SP2.def { id = "back_cut", key = "B", name = "After a goal kick or free kick is taken", nxt = SP2.back_cut_next,
mix = { "mix_back_ease" },
show = function(bd, v)
return SP2.back_cuts[v] .. (v == "mixed" and string.format(" (%d%% zooming back out)", bd.mix_back_ease) or "")
end,
help = "when a goal kick or free kick is taken on the match camera after our shots: cut (straight to it, as " ..
"TV) / ease (the camera zooms and pans back out into it over 3 s) / mixed. After a corner or free kick is " ..
"delivered the camera still follows the ball into play smoothly" }
SP2.def { id = "recorder", key = "Y", name = "Recorder", nxt = SP2.rec_next, any = true, dev = true,
show = function(_, v)
if not SP2.tk_ok then return "not available in this game" end
if v ~= "on" then return "OFF" end
local R = SP2.rec
if R and R.failed then return "ON (the recorder log can't be opened)" end
if R and R.bytes > 20000000 then return "ON (20 MB written: full for this session)" end
return string.format("ON (%d KB written to the recorder log)", math.floor((R and R.bytes or 0) / 1024))
end,
help = "on = the game's cutscene and replay cameras are written to \"" .. m.file .. " - recorder.log\" " ..
"(nothing changes on screen) / off" }
SP2.def { id = "replay_level", key = "H", name = "Replays and scenes", nxt = { level = "game", game = "mixed", mixed = "level" },
any = true, mixes = { "level", "game" }, dev = true,
show = function(_, v)
if not SP2.tk_ok then return "not available in this game" end
if v == "mixed" then return "MIXED (LEVEL OR TILTED, EACH STOPPAGE)" end
return v == "game" and "TILTED AS THE GAME HAS THEM (play kept level)" or "LEVEL (as on TV)"
end,
help = "level = the game's tilted replay angles straightened, as no broadcast tilts its picture / game = as the " ..
"game tilts them / mixed (either, picked at each stoppage); the gameplay cameras are always kept level and cleared of the " ..
"replay's settings (the grey strip)" }
SP2.def { id = "replays", key = "R", name = "Replays", nxt = { tv = "game", game = "mixed", mixed = "tv" },
mix = { "mix_replay_tv" },
show = function(bd, v)
if not SP2.tk_ok then return "not available in this game" end
if v == "game" then return "THE GAME'S OWN CAMERAS" end
local t = "TV CAMERAS (the build-up wide and high or at pitch level, then the slow motion from high: behind a goal, from either end, or the high tight camera)"
return v == "mixed" and string.format("MIXED (%d%% TV cameras, picked at every goal or shot)", bd.mix_replay_tv) or t
end,
help = "tv (the replay of a goal or shot re-shot from a broadcast's replay cameras, as the Premier League, Sky and " ..
"TNT cut them: the build-up wide and high - level with the 18-yard line, behind the goal, the gantry, behind the ball " ..
"or the low iso - then the slow motion from high: behind a goal (either end), the high tight camera following " ..
"him, now and then the 18-yard line or the far corner) / game (the game's own) / mixed (the weight below: the share re-shot)" }
SP2.def { id = "replay_low", key = "L", name = "Low replay cameras", nxt = { on = "fewer", fewer = "off", off = "on" },
show = function(_, v)
if not SP2.tk_ok then return "not available in this game" end
return ({ on = "ON (the first run at pitch level as the broadcasts use them; a goal's slow motion also from the goal cameras)",
fewer = "FEWER (half as often; the rest from high)", off = "OFF (every run from a high camera)" })[v] or "ON"
end,
when = function(bd) return bd.replays ~= "game" end, when_txt = "used with TV CAMERAS (R)",
help = "the replay cameras at pitch level (the side of the pitch, the far side behind the boards, the corner flag, " ..
"behind the ball, the reaction close-ups) in a replay's first run, and the three locked-off goal cameras (low " ..
"beside the goal; low behind the net; inside the goal) in a goal's or shot's slow motion - the rest " ..
"of the slow motion from high: on (as the broadcasts use them; a low camera the play gets away from cuts once " ..
"to a high one for the rest of its run) / fewer (half as often, the rest from high) / off (every run from a high camera)" }
SP2.def { id = "replay_goal_hold", key = "G", name = "Goal cameras in the slow motion",
nxt = { tv = "hold", hold = "mixed", mixed = "tv" }, mixes = { "tv", "hold" },
show = function(_, v)
if not SP2.tk_ok then return "not available in this game" end
if v == "mixed" then return "MIXED (AS TV OR HOLD, PICKED EACH REPLAY)" end
return v == "hold" and "HOLD (once on, to the end of the slow motion)" or
"AS TV (a cut to a high camera once the play leaves its picture - the ball in the net is in it: held)"
end,
when = function(bd) return bd.replays ~= "game" and bd.replay_low ~= "off" end,
when_txt = "used with TV CAMERAS (R) and Low replay cameras ON or FEWER (L)",
help = "the cameras inside, beside and behind the goal in a goal's slow motion, once on air: tv (as TV cuts them - " ..
"a cut to a high camera once the play leaves their picture; while the ball is in the net they stay on it) / hold " ..
"(on them to the end of the slow motion, whatever the play does) / mixed (either, picked each replay)" }
SP2.RP_RX_NAMES = { zoom = "ZOOM (WIDER, THEN IN ON HIM - THE HIGH TIGHT CAMERA)", cut = "CLOSE-UP (STRAIGHT ON HIM - IN THE SLOW MOTION THE GAME'S OWN CLOSE-UP)",
game = "THE GAME'S OWN CLOSE-UP", mixed = "MIXED (ZOOM, CLOSE-UP OR THE GAME'S, PICKED EACH REPLAY)",
tv = "TV MIX (THE CLOSE-UP MOSTLY, NOW AND THEN THE ZOOM - PICKED EACH REPLAY)" }
SP2.RP_RX_TV = { { "cut", 70 }, { "zoom", 30 } }
SP2.RP_RX_LMIN = 0.012
SP2.RP_RX_HIGH_MIN = 3.5
SP2.RP_RX_WIDE = { 8.0, 0.05 }
function SP2.rp_rx_pick()
local v = broadcast_defaults.replay_reaction
if v == "mixed" then return ({ "zoom", "cut", "game" })[math.random(1, 3)] end
if v == "tv" then
local r = math.random(1, 100)
for _, e in ipairs(SP2.RP_RX_TV) do r = r - e[2]; if r <= 0 then return e[1] end end
return "cut"
end
if v == "zoom" or v == "cut" or v == "game" then return v end
return "cut"
end
function SP2.rp_rx_framing()
local v = broadcast_defaults.reaction_framing
if v == "tv" then return SP2.tv_pick("face") end
if v == "mixed" then return ({ "standard", "tight", "tv_close", "face" })[math.random(1, 4)] end
return v
end
SP2.def { id = "replay_reaction", key = "A", name = "The reaction in the replays",
nxt = { tv = "cut", cut = "zoom", zoom = "game", game = "mixed", mixed = "tv" },
show = function(_, v)
if not SP2.tk_ok then return "not available in this game" end
return SP2.RP_RX_NAMES[v] or SP2.RP_RX_NAMES.tv
end,
when = function(bd) return bd.replays ~= "game" end, when_txt = "used with TV CAMERAS (R)",
help = "the replay's close-up of the players' reaction (after a miss, a save, a free kick): tv (TV MIX: straight on " ..
"him mostly, now and then the zoom) / cut (straight to a close-up of him: in the slow motion the game's own " ..
"close-up, in the first run ours low by the pitch at the reaction framing) / zoom (the " ..
"high tight camera, wider, then in on him) / game (the game's own close-up) / mixed (any of the three, picked " ..
"each replay); a goal's slow motion as before (the goal itself, not a reaction)" }
SP2.def { id = "reaction_framing", key = "C", name = "Reaction framing",
nxt = { tv = "standard", standard = "tight", tight = "tv_close", tv_close = "face", face = "mixed", mixed = "tv" },
show = function(_, v)
if not SP2.tk_ok then return "not available in this game" end
if v == "tv" then return "TV MIX (TV CLOSE, TIGHT, HIS FACE NOW AND THEN - PICKED EACH REPLAY)" end
if v == "mixed" then return "MIXED (ALL FOUR, PICKED EACH REPLAY)" end
return ({ standard = "STANDARD (FULL FIGURE)", tight = "TIGHT (WAIST UP)", tv_close = "TV CLOSE (HEAD AND CHEST)",
face = "FACE" })[v] or "TV MIX"
end,
when = function(bd) return bd.replays ~= "game" and bd.replay_reaction ~= "zoom" and bd.replay_reaction ~= "game" end,
when_txt = "used with TV CAMERAS (R) and the reaction's CLOSE-UP, MIXED or TV MIX (A)",
help = "how close our reaction close-up is (in the first run, low by the pitch; the slow motion's is the game's " ..
"own): tv (TV MIX: TV Close, Tight, his face now and then) / standard (full " ..
"figure) / tight (waist up) / tv_close (head and chest) / face / mixed (all four, picked each replay); from the " ..
"high camera in the slow motion full figure at the closest, and wider once the play moves on" }
SP2.rp_style_names = { broadcast = "BROADCAST (ALL THEIR CAMERAS)", tnt = "TNT (THE 18-YARD CAMERA, BEHIND THE GOAL, THE LOW ISO)",
sky = "SKY (THE MAIN CAMERAS FIRST, THEN THE TIGHTER ANGLES)", uefa = "UEFA (THE MAIN CAMERA, THEN THE HIGH TIGHT AND REVERSE ANGLES)",
mixed = "MIXED (TNT, SKY OR UEFA, PICKED EACH REPLAY)" }
SP2.def { id = "replay_style", key = "T", name = "Replay style", nxt = { broadcast = "tnt", tnt = "sky", sky = "uefa", uefa = "mixed", mixed = "broadcast" },
mixes = { "tnt", "sky", "uefa" },
show = function(_, v) return SP2.rp_style_names[v] end,
when = function(bd) return bd.replays ~= "game" end, when_txt = "used with TV CAMERAS (R)",
help = "which broadcaster's replay cameras: broadcast (all of them) / tnt / sky / uefa / mixed",
about = "whose replay cameras re-shoot the game's replays: TNT (a goal from the 18-yard camera or behind the goal, " ..
"a shot opening on the low iso; the slow motion from behind the goal or the high tight camera; a foul from the low iso), SKY (the " ..
"main cameras first - the 18-yard one, the gantry, the high tight one for a shot - then closer; a foul from the high " ..
"tight camera and the reverse iso), UEFA (the main camera, then the high tight camera and the reverse angles), " ..
"BROADCAST (all of them); MIXED picks each replay" }
SP2.SCENE_FRAMING = { tv = "TV MIX (TV CLOSE AND TIGHT, NOW AND THEN STANDARD: A SHOT EACH)",
standard = "STANDARD (FULL FIGURE)", tight = "TIGHT (WAIST UP)", tv_close = "TV CLOSE (HEAD AND CHEST)",
face = "HIS FACE", mixed = "MIXED (ALL FOUR, A SHOT EACH)" }
SP2.scene_framing_next = { tv = "standard", standard = "tight", tight = "tv_close", tv_close = "face", face = "mixed",
mixed = "tv" }
SP2.def { id = "scene_framing", key = "F", name = "Scene framing", nxt = SP2.scene_framing_next,
show = function(_, v)
if not SP2.tk_ok then return "not available in this game" end
return SP2.SCENE_FRAMING[v] or SP2.SCENE_FRAMING.tv
end,
help = "how close the TV cameras' shots in the game's own scenes may go on what the game shows (its own picture's " ..
"size, never tighter than this): tv (TV MIX: TV Close and Tight, now and then Standard, a shot each) / standard " ..
"(full figure) / tight (waist up) / tv_close (head and chest) / face / mixed (all four, a shot each)" }
SP2.def { id = "celebration_scene", key = "E", name = "The game's own scenes",
nxt = { every = "celebrations", celebrations = "game", game = "every" },
old = { tv = "every" },
show = function(_, v)
if not SP2.tk_ok then return "not available in this game" end
return SP2.CSN_MODES[v] or SP2.CSN_MODES.every
end,
help = "every (the game's own scenes in a match re-shot from a broadcast's cameras - goal celebrations, fouls and " ..
"cards, a penalty given, the end of a half: the high tight camera, low at the side of the pitch, low behind the " ..
"goal) / celebrations (goal celebrations only) / game (the game's own cameras)",
about = "TV CAMERAS re-shoot the game's own scenes in a match - the goal celebration that plays until you press a " ..
"button, a foul or card, a penalty given, the end of a half - from where a broadcast's cameras stand: the high " ..
"tight camera on the main side, low at the side of the pitch behind the boards, low behind the goal, never from " ..
"on the pitch. A scene carries straight on from our close-up on air (the same picture, no cut) and cuts to the " ..
"next camera when the game's own scene cuts; its shots of the crowd or the bench stay its own, and so do its " ..
"shots from where a TV camera stands (off the pitch - the cameraman a player runs to - or high up; at a goal, " ..
"its shots of players by the boards too; at the end of a half only its wide shots). CELEBRATIONS ONLY keeps it to goals; THE GAME'S OWN leaves every " ..
"scene as it is" }
SP2.RP_NAMES = { "high behind the ball", "high behind the goal", "low at the side of the pitch", "on the goal line by the post",
"high on the main side at the 18-yard line", "on the very high gantry", "the high tight camera following him",
"low on the far side, behind the boards",
"low behind the goal, through the net", "high behind the goal, the goal in the picture",
"low behind the ball", "low at the corner flag, along the goal line", "high from the far corner",
"the main camera from wide, panning with the play", "low at the side of the pitch, close on the players (their reaction)",
"high behind the other goal, looking down the pitch",
"low beside the goal, on the goal line (locked off)", "low behind the goal, through the net (locked off)",
"low inside the goal, in its back corner (locked off)", "low behind the shooter, facing the goal (locked off)" }
SP2.RP_PICKS = {
goal0 = { { 6, 22 }, { 5, 14 }, { 2, 12 }, { 14, 10 }, { 1, 8 }, { 3, 8 }, { 9, 7 }, { 12, 6 }, { 13, 6 }, { 7, 7 } },
fk0 = { { 1, 35 }, { 11, 20 }, { 5, 15 }, { 2, 15 }, { 14, 8 }, { 6, 7 } },
goal1 = { { 3, 16 }, { 2, 14 }, { 8, 12 }, { 4, 11 }, { 7, 11 }, { 5, 10 }, { 13, 10 }, { 6, 8 }, { 1, 8 } },
shot0 = { { 3, 22 }, { 5, 18 }, { 2, 14 }, { 14, 10 }, { 1, 8 }, { 12, 8 }, { 13, 8 }, { 7, 7 }, { 4, 5 } },
shot1 = { { 2, 16 }, { 4, 14 }, { 3, 14 }, { 8, 12 }, { 7, 12 }, { 5, 12 }, { 13, 10 }, { 6, 10 } },
foul0 = { { 3, 28 }, { 7, 20 }, { 5, 16 }, { 8, 14 }, { 14, 12 }, { 13, 10 } },
foul1 = { { 8, 22 }, { 3, 18 }, { 5, 18 }, { 6, 16 }, { 7, 14 }, { 13, 12 } } }
SP2.RP_STYLES = {
tnt = { goal0 = { { 3, 22 }, { 2, 18 }, { 5, 11 }, { 6, 10 }, { 9, 10 }, { 12, 8 }, { 1, 8 }, { 14, 7 }, { 13, 6 } },
fk0 = { { 1, 35 }, { 11, 25 }, { 2, 20 }, { 3, 10 }, { 5, 10 } },
goal1 = { { 4, 20 }, { 3, 16 }, { 2, 14 }, { 8, 12 }, { 7, 12 }, { 5, 10 }, { 13, 8 }, { 6, 8 } },
shot0 = { { 3, 35 }, { 2, 20 }, { 5, 15 }, { 12, 10 }, { 4, 8 }, { 13, 6 }, { 14, 6 } },
shot1 = { { 4, 20 }, { 2, 18 }, { 3, 16 }, { 8, 14 }, { 7, 12 }, { 5, 12 }, { 13, 8 } },
foul0 = { { 3, 55 }, { 7, 15 }, { 8, 15 }, { 5, 10 }, { 14, 5 } },
foul1 = { { 8, 30 }, { 3, 25 }, { 5, 20 }, { 7, 15 }, { 6, 10 } } },
sky = { goal0 = { { 6, 22 }, { 7, 16 }, { 5, 14 }, { 14, 14 }, { 1, 9 }, { 2, 7 }, { 13, 6 }, { 9, 7 }, { 12, 5 } },
fk0 = { { 1, 40 }, { 14, 15 }, { 5, 15 }, { 11, 15 }, { 6, 8 }, { 2, 7 } },
goal1 = { { 3, 20 }, { 4, 16 }, { 8, 16 }, { 2, 12 }, { 7, 10 }, { 5, 10 }, { 13, 8 }, { 6, 8 } },
shot0 = { { 14, 20 }, { 5, 20 }, { 7, 18 }, { 3, 15 }, { 12, 10 }, { 6, 9 }, { 13, 8 } },
shot1 = { { 3, 20 }, { 8, 18 }, { 4, 14 }, { 2, 14 }, { 7, 12 }, { 5, 12 }, { 13, 10 } },
foul0 = { { 7, 35 }, { 8, 25 }, { 3, 20 }, { 14, 10 }, { 5, 10 } },
foul1 = { { 8, 30 }, { 6, 20 }, { 5, 20 }, { 3, 15 }, { 7, 15 } } },
uefa = { goal0 = { { 14, 22 }, { 6, 20 }, { 5, 15 }, { 1, 11 }, { 2, 10 }, { 13, 7 }, { 9, 6 }, { 12, 4 }, { 7, 5 } },
fk0 = { { 1, 40 }, { 14, 20 }, { 11, 15 }, { 5, 15 }, { 6, 10 } },
goal1 = { { 7, 20 }, { 8, 18 }, { 2, 14 }, { 3, 12 }, { 13, 10 }, { 6, 10 }, { 4, 8 }, { 5, 8 } },
shot0 = { { 14, 20 }, { 5, 20 }, { 3, 18 }, { 8, 14 }, { 12, 10 }, { 6, 10 }, { 13, 8 } },
shot1 = { { 7, 20 }, { 8, 18 }, { 2, 16 }, { 3, 14 }, { 6, 12 }, { 5, 10 }, { 13, 10 } },
foul0 = { { 3, 30 }, { 8, 25 }, { 7, 20 }, { 14, 15 }, { 5, 10 } },
foul1 = { { 8, 25 }, { 6, 25 }, { 7, 20 }, { 5, 15 }, { 3, 15 } } } }
SP2.RP_STYLES.broadcast = SP2.RP_PICKS
SP2.RP_AIM_Y = 1.1
SP2.RP_FOLLOW = { { k = 0.25, kv = 0.08, kv60 = 4.8, g = 1.6, w = 0.6, a = 0.6, zr = 0.5 / 60, gr = 4.0, wt = 0.35, at = 0.8 },
{ k = 0.15, kv = 0.06, kv60 = 3.6, g = 1.2, w = 0.3, a = 0.35, zr = 0.3 / 60, gr = 3.0, wt = 0.25, at = 0.5 } }
SP2.RP_NEAR_M = 40.0
SP2.RP_HOLD_N = 27
SP2.RP_ESCAPE = 0.3
SP2.RP_LEAVE_M = 48.0
SP2.RP_GRAZE_IN = 1.43
SP2.RP_GRAZE_OUT = 2.14
SP2.RP_BACK_N = 20
SP2.RP_WIDEN = 1.2
SP2.RP_PAN_W = 0.5
SP2.RP_PLACED = {
[9] = { 55.2, 1.15, 0.12, -2.4, 2.4, 0.10, 6.0, 0.06, 0.5, 0.3, 0 },
[10] = { 59.0, 19.0, 0.25, -6.0, 6.0, 0.08, 24.0, 0.05, 0.6, 3.0, 0 },
[11] = { 0, 1.7, 0, 0, 0, 0.08, 9.0, 0.05, 0.32, 0.5, 0 },
[12] = { 53.8, 1.4, 1e6, -30.0, 30.0, 0.10, 8.0, 0.05, 0.32, 0.5, 0, 4e4 },
[13] = { 42.0, 15.0, -1e6, -37.5, 37.5, 0.08, 16.0, 0.05, 0.6, 6.0, 0, -4e4 },
[14] = { 0, 17.0, 0, 48.0, 48.0, 0.06, 20.0, 0.03, 0.6, 10.0, 0 },
}
SP2.RP_EXTRA = { goal0 = { { 16, 12 } }, fk0 = { { 16, 8 } }, shot0 = { { 16, 8 } }, foul0 = {},
goal1 = { { 16, 6 }, { 19, 12 }, { 17, 4 }, { 18, 5 }, { 20, 9 } }, shot1 = { { 16, 5 }, { 19, 3 }, { 17, 2 }, { 18, 1 }, { 20, 1 } }, foul1 = {} }
SP2.RP_FAMILY = { [10] = 2, [14] = 6, [16] = 2, [20] = 11 }
SP2.RP_GROUP = { [1] = "hw", [5] = "hw", [6] = "hw", [13] = "hw", [14] = "hw", [2] = "hg", [10] = "hg", [16] = "hg",
[7] = "ht", [3] = "ls", [8] = "ls", [11] = "ls", [15] = "ls", [4] = "lg", [9] = "lg", [12] = "lg", [17] = "lg", [18] = "lg", [19] = "lg", [20] = "lb" }
SP2.RP_FALLBACK = { 5, 7, 2, 1 }
SP2.RP_CORNER_NOT = { near = { { [1] = true, [3] = true, [5] = true, [6] = true, [7] = true, [11] = true, [12] = true }, { [5] = true, [6] = true } },
far = { { [1] = true, [7] = true, [8] = true, [11] = true, [12] = true }, {} } }
SP2.RP_SIDE = { [3] = "main", [5] = "main", [6] = "main", [7] = "main", [14] = "main", [15] = "main",
[2] = "goal", [4] = "goal", [9] = "goal", [10] = "goal", [12] = "goal", [17] = "goal", [18] = "goal", [19] = "goal",
[1] = "behind", [11] = "behind", [16] = "behind", [20] = "behind", [8] = "far", [13] = "far" }
SP2.RP_THIRD = { 5, 1, 6, 2 }
SP2.RP_BEHIND = { x = 59.0, y = 9.5, near = 3.0 }
SP2.RP_KEEP_OUT = 1.2
SP2.RP_PEN = { pk0 = { { 1, 40 }, { 5, 30 }, { 2, 30 } }, pk1 = { { 4, 30 }, { 9, 30 }, { 11, 20 }, { 3, 20 } },
pk1_high = { { 7, 40 }, { 2, 35 }, { 6, 25 } } }
function SP2.rp_extra_add()
for _, P in ipairs({ SP2.RP_PICKS, SP2.RP_STYLES.tnt, SP2.RP_STYLES.sky, SP2.RP_STYLES.uefa }) do
for _, key in ipairs({ "goal0", "fk0", "shot0", "foul0", "goal1", "shot1", "foul1" }) do
local t, extra, e_sum = P[key], SP2.RP_EXTRA[key], 0
for _, e in ipairs(extra) do e_sum = e_sum + e[2] end
local sum, t_sum = 0, 0
for _, e in ipairs(t) do t_sum = t_sum + e[2] end
for _, e in ipairs(t) do e[2] = math.floor(e[2] * (100 - e_sum) / t_sum + 0.5); sum = sum + e[2] end
t[1][2] = t[1][2] + (100 - e_sum - sum)
for _, e in ipairs(extra) do t[#t + 1] = { e[1], e[2] } end
end
end
end
SP2.rp_extra_add()
function SP2.rp_place(base, pass, cam, f, g)
local P = SP2.RP_PLACED[cam]
if not P then return end
local v = {}
for i = 1, 11 do v[i] = P[i] end
if cam == 11 then
g = g or 1
local sx, sz = f and f.x or g * 30.0, f and f.z or 0
local dx, dz = sx - g * 52.5, sz
local d = math.sqrt(dx * dx + dz * dz)
if d < 1 then dx, dz, d = -g, 0, 1 end
local ex = math.max(-51.0, math.min(51.0, sx + dx / d * 16.0))
local ez = math.max(-33.0, math.min(33.0, sz + dz / d * 16.0))
v[1], v[11], v[3], v[4], v[5] = 0, ex, 0, ez, ez
end
local o = base + real.rp_pp + pass * 0x30
for i = 1, 11 do memory.write(o + (i - 1) * 4, memory.pack("f", v[i])) end
memory.write(o + 44, memory.pack("f", cam == 11 and 0 or (P[12] or 0)))
end
SP2.RP_DROP = { [4] = true, [9] = true }
SP2.RP_LOW = { [3] = true, [4] = true, [8] = true, [9] = true, [11] = true, [12] = true, [15] = true, [17] = true, [18] = true, [19] = true, [20] = true }
SP2.RP_GOALCAM = {
[17] = { ex = 53.3, ey = 0.6, ez = -7.5, ax = 48.5, ay = 1.0, az = 0.5, h = 6.0, lmin = 0.5, lmax = 0.8, near = 0.3 },
[18] = { ex = 55.3, ey = 0.5, ez = -0.8, ax = 42.0, ay = 1.0, az = 0.6, h = 7.0, lmin = 0.4, lmax = 0.65, near = 0.3 },
[19] = { ex = 54.3, ey = 0.2, ez = -3.2, ax = 44.0, ay = 2.2, az = 1.5, h = 10.0, lmin = 1.0, lmax = 1.0, near = 0.2 },
[20] = { dyn = true, pan = true, x = 3.0, ey = 1.0, zk = 0.3, zmax = 8.0, ay = 1.1, h = 7.0, lmin = 0.06, lmax = 0.3,
near = 1.0, zone = 30.0 },
}
SP2.RP_GOALCAM_IDS = { 17, 18, 19, 20 }
SP2.RP_GOALCAM_MAX = 20
SP2.RP_GOALCAM_LOCKED_MAX = 19
SP2.RP_GOAL_CUT_M = 28.0
SP2.RP_GOAL_CUT_IN, SP2.RP_GOAL_CUT_KF, SP2.RP_GOAL_WAIT_N = 1.0, 0.9, 32
SP2.RP_GOAL_CUT_MIN = 6.0
function SP2.rp_goal_lens(c)
local P = SP2.RP_GOALCAM[c]
if P.dyn then return P.lmin end
local dx, dy, dz = P.ax - P.ex, P.ay - P.ey, P.az - P.ez
return math.max(P.lmin, math.min(P.lmax, P.h / math.max(0.5, math.sqrt(dx * dx + dy * dy + dz * dz))))
end
function SP2.rp_goal_k(c) return 0.9 * 16 / 9 * math.tan(SP2.rp_goal_lens(c) / 2) end
function SP2.rp_goal_place(spot, g)
local P = SP2.RP_GOALCAM[20]
local sz = 0
if spot and spot.x and spot.z and spot.x == spot.x and spot.z == spot.z and spot.x * g >= 12.5 and spot.x * g <= 50.5
and math.abs(spot.z) <= 30 then sz = spot.z end
return { ex = -g * P.x, ez = math.max(-P.zmax, math.min(P.zmax, sz * P.zk)), ax = g * 52.5, az = 0.0 }
end
function SP2.rp_pick(t, alt, high_only, goalcam)
local low = broadcast_defaults.replay_low or "on"
local keep_low = not high_only and (low == "on" or (low == "fewer" and math.random(1, 100) <= 50))
local keep_goal = keep_low or (goalcam and (low == "on" or (low == "fewer" and math.random(1, 100) <= 50)))
local ok, total = {}, 0
for _, e in ipairs(t) do
if not SP2.RP_DROP[e[1]] and (keep_low or not SP2.RP_LOW[e[1]] or (keep_goal and SP2.RP_GOALCAM[e[1]])) then
ok[#ok + 1] = e; total = total + e[2]
end
end
if #ok == 0 then
ok, total = alt or { { 5, 100 } }, 0
for _, e in ipairs(ok) do total = total + e[2] end
end
local r, sum = math.random(1, total), 0
local c = ok[#ok][1]
for _, e in ipairs(ok) do sum = sum + e[2]; if r <= sum then c = e[1]; break end end
if SP2.night and (c == 6 or c == 13) then c = 5 end
return c
end
function SP2.rp_arm(base, ev, g, shot)
local bd = broadcast_defaults
SP2.rp_stats(base, true)
local function w(off, fmt, v) memory.write(base + off, memory.pack(fmt, v)) end
local v = bd.replays
local tv = v == "tv" or (v == "mixed" and math.random(1, 100) <= (bd.mix_replay_tv or 75))
if not (SP2.tk_ok and tv and (ev == 1 or ev == 2 or ev == 4)) then w(real.rp_on, "u32", 0); w(real.rp_rx, "u32", 0); w(real.rp_rxh, "f", 0); return end
w(real.rp_rx, "u32", 1)
local rx = SP2.rp_rx_pick()
if rx == "game" then w(real.rp_rx, "u32", 0) end
local rxh = (rx == "cut" and ev ~= 1) and (SP2.SCENE_H[SP2.rp_rx_framing()] or SP2.SCENE_H.tight) or 0
w(real.rp_rxh, "f", rxh)
w(real.rp_rxl, "f", SP2.RP_RX_LMIN)
w(real.rp_rxhh, "f", math.max(rxh, SP2.RP_RX_HIGH_MIN))
w(real.rp_rxg, "u32", rx == "cut" and 1 or 0)
w(real.rp_rxw, "f", SP2.RP_RX_WIDE[1]); w(real.rp_rxwl, "f", SP2.RP_RX_WIDE[2])
SP2.rp_rx_last = rx
local f = SP2.rp_spot
local fk = ev ~= 4 and f and now_ms() - f.t <= 6000
local style = SP2.roll("replay_style")
local P = SP2.RP_STYLES[style] or SP2.RP_PICKS
local pen = fk and f.k == 7
if pen then P = SP2.RP_PEN end
local t0 = pen and P.pk0 or (ev == 1 and (fk and P.fk0 or P.goal0) or (ev == 4 and P.foul0) or P.shot0)
local a0 = SP2.rp_pick(t0)
local corner = not fk and ev ~= 4 and SP2.rp_corner and now_ms() - SP2.rp_corner <= 10000
local cnot = corner and SP2.RP_CORNER_NOT[(SP2.rp_corner_z or 0) >= 0 and "near" or "far"]
local function by_flag(c, run) return cnot and cnot[run][c] end
for _ = 1, 32 do
if a0 ~= 7 and not by_flag(a0, 1) then break end
a0 = SP2.rp_pick(t0)
end
local t1 = pen and P.pk1 or (ev == 1 and P.goal1 or (ev == 4 and P.foul1) or P.shot1)
local alt1 = pen and P.pk1_high or nil
local a1 = SP2.rp_pick(t1, alt1, true, not pen)
local function fam(c) return SP2.RP_FAMILY[c] or c end
local function grp(c) return SP2.RP_GROUP[c] or c end
local function look(c)
if c == 16 then return "hf" end
local g_ = grp(c); return g_ == "hg" and "hw" or g_
end
local lk = pen and grp or look
local function side(c) return SP2.RP_SIDE[c] or c end
local gplace = SP2.rp_goal_place(fk and f or shot, g)
local function lk1(c) if c == 2 and not pen then return "hgt" end return lk(c) end
for i = 1, 48 do
if fam(a1) ~= fam(a0) and (side(a1) ~= side(a0) or i > 44) and (lk1(a1) ~= lk(a0) or i > 32)
and (not by_flag(a1, 2) or i > 44) and (a1 ~= 20 or gplace) then break end
a1 = SP2.rp_pick(t1, alt1, true, not pen)
end
if a1 == 20 and not gplace then a1 = 19 end
local tz = read_float(base + real.t_bz)
if tz and tz == tz and math.abs(tz) >= 6 then
local want, other = tz > 0 and 3 or 8, tz > 0 and 8 or 3
if a0 == other and a1 ~= want and not by_flag(want, 1) then a0 = want end
if a1 == other and a0 ~= want then a1 = want end
end
local far = a0 == 16 or a1 == 16
local n0, n1 = a0 == 16 and 2 or a0, a1 == 16 and 2 or a1
w(real.rp_cx, "f", far and -57.0 or SP2.RP_BEHIND.x)
w(real.rp_cn, "f", far and 10.0 or SP2.RP_BEHIND.near)
w(real.rp_cy, "f", far and 13.0 or SP2.RP_BEHIND.y)
SP2.rp_place(base, 0, n0, fk and f, g); SP2.rp_place(base, 1, n1, fk and f, g)
w(real.rp_a0, "u32", n0); w(real.rp_a1, "u32", n1); w(real.rp_gx, "f", g)
w(real.rp_gw, "u32", 0); w(real.rp_gwp, "u32", 0)
w(real.rp_ghold, "u32", SP2.roll("replay_goal_hold") == "hold" and 1 or 0)
if gplace then
w(real.rp_sex, "f", gplace.ex); w(real.rp_sez, "f", gplace.ez); w(real.rp_sax, "f", gplace.ax); w(real.rp_saz, "f", gplace.az)
end
local fb = 5
for _, c in ipairs(SP2.RP_FALLBACK) do
if look(c) ~= look(a0) and look(c) ~= look(a1) and fam(c) ~= fam(a0) and fam(c) ~= fam(a1) then fb = c; break end
end
w(real.rp_fb, "u32", fb); SP2.rp_fb_seen = read_u32(base + real.rp_fbn)
local a2 = 0
for pass = 1, 2 do
for _, c in ipairs(SP2.RP_THIRD) do
if a2 == 0 and grp(c) ~= grp(a0) and grp(c) ~= grp(a1) and fam(c) ~= fam(a0) and fam(c) ~= fam(a1) and c ~= fb
and (pass == 2 or grp(c) ~= grp(fb)) then a2 = c end
end
end
if a2 == 0 then a2 = fb end
if SP2.night and (a2 == 6 or a2 == 13) then a2 = 5 end
w(real.rp_a2, "u32", a2)
w(real.rp_rxc, "u32", bd.replay_low == "off" and 7 or 15)
w(real.rp_rxf, "u32", (a0 == 7 or n1 == 7 or a2 == 7) and fb or 7)
w(real.rp_rx2, "u32", 7)
w(real.rp_fk, "u32", fk and 1 or 0)
w(real.rp_dfix, "u32", ev == 4 and 0 or 1); w(real.rp_dx, "f", g * 34.0); w(real.rp_dh, "f", ev == 4 and 4.5 or 6.5)
local tight = math.random(1, 100) <= 45 or far or n1 == 2
w(real.rp_ch, "f", (n1 == 2 and not far) and 14.0 or (tight and 11.0 or 18.0))
if fk then w(real.rp_sx, "f", f.x); w(real.rp_sz, "f", f.z) end
w(real.rp_t, "u32", read_u32(base + real.tk_frames) or 0)
w(real.rp_on, "u32", 1)
if sider_ctx then
write_diagnostic(sider_ctx, string.format("replay cameras for this %s%s (%s): first run %s, the slow motion %s%s%s; a third run %s%s",
({ "goal", "shot", "", "foul" })[ev] or "shot", corner and " after a corner" or "", style:upper(), SP2.RP_NAMES[a0], SP2.RP_NAMES[a1],
fk and " (from the set piece's spot)" or "", tight and "; behind the goal: tighter" or "", SP2.RP_NAMES[a2],
bd.replay_low ~= "on" and string.format(" (low cameras %s)", bd.replay_low) or ""))
end
end
function SP2.rp_stats(base, force)
local raw = safe_read(base + real.rp_st, 48)
if not raw or raw == string.rep("\0", 48) then return end
local frames, gap = read_u32(base + real.tk_frames), read_u32(base + real.rp_gap)
if not force and frames and gap and (frames - gap) % 4294967296 <= 150 then return end
local jr = safe_read(base + real.rp_jmp, 12)
local parts = {}
for r = 0, 2 do
local n, ms, small, big = memory.unpack("u32", raw:sub(r * 16 + 1, r * 16 + 4)),
memory.unpack("f", raw:sub(r * 16 + 5, r * 16 + 8)), memory.unpack("u32", raw:sub(r * 16 + 9, r * 16 + 12)),
memory.unpack("u32", raw:sub(r * 16 + 13, r * 16 + 16))
local jumps = jr and memory.unpack("u32", jr:sub(r * 4 + 1, r * 4 + 4)) or 0
if n and n > 0 then
ms = ms or 0
parts[#parts + 1] = string.format("run %d%s %d updates in %.1f s (%.0f a second; %d under 2 ms after the last, " ..
"%d over 25 ms; the game's subject jumped %d time%s)", r + 1, r == 2 and "+" or "", n, ms / 1000,
ms > 0 and n * 1000 / ms or 0, small or 0, big or 0, jumps or 0, jumps == 1 and "" or "s")
end
end
memory.write(base + real.rp_st, string.rep("\0", 48))
memory.write(base + real.rp_jmp, string.rep("\0", 12))
if #parts > 0 and sider_ctx then write_diagnostic(sider_ctx, "replay timing: " .. table.concat(parts, "; ")) end
end
SP2.RP_PUSH_FROM, SP2.RP_PUSH_TO, SP2.RP_PUSH_AFTER, SP2.RP_PUSH_MS = 13.0, 0.65, 800, 4000
function SP2.rp_push(base, tick)
local ang, n = read_u32(base + real.rp_ang) or 0, read_u32(base + real.rp_n) or 0
if read_u32(base + real.rp_on) ~= 1 or ang == 0 then SP2.rp_pu = nil; return end
if SP2.RP_GOALCAM[ang] then SP2.rp_pu = nil; return end
if read_u32(base + real.rp_pend) == 1 then return end
local P = SP2.rp_pu
if not P or P.n ~= n or P.ang ~= ang then P = { n = n, ang = ang, t0 = tick }; SP2.rp_pu = P; return end
if not P.h0 then P.h0 = read_float(base + real.rp_h) or 0 end
if not (P.h0 > SP2.RP_PUSH_FROM and P.h0 < 100) then return end
local t = math.max(0, math.min(1, (tick - P.t0 - SP2.RP_PUSH_AFTER) / SP2.RP_PUSH_MS))
local h = P.h0 * (1 - (1 - SP2.RP_PUSH_TO) * t * t * (3 - 2 * t))
if math.abs(h - (read_float(base + real.rp_h) or 0)) > 0.005 then memory.write(base + real.rp_h, memory.pack("f", h)) end
end
function SP2.rp_poll(base, tick)
SP2.rp_stats(base)
if tick then SP2.rp_push(base, tick) end
local k, st = read_u32(base + real.sp_kind), read_u32(base + real.sp_state)
if (k == 6 or k == 7) and st == 3 then
SP2.rp_spot = { x = read_float(base + real.sp_ax) or 0, z = read_float(base + real.sp_az) or 0, t = now_ms(), k = k }
end
if k == 2 and st == 3 then SP2.rp_corner, SP2.rp_corner_z = now_ms(), read_float(base + real.sp_az) or 0 end
local cl = read_u32(base + real.rp_cl)
if cl and cl ~= SP2.rp_seen_cl then
if SP2.rp_seen_cl and sider_ctx then
write_diagnostic(sider_ctx, string.format("replay run %d left to the game: its close-up of the players (a reaction)",
(read_u32(base + real.rp_pass) or 0) + 1))
end
SP2.rp_seen_cl = cl
end
local fbn = read_u32(base + real.rp_fbn)
if fbn and fbn ~= SP2.rp_fb_seen then
if SP2.rp_fb_seen and sider_ctx then
local ang, gw = read_u32(base + real.rp_ang) or 0, read_u32(base + real.rp_gw) or 0
if SP2.RP_GOALCAM[gw] or SP2.RP_GOALCAM[ang] then
local from = SP2.RP_GOALCAM[ang] and "a high camera" or (SP2.RP_NAMES[ang] or ("camera " .. ang))
gw = SP2.RP_GOALCAM[gw] and gw or ang
write_diagnostic(sider_ctx, string.format("replay run %d: the build-up from %s; %s waits for the play (him at %.1f, %.1f)",
(read_u32(base + real.rp_pass) or 0) + 1, from, SP2.RP_NAMES[gw],
read_float(base + real.rp_tx) or 0, read_float(base + real.rp_tz) or 0))
elseif SP2.rpb_skip_fbn then
SP2.rpb_skip_fbn = nil
else
write_diagnostic(sider_ctx, string.format("replay run %d: the low camera lost him (or had him far away at its start) - the rest of it from %s",
(read_u32(base + real.rp_pass) or 0) + 1, SP2.RP_NAMES[ang] or ("camera " .. ang)))
end
end
SP2.rp_fb_seen = fbn
end
local gwn = read_u32(base + real.rp_gwn)
if gwn and gwn ~= SP2.rp_gw_seen then
if SP2.rp_gw_seen and sider_ctx then
local ang = read_u32(base + real.rp_ang) or 0
write_diagnostic(sider_ctx, string.format("replay run %d: the cut to %s as the play came to it (him at %.1f, %.1f)",
(read_u32(base + real.rp_pass) or 0) + 1, SP2.RP_NAMES[ang] or ("camera " .. ang),
read_float(base + real.rp_tx) or 0, read_float(base + real.rp_tz) or 0))
end
SP2.rp_gw_seen = gwn
end
local n = read_u32(base + real.rp_n)
if n and n ~= SP2.rp_seen_n then
if SP2.rp_seen_n and sider_ctx and (read_u32(base + real.rp_ang) or 0) ~= 0 then
local ang = read_u32(base + real.rp_ang) or 0
write_diagnostic(sider_ctx, string.format("replay run %d re-shot from %s%s", (read_u32(base + real.rp_pass) or 0) + 1,
SP2.RP_NAMES[ang] or ("camera " .. ang), (ang == 2 and (read_float(base + real.rp_cx) or 1) < 0) and
" (the other end)" or ""))
end
SP2.rp_seen_n = n
end
SP2.rp_block_poll(base, tick)
SP2.rp_probe(base, tick)
end
function SP2.rp_probe(base, tick)
if not sider_ctx or not tick or (SP2.rp_probe_n or 0) >= 30 then return end
if read_u32(base + real.rp_on) ~= 1 then return end
local frames, gap = read_u32(base + real.tk_frames), read_u32(base + real.rp_gap)
if not frames or not gap or (frames - gap) % 4294967296 > 30 then return end
if SP2.rp_probe_t and tick >= SP2.rp_probe_t and tick - SP2.rp_probe_t < 1500 then return end
SP2.rp_probe_t = tick
local tx, tz = read_float(base + real.rp_tx), read_float(base + real.rp_tz)
if not tx or not tz or tx ~= tx or tz ~= tz then return end
local near = {}
for slot = 0, 21 do
local x, z = SP2.player_pos(base, slot)
if x then near[#near + 1] = { slot, x, z, math.sqrt((x - tx) ^ 2 + (z - tz) ^ 2) } end
end
table.sort(near, function(p, q) return p[4] < q[4] end)
local parts = {}
for i = 1, math.min(3, #near) do
parts[#parts + 1] = string.format("%s at (%.1f, %.1f) %.1f m", SP2.slot_name(near[i][1]), near[i][2], near[i][3], near[i][4])
end
SP2.rp_probe_n = (SP2.rp_probe_n or 0) + 1
write_diagnostic(sider_ctx, string.format("replay players (run %d, %s): the game's subject at (%.1f, %.1f); " ..
"nearest: %s; our eye (%.1f, %.1f, %.1f)", (read_u32(base + real.rp_pass) or 0) + 1,
SP2.RP_NAMES[read_u32(base + real.rp_ang) or 0] or "camera ?", tx, tz, #parts > 0 and table.concat(parts, "; ") or "none read",
read_float(base + real.rp_ex) or 0, read_float(base + real.rp_ey) or 0, read_float(base + real.rp_ez) or 0))
end
SP2.RP_BLK_MS = 400
SP2.RP_KEEPER_FAR = 15
SP2.RP_KEEPER_MS = 900
SP2.RP_BLK_GOAL_MS = 800
SP2.RP_BLK_ON_MS = 1000
function SP2.rp_block_poll(base, tick)
if not tick or read_u32(base + real.rp_on) ~= 1 then return end
local frames, gap = read_u32(base + real.tk_frames), read_u32(base + real.rp_gap)
if not frames or not gap or (frames - gap) % 4294967296 > 30 then return end
local n = read_u32(base + real.rp_n) or 0
local B = SP2.rpb
if not B or B.n ~= n then
B = { n = n, seen = 0, bits = 0, t1 = tick }; SP2.rpb = B; SP2.rpb_skip_fbn = nil
memory.write(base + real.rp_blk, memory.pack("u32", 0))
end
if B.done or n == 0 then return end
local ang, fb = read_u32(base + real.rp_ang) or 0, read_u32(base + real.rp_fb) or 0
if ang == 0 or fb == 0 or ang == fb or read_u32(base + real.rp_pend) ~= 0 then B.t0 = nil; B.k0 = nil; return end
local ex, ey, ez = read_float(base + real.rp_ex), read_float(base + real.rp_ey), read_float(base + real.rp_ez)
local tx, ty, tz = read_float(base + real.rp_tx), read_float(base + real.rp_ty), read_float(base + real.rp_tz)
if not (ex and ey and ez and tx and ty and tz) or ex ~= ex or ey ~= ey or ez ~= ez or tx ~= tx or ty ~= ty or tz ~= tz then return end
local pos, subj, sd = {}, nil, 1.5
for s = 0, 21 do
local x, z = SP2.player_pos(base, s)
if x then
pos[s] = { x, z }
local d = math.sqrt((x - tx) ^ 2 + (z - tz) ^ 2)
if d < sd then subj, sd = s, d end
end
end
local nread = 0
for s = 0, 21 do
local p = pos[s]
if p then
if math.abs(p[1]) > 60 or math.abs(p[2]) > 45 then B.t0 = nil; B.k0 = nil; return end
nread = nread + 1
end
end
if nread < 16 then B.t0 = nil; B.k0 = nil; return end
if B.ang ~= ang or not B.at or tick < B.at then B.ang, B.at, B.t0, B.k0 = ang, tick, nil, nil end
B.seen = B.seen + 1
local why
local far = false
if ang == 2 and (subj == 0 or subj == 11) and tick >= B.t1 and tick - B.t1 <= 3000 then
local kx, kz = pos[subj][1], pos[subj][2]
far = true
for s = 0, 21 do
if s ~= subj and pos[s] and (pos[s][1] - kx) ^ 2 + (pos[s][2] - kz) ^ 2 < SP2.RP_KEEPER_FAR ^ 2 then far = false; break end
end
end
if far then
if not B.k0 or tick < B.k0 then B.k0 = tick end
if tick - B.k0 >= SP2.RP_KEEPER_MS then
why = string.format("on the %s alone (the play %d m or more away)", SP2.slot_name(subj), SP2.RP_KEEPER_FAR)
end
else
B.k0 = nil
end
local goalcam = ang >= 17 and ang <= SP2.RP_GOALCAM_LOCKED_MAX
if not why and ey < 3 and ang ~= 11 and not (goalcam and (read_u32(base + real.rp_ghold) or 0) ~= 0) then
local dx, dz = tx - ex, tz - ez
local L = math.sqrt(dx * dx + dz * dz)
local by
if L >= 4 then
dx, dz = dx / L, dz / L
for s = 0, 21 do
local p = pos[s]
if p and s ~= subj and not (goalcam and (s == 0 or s == 11)) and (p[1] - tx) ^ 2 + (p[2] - tz) ^ 2 > 6.25 then
local rx, rz = p[1] - ex, p[2] - ez
local along = rx * dx + rz * dz
if along > 0.5 and along < L - 1.2 and math.abs(rx * dz - rz * dx) < 0.35 + 0.3 * along / L and
ey + (ty - ey) * along / L < 1.9 then
by = s; break
end
end
end
end
if by then
if not B.t0 or tick < B.t0 then B.t0 = tick end
if tick - B.t0 >= (goalcam and SP2.RP_BLK_GOAL_MS or SP2.RP_BLK_MS) and tick - B.at >= SP2.RP_BLK_ON_MS then
why = string.format("with %s in the way", SP2.slot_name(by))
end
else
B.t0 = nil
end
end
if not why then return end
B.done = true
memory.write(base + real.rp_blk, memory.pack("u32", n))
SP2.rpb_skip_fbn = true
local to = fb
if ang == 15 then to = read_u32(base + real.rp_rxf) or 0; if to == 0 then to = 7 end end
if sider_ctx then
write_diagnostic(sider_ctx, string.format("replay run %d: %s %s - the rest of it from %s",
(read_u32(base + real.rp_pass) or 0) + 1, SP2.RP_NAMES[ang] or ("camera " .. ang), why,
SP2.RP_NAMES[to] or ("camera " .. to)))
end
end
SP2.CSN_CAMS = {
ht = { 0.6, 0, 30.0, 16.0, 0, 0, 50.0, 50.0, 0.15, 3.0, 0.45, 8.0 },
psl = { 0.75, 0, 40.0, 1.3, 10000.0, 0, 120000.0, 36.8, 0.17, 2.0, 0.45, 0.9 },
bg = { 0, 56.5, 60.0, 1.5, 0.4, 7.0, 0, 22.0, 0.17, 2.2, 0.55, 0.5 },
}
SP2.CSN_NAMES = { ht = "the high tight camera", psl = "low at the side of the pitch", bg = "low behind the goal" }
SP2.CSN_ORDERS = {
ht = { { "ht", "psl", "bg", "psl" }, { "ht", "bg", "ht", "psl" }, { "ht", "psl", "ht", "bg" } },
psl = { { "psl", "ht", "bg", "ht" }, { "psl", "bg", "ht", "bg" }, { "psl", "ht", "psl", "bg" } } }
SP2.SCENE_H = { standard = 2.3, tight = 1.45, tv_close = 0.95, face = 0.6 }
SP2.CSN_LOCK = false
SP2.CSN_HMAX = 40.0
SP2.CSN_WIDE_M = 4.0
SP2.CSN_YOUNG_MS = 2000
SP2.CSN_OWN_MS = 2500
SP2.CSN_CARRY_MAX = 2.5
SP2.CSN_CARRY = false
function SP2.scene_h(cam)
local v = broadcast_defaults.scene_framing
local h = SP2.SCENE_H[v]
if not h then
local r = math.random(1, 100)
if v == "mixed" then h = (r <= 20 and 2.3) or (r <= 50 and 1.45) or (r <= 80 and 0.95) or 0.6
else h = (r <= 45 and 0.95) or (r <= 85 and 1.45) or 2.3 end
end
if cam == "ht" and h < 1.45 then h = 1.45 end
return h
end
function SP2.csn_order(base, first)
local C = SP2.csn
local list = SP2.CSN_ORDERS[first] or SP2.CSN_ORDERS.psl
local o = list[math.random(1, #list)]
local t, hs = {}, {}
for i, k in ipairs(o) do
hs[i] = SP2.scene_h(k)
if i == 1 and hs[i] < 1.45 then hs[i] = 1.45 end
for j, v in ipairs(SP2.CSN_CAMS[k]) do t[#t + 1] = memory.pack("f", j == 10 and hs[i] or v) end
end
memory.write(base + real.csn_b, table.concat(t))
memory.write(base + real.csn_n, memory.pack("u32", #o))
C.first, C.order, C.hs = first, o, hs
end
SP2.CSN_MODES = { every = "TV CAMERAS FOR EVERY SCENE (goals, fouls and cards, penalties, the end of a half)",
celebrations = "TV CAMERAS FOR THE GOAL CELEBRATIONS ONLY", game = "THE GAME'S OWN CAMERAS" }
function SP2.csn_arm(base, ev, shootout, challenge)
local bd = broadcast_defaults
local function w32(off, v) memory.write(base + off, memory.pack("u32", v)) end
w32(real.csn_on, 0)
SP2.csn = nil
local mode = bd.celebration_scene
local wanted = (mode == "every" and ev >= 1 and ev <= 4) or (mode == "celebrations" and ev == 1)
if not (SP2.tk_ok and wanted and not shootout and bd.preset == "real" and cfg.enabled) then
return
end
SP2.csn = { t = now_ms(), pick = math.random(1, 100) <= 50 and "ht" or "psl", cuts = 0, ev = ev }
for _, f in ipairs({ real.csn_go, real.csn_i, real.csn_away, real.csn_cuts, real.csn_bl, real.csn_f, real.csn_blend,
real.csn_ps, real.csn_own, real.csn_own_n, real.csn_sn, real.csn_lim }) do
w32(f, 0)
end
w32(real.csn_cl, ev == 1 and 1 or ((ev == 4 and challenge ~= false) and 0 or 2)); w32(real.csn_lk, SP2.CSN_LOCK and 1 or 0)
memory.write(base + real.csn_dg, string.rep("\0", 96))
w32(real.csn_minf, 12); w32(real.csn_maxf, math.random(260, 360))
memory.write(base + real.csn_mind, memory.pack("f", 9.0))
SP2.csn_order(base, SP2.csn.pick)
w32(real.csn_on, 1)
end
function SP2.csn_poll(base, tick)
local C = SP2.csn
if not C then return end
local function r32(off) return read_u32(base + off) or 0 end
local function w32(off, v) memory.write(base + off, memory.pack("u32", v)) end
local function log(s)
if sider_ctx then write_diagnostic(sider_ctx, (C.ev == 1 and "the game's celebration scene: " or "the game's scene: ") .. s) end
end
local on, go = r32(real.csn_on), r32(real.csn_go)
if r32(real.sp_phase) == 1 or tick - C.t > 90000 or (go ~= 0 and on == 0) or (go == 0 and tick - C.t > 30000) then
if on ~= 0 then w32(real.csn_on, 0) end
if C.go and not C.done then
local n, own = r32(real.csn_cuts), r32(real.csn_own_n)
log(string.format("over: %d shot%s from TV cameras, %d of the game's own kept (its TV cameras)", n,
n == 1 and "" or "s", own))
local sn = r32(real.csn_sn)
local raw, parts = safe_read(base + real.csn_dg, 96), {}
for k = math.max(1, sn - 2), sn do
local o = ((k - 1) % 3) * 32
local kind = raw and memory.unpack("u32", raw:sub(o + 1, o + 4)) or 0
local f = {}
for j = 1, 6 do f[j] = raw and memory.unpack("f", raw:sub(o + 1 + j * 4, o + 4 + j * 4)) end
if (kind == 1 or kind == 2) and f[6] then
parts[#parts + 1] = string.format("%d %s - its camera at (%.1f, %.1f, %.1f) aiming at (%.1f, %.1f), %.1f m of picture",
k, kind == 1 and "ours" or "its own", f[3], f[4], f[5], f[1], f[2], f[6])
end
end
if #parts > 0 then log("the game's shots: " .. table.concat(parts, "; ")) end
end
SP2.csn = nil
return
end
if go == 0 then
local k, st = read_u32(base + real.sp_kind), read_u32(base + real.sp_state)
local frames, nip = read_u32(base + real.tk_frames), read_u32(base + real.tk_nip_f)
local blend = k == 8 and st == 3 and frames and nip and (frames - nip) % 4294967296 >= 24
local first = C.pick
if blend then
local ey = read_float(base + real.cf_last + 16)
first = (ey and ey > 6) and "ht" or "psl"
if not SP2.CSN_CARRY then first = first == "ht" and "psl" or "ht" end
end
if first ~= C.first then SP2.csn_order(base, first) end
local b = 0
if blend then
local idx = r32(real.cu_idx)
if C.sh_i ~= idx or not C.sh_t then C.sh_i, C.sh_t = idx, tick end
b = tick - C.sh_t < SP2.CSN_YOUNG_MS and 2 or 1
else
C.sh_t = nil
end
if b ~= C.blend then w32(real.csn_blend, b); C.blend = b end
return
end
if not C.go then
C.go = tick
log(r32(real.csn_bl) == 1 and ("TV cameras, carrying on from our shot (" .. SP2.CSN_NAMES[C.order[1]] .. ")") or
"TV cameras")
end
local vt, v0 = read_u64(base + real.tk_vt), read_u64(base + real.tk_vts)
if vt and v0 and vt == v0 and broadcast_defaults.celebration_scene == "celebrations" then
local dc = SP2.dc_ptr and SP2.game_u64(SP2.dc_ptr)
local scene = (dc and dc > 0x10000) and SP2.game_u32(dc + 0x5248)
if scene and scene ~= 0 and math.floor(scene / 65536) ~= 3 then
w32(real.csn_on, 0)
log(string.format("scene %x is not a celebration: the game's own cameras", scene))
C.done = true
return
end
end
if r32(real.csn_own) == 1 and r32(real.csn_cl) == 1 then
C.own_t = C.own_t or tick
if tick - C.own_t >= SP2.CSN_OWN_MS and r32(real.csn_lim) == 0 then
w32(real.csn_lim, 1); C.own_t = nil
log("the game's own shot kept " .. SP2.CSN_OWN_MS / 1000 .. " s: ours next")
end
else
C.own_t = nil
end
local cuts = r32(real.csn_cuts)
if cuts ~= C.cuts then
C.cuts = cuts
local i = r32(real.csn_i)
local ps = r32(real.csn_ps)
log(string.format("shot %d %s, %.2f m of picture at %s", cuts, SP2.CSN_NAMES[C.order[i + 1] or ""] or "?",
(C.hs and C.hs[i + 1]) or 0, (ps >= 1 and ps <= 22) and SP2.slot_name(ps - 1) or "where the game aims"))
end
end
SP2.dofs = { off = "OFF", light = "LIGHT (A SOFT BACKGROUND ON THE CLOSER CAMERAS)",
medium = "MEDIUM (A SOFTER BACKGROUND)", strong = "STRONG (THE CROWD BLURRED BEHIND A CLOSE-UP)",
very_strong = "VERY STRONG (THE CROWD A BLUR, AS A LONG TV LENS WIDE OPEN)",
mixed = "MIXED (MEDIUM OR STRONG, PICKED AT EVERY STOPPAGE)" }
SP2.DOF_LEVEL = { light = 1, medium = 2, strong = 4, very_strong = 7 }
SP2.DOF_CLOSE_CAP = 10.0
SP2.def { id = "dof", key = "D", name = "Depth of field", nxt = { off = "light", light = "medium", medium = "strong",
strong = "very_strong", very_strong = "mixed", mixed = "off" },
any = true, mixes = { "medium", "strong" },
show = function(_, v)
if not SP2.tk_ok then return "not available in this game" end
return SP2.dofs[v] .. ((v ~= "off" and SP2.villa_dof) and " - VillaGameplayDOF is loaded: keep its test OFF (Ctrl+Alt+F9)" or "")
end,
help = "off / light (a soft background on the closer cameras, as a TV lens; the main camera stays sharp) / medium " ..
"(softer) / strong / very_strong (the crowd behind a close-up a blur, the player sharp) / mixed (medium or " ..
"strong, picked at every stoppage). Replays and cutscenes keep the game's own" }
SP2.def { id = "motion_blur", key = "M", name = "Motion blur", any = true,
nxt = { off = "on", on = "strong", strong = "mixed", mixed = "off" },
mix = { "mix_motion_blur" },
show = function(bd, v)
if not SP2.tk_ok then return "not available in this game" end
if v == "on" then return "LIGHT (AS IN THE GAME'S CUTSCENES, WHILE THE CAMERA TURNS)" end
if v == "strong" then return "STRONG (EASIER TO SEE ON QUICK PANS)" end
return v == "mixed" and string.format("MIXED (%d%% light, picked at every stoppage)", bd.mix_motion_blur) or "OFF"
end,
help = "on / light (the game's own camera motion blur, as in its cutscenes: only while the camera turns or moves " ..
"quickly, never on a still picture or across a cut) / strong (more of it) / off / mixed (the weight below: the " ..
"share of stoppages with it on)" }
SP2.def { id = "full_stadium", key = "F", name = "The whole stadium on pitch-level cameras", any = true,
nxt = { on = "off", off = "on" },
show = function(_, v)
if not SP2.sm_ok then return SP2.sm_why and "BroadCastCam's stadium fix is on" or "not available in this game" end
return v == "off" and "OFF (as the game: a stand or roof can be missing behind a close-up)" or
"ON (the stands and roof the game leaves out for its own camera are drawn while ours is on the pitch)"
end,
help = "on (the parts of the stadium the game leaves out for its own camera - the stand or roof behind a close-up, " ..
"a replay or a celebration - are drawn while the picture's camera is on the pitch; the main camera is drawn as " ..
"the game draws it) / off (as the game)" }
SP2.def { id = "dof_scope", key = "A", name = "Depth of field on", any = true,
nxt = { all = "closeups", closeups = "mixed", mixed = "all" }, mixes = { "all", "closeups" },
show = function(_, v)
if not SP2.tk_ok then return "not available in this game" end
if v == "closeups" and broadcast_defaults.preset ~= "real" then
return "CLOSE-UPS ONLY (with Real Broadcast; with PES Legacy every closer camera)"
end
if v == "mixed" then return "MIXED (ALL THE CLOSER CAMERAS OR CLOSE-UPS ONLY, PICKED AT EVERY STOPPAGE)" end
return v == "closeups" and "CLOSE-UPS ONLY (when play has stopped)" or
"ALL THE CLOSER CAMERAS (the cuts in play too, as a TV lens; the main camera stays sharp)"
end,
help = "all (every closer camera, the cuts in open play too: a TV long lens leaves the crowd behind a player soft) / " ..
"closeups (only the close-ups and set pieces once play has stopped) / mixed (either, picked at every stoppage)" }
function SP2.picture_write(base)
local bd = broadcast_defaults
memory.write(base + real.dof_mode, memory.pack("u32", SP2.DOF_LEVEL[SP2.roll("dof")] or 0))
local mb = bd.motion_blur
local on = mb == "on" or mb == "strong" or (mb == "mixed" and math.random(1, 100) <= (bd.mix_motion_blur or 50))
memory.write(base + real.mb_on, memory.pack("u32", on and 1 or 0))
memory.write(base + real.mb_amt, memory.pack("f", mb == "strong" and 0.7 or 0.3))
memory.write(base + real.dof_scope, memory.pack("u32", (SP2.roll("dof_scope") == "closeups" and bd.preset == "real") and 1 or 0))
memory.write(base + real.sm_on, memory.pack("u32", (SP2.sm_ok and bd.full_stadium ~= "off") and 1 or 0))
end
SP2.UI = {
cuts = { key = "C", any = true,
line = function() return "Camera cuts: " .. (cfg.enabled and "ON" or "OFF") end,
press = function(ctx)
cfg.enabled = not cfg.enabled
set_runtime_options()
save_ini(ctx)
write_diagnostic(ctx, "native mode " .. (cfg.enabled and "ON" or "OFF"))
log(m.tag .. "camera cuts " .. (cfg.enabled and "ON" or "OFF"))
end },
preset = { key = "R", any = true,
line = function() return "Preset: " .. (broadcast_defaults.preset == "real" and "REAL BROADCAST" or "PES LEGACY") end,
press = function(ctx)
broadcast_defaults.preset = broadcast_defaults.preset == "real" and "legacy" or "real"
set_runtime_options()
save_broadcast_options(ctx)
write_diagnostic(ctx, "preset=" .. broadcast_defaults.preset)
end },
quick = { key = "Z",
line = function()
local q = broadcast_defaults.quick or "custom"
local b = broadcast_defaults.quick_base
if q == "custom" and quick_setups[b or ""] then
return "Quick setup: " .. quick_setups[b][1] .. " - CHANGED (your MY SETTINGS are kept)"
end
return "Quick setup: " .. (q == "custom" and "MY SETTINGS" or quick_setups[q][1])
end,
press = function(ctx)
write_diagnostic(ctx, "quick_setup=" .. next_quick_setup())
set_runtime_options()
save_broadcast_options(ctx)
return "quick"
end },
stadium = { key = "Y",
line = function()
local key = SP2.st_key
if not key then return "Mode: COMMON, Settings: common (in a match, Y gives that stadium its own settings)" end
local st = SP2.stads[key]
if st and st.own then return "Mode: STADIUM, Settings: for stadium " .. key end
return "Mode: COMMON, Settings: common (Y gives stadium " .. key .. " its own settings)"
end,
press = function(ctx)
if not SP2.st_key then return end
local st = SP2.st_get(SP2.st_key)
st.own = not st.own
SP2.st_apply()
set_runtime_options()
save_broadcast_options(ctx)
write_diagnostic(ctx, "settings mode: " .. (st.own and "stadium" or "common") .. " for stadium " .. SP2.st_key)
return "quick"
end },
camera = { any = true,
line = function()
if not hook_ready then return "Status: not running (the camera hook could not start)" end
if now_ms() - last_seen_ms > 1500 then return "Camera: waiting for Live Broadcast or Stadium Camera" end
return string.format("Camera: %s | %s", current_camera == 6 and "Stadium Camera" or "Live Broadcast",
state_names[current_state] or tostring(current_state))
end },
now = { line = function() return SP2.now_text() end },
contents = { any = true,
line = function()
local t = {}
for i, p in ipairs(SP2.ui_pages()) do
if i > 1 then t[#t + 1] = ((i == 7 or i == 11) and "\n       " or (i > 2 and " | " or "")) .. i .. " " .. p.short end
end
return "Pages: " .. table.concat(t)
end },
last_stop = { line = function() return "Last stoppage: " .. (SP2.cu_last or "none yet") end },
last_set = { any = true, line = function() return "Last set piece: " .. (SP2.aiw_last or "none yet") end },
clear = { key = "G", any = true, dev = true,
line = function()
local labels = { [0] = "ready", [1] = "holding normal: foreground blocked",
[2] = "holding normal: waiting for clear interval", [3] = "holding normal: position unavailable" }
return "Clear-view check: " .. (cfg.clear_view and (hook_ready and
(labels[read_u32(cave_addr + guard.status)] or "waiting") or "waiting") or "OFF")
end,
press = function(ctx)
cfg.clear_view = not cfg.clear_view
set_runtime_options()
save_ini(ctx)
write_diagnostic(ctx, "clear-view check " .. (cfg.clear_view and "ON" or "OFF"))
end },
safeguard = { any = true,
line = function()
if not hook_ready then return "Player motion safeguard: waiting" end
return string.format("Player motion safeguard: ON | early %d | late %d",
read_u32(cave_addr + guard.early_prevented) or 0, read_u32(cave_addr + guard.player_prevented) or 0)
end },
}
for _, e in ipairs({
{ "near_zoom", "Near touchline cameras framing", "how close the low cameras on your (near) touchline, level with each box, frame play (TV MIX: TV CLOSE mostly, picked for each shot)" },
{ "far_zoom", "High halfway camera framing", "the high camera beside the main camera, up in the main stand at halfway (not a far-side camera): how close it frames play when the cuts go to it, or OFF so open play never cuts to it (TV MIX: TV CLOSE mostly, picked for each shot)" },
{ "corner_hold", "Stay on the close camera near a corner flag", "when play runs towards a corner flag on a closer camera: ON keeps that shot until play moves away, OFF cuts back to the main camera" },
{ "halfway_cam", "Halfway near touchline camera", "how often the low camera at halfway on your touchline (at pitch level) picks up play" },
{ "halfway_zone", "Halfway near touchline camera area", "how much of your touchline it covers: the middle, wider, or the whole touchline (with low cameras level with each box)" },
{ "halfway_forward", "Halfway near touchline camera, forward runs only", "ON: the halfway camera only picks up play running forward along your touchline; OFF: any direction" },
{ "setpiece_framing", "Camera shot size", "how close the throw-in shots are; MIXED: TIGHT or TV CLOSE each time; TV MIX: TV CLOSE or TIGHT, now and then STANDARD, picked at every stoppage" },
{ "corner_framing", "Camera shot size", "how close the corner shots are; FACE: the shots of the taker show his face, filling the picture; MIXED: his face now and then; TV MIX: as the broadcasts cut them (TV CLOSE, TIGHT, his FACE now and then), picked at every stoppage" },
{ "box_framing", "Camera shot size", "how close the box shots are; FACE: the close-up in the box shows the player's face, filling the picture; MIXED: now and then; TV MIX: as the broadcasts cut them, picked at every stoppage" },
{ "goalkick_framing", "Camera shot size", "how close the goal kick shots are; FACE: the keeper's close-up shows his face, filling the picture; MIXED: the full figure mostly, or Tight, as the broadcasts show a keeper; TV MIX: the full figure or TIGHT mostly, as TV shows a keeper" },
{ "freekick_framing", "Camera shot size", "how close the free kick shots are; FACE: the shots of the taker show his face, filling the picture; MIXED: his face now and then, later in the build-up; TV MIX: as the broadcasts cut them (TV CLOSE, TIGHT, his FACE now and then), picked at every free kick" },
{ "penalty_framing", "Camera shot size", "how close the penalty shots are; FACE: the shots of the taker show his face, filling the picture (the push-in goes right in to it); MIXED: now and then; TV MIX: as the broadcasts cut them, picked at every penalty" },
{ "closeup_framing", "Camera shot size", "how close the close-ups are; TV MIX: as the broadcasts cut them, mostly TV CLOSE and TIGHT, now and then a full figure or his face" },
{ "release", "After the throw-in is taken", "CUT: straight back to the main camera; BRIEF HOLD: a moment longer; FOLLOW PLAY: the camera stays with play; MIXED picks each throw-in" },
{ "corner_order", "Order of the camera shots before the kick", "which comes first while the corner is set up: the players in the box or the taker" },
}) do
local o = SP2.O[e[1]]
if o then o.name, o.about = e[2], e[3] end
end
for _, e in ipairs({
{ "frequency", "how often open play cuts from the main camera to a closer camera" },
{ "early_cuts", "when open play cuts to a closer camera: THE GAME'S TIMING, or EARLY, as a pass arrives near the touchline; MIXED picks either" },
{ "operator_motion", "how much the close cameras move like a real camera operator's: OFF (steady), SUBTLE, HANDHELD (more movement); MIXED picks each shot" },
{ "pass_zoom", "what a close shot does when the ball is passed: CUT AT THE PASS, ZOOM OUT first if the shot has only just started (so it is never a flash), or always ZOOM OUT and then cut; MIXED picks each pass" },
{ "throwin_cam", "how often a throw-in gets camera shots of its own" },
{ "throwin_angle", "where the camera is for throw-ins on your side: DOWN THE LINE, BEHIND THE THROWER, or HANDHELD, walking round him; MIXED picks each throw-in" },
{ "far_throw", "throw-ins on the far side: the MAIN CAMERA, or LOW ACROSS THE PITCH (a low long lens from your side); MIXED picks each throw-in" },
{ "own_throwin", "throw-ins you take yourself: CUTS like the CPU's, or the GAMEPLAY CAMERA so you can aim; MIXED picks each time" },
{ "corner_cam", "how often a corner gets camera shots of its own" },
{ "corner_angle", "the camera on the taker at corners on your side: from the TOUCHLINE SIDE of the flag, from the GOAL LINE, or HIS FACE from beside the goal; MIXED picks each corner" },
{ "own_corner", "corners you take yourself: CUTS like the CPU's, THE PLAYERS and then the game's corner camera so you can aim, or only the GAME CORNER CAMERA; MIXED picks each corner" },
{ "corner_zoom", "the main camera zooms in a little as the corner is delivered, and back out once the ball is cleared, caught or out of play: how much, or OFF" },
{ "corner_box_shot", "how often a corner (or a wide free kick covered like a corner) gets a shot of the players in the box" },
{ "box_angle", "where the box shot is filmed from: the MAIN CAMERA, PITCH-SIDE, BEHIND GOAL, or the NET CAM in the goal; MIXED picks each time" },
{ "box_motion", "how the box shot moves: OFF (still), SUBTLE (a slow zoom in), ROAMING (from the group to one player), PANNING (a slow pan across the goal mouth); MIXED picks each time" },
{ "box_closeup", "how often a close-up of a player in the box follows the box shot" },
{ "goalkick_cam", "how often a goal kick gets camera shots of its own" },
{ "goalkick_angle", "the shot before the kick: the MAIN CAMERA, BESIDE THE POST, a KEEPER CLOSE-UP, or LOW BEHIND THE KEEPER; MIXED picks each goal kick" },
{ "goalkick_kick", "where you see the kick from: the MAIN CAMERA, or LOW BEHIND THE KEEPER; MIXED picks each goal kick" },
{ "freekick_cam", "how often a free kick gets camera shots of its own" },
{ "freekick_angle", "the shots before the kick: the TV SEQUENCE (the taker's face, the wall, the keeper, back to the taker), THE TAKERS, or the KEEPER & WALL; MIXED shows them all in turn. The kick camera comes in as the taker starts his run-up" },
{ "fk_order", "with Before the kick on TV SEQUENCE, which shot comes first: VARIED (a different order each time), THE TAKER, or THE WALL OR THE KEEPER. It always ends back on the taker" },
{ "fk_wide", "free kicks out wide near the box: LIKE A CORNER (the box, the players in it, the taker, in the corners' order) or LIKE OTHER FREE KICKS; MIXED picks each free kick" },
{ "freekick_kick", "where you see the kick from: the MAIN CAMERA, or BEHIND THE BALL when it is in shooting range; MIXED picks each free kick" },
{ "fk_zoom", "the main camera zooms in a little as the free kick goes in, and back out once the ball is blocked, cleared, caught or out of play: how much, or OFF" },
{ "freekick_deep", "ON: free kicks far from goal (40 m or more) get camera shots too" },
{ "kick_end", "after a kick seen from behind the ball is saved or missed: CUT STRAIGHT BACK to the main camera, or STAY A MOMENT LONGER; MIXED picks each time" },
{ "penalty_cam", "how often a penalty gets camera shots of its own" },
{ "penalty_angle", "the shots before the kick: the TV SEQUENCE (the keeper, the ball, the taker's face, the fans, then the taker until his run-up), CLOSE-UPS (the taker, his face, the keeper), or BESIDE THE POST; MIXED picks each penalty" },
{ "penalty_build", "with Before the kick on TV SEQUENCE, the order: VARIED (never the same twice running), THE KEEPER FIRST, THE TAKER FIRST, or SIMPLE (the keeper, then the taker until his run-up)" },
{ "penalty_push", "the shot of the taker before the kick moves slowly in from his chest towards his face, never still; OFF keeps it still; MIXED picks each penalty. How long it stays on: L" },
{ "penalty_hold", "how long a shot of the taker stays on: STANDARD (about 4 s), LONGER (6-8 s), or HELD UNTIL HIS RUN-UP; MIXED picks each penalty" },
{ "penalty_cut", "when the picture cuts to the kick camera: AT THE RUN-UP (as TV), BEFORE THE RUN-UP (1-5 s before the kick), or at the run-up with YOUR OWN penalties sooner; MIXED picks each penalty" },
{ "penalty_kick", "where you see the kick from: THE MAIN CAMERA FRAMED AS TV (the box from your match camera's place, as wide as the broadcasts have it, steady - not your camera's own zoom) or BEHIND THE TAKER (as UEFA and the World Cup show it); MIXED picks each penalty" },
{ "penalty_after", "after the kick: TV (close-ups of the scorer, the keeper), or STAY on your match camera with no cuts; MIXED picks each penalty" },
{ "penalty_extras", "how often a shot of the fans behind the goal comes before a penalty (and now and then among a goal kick's shots)" },
{ "kickoff_cam", "the close-ups before a kick-off: ONE SHOT EACH of the scorer and the players of the match; MIXED now and then adds a second shot from high; SKY shows the taker from high; or OFF" },
{ "own_kickoff", "kick-offs you take yourself: the GAME CAMERA (no close-ups, so you see who to pass to), THE PLAYERS and then the gameplay camera, or CLOSE-UPS like the CPU's; MIXED picks each kick-off" },
{ "first_kickoff", "the first kick-off of a match: PLAYER CLOSE-UPS (as K sets them), or BroadCastCam's SPIDERCAM sweep instead; MIXED picks each match. Without BroadCastCam, the close-ups are used" },
{ "celebration_cam", "how a goal is covered: as TNT does (the first cut straight away, the camera he runs towards), as Sky does (the high tight camera first, after about 0.6-0.9 s), or just the SCORER + KEEPER; MIXED picks each goal. Either way the scorer's shots follow where he runs: his face from the camera he runs towards, his back while he runs away to the far side. The sequence always starts straight away (whatever Timing says): the game's own celebration scene takes over 1-8 s after the goal" },
{ "celebration_framing", "how close the scorer's shots are in a celebration: TV MIX (TV CLOSE, TIGHT and his FACE, as the broadcasts cut them), MIXED (all four, a full figure too), or always STANDARD, TIGHT, TV CLOSE or his FACE (from the pitch-side camera in front of him)" },
{ "fk_push", "the camera on the taker before a free kick pushes in slowly, as on the penalty taker (TNT does it on free kicks and corners): ON, OFF, or MIXED for some free kicks" },
{ "corner_push", "the camera on the taker before a corner on your side pushes in slowly, as TNT does: ON, OFF, or MIXED for some corners" },
{ "keeper_cam", "how often the keeper gets a close-up when he has the ball in open play" },
{ "keeper_angle", "where the keeper with the ball is filmed from: BROADCAST (as TNT: the high camera, back to the match before he plays it), the MAIN CAMERA (as Sky: on him until he plays it), the HALFWAY CAMERA or the FAR END; MIXED picks each time" },
{ "closeup_cam", "how often a stoppage gets a close-up of a player" },
{ "closeup_moments", "which stoppages get close-ups: SHOTS & SAVES; SHOTS, SAVES & FOULS; or EVERY STOPPAGE (the ball going out too); MIXED: shots, saves and fouls always, the other stoppages for the share shown" },
{ "closeup_timing", "when the close-up comes: INSTANT, STRAIGHT AWAY, AFTER A MOMENT, or AFTER THE RUN (goals without a celebration sequence: once the scorer has run off to celebrate); MIXED picks each time" },
{ "closeup_length", "how long they last: AS BEFORE (until the restart is set up), LONGER (5-8 s), LONGEST (8-10 s), LONGER AFTER BIG MOMENTS (8-10 s after shots and saves, 5-8 s after fouls) or MIXED; longer ones hold the CPU's restart until they end - take your own whenever you want - and come back after the game's replay for the rest of their length" },
{ "closeup_angle", "where close-ups are filmed from: PITCH-SIDE or HIGH; MIXED picks each time (and now and then films a shooter from beside the goal)" },
{ "closeup_second", "ON: a close-up of a second player too (the keeper, an opponent) when there is time" },
{ "head_follow", "ON: close-ups follow the player's head (a player on the ground or bending, a penalty taker's shots too)" },
{ "faces", "ON: the players' faces move in play as they do in the game's cutscenes; OFF: as the game" },
{ "ai_wait", "how long the CPU waits before taking a set piece, so the camera shots have time: the GAME TIMING, SHORT, TV or LONG; MIXED picks each set piece" },
{ "clean_cuts", "ON: every change of camera is a hard cut, like TV (never the game's swooping blend), and one-frame jumps are smoothed out" },
{ "back_cut", "when a goal kick or free kick is taken on the match camera after our shots: A CUT straight to it (as TV), or THE CAMERA ZOOMS BACK OUT into it over 3 s; MIXED picks each time. After a delivery the camera always follows the ball smoothly" },
{ "recorder", "ON: the game's cutscene and replay cameras are written to a log file, for testing (nothing changes on screen)" },
{ "dof", "a soft, out-of-focus background on the closer cameras, as a TV lens gives (the main camera stays sharp): LIGHT, MEDIUM, STRONG or VERY STRONG (the crowd a blur behind a sharp player); MIXED picks medium or strong at every stoppage. Replays and cutscenes keep the game's own" },
{ "motion_blur", "the game's own camera motion blur, as in its cutscenes, on the match cameras: it shows only while the camera turns or moves quickly (a fast pan after a long ball), never on a still picture or across a cut. LIGHT or STRONG; MIXED: at some stoppages" },
{ "dof_scope", "ALL THE CLOSER CAMERAS: the soft background on every closer camera, the cuts in open play too, as a real TV long lens gives; CLOSE-UPS ONLY: just the close-ups and set pieces once play has stopped; MIXED picks at every stoppage. The main camera always stays sharp" },
{ "replays", "TV CAMERAS re-shoot the game's replay of a goal or shot as a broadcast does: the build-up wide and high (level with the 18-yard line, behind the goal, the gantry, or behind the ball for a free kick), then the slow motion from a low camera at the side of the pitch (either side), high behind a goal, or the high tight camera on the scorer; THE GAME'S OWN leaves it; MIXED picks at every goal or shot" },
{ "replay_level", "LEVEL straightens the game's tilted replay angles (no broadcast tilts its picture); TILTED keeps them as the game has them; MIXED picks each stoppage. The match cameras are always kept level" },
}) do
local o = SP2.O[e[1]]
if o then o.about = e[2] end
end
SP2.PAGES = {
{ title = "MAIN", short = "Main", any = true, items = { SP2.UI.cuts, SP2.UI.preset, SP2.UI.quick, SP2.UI.stadium,
SP2.UI.camera, SP2.UI.now, SP2.UI.contents } },
{ title = "OPEN PLAY", short = "Open play", items = { "frequency", "early_cuts", "near_zoom", "far_zoom", "corner_hold",
"halfway_cam", "halfway_zone", "halfway_forward", "operator_motion", "pass_zoom", "pass_switch" } },
{ title = "THROW-INS", short = "Throw-ins", items = { "throwin_cam", "throwin_angle", "setpiece_framing", "far_throw", "release",
"own_throwin" } },
{ title = "CORNERS", short = "Corners", items = { "corner_cam", "corner_order", "corner_angle", "corner_framing",
"own_corner", "corner_zoom", "corner_zoom_speed", "corner_push" } },
{ title = "PENALTY BOX CAM (CORNERS & WIDE FREE KICKS)", short = "Penalty box cam", items = { "corner_box_shot",
"box_angle", "box_motion", "box_framing", "box_closeup" } },
{ title = "GOAL KICKS", short = "Goal kicks", items = { "goalkick_cam", "goalkick_angle", "goalkick_kick",
"goalkick_framing", "own_goalkick" } },
{ title = "FREE KICKS", short = "Free kicks", items = { "freekick_cam", "freekick_angle", "fk_order", "fk_wide",
"freekick_kick", "fk_zoom", "fk_zoom_speed", "fk_push", "freekick_deep", "freekick_framing", "kick_end",
"own_freekick" } },
{ title = "PENALTIES", short = "Penalties", items = { "penalty_cam", "penalty_angle", "penalty_build", "penalty_push",
"penalty_hold", "penalty_cut", "penalty_kick", "penalty_after", "penalty_extras",
"penalty_framing", "kick_end" } },
{ title = "CLOSE-UPS AFTER STOPPAGES", short = "Close-ups", items = { "closeup_cam", "closeup_moments", "closeup_timing",
"closeup_length", "closeup_angle", "closeup_framing", "closeup_second", "head_follow", "stats_cut", SP2.UI.last_stop } },
{ title = "GOALS, KICK-OFFS & KEEPERS", short = "Goals, kick-offs & keepers", items = { "celebration_cam",
"celebration_framing", "celebration_timing", "kickoff_cam", "kickoff_framing", "own_kickoff",
"first_kickoff", "keeper_cam", "keeper_angle" } },
{ title = "THE GAME", short = "The game", any = true, items = { "faces", "ai_wait", SP2.UI.last_set, "clean_cuts",
"back_cut", "recorder", "replay_level", SP2.UI.clear, SP2.UI.safeguard } },
{ title = "PICTURE", short = "Picture", any = true, items = { "dof", "dof_scope", "motion_blur", "full_stadium" } },
{ title = "REPLAYS", short = "Replays", items = { "replays", "replay_style", "replay_low", "replay_goal_hold", "replay_reaction", "reaction_framing", "celebration_scene", "scene_framing" } },
{ title = "ATTACKING ZOOM (MAIN CAMERA)", short = "Attacking zoom", items = { "box_zoom", "box_zoom_speed" } },
}
SP2.page = 1
function SP2.ui_pages()
local real_mode = broadcast_defaults.preset == "real"
local pages = {}
for _, p in ipairs(SP2.PAGES) do
if p.any or real_mode then pages[#pages + 1] = p end
end
if SP2.page > #pages then SP2.page = 1 end
return pages
end
function SP2.ui_item(it)
local o = type(it) == "string" and SP2.O[it] or it
if o.dev and not SP2.dev_menu then return nil end
local real_mode = broadcast_defaults.preset == "real"
if o.pes then return not real_mode and o or nil end
if real_mode or o.any then return o end
end
function SP2.now_text()
if not hook_ready then return nil end
local sp_names = { [0] = "idle", [1] = "settling", [2] = "skipped", [3] = "ON AIR", [4] = "following release" }
local state = read_u32(cave_addr + real.sp_state) or 0
local slot = read_u32(cave_addr + real.sp_slot) or 0xffffffff
return "Now: " .. (sp_names[state] or "?") ..
((state == 3 or state == 4) and (" - " .. (SP2.view_names[read_u32(cave_addr + real.sp_view) or 0] or "?")) or "") ..
" | player tracking: " .. (not player_tracking and "unavailable" or
((state == 3 and slot <= 21) and ("slot " .. slot) or "ready"))
end
function m.overlay_on(ctx)
poll_native_state()
SP2.bcc = ctx.bcc_setpiece ~= nil
local pages = SP2.ui_pages()
local p = pages[SP2.page]
local bd = broadcast_defaults
local lines = { string.format("Version %s for %s - created by %s  -  page %d/%d: %s",
VERSION, SP2.game.name, m.author, SP2.page, #pages, p.title) }
for _, it in ipairs(p.items) do
local o = SP2.ui_item(it)
local text = o and (o.line and o.line() or (o.id and (o.name .. ": " .. o.show(bd, bd[o.id]))))
if text and o.when and not o.when(bd) then text = text .. " - " .. o.when_txt end
if text then lines[#lines + 1] = (o.key and ("[" .. o.key .. "] ") or "") .. text end
end
local h = SP2.ui_help
if h and h.page == SP2.page then
local o = SP2.O[h.id]
local text = o and (o.about or o.help)
if text then
local line = "   " .. o.name .. " -"
for word in text:gmatch("%S+") do
if #line + #word > 110 then lines[#lines + 1] = line; line = "     " end
line = line .. " " .. word
end
lines[#lines + 1] = line
end
end
lines[#lines + 1] = string.format("[W] Next page | [S] Previous page  (%d/%d)", SP2.page, #pages)
return table.concat(lines, "\n")
end
local function handle_key(ctx, vkey)
local pages = SP2.ui_pages()
if vkey == 0x57 then SP2.page = SP2.page % #pages + 1; SP2.ui_help = nil; return end
if vkey == 0x53 then SP2.page = (SP2.page - 2) % #pages + 1; SP2.ui_help = nil; return end
for _, it in ipairs(pages[SP2.page].items) do
local o = SP2.ui_item(it)
if o and o.key and string.byte(o.key) == vkey then
if o.press then return o.press(ctx) end
local bd = broadcast_defaults
bd[o.id] = o.nxt[bd[o.id]] or o.home
SP2.ui_help = { page = SP2.page, id = o.id, t = now_ms() }
set_runtime_options()
save_broadcast_options(ctx)
write_diagnostic(ctx, o.id .. "=" .. bd[o.id])
return
end
end
end
function m.key_down(ctx, vkey)
local before = quick_signature()
if handle_key(ctx, vkey) == "quick" then return end
if quick_signature() ~= before then
SP2.quick_after_edit()
save_broadcast_options(ctx)
end
end
function SP2.wrap(out, text)
local line = "#"
for word in text:gmatch("%S+") do
if #line + 1 + #word > 92 and #line > 4 then out[#out + 1] = line; line = "#  " end
line = line .. " " .. word
end
out[#out + 1] = line
end
function SP2.settings_text()
local bd = broadcast_defaults
local out = {
"# " .. m.name .. " " .. VERSION .. ": settings",
"# Created by " .. m.author .. " - patreon.com/JeremiahOsoba",
"#",
"# Every option is also on the in-game overlay, on the page named below; the key",
"# that changes it is in brackets. Edit this file with the game closed. Mixed",
"# weights (mix_...) are percentages, 0-100.",
"# (settings revision " .. SP2.SETTINGS_REV .. ")",
"",
"# ==== MAIN ====",
"# [R] preset: real (Real Broadcast) / legacy (the PES Legacy camera cuts)",
"preset = " .. bd.preset,
"# [Z] quick_setup, for information (Z picks one): live / broadcast / full / classic /",
"# easy (EASY VIEW) / sky / tnt / uefa / worldcup / all (EVERYTHING ON) / custom (MY SETTINGS)",
"quick_setup = " .. (bd.quick or "custom"),
"quick_base = " .. (bd.quick_base or bd.quick or "custom"),
}
if SP2.dev_menu then out[#out + 1] = "developer_menu = on" end
local done = {}
for _, p in ipairs(SP2.PAGES) do
local head = false
for _, it in ipairs(p.items) do
local o = type(it) == "string" and SP2.O[it]
if o and not done[o.id] then
done[o.id] = true
if not head then
head = true
out[#out + 1] = ""
out[#out + 1] = "# ==== " .. p.title .. " ===="
end
SP2.wrap(out, "[" .. o.key .. "] " .. o.ini .. ": " .. o.help)
out[#out + 1] = o.ini .. " = " .. bd[o.id]
for _, w in ipairs(o.mix or {}) do out[#out + 1] = w .. " = " .. bd[w] end
end
end
end
if have_my_settings() then
out[#out + 1] = ""
out[#out + 1] = "# ==== MY SETTINGS (kept while a quick setup is in use; Z brings them back) ===="
for _, k in ipairs(QUICK_KEYS) do
if my_settings[k] then out[#out + 1] = "my_" .. SP2.O[k].ini .. " = " .. my_settings[k] end
end
end
return table.concat(out, "\n") .. "\n"
end
SP2.common, SP2.stads, SP2.stad_list = {}, {}, {}
function SP2.st_keys()
if SP2.st_k then return SP2.st_k end
local keys, set = {}, {}
for _, p in ipairs(SP2.PAGES) do
for _, it in ipairs(p.items) do
local o = type(it) == "string" and SP2.O[it]
if o and not set[o.id] and o.id ~= "recorder" then
set[o.id] = true; keys[#keys + 1] = o.id
for _, w in ipairs(o.mix or {}) do
if not set[w] then set[w] = true; keys[#keys + 1] = w end
end
end
end
end
SP2.st_k, SP2.st_set = keys, set
return keys
end
function SP2.st_get(key)
local st = SP2.stads[key]
if not st then
st = { own = false, vals = {} }
SP2.stads[key] = st; SP2.stad_list[#SP2.stad_list + 1] = key
end
return st
end
function SP2.st_read(st, k, v)
SP2.st_keys()
if k == "mode" then st.own = v == "stadium"; return end
if k == "use_own" then st.own = v == "yes"; return end
if k:sub(1, 4) == "mix_" then
if SP2.st_set[k] and tonumber(v) then st.vals[k] = math.max(0, math.min(100, math.floor(tonumber(v)))) end
return
end
if k == "setpiece2_framing" then
if framing_next[v] then
for _, id in ipairs({ "goalkick_framing", "freekick_framing", "penalty_framing" }) do
if SP2.st_set[id] and not st.vals[id] then st.vals[id] = v end
end
end
return
end
local o = SP2.O_file[k]
if o and SP2.st_set[o.id] then
v = o.old and o.old[v] or v
if o.nxt[v] then st.vals[o.id] = v end
end
end
function SP2.st_common_from_bd()
for _, k in ipairs(SP2.st_keys()) do SP2.common[k] = broadcast_defaults[k] end
end
function SP2.st_sync()
local bd = broadcast_defaults
local st = SP2.st_active and SP2.st_key and SP2.stads[SP2.st_key]
if not st then SP2.st_common_from_bd(); return end
st.vals = {}
for _, k in ipairs(SP2.st_keys()) do
if bd[k] ~= SP2.common[k] then st.vals[k] = bd[k] end
end
end
function SP2.st_apply()
local bd = broadcast_defaults
local st = SP2.st_key and SP2.stads[SP2.st_key]
local own = st and st.own
for _, k in ipairs(SP2.st_keys()) do
local v = own and st.vals[k]
if v == nil or v == false then v = SP2.common[k] end
bd[k] = v
end
SP2.st_active = own and true or false
bd.quick = detect_quick_setup()
end
function SP2.stadium_key(ctx)
local s = ctx.stadium_server
if type(s) == "table" and s.id and tonumber(s.id) then
return string.format("%03d::%s", tonumber(s.id), tostring(s.path or ""))
end
if tonumber(ctx.stadium) then return string.format("%03d", tonumber(ctx.stadium)) end
return nil
end
function SP2.file_text()
local bd = broadcast_defaults
local text
if SP2.st_active then
local saved, sq = {}, bd.quick
for _, k in ipairs(SP2.st_keys()) do saved[k] = bd[k]; bd[k] = SP2.common[k] end
bd.quick = detect_quick_setup()
text = SP2.settings_text()
for _, k in ipairs(SP2.st_keys()) do bd[k] = saved[k] end
bd.quick = sq
else
text = SP2.settings_text()
end
if #SP2.stad_list == 0 then return text end
local out = { "", "# ==== STADIUMS ====" }
SP2.wrap(out, "Settings for a stadium ([Y] on the main page, during a match there: Mode common / stadium). " ..
"mode = stadium: a match at that stadium uses the settings in its section; an option not listed " ..
"there is as above (common). mode = common: the section is kept, but the common settings above are used.")
for _, key in ipairs(SP2.stad_list) do
local st = SP2.stads[key]
out[#out + 1] = ""
out[#out + 1] = "[stadium " .. key .. "]"
out[#out + 1] = "mode = " .. (st.own and "stadium" or "common")
for _, k in ipairs(SP2.st_keys()) do
local v = st.vals[k]
if v ~= nil then out[#out + 1] = ((SP2.O[k] and SP2.O[k].ini) or k) .. " = " .. tostring(v) end
end
end
return text .. table.concat(out, "\n") .. "\n"
end
function m.context_reset(ctx)
current_camera = -1
current_state = -1
current_ticks = 0
last_seen_ms = 0
set_runtime_options()
end
function m.after_set_conditions(ctx)
SP2.night = tonumber(ctx.timeofday) == 1
SP2.ko_first = true
SP2.ko_first_roll = math.random(100) <= 50 and "spidercam" or "ours"
SP2.ko_seen, SP2.ko_wait = nil, nil
SP2.bcc = ctx.bcc_setpiece ~= nil
SP2.st_key = SP2.stadium_key(ctx)
local was = SP2.st_active
SP2.st_apply()
if was or SP2.st_active then set_runtime_options() end
end
function m.init(ctx)
if m.author ~= "Jeremiah Osoba" or not m.name:find(m.author, 1, true) or
not m.credit:find(m.author, 1, true) or not m.tag:find(m.author, 1, true) then
error("this copy's credit has been changed: get the original from " ..
"Jeremiah Osoba (patreon.com/JeremiahOsoba)")
end
sider_ctx = ctx
SP2.bcc = ctx.bcc_setpiece ~= nil
for _, name in ipairs({ "\\" .. m.file .. ".log", "\\modules\\" .. m.file .. " - recorder.log" }) do
local lf = io.open(ctx.sider_dir .. name, "rb")
local size = lf and lf:seek("end") or 0
if lf then lf:close() end
if size > 16000000 then
lf = io.open(ctx.sider_dir .. name, "wb")
if lf then lf:write("(the log had grown past 16 MB and starts afresh)\n"); lf:close() end
end
end
math.randomseed(now_ms() % 2147483647)
load_ini(ctx)
local f = io.open(ctx.sider_dir .. "\\" .. INI_NAME, "rt")
if f then f:close() else save_ini(ctx) end
load_broadcast_options(ctx)
save_broadcast_options(ctx)
SP2.rec_path = ctx.sider_dir and (ctx.sider_dir .. "\\modules\\" .. m.file .. " - recorder.log")
write_diagnostic(ctx, VERSION .. " initializing")
discover_native_broadcast()
log(m.tag .. VERSION .. " by " .. m.author .. " loaded for " .. SP2.game.name .. "; camera cuts " ..
(cfg.enabled and "ON" or "OFF"))
write_diagnostic(ctx, VERSION .. " by " .. m.author .. " loaded for " .. SP2.game.name ..
"; player motion safeguard ready; camera cuts " .. (cfg.enabled and "ON" or "OFF"))
ctx.register("display_frame", m.display_frame)
ctx.register("overlay_on", m.overlay_on)
ctx.register("key_down", m.key_down)
ctx.register("context_reset", m.context_reset)
ctx.register("after_set_conditions", m.after_set_conditions)
end
return m
