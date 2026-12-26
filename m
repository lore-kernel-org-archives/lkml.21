Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273747;
	b=1SNB1qluhdq4bd6y009dKztT5j6f9vc0XoJM9U/HtM/BAWfFfP+meUmEFHJf6BBAWcPO
	 qC2Fh35Hj0JUaP/qjnwa8M8rr38jzmDDNnHFum9c4TzPO8I6aeQMlc8HbF3xwx9f9g3j8
	 abnNlv2wHirx+IUc4uEgbGBfDH0+asV6CjT1P0RO0SEbBqZC1EMeVD39tAnmd2rrHc3Rk
	 uvuG0xgq+TiJ2ILysFOb0/knAXKR/QSSI9G+LPcFcLBJ1DIr0cXTu6y9vvvx1WAgoqUU/
	 kMigQm9r0w8iNMq2cpW9ggeRVfzh5QJpUI2Cliae6NyxikbUz8KzBH/VVkLMZwHOjwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pOBVPKvmlgiKezjdT/EpB7TRTfySMo+pTTduc5kNGLQ=;
	b=PmAgfCodbYVuKHX1UZfl0fMmw4KWAg8GLAIjwwKVyltyIrUyKMEpgtoDIxtOCmu3SS7I
	 rIjMG5uBoctt4RwNyW1tRaYg1wn9eypUPXPbSe52M+hLMaEtDrpyRh1i93/0EtcRmcDTh
	 EZMxSih0J4YVwZQc4X2dbyEYTutoyatzaHRHzTWuLI8oT13qcVgqDHoQAx9qTVtgAbbjm
	 P3G4oDZiBsTloRf1YetHH1g/cQUJi6ymz8sBo/smCCamOxwgQWEDO7eieAH4GilGfVgNj
	 dHGqkZtHtED5/3dT7OfeG/HWUgQfw0+5XqxlGTII0r8poXhl5acCBZgj29Muabht5rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GTdl8fWl;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFEF606A33B
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFEF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GTdl8fWl
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso4846994a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273745; x=1798878545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOBVPKvmlgiKezjdT/EpB7TRTfySMo+pTTduc5kNGLQ=;
        b=GTdl8fWlMa6ilNGHWSJ3fjcdog47niteDq6yRc5aPdA75txHxKPcfWPLQb2uI/v+d5
         GiHyDqUfDxi49fV1JK9F4K8YLpYsfhXjCgdXlg7ronrIyMoGGL8e8+M3ONeLbheJHcPF
         FSTBRy1LVkAPTKsQon3m5KRTPg4GpQWwVdWwf1vBJ241wUNj34q7Jll7Ip4eywprGx3J
         ycT7qhXWNLpMqSkLBj/AlvGcT3ym50znxKVv5OT36+0QF+piK3GAw4VBcY5tADdf302r
         9FEQnavteMdZ/hgb/xD5YmyPAlo//x51Fucy3stgY1dT08nko9fA8g0Iu116HgCwHxuk
         Un2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273745; x=1798878545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pOBVPKvmlgiKezjdT/EpB7TRTfySMo+pTTduc5kNGLQ=;
        b=aZcjYWTZUpLXFwD4iuA/wWiCiZ0/kiokKNEcz+tGtJYrHloqH7EgODszeMc/i3eFu/
         F7nJb2KpqdvhYBv+AqvEUoOovFaA2bMExJxIPzuOOz/6t5FlE96sVsiJrlqLFB8MKue4
         kKoEmDt7pn1vAvkoljkl90z7PfuuRDCLL1Lxn6oQLCOw0X64cmZNIPRLcniaby/cCy9q
         6hinLXXfboHTr5whD7Wbm/HBZns5Gn74tqjEq7Kq2wflimxR8a35fxScFwhDUkf5h7Xw
         5TedtJom4vohOPitrEXYe0NhskACU3CFFlO6WcrTwK5+/iNfOpLkJVrcMbTGfcNb5ecG
         tOlQ==
X-Forwarded-Encrypted: i=1; AL+hErHzUltoeLRE3AiB6r67YnJu2uovs0e0xM0K/Z24fv71U5Gumqcdbq050D8A1FtMktUfH7rXlwb8je8YBW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoLz0x6H9NQ42mm+ace+GGrJoBXfQqwY2rQ1gt300w304wOnVE
	bOcvm7EWuBKtXtk3UMgT9otbaSBaoLeQW/+MgfXeEtWg6DPFupQo/mqedU6MJwLS93N8jciM5pZ
	pOdBwAm8=
X-Gm-Gg: AZFdTZc1v0lJpYMFOE7zPReSiu20bo+V2pgJ9uLZHdp+Xks12W10n0xvtulrR+c2sme
	DrBZyeZ7gNFdVWSnPN+G9dnMruO7NGFCJYh3keibdLXp2QeghqTyJe8TeUonGnZwS6dVkZXCu3T
	xloUX7RFVlxXIp06SWragzI06vYlJf07mjPR59MW3/g7JNBHUa4op9jSQb5ISEffQFzbLO1wHQX
	XZT+2fGoV9CmAOFQvyZk1mLIkGrkshqo6DstiGEIz1hm5eEdiTncfKvhoj2qj5lYPekTT/j+csl
	5vXahHoKY3M4iFvXeTDfG36piTJVXS0DeU/vZ9f5SKZyVg1uulcRje5Y6HcNRkYHRCKU5ik/b3j
	KU5HCSk/YnXK6bdT/aPH+J4gTKFEmDBXcTJKx9YzlaT95yvqw8kjx3PtBcTvJ5Cr0NYB1buwEe8
	qkfEh2Vi2pv47+lU9dAy/WST5Y60TkutC31RlfMGb4Br0mIfxQTHYIChgpJksimysCMyQqo47k6
	t0irizeCX7il0iBLq3TJ98dcwhd490Zs4WreR81pD8iWabI1LrcteyBjLMX/Shfur6O68lpOuj1
	x0GtahcfaCppVcDGGoMNVdmYjVKsP3xAlG+QeXfHMZJBSPehbb0BUxI2INxtLCReZcNsRJbVcv1
	K4o2jMQ2VeBkRbe9d3Y7yyBQmF8MNJcPpFthqavU=
X-Received: by 2002:a05:6402:448c:b0:6d6:8c47:d8b with SMTP id 4fb4d7f45d1cf-6d68c471864mr3214360a12.33.1798273745401;
        Sat, 26 Dec 2026 00:29:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:04 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:55 +0000
Subject: [PATCH v9 2/9] pmdomain: samsung: convert to using regmap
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-gs101-pd-v9-2-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
In-Reply-To: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

On platforms such as Google GS101, direct MMIO register access to the
PMU registers does not necessarily work (writes require Arm SMCCC calls)
and access must happen via a regmap created by the PMU driver instead.

Convert the existing MMIO accesses to a regmap wrapper so a follow-up
commit can acquire the PMU-created regmap without changing the rest of
the driver.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/Kconfig             |   1 +
 drivers/pmdomain/samsung/exynos-pm-domains.c | 113 +++++++++++++++++++++------
 2 files changed, 88 insertions(+), 26 deletions(-)

diff --git a/drivers/pmdomain/samsung/Kconfig b/drivers/pmdomain/samsung/Kconfig
index 0debfe36b00a..f7f21953ccae 100644
--- a/drivers/pmdomain/samsung/Kconfig
+++ b/drivers/pmdomain/samsung/Kconfig
@@ -4,5 +4,6 @@ if SOC_SAMSUNG
 config EXYNOS_PM_DOMAINS
 	bool "Exynos PM domains" if COMPILE_TEST
 	depends on (ARCH_EXYNOS && PM_GENERIC_DOMAINS) || COMPILE_TEST
+	select REGMAP_MMIO
 
 endif
diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 824ffc0b9c3c..6b2d6bee30a9 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -9,15 +9,18 @@
 // conjunction with runtime-pm. Support for both device-tree and non-device-tree
 // based power domain support is included.
 
-#include <linux/io.h>
+#include <linux/delay.h>
 #include <linux/err.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/limits.h>
+#include <linux/minmax.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
-#include <linux/slab.h>
 #include <linux/pm_domain.h>
-#include <linux/delay.h>
-#include <linux/of.h>
-#include <linux/of_address.h>
 #include <linux/pm_runtime.h>
+#include <linux/regmap.h>
+#include <linux/slab.h>
 
 struct exynos_pm_domain_config {
 	/* Value for LOCAL_PWR_CFG and STATUS fields for each domain */
@@ -28,7 +31,7 @@ struct exynos_pm_domain_config {
  * Exynos specific wrapper around the generic power domain
  */
 struct exynos_pm_domain {
-	void __iomem *base;
+	struct regmap *regmap;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
 };
@@ -36,31 +39,50 @@ struct exynos_pm_domain {
 static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 {
 	struct exynos_pm_domain *pd;
-	void __iomem *base;
 	u32 timeout, pwr;
-	char *op;
+	int err;
 
 	pd = container_of(domain, struct exynos_pm_domain, pd);
-	base = pd->base;
 
 	pwr = power_on ? pd->local_pwr_cfg : 0;
-	writel_relaxed(pwr, base);
+	err = regmap_write(pd->regmap, 0, pwr);
+	if (err) {
+		pr_err("Regmap write for power domain %s %sable failed: %d\n",
+		       domain->name, power_on ? "en" : "dis", err);
+		return err;
+	}
 
-	/* Wait max 1ms */
+	/*
+	 * Wait up to 10 sleep retries (~1 ms). Avoid
+	 * regmap_read_poll_timeout{,_atomic}() because their ktime_get()-based
+	 * 1 ms timeout can expire after a single iteration during early boot
+	 * when clock resolution is 10 ms. Counting retries avoids that and
+	 * skips ktime_get() when the first read already matches, whereas
+	 * iopoll's atomic helper busy-waits.
+	 */
 	timeout = 10;
+	while (true) {
+		unsigned int val;
+
+		err = regmap_read(pd->regmap, 0x4, &val);
+		if (err || (val & pd->local_pwr_cfg) == pwr)
+			break;
 
-	while ((readl_relaxed(base + 0x4) & pd->local_pwr_cfg) != pwr) {
 		if (!timeout) {
-			op = (power_on) ? "enable" : "disable";
-			pr_err("Power domain %s %s failed\n", domain->name, op);
-			return -ETIMEDOUT;
+			err = -ETIMEDOUT;
+			break;
 		}
+
 		timeout--;
 		cpu_relax();
 		usleep_range(80, 100);
 	}
 
-	return 0;
+	if (err)
+		pr_err("Power domain %s %sable failed: %d\n", domain->name,
+		       power_on ? "en" : "dis", err);
+
+	return err;
 }
 
 static int exynos_pd_power_on(struct generic_pm_domain *domain)
@@ -102,6 +124,31 @@ static const char *exynos_get_domain_name(struct device *dev,
 	return devm_kstrdup_const(dev, name, GFP_KERNEL);
 }
 
+static struct regmap *exynos_pd_init_regmap(struct device *dev,
+					    const struct resource *res)
+{
+	const struct regmap_config reg_config = {
+		.reg_bits = 32,
+		.val_bits = 32,
+		.reg_stride = sizeof(u32),
+		.use_relaxed_mmio = true,
+		.max_register = min(resource_size(res) - sizeof(u32), UINT_MAX),
+	};
+	struct regmap *regmap;
+	void __iomem *base;
+
+	base = devm_ioremap(dev, res->start, resource_size(res));
+	if (!base)
+		return ERR_PTR(-ENOMEM);
+
+	regmap = devm_regmap_init_mmio(dev, base, &reg_config);
+	if (IS_ERR(regmap))
+		return dev_err_cast_probe(dev, regmap,
+					  "failed to init regmap\n");
+
+	return regmap;
+}
+
 static int exynos_pd_probe(struct platform_device *pdev)
 {
 	const struct exynos_pm_domain_config *pm_domain_cfg;
@@ -109,6 +156,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	struct device_node *np = dev->of_node;
 	struct of_phandle_args child, parent;
 	struct exynos_pm_domain *pd;
+	struct resource *res;
+	unsigned int val;
 	int on, ret;
 
 	pm_domain_cfg = of_device_get_match_data(dev);
@@ -120,9 +169,21 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (!pd->pd.name)
 		return -ENOMEM;
 
-	pd->base = of_iomap(np, 0);
-	if (!pd->base)
-		return -ENODEV;
+	/*
+	 * The resource typically points into the address space of the PMU.
+	 * Therefore, avoid using devm_platform_get_and_ioremap_resource() and
+	 * instead use platform_get_resource() and devm_ioremap() to avoid
+	 * conflicts due to address space overlap.
+	 */
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return dev_err_probe(dev, -ENXIO, "missing IO resources\n");
+	if (resource_size(res) < 8)
+		return dev_err_probe(dev, -EINVAL, "IO resource too small\n");
+
+	pd->regmap = exynos_pd_init_regmap(dev, res);
+	if (IS_ERR(pd->regmap))
+		return PTR_ERR(pd->regmap);
 
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
@@ -137,16 +198,20 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
 		exynos_pd_power_off(&pd->pd);
 
-	on = readl_relaxed(pd->base + 0x4) & pd->local_pwr_cfg;
+	ret = regmap_read(pd->regmap, 0x4, &val);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read status\n");
+
+	on = val & pd->local_pwr_cfg;
 
 	ret = pm_genpd_init(&pd->pd, NULL, !on);
 	if (ret)
-		goto unmap;
+		return ret;
 
 	ret = of_genpd_add_provider_simple(np, &pd->pd);
 	if (ret) {
 		pm_genpd_remove(&pd->pd);
-		goto unmap;
+		return ret;
 	}
 
 	if (of_parse_phandle_with_args(np, "power-domains",
@@ -165,10 +230,6 @@ static int exynos_pd_probe(struct platform_device *pdev)
 
 	pm_runtime_enable(dev);
 	return 0;
-
-unmap:
-	iounmap(pd->base);
-	return ret;
 }
 
 static struct platform_driver exynos_pd_driver = {

-- 
2.98.0.rc2.307.g244b56dba8-goog

