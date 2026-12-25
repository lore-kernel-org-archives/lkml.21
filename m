Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241122;
	b=3AHCONH32t+GbQlaR4vyZU0QQbOdOTkKlwfM/fgMrxXsTe9O6pL2MqHAHggLBDN2oHg5
	 vWqRZsjXWvXgCwt9FCORmf/3m9Sr5W2koFjCsBum9zZxWMI36d01Ge40oCO5bXc22g04p
	 lGd6Y+h66EsFHcAddeof/lGQin9vM2LQtwywN3ugRxqChivaQF92QfXkOdOXb+BHyeQL9
	 aCVfNJUCal7rU/LKGiqqv5MH0nOHI+Q/+IJRPFjyZJxBLYzhRCHzAjrHfsjF56ddBAbma
	 LIygZxcjirBXYmYjBnQxMcUvo8rTg6efHwAgzqwfl+U11az7dO0PU2FxjbKW3R4MUTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tYQU7X/Hj15Caqx0bOVD+mtzpjJPByf0SbGdL83uto4=;
	b=fAyA5D/8tZx7jhTf3dgDgoV0MWTiN0a/jqdx9DEOxC+R/n9P9S5JLLf+PzPgvghe1Yto
	 neDA45d4E+M+IR8dZ1hgvYmMjdJUlnTQD903A89S5Qn7KEs2Onw1S4UbjIeD6ffo7Syum
	 noqqNnXh/eB1rzvMEdBgiNHXpHHvPRRgU46cv9XWF7y7ZoLr4qepln9qwfPWvSf9F/pbb
	 aA21tobKnQDWl7I9+BXNKN5ZnVwdBwhDG/Eo7vWov+8jgVgL8bsEUUzm5VnKKMJvOIoXl
	 iv/e05n5aR3va6QzJ2u/nvZzGOlqj9PnkOh8ujhFP/95Nj1irGaT8uEki3/hHp7v0uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fq/7V7yh";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499D3606A329
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 499D3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fq/7V7yh
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so2342015f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241121; x=1798845921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tYQU7X/Hj15Caqx0bOVD+mtzpjJPByf0SbGdL83uto4=;
        b=Fq/7V7yhWLEmMPR8BeirzQavgv7T/agLNrdWAr634GiLIXBeejCAc981wTnTLzmPor
         nhjpn1IQlvLd9naf8/FcyxPEpXGxooCLDFAsbzGInD4RSsBdkt/2z2Btkch+qlgo7n/G
         YVLLiViTdv8WEX42ufzJ2CwDvvySVQ/VGBneAKeMcNveUHXJ8uXaZyUs+Uz18WXSyKjc
         tOKg/ku+maFy8XS47QOIIE251mPkcna18RYfrZpXTif7Swh2aliAkrcbomBeB/sMB8Pv
         feYfu+AuZGZ6osi6pIfzRLpZwFZwN+oBWcdCWpjpzsHeXFfHgysRcBSwMDBNMdoa1p8l
         mUrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241121; x=1798845921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tYQU7X/Hj15Caqx0bOVD+mtzpjJPByf0SbGdL83uto4=;
        b=mcmUBlX4XR+5Y23yuEmhsJvifMX3xwK8AHykzh/Kdk/PXEWMzGbjVx99JH/DRV6MpN
         nbEkODXtzjomGsARmDr/W9jqAOZJ7fqnKhAll2JGTEI6vIPRSAojjx/XkjuC0jri6KEV
         6vyOJRMF3lrz2zpPRt3nl4t9hoJBNrIDnqvDqC3Unv5koC0QZLpuq0YhXXdNpHS4omhc
         YgvpF1+J2bFHBr5wMBeKqSrIw5SZN0r8mtgIED9YFYR2P7A+GeYuD0+Dv5RbTeCHub4O
         iPXkeSTbE/L4c3qfWEvubAI/sWOhVhmIPfVg0m6yrFFgSKnH7nE1chnVs9zVawmrJyJx
         jqnA==
X-Forwarded-Encrypted: i=1; AL+hErHkQ+mXXRbAao47jO0YOxeb24fA1/Zo73aIA2vpE1K4jiH75hHxg/2yDALDRYSY9djy6bnrS3WCIUmFkY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAGAlIbxHzRSwIb9XqgfS263Gtv3VMWmDIW9DzuIXm7DXv5cXM
	blNlowSCnzU+tcxXIFwzxKUjzAMcZvFz0NgwnDQb+ZvEMomlE4xKs8c=
X-Gm-Gg: AZFdTZch0Jg005xtOUBqUqH6f5m8zENrHqaRHWNdvD7eiRuqdtzL7ntqOFUU6ScAd97
	pWtH+67tK5okFQQZRFnU9KdDDtobj20Alod6jhauafCLwM23NadSAE/NMTVKz3CORCBTI0l0YdQ
	QMPvv/E/SPHcREbo41z/WCxLw0gd/VWJmio2lm+uRad1V2H4q6W/rXHWk3/KUmalsKVr3yf90hY
	o2RxtPb9iBliv+yjFE5vYKNCLXCbH89Ht8ZrC6uuDGQc8gBRGi8sL5RxLHE5FWhVMVUc6Lbkf2t
	k+02EcGWBRAgOQg2QKSFofD8DnsJjvpfFgFxDPN+qqQ5qsezgVxVWAMcgELluGNKGjbKR1SqKO5
	fQuzkXWno5kRfFZu62661lWspV72JaZJWrRpunTqOvBU3hOyY5C5QtITsTXSDw+SC/42p+awCub
	0kGbwIHTU9c7v8YgvJpKudyxFPZObizL4YWYMiQ2ZJhvpC6H+N/T7c8aXCDHaDPNwAT24mF8h4W
	UHodJ5E3bLr+FZHbx5fS5zEF0KI1egx68xmIqiXxQwpEW133jfsoCCG7r+ER+c+VFumTlnioW06
	cNnnqjiOiAJlp/aIcAtV5fmazm6AX0Hi+ewobyXbpoKa+jKl+mG2DCWwniYCSFt6++LeAdSxMWh
	D4vkUp5fi/vC/J4K3Kg==
X-Received: by 2002:a05:6000:2404:b0:4f1:5768:141c with SMTP id ffacd0b85a97d-4f15768162dmr5649591f8f.25.1798241120647;
        Fri, 25 Dec 2026 15:25:20 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:25:19 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephen Boyd <swboyd@chromium.org>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 4/5] drm/msm/dp: reinit video_comp and guard stream state on link maintenance
Date: Sat, 26 Dec 2026 00:24:44 +0100
Message-ID: <20261225232445.23102-5-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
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

msm_dp_ctrl_link_maintenance() waits on ctrl->video_comp without
reinitializing it first, so msm_dp_ctrl_wait4video_ready() returns
immediately on the completion left over from initial stream bring-up.
The same stale completion also affects PSR exit.

In addition, an IRQ_HPD link-maintenance or compliance training request
can arrive while video is not actively streaming (before
msm_dp_ctrl_on_stream(), during PSR, or after teardown), in MST mode, or
after unplug has cleared link_params. Running link maintenance in those
states times out on DP_STATE_CTRL_PUSH_IDLE, underflows lane count when
link_params are zeroed, or switches REG_DP_STATE_CTRL back to
DP_STATE_CTRL_SEND_VIDEO after the encoder has stopped.

Track the SST stream state in ctrl->stream_state (DP_STREAM_OFF,
DP_STREAM_IDLE while link maintenance has pushed idle, and DP_STREAM_ON
once video is running):
- Ignore DP_LINK_STATUS_UPDATED and DP_TEST_LINK_TRAINING when MST is
  active, stream_state is DP_STREAM_OFF, or link_params are zeroed, and
  only apply test link parameters when DP_TEST_LINK_TRAINING is handled.
- Allow a retry IRQ_HPD in DP_STREAM_IDLE to retrain and restore
  SEND_VIDEO without re-issuing PUSH_IDLE.
- Reinitialize ctrl->video_comp before retraining and on PSR exit, and
  clear DP_TRAINING_PATTERN_SET / REG_DP_STATE_CTRL on failure when no
  other stream is active.
- Serialize stream enable, post-enable, disable, and PSR transitions
  under dp->plugged_lock, and skip post-enable if enable fails.

Fixes: 8ede2ecc3e5e ("drm/msm/dp: Add DP compliance tests on Snapdragon Chipsets")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 74 +++++++++++++++++++++++++++--
 drivers/gpu/drm/msm/dp/dp_display.c | 21 +++++++-
 drivers/gpu/drm/msm/dp/dp_link.c    | 24 +++++++---
 drivers/gpu/drm/msm/dp/dp_link.h    |  1 +
 4 files changed, 108 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index dd28a26300b9..03e256a99e88 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -119,6 +119,12 @@ struct msm_dp_vc_tu_mapping_table {
 	u8 tu_size_minus1;
 };
 
+enum msm_dp_stream_state {
+	DP_STREAM_OFF = 0,
+	DP_STREAM_IDLE,
+	DP_STREAM_ON,
+};
+
 struct msm_dp_ctrl_private {
 	struct msm_dp_ctrl msm_dp_ctrl;
 	struct drm_device *drm_dev;
@@ -152,6 +158,7 @@ struct msm_dp_ctrl_private {
 	bool core_clks_on;
 	bool link_clks_on;
 	bool stream_clks_on[DP_STREAM_MAX];
+	enum msm_dp_stream_state stream_state[DP_STREAM_MAX];
 	bool mst_mode;
 	bool dprx_train_active;
 };
@@ -547,6 +554,13 @@ void msm_dp_ctrl_push_idle(struct msm_dp_ctrl *msm_dp_ctrl)
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 
+	if (ctrl->stream_state[DP_STREAM_0] != DP_STREAM_ON) {
+		ctrl->stream_state[DP_STREAM_0] = DP_STREAM_OFF;
+		return;
+	}
+
+	ctrl->stream_state[DP_STREAM_0] = DP_STREAM_OFF;
+
 	reinit_completion(&ctrl->idle_comp);
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_PUSH_IDLE);
 
@@ -570,6 +584,13 @@ void msm_dp_ctrl_push_vcpf(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel
 		return;
 	}
 
+	if (ctrl->stream_state[msm_dp_panel->stream_id] != DP_STREAM_ON) {
+		ctrl->stream_state[msm_dp_panel->stream_id] = DP_STREAM_OFF;
+		return;
+	}
+
+	ctrl->stream_state[msm_dp_panel->stream_id] = DP_STREAM_OFF;
+
 	if (msm_dp_panel->stream_id == DP_STREAM_0)
 		state |= DP_STATE_CTRL_DP0_PUSH_VCPF;
 	else if (msm_dp_panel->stream_id == DP_STREAM_1)
@@ -2162,8 +2183,10 @@ void msm_dp_ctrl_set_psr(struct msm_dp_ctrl *msm_dp_ctrl,
 		msm_dp_ctrl_psr_mainlink_enable(ctrl);
 
 		msm_dp_ctrl_psr_exit(ctrl);
+		reinit_completion(&ctrl->video_comp);
 		msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
-		msm_dp_ctrl_wait4video_ready(ctrl);
+		if (!msm_dp_ctrl_wait4video_ready(ctrl))
+			ctrl->stream_state[panel->stream_id] = DP_STREAM_ON;
 		msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, 0);
 	}
 }
@@ -2255,23 +2278,41 @@ static int msm_dp_ctrl_deinitialize_mainlink(struct msm_dp_ctrl_private *ctrl,
 static int msm_dp_ctrl_link_maintenance(struct msm_dp_ctrl_private *ctrl,
 					struct msm_dp_panel *panel)
 {
-	int ret = 0;
+	enum msm_dp_stream_state state = ctrl->stream_state[panel->stream_id];
 	int training_step = DP_TRAINING_NONE;
+	int ret = 0;
 
-	msm_dp_ctrl_push_idle(&ctrl->msm_dp_ctrl);
+	if (ctrl->mst_mode || state == DP_STREAM_OFF ||
+	    !ctrl->link->link_params.num_lanes || !ctrl->link->link_params.rate)
+		return 0;
+
+	if (state == DP_STREAM_ON) {
+		msm_dp_ctrl_push_idle(&ctrl->msm_dp_ctrl);
+		ctrl->stream_state[panel->stream_id] = DP_STREAM_IDLE;
+	}
 
 	ctrl->link->phy_params.p_level = 0;
 	ctrl->link->phy_params.v_level = 0;
 
+	reinit_completion(&ctrl->video_comp);
+
 	ret = msm_dp_ctrl_setup_main_link(ctrl, panel, &training_step);
-	if (ret)
+	if (ret) {
+		if (ctrl->dprx_train_active)
+			msm_dp_ctrl_clear_training_pattern(ctrl, panel,
+							   DP_PHY_DPRX);
 		goto end;
+	}
 
 	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
 
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
 	ret = msm_dp_ctrl_wait4video_ready(ctrl);
+	if (ret)
+		msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, 0);
+	else
+		ctrl->stream_state[panel->stream_id] = DP_STREAM_ON;
 end:
 	return ret;
 }
@@ -2441,6 +2482,8 @@ void msm_dp_ctrl_off_pixel_clk(struct msm_dp_ctrl *msm_dp_ctrl, enum msm_dp_stre
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 
+	ctrl->stream_state[stream_id] = DP_STREAM_OFF;
+
 	if (ctrl->stream_clks_on[stream_id]) {
 		clk_disable_unprepare(ctrl->pixel_clk[stream_id]);
 		ctrl->stream_clks_on[stream_id] = false;
@@ -2511,6 +2554,11 @@ void msm_dp_ctrl_handle_sink_request(struct msm_dp_ctrl *msm_dp_ctrl,
 		}
 	}
 
+	if (ctrl->mst_mode ||
+	    ctrl->stream_state[panel->stream_id] == DP_STREAM_OFF ||
+	    !ctrl->link->link_params.num_lanes || !ctrl->link->link_params.rate)
+		return;
+
 	if (sink_request & DP_LINK_STATUS_UPDATED) {
 		if (msm_dp_ctrl_link_maintenance(ctrl, panel)) {
 			DRM_ERROR("LM failed: TEST_LINK_TRAINING\n");
@@ -2519,6 +2567,7 @@ void msm_dp_ctrl_handle_sink_request(struct msm_dp_ctrl *msm_dp_ctrl,
 	}
 
 	if (sink_request & DP_TEST_LINK_TRAINING) {
+		msm_dp_link_apply_test_link_params(ctrl->link);
 		msm_dp_link_send_test_response(ctrl->link);
 		if (msm_dp_ctrl_link_maintenance(ctrl, panel)) {
 			DRM_ERROR("LM failed: TEST_LINK_TRAINING\n");
@@ -2905,6 +2954,18 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 	return ret;
 }
 
+static bool msm_dp_ctrl_any_stream_on(const struct msm_dp_ctrl_private *ctrl)
+{
+	int i;
+
+	for (i = 0; i < DP_STREAM_MAX; i++) {
+		if (ctrl->stream_state[i] == DP_STREAM_ON)
+			return true;
+	}
+
+	return false;
+}
+
 int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel,
 			  bool mst_active, const struct msm_dp_mst_slot_info *slots)
 {
@@ -2968,6 +3029,8 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	if (ret)
 		goto err_pclk;
 
+	ctrl->stream_state[panel->stream_id] = DP_STREAM_ON;
+
 	mainlink_ready = msm_dp_ctrl_mainlink_ready(ctrl);
 	drm_dbg_dp(ctrl->drm_dev,
 		"mainlink %s\n", mainlink_ready ? "READY" : "NOT READY");
@@ -2975,6 +3038,9 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	return ret;
 
 err_pclk:
+	ctrl->stream_state[panel->stream_id] = DP_STREAM_OFF;
+	if (!msm_dp_ctrl_any_stream_on(ctrl))
+		msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, 0);
 	msm_dp_ctrl_off_pixel_clk(msm_dp_ctrl, panel->stream_id);
 	return ret;
 }
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index c04672e61dbf..84f65656adee 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -703,6 +703,11 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 	int rc;
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
+	guard(mutex)(&dp->plugged_lock);
+
+	if (!dp->link->link_params.num_lanes || !dp->link->link_params.rate)
+		return -ENOTCONN;
+
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 
 	rc = msm_dp_ctrl_on_stream(dp->ctrl, msm_dp_panel, msm_dp_display->mst_active,
@@ -722,6 +727,11 @@ static int msm_dp_display_post_enable(struct msm_dp *msm_dp_display)
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
+	guard(mutex)(&dp->plugged_lock);
+
+	if (!dp->link->link_params.num_lanes || !dp->link->link_params.rate)
+		return 0;
+
 	rate = dp->link->link_params.rate;
 
 	if (dp->audio_supported) {
@@ -759,6 +769,8 @@ static int msm_dp_display_disable(struct msm_dp_display_private *dp,
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
+	guard(mutex)(&dp->plugged_lock);
+
 	if (!(msm_dp_display->active_stream_mask & BIT(msm_dp_panel->stream_id)))
 		return 0;
 
@@ -953,6 +965,9 @@ void msm_dp_display_set_psr(struct msm_dp *msm_dp_display, bool enter)
 	}
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+
+	guard(mutex)(&dp->plugged_lock);
+
 	msm_dp_ctrl_set_psr(dp->ctrl, dp->panel, enter);
 }
 
@@ -1582,8 +1597,10 @@ void msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 
 	if (msm_dp_display->link_ready) {
 		rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
-		if (rc)
+		if (rc) {
 			DRM_ERROR("DP display enable failed, rc=%d\n", rc);
+			return;
+		}
 
 		rc = msm_dp_display_post_enable(msm_dp_display);
 		if (rc) {
@@ -1613,6 +1630,8 @@ void msm_dp_display_disable_helper(struct msm_dp *msm_dp_display,
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
+	guard(mutex)(&dp->plugged_lock);
+
 	/*
 	 * If .atomic_enable() bailed out - link training failure is the common
 	 * case - the mainlink was never brought up and the stream was never
diff --git a/drivers/gpu/drm/msm/dp/dp_link.c b/drivers/gpu/drm/msm/dp/dp_link.c
index 34a91e194a12..d5b3d6c526e6 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.c
+++ b/drivers/gpu/drm/msm/dp/dp_link.c
@@ -741,9 +741,9 @@ static int msm_dp_link_parse_sink_status_field(struct msm_dp_link_private *link)
  * msm_dp_link_process_link_training_request() - processes new training requests
  * @link: Display Port link data
  *
- * This function will handle new link training requests that are initiated by
- * the sink. In particular, it will update the requested lane count and link
- * rate, and then trigger the link retraining procedure.
+ * This function checks for new link training requests initiated by the sink.
+ * The requested lane count and link rate are applied later via
+ * msm_dp_link_apply_test_link_params() when link maintenance runs.
  *
  * The function will return 0 if a link training request has been processed,
  * otherwise it will return -EINVAL.
@@ -759,13 +759,23 @@ static int msm_dp_link_process_link_training_request(struct msm_dp_link_private
 			link->request.test_link_rate,
 			link->request.test_lane_count);
 
-	link->msm_dp_link.link_params.num_lanes = link->request.test_lane_count;
-	link->msm_dp_link.link_params.rate =
-		drm_dp_bw_code_to_link_rate(link->request.test_link_rate);
-
 	return 0;
 }
 
+void msm_dp_link_apply_test_link_params(struct msm_dp_link *msm_dp_link)
+{
+	struct msm_dp_link_private *link;
+
+	if (!msm_dp_link)
+		return;
+
+	link = container_of(msm_dp_link, struct msm_dp_link_private,
+			    msm_dp_link);
+	msm_dp_link->link_params.num_lanes = link->request.test_lane_count;
+	msm_dp_link->link_params.rate =
+		drm_dp_bw_code_to_link_rate(link->request.test_link_rate);
+}
+
 bool msm_dp_link_send_test_response(struct msm_dp_link *msm_dp_link)
 {
 	struct msm_dp_link_private *link = NULL;
diff --git a/drivers/gpu/drm/msm/dp/dp_link.h b/drivers/gpu/drm/msm/dp/dp_link.h
index 76125e9c07e9..8fcd47e39baf 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.h
+++ b/drivers/gpu/drm/msm/dp/dp_link.h
@@ -112,6 +112,7 @@ static inline u32 msm_dp_link_bit_depth_to_bpp(u32 tbd)
 }
 
 void msm_dp_link_reset_phy_params_vx_px(struct msm_dp_link *msm_dp_link);
+void msm_dp_link_apply_test_link_params(struct msm_dp_link *msm_dp_link);
 u32 msm_dp_link_get_test_bits_depth(struct msm_dp_link *msm_dp_link, u32 bpp);
 int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link);
 int msm_dp_link_get_colorimetry_config(struct msm_dp_link *msm_dp_link);
-- 
2.50.1

