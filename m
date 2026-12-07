Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658395;
	b=pknOZrAP4XRWlS8fb0qVTU3GZOLmWVpOEMvXXOITK6K1svFt6Zr8a/MDp4oO2YyDH69Q
	 sf5+ZimZ+zqPD56pueoWHvVSwEQbi8f+agM5XWwaTDjAA/hrE+bhu48wDfzJEIUYQyaVU
	 Oue/33m9Ou1qUDihkG1NHqNRfVzwMCHKn/V7+AiwLF2KbdG+TVkf5ijQmi6R5EHLFPmfi
	 ObufxKQn2V0xyRSvLRUteX+8U/T37PuTJ+K7Vdhjph23z+ukrlQ8UBw+fhSIp98auic2H
	 piszXMdoprF5soKRtmHG1M6FqB1HcZiK9Av92D1DLUWa7r0V0OOUiCJmK4pfA6aQGog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
	b=JwMYMS+aAoi4iQaucgr4hVYnRZHviJuWEOHsyXu/pUXQrSvh96zfF3w9fBftiPYqMzhP
	 A2NP4o9tiJkAhUgz3yN8FKlLVBrRIYtyM9NLUTKm6JsUaGBW+9x+WZ2hBl0K58Sl6GxEr
	 iWKNqg63rXlPDrxCMnZRBSi1XUlcHmiSs35KRdtQLkbZr+vlFG93mmUKn9svFNX7hwDGu
	 er/mF6bhzQItcC6Pj8THjrmuTN7scNQH4pLinQzFb1rR+9x35nfOFBtayFop3mzymZqIC
	 tnWnBoXVHzAfZMC2RTJlBZKhWQIaqMFRvN7pBbZCF1M3EiGx8lblZUt/fK5KMWW8Qng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dWswdACx;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89C7606A687
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D89C7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dWswdACx
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so35344245e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796658393; x=1797263193; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=dWswdACxmp+oM93QdMgzBRZDn5xGggXglZlWDiPTZFdjauYYFLcqEpACsjZ7Mo08sx
         a/oOGwOj7BW0FfOwp+b5X4kVxPIw/ZCfruwlR0m1eHIpxPOl8xeTzsaC22DuulSt4PjU
         5/1Ayid3hMRy2cu0/Jw7Q42KG7O9ZhYaMHlNO7OLApVu14YWWO4PgU0nOs2tQF0WHXiY
         Xz4jN6wQ4JHHxwmDcrr/Rwa1/Ve3F/Q/vAWJGJ4sa617bY8xWqqj0eT3/MIuHyfavDfW
         BYIVzfFK3p7LP23bKM9AWtoMv7E8awiRJhy1oT8e2lehpE8SwwmyzglikjdHdCoY8G5z
         sjKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658393; x=1797263193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=SgJI48qTGEt3to6uD8uVa30/D26f1FCqzth2WS3y3iG0DHi7OSvClJu8J19DkNiowh
         oLjzNV4c2joulgHsibZl8tMOygBPrEhgwceT1Wm3ZySXpw8gTSYlK+CpUtmnfaBvsmz8
         aOlmKWSSiztOrw9vbFSpV7lrQTgXz+RlxH46AqgVZ9EUdNI9j6d34XfaxYbN+vw52EOv
         FIbE6mtwmlAIgn04VZISg+jw92nS5LfjqtjRMtgbkEMX2SfvAQrm5EErgZm47bs3/ALO
         +oe5GYre5sreJqF1JuzJ6ahClG1StLdJ5uLZGyYXzrxarDxVR50yLTfDQa0TmB74iJOi
         0Lkg==
X-Forwarded-Encrypted: i=1; AL+hErExww4sZPpOWg2IyiGRHBqZtu7zItFAiJGX241QLfOOMwhyDuzoUzAHdJci+xYvAtCgClz/s1uUVcaFF8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y2uVoE+2YuF7/njGV/CPllJaeumcakwFVL/CH+FuVQV06MJHy
	lpl31i7X/p+/9I19IJmK6S7uH0nWE00NVhTFBLYIwss8gla9XtGsevCC2rOkKD6RHK4=
X-Gm-Gg: AZFdTZcED+ub42G/L31/lLg1ib0L+aCTWPlhYTSFZ6U9Xs/5G06l9LzVr2QCPYeNYnJ
	atgQWKD2fMx3rRzaH550C/dSYXimUSh1Yy6QYk1aPjl2yTpjgK4e2E3ky9BJU9kH2E23PCrAnJY
	9rBmE6qdBWhOU2Qfr3UVoCif3aPbPeY2SLWFQ41+TSk84U3GSVb0wFrFOef3OHwIDoXJ5m43KWw
	lQwz2PF4LA9W3N87IrV1Dq7bu2DEF8/pQaj1X7RbifI0F2X4NOoZb8lzMdMz9OnJDYfwSdNZtOB
	1tMhRlr1skk0QPhu0RxeoqrWcZ/GN54Bumk0Ah1Zq7QhIvENiCMUJftaryqnfiKdMdcDXUnbjvb
	Wz2D6tu/9AR7Cu+ehmTnAC6jDjWRy5kQaDPVcNJvUvxjdDd5p7cY32L78OVEPuYUa6FseLEdV05
	RMk+ZIedIA5Y7eQ58GhDwvgMfNvxic8tzbl8R1yXBSNXFEHeEYMGMLg0s5j0SunsNxtYa0vqXsT
	tmUVVdkn5Yv9ZQbG3sLomRtUMiDT74N+7gZk0dIK5G7oVqwQjSpuYEr+3ie9EVB8AnytwLGbOrX
	PmGrUT19TNsqeP8FhXbAvj0cj5/7EEINk8rJW3OfbNtIOElDbEXW91U6
X-Received: by 2002:a05:600c:a49:b0:4bb:e8b5:7c8e with SMTP id 5b1f17b1804b1-4bbeb8cf93cmr205208635e9.35.1796658393277;
        Mon, 07 Dec 2026 07:46:33 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm306915845e9.11.2026.12.07.07.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:46:32 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 07 Dec 2026 15:46:22 +0000
Subject: [PATCH v2 3/3] thermal/drivers/mediatek: Add GPUEB thermal driver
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
Message-Id: <20261207-mtk-mfg-thermal-v2-3-794816882aa8@baylibre.com>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
In-Reply-To: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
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

