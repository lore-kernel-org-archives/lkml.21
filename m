Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273747;
	b=UaqZ84lvFQl9FMcTiJ7ckTy3ZqOzmE8wN2DsAIaUX940diYb6YpQbGSU6vXNp9Sb1tkz
	 CWwx5ccQFF0iPTqr/V4g8C9fWKhXmqsn4j7EEoPuKRk5bz3mCgyVqLyRJJh6aQCu0zHIj
	 qxbOtmpYDcGFVGM5b+RJwjyokMEqt9zwhZ5zx10Kux4Ni18sAqcuxPKznPP7LfnBldYNx
	 F/BNBcNQDpHcBxv19yMT30gU0AEgNu3znNTEJltO6FrrHiV2XrzTkXqkJ/hpQJ27uW1Gi
	 QfqbO2CRbGvUn0hkwGbDxrweIvWE7yicNd6MFKgRhoihodtb4oYPVA3DKZKY1ncmZ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=;
	b=Q2DKDNJCjx/BGlRMeJAQH8H3Ftzw78wdVnnNVAnaAcAWbbd/MIOivByONBhFschOETMu
	 Lvo+kGI4RKOuDLsb43DeEr3wZJc9eOxbI8dYsMVjM/gD36l925rhxHwNQAp+oMuT1Ig9h
	 JGyKzv+rs6wcR3bySkaIhhE35gOZckXIfTOYvuqvUApEL8zjU0cPMI5e+rVYOe6/FUO61
	 tC9BGuxDinzBfUrV2p39dctAADoFwm80m36D9m+JzzeFruC25vYiSadMqNSZZyqLSQvPU
	 03xUgeYmJVVLvQWaGzxl7i8aPpoxBfG0J1ih4TI6BLqqJjIXhUXwkuf2PoA7Sc+7eVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=viuRuP80;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BC7606A324
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66BC7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=viuRuP80
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so4463999a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273746; x=1798878546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=;
        b=viuRuP80j9DyNydlYaujR/2VjWzM61O1R2Djr2M2we+0jwr4NN8oTLWkotKWUjzeVP
         C/c2PcYyxrw8LiQUajTYSg/EOOiTeAxObataJqw9crtoItzJ1gq2QGym7aurUFIjjWx1
         BWDsEl+AnTKTT7/Fj/E/E3HkZcrQ63uwYScA0AEmRS9H67Rr2UIxNB9Y9S0YIPs4gU8l
         3EwrwdJJHRUe8jROGXQ2fuS8qQXwEPYSCq5hrX1xQTKifYP5JObIpzx/9J1ZluNYsEh/
         Ks1myOug4kmHmGGXmbl5AL1zwNfmaj8fi7aUP0Mv6sHkQqCqmey+uBMv6zMDGeclv6sz
         aexw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273746; x=1798878546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=;
        b=aSu5nGuZ20Z3OEqmzokaij83UN5RydMggJ1Rp+4u2NS1awSudjzUj63jFUbt7heZWs
         5NKR7OECYv83sW7I1xY3mvHtGs5vR+bJswQH7Dn1a7cV6c5xtW2AMzhONkB8PiAtO+Ou
         vlnZLWYyAQ1bl2d6fqM1tvU2IzRkchfxj4a4IDntXBfiDWI37qZEfFuikDaobl9SXFuf
         eVgvHoKwj6vvAFqP0qMR0uehOejWAVafSZzwOAagsjIEdkXqBa0hReHKHxLJTzVTuEWL
         a4GoCPCnmd0JDU31yyWYsq/qPIwGA3KodR8Me7kQP6drNR9asJ+RC1yolxxivuKw9fFW
         HLNA==
X-Forwarded-Encrypted: i=1; AL+hErEv3cBUH1Te+GSC15bGkBTckObLV+9rRvKl5ToI8n1CF7ABL1hSj2LQ9BIZdCIqcZNuxiSur3s5saQBRfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE48q6ojy4L0LMaQUhtU2UgYl3gKPH4XQmw6BWwisxgOuLtCRTU
	nfIkbV4eatek+vephuEglWumMXJ1RL6MgQ+DuESBCdFFe7Uyip0TBNCmK/NQqxYlMzg=
X-Gm-Gg: AZFdTZc82DoVpYSlvoDsAFhqOEz+9fA3g2x2uQbWdfEOjosTC6O2p1u/7YLXLpixjw2
	GKdx9vjw3BAyERYrd5tyCdGaSK03jI/dNZjaj/VpMLnjCPDP3f9OB4wNEoiIXcl9ol8QLvcQjmB
	YLREbq2f63GNSTUUc5OvpGG0clha+l2kaS42wl96TeKHTk5MWWtdpkXPGGqBrtZBurKp45L33oT
	03PeGM2EnAm5a7c3vcFJIYUv8A/OpAV13+nm4YJ4bJJLydTXs9j1fsz5KmyCBq+wouZGd9M3em5
	JXIVRI9tpLMm/NCmMJd1ZRe6M+PeMVRYVBfqxoe8S/VkxrezksQQMmYO69RNnQBYWzYwBoTkZAZ
	F8f+vfo7h+FXsnFdFzOimNRLZjCAtzIqbuRZQGdzkcwaGrW6VFZlQ1wGqJG8wSC/CojdmNZLepk
	3MAiHYZu3a8JYeD1jHZIcrlSnFVJR8qVy8ys5E8TZd9ZcQJ8uAoVx4w8ksFjystLsAr30W3PTXE
	6CWPQFWOElrR5rj34sckMkMWjRBKYNPZRGGvMDdN/jbPIR4t5TLV0Ye6tuehn1FOiUOkN1Hy7EI
	oUdCEnx7o3l0LoQf4HOr/GXf0xmoa+gRl4zcHZN/Ze9HQA/gtyKCijcYEpneaUDY89SiftVTGYd
	EHJAt2hXzHijY3gpTQ3u6zDBKZ5Ag0X5D4IbluVDjQUyG/W9aBdkQSxumnJTH
X-Received: by 2002:a05:6402:42d1:b0:6d1:9179:d51d with SMTP id 4fb4d7f45d1cf-6d2ffda36e6mr7012781a12.35.1798273745913;
        Sat, 26 Dec 2026 00:29:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:56 +0000
Subject: [PATCH v9 3/9] pmdomain: samsung: don't hard-code offset for
 registers to 0 and 4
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
Message-Id: <20261226-gs101-pd-v9-3-82aed26e3e52@linaro.org>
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

When such a regmap is used, it covers the complete PMU memory region
rather than an individual power domain, so the configuration and status
register offsets must include the power domain's base offset instead of
hard-coding 0 and 4.

Store the configuration and status register offsets in struct
exynos_pm_domain.

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 6b2d6bee30a9..dabab5c9d461 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -34,6 +34,8 @@ struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
+	u32 configuration_reg;
+	u32 status_reg;
 };
 
 static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
@@ -45,7 +47,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	pd = container_of(domain, struct exynos_pm_domain, pd);
 
 	pwr = power_on ? pd->local_pwr_cfg : 0;
-	err = regmap_write(pd->regmap, 0, pwr);
+	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
 		pr_err("Regmap write for power domain %s %sable failed: %d\n",
 		       domain->name, power_on ? "en" : "dis", err);
@@ -64,7 +66,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	while (true) {
 		unsigned int val;
 
-		err = regmap_read(pd->regmap, 0x4, &val);
+		err = regmap_read(pd->regmap, pd->status_reg, &val);
 		if (err || (val & pd->local_pwr_cfg) == pwr)
 			break;
 
@@ -188,6 +190,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
 	pd->local_pwr_cfg = pm_domain_cfg->local_pwr_cfg;
+	pd->configuration_reg += 0;
+	pd->status_reg += 4;
 
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
@@ -198,7 +202,7 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
 		exynos_pd_power_off(&pd->pd);
 
-	ret = regmap_read(pd->regmap, 0x4, &val);
+	ret = regmap_read(pd->regmap, pd->status_reg, &val);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

