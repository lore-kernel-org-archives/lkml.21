Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676446;
	b=KT7ktJ/wwuLh0MZL+jVm4QykzdVt0NbudwEPjTVHkGDfuawkHigPYKh9E+8dOWUzazig
	 fuVUsOEoYrIjV1qxFSbcPxjNWlIQgr71Gc73R+pNUe4FaKDKSqgdn90hdQUPtzIo81C7w
	 by9MrcTF8+eezapMp4F6h6LoRyt7EUYGll7ihGXarRkfl3pHs6qYMpJK8OEnbb8407hI5
	 RmZDtIHdsF4dqYSJa8oEXcZHfWczxouVkiz5iX206LR8j9HvQBum2UYGg5AmiaeL62wtT
	 /lYdG5ohTBLda+AyTBoy6ZQr4LLpwP/UBjbpng/GvbdjwH/fub+mxF2t7h+PnlSPdCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GGWLoWS2NhdA0CJzYqvjODYICix1nHnxYoC/du0HXrY=;
	b=m61krV6CAKIGtkBSSkV/n9Va35bV7z49ZNCWd3Npi1S7y92Ho1krLK0qvtiCrLWr0Dg+
	 qClV30vji5YJLXal01YdpG25u3Qc0v4QbZyh78FGH//UM5Nog4ffEULghjWs/L4QQlfz3
	 0UkgkWQyplHQhJ7P9/4mrOv4VOlmzwjbCsPhkdlZkDiBe3WGchAfarFM5y2oDJOh7H956
	 TT+8rlTiGfSdoRyIsSCQL0QDEpOYXLhMTDLA+tN6sP/3uQf0Zr86jnHQqVxr07lvniInk
	 vPkm6dD6a6uV8L/VqpqmsIqKJufsUTzOdKZxhbVgMtQBsLnngtihcNADKSh8qv6YaMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tJ6/8SPU";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E636B606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E636B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ6/8SPU
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so4530439c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676445; x=1797281245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GGWLoWS2NhdA0CJzYqvjODYICix1nHnxYoC/du0HXrY=;
        b=tJ6/8SPUOwyXVLATb1GiQo4OZPOcfUwhQmbINA4pQGnV8EgHYMrgIizxYGMVi3q1NC
         YOHw1veCn9qaSVM9Z/+hK39Kv6Tl+3CW9JfwyfgLgmrS9OBvW9cfjzSwU/fLVIl/rR8o
         /aCNdnHzo5pmTYQ1fJfsz9/hMmSySRHEGX2yCvoTAaHu32r+K0omJTqMZP7ZbBzehJ2v
         9ikjbC3Up0/Mf+tix45i/xPSOcftIpAs26qETMdqzuU+kRBZ1URPpVQ03BRKetxzcq69
         Ss9PBwGu22YNW4sTzN40et2TuVhiMfKC0pvLrZeR18PJw7Wqn8z6T7//JYmeNm+VzK4B
         2uPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676445; x=1797281245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GGWLoWS2NhdA0CJzYqvjODYICix1nHnxYoC/du0HXrY=;
        b=ASVXN1lrNnxKiirzhLmNQsotYl1azYB+GrS4ARW1zTZpRXVow1ewlMVeN0/siKS4nD
         puHzttLI38Fm3ImMMg0bowxKRwVswbO9CATVu9hKVo0TBleklMW6SMKjGXWKj4/0ezGc
         qXgvQ4/88P+Rpw/MbQf51rxwFUsCC+6mb5+2h2+agHQvr2XJ25LW8gZ+ny2R3qlUt4iT
         AdJ07sNYoOyiQRWue6XY/9FO7Lo0Fj0IP1xzkKon2KMHHRhla8P666M65kWW9qrvjlOW
         AOvN7gamzXSucqjqHI0V/nESV33TBGd4Qr8v8yvt+07gd0v2p5+OA51vwTUDvA6o2NcT
         j72Q==
X-Forwarded-Encrypted: i=1; AL+hErEezaRRo4WQdWDpSsa13RkrB4BwyIdWyqEWNFkzA06MABZ8ZmNDD8c0qsgbyw/KwMiVZy6I1IcOmGppIZs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SzaV3zROrO6NvcTm4Y6Y81YXYadLZbCOV1GgxGRGRzb0ODtWQ
	R338Z4253i+cD4bfEK32DCwvjvuM1mGppKl0S31K1da8EbPWFw00UTgR
X-Gm-Gg: AZFdTZdDZJGyb3EbQWSN+IFCcwYHfnmTlTSNpqMKpuuLxkrx/opMiJQBJ1ddJ+FMz1R
	8k917Rhmlmdxk6ZHVbgbfnzbLFVH07x4JWtCj1GAkSuH7lzHaxWGH4ZaVFPDGDkiiJLg8mkJmBP
	+g4HgggsK+XsFZd92NALwYcGi8eBCmjJ9F98+M2Jc3rU7UuymkaJ2KkqaH7by2oe6tQfcHCr9Ve
	/h2r0KiAyC5oNY0/3N274KcdKFL8zV8vOtFaJmnDVGkjhf8uduVJQpHV8A/NS1IibFmjtp5LhAz
	SSknfhw5hF3uddGOw4c0+t44aZX67c+vJVFiCGwwwQy3g6NgQghIsxNWXrdCXQEyd5reOfLL3hV
	ROjr9lvcPOqrSJJTx2DkAelnzj3TeGIdar8pV43Ifk1t8ZVmg+C4ugQkvz6TB9k84ee0TcUUj0y
	6Ya7uX8POuhHGw0XQM/IwunXH6a5O48YWL28gbW4zPI0z9IYUBQFUoMNuVNyq44zrCYko5fjOZc
	ooVIxE779AH+/3QXDaKaR6aTe7sNLlDVjfWVJvLUrrPkP8Co1XpqytWWS9tsh+n3/UCg4DFrnzo
	SomCcrQFcU6M2fiP0I5ycxUJAqMs9uPtbSMel5/0641k1d2XuZ5N7JkQwt115LZeNIWb9UxLDz/
	SpRaFHSyB7Vlbb8KVK/V1sIsi8QNGHLxFLal+iA2BpIIrWYY89OY4seUqryfPkWJ6eKKQ0AqWGE
	QKiLeG5TrXAU8xjow=
X-Received: by 2002:a05:701b:2507:b0:1b2:43ac:d3a3 with SMTP id a92af1059eb24-1b5d70f7034mr9986638c88.24.1796676444829;
        Mon, 07 Dec 2026 12:47:24 -0800 (PST)
Received: from flyingfox.tail3d542a.ts.net ([152.58.60.43])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm38330932c88.1.2026.12.07.12.47.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:47:24 -0800 (PST)
From: Vivek Kumar <vk092kumar@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Vivek Kumar <vk092kumar@gmail.com>
Subject: [PATCH v5] drm/msm/dp: allow eDP sinks without DP_SINK_COUNT
Date: Tue,  8 Dec 2026 02:17:10 +0530
Message-ID: <20261207204710.1137745-1-vk092kumar@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Some eDP sinks, especially fixed-format eDP-to-HDMI bridge chips with
no downstream AUX-capable panel behind them, do not report a non-zero
DP_SINK_COUNT even though they participate normally in DPCD capability
exchange and link training.

Treating sink_count == 0 as a permanent disconnect is valid for external
DisplayPort, but it breaks eDP probe/enable paths in
msm_dp_display_prepare_link().

Use drm_dp_read_sink_count_cap() in msm_dp_link_parse_sink_status_field()
and set link->sink_count to 1 when the capability is not available.

dp_panel.c has the same DP_SINK_COUNT read and is gated with
drm_dp_read_sink_count_cap().

Signed-off-by: Vivek Kumar <vk092kumar@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 18 +++++++++++++++--
 drivers/gpu/drm/msm/dp/dp_link.c    | 30 +++++++++++++++++++++--------
 drivers/gpu/drm/msm/dp/dp_link.h    |  5 ++++-
 drivers/gpu/drm/msm/dp/dp_panel.c   | 13 ++++++++++++-
 drivers/gpu/drm/msm/dp/dp_panel.h   |  1 +
 5 files changed, 55 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 4dcbd9b99d06..4468dcd125f3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -290,7 +290,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 			return -ETIMEDOUT;
 	}
 
-	msm_dp_link_process_request(dp->link);
+	msm_dp_link_process_request(dp->link, connector, dp->panel->dpcd,
+				    &dp->panel->desc);
 
 	if (!dp->msm_dp_display.is_edp)
 		drm_dp_set_subconnector_property(connector,
@@ -497,6 +498,8 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 
 static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 {
+	struct drm_dp_desc desc;
+	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u32 sink_request;
 	int rc = 0;
 
@@ -505,8 +508,19 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 			dp->msm_dp_display.connector_type,
 			dp->link->sink_count);
 
+	rc = drm_dp_read_dpcd_caps(dp->aux, dpcd);
+	if (rc) {
+		drm_dbg_dp(dp->drm_dev, "failed to read DPCD caps: %d\n", rc);
+		return rc;
+	}
+
+	rc = drm_dp_read_desc(dp->aux, &desc, drm_dp_is_branch(dpcd));
+	if (rc)
+		memset(&desc, 0, sizeof(desc));
+
 	/* check for any test request issued by sink */
-	rc = msm_dp_link_process_request(dp->link);
+	rc = msm_dp_link_process_request(dp->link, dp->msm_dp_display.connector,
+					 dpcd, &desc);
 	if (!rc) {
 		sink_request = dp->link->sink_request;
 		drm_dbg_dp(dp->drm_dev, "sink_request=%d\n", sink_request);
diff --git a/drivers/gpu/drm/msm/dp/dp_link.c b/drivers/gpu/drm/msm/dp/dp_link.c
index 34a91e194a12..1b609a8f705d 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.c
+++ b/drivers/gpu/drm/msm/dp/dp_link.c
@@ -715,17 +715,25 @@ static int msm_dp_link_parse_request(struct msm_dp_link_private *link)
 	return ret;
 }
 
-static int msm_dp_link_parse_sink_status_field(struct msm_dp_link_private *link)
+static int msm_dp_link_parse_sink_status_field(struct msm_dp_link_private *link,
+					       struct drm_connector *connector,
+					       const u8 *dpcd,
+					       const struct drm_dp_desc *desc)
 {
 	int ret;
 
 	link->prev_sink_count = link->msm_dp_link.sink_count;
-	ret = drm_dp_read_sink_count(link->aux);
-	if (ret < 0) {
-		DRM_ERROR("DP parse sink count failed\n");
-		return ret;
+
+	if (drm_dp_read_sink_count_cap(connector, dpcd, desc)) {
+		ret = drm_dp_read_sink_count(link->aux);
+		if (ret < 0) {
+			DRM_ERROR("DP parse sink count failed\n");
+			return ret;
+		}
+		link->msm_dp_link.sink_count = ret;
+	} else {
+		link->msm_dp_link.sink_count = 1;
 	}
-	link->msm_dp_link.sink_count = ret;
 
 	ret = drm_dp_dpcd_read_link_status(link->aux,
 					   link->link_status);
@@ -1025,12 +1033,18 @@ static void msm_dp_link_reset_data(struct msm_dp_link_private *link)
 /**
  * msm_dp_link_process_request() - handle HPD IRQ transition to HIGH
  * @msm_dp_link: pointer to link module data
+ * @connector: connector the sink is attached to
+ * @dpcd: receiver capability DPCD of the sink
+ * @desc: DP descriptor of the sink
  *
  * This function will handle the HPD IRQ state transitions from LOW to HIGH
  * (including cases when there are back to back HPD IRQ HIGH) indicating
  * the start of a new link training request or sink status update.
  */
-int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link)
+int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link,
+				struct drm_connector *connector,
+				const u8 *dpcd,
+				const struct drm_dp_desc *desc)
 {
 	int ret = 0;
 	struct msm_dp_link_private *link;
@@ -1044,7 +1058,7 @@ int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link)
 
 	msm_dp_link_reset_data(link);
 
-	ret = msm_dp_link_parse_sink_status_field(link);
+	ret = msm_dp_link_parse_sink_status_field(link, connector, dpcd, desc);
 	if (ret)
 		return ret;
 
diff --git a/drivers/gpu/drm/msm/dp/dp_link.h b/drivers/gpu/drm/msm/dp/dp_link.h
index 76125e9c07e9..8ca79577f821 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.h
+++ b/drivers/gpu/drm/msm/dp/dp_link.h
@@ -113,7 +113,10 @@ static inline u32 msm_dp_link_bit_depth_to_bpp(u32 tbd)
 
 void msm_dp_link_reset_phy_params_vx_px(struct msm_dp_link *msm_dp_link);
 u32 msm_dp_link_get_test_bits_depth(struct msm_dp_link *msm_dp_link, u32 bpp);
-int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link);
+int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link,
+				struct drm_connector *connector,
+				const u8 *dpcd,
+				const struct drm_dp_desc *desc);
 int msm_dp_link_get_colorimetry_config(struct msm_dp_link *msm_dp_link);
 int msm_dp_link_adjust_levels(struct msm_dp_link *msm_dp_link, u8 *link_status);
 bool msm_dp_link_send_test_response(struct msm_dp_link *msm_dp_link);
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index e76dad0f6663..72c861091dfa 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -252,6 +252,11 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel *msm_dp_panel,
 		return rc;
 	}
 
+	rc = drm_dp_read_desc(panel->aux, &msm_dp_panel->desc,
+			      drm_dp_is_branch(msm_dp_panel->dpcd));
+	if (rc)
+		memset(&msm_dp_panel->desc, 0, sizeof(msm_dp_panel->desc));
+
 	bw_code = drm_dp_link_rate_to_bw_code(msm_dp_panel->link_info.rate);
 	if (!is_link_rate_valid(bw_code) ||
 			!is_lane_count_valid(msm_dp_panel->link_info.num_lanes) ||
@@ -261,8 +266,14 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel *msm_dp_panel,
 		return -EINVAL;
 	}
 
-	if (drm_dp_is_branch(msm_dp_panel->dpcd)) {
+	if (drm_dp_read_sink_count_cap(connector, msm_dp_panel->dpcd,
+				       &msm_dp_panel->desc)) {
 		count = drm_dp_read_sink_count(panel->aux);
+		if (count < 0) {
+			DRM_ERROR("failed to read sink count: %d\n", count);
+			return count;
+		}
+
 		if (!count) {
 			panel->link->sink_count = 0;
 			return -ENOTCONN;
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 4519ac374220..e52847474f16 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -31,6 +31,7 @@ struct msm_dp_panel {
 	/* dpcd raw data */
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
+	struct drm_dp_desc desc;
 
 	struct msm_dp_link_info link_info;
 	struct drm_connector *connector;
-- 
2.56.1

