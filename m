Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255231;
	b=OexLXJ1vG+4SBwgZjUCYRODYcCqeWUlVPppSII/0w9RxyO8dYYONEqmfXEf81RROXxP5
	 Knu0E7T0PQN5OnC09T9U8OpOaXSh2B/9VjxLW4quQaSjktTLKIMITDZ1Rbu9fP7r0ld0i
	 70T1Xibzlp2ewQuyYbsGB6WUX3f1jaOG+keg4Nvbb/Qc+A1zGduNf8HV96EeNVgy8ubTx
	 FfmXM5yvdg5BxpWn2qSOvEMIPhlGcE70O8llBV7iQvlgBDk+wdWJ1p61yEE4w3CmIcECk
	 lJNTekB7TsfhRDa3yQ7IEvJDSOgs1+5gDvxYShzzCyyq7mMtqo5T+GLXhmWLERbZFBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=drjnG70bs6SUdHEE71f+qWjolpekFJ5bRLSd8svszF4=;
	b=lEQ2FaoC4WpE1x0Fb0vSXPuw6BLi5ccVkaDBExokiRskU5UvULGFM4Hb+F6KeN4UlKhJ
	 /ST5suROABTIQaeqmkizTHyOoAU5v+mLzRa4UBU4/hFeBxjPanyHlvnXxkh5LGJRDqDKn
	 QFUW10hyayXBE1gGu1zrdqGHRsKr1ttPvv5ZJvYrz0gCV0vd8Cg1kU+4KcC68Ii0AzHwU
	 DL93vv3fo6XXV6wnP4uT5kbzsSu3ju0f1tq99Z8fWdx8JPiqW84KUlkjh85IUYN+F7dU+
	 Htyathv3x0wG1cp3CTPy9TiPwrJO17Bu88Io18gl3RtTDCxZEsoAwSiEmKO7cQc1DoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fy+tl0Du;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB678606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB678606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fy+tl0Du
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso6347614f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255229; x=1796860029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drjnG70bs6SUdHEE71f+qWjolpekFJ5bRLSd8svszF4=;
        b=fy+tl0DupRlpNf8FRZY3BRsKN2oSnSgbbLqyvowEcdQMVUj9vObkha0rO2n9332zaA
         QNnOoibZBaewhRO4DW/yTg5g7RnJMSICtr0O2ILvV6tNulw1CdXlY9UhKPovBxgaG+tC
         Td+I4yj6Gkm8QEqq3SkJtxL0IJ5f2Frpa/zcEoNgo+hhrXBO1xt3DpcWRIhl0vbaOeyC
         U3UKpifdQeVplXIFvUhwCPhIHpkTsuS3VpZmxDJrCtRQ0O9on+XGOzwYZQvc57hWuOkJ
         U1qBvWUQ8y58X7FuvLFW71Aej+CQTbHK1W8+0Iii80tjIHs/EYiS5yXVun2Tjl0+MlXr
         POYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255229; x=1796860029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=drjnG70bs6SUdHEE71f+qWjolpekFJ5bRLSd8svszF4=;
        b=V+lu2rQs9onHuD8ATLXlxJgLumv7QaTCiyWO+8yFuATZls5mXgu59CJX7vP4OLjwA+
         pUTBLgEmntS796vMqToPniAabFwiAN5fdVXxGHcPi6DFdGQ0a2jbNVVnu54WN+sM8iwV
         8PaDo8/CXEgDo3WgtD9JkcIBvt1JErmJ/elAPTo2TtlUxLs0i1cL9bCfCN7Ho3FazOqb
         yEZaAd/0WVJy5cstA4kdC/QMBhXxc0Q7QznxEe2kkAepMUagkl0C9mVqGUFSe2OIXZdT
         cGMzvs6voYreUahtCSVfLRzJy6O2sey9IUD72AdIScZQm7M8fc1C0KXa3iPoO+c1ddME
         kD5g==
X-Forwarded-Encrypted: i=1; AL+hErFS6gbJE6mho/HDUfwcBaLA1ITkrBt2ZETlswdbFdzqtB9lxfSBFJTZDAhM3uFRy3puotOwRpOHETIXTXI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uugg1rH8178a4l/dxuHerlNQ7bbpBiXUsmsFvD0EIx55DDRiK
	5zzvk6+U39/93WpZds2PS9N+tmK7+tgq1j5lU4h/WaumWw8Qpz55Fg8=
X-Gm-Gg: AZFdTZe2lkONvjs6tWgPrJDDRkA0k783ocmlpCGGGm4qznWD7Hjkzaq6L9WXtRgDFjj
	PBt8RYGlpm9x3jbgYPMrLkW3OnptP0DTzzSTEoYzU73Kx6+qrAxqZR50JJ1ohooh8MxK6B2YVwx
	FXsXgSEFySOv4uQG6mKR+wHD+y1JISpYSG3fCV/qmbi88896Fr6j7Sil0SncoBQA+E3VahBDKar
	yaTIv2sT5VH959JpzyhgoLXdPBCOHu+9AnwzPHQHPuxASk4/xFPsYvlBumyZf5XxVt4P6da42JT
	lQUjNqqANZqIa4hKED921nCYk6O35gJOOtLQqOCbNdo/1pDImFmWCX/ddh3y+VbDy1MRF9xifjz
	oudqYa1z3FtUxs3zpWQor1pt+H5MB02J5UUouZaNXPHUA/TQ8eBf1rPh7Qhdn6S8Il2BQor2KQR
	OTrV/vD7Qq90MgBfphoPgqx0WBkXvmZ3HyqopubZI7VswqQJqq4BLD8CilchXW5qzqooZUt7SA9
	z8qc6e9Ac6cku6M6FCTSHHBnIvvS5GjRG5vu/Ws5l+gT1+TlnJig/eWFFS4wwMmOxA87S8A58bs
	wVT2viHh+GLb/HsLtFKyeZgjefCLSUz9IM5Z3kEXRwkmV/XMJhIT68LxgTjP3WOqGIJJjMGX6Pc
	7pMlZd2+/jUQZguA=
X-Received: by 2002:a05:6000:2997:10b0:4a8:12d3:c0b2 with SMTP id ffacd0b85a97d-4abb47b2244mr61278894f8f.23.1796255229061;
        Wed, 02 Dec 2026 15:47:09 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:47:08 -0800 (PST)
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
Subject: [PATCH v3 08/11] drm/msm/dp: keep PHY initialized while plugged across link unprepare
Date: Thu,  3 Dec 2026 00:46:37 +0100
Message-Id: <20261202234640.9379-9-gianfranco.mariotti94@gmail.com>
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

When a DisplayPort output is disabled while a sink remains physically
plugged in (e.g. DPMS off or connector force-off),
msm_dp_display_unprepare() calls msm_dp_display_host_phy_exit() whenever
sink_count != 0, leaving the PHY uninitialized while dp->plugged and AUX
transfers remain enabled. Subsequent AUX transactions (from IRQ_HPD or
connector re-detection) then stall and time out with -ETIMEDOUT. For the
sink_count == 0 case, msm_dp_ctrl_reinit_phy() bypassed
msm_dp_ctrl_phy_reset(), triggering spurious DP_INTR_PLL_UNLOCKED AUX
interrupts.

In addition, if msm_dp_display_prepare_link() fails before bringing up
the main link (or if msm_dp_display_enable() fails after link bring-up),
power_on does not reflect whether link clocks and PHY power are active:
unplugging before unprepare could call phy_exit() while the PHY is still
powered on, while msm_dp_display_unprepare() unconditionally called
msm_dp_ctrl_off_link() even when the link was never prepared.

Track link preparation explicitly via dp->prepared under
dp->plugged_lock:
- Set dp->prepared in msm_dp_display_prepare_link() once link training
  and stream preparation succeed, unwinding runtime PM (and link power if
  enabled) on failure.
- Skip msm_dp_display_unprepare() when !dp->prepared; otherwise tear down
  the link, replace the sink_count split and now-unused
  msm_dp_ctrl_reinit_phy() with msm_dp_display_host_phy_exit() followed
  by msm_dp_display_host_phy_init() whenever dp->plugged is true, and
  drop prepare's runtime PM reference.
- Exit the PHY in msm_dp_hpd_unplug_handle() only when !dp->prepared, and
  balance PHY exit/init across system sleep in
  msm_dp_pm_runtime_suspend()/resume().

Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
Fixes: 1bda647ce61b ("drm/msm/dp: move link-level teardown from display_disable to display_unprepare")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 13 -------
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |  1 -
 drivers/gpu/drm/msm/dp/dp_display.c | 60 +++++++++++++++++++++--------
 3 files changed, 44 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 12a889a563d7..ceff9a99147f 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2681,19 +2681,6 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	return ret;
 }
 
-void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl)
-{
-	struct msm_dp_ctrl_private *ctrl;
-	struct phy *phy;
-
-	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
-	phy = ctrl->phy;
-
-	/* aux channel down, reinit phy */
-	phy_exit(phy);
-	phy_init(phy);
-}
-
 void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			  struct msm_dp_panel *panel)
 {
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index 80d9258501b4..ea3a42e9b624 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -56,7 +56,6 @@ void msm_dp_ctrl_core_clk_disable(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_enable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_disable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 
-void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl);
 bool msm_dp_ctrl_stream_clks_on(struct msm_dp_ctrl *dp_ctrl,
 				enum msm_dp_stream_id stream_id);
 #endif /* _DP_CTRL_H_ */
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index d1925594da87..9e3d81ffbe03 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -55,6 +55,7 @@ struct msm_dp_display_private {
 
 	struct mutex plugged_lock;
 	bool plugged;
+	bool prepared;
 
 	struct drm_device *drm_dev;
 
@@ -509,8 +510,7 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	if (!dp->msm_dp_display.is_edp)
 		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
 
-	/* triggered by irq_hdp with sink_count = 0 */
-	if (dp->link->sink_count == 0)
+	if (!dp->prepared)
 		msm_dp_display_host_phy_exit(dp);
 
 	dp->link->has_sink_count = false;
@@ -677,6 +677,11 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 
 	guard(mutex)(&dp->plugged_lock);
 
+	if (dp->prepared) {
+		drm_dbg_dp(dp->drm_dev, "Link already setup, return\n");
+		return 0;
+	}
+
 	if (!dp->plugged || dp->link->sink_count == 0)
 		return -ENOTCONN;
 
@@ -693,11 +698,26 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 		if (rc) {
 			DRM_ERROR("Failed link training (rc=%d)\n", rc);
 			/* TODO: schedule drm_connector_set_link_status_property() */
+			pm_runtime_put(&msm_dp_display->pdev->dev);
 			return rc;
 		}
 	}
 
-	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, false);
+	rc = msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, false);
+	if (rc) {
+		if (!msm_dp_display->power_on) {
+			msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+			msm_dp_display_host_phy_exit(dp);
+			if (dp->plugged)
+				msm_dp_display_host_phy_init(dp);
+		}
+		pm_runtime_put(&msm_dp_display->pdev->dev);
+		return rc;
+	}
+
+	dp->prepared = true;
+
+	return 0;
 }
 
 static int msm_dp_display_enable(struct msm_dp_display_private *dp,
@@ -1363,10 +1383,9 @@ static int msm_dp_pm_runtime_suspend(struct device *dev)
 
 	disable_irq(dp->irq);
 
-	if (dp->msm_dp_display.is_edp) {
-		msm_dp_display_host_phy_exit(dp);
+	msm_dp_display_host_phy_exit(dp);
+	if (dp->msm_dp_display.is_edp)
 		msm_dp_aux_hpd_disable(dp->aux);
-	}
 	msm_dp_display_host_deinit(dp);
 
 	return 0;
@@ -1382,12 +1401,15 @@ static int msm_dp_pm_runtime_resume(struct device *dev)
 	 *
 	 * for DP, only host controller is enabled here.
 	 * HPD block is enabled at msm_dp_bridge_hpd_enable()
-	 * PHY will be enabled at plugin handler later
+	 * PHY will be enabled at plugin handler later, or restored here
+	 * across system suspend if a sink is already plugged in
 	 */
 	msm_dp_display_host_init(dp);
 	if (dp->msm_dp_display.is_edp) {
 		msm_dp_aux_hpd_enable(dp->aux);
 		msm_dp_display_host_phy_init(dp);
+	} else if (dp->plugged) {
+		msm_dp_display_host_phy_init(dp);
 	}
 
 	enable_irq(dp->irq);
@@ -1570,19 +1592,25 @@ static void msm_dp_display_unprepare(struct msm_dp_display_private *dp)
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
-	/* dongle is still connected but sinks are disconnected */
-	if (dp->link->sink_count == 0)
-		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, true);
+	scoped_guard(mutex, &dp->plugged_lock) {
+		if (!dp->prepared)
+			return;
 
-	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+		/* dongle is still connected but sinks are disconnected */
+		if (dp->link->sink_count == 0 && dp->plugged)
+			msm_dp_link_psm_config(dp->link, &dp->panel->link_info,
+					       true);
 
-	if (dp->link->sink_count == 0)
-		/* re-init the PHY so that we can listen to Dongle disconnect */
-		msm_dp_ctrl_reinit_phy(dp->ctrl);
-	else
+		msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+
+		/* Keep PHY initialized for AUX and IRQ_HPD while a sink remains plugged */
 		msm_dp_display_host_phy_exit(dp);
+		if (dp->plugged)
+			msm_dp_display_host_phy_init(dp);
 
-	msm_dp_display->power_on = false;
+		msm_dp_display->power_on = false;
+		dp->prepared = false;
+	}
 
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
 
-- 
2.25.1

