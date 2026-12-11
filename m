Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971772;
	b=cspyS/MxJgjhC2+qHko2Fmiuw/uy5Z8W9Hvsmczs9DEQVKbcDwFUdGnMgQ1abE5vlMgB
	 YzbQszfNPho1XPERj9MViJDvESQw9bPKw56TnHy6us6/SXGuNTzNOz1BvTxyxabavdaik
	 0YAFnRlJnKAGgX6e6YqhV2ZAoXhGCGcLKsZKBN23ZuF/0XEaQ7dUp5zcsVdtL1ZcnKznf
	 oD3VE9YahbPv+iBdlSSWOcPLzevePSwDxfwVNbHG9eiPz8xsz3mTfELe4r3bQKwlGD4VY
	 sGMzNZBdQ5fYMd7z4hsooZA5UQZ4BfUAQc0ITr4dxgVSQs3NkUN/Xwf2TsHrxxtzJpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SgHBk5vZNeLZaea7tMezybbfjO1Lp9tPMCAvMquutYE=;
	b=N9chb+WIcP7MZmBnjETBWwJYK3/BfpXMvHRpLllK/LlEVl0Vwr8r3tKOeA0CsSYjay8G
	 FrC1xgPtMYCZL730UOBTZ1VrrVeglbVCKyDLgahHcFUyQQsgIAC1HEa1RumKRM8gj613x
	 aocy6G0/OujFxGl2pRLSg2eqTW+FyAEYA3BnWIao0rOe+gujFpHhPeP6mh6KhYyrlmUpD
	 m/G6upC8sQZS12+uQi7Tv42HrbRSxQnfUwUJUi4WzCQ/WBqOThg4JHkln/BiyoGuGccog
	 kefeuaVY0L6RwwRS7bQeSFqbqFuN/Eq1DTsM1ememhDUkplx4/JIpI/8UZ3HxO9J6Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irXDrX2O;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F794606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F794606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irXDrX2O
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so549925eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796971771; x=1797576571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SgHBk5vZNeLZaea7tMezybbfjO1Lp9tPMCAvMquutYE=;
        b=irXDrX2OAWkAodWsDMrsF10kW/QHgobU90jSa79PAML3mDRMlrdVzs/iY+vmC86dor
         7+XLAf3wjehmWO4clK/zT0b4yCqWqmVvMNV7dumw/NkkbLw+FTeQU3w0Ot7qiuncX0K4
         0oqNja+5WVPFKYhhnjH9b5ki/0ralJjqbGHsiU0Jb31ffKKCMjSBvB1neHmc1/Z6sKPo
         GFfBi+FMW3ALnmjnZM5Qo5PbUuXEDd/22UbdxVkK5aTVx7xptEMfChimvazl/BMiUnI/
         mQNbNv0ouvDQvyVSmnYmbhMSm0izB90T8ZB2qezdSbpjZmf4uSKTXCZKyzoj3uCxqIZe
         oGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971771; x=1797576571;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SgHBk5vZNeLZaea7tMezybbfjO1Lp9tPMCAvMquutYE=;
        b=GjqO5tJZHNFwoBnbMYNa31BjCuzu0EetQboGfUmWWo1eLMqeO/y0nH2CKPsED5oJi8
         DbGacTctEwA3RglSciP2WJYizNeXpmUxu42SmqfB49ScX5zUC0KNnow0Enx15SjRiB3b
         wSUgQz9Qjy4h/4xhAYr48aFzUuqsjlOwR3sdRIVFumn6y+Lo43NUfv7AiJXVAYEnWhwe
         ZalxMc7giUEnlOroxAD8nzBZ8RL95NYgH1Am9QnjdedDwYe676quG05UXS73WLpAypUX
         GCKRk1/xcun9JKv2Eg67PbOaQl13qQcSRBrSnDCpoKl4SnbhIUV9XSuluyNvwT5dXtJj
         vAbA==
X-Forwarded-Encrypted: i=1; AL+hErFIjLRoLOR7+QxqfGnm7QQimISaJg4cbnSwyo+mDo+FabFvJAt54Onl8D60mf/Gt/TIGsNGuEC6YRXhop4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1Ema2pHAzFhrGETOwx0bZHCaGcEnnSGiz53ovdmKbq7cL1xc4
	dGGMdfoNPYNEYbkeyvDt7f2fGA7GcD1HvnUw26xijifiuUsBJhzUlY4B
X-Gm-Gg: AZFdTZcUnIfqat6AE9xHVe+b9f7CdLoyhsz9QBFkpP7RBCX+hnCNGCrvhzZOyXNdPzN
	ZQ/HzMpXZANYr0TG7W0qL5Mkx75wpdC9s2QItawItVR/7q2YWZnEhNvk+LcRhL8GITPm0EKutVE
	6AdpaZKRDGckajyP7XvnZbjuNNYf9dVzGIE6Wi9FoZzQXs0tr8LHuJ3gSlF5jf9PSqDgHarUrRF
	sLtgWxeLSlC8EEin/wCFDzjW81tEuLscs2VRYSNtP6hqUBYZwNYVI5I4Et9bq2o/prmHsFwjLnS
	9QFPy4PaWRNVZ2B6jTwhxS1nruv03zQOC2F2M05+lHMOfFSV+rThddsE3/3d9/ugUd9tRnujJdQ
	UgQ+P35s42lzO+X/6Pi0nxrweVAS6bXNHxylyxV5nRXO5VISRLQ5gWJhiubTDrFLA244rSlKT3E
	XlcosRCmiqQi/k5V7eWiwDxlRdbbyV7DJ8ivQ8G1cgkgP9NYD3GnY5Zd49q7PkzULMDFA3cIZvy
	hTyI1Mm3hwwavcu4GL0vBxIAEBtLBTDhymuFiIJEN28tkd7XmngiC28mRlxarzGiqjul9R2v8yt
	0R1iGfMnD3kbkknD/hHzkvHROoSVwRmmaoOVCV0mnBEbYA==
X-Received: by 2002:a05:7300:80c5:b0:368:7c2d:a612 with SMTP id 5a478bee46e88-389e35f4883mr1544560eec.10.1796971771024;
        Thu, 10 Dec 2026 22:49:31 -0800 (PST)
Received: from evo.www.tendawifi.com ([103.98.7.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773ce96sm2538108eec.9.2026.12.10.22.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:49:30 -0800 (PST)
From: Archit More <architmore303@gmail.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Archit More <architmore303@gmail.com>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/bridge: ti-tdp158: stop using deprecated devm_drm_of_get_bridge()
Date: Fri, 11 Dec 2026 12:18:09 +0530
Message-Id: <20261211064810.26387-1-architmore303@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Switch from devm_drm_of_get_bridge() to of_drm_get_bridge_by_endpoint()
as deprecated

Since of_drm_get_bridge_by_endpoint() returns a refcounted bridge,
store it in bridge.next_bridge instead of next in tdp158 struct,
so the bridge reference is automatically put.

Drop select DRM_PANEL_BRIDGE from Kconfig.

Signed-off-by: Archit More <architmore303@gmail.com>
---
Compile-tested only on x86_64 (W=1, CONFIG_DRM_TI_TDP158=m); no hardware available.

 drivers/gpu/drm/bridge/Kconfig     |  1 -
 drivers/gpu/drm/bridge/ti-tdp158.c | 10 ++++------
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index 43f4e0cc9bd2..a02be3d8f385 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -444,7 +444,6 @@ config DRM_TI_DLPC3433
 config DRM_TI_TDP158
 	tristate "TI TDP158 HDMI/TMDS bridge"
 	depends on OF
-	select DRM_PANEL_BRIDGE
 	help
 	  Texas Instruments TDP158 HDMI/TMDS Bridge driver
 
diff --git a/drivers/gpu/drm/bridge/ti-tdp158.c b/drivers/gpu/drm/bridge/ti-tdp158.c
index 8e3e99cbe41a..93e23ebe38c4 100644
--- a/drivers/gpu/drm/bridge/ti-tdp158.c
+++ b/drivers/gpu/drm/bridge/ti-tdp158.c
@@ -8,11 +8,9 @@
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
-#include <drm/drm_panel.h>
 
 struct tdp158 {
 	struct drm_bridge bridge;
-	struct drm_bridge *next;
 	struct gpio_desc *enable; // Operation Enable - pin 36
 	struct regulator *vcc; // 3.3V
 	struct regulator *vdd; // 1.1V
@@ -52,7 +50,7 @@ static int tdp158_attach(struct drm_bridge *bridge,
 {
 	struct tdp158 *tdp158 = bridge->driver_private;
 
-	return drm_bridge_attach(encoder, tdp158->next, bridge, flags);
+	return drm_bridge_attach(encoder, tdp158->bridge.next_bridge, bridge, flags);
 }
 
 static const struct drm_bridge_funcs tdp158_bridge_funcs = {
@@ -74,9 +72,9 @@ static int tdp158_probe(struct i2c_client *client)
 	if (IS_ERR(tdp158))
 		return PTR_ERR(tdp158);
 
-	tdp158->next = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
-	if (IS_ERR(tdp158->next))
-		return dev_err_probe(dev, PTR_ERR(tdp158->next), "missing bridge");
+	tdp158->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
+	if (IS_ERR(tdp158->bridge.next_bridge))
+		return dev_err_probe(dev, PTR_ERR(tdp158->bridge.next_bridge), "missing bridge");
 
 	tdp158->vcc = devm_regulator_get(dev, "vcc");
 	if (IS_ERR(tdp158->vcc))
-- 
2.34.1

