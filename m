Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241391;
	b=dlToQsy4INvWMmsDAbN/Ii8GlJu1zPSoGe4973IzGE66mQtCjyQduVN7w1jjH/rejJwQ
	 G+2HWOocdMuXVxZWfPA7+voWYaseGGzoSN6B7HCIDdua9R5BzzYz8oD3MMhp4b88rHCpE
	 bmF9kW5TyDCRjjJhc4BAzTkuHBp5ap92Xim0ZURnKSsO9ZhxVTKp1pMgIioNo4bWpVPgR
	 vklGkNBbMpsHkNUapxXDx+Tc7Xqgb9DLDHub67Vpc2cmW8gvt0nr098vURZBjW7GidRWD
	 uXigovokDOLRMiEeF1WISuK0bA0zB+Wm5QhJM47Xlt6oTzAUhZeAKlC13IxcHbOz3xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V2khiJVFcQYM463ekdubDOjZlwHG/Jldv06vsjkoZKo=;
	b=DegXfy5Cem9OlYhTl9q5dUXXsxJ8PhNkZpz0QTtyq65lZZcsRFrHa1R4sXG/D1vX+ukt
	 mkogEeejGLc+ebLWizwDLrQBo4L5fbK1MNCdqKqm57HIUo24ew6Um85I9KLf1AAm77wyk
	 egh3PK+LZrOB9y6Q7lbZHzlI/4FE6amPg340SHsKiedzADg3ZOqV3G+LJj43ngtoVjPlS
	 7FYGypCI8U/c841Eg5ju/xsF0BEX+ozMIqd6bebu1vS8uFjlQN3O+EAtNfWOAgJXQh1iY
	 J40V2hHbb7REqRmhPQfvMuHmWollS00Qy8kzw2hsiS1e7oacdNwsNAYRwsmAUu3sL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8bhBPgN;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A556B606A324
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A556B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8bhBPgN
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso30187655e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241389; x=1798846189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V2khiJVFcQYM463ekdubDOjZlwHG/Jldv06vsjkoZKo=;
        b=I8bhBPgNKK1mn2SbNFXP/YFdsHGfYysUOaO35q2QTBp4MIVEwuszjGns6dIlrOFfoA
         jiOvslIUV1nbLSCHVbJI2YpJdbC1qbEEUL1Eemdd4cgboP6FVdNRgwcFM7sjzqoZxFek
         GH9Z/Fx10hKYYq9owAMrtK2wucY1muiaaIAeIAWrmrzQpBPg1miEJKJTo6+QVvVfqz5Y
         fNFT9/b33dUhUY3SX+RHlR911N0YaOY8nXdQNZq22q2pGFayVjiUagAP9LF0seWheSAX
         GN3cyNAw8OCRShEYJVF0OlycVqUC3755HFyLG7goZwIFbDS8ZfnEBpWOnVphsx/ZFA1y
         KWtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241389; x=1798846189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V2khiJVFcQYM463ekdubDOjZlwHG/Jldv06vsjkoZKo=;
        b=es9MJtLyT58R+nj5QOzEkd6IvnwIZS2hSgxpLOOm5rj9fQ6pqPSCAZzNavWhRjsNo4
         uuF///xRPyZrKSR/FzKirtCfBv9tcPq9zA1NtLVxgpn78G9RYXi6/RSDWz1xOsSD81vu
         SZ2PDGilpk7Bx56sMtcba7xzhvUUsxubuWnPRZ0JHQnyIxOt9Yz29tVC9SpEFdsficiz
         k1XjnQvkArbe6ZeyvTeke+jT0NS8oS/lHjDxLWqdxqinrHnGjHgv8C1vE94XP7kU1E9M
         DXwAIQRBpF+2erul3dJUYEhU8bKjpxyONO8jOWLb+dVAaqpUIoK/AN2/OehLWSd5rfmC
         T4MA==
X-Forwarded-Encrypted: i=1; AL+hErF9EuOQ5mhDvGcDLNIhMLVoF5b7xfvhwtGoOM65hvM809pJEuBd2OprTxqpsAjpkByrhV7YSjq8hXGDdOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd/2ipY7TqyRxzO9KpQXjORWtPUPozJREBtWuYucTQAtSQn62L
	la7LK7nrXCiu5Ao3NkcttJA/5Zk3ysCfsjyPrXybINL2yaCmx4AKZI4=
X-Gm-Gg: AZFdTZevTN6QTGxxUm+2VgyTKvNN0YNVmIynVwUWeITasPUy9ui1bPHgzGn+zEn5/bJ
	EVyehmwGt1/n0UVDIKpfzqF3nSh3QJ9sMmQkUdWkpdqOuwTqb27SZfzISasoClfoR9zHPbi8OHq
	zf1oU5v7wRPuxWjHpMz45jPhT3WM/6BsnfLx+RKfUymyi0Sno1goBcH6+MwfF6oBt4ulxooCZYr
	u7pefvzIKG36hZknWlYAqAsiE4gWE1LEF3shyk1I1PFS8pzTA8zqzXFgY5F8TQT9MQokRvnfrvh
	5SSnc8VkEmbpxpNmhbtVAoMMc0GW2n81ycZsfmpfHvKjowFcuMUP7zNcm2t9n1SuC1chqr2GRO6
	KBXLHVzlCi6tAr1GZpjx6adMtM1otiMUVq+q59VBC1vQo/eGoDftTT+V3rE6ySj0kF/6Aq3ReiF
	7GmgILbwxFQKiEBeP7PlYLFkDjv8Yp1bOK5/RKZoFp+pzCyPkyd21EbxQb6LY9q7Fo4vENWE6yi
	omvCyRYh4M3eDrpigbTlq5lxW/1Gf0k+OIw7Bq9G2pxYrQASMULwvuLl9p0OGmPooMoLj9oDlI0
	LfZLs0AM9ggdQsF2INP/GfLcTTXwMMTzKH9IAkATxFHcnlh75Kr1FEsrA3paeOVJablc9vDCcNb
	fbEPomUuGUyg7cwmadA==
X-Received: by 2002:a05:600d:82d1:b0:4bd:bcf1:8f7f with SMTP id 5b1f17b1804b1-4bdcf8d60cbmr214117615e9.19.1798241389025;
        Fri, 25 Dec 2026 15:29:49 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:48 -0800 (PST)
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
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 2/6] drm/msm/dp: fix HPD plugged, AUX gate, and runtime PM tracking
Date: Sat, 26 Dec 2026 00:29:32 +0100
Message-ID: <20261225232936.23323-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
References: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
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

Several edge cases across plug, unplug, connector detection, and branch
dongle hotplug leave dp->plugged, AUX transfer enablement, or runtime PM
references out of sync:

- In msm_dp_hpd_plug_handle(), re-run msm_dp_display_process_hpd_high()
  when dp->plugged is already set with sink_count == 0 so plugging a
  monitor into an already-attached branch dongle is handled on external
  HPD platforms. Unwind AUX, PHY init, and runtime PM on DPCD errors,
  while keeping dp->plugged set when an empty branch dongle returns
  -ENOTCONN so later downstream hotplugs are not ignored.
- In msm_dp_hpd_unplug_handle(), bail out early when !dp->plugged and
  factor downstream sink state cleanup into
  msm_dp_display_clear_downstream_sink().
- In msm_dp_bridge_detect(), stop writing priv->plugged directly,
  disable AUX transfers on exit when !priv->plugged, and always release
  detect's own runtime PM reference.
- Check dp->plugged and sink_count under dp->plugged_lock before
  preparing the link or enabling a stream, using asynchronous
  pm_runtime_put() on error paths that still hold dp->plugged_lock.
- In msm_dp_bridge_hpd_notify(), hold dp->plugged_lock across the branch
  dongle disconnect check and unplug handling so dp->plugged stays set
  when only the downstream monitor was unplugged from the dongle.

Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 167 +++++++++++++++++++---------
 1 file changed, 116 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 9925eae78ebe..ed271d52f20d 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -412,17 +412,28 @@ static int msm_dp_display_handle_irq_hpd(struct msm_dp_display_private *dp)
 
 static int msm_dp_hpd_plug_handle(struct msm_dp_display_private *dp)
 {
-	int ret;
 	struct platform_device *pdev = dp->msm_dp_display.pdev;
+	bool phy_deinit;
+	int ret;
 
 	drm_dbg_dp(dp->drm_dev, "Before, type=%d sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+		   dp->msm_dp_display.connector_type,
+		   dp->link->sink_count);
 
 	guard(mutex)(&dp->plugged_lock);
 
-	if (dp->plugged)
+	if (dp->plugged) {
+		if (!dp->link->sink_count) {
+			phy_deinit = msm_dp_display_host_phy_init(dp);
+			ret = msm_dp_display_process_hpd_high(dp);
+			if (ret && ret != -ENOTCONN) {
+				if (phy_deinit)
+					msm_dp_display_host_phy_exit(dp);
+				return ret;
+			}
+		}
 		return 0;
+	}
 
 	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret) {
@@ -432,18 +443,26 @@ static int msm_dp_hpd_plug_handle(struct msm_dp_display_private *dp)
 
 	msm_dp_aux_enable_xfers(dp->aux, true);
 
-	msm_dp_display_host_phy_init(dp);
+	phy_deinit = msm_dp_display_host_phy_init(dp);
 
 	ret = msm_dp_display_process_hpd_high(dp);
+	if (ret && ret != -ENOTCONN) {
+		dp->link->has_sink_count = false;
+		msm_dp_aux_enable_xfers(dp->aux, false);
+		if (phy_deinit)
+			msm_dp_display_host_phy_exit(dp);
+		pm_runtime_put(&pdev->dev);
+		return ret;
+	}
 
 	drm_dbg_dp(dp->drm_dev, "After, type=%d sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+		   dp->msm_dp_display.connector_type,
+		   dp->link->sink_count);
 
 	dp->plugged = true;
 
-	return ret;
-};
+	return 0;
+}
 
 static void msm_dp_display_handle_plugged_change(struct msm_dp *msm_dp_display,
 		bool plugged)
@@ -459,11 +478,9 @@ static void msm_dp_display_handle_plugged_change(struct msm_dp *msm_dp_display,
 							plugged);
 }
 
-static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
+static void msm_dp_display_clear_downstream_sink(struct msm_dp_display_private *dp)
 {
-	struct platform_device *pdev = dp->msm_dp_display.pdev;
-
-	guard(mutex)(&dp->plugged_lock);
+	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
 	dp->panel->video_test = false;
 
@@ -480,18 +497,31 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	dp->link->link_params.num_lanes = 0;
 	dp->link->link_params.rate = 0;
 
-	msm_dp_aux_enable_xfers(dp->aux, false);
+	/* Don't forget modes for eDP */
+	if (!msm_dp_display->is_edp) {
+		drm_edid_connector_update(msm_dp_display->connector, NULL);
+		drm_dp_set_subconnector_property(msm_dp_display->connector,
+						 connector_status_disconnected,
+						 dp->panel->dpcd,
+						 dp->panel->downstream_ports);
+	}
+
+	/* signal the disconnect event early to ensure proper teardown */
+	msm_dp_display_handle_plugged_change(msm_dp_display, false);
+}
+
+static int msm_dp_hpd_unplug_handle_locked(struct msm_dp_display_private *dp)
+{
+	struct platform_device *pdev = dp->msm_dp_display.pdev;
 
 	drm_dbg_dp(dp->drm_dev, "Before, type=%d sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+		   dp->msm_dp_display.connector_type,
+		   dp->link->sink_count);
 
 	if (!dp->plugged)
 		return 0;
 
-	/* Don't forget modes for eDP */
-	if (!dp->msm_dp_display.is_edp)
-		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
+	msm_dp_aux_enable_xfers(dp->aux, false);
 
 	/* triggered by irq_hdp with sink_count = 0 */
 	if (dp->link->sink_count == 0)
@@ -504,27 +534,25 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	 * We don't need separate work for disconnect as
 	 * connect/attention interrupts are disabled
 	 */
-	if (!dp->msm_dp_display.is_edp)
-		drm_dp_set_subconnector_property(dp->msm_dp_display.connector,
-						 connector_status_disconnected,
-						 dp->panel->dpcd,
-						 dp->panel->downstream_ports);
-
-	/* signal the disconnect event early to ensure proper teardown */
-	msm_dp_display_handle_plugged_change(&dp->msm_dp_display, false);
+	msm_dp_display_clear_downstream_sink(dp);
 
 	drm_dbg_dp(dp->drm_dev, "After, type=%d, sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+		   dp->msm_dp_display.connector_type,
+		   dp->link->sink_count);
 
-	if (dp->plugged) {
-		pm_runtime_put_sync(&pdev->dev);
-		dp->plugged = false;
-	}
+	dp->plugged = false;
+	pm_runtime_put_sync(&pdev->dev);
 
 	return 0;
 }
 
+static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
+{
+	guard(mutex)(&dp->plugged_lock);
+
+	return msm_dp_hpd_unplug_handle_locked(dp);
+}
+
 static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 {
 	u32 sink_request;
@@ -542,10 +570,13 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 	if (!rc) {
 		sink_request = dp->link->sink_request;
 		drm_dbg_dp(dp->drm_dev, "sink_request=%d\n", sink_request);
-		if (sink_request & DS_PORT_STATUS_CHANGED)
+		if (sink_request & DS_PORT_STATUS_CHANGED) {
 			rc = msm_dp_display_process_hpd_high(dp);
-		else
+			if (rc == -ENOTCONN)
+				msm_dp_display_clear_downstream_sink(dp);
+		} else {
 			rc = msm_dp_display_handle_irq_hpd(dp);
+		}
 	}
 
 	drm_dbg_dp(dp->drm_dev, "After, type=%d, sink_count=%d\n",
@@ -660,11 +691,16 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 
-	/* Serialized by modeset lock or mst_lock. */
+	/*
+	 * Serialized by dp->plugged_lock alongside modeset lock or mst_lock
+	 * against concurrent HPD handlers.
+	 */
+	guard(mutex)(&dp->plugged_lock);
+
 	if (msm_dp_display->link_ready)
 		return 0;
 
-	if (dp->link->sink_count == 0)
+	if (!dp->plugged || dp->link->sink_count == 0)
 		return -ENOTCONN;
 
 	rc = pm_runtime_resume_and_get(&msm_dp_display->pdev->dev);
@@ -698,7 +734,7 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 	return 0;
 
 err_pm_put:
-	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
+	pm_runtime_put(&msm_dp_display->pdev->dev);
 
 	return rc;
 }
@@ -712,7 +748,8 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 
 	guard(mutex)(&dp->plugged_lock);
 
-	if (!dp->link->link_params.num_lanes || !dp->link->link_params.rate)
+	if (!dp->plugged || !dp->link->sink_count ||
+	    !dp->link->link_params.num_lanes || !dp->link->link_params.rate)
 		return -ENOTCONN;
 
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
@@ -736,7 +773,8 @@ static int msm_dp_display_post_enable(struct msm_dp *msm_dp_display)
 
 	guard(mutex)(&dp->plugged_lock);
 
-	if (!dp->link->link_params.num_lanes || !dp->link->link_params.rate)
+	if (!dp->plugged || !dp->link->sink_count ||
+	    !dp->link->link_params.num_lanes || !dp->link->link_params.rate)
 		return 0;
 
 	rate = dp->link->link_params.rate;
@@ -1018,26 +1056,22 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 	DRM_DEBUG_DP("aux link status: %x\n", ret);
 	if (!priv->plugged && !ret) {
 		DRM_DEBUG_DP("aux not connected\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	ret = drm_dp_read_dpcd_caps(priv->aux, dpcd);
 	if (ret) {
 		DRM_DEBUG_DP("failed to read caps\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	ret = drm_dp_read_desc(priv->aux, &desc, drm_dp_is_branch(dpcd));
 	if (ret) {
 		DRM_DEBUG_DP("failed to read desc\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	status = connector_status_connected;
-	priv->plugged = true;
 
 	if (drm_dp_read_sink_count_cap(connector, dpcd, &desc)) {
 		int sink_count = drm_dp_read_sink_count(priv->aux);
@@ -1051,17 +1085,16 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 end:
 	/*
 	 * If we detected the DPRX, leave the controller on so that it doesn't
-	 * lose the state.
+	 * lose the state; always release detect's own runtime PM reference.
 	 */
 	if (!priv->plugged) {
-		if (phy_deinit) {
-			msm_dp_aux_enable_xfers(priv->aux, false);
+		msm_dp_aux_enable_xfers(priv->aux, false);
+		if (phy_deinit)
 			msm_dp_display_host_phy_exit(priv);
-		}
-
-		pm_runtime_put_sync(&dp->pdev->dev);
 	}
 
+	pm_runtime_put(&dp->pdev->dev);
+
 	return status;
 }
 
@@ -1764,6 +1797,35 @@ void msm_dp_bridge_hpd_disable(struct drm_bridge *bridge)
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
 }
 
+static bool msm_dp_display_is_dongle_plugged(struct msm_dp_display_private *dp)
+{
+	u32 hpd_link_status;
+	bool phy_deinit;
+	int sink_count;
+
+	if (!dp->plugged || !dp->link->has_sink_count)
+		return false;
+
+	hpd_link_status = msm_dp_aux_is_link_connected(dp->aux);
+	if (!dp->link->sink_count && hpd_link_status != ISR_DISCONNECTED)
+		return true;
+
+	phy_deinit = msm_dp_display_host_phy_init(dp);
+	sink_count = drm_dp_read_sink_count(dp->aux);
+	if (sink_count < 0 || (sink_count > 0 && dp->link->sink_count)) {
+		if (phy_deinit)
+			msm_dp_display_host_phy_exit(dp);
+		return false;
+	}
+
+	if (!sink_count && dp->link->sink_count) {
+		msm_dp_link_set_sink_count(dp->link, 0);
+		msm_dp_display_clear_downstream_sink(dp);
+	}
+
+	return true;
+}
+
 void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 			      struct drm_connector *connector,
 			      enum drm_connector_status status)
@@ -1793,7 +1855,10 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 			msm_dp_hpd_plug_handle(dp);
 		}
 	} else {
-		msm_dp_hpd_unplug_handle(dp);
+		guard(mutex)(&dp->plugged_lock);
+
+		if (!msm_dp_display_is_dongle_plugged(dp))
+			msm_dp_hpd_unplug_handle_locked(dp);
 	}
 
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
-- 
2.50.1

