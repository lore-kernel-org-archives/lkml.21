Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256230;
	b=GuqqkTiVYeIHgO0yDCmwhTdLvx1TnluA4HFa6W9g2yuxL7jz5FXDz2PnysbVyXK0zG3+
	 Bl7t0NVYPyiTYw3rjpLCtQ2Q1O5B7pcC10t/mlMaE1w2YiJsxr3BDjgEBaUGjDVD8DjEp
	 FipjPGJLZ/8fJcxmW8OSqtnvcEJzIhTAMsxok6muqnre39GG7Zt1oSjQrNyJ853GDyPg3
	 NewpqwaEsZAexPt6ryIWnwElyhNlni0u5SUrXlOjQYg8neUyIQJo7Go0zz5IZGR2BBd6X
	 ZlWrHSBHTpYlCyH6BYD3vZdkYewHY+j2XodLF+ku2mo6RX2pfjJN5iQqaT5oX0KDO0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KuYxw5RTaph1mJ2b1X4eR9wz74tU9ifrGd1z1SEb47Q=;
	b=XOAJvKHD72EachRmAc9izVgxwdh+8vOwwbGqFxEs4shNnX+PnnO8oxA1+ZOyV2/PFN1G
	 9lddb0img2B5u9KnZkotBI8Auova+zVVP9l+Ua2aQafMkrrqKcP/d94Gpe56reyBI2GEl
	 Jbzi+MnKRwXKsX8o5W92MkLIV8481qtqhGfcDi97k322xnT5uQHlSnM6beqRL9yiR9QXF
	 kshRMWUXPBCWiHnRdieYdnZ5Pt/z+m+cNSqpYSYX5S8Q8ypgzvYiLDkXKX+W7vNHwaGaW
	 8vR2YycDgzcSLDjnRAZ5EfSYGuL+7/1HS/yRftJgVDcWJqpogc20Ol52ALjztOTMHBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0qSE/To+";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D465606A684
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D465606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qSE/To+
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so140856775e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796256227; x=1796861027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KuYxw5RTaph1mJ2b1X4eR9wz74tU9ifrGd1z1SEb47Q=;
        b=0qSE/To+52PxNVuo962+VwoMTR6SQ/zlhgFkmKhZhs0Odb/ZINEYGz+IAVjv5g/jwO
         P9Hms3LAbRy7iIjLt0oMpHtOZAEgGmkiqxtdfsO0q6dtSrqP7gzgz91yYTXI8BHadre0
         Z21U1wZMsoFy7WA8AQDGs6lm1ncjIFuLO8E6fmGGzkbv/Rd4LkifC6t9l3vNGSc0SUX4
         VxSe7qrLQk+M9aWT76AFFai0y0aYPLu3Dsr/TbM4X+vypflBxx7RuWE7FcflCcTihLXn
         c+13Zjg9GM5o5lOPXY28x/qE9dCrLnpYXrp1MpDsX7A7qkGS98CWIdlaFQZlKlQKcl8e
         +9Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256228; x=1796861028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KuYxw5RTaph1mJ2b1X4eR9wz74tU9ifrGd1z1SEb47Q=;
        b=mcQoou/aP2jH8DBySLY+YEDcYRTgzdDY5fGITcmdIKGfbHU+TouQfmgKACPrdItnKU
         gaH8C30/wEJeW34uVFiBoSaauAapMxp7knzIwR/xvLuGvrzp8qRHcgmmfwUoBvobAkxe
         393Qm1vkIP+KdX9IdJUWQUv+BB5YSIg7tPlopG+kj7sKbFPhl0PBRiHiOCQUUCs6dfx7
         d44FE+loA55sWIWaUmnDlw9Fb8cMf0K/HUme9bCqWHYi3+S0cP+VS9yxFfvbZM3oHIoq
         KADblwnU0MLMk2nuirIFuhebSHhXBRfouzcrgbS8aGOShAD9EII3fnhmpKxggt3brn/y
         rq+A==
X-Forwarded-Encrypted: i=1; AL+hErH2EpUoON8mU7TYmo3XJ776s4haP+1RCGBCM/j66fywRp6Cr8+i28rcNhA8at+M2/OWuwo9NUgNLJiX3XA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5BR8BVc6TzOiPG+SZEUc9Dmje4qDsmGyofkMVXSAlBCDZvUD8
	gfDHjho2+R425Os0sVSExfGwx12xyB0zxnsZLIPN5PYVWL5mru4dc+o=
X-Gm-Gg: AZFdTZfMFHNCO0AAK6wgYnY5LrLC+oDS7t5mqy9VikVQlVPFptATZF6pWl5lpU3aE4y
	McinVQgtRVXM/630V9XUSlwFCoMdlItERffndGWFGcSpBVJTy6KMAtcdMh5QiMPgU0PqT8RENAg
	uWSEbpaQypxoOqaLg11GNHYAmxaE06FtcYNdg1r4MzCblobL/8jKXkqlIJwex64UBc/4tKt9T94
	2bfQwlmcKTIsc2LcpJJO6f7E6FocDMN/xzQY+9q3ma4sn1c4BFB2/MYkVIpAsu6MiZtLmd1UcyO
	ihvKN8RbiaFMtWMJgiA79XdzQyLu0ssmdVqQWicL17wVgWXJBu2qO6QY/i2gGWUOdCpF/yikWHN
	kgmi7t9JKWlZiBsXeVilL+718x0ubkgt7PRm+p1oYb+fU0E6ZOiDeNJl8WNP3UyIBPFWpxWPXXp
	cnLW9mFwHudjk3Sk5V/Dn3qAHQQAy2xyPIwDWXJSm3ZGDroJDSRndRw9Vbv9r6G/kZ9h3hLVDEv
	ASqp7ACMqNrb2tAdHV+TgoSstoo7Jmf6Ch4LeWi6awC8wnN2lMYibXW/CRTxGp35ZW6woTft55p
	2xtscSIn0V/61K/ToCkp7ysl8vlfwU7FOruzsxsN31p5ggFsYQMoKxvpmqq8hQN7z7TlrW9RZId
	p/v6a6azZKtPCv5E=
X-Received: by 2002:a05:600c:45d4:b0:4a2:84c:52f3 with SMTP id 5b1f17b1804b1-4bb8880988cmr856954695e9.6.1796256227596;
        Wed, 02 Dec 2026 16:03:47 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055020sm49508025e9.4.2026.12.02.16.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:03:47 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Liu Ying <victor.liu@nxp.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 1/2] drm/bridge: dw-hdmi: use connector->display_info for HDMI and audio detection
Date: Thu,  3 Dec 2026 01:03:39 +0100
Message-Id: <20261203000340.10415-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203000340.10415-1-gianfranco.mariotti94@gmail.com>
References: <20261203000340.10415-1-gianfranco.mariotti94@gmail.com>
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

Currently dw-hdmi only updates hdmi->sink_is_hdmi and
hdmi->sink_has_audio inside dw_hdmi_edid_read() using the deprecated
drm_edid_raw(), drm_detect_hdmi_monitor(), and drm_detect_monitor_audio()
helpers.

This has three issues:
1. When chained to a standalone display-connector (e.g. hdmi-connector
   with its own ddc-i2c-bus), drm_bridge_connector reads EDID through the
   downstream connector bridge and populates connector->display_info,
   bypassing dw_hdmi_edid_read() and leaving sink_is_hdmi and
   sink_has_audio false even for HDMI monitors.
2. When an EDID override or firmware EDID is active,
   connector->display_info reflects the overridden EDID while
   dw_hdmi_edid_read() may not run.
3. When an EDID read fails after a previous HDMI monitor was unplugged,
   dw_hdmi_edid_read() returns NULL without clearing the stale flags,
   whereas drm_edid_connector_update(connector, NULL) resets
   connector->display_info.

Resolve the FIXME in dw_hdmi_edid_read() by latching
connector->display_info.is_hdmi and connector->display_info.has_audio in
dw_hdmi_bridge_atomic_enable() under hdmi->mutex before calling
dw_hdmi_update_power(). Capturing them in .atomic_enable() (rather than
in dw_hdmi_setup()) also avoids racing with connector->display_info
updates and preserves the cached HDMI/audio flags across transient
hotplug unplug/replug cycles handled inside dw_hdmi_irq() before
userspace re-reads EDID.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi.c | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
index d63cd7a9f243b..e24fd67264ce1 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
@@ -2471,7 +2471,6 @@ static const struct drm_edid *dw_hdmi_edid_read(struct dw_hdmi *hdmi,
 						struct drm_connector *connector)
 {
 	const struct drm_edid *drm_edid;
-	const struct edid *edid;
 
 	if (!hdmi->ddc)
 		return NULL;
@@ -2482,19 +2481,6 @@ static const struct drm_edid *dw_hdmi_edid_read(struct dw_hdmi *hdmi,
 		return NULL;
 	}
 
-	/*
-	 * FIXME: This should use connector->display_info.is_hdmi and
-	 * connector->display_info.has_audio from a path that has read the EDID
-	 * and called drm_edid_connector_update().
-	 */
-	edid = drm_edid_raw(drm_edid);
-
-	dev_dbg(hdmi->dev, "got edid: width[%d] x height[%d]\n",
-		edid->width_cm, edid->height_cm);
-
-	hdmi->sink_is_hdmi = drm_detect_hdmi_monitor(edid);
-	hdmi->sink_has_audio = drm_detect_monitor_audio(edid);
-
 	return drm_edid;
 }
 
@@ -3006,10 +2992,14 @@ static void dw_hdmi_bridge_atomic_enable(struct drm_bridge *bridge,
 
 	connector = drm_atomic_get_new_connector_for_encoder(state,
 							     bridge->encoder);
+	if (WARN_ON(!connector))
+		return;
 
 	mutex_lock(&hdmi->mutex);
 	hdmi->disabled = false;
 	hdmi->curr_conn = connector;
+	hdmi->sink_is_hdmi = connector->display_info.is_hdmi;
+	hdmi->sink_has_audio = connector->display_info.has_audio;
 	dw_hdmi_update_power(hdmi);
 	dw_hdmi_update_phy_mask(hdmi);
 	handle_plugged_change(hdmi, true);
-- 
2.25.1

