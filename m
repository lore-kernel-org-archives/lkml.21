Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996499;
	b=mOQF62Ym44rBHjPdpwzaT+HqeIwD7uWjAwTF6yd8ljJKrbMzq/PZULIfvzZqWjEBGdIQ
	 aV4ZTApV6ZLrB/a7BiRCb52Zp0fMpWNHX6RFbtopvqEoQ1tKZ0eOFxH0dQhnadmJK3epP
	 HntEgwVTn/g9yeDDEg95Z3ZkByPz+AqRLDxzFzFTjzkKDSH4DOmPcCxpcvGMPufyPVH88
	 EspoEjRgE/J3B96C0fAmcItilwn0ZKfi0QItiXON4gKYdkm0GTz6g0W4d3AgPidH8xPU/
	 ggbTzqiisHM0OBj64cY76ssuQbQeXkFOEnpWUAelkC5ILczx335n72gto7T6gZACeQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I1BkrDs+HovYsgHM3nZ2gQpbCc0PGvvE+im9VACCnKE=;
	b=ikfi7UT3zHSi+HbwtTcXKgQOX1yHAE5OIXIFJVNPFEqKchQYWKIS4r+RT5wE/EPs1nHA
	 iVYDFx75J3pzzpPxVHEflMrqDvWAD6kHKidfWb98pVlEWLZomAFM0fSYLvo/95YLtHj7M
	 U6sEnUaEP7JvRJbqLL1ktfSJlCDfzglDg/xQuOxqX1S8uhRT+s40dJpYDU5OqMPpnjMwR
	 j8XMkWtWeCa0zU33k2msYwqAvuaQ6KBL2gOmOwI11bKeIXwgUyAndDxKf38OeqtyaXH79
	 6GHz/iMVeQW0Mr40wrXmg+b31dXwzT4nFzVkObmkXhq1QYW1jeowDIJZ25yLZ5rAV8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pwMPtBM/";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB17606A686
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEB17606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwMPtBM/
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5578d07096so104285666b.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996496; x=1797601296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I1BkrDs+HovYsgHM3nZ2gQpbCc0PGvvE+im9VACCnKE=;
        b=pwMPtBM/37Kk+fVbgkDpV2oy3xS3cRy/8fOe+JiYE+zKFHbqnEbTe4TTYx3GjM7e6C
         VdTBhT8duXM74ln8B3Vz+gWeRrGgnBliMv2o/sTG3vkXLVDT373l6n8ZQ9yQtu4SWBa2
         Mbmyc3S9YcqMnjy9n2jfxcvt2NLMG6KdDYeqG0EyrGGU+6BpzUCDsYLf0VuWK2ug4I0o
         ygtFOxrLT4gKarD/HQD1TQ0r56rIF6ytQDUAJRVbsrWkIgEzcDmwmQ/17GNyOxo34ia9
         WLPWeNlzxyq2Nu0BraffBuWJhcNRzUCH5K1Fp9Ltffo/zYjJazfvNXb2YKY6WzgAPKyH
         EZuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996496; x=1797601296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I1BkrDs+HovYsgHM3nZ2gQpbCc0PGvvE+im9VACCnKE=;
        b=tj/V3dJXft7bLxefifTz8++Qij2LLb/1YE3XS3ksz9lMS3R3z+Yk+2z42lpQ7VoI8t
         goto3LSLZG63mgizVXmVnq+r4HBboX/wO1RkFu/qezr0p2m9aAiNAdD1zuml9SvOw0J5
         KRZyoZnEEDjmXR3T39ZSNZStsagB13kFu/b0SntXkcDWx4tvuXEGK5bbjOF4ZVOrovra
         Px7wERQuLcKvLqH5ENLDrtZy7ioHVf2Ok4iUwtjxWAluMqSGaoocvRvtk3MtgIJyD49d
         i90HeoYCOrDIS9BT2neg8OqqGTnlHU+VTpBzj6ferRiK4tJ68ZeCscBMSJtw+qcr4rwu
         eQxA==
X-Forwarded-Encrypted: i=1; AL+hErH0fK/Z5ZI1WyauEOIZJ8wOAZ6pMVbl93x4l8xgspXGqEjbjqPe9J5i/4srV81w0kF2ZHLV5swEnrC4XTg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgLviGtVxA0NBYMYlJifo4i6Qp/H96DHkPl6crD3IK4olCW6Zd
	6pbFUgAXSk4wc3J07ofs6/WCPyGEjc6rfdZDeWV4B78KB13jh5vtsxPz
X-Gm-Gg: AZFdTZcZQz/95/jL15WBY4LLTIONrG4K6ba8OEPlW3+COxI1BxWNJWTHfG5BIQ+hFjZ
	XF8W3crn0UYpfNE6eMp8cOtlyS7+5siWXiSdchteDHRUo7srhuiojADio2Recxs3dIuDKNBu1Mg
	hPgNKkSXWo0dokIqrKlC4wLxmJYDfEVVGcOj6WrDZ5khvdHIv9oF98MlaasVZ4JDrGhEOahSpzu
	3cWOgplcnVr5vHgMJFhgdiE6JCssazt4GeIj27nNaGl/RGuwDUel72EwE37NBIMC1IsXI5KAgov
	dQYDL4qYgxEpcTDdj1CogLKNYwfWaxWuemKpMIdLTO2VqFUuoCakaQ3Z/dp4xMurFnzsR/28D2O
	0302CI5ALYS2Wd53NOD1WxM658dTNGtqMHqdRH1o6fPQA3AIaZFIKmpiioI1MSXoFAy1ELpPEY1
	ROhxIk1OQ8Py9nEoBDUwkzRy1sDFFihl0BFuhRnirNl8caiCzrdB1CCK3dI3d/hvmagtVeEIMdo
	2nFOtpaimkf03hBAXBgjJunccxiMXSSfTENkeRwuIqhVlIXwLHssFm9GqwXkj97tHIwb+54j4vh
	XRCCK7EBMsZJktM6/a4uj5grGZkuvUBlqLpUITvNAL2+nu49Xj1BkjGiwRPdFw7GBWzL256bzeQ
	cg7ZqfntV7jS/IVGXVEpJLboQYgDXgp35
X-Received: by 2002:a17:907:7b8a:b0:c55:45b4:e7b1 with SMTP id a640c23a62f3a-c55d6cfcda3mr131488666b.1.1796996495929;
        Fri, 11 Dec 2026 05:41:35 -0800 (PST)
Received: from xeon ([188.163.112.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099315csm81613166b.47.2026.12.11.05.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:41:35 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 RESEND] drm/panel: panel-lg-ld070wx3: Add support for get_orientation() op
Date: Fri, 11 Dec 2026 15:41:26 +0200
Message-ID: <20261211134127.167532-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Implement the get_orientation() operation using a standard helper. The
Nvidia Tegra Note 7, which uses this panel, has it mounted with a
180-degree rotation, making this change essential for the device correct
work.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/panel/panel-lg-ld070wx3.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-lg-ld070wx3.c b/drivers/gpu/drm/panel/panel-lg-ld070wx3.c
index 0280addb6500d..eed1dc1e1bc31 100644
--- a/drivers/gpu/drm/panel/panel-lg-ld070wx3.c
+++ b/drivers/gpu/drm/panel/panel-lg-ld070wx3.c
@@ -11,6 +11,7 @@
 #include <video/mipi_display.h>
 
 #include <drm/drm_mipi_dsi.h>
+#include <drm/drm_of.h>
 #include <drm/drm_modes.h>
 #include <drm/drm_panel.h>
 #include <drm/drm_probe_helper.h>
@@ -24,6 +25,7 @@ struct lg_ld070wx3 {
 	struct mipi_dsi_device *dsi;
 
 	struct regulator_bulk_data *supplies;
+	enum drm_panel_orientation orientation;
 };
 
 static inline struct lg_ld070wx3 *to_lg_ld070wx3(struct drm_panel *panel)
@@ -110,10 +112,18 @@ static int lg_ld070wx3_get_modes(struct drm_panel *panel,
 	return drm_connector_helper_get_modes_fixed(connector, &lg_ld070wx3_mode);
 }
 
+static enum drm_panel_orientation lg_ld070wx3_get_orientation(struct drm_panel *panel)
+{
+	struct lg_ld070wx3 *priv = to_lg_ld070wx3(panel);
+
+	return priv->orientation;
+}
+
 static const struct drm_panel_funcs lg_ld070wx3_panel_funcs = {
 	.prepare = lg_ld070wx3_prepare,
 	.unprepare = lg_ld070wx3_unprepare,
 	.get_modes = lg_ld070wx3_get_modes,
+	.get_orientation = lg_ld070wx3_get_orientation,
 };
 
 static int lg_ld070wx3_probe(struct mipi_dsi_device *dsi)
@@ -133,6 +143,10 @@ static int lg_ld070wx3_probe(struct mipi_dsi_device *dsi)
 	if (ret < 0)
 		return dev_err_probe(dev, ret, "failed to get supplies\n");
 
+	ret = drm_of_get_panel_orientation(dev->of_node, &priv->orientation);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to get orientation\n");
+
 	priv->dsi = dsi;
 	mipi_dsi_set_drvdata(dsi, priv);
 
-- 
2.53.0

