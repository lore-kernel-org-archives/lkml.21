Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436068;
	b=lD8GH6OSQgZZ9hGUGNFZrxEjQ2AYeTiQp/rZvMpUt4mnC9zvo7mknSS0QstNOeKcEk7l
	 wpygLA7tayafRA3RExzUKfb0G600YRXt1X3mTwl7ExQwzvjJaBLFdecDebsGfAUica190
	 68jvYaSzpNgZWYbFC/37uTwNZRtErAUmqpFKD2VU8PpP5vXtlpJzdv7HsHUtb0qtOYXsa
	 OEeOUQ69o3ECrm3Vc0ujIynSuZAWKT9+19Cma7JMCmAOP8UlJjpm6sICEMeiWukaIjnuv
	 ZYrZgJTdcerq+CqopmfK81UYibD+4Yu3Dgd+nbVfRDt60xpyUubVFyYPKVLBqFikF5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
	b=F+UDihKTZHruTxJ9xFryKqWlPjclIDB70v63k/V8crzBZ8MWjHtpWMo+B7l8eLcL37oI
	 HGK8EE8i8MPPrJ1GTsfyZwEJpA/PgKVmv14i3Lvs6i/pFJC/qMB275ICP5YqSBa9rGHxw
	 6Imx6msMXoZ9qY1EdGG6UvJ6KCn+AND//sqBhsLYbWHXodeUXPblMK3sTFs34caIUF0Np
	 J6FTfCXiJUUGE5h6yx7/Kv2Tyf6CXt5z1/eTVDAMEh6to0X95fK32Bqx9Sn0uWR3o7urG
	 qFiQPgKuTOLtkNOxoJIsqEGW9j0j1ZbK+riQAVacndET4xUcFpM4205AGyCsytfvu0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LWdRW10W;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7870A606A681
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7870A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LWdRW10W
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1686385f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436067; x=1798040867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=LWdRW10W6NfEviaA4sgFDe4YqneXoZekeX86gPitJ1NTp2ouH2Dg88sRwnHuYjHal4
         dZAms/z0UBqsnYcrHnlEkDsA11XiLpqCo+oD92Mwz+l/j4runXpjT9X5AavpgH5hJ81C
         k1E3aJc3IL+vbT67xN8wkcOyfAexrzQxfBL713jBRA5qkTK8mRf6fEcLhF9Xp8RYmUhN
         ezOTiyUgIFx47dmh5+cSYUOuHnyH0aCd8cGfYDcqAG9PHvsuVKqkt4tnh+tJt9HkYH6m
         WD+vJJqWcvxThF04mSu7qh43GYzy0rIA0ClaHAcckshwNz4uDQNG+pbfMgEvSosyrm/f
         19+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436067; x=1798040867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=SdyRbfcHc/9MqYhd6mz4O8555/Yrvm+pOLNXKqj2mOW8m2LmFgQQ+chU83Xt/jdc/b
         VrB4n7AyuuFADNHcpSsq6GPxlvm6KIjLPYrrTUaUi2B613GjukhrQaIp/sGWQSSf2EDI
         /xk9OiloEpdQ3sjuQn9Ssd8E1kQDE5ksLOwXPw53MdABX7Se3iULbSkZe29QtsdT6iXV
         onaStYy/Fmk4q1Ah5L2fCIap5ykNkw+aM0CzDUQcb2Z+bzDCtDV4wR6bvp75OSenYRFp
         o6+HAQMQfGwbFFejnUxk/SGBS3yZ7eaWRGBpfiBa4C6jfpSdD7hIrDE7OEbLcISxGAu6
         sC4g==
X-Forwarded-Encrypted: i=1; AL+hErHbbNjWLRCg9PeWBhXOiE6u77YSC+cL4aFe1Gt2OMnUrCtNW7saqFEiXdsZE8N1gCpDkR704uyjSn5ket8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKXRf0RNVIJwndO7LS2LMrUXhLBOVD9iZwkDtrOGvsB9KB1/JC
	nKrp7GxC1AcMUi2BfWnjy4mpPuvNLOeezMiuG7O5ByF+oV7qBrmhoBy60AuSTjOMYrM=
X-Gm-Gg: AZFdTZeS9IQwVOCWoDxYrUmLWT4mFp3ZdFkmUICGkZnzoM960P0LFMloojXy8qCefEh
	OMOh+JMxoPBHmNxw23sZzmgAjyn97RtD0rSDBQhWZ6+Rsml8Kxm4FDJQagbcnlqaV8akEAmVEAi
	z1pznkrIAlK714CleatPhnIa0g5CSxo2snRd6I+5Ndctirs9gBAj8fGxS7UWm+FHvAq+O1ohiOX
	6Mz3kccPphycuVzW0ifNvt+wcmLnrelccqnrb0pBngPlfbV5kAJx5CKEyoSvVJB82cCUFg31DTw
	7OwABQSIxarHteOMsNLIRSiuQoaYAqsVvkczZFhTzC7NpOc+9xuLWXQQ/8L1N7htp7z/Fe7jey0
	r08y/eQf9umMRsVtc3n2TnlKaDztBBlQV0d744j8KAM3NuNEVfIrtSubbDaGLA8YUmK0EnZl6I8
	gmaACIYCP/jviDYFV3dOqEl+/8tQ/sntjn1Rg2ogKjr649Lo2FSQKjd84xWhr0eaE8sbmwbT//m
	8JY/0rdxIATqvpnwyzzKVdI8S0CbZOaaeoGXcxmOvwFqw+veQnKGtCCJ2WZxfEvpBopukMMOVSb
	14iar5bDERvMFDSTSPeQ8PMq+O8/ilpnrQ7qREESzIK3ZIUxlmaa6qZizQVrMwYeoC+maVmD6RW
	ERM3rLuM8RZf6HfCptI4oGX8=
X-Received: by 2002:adf:e011:0:10b0:4eb:d1b:e51f with SMTP id ffacd0b85a97d-4eb0d1be7a1mr2607067f8f.23.1797436066741;
        Wed, 16 Dec 2026 07:47:46 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:46 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 15:47:40 +0000
Subject: [PATCH v3 3/3] thermal/drivers/mediatek: Add GPUEB thermal driver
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
Message-Id: <20261216-mtk-mfg-thermal-v3-3-46e033a34aa2@baylibre.com>
References: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
In-Reply-To: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0

Add a driver for the auxiliary device that the mtk-mfg power domain
driver creates on MT8196. It registers the GPU temperature that the
GPUEB reports as a thermal sensor, so that a thermal zone can monitor
the GPU.

The auxiliary device shares the device tree node of the gpufreq device,
so a thermal zone selects this sensor by referring to that node.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 drivers/thermal/mediatek/Kconfig         |  9 ++++++
 drivers/thermal/mediatek/Makefile        |  1 +
 drivers/thermal/mediatek/gpueb_thermal.c | 51 ++++++++++++++++++++++++++++++++
 3 files changed, 61 insertions(+)

diff --git a/drivers/thermal/mediatek/Kconfig b/drivers/thermal/mediatek/Kconfig
index d82c86d9be56..a721b75d0790 100644
--- a/drivers/thermal/mediatek/Kconfig
+++ b/drivers/thermal/mediatek/Kconfig
@@ -34,4 +34,13 @@ config MTK_LVTS_THERMAL_DEBUGFS
        help
          Enable this option to debug the internals of the device driver.
 
+config MTK_GPUEB_THERMAL
+	tristate "GPUEB GPU temperature driver for MediaTek SoCs"
+	depends on MTK_MFG_PM_DOMAIN
+	help
+	  Enable this option if you want to get GPU temperature
+	  information for MediaTek SoCs such as the MT8196.
+	  The temperature is reported by the GPUEB, the microcontroller
+	  that manages the GPU power and frequency.
+
 endif
diff --git a/drivers/thermal/mediatek/Makefile b/drivers/thermal/mediatek/Makefile
index 1c6daa1e644b..3ec5295e8514 100644
--- a/drivers/thermal/mediatek/Makefile
+++ b/drivers/thermal/mediatek/Makefile
@@ -1,2 +1,3 @@
 obj-$(CONFIG_MTK_SOC_THERMAL)	+= auxadc_thermal.o
 obj-$(CONFIG_MTK_LVTS_THERMAL)	+= lvts_thermal.o
+obj-$(CONFIG_MTK_GPUEB_THERMAL)	+= gpueb_thermal.o
diff --git a/drivers/thermal/mediatek/gpueb_thermal.c b/drivers/thermal/mediatek/gpueb_thermal.c
new file mode 100644
index 000000000000..076520968d05
--- /dev/null
+++ b/drivers/thermal/mediatek/gpueb_thermal.c
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 BayLibre, SAS
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/err.h>
+#include <linux/module.h>
+#include <linux/soc/mediatek/mtk-mfg.h>
+#include <linux/thermal.h>
+
+static int gpueb_thermal_get_temp(struct thermal_zone_device *tz, int *temp)
+{
+	/* GPU off: -ENODATA would get the zone disabled by the thermal core */
+	if (mtk_mfg_get_temp(thermal_zone_device_priv(tz), temp))
+		*temp = THERMAL_TEMP_INVALID;
+
+	return 0;
+}
+
+static const struct thermal_zone_device_ops gpueb_thermal_ops = {
+	.get_temp = gpueb_thermal_get_temp,
+};
+
+static int gpueb_thermal_probe(struct auxiliary_device *adev,
+			       const struct auxiliary_device_id *id)
+{
+	struct thermal_zone_device *tz;
+
+	tz = devm_thermal_of_zone_register(&adev->dev, 0, adev,
+					   &gpueb_thermal_ops);
+
+	return PTR_ERR_OR_ZERO(tz);
+}
+
+static const struct auxiliary_device_id gpueb_thermal_id_table[] = {
+	{ .name = "mtk_mfg_pmdomain.thermal" },
+	{ }
+};
+MODULE_DEVICE_TABLE(auxiliary, gpueb_thermal_id_table);
+
+static struct auxiliary_driver gpueb_thermal_driver = {
+	.id_table = gpueb_thermal_id_table,
+	.probe = gpueb_thermal_probe,
+};
+module_auxiliary_driver(gpueb_thermal_driver);
+
+MODULE_AUTHOR("Alexandre Mergnat <amergnat@baylibre.com>");
+MODULE_DESCRIPTION("MediaTek GPUEB thermal sensor driver");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("MTK_MFG_PM_DOMAIN");

-- 
2.43.0

