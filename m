Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255219;
	b=MMXYD0UEyq8JNOobNJ+oyan64GYjpCYxfwtfZpwjIHyHTKI2Xw1Kx1l8mwc06WbPbhU+
	 BZY7tZ+wtow8gYVxGykTVPnpsoLG4WNF/KDh6bQSdhugiN5WzYQ3NDSBm4sxd+EEjevJZ
	 96LiaINuHhpNV1lyxe4KFilVKCUsjy8HoPD8PYQfYTB/4HQp8Kj1EguVL7TLOIPPwHdEp
	 ZMLmNGBDZytJrV2CTinEmxuPx+AGGYDohdF8wca3BsJJf0BPqP2lWKoUa6vYJqTkbSoGo
	 FDqAJF96Ey95FYhlXObIruDCHI0a2a9wW8q4Q5hzdx5E38O65n6VVGsEodchDAlqWyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VSg9Kn74OkCQcB6KhoXv2JtR+YhRGwhYz7MXIFUrtLE=;
	b=vXBlbxFykc6XGJ2QBLVykjisM83QWkNo9pnUJjbUPjXsAOR2JvmDuwjM1mP4xKypR6rI
	 l5OFP7nCZNZ1YDkr2dLh1ammn6Jvz47Ux9XwX5WjjpfGKWT/2Eup7YicSWcTFqsdPTszo
	 1Q6LF05YtOSFcsEJUBgADAl2iPWyXFPFyvjv0UWhCmd+I61rOhq4GElpjy7pr1T5pG86u
	 BjQpgckmdDrOH/+2Rwhki2bqb4hG6wFlTJBckbRe3cytygo28bYEmDCl8D68fHS7P2a44
	 U3oEGLUIL7JKoDuwIYIsjLPMcDszPDOMPxONbrr2GWWe7jrQU2K9I5Z6+yn6eERtqUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdsjgIpt;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AF4606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77AF4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdsjgIpt
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso82763f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255217; x=1796860017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSg9Kn74OkCQcB6KhoXv2JtR+YhRGwhYz7MXIFUrtLE=;
        b=OdsjgIpt+dF9dnSkcmfcUIf+WIlogZ0URGf7zh/mWuISiHRCnrGdEzCb/u1xfu/BOs
         Wf3dgrY1rMTM0BUsA95uofnYyi+AmM45sVPpmIyRVdkKWzOyo2kIU0C8sivoB/kcXxvf
         YHTlJJ0oh57xZf/JJFFe9k60s/pyGSuPPYWofndVZNSF0JWdjtabCZN9csokQBDlLM6A
         Enw2aultFInAlzorn+n/EpEsaSc/R43UyM6rSu1QBdV1n6fJfFsCklFgbz5MLXvs0SK0
         RAyiJE0Dw9GR+zU2X+2/sODHW9uBpB303ZgBa536WWKO1AJrsIiHHUJWPzDMx/EyCA5D
         VFfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255217; x=1796860017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSg9Kn74OkCQcB6KhoXv2JtR+YhRGwhYz7MXIFUrtLE=;
        b=eYb7MDWi81J9wdc1nUK48nH17iakXhxlzIcX0FcbXJE2ARGiZ/wzf813b7ZhAdyrmI
         OApaE/UgtlRKG5Ka94hM01GBYy4MtqMy9Qkj5t4kvo6M1AZ2soStWYvkQFHeZhWzAQdG
         q76PmuMV+KKRvxDKGqYEGYnuhax0Rz7jeRdJsl7EUWjzCZim5UjN98XNGOEbxuFc6UxC
         7zuSC0VTvgILDwmoP78nY0iiRq5wEp3UuPV4U8GdakbMwEFE6NjqQk5LR+gKZhUQC1Kn
         HoHrtgGJMPch7/MPbeAQqTg9n9ISLCaYC8ZgHf5LKGTJg/KavfY0bw6OUU4bOkAn3z7n
         njlQ==
X-Forwarded-Encrypted: i=1; AL+hErEom05MI7KHgQvt5oRQ+YStQsN9O2nR98JNeQlzcXkHkGu9moh59j2XThK64HCjKHmK8iSIhOklN9URbRw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+58m8ojB7nR1K/wMN/7m8d2saF2HIrtZbBNGMa8+DYINkPCl8r
	3tuYoQ0HV0JEU1EiYpCzQ5WMIt3bCWZ+xQT2+SE92swi6EtqSq5u8OU=
X-Gm-Gg: AZFdTZcb6Qc9ZqROUyak4aZ3intuy49ARuMoZgtWs3oRlbvz77FjDmo3WkPtT9Sw7S+
	faY8aQMK3KGh3Rf33MqNflgkuEGw3Rc3xj3o3gd/KJ9247b9xEAEcr2SC7VZXggtMBFus3eci7q
	QLuSJhTVdYMjcvtCahzP7t5g9egefpq5ijmkeYEZ5q+fRuZXC9h9HnQ7ClVQkeX9SkCiuLYmbgd
	ZzBeNWpri7EovNP8MKhVvGF/sW6Wk732SkdoZccZgsuyKgj49tbfMWSu3JzxD4nNn+H1HahsIHV
	ZbcZbBG/9TOBMjOzGIxEe4DZQlsXNmLRuJP8DcY+hOzk2rohcRoR6GyT/+Vz/k/OXHC97R3B4AV
	v3EpDLif2y5+XsWJNk31M4tZi2DH7lA6xv8edlBWVcuQGbZA/4aPcTwcZIKSiER4jgdKNFhP5Kg
	VXtiobYh7QM89nYtNFnMkqSClq66mwXIQOBl77OV5neTb5QSHpvxR88UIwVT9cE6vVqCz2QbdZk
	BwWSMbbGaruedu+wzwUdsZiGGGZLj7xFu0Zww7gX/j2CwdBz4lrIOQ87qgtuEnPRNCz13f1ltHB
	lPLBk1P2RwR39Kn0+m2695mdExztAYWh5O35PCL6RW/ywlnUvLjPzbTBseXcGTKpE6pPLVGvhfM
	dBHjyf67bc1KVu1I=
X-Received: by 2002:a05:6000:184f:b0:4bf:4439:a67c with SMTP id ffacd0b85a97d-4bf4439a6b1mr36222900f8f.15.1796255217309;
        Wed, 02 Dec 2026 15:46:57 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:46:56 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
	Dale Whinham <daleyo@gmail.com>,
	Stephen Boyd <swboyd@chromium.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3 04/11] drm/msm/dp: reinit video_comp and guard stream state on link maintenance
Date: Thu,  3 Dec 2026 00:46:33 +0100
Message-Id: <20261202234640.9379-5-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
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
reinitializing it first, causing msm_dp_ctrl_wait4video_ready() to
consume a stale completion left over from initial stream bring-up.

In addition, if link maintenance runs while no video stream pixel clock
is active (for example in the window between msm_dp_display_prepare_link()
and msm_dp_ctrl_on_stream()):
- Driving DP_STATE_CTRL_PUSH_IDLE via msm_dp_ctrl_push_idle() without an
  active stream times out waiting for idle_comp.
- Clearing DP_TRAINING_PATTERN_SET while REG_DP_STATE_CTRL has not yet
  transitioned to DP_STATE_CTRL_SEND_VIDEO re-enables the sink
  descrambler against unscrambled TPS symbols, and waiting for video
  ready cannot succeed.

Guard msm_dp_ctrl_push_idle() on ctrl->stream_clks_on, reinitialize
ctrl->video_comp before retraining, and return early after
msm_dp_ctrl_setup_main_link() when the stream pixel clock is off so the
training pattern stays active until msm_dp_ctrl_on_stream() enables
video. Also disable the stream pixel clock in msm_dp_ctrl_on_stream()
if msm_dp_ctrl_wait4video_ready() fails so ctrl->stream_clks_on is not
left enabled while power_on remains false, and serialize
msm_dp_display_enable(), msm_dp_display_disable(), and
msm_dp_display_atomic_disable() under dp->plugged_lock so stream
bring-up and teardown cannot race concurrently with
msm_dp_ctrl_link_maintenance().

Fixes: 8ede2ecc3e5e ("drm/msm/dp: Add DP compliance tests on Snapdragon Chipsets")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 11 ++++++++---
 drivers/gpu/drm/msm/dp/dp_display.c |  6 ++++++
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 779f743f9418..12a889a563d7 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2089,13 +2089,16 @@ static int msm_dp_ctrl_link_maintenance(struct msm_dp_ctrl_private *ctrl,
 	int ret = 0;
 	int training_step = DP_TRAINING_NONE;
 
-	msm_dp_ctrl_push_idle(&ctrl->msm_dp_ctrl);
+	if (ctrl->stream_clks_on[panel->stream_id])
+		msm_dp_ctrl_push_idle(&ctrl->msm_dp_ctrl);
 
 	ctrl->link->phy_params.p_level = 0;
 	ctrl->link->phy_params.v_level = 0;
 
+	reinit_completion(&ctrl->video_comp);
+
 	ret = msm_dp_ctrl_setup_main_link(ctrl, panel, &training_step);
-	if (ret)
+	if (ret || !ctrl->stream_clks_on[panel->stream_id])
 		goto end;
 
 	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
@@ -2666,8 +2669,10 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
 	ret = msm_dp_ctrl_wait4video_ready(ctrl);
-	if (ret)
+	if (ret) {
+		msm_dp_ctrl_off_pixel_clk(msm_dp_ctrl, panel->stream_id);
 		return ret;
+	}
 
 	mainlink_ready = msm_dp_ctrl_mainlink_ready(ctrl);
 	drm_dbg_dp(ctrl->drm_dev,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index b8373740275b..d522b7d254b4 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -667,6 +667,8 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 	int rc = 0;
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
+	guard(mutex)(&dp->plugged_lock);
+
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 	if (msm_dp_display->power_on) {
 		drm_dbg_dp(dp->drm_dev, "Link already setup, return\n");
@@ -724,6 +726,8 @@ static int msm_dp_display_disable(struct msm_dp_display_private *dp,
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
+	guard(mutex)(&dp->plugged_lock);
+
 	if (!msm_dp_display->power_on)
 		return 0;
 
@@ -1504,6 +1508,8 @@ void msm_dp_display_atomic_disable(struct msm_dp *dp)
 
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
 
+	guard(mutex)(&msm_dp_display->plugged_lock);
+
 	/*
 	 * If .atomic_enable() bailed out - link training failure is the common
 	 * case - the mainlink was never brought up and ->power_on stayed false.
-- 
2.25.1

