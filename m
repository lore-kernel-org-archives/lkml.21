Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241400;
	b=gBpM7PfUB9MynSe82yW/DwGLAiVybcegeBS3RVAEvpt6f45bX28GFIpSyWvK7kAdZNvv
	 VSJIqChXbEdTqku3P+okFzrVayO1Koi5sC3rczStDEeCLrDDJss/M9/82HXwcruYELJCj
	 RM9AL7J0ryPKdpa2yL40hwjGiKzOjUESa7VU/s/pZhGMNlDzaVQE9ZnNeKP+dDXtA8cJ3
	 I3/ECh31bf9KBgGESj/UEy3AiYBtPl8ADJcSd6CmfEYiUPo/L/vpYyrYdrKKUOBH+OaGW
	 n8CUCa+rb66ouUOsrESIDZ7t08LyZBUNylkQK4MsyMSpTAKmyPeVC4daovqnsVIN3Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j4l9PHKj+GUT/LGWbGwPgFbIVE100xe8JDRakkWseyo=;
	b=deQFGke7hEHu7NBEEbUzXKkifvtp4OFAXKjTltNQv9RRcjSa1RwvsMwiPV9l6ZZk+aPx
	 boQqi3OuopSUw6ijQL0j/mwHZUCw6DmyZmVyJsx9U1G53QKpB/mzaJNU0onR0KTr2gQFB
	 +EaU3bGtA9/qBwNsgZjrlVutLrcQNStUmSrcaMkc6muw0nYo8bNSdjavPbAJbOX/zXFup
	 qcC0yhCcUTnzwEXWjCqpIkzC48BbjlmoT09tJzLeDrpb9yBLv6OoanQPD2TnHcfFn/LRO
	 T92ExAUDcN0We+eFr8MYDjXjl3PZ3iGlF23ZD707qqSq8iLkL/f75RO5ND4dONeXPFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihvbN8WW;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FE9606A326
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92FE9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihvbN8WW
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so34108975e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241399; x=1798846199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4l9PHKj+GUT/LGWbGwPgFbIVE100xe8JDRakkWseyo=;
        b=ihvbN8WWcB40I31YHpt8oiAYuORPNePKbe4L4KJahGhjDYy6gg1dJlsACE2Yp5TJnZ
         GHo1rC9rjE/Pyz5Xq3KjIAw+ajN1Sp13PQTNQrIw2wibm2aE28VioS/QQCH9ZPLaTh09
         77txHe1ZX4Z3yzD313Z+fOQlOChqNzz65ah6SV+N3Est7Mk3sxeNeIbKpvFvq8wTEDNx
         7GDqmymBwODnvurR9Qia2BYJqYRRX3yzxjTzIZiHNG+PfHohYBaBWy4G2T++lQ5LBQCg
         BoyCXBhPG/Kd5HcNCpToPFFVFiOacwVZbgyuvoGwIbyvHk2TEZcgZ8gidg0cZZz6OxRv
         TDqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241399; x=1798846199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j4l9PHKj+GUT/LGWbGwPgFbIVE100xe8JDRakkWseyo=;
        b=KQdeEQSMJI9ZHKKZ+5Y+WPvXU3e3PVDLYBsiM8/efMxN6hvi5O8MN7OtEbHAQbYAuX
         WiMN02R9zbUf73ffTf7qOuCRX9jCZE0Gbby6cM3iK29IbD+gNUORBQvurQZaA0+Sz38N
         ZRdxEjdf5ANlt65Uuc78QZfaiKQMTi5lJwcXHUJRYHaY58eoebsP4z7P8qd2mCc9BAm5
         hgwGR9BuTKotM2yDltahvSmzj1wpdprDCRUFcWSKoy48pFlTRXCslVWmiwvOha3uO+e4
         o8PXJcKDLss6FW8C6Sm7tbSuMBmcTms41TZcNt2JvW2NazZmpuYKWAjbTEx99KFfCI/U
         x6HQ==
X-Forwarded-Encrypted: i=1; AL+hErELunOCFfnFHjhqCGF8TQ9s5xKbI9K4d7ILcQY5ruLSt2UXoIfQe3DGGs6FgDnT59FyTTiuGfEXNaXEMDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV1shYRKpq2FXiOFOwqmf0+EGzCcsczs+rYhw5CTJBH9pL+Jrb
	bbfLEPdtKlozjUyy7f/aqcbQBtcAMIKHlV07pdclP/y4v+HGT9fXEBc=
X-Gm-Gg: AZFdTZfmXnT3KoMWbL3ZRjukJ1RbAPJcpwwHO2nB9P6Wem8sUO+Dn9wu1G0fUiexIri
	5T87uwL147jKa2jDOWi8h+D7ekMuEWJcf+p1/jO9bI6sPWwoKr5jWWOZBlKnXSz6ubHpamb4id7
	gktH7PES7NtFouXd9Bdu3sSXLx7b5QvmnCeEBzevNm471fdqmBvc3QXiy3U65svk6RqnNQXvXe4
	Lu6IhZe1WxCvKKowKiSC8Y9tNxLJTOLOOkUFRc9A6ssQ1g3/MI5s6s96Ollg/XQZRmG2ZFDk2/+
	McQX62qGzIakcHNH1IekhmTKV5ohKvM5jzdTusU29iqm8Dk2EOrw7ZBn8MWhZaCtSP9A8aeCCrQ
	5jvd1ba8UPM2mEnKcKi+WOjkAlA0RX++rquZLGWDH6ZE6p29dmP4QlPphHdch3YO+GoYdJ0HU46
	XWrt9lWzY/AI+i/Ol6AepVo8Nb+j8V93PlfMJzv3nsx2YncILRfk3wz0NBThkibyOzbWzD4O2F8
	vrtqkWF11rV8Ciyhjr+jJhYwV9DU9OCYn3bXsGL6g9BJq6cMM8vAWTz+eATKZ3k6XkcBMf64Qcd
	81NKM2TTxNSRHEGhOqRuQ0D6dwnld+N8MsqBbl3rLymmAiAb5kr+avlZ4/vzjW/oiI/gswWWrmM
	b6b8XfryK8KIvPqXieg==
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr215156465e9.3.1798241399013;
        Fri, 25 Dec 2026 15:29:59 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:58 -0800 (PST)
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
Subject: [PATCH v4 6/6] drm/msm/dp: dispatch native IRQ_HPD directly to msm_dp_irq_hpd_handle()
Date: Sat, 26 Dec 2026 00:29:36 +0100
Message-ID: <20261225232936.23323-7-gianfranco.mariotti94@gmail.com>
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

msm_dp_display_irq_thread() currently routes DP_DP_IRQ_HPD_INT_MASK
through drm_bridge_hpd_notify(..., connector_status_connected),
expecting msm_dp_bridge_hpd_notify() to see ISR_IRQ_HPD_PULSE_COUNT in
REG_DP_DP_HPD_INT_STATUS.

Because an IRQ_HPD short pulse only lasts 0.5-1.0 ms, the status bits
have already returned to DP_DP_HPD_STATE_STATUS_CONNECTED by the time
the threaded handler runs, so the pulse is misrouted to
msm_dp_hpd_plug_handle() instead of msm_dp_irq_hpd_handle().

Call msm_dp_irq_hpd_handle() directly for DP_DP_IRQ_HPD_INT_MASK and
remove the dead ISR_IRQ_HPD_PULSE_COUNT check from
msm_dp_bridge_hpd_notify(). When a branch device signals
DS_PORT_STATUS_CHANGED (or DP_TEST_LINK_VIDEO_PATTERN requests a mode
update), update the downstream sink state, refresh connector->status and
epoch_counter under mode_config.mutex and dp->plugged_lock, and send
drm_kms_helper_connector_hotplug_event().

Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 85 ++++++++++++++++++++---------
 1 file changed, 59 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index db43777eaad9..e66b462d30d6 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -15,6 +15,7 @@
 #include <drm/display/drm_dp_aux_bus.h>
 #include <drm/display/drm_hdmi_audio_helper.h>
 #include <drm/drm_edid.h>
+#include <drm/drm_probe_helper.h>
 
 #include "msm_drv.h"
 #include "msm_kms.h"
@@ -556,35 +557,71 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	return msm_dp_hpd_unplug_handle_locked(dp);
 }
 
+static int msm_dp_display_handle_ds_port_status(struct msm_dp_display_private *dp)
+{
+	int rc = 0;
+
+	if (dp->link->sink_count) {
+		rc = msm_dp_display_process_hpd_high(dp);
+		if (!rc)
+			return 0;
+	}
+
+	msm_dp_display_clear_downstream_sink(dp);
+
+	return rc == -ENOTCONN ? 0 : rc;
+}
+
 static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 {
+	struct drm_connector *connector = NULL;
+	bool notify_hpd = false;
 	u32 sink_request;
 	int rc = 0;
 
-	guard(mutex)(&dp->plugged_lock);
-
-	/* irq_hpd can happen at either connected or disconnected state */
-	drm_dbg_dp(dp->drm_dev, "Before, type=%d, sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
-
-	/* check for any test request issued by sink */
-	rc = msm_dp_link_process_request(dp->link);
-	if (!rc) {
-		sink_request = dp->link->sink_request;
-		drm_dbg_dp(dp->drm_dev, "sink_request=%d\n", sink_request);
-		if (sink_request & DS_PORT_STATUS_CHANGED) {
-			rc = msm_dp_display_process_hpd_high(dp);
-			if (rc == -ENOTCONN)
-				msm_dp_display_clear_downstream_sink(dp);
-		} else {
-			rc = msm_dp_display_handle_irq_hpd(dp);
+	scoped_guard(mutex, &dp->plugged_lock) {
+		if (!dp->plugged)
+			return 0;
+
+		/* irq_hpd can happen at either connected or disconnected state */
+		drm_dbg_dp(dp->drm_dev, "Before, type=%d, sink_count=%d\n",
+			   dp->msm_dp_display.connector_type,
+			   dp->link->sink_count);
+
+		/* check for any test request issued by sink */
+		rc = msm_dp_link_process_request(dp->link);
+		if (!rc) {
+			sink_request = dp->link->sink_request;
+			drm_dbg_dp(dp->drm_dev, "sink_request=%d\n",
+				   sink_request);
+			if (sink_request & DS_PORT_STATUS_CHANGED) {
+				rc = msm_dp_display_handle_ds_port_status(dp);
+				notify_hpd = true;
+			} else {
+				rc = msm_dp_display_handle_irq_hpd(dp);
+				if (sink_request & DP_TEST_LINK_VIDEO_PATTERN)
+					notify_hpd = true;
+			}
 		}
+
+		connector = dp->msm_dp_display.connector;
+
+		drm_dbg_dp(dp->drm_dev, "After, type=%d, sink_count=%d\n",
+			   dp->msm_dp_display.connector_type,
+			   dp->link->sink_count);
 	}
 
-	drm_dbg_dp(dp->drm_dev, "After, type=%d, sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+	if (notify_hpd && connector) {
+		scoped_guard(mutex, &connector->dev->mode_config.mutex) {
+			guard(mutex)(&dp->plugged_lock);
+			connector->status =
+				(dp->plugged && dp->link->sink_count) ?
+				connector_status_connected :
+				connector_status_disconnected;
+			connector->epoch_counter++;
+		}
+		drm_kms_helper_connector_hotplug_event(connector);
+	}
 
 	return rc;
 }
@@ -1162,10 +1199,8 @@ static irqreturn_t msm_dp_display_irq_thread(int irq, void *dev_id)
 		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
 				      connector_status_connected);
 
-	/* Send HPD as connected and distinguish it in the notifier */
 	if (hpd_isr_status & DP_DP_IRQ_HPD_INT_MASK)
-		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
-				      connector_status_connected);
+		msm_dp_irq_hpd_handle(dp);
 
 	ret = IRQ_HANDLED;
 
@@ -1875,8 +1910,6 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 		if (hpd_link_status == ISR_HPD_REPLUG_COUNT) {
 			msm_dp_hpd_unplug_handle(dp);
 			msm_dp_hpd_plug_handle(dp);
-		} else if (hpd_link_status == ISR_IRQ_HPD_PULSE_COUNT) {
-			msm_dp_irq_hpd_handle(dp);
 		} else {
 			msm_dp_hpd_plug_handle(dp);
 		}
-- 
2.50.1

