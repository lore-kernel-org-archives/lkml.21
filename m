Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699556;
	b=VBlZMbP+qwjM2kMtlG2RADaHfDERbjbNMuuXp59J1dIeijGBxD98j66pVlYiEGVuxjqu
	 w8Bucc2a9d9AsE7pdfVjzqCa7jmwrQq+a04WX3REGRhZsLHqSo3kt2oisp3A7pfFjKDNw
	 2FP4WrJ5lVnlHu8EjyyZCElCc9Q2ifEC+7xqKEY0X3kXkfn4oQSU3lDUIY0rV1RcgEyw6
	 f+IC98o3szE+iOjvX5yrzegGnO2ox2UYm0yU0bJ6vRvwjz1wevPBh4419dapTo8eHzVZB
	 lg6rCjxuuunt9weIwtZbgn3JHL0yyQ7G81YDe366VrCHGK6ZgiLGrkrfypWikYbt++A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699556;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=HCf47t2JeqmkwrWwKuIH41HLAKobzDp5BLZnSrAphL0=;
	b=Rw/57GDNAw4xawJnxrCxRFOohZOkFzaqLbFWSRAPeHH+qdYHuZkwJ2aLbpgYp0cWxbhE
	 065q3Y4262L7a1O7Wqj0ewkkKjfPk/C5zTMXaT1e6k9lhlIOrlH/pToxbcW43f+c8VFem
	 IqYCqAUBEe8517y0kJLV1yDAVZAxx+2qR4FOQnw7HZ72cGVnnLLbD/YNEVtGLU0DjKXwh
	 tiNJRSmVE7lRcaJiZ7MKCZTT3W/Hr8X+cCxsXZ78P/RgHbo1AQkNLqMRjfKUxpIKqlIav
	 CfaczrQRxes6OyAJxcyxZ7ScEJvBeekEPyz+8rCFNkXiKiyObTolEnnu9f5uBIuAMow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488A0606A683;
	Thu, 31 Dec 2026 06:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 488A0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip4t1798699503t045198c1
X-QQ-Originating-IP: PBVS57U8pewdt73/2ckCVgxycuF8reBmNQyXcE6WGGQ=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 31 Dec 2026 14:45:00 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4524809507546982640
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Thu, 31 Dec 2026 14:44:31 +0800
Subject: [PATCH v2 2/5] drm/bridge: simple-bridge: keep CH7218A powered for
 HPD
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-b4-ps786-dts-v2-2-c78590cc480e@radxa.com>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
In-Reply-To: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Songjun Li <lisongjun@radxa.com>, Stephen Chen <stephen@radxa.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9336; i=sophon@radxa.com;
 h=from:subject:message-id; bh=Rgc2YCSRH0znM4MfZOJtaukElZI0F/09Y+BJ6xvPvnI=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNmmPx9ryNpGbhLbeWnf1oSLER1bFhhMiTz9TsUytlH0Q
 +3vS47+HaUsDGJcDLJiiiwK8Qxz2Stzrz0VK9WDmcPKBDKEgYtTACbi9J3hn9o+Y02FVb8kDySf
 y1bX5FmafSFUU0WygdHiQrb38XORbowMHVd0RG0igjzFUkVl1sxSttwhF7exW+T0/mBr/en82xU
 5AA==
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NJUpruR5GkPls3cegVRLbL80DB4AvpmpIzR0BLnj5IzXHDKmQuKH0I45
	eujV4zAkDrOmBb896jL4PxEsL+eSeBZA0a+PfRibdi/mAYesYXI2OUyipHlHe64NEm6B0Am
	4Hpwcn9fAO2utjksc0nSXcuZPkgCq9lGVuPPVShBin093JfpxwpETKMXD1m7UTwCeHoGRox
	a/aBVJsC8jZYEaruJnj8jHTQEuy6HVTHkmp7kYe3RfP6uRqk3bokBP3zdx87ZssZY0gkQhm
	hittTSh6AiqZEK20UNFJZnuodyUqIs4GcPUtmnOes4FgTfiMksxdwiGPp8Mecvx6gEUI98l
	CVk05CPtr9kHoVdukeRSu55wfgPy2s+sUCnzESdNBVkVA0qmkgItPqkXNnmrR/eJHgnw5Qv
	LBIgd1tirCarSzdP0gQNn7TNqVRos5z0YmVJVDUhPNYJRwa6ImFsueZkEbZlCUF1uxIrJiL
	Mg8Pl2Rj4lFpIEd32wvmQgUp/CCTafIbV7lfyzdW3rL9uQLC45nLL+OuNrHtndMsRP64na5
	ohooeQJkxwreTdnFxhI93FRrHYQKBMT9z4THwFEs9ISwTL7piiCl4NCXZ0ebeyaNobvBIor
	9vmHt04YgrSY1PgnmecsjkjktRlroA06cKD+sTh5quX71Zr0VFf48iCQrrEs8FLXsZl7tz6
	aqVaJ7GaO/ZqoqVde+dZW6wBfCEo5pkqCT9GQ++TKzEA+YuJQS1LahvYByC4gNIIdtrzeNQ
	sJJ1ZUK11WA0HHBrta7Nls1TyCkWWvhKGaHKPig7fWq/TWshDb/5e6xcJy6QScCeM3xGEqQ
	TsZ8Iy1OlLGg/uMflntk8xRA3WQ4c19u3zhuoaFMpPVNQIk6s95dhkp0WZO/sRVbnJhJmPw
	Sp+Lm4yBFhQNjpoZUNHwWT4+00jACnZyRsCjR8fjjwqo9B39LMiXtntgGEL9Lj4nlu6yuUw
	4L7CiYY0WdsaRWiVFyAyhmzhHkvYXcRcNPIHgWWKGdfKVC6AV5dSnWEcXEC3GqLQiW8EiVO
	erIh7djf0p0nV/9MPYXigmvCm/+mU0Cjo+7kb54fLdHJq6iPhKb6GzBbRwY29N73z/Z1BmJ
	A==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

The CH7218A needs power to signal HPD and respond to DisplayPort AUX
transactions. On the Radxa DragonStation 6, the display remains
disconnected when the bridge supply is first enabled at modeset time.
The source needs to detect the sink before it can select a mode.

Power the CH7218A before registering the bridge and keep it powered
while the output is blanked. Use the regular system sleep callbacks
so that GPIO expanders and regulator suppliers on an I2C bus are
still accessible when the bridge powers down and back up.

Link the display controller to the bridge so it suspends first and
resumes after the bridge. If power-up fails on resume, retry it on
the next atomic enable without taking a second regulator reference.

Fixes: f146c6086b79 ("drm/bridge: simple: add Chrontel CH7218A")
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/gpu/drm/bridge/simple-bridge.c | 152 +++++++++++++++++++++++++++++++--
 1 file changed, 147 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/bridge/simple-bridge.c b/drivers/gpu/drm/bridge/simple-bridge.c
index a1a1d8c4c035..107a98803a06 100644
--- a/drivers/gpu/drm/bridge/simple-bridge.c
+++ b/drivers/gpu/drm/bridge/simple-bridge.c
@@ -11,11 +11,13 @@
 #include <linux/of.h>
 #include <linux/of_graph.h>
 #include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/regulator/consumer.h>
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
 #include <drm/drm_crtc.h>
+#include <drm/drm_device.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
@@ -23,6 +25,7 @@
 struct simple_bridge_info {
 	const struct drm_bridge_timings *timings;
 	unsigned int connector_type;
+	bool needs_power_for_hpd;
 };
 
 struct simple_bridge {
@@ -31,8 +34,12 @@ struct simple_bridge {
 
 	const struct simple_bridge_info *info;
 
+	struct device		*dev;
+	struct device_link	*link;
 	struct regulator	*vdd;
 	struct gpio_desc	*enable;
+	bool			hpd_vdd_enabled;
+	bool			hpd_powered;
 };
 
 static inline struct simple_bridge *
@@ -101,6 +108,16 @@ static const struct drm_connector_funcs simple_bridge_con_funcs = {
 	.atomic_destroy_state	= drm_atomic_helper_connector_destroy_state,
 };
 
+static void simple_bridge_detach(struct drm_bridge *bridge)
+{
+	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
+
+	if (sbridge->link) {
+		device_link_del(sbridge->link);
+		sbridge->link = NULL;
+	}
+}
+
 static int simple_bridge_attach(struct drm_bridge *bridge,
 				struct drm_encoder *encoder,
 				enum drm_bridge_attach_flags flags)
@@ -108,10 +125,18 @@ static int simple_bridge_attach(struct drm_bridge *bridge,
 	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
 	int ret;
 
+	/* Restore HPD before the display controller resumes sink detection. */
+	if (sbridge->info->needs_power_for_hpd) {
+		sbridge->link = device_link_add(bridge->dev->dev, sbridge->dev,
+						DL_FLAG_STATELESS);
+		if (!sbridge->link)
+			return -EINVAL;
+	}
+
 	ret = drm_bridge_attach(encoder, sbridge->bridge.next_bridge, bridge,
 				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (ret < 0)
-		return ret;
+		goto err_detach;
 
 	if (flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR)
 		return 0;
@@ -124,12 +149,63 @@ static int simple_bridge_attach(struct drm_bridge *bridge,
 					  sbridge->bridge.next_bridge->ddc);
 	if (ret) {
 		DRM_ERROR("Failed to initialize connector\n");
-		return ret;
+		goto err_detach;
 	}
 
 	drm_connector_attach_encoder(&sbridge->connector, encoder);
 
 	return 0;
+
+err_detach:
+	simple_bridge_detach(bridge);
+	return ret;
+}
+
+static int simple_bridge_disable_vdd(struct simple_bridge *sbridge)
+{
+	int ret;
+
+	if (!sbridge->hpd_vdd_enabled)
+		return 0;
+
+	ret = regulator_disable(sbridge->vdd);
+	if (!ret)
+		sbridge->hpd_vdd_enabled = false;
+
+	return ret;
+}
+
+static int simple_bridge_power_on_for_hpd(struct simple_bridge *sbridge)
+{
+	int ret;
+
+	if (sbridge->hpd_powered)
+		return 0;
+
+	if (sbridge->vdd && !sbridge->hpd_vdd_enabled) {
+		ret = regulator_enable(sbridge->vdd);
+		if (ret)
+			return ret;
+
+		sbridge->hpd_vdd_enabled = true;
+	}
+
+	ret = gpiod_set_value_cansleep(sbridge->enable, 1);
+	if (ret) {
+		simple_bridge_disable_vdd(sbridge);
+		return ret;
+	}
+
+	sbridge->hpd_powered = true;
+	return 0;
+}
+
+static void simple_bridge_power_off(void *data)
+{
+	struct simple_bridge *sbridge = data;
+
+	gpiod_set_value_cansleep(sbridge->enable, 0);
+	simple_bridge_disable_vdd(sbridge);
 }
 
 static void simple_bridge_enable(struct drm_bridge *bridge,
@@ -138,6 +214,14 @@ static void simple_bridge_enable(struct drm_bridge *bridge,
 	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
 	int ret;
 
+	if (sbridge->info->needs_power_for_hpd) {
+		/* Retry if the supply or the enable GPIO failed on resume. */
+		ret = simple_bridge_power_on_for_hpd(sbridge);
+		if (ret)
+			drm_err(bridge->dev, "Failed to power on bridge: %d\n", ret);
+		return;
+	}
+
 	if (sbridge->vdd) {
 		ret = regulator_enable(sbridge->vdd);
 		if (ret)
@@ -152,6 +236,9 @@ static void simple_bridge_disable(struct drm_bridge *bridge,
 {
 	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
 
+	if (sbridge->info->needs_power_for_hpd)
+		return;
+
 	gpiod_set_value_cansleep(sbridge->enable, 0);
 
 	if (sbridge->vdd)
@@ -163,6 +250,7 @@ static const struct drm_bridge_funcs simple_bridge_bridge_funcs = {
 	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.attach		= simple_bridge_attach,
+	.detach		= simple_bridge_detach,
 	.atomic_enable = simple_bridge_enable,
 	.atomic_disable = simple_bridge_disable,
 };
@@ -171,12 +259,14 @@ static int simple_bridge_probe(struct platform_device *pdev)
 {
 	struct simple_bridge *sbridge;
 	struct device_node *remote;
+	int ret;
 
 	sbridge = devm_drm_bridge_alloc(&pdev->dev, struct simple_bridge,
 					bridge, &simple_bridge_bridge_funcs);
 	if (IS_ERR(sbridge))
 		return PTR_ERR(sbridge);
 
+	sbridge->dev = &pdev->dev;
 	sbridge->info = of_device_get_match_data(&pdev->dev);
 
 	/* Get the next bridge in the pipeline. */
@@ -195,9 +285,11 @@ static int simple_bridge_probe(struct platform_device *pdev)
 	/* Get the regulator and GPIO resources. */
 	sbridge->vdd = devm_regulator_get_optional(&pdev->dev, "vdd");
 	if (IS_ERR(sbridge->vdd)) {
-		int ret = PTR_ERR(sbridge->vdd);
-		if (ret == -EPROBE_DEFER)
-			return -EPROBE_DEFER;
+		ret = PTR_ERR(sbridge->vdd);
+		if (ret == -EPROBE_DEFER ||
+		    (ret != -ENODEV && sbridge->info->needs_power_for_hpd))
+			return dev_err_probe(&pdev->dev, ret,
+					     "Unable to retrieve vdd regulator\n");
 		sbridge->vdd = NULL;
 		dev_dbg(&pdev->dev, "No vdd regulator found: %d\n", ret);
 	}
@@ -208,6 +300,21 @@ static int simple_bridge_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, PTR_ERR(sbridge->enable),
 				     "Unable to retrieve enable GPIO\n");
 
+	platform_set_drvdata(pdev, sbridge);
+
+	/* HPD must work before the first modeset and while the output is off. */
+	if (sbridge->info->needs_power_for_hpd) {
+		ret = devm_add_action_or_reset(&pdev->dev, simple_bridge_power_off,
+					       sbridge);
+		if (ret)
+			return ret;
+
+		ret = simple_bridge_power_on_for_hpd(sbridge);
+		if (ret)
+			return dev_err_probe(&pdev->dev, ret,
+					     "Failed to power on bridge\n");
+	}
+
 	/* Register the bridge. */
 	sbridge->bridge.of_node = pdev->dev.of_node;
 	sbridge->bridge.timings = sbridge->info->timings;
@@ -279,6 +386,7 @@ static const struct of_device_id simple_bridge_match[] = {
 		.compatible = "chrontel,ch7218a",
 		.data = &(const struct simple_bridge_info) {
 			.connector_type = DRM_MODE_CONNECTOR_HDMIA,
+			.needs_power_for_hpd = true,
 		},
 	}, {
 		.compatible = "mstar,tsumu88adt3-lf-1",
@@ -322,11 +430,45 @@ static const struct of_device_id simple_bridge_match[] = {
 };
 MODULE_DEVICE_TABLE(of, simple_bridge_match);
 
+static int simple_bridge_suspend(struct device *dev)
+{
+	struct simple_bridge *sbridge = dev_get_drvdata(dev);
+	int ret;
+
+	if (!sbridge->info->needs_power_for_hpd)
+		return 0;
+
+	ret = gpiod_set_value_cansleep(sbridge->enable, 0);
+	if (ret)
+		return ret;
+
+	sbridge->hpd_powered = false;
+	ret = simple_bridge_disable_vdd(sbridge);
+	if (ret)
+		simple_bridge_power_on_for_hpd(sbridge);
+
+	return ret;
+}
+
+static int simple_bridge_resume(struct device *dev)
+{
+	struct simple_bridge *sbridge = dev_get_drvdata(dev);
+
+	if (!sbridge->info->needs_power_for_hpd)
+		return 0;
+
+	return simple_bridge_power_on_for_hpd(sbridge);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(simple_bridge_pm_ops, simple_bridge_suspend,
+			       simple_bridge_resume);
+
 static struct platform_driver simple_bridge_driver = {
 	.probe	= simple_bridge_probe,
 	.driver		= {
 		.name		= "simple-bridge",
 		.of_match_table	= simple_bridge_match,
+		.pm		= pm_sleep_ptr(&simple_bridge_pm_ops),
 	},
 };
 module_platform_driver(simple_bridge_driver);

-- 
2.56.1

