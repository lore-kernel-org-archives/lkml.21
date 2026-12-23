Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036634;
	b=saLsqyxapAkloc6RFOPeAnr70d8Jq2VwPO2RGIG2AaueWni4m6K0b0WENqJbKuEZ7qkg
	 Xyb6+QJUpFfr2k+iST8BITbEZXAjj0BxrXC+QHYptRR8gGqDpK+t2zmL6L5ZaEEjGqIgD
	 Yju/65Dqnit/LAVtMkSW8wxqMkKkSIPLJ8QfgoJnt8zp0zXcjKjb55ssL5VSYJ7l/5Yjn
	 nSQoyfM+0kTD3GZOiC9uYF5aaKjcTgVw6tHlCXMVgZAuKHk08a0YPPs25/gTLV7NLfJbB
	 mrupyh5ZYiz4dz/pJdrXsIs3g6tTsSdoUdeTcJRsGVVv4zQJpoonzTK1wTZDndMNIRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Eio1A3d3yB3s6thrv2YEYTZcfwHPD1UqLp3aMPLG3l8=;
	b=RK7X1z5rlchwZH13xzstIaFHBZXVU6qbghxGQKArWDYVE0GVJGH6/Nwihzbuw3EikPTB
	 U7doJhKd66G779Xe/149BFoNfPtEp+j5d90FwKTX23D++DiWqxqpgH6FJ1NdT+PUd0gjl
	 eLc8190I9JZ2plMKvzhmYQy6VLv5Ud3J82mbZtB12OuB/qQTRegMjgMJshfnOQ76A/ZEx
	 3Pv3nVJ3O8rfeIIvEZq7uWHDO4vTq0IyhE0yiwCLNYU86IYN4vWQCkZjdmiMZDzmgy0F/
	 xyYHcmuL1LooEeRJQuVcaChS2S3cP3kz5Ak72fYFadN8dXcUwvNSVqtEBNCMgBEotLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfyT5bmB;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A964606A33E
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A964606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfyT5bmB
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b91030a189so16856037b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798036632; x=1798641432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eio1A3d3yB3s6thrv2YEYTZcfwHPD1UqLp3aMPLG3l8=;
        b=XfyT5bmBrA6gCLgiChlBf+6aJwtYMXBAFaBNHjjDhxL9nwIhsVHNX4bKvbUkvmqcJx
         Ude8sHqjWPSD5/MsR8FFx7hy1zTW3HR1/wcgBFZSEYMN0dt9HUNQz47rIkDfS5OZz9Pr
         6RR2jfcdbde6PlS/Sgnipa+XGYNHFi9vm7jstf3aoZLc79sIEr7psHPrDpuTAAr9ZIDd
         UewCo4s+bOf+bDECLeLLEW14Di00A7Az2y8EQ/Lygli35S4pRNb7UT73eJiok8SyoBy0
         7h0UObhe6eqoxuH6fE3q6hEKZpg1iy5Swvww/uk3FH3Ro43/rZ/bZJCAqrO7+9UOwf1b
         fP2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036632; x=1798641432;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eio1A3d3yB3s6thrv2YEYTZcfwHPD1UqLp3aMPLG3l8=;
        b=qgnG0pOO7HZJ41Gh3nr0A+TInq1wLy5LTu9c9VvrevMEyg6o9Its3i8ywL/xNNRYdY
         mxjcI6kNBcnJdsT9Dmmt4CRmFj6pvnX69W72hKi2INLeDoceBSm56tM4SNdh+gF0/Yu+
         wQLV+LKWdFQrfF2lpqUsTSw/HvLu4m1YRaptK9PEzig7MeNnttFOXV9BffCwIh+3uQ0p
         bmGtX0NKdyglt4DyfoFCVO03YTAqb7K6UKuzoMN98lXJtSEiwXaqnIr38fyKD48qrmui
         GqqQpEGXpgQZWjOyiobVTPM6NeXqUKlnh+4e8NxzuKlOVqs+Jkra785Ljocpt28f6Y/A
         qF2A==
X-Forwarded-Encrypted: i=1; AL+hErFrkZPcn6Wqrf02aINE/ymviJFyDHI3hcavrz4wN+/8zWXYrxdKMJVhFD67yFLx+xeyA8QTsdHdIdKEJfw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyKkGmi7Jg8px3m7paKvgj3J94Lk3nbg0ExIOs9I9Pug2XFWAr
	fC9lPaJBuDUTCfieQX+q8+idQ5sisMZdNqJ+QOkK3WVjEVnZBMewBT6o
X-Gm-Gg: AZFdTZfFKryJLViEjVI4LCPzwpIEEKMXVCy9lRvxx4fPCZY6tIkJ945G/kmKKVrH2p7
	fDAH/bLSWG08JEWRun6l22W5wKNI6fp71gW/KY05edtMGLmvMApf/vR4zSWLgoopHHkhITPHs1Q
	hVOtQAa/9jWr/IDs8tc8QD5mQVYmRnG3qkuqKkdRqklskxmVFEiaRxLfPhjrvdMgtBwvbcqI3I2
	EnVcqFY10RQ3XTwZX2USBkF6d6+7jY1us7/fl1vKEzGXiPeXLCfItV66ibp21S18NLuRwYGDafR
	YMQOGdKJtQPW0e6gnb3lf1NpMjKIVTcN5cvcs7txziplsnkLhZ6Bpe4CozGg5qv+9wP1Rb4Lkq/
	fr+q7h1L2Q1s0Gj90iLOWK9B38NDvUZZXNDvKpid5J5z+0lDYKPhPjmLR9Vp1hIWRMe+Pb6wPrc
	uKUVhEcEZv8Tx8ohB9A8Xiqtx47Pnt292rxbLaPLBrW111WV3MnK7CmhbaiJ+sMC3r2dFUmCGZ4
	wECcCqJkkTzgf6qXCueyUZj0S+uZCcQHR+5xJygjcs/wqUnT5Z3+1nbq2SQCT6YmJX1wVTtf8/C
	A1DELI8f7X9HtyO1PcrSp+hZs89Y2ALryQnFS1VG/tbZd5HghPFI/eKaY8QePt2aIXpbk53paBl
	HVLgjc2Oho2z60UVs6NvzF1sDblFQ+/7ZASxUshCkr24fMlF3E+aXyCWmk5+49syb11cTstndRB
	knjkDXV0girNGNY1wRNA==
X-Received: by 2002:a05:690c:e3ec:b0:8b3:8c44:26df with SMTP id 00721157ae682-8b9192629demr23966557b3.34.1798036632411;
        Wed, 23 Dec 2026 06:37:12 -0800 (PST)
Received: from mac (c-174-61-102-217.hsd1.fl.comcast.net. [174.61.102.217])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b90024d6besm43047397b3.28.2026.12.23.06.37.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:37:12 -0800 (PST)
From: Alejandro Selin <alesel@gmail.com>
To: 
Cc: Alejandro Selin <alesel@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Subject: [PATCH] drm/dp: Add Dual-Link DVI quirk for Apple A1306 adapter
Date: Wed, 23 Dec 2026 09:36:56 -0500
Message-ID: <20261223143700.13272-1-alesel@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The Apple Mini DisplayPort to Dual-Link DVI adapter (A1306, OUI
00-10-fa, device ID "m2DVIa") sets DP_DETAILED_CAP_INFO_AVAILABLE in
DPCD 0x80 but leaves the max TMDS clock byte (DPCD 0x81) zeroed.
Consequently, drm_dp_downstream_max_tmds_clock() returns 0 and drivers
fall back to Single-Link DVI limits (165 MHz), pruning 2560x1440@60Hz
(241.5 MHz) modes.

Add DP_DPCD_QUIRK_DVI_DUAL_LINK for the Apple m2DVIa branch device so
drm_dp_downstream_max_tmds_clock() reports the 330 MHz Dual-Link DVI
limit.

Signed-off-by: Alejandro Selin <alesel@gmail.com>
---
 drivers/gpu/drm/display/drm_dp_helper.c | 15 +++++++++++++--
 drivers/gpu/drm/i915/display/intel_dp.c |  3 ++-
 include/drm/display/drm_dp_helper.h     | 11 ++++++++++-
 3 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_dp_helper.c b/drivers/gpu/drm/display/drm_dp_helper.c
index a2959db1d..4e313832d 100644
--- a/drivers/gpu/drm/display/drm_dp_helper.c
+++ b/drivers/gpu/drm/display/drm_dp_helper.c
@@ -1338,13 +1338,15 @@ EXPORT_SYMBOL(drm_dp_downstream_max_dotclock);
  * @dpcd: DisplayPort configuration data
  * @port_cap: port capabilities
  * @drm_edid: EDID
+ * @desc: Device descriptor filled by drm_dp_read_desc()
  *
  * Returns: HDMI/DVI downstream facing port max TMDS clock in kHz on success,
  * or 0 if max TMDS clock not defined
  */
 int drm_dp_downstream_max_tmds_clock(const u8 dpcd[DP_RECEIVER_CAP_SIZE],
 				     const u8 port_cap[4],
-				     const struct drm_edid *drm_edid)
+				     const struct drm_edid *drm_edid,
+				     const struct drm_dp_desc *desc)
 {
 	if (!drm_dp_is_branch(dpcd))
 		return 0;
@@ -1390,6 +1392,8 @@ int drm_dp_downstream_max_tmds_clock(const u8 dpcd[DP_RECEIVER_CAP_SIZE],
 	case DP_DS_PORT_TYPE_DVI:
 		if ((dpcd[DP_DOWNSTREAMPORT_PRESENT] & DP_DETAILED_CAP_INFO_AVAILABLE) == 0)
 			return 165000;
+		if (desc && drm_dp_has_quirk(desc, DP_DPCD_QUIRK_DVI_DUAL_LINK))
+			return 330000;
 		/* FIXME what to do about DVI dual link? */
 		return port_cap[1] * 2500;
 	default:
@@ -1675,6 +1679,7 @@ void drm_dp_downstream_debug(struct seq_file *m,
 {
 	bool detailed_cap_info = dpcd[DP_DOWNSTREAMPORT_PRESENT] &
 				 DP_DETAILED_CAP_INFO_AVAILABLE;
+	struct drm_dp_desc desc;
 	int clk;
 	int bpc;
 	char id[7];
@@ -1733,7 +1738,10 @@ void drm_dp_downstream_debug(struct seq_file *m,
 		if (clk > 0)
 			seq_printf(m, "\t\tMax dot clock: %d kHz\n", clk);
 
-		clk = drm_dp_downstream_max_tmds_clock(dpcd, port_cap, drm_edid);
+		if (drm_dp_read_desc(aux, &desc, true))
+			memset(&desc, 0, sizeof(desc));
+
+		clk = drm_dp_downstream_max_tmds_clock(dpcd, port_cap, drm_edid, &desc);
 		if (clk > 0)
 			seq_printf(m, "\t\tMax TMDS clock: %d kHz\n", clk);
 
@@ -2559,6 +2567,9 @@ static const struct dpcd_quirk dpcd_quirk_list[] = {
 	{ OUI(0x90, 0xCC, 0x24), DEVICE_ID('S', 'Y', 'N', 'A', 0x53, 0x22), true, BIT(DP_DPCD_QUIRK_DSC_THROUGHPUT_BPP_LIMIT) },
 	{ OUI(0x90, 0xCC, 0x24), DEVICE_ID('S', 'Y', 'N', 'A', 0x53, 0x31), true, BIT(DP_DPCD_QUIRK_DSC_THROUGHPUT_BPP_LIMIT) },
 	{ OUI(0x90, 0xCC, 0x24), DEVICE_ID('S', 'Y', 'N', 'A', 0x53, 0x33), true, BIT(DP_DPCD_QUIRK_DSC_THROUGHPUT_BPP_LIMIT) },
+	/* Apple Mini DisplayPort to Dual-Link DVI Adapter (A1306) leaves max TMDS clock 0 */
+	{ OUI(0x00, 0x10, 0xfa), DEVICE_ID('m', '2', 'D', 'V', 'I', 'a'), true,
+	  BIT(DP_DPCD_QUIRK_DVI_DUAL_LINK) },
 };
 
 #undef OUI
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 477419579..0ed2c5172 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -6178,7 +6178,8 @@ intel_dp_update_dfp(struct intel_dp *intel_dp,
 	intel_dp->dfp.max_tmds_clock =
 		drm_dp_downstream_max_tmds_clock(intel_dp->dpcd,
 						 intel_dp->downstream_ports,
-						 drm_edid);
+						 drm_edid,
+						 &intel_dp->desc);
 
 	intel_dp->dfp.pcon_max_frl_bw =
 		drm_dp_get_pcon_max_frl_bw(intel_dp->dpcd,
diff --git a/include/drm/display/drm_dp_helper.h b/include/drm/display/drm_dp_helper.h
index 5b05a7fbe..769ffbe85 100644
--- a/include/drm/display/drm_dp_helper.h
+++ b/include/drm/display/drm_dp_helper.h
@@ -350,6 +350,7 @@ struct drm_dp_aux_msg {
 
 struct cec_adapter;
 struct drm_connector;
+struct drm_dp_desc;
 struct drm_edid;
 
 /**
@@ -729,7 +730,8 @@ int drm_dp_downstream_max_dotclock(const u8 dpcd[DP_RECEIVER_CAP_SIZE],
 				   const u8 port_cap[4]);
 int drm_dp_downstream_max_tmds_clock(const u8 dpcd[DP_RECEIVER_CAP_SIZE],
 				     const u8 port_cap[4],
-				     const struct drm_edid *drm_edid);
+				     const struct drm_edid *drm_edid,
+				     const struct drm_dp_desc *desc);
 int drm_dp_downstream_min_tmds_clock(const u8 dpcd[DP_RECEIVER_CAP_SIZE],
 				     const u8 port_cap[4],
 				     const struct drm_edid *drm_edid);
@@ -870,6 +872,13 @@ enum drm_dp_quirk {
 	 * specific DSC pixel throughput.
 	 */
 	DP_DPCD_QUIRK_DSC_THROUGHPUT_BPP_LIMIT,
+	/**
+	 * @DP_DPCD_QUIRK_DVI_DUAL_LINK:
+	 *
+	 * The branch device is a Dual-Link DVI adapter capable of 330 MHz TMDS
+	 * clock despite reporting 0 in its max TMDS clock DPCD capability byte.
+	 */
+	DP_DPCD_QUIRK_DVI_DUAL_LINK,
 };
 
 /**
-- 
2.98.0

