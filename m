Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818950;
	b=KKlaYxcmA3A/CNMX+WmbmAzEz3afeqgYc7ng3lvwIMSNkTWlyVDpFATDLIeWpjMuT1J3
	 zOfH6vloa1X4pcrOFSjk/W5zMlVRfYCGpzX8v0BF0Fz95Vd59qlHTLbJpswJUVz0rXkxq
	 B3ogIkx7Ho+SALt+ZQftiqsINXMez5DgcNUBG5t1DU8u9W2c3d8cPNvDuIWbiAsMAA8eQ
	 bPA+G/7VX0IwXqmp0s38mr3SlbVfmOi87Sy7NmVyopL4Ecd2ZY1KLTMDXqJaRs2y9Fonw
	 URlrbRDKLNkWNu9/8GQh/xnApsXJULdQ/V0dlW+vYeRED7stYqoIk8dO7ZAZcqshPVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vh/wIkuTpU50zdZ7Kbc2xQrDMP1seuhnYGHI84An8dE=;
	b=WY2MKnry6BgIQRLEgS1emIm1jO900nbPivmonwQt+Za1C3Iw4IqYzxrtWDiZqsmvxLta
	 a8s+TQnn7fzKQ7MKLrEWQiXpnkYyDioa3+8Wr3i3R2XvHjhkr0DcSY2jCPM1m4Vc2fYEn
	 nKtAAGqCs1cO7o+nVcKCwavxP2qrekwSbPSKb+z+vAJZp+M6XRZHNmTc+LGnnCEUCRiXV
	 5wI+zNZ2bDaLsoNyCVyLpqfIsXLVMxq9r1NBIdIjbEOAMCJEvJrOL3lg9sVGptgX11Xl4
	 00wPad8mwkC2vm6p5Hxl1EQT5eHb/OEaoWtx/ZCgqT4VSOY9DmGzcn4nUXeCa6HqV1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KEYJuHT/";
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A79606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13A79606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEYJuHT/
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-949657a20d7so62655085a.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818948; x=1797423748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vh/wIkuTpU50zdZ7Kbc2xQrDMP1seuhnYGHI84An8dE=;
        b=KEYJuHT/SrxfU8k77PQZNwEQUvAcc7AgmzjvE/7jYyflU4NKMmoJl6yq1nueksPd8t
         vHKdl0G3qUfhNQgsqvsUwuMvXJ6JgG7VmbzQBvmLUR/u5HYAj2BGPdanwUw6rb3d4CUo
         i6HQ3EBEglv6RiTKuEsOC/alMS3ey7krNukoJ0vBnzKq0wEd13/IFgFow0I/p/IPBKoq
         7WS1ZBgS2Tiit78OfVN0xPcM6lnIfCL5LpU/5XX8lKRESvxRUbxVDZJpVKLh1mAxoqRQ
         Xvs3imSh3KwFmj1CV/05NhImf+ZUdWdSdeYj2vskEk5gPvaeDWmS1Ahe/jNA9cTQFCT1
         S1MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818948; x=1797423748;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vh/wIkuTpU50zdZ7Kbc2xQrDMP1seuhnYGHI84An8dE=;
        b=JMNsy2tNXa0rs7W2GdIx7z6A//1Cjmk9mo+7ZyjFNBBN+zba/7Zt7VAKS5v0XSDKgm
         bWpivF6xg4qNbzCT8QlkGlfrpEh4yG34V0j+TdiEwCK2DBkoC+BP3WdXiJPnjDNnssQj
         pcQi2AEnClzvycVJ/cQE1P75o736HT+6ZWepvjWz4evdFBTHwF9uSDagiM9Ab5o+LOev
         NU21cvMEs7a1TR/hbYHh2vxh8tDW69td1/KE/pHjnMgs6Q2OdThHHFaFsYmNhe4ly8JE
         LFWtyyVYcAhXOe9C6fv/gEjMXhxQORPG9Jmd1sYqih4Q3OaMmkmau6Zu0B7GtnhioM8B
         pWkQ==
X-Forwarded-Encrypted: i=1; AL+hErH7ctEOeoZ7QOVlDG+AuOYXRpZEz3AVjYgMBQ5VvttH5H6lR6JD9QGB8cz12WAwaBRB22QUh4Y95ifmD2U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Fs4pyNCH8K4eKWt5pT48hVQyTe7LK6AjDbHixLwdfoaDjFmwR
	hGUpiL9NufgZzeX8yMa0Zn2hPIS6cqf0lkiaUbAG4SwgYodsA5EqqBPU
X-Gm-Gg: AZFdTZe//OluaBlkTGNQrfW32OFXaHrhPYswzHMxv/fDZnQpL+TLMkk7nkpFtqyQBZg
	yB78lsVGCkcy58aBWDKJLMgB4zRzne119xsB0AjvxQF9kATUlDGFQ4/O5wckqOdNoC8xgAxyUos
	V1BNuFYi0OeW95yVEO2G9EO6t983jSgtyXtPEl+k3/zsP0V6ON27LliUzOudwtuQbzKQGdV/Nfr
	no42WRPNbJXN9CghbNbuPujO79gmAAqsCGomsVEatvfydX0q8miMAKjq61ORBGGDTUp/4lXQOPK
	3tIZw4Z9vSkb+3tZjlDRGOAiVG7ndR7q2Zk7ar3Vs9MkDLThT+ytaYNBc0OljjTTcTYXd7yTG5N
	4XM+G1G6zcp7RDY1GqcB9vnr/lyCaSoS6kUXs3KborE0xcOlA9ucr9l7dvpLhxLyLZn5DEwh7wC
	z/wCpH0SPN/wpQgHW/oKKYW7RDY4YVGrpwTbeaXmEEjyyqsigwAD46xsnETnr9nVR7CLZSi9ZDs
	/qF/0c/wmzQ17nCydAnshH3P9EKehuq8gBvLFmN16GWrJG8sktz2GbIheYClf4XuJhJGiHi6QmG
	wZgpPOr1H4P+MckBrPuVN0iSrH2u03aGSTt8CUAnlCIZEWazfqskjxKKP07YrDiUI+nR54S7jg9
	lwdWfFaT1m6Y/gdMAyiI5662aLEQfxEmiOzcVLWyXQTeNfcw8f4HogCk9Vy+hUrAV+RE5Bsp4Ns
	HOTIwLxyM6EueS/VBJ80ahbimWg+ljjsHKFDBGaenaEdq3TfWomLUgxdcySUG0Ddj/H4ZYupdgh
	s1pDDjKayUSHiBlArZ6AItXBFeA1vkoHkYPfyxR8AeGOQ==
X-Received: by 2002:a05:620a:1a1f:b0:949:7fc8:c71a with SMTP id af79cd13be357-94ac2ccbe65mr419924985a.3.1796818947880;
        Wed, 09 Dec 2026 04:22:27 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:75fe:a534:bbc2:8c07])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac442d3f5sm166606285a.21.2026.12.09.04.22.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:22:27 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/msm/dp: retry eDP link training when no fallback can carry the mode
Date: Wed,  9 Dec 2026 07:22:26 -0500
Message-ID: <20261209122226.85817-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When link training fails, msm_dp_ctrl_on_link() lowers the link rate or
lane count and trains again, without checking that the reduced link can
still carry the current mode.

On the ASUS Zenbook A16, channel equalization at 4 lanes x HBR2 fails on
some DPMS wakes. The 2-lane retry trains but can't carry the 2880x1800
mode (17.03 Gbps needed, 8.64 Gbps available), so the panel stays dark
while userspace sees the output as on.

For eDP, check the reduced link against the current mode and its bpp,
with the formula from msm_dp_display_mode_valid(). Lower rates at this
lane count only lose bandwidth, and dropping lanes restores the maximum
rate, so if neither the reduced link nor half its lanes at the maximum
rate can carry the mode, no later fallback can. Then retry at the
previous parameters, if they can carry the mode, as i915 does for eDP.
Other fallbacks, and external DisplayPort, are unchanged.

Tested with 100 DPMS off/on cycles. Without this patch, channel
equalization failed on 6-7% of wakes and each failure left the panel
dark. With it, 13 of 107 link bring-ups needed a retry; all came up at
4 lanes x HBR2, 10 after one retry and 3 after two.

Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
---
Changes in v2:
- Spell the 8 as BITS_PER_BYTE and note the units (Konrad)
- Reword the comment, which wrongly said an eDP panel has one mode
  (Konrad)
- Retry the previous link only when it can carry the mode and no later
  fallback can, so eDP still falls back to fewer lanes when that fits
- New subject: v2 retries rather than refusing every short fallback
- Drop the panel->connector NULL check; msm_dp_modeset_init() sets it
- Debug message: report the parameters being kept
- Retested on a v7.3.6-based tree: 100 DPMS cycles, no dark wakes
- Link to v1: https://lore.kernel.org/all/20261115000021.78869-1-jesse.casco@gmail.com/

 drivers/gpu/drm/msm/dp/dp_ctrl.c | 37 ++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index abd3dcd..f285e7a 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -1587,6 +1587,16 @@ static int msm_dp_ctrl_link_rate_down_shift(struct msm_dp_ctrl_private *ctrl)
 	return ret;
 }
 
+static bool msm_dp_ctrl_link_fits_mode(struct msm_dp_panel *panel,
+				       unsigned long pixel_rate,
+				       unsigned int rate,
+				       unsigned int num_lanes)
+{
+	/* After 8b/10b, rate * num_lanes is the payload rate in kB/s */
+	return (u64)pixel_rate * panel->msm_dp_mode.bpp <=
+	       (u64)num_lanes * rate * BITS_PER_BYTE;
+}
+
 static int msm_dp_ctrl_link_lane_down_shift(struct msm_dp_ctrl_private *ctrl,
 					    struct msm_dp_panel *panel)
 {
@@ -2383,6 +2393,10 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	struct msm_dp_ctrl_private *ctrl;
 	u32 rate;
 	int link_train_max_retries = 5;
+	bool is_edp = panel->connector->connector_type ==
+		      DRM_MODE_CONNECTOR_eDP;
+	struct msm_dp_link_info *params;
+	struct msm_dp_link_info prev_params;
 	u32 const phy_cts_pixel_clk_khz = 148500;
 	u8 link_status[DP_LINK_STATUS_SIZE];
 	unsigned int training_step;
@@ -2392,6 +2406,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 		return -EINVAL;
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
+	params = &ctrl->link->link_params;
 
 	rate = panel->link_info.rate;
 	pixel_rate = panel->msm_dp_mode.drm_mode.clock;
@@ -2420,6 +2435,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 		return rc;
 
 	while (--link_train_max_retries) {
+		prev_params = *params;
 		training_step = DP_TRAINING_NONE;
 		rc = msm_dp_ctrl_setup_main_link(ctrl, panel, &training_step);
 		if (rc == 0) {
@@ -2472,6 +2488,27 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
 		}
 
+		/*
+		 * A reduced link that can't carry the mode may still train, but
+		 * it leaves an eDP panel dark. Lower rates at this lane count
+		 * only lose bandwidth, and dropping lanes restores the maximum
+		 * rate, so if neither can carry the mode, retry the previous
+		 * link when it can.
+		 */
+		if (is_edp &&
+		    msm_dp_ctrl_link_fits_mode(panel, pixel_rate, prev_params.rate,
+					       prev_params.num_lanes) &&
+		    !msm_dp_ctrl_link_fits_mode(panel, pixel_rate, params->rate,
+						params->num_lanes) &&
+		    !msm_dp_ctrl_link_fits_mode(panel, pixel_rate,
+						panel->link_info.rate,
+						params->num_lanes / 2)) {
+			*params = prev_params;
+			drm_dbg_dp(ctrl->drm_dev,
+				   "no fallback can carry the mode, keeping rate=%u num_lanes=%u\n",
+				   params->rate, params->num_lanes);
+		}
+
 		rc = msm_dp_ctrl_reinitialize_mainlink(ctrl, panel);
 		if (rc) {
 			DRM_ERROR("Failed to reinitialize mainlink. rc=%d\n", rc);

base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.56.0

