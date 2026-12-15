Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349147;
	b=p5XaogR2Wv3BtaB6xBIXr1wVeCXWLQcxfDsdHEJ1XlwUNX2B8fOfg4rCBl6ECXxm5H7A
	 4oVcmpZiunEVUZGfhg2e3K4O1vsTFiUevbpbglvtv3v7UeOgxniijP/KBRI5NGizhSb1q
	 P+QKQulM4uiUxv0mI3sNtXpmv6U5EhhoOq7Df3n+MB5HDJoWQW4hW2/RcKq3g1IZHcKXZ
	 xoJUK38KNBoWFFeAssGpTiRAhvUdgqY3jx5sFEsVKquBSXYhRAJARF83S/OzNK2926dS/
	 YhRi244Jf9GKm1glWQtp2mt1vM2YJcdUyXIm3gMbZed9aEDskwsGmymYhYN0soSIXNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349147;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=Fg/l50Z9XVHYPDKKuTQbTy+dGF9NvV5Q5Ev5lOLq9EM=;
	b=Sbuk5+zqrhII67Pawo0I9BYL1D29aDtzozC366PAfK/ERhYXXYZKbUWw99vbYr1/3Kdh
	 3hzcmZB4ruOiISlSgK8ydfB5QQFL5eDppeTq3ZL9/n2EcMa9DX4RBP5z1vGauDnwUBSGu
	 /pKkeipdOeJ3ZfH7CuJH/jQ/u3O9bFns6Cs9jbJsNuWgS8H7YbduS+OTlsdgOdFhx+iL8
	 MDboZEAB7VFIC2OWp9F5bwtW8NeG74hFfT41kWP4ZAjnqjdn/ww/gqfVoWu5a54+4Svb5
	 XkAUfPmrhgcfKoVav0go8rF5wooc+bF11sptMsQUVnt+2ROoCNaevUVoCVoS5er5Dkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=APvyFDP4;
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF8A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF8A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=APvyFDP4
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 202612151538551800760ec400020729
        for <linux-kernel@vger.kernel.org>;
        Tue, 15 Dec 2026 16:38:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Fg/l50Z9XVHYPDKKuTQbTy+dGF9NvV5Q5Ev5lOLq9EM=;
 b=APvyFDP41Cl9OFupzfKnDejRjp8DnJ0/NyAIVU4bjdcEeD5OCzeOZTrUQwHFxUvKUgozKh
 IjZ9zjt0K2c0kpM9GqkqCElGcf7Npv0F4l4QOvQbMEC4rVOWcXAjDDC7mdYZO4U5tUrILf+0
 v5JAvhQ+RjnNkYpEqYqAI+uZcJMy0a5SN94szRDmf1E2/npjVaLKfsRJrL582+k7dYuYhA1U
 5NiUnKwKXJlTAxO3ScDZQll+rL4qMEm/Ocr0+V2fCGHhBoLQ2Bd5XAVgPFwgIrDVFuP6Jscs
 uPlAGY/H1KDHXykYIcxE5sWK2FIc+flAdwTxD2oNhOkF5WOawJJKlakA==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	thierry.reding@gmail.com,
	sam@ravnborg.org,
	victor.liu@nxp.com,
	miquel.raynal@bootlin.com,
	maudspierings@gocontroll.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH 2/2] drm/panel: simple: Add optional reset GPIO
Date: Tue, 15 Dec 2026 16:38:40 +0100
Message-ID: <20261215153840.352578-3-alessandro.zini@siemens.com>
In-Reply-To: <20261215153840.352578-1-alessandro.zini@siemens.com>
References: <20261215153840.352578-1-alessandro.zini@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer

Some panels have a reset input. panel-common.yaml documents reset-gpios
and the panel-simple bindings accept it, but the driver ignores it, so
the pin stays wherever the bootloader left it. In-tree, the GOcontroll
Moduline Display with the BOE AV101HDT-A10 already describes one; the
Goworld TFM19048B and the Techshine TS-P0700031A, whose support is
under review separately, need it too.

Request the GPIO asserted and assert it again before power is removed.
Do it in the runtime PM callbacks, next to the enable GPIO, so the
reset state follows the panel power state. On power-up, keep reset
asserted for 10 ms after the supply and the enable GPIO are on, then
release it before the prepare delay: this gives the supply time to
settle and the panel a defined minimum reset pulse. No panel
description has reset timing yet; a panel_desc field can replace the
constant once a panel needs another value.

Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 drivers/gpu/drm/panel/panel-simple.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index fe93f59c1d8ee..02ec1fbf40ed0 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -43,6 +43,9 @@
 #include <drm/drm_panel.h>
 #include <drm/drm_of.h>
 
+/* Reset hold time after power-up, while no panel describes its own */
+#define PANEL_SIMPLE_RESET_MS	10
+
 /**
  * struct panel_desc - Describes a simple panel.
  */
@@ -156,6 +159,7 @@ struct panel_simple {
 	struct i2c_adapter *ddc;
 
 	struct gpio_desc *enable_gpio;
+	struct gpio_desc *reset_gpio;
 
 	const struct drm_edid *drm_edid;
 
@@ -306,6 +310,7 @@ static int panel_simple_suspend(struct device *dev)
 {
 	struct panel_simple *p = dev_get_drvdata(dev);
 
+	gpiod_set_value_cansleep(p->reset_gpio, 1);
 	gpiod_set_value_cansleep(p->enable_gpio, 0);
 	regulator_disable(p->supply);
 	p->unprepared_time = ktime_get_boottime();
@@ -338,6 +343,11 @@ static int panel_simple_resume(struct device *dev)
 
 	gpiod_set_value_cansleep(p->enable_gpio, 1);
 
+	if (p->reset_gpio) {
+		msleep(PANEL_SIMPLE_RESET_MS);
+		gpiod_set_value_cansleep(p->reset_gpio, 0);
+	}
+
 	if (p->desc->delay.prepare)
 		msleep(p->desc->delay.prepare);
 
@@ -669,6 +679,12 @@ static struct panel_simple *panel_simple_probe(struct device *dev)
 		return dev_err_cast_probe(dev, panel->enable_gpio,
 					  "failed to request GPIO\n");
 
+	panel->reset_gpio = devm_gpiod_get_optional(dev, "reset",
+						    GPIOD_OUT_HIGH);
+	if (IS_ERR(panel->reset_gpio))
+		return dev_err_cast_probe(dev, panel->reset_gpio,
+					  "failed to request reset GPIO\n");
+
 	err = drm_of_get_panel_orientation(dev->of_node, &panel->orientation);
 	if (err) {
 		dev_err(dev, "%pOF: failed to get orientation %d\n", dev->of_node, err);
-- 
2.56.1

