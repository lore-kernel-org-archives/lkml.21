Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710897;
	b=em3veK8R49TTlhwNOERXaw4/ECmZNReUWDhXI0070QWh/RBMzuRWRMe5EvPvvBglWnKv
	 AUtSSPk3bjqBndrOGH99Sc307MaOAxDBhAx41PsKYSFVBGPS6/rAbIocP25W8CTFzGQIK
	 ok2wKITamWdT0KVKOW9EKdFGcgMHNH79o42JtBH5F2tJDZAprmIxoi9dmgkmQGDNoxAsQ
	 LTbY2/imb8zi2sbb4WU96IGq2HElUF00EB4DYcWDlkBF3P0edBwTw4XleIDHX00rBQUsc
	 NWjoSAKwK2ZLsChn537VmsPXoCxNJCQK9OnpD8wBISrDcTcbk+TldePHjcwaWbKJ3hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710897;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=+fjtynFmvHxcK8oOeQLM8IRlqx+QR66ALFDys1yezKo=;
	b=UMLm0tWoEr3V+Hczdp4tb6/3BLFqx438bJUe5se9C++0cTWpXM+GdUCcf0pVXhrcJZXa
	 BVzClni9cdgGSQ8YY637dQUpzDagl88B0UpLl4sBr3p8N6pOiGbiFJ09CgDOj9gjXZtUl
	 7RHnyeygr8bTbXjTCh7zyY10WNoYXA+6dvxgLibMV8Q++LZAGu92NdnfC1vCc/QfvuSTQ
	 a2IORLisLxNkv0yHDI9WG2DrAuBcFZegciPthOGreHzbdc/nG25EEC9cBXREybrolvDOz
	 ucJU2ktKU8Y12x6cJkfWY/bQlIE5ZiW4rbp7MACSSlhsJsusszNGJwTm57XV/OOk1Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seaslug.moe;
	spf=pass smtp.mailfrom=rsend.seaslug.moe;
	dkim=pass header.d=seaslug.moe header.i=@seaslug.moe header.a=rsa-sha256 header.s=resend header.b=MW7URZ+N;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=NOrjAu+1;
	arc=none smtp.remote-ip=23.251.234.59
Received: from e234-59.smtp-out.ap-northeast-1.amazonses.com (e234-59.smtp-out.ap-northeast-1.amazonses.com [23.251.234.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AFD606A32F;
	Tue,  8 Dec 2026 06:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11AFD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seaslug.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.seaslug.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=seaslug.moe header.i=@seaslug.moe header.a=rsa-sha256 header.s=resend header.b=MW7URZ+N;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=NOrjAu+1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=seaslug.moe; t=1796710895;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=fcLjs+tczssLIOkHzbkWN/MKFKD5cqxlIOezzu+Nfrs=;
	b=MW7URZ+NNXPJiyyK/h9amrMVp0mtvsBOdaG68XugeL6MqLwpi85VX/2PmBBY2ZIS
	4mxTb7tjAyF4aKdabdf3Z0IxuE7gaO/ARcp5a5xMaSWQvSYBbWIBFHUItgqbnIig81D
	hGo+t2G1wcttIZlcVpWFi3veJQEeKdAno9BtyGLM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796710895;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=fcLjs+tczssLIOkHzbkWN/MKFKD5cqxlIOezzu+Nfrs=;
	b=NOrjAu+18NUGnwRuaKSju08jj/JwtJEdVR/xbMuWuffEykBWpovznbSBgVPKRB+K
	pDM2P1DxT/gkmI22RXX33SjhPzAIhv4AWrYoQEalKB3UpeCP7R4tkw2UO8RmvpOkSs+
	PHn0QNuM3/0395cZMuE/NzPPELoMzEHZRnCwMZ6k=
In-Reply-To:
 <010601a253b3b57c-f55727b2-0937-438c-be4f-fe6ee602b16b-000000@ap-northeast-1.amazonses.com>
References:
 <010601a253b3b57c-f55727b2-0937-438c-be4f-fe6ee602b16b-000000@ap-northeast-1.amazonses.com>
From: Jiekai He <i@seaslug.moe>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org
Cc: abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run, 
	marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] drm/msm/dpu: start only the master INTF timing engine
 for C-PHY dual-DSI
Message-ID: <010601a254508f78-fd031936-b165-4b2a-ad35-7163b036d753-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 8 Dec 2026 06:21:35 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.ZNuWYJTX3AC0+KBOptCLUmfpt7SHI3IHQOkB5LcUBhBP6cY5WSpWElQ2N5/Rm+HvriE3mnDhS+CVg02tsA3KAKkClMNixvejJkY0vVdjLtRJQuD2EBZHHHT1rD84raItQTVO4CxeNwLsHKoTx4hYfcdB/UVTn0LeTis7osgztBXJRrMsmYLNe50eLAKwP82x:1.ap-northeast-1.tL27A1JIpKR2Y51a8BkHZBekDcSR82jwOhKrSwgRw2U=:AmazonSES
X-SES-Outgoing: 2026.12.08-23.251.234.59

The DPU starts one INTF timing engine per physical encoder in
dpu_encoder_kickoff(). For a bonded dual-DSI display that gives the
slave INTF a start of its own, although the two INTFs are driven as a
single split display: dpu_encoder_helper_split_config() already programs
the split-display registers, and the commit is confirmed through the
master's vblank only, since dpu_encoder_phys_vid_wait_for_commit_done()
returns early for the slave. The downstream implementation enables the
timing engine on the master only.

On C-PHY this difference matters. There =
is no forwarded clock lane: each
receiver recovers its clock from its own =
data stream, so the two links
share no receiver-side timebase and the phase=
 between them is set by
when each stream starts. Starting both engines =
independently leaves that
phase to chance on every start. On the panel used=
 here the symptom is
one half vertically blurred while still live and the =
other stuck on a
stale frame, consistent with a phase error between the two=
 links.

Enable the timing engine on the master only, and only for a C-PHY =
bonded
dual-DSI display in video mode, the configuration where the problem =
was
observed and the only one that could be tested here: no D-PHY dual-DSI
hardware was available. D-PHY dual-DSI and the single-link case keep
starting both engines as before.

Tested on a Lenovo TB-9707F (SM8250) with=
 a Novatek NT36523 C-PHY bonded
dual-DSI panel in video mode: both halves =
render correctly, the CRTC
reports two 800x2560 mixers and a rising frame =
count, dmesg shows no DPU
errors, and the trace shows a single INTF =
timing-engine enable per
cycle, on the master. The slave half keeps =
rendering although its timing
engine is never enabled. The intermittent =
corruption that motivated this
change did not reproduce during the test =
window.

Link: https://github.com/LineageOS/android_kernel_samsung_sm8250/b=
lob/lineage-24.0/techpack/display/msm/sde/sde_encoder_phys_vid.=
c#L1179-L1190
Signed-off-by: Jiekai He <i@seaslug.moe>
---
Changes in v3:
- Drop what was unnecessary: the INTF_REG_SPLIT_LINK write, the
  split_link_en carrier and the command-mode clearing. That register
  belongs to the DSI split-link topology (one controller driving two
  sublinks, remapped INTF_MUX), not to a two-INTF bonded display, and a
  build without the write renders correctly on the same panel.
- Keep the change scoped to C-PHY bonded dual-DSI instead of applying it
  to every bonded dual-DSI encoder, because no D-PHY dual-DSI hardware is
  available to test. This is a limit of what was verified, not a claim
  that D-PHY does not need it.
- Read the C-PHY mode through a dpu_encoder =
accessor. struct
  dpu_encoder_virt is private to dpu_encoder.c, so =
dereferencing it from
  dpu_encoder_phys_vid.c does not build.
- Report what was measured on this revision instead of what was measured
  with an earlier one.
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c   |=
 11 +++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h   |  4 ++++
 .../drm/msm/disp/dpu1/dpu_encoder_phys_vid.c  | 19 ++++++++++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c       |  1 +
 drivers/gpu/drm/msm/dsi/dsi.c                 |  5 +++++
 drivers/gpu/drm/msm/dsi/dsi.h                 |  1 +
 drivers/gpu/drm/msm/dsi/dsi_host.c            |  7 +++++++
 drivers/gpu/drm/msm/msm_drv.h                 |  5 +++++
 8 files changed, 52 insertions(+), 1 deletion(-)

diff --git =
a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dp=
u1/dpu_encoder.c
index 1f20695f8..9d78afd00 100644
--- =
a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/dis=
p/dpu1/dpu_encoder.c
@@ -291,6 +291,17 @@ bool dpu_encoder_is_widebus_enabl=
ed(const struct drm_encoder *drm_enc)
 	return false;
 }
=20
+/**
+ * dpu_encoder_is_cphy - return true if the encoder drives a C-PHY DSI =
link
+ * @drm_enc:    Pointer to previously created drm encoder structure
+ */
+bool dpu_encoder_is_cphy(const struct drm_encoder *drm_enc)
+{
+	const struct dpu_encoder_virt *dpu_enc =3D to_dpu_encoder_virt(drm_enc);
+
+	return dpu_enc->disp_info.is_cphy;
+}
+
 /**
  * =
dpu_encoder_is_dsc_enabled - indicate whether dsc is enabled
  *				for the encoder.
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_enco=
der.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
index 4942097e7..e172dba7c 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_e=
ncoder.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
@@ -28,6 +28,7 @@
  * @h_tile_instance:    Controller instance used per =
tile. Number of elements is
  *                      based on =
num_of_h_tiles
  * @is_cmd_mode		Boolean to indicate if the CMD mode is =
requested
+ * @is_cphy:		Whether the DSI link is C-PHY (one timing-engine =
start)
  * @vsync_source:	Source of the TE signal for DSI CMD devices
  */
 struct msm_display_info {
@@ -35,6 +36,7 @@ struct msm_display_info {
 	uint32_t num_of_h_tiles;
 	uint32_t h_tile_instance[MAX_H_TILES_PER_DISPL=
AY];
 	bool is_cmd_mode;
+	bool is_cphy;
 	enum dpu_vsync_source =
vsync_source;
 };
=20
@@ -72,6 +74,8 @@ int dpu_encoder_get_vsync_count(str=
uct drm_encoder *drm_enc);
=20
 bool dpu_encoder_is_widebus_enabled(const =
struct drm_encoder *drm_enc);
=20
+bool dpu_encoder_is_cphy(const struct =
drm_encoder *drm_enc);
+
 bool dpu_encoder_is_dsc_enabled(const struct =
drm_encoder *drm_enc);
=20
 int dpu_encoder_get_crc_values_cnt(const struct=
 drm_encoder *drm_enc);
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_enco=
der_phys_vid.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
index ba810f26e..e60ccde85 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_e=
ncoder_phys_vid.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.=
c
@@ -254,6 +254,21 @@ static void programmable_fetch_config(struct =
dpu_encoder_phys *phys_enc,
 	spin_unlock_irqrestore(phys_enc->enc_spinlock=
, lock_flags);
 }
=20
+/*
+ * On C-PHY the two links share a frequency but =
not a phase: each receiver
+ * recovers its clock from its own stream, so =
the phase between the two
+ * links is set by when each stream starts. Only=
 the master may start its
+ * INTF timing engine then; the slave keeps the =
split-display programming
+ * and derives its timing from the master.
+ */
+static bool dpu_encoder_phys_vid_single_start(
+		struct dpu_encoder_phys =
*phys_enc)
+{
+	return phys_enc->split_role !=3D ENC_ROLE_SOLO &&
+	       dpu_encoder_is_cphy(phys_enc->parent) &&
+	       =
phys_enc->intf_mode =3D=3D INTF_MODE_VIDEO;
+}
+
 static void =
dpu_encoder_phys_vid_setup_timing_engine(
 		struct dpu_encoder_phys =
*phys_enc)
 {
@@ -662,7 +677,9 @@ static void dpu_encoder_phys_vid_handle_p=
ost_kickoff(
 		trace_dpu_enc_phys_vid_post_kickoff(DRMID(phys_enc->parent)=
,
 				    phys_enc->hw_intf->idx - INTF_0);
 		spin_lock_irqsave(phys_enc-=
>enc_spinlock, lock_flags);
-		phys_enc->hw_intf->ops.=
enable_timing(phys_enc->hw_intf, 1);
+		if (!dpu_encoder_phys_vid_single_st=
art(phys_enc) ||
+		    dpu_encoder_phys_vid_is_master(phys_enc))
+			phys_enc->hw_intf->ops.enable_timing(phys_enc->hw_intf, 1);
 		spin_unlock_irqrestore(phys_enc->enc_spinlock, lock_flags);
 		phys_enc->enable_state =3D DPU_ENC_ENABLED;
 	}
diff --git =
a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/d=
pu_kms.c
index da3556eb6..f47c0a748 100644
--- a/drivers/gpu/drm/msm/disp/d=
pu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -614,6 +614,7 @@ static int _dpu_kms_initialize_dsi(struct drm_device =
*dev,
 			info.h_tile_instance[info.num_of_h_tiles++] =3D other;
=20
 		info.is_cmd_mode =3D msm_dsi_is_cmd_mode(priv->kms->dsi[i]);
+		info.is_cphy =3D msm_dsi_is_cphy(priv->kms->dsi[i]);
=20
 		rc =3D dpu_kms_dsi_set_te_source(&info, priv->kms->dsi[i]);
 		if (rc) {
diff --git a/drivers/gpu/drm/msm/dsi/dsi.c b/drivers/gpu/drm/msm/dsi/dsi.c
index 3c9f01ed6..4b82f13bb 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.c
+++ b/drivers/gpu/drm/msm/dsi/dsi.c
@@ -12,6 +12,11 @@ bool =
msm_dsi_is_cmd_mode(struct msm_dsi *msm_dsi)
 	return !(host_flags & =
MIPI_DSI_MODE_VIDEO);
 }
=20
+bool msm_dsi_is_cphy(struct msm_dsi *msm_dsi)
+{
+	return msm_dsi_host_is_cphy(msm_dsi->host);
+}
+
 struct drm_dsc_config *msm_dsi_get_dsc_config(struct msm_dsi *msm_dsi)
 {
 	return msm_dsi_host_get_dsc_config(msm_dsi->host);
diff --git a/drivers/gpu/drm/msm/dsi/dsi.h b/drivers/gpu/drm/msm/dsi/dsi.h
index 93c028a12..ce993faf1 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.h
+++ b/drivers/gpu/drm/msm/dsi/dsi.h
@@ -123,6 +123,7 @@ void =
msm_dsi_host_snapshot(struct msm_disp_state *disp_state, struct mipi_dsi_ho
 void msm_dsi_host_test_pattern_en(struct mipi_dsi_host *host);
 struct drm_dsc_config *msm_dsi_host_get_dsc_config(struct mipi_dsi_host =
*host);
 bool msm_dsi_host_is_wide_bus_enabled(struct mipi_dsi_host *host);
+bool msm_dsi_host_is_cphy(struct mipi_dsi_host *host);
=20
 /* dsi phy */
 struct msm_dsi_phy;
diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c =
b/drivers/gpu/drm/msm/dsi/dsi_host.c
index b292dfd26..c4f2937a8 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_=
host.c
@@ -808,6 +808,13 @@ static bool msm_dsi_host_version_geq(struct =
msm_dsi_host *msm_host,
 	       msm_host->cfg_hnd->minor >=3D minor);
 }
=20
+bool msm_dsi_host_is_cphy(struct mipi_dsi_host *host)
+{
+	struct msm_dsi_host *msm_host =3D to_msm_dsi_host(host);
+
+	return msm_host->cphy_mode;
+}
+
 bool msm_dsi_host_is_wide_bus_enabled(s=
truct mipi_dsi_host *host)
 {
 	struct msm_dsi_host *msm_host =3D =
to_msm_dsi_host(host);
diff --git a/drivers/gpu/drm/msm/msm_drv.h =
b/drivers/gpu/drm/msm/msm_drv.h
index eb4bbae85..257b73402 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -300,6 +300,7 @@ void msm_dsi_snapshot(struct msm_disp_state *disp_state=
, struct msm_dsi *msm_dsi
 bool msm_dsi_is_cmd_mode(struct msm_dsi =
*msm_dsi);
 bool msm_dsi_is_bonded_dsi(struct msm_dsi *msm_dsi);
 bool msm_dsi_is_master_dsi(struct msm_dsi *msm_dsi);
+bool msm_dsi_is_cphy(struct msm_dsi *msm_dsi);
 bool =
msm_dsi_wide_bus_enabled(struct msm_dsi *msm_dsi);
 struct drm_dsc_config =
*msm_dsi_get_dsc_config(struct msm_dsi *msm_dsi);
 const char =
*msm_dsi_get_te_source(struct msm_dsi *msm_dsi);
@@ -331,6 +332,10 @@ =
static inline bool msm_dsi_is_master_dsi(struct msm_dsi *msm_dsi)
 {
 	return false;
 }
+static inline bool msm_dsi_is_cphy(struct msm_dsi =
*msm_dsi)
+{
+	return false;
+}
 static inline bool =
msm_dsi_wide_bus_enabled(struct msm_dsi *msm_dsi)
 {
 	return false;
--=20
2.47.3


