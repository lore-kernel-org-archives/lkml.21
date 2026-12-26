Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273750;
	b=tqlfYbkXKwR9vn3Gt8sMf7nioZguR8CBvF+YNweG35I4fgmWVNoT3NiTaY2rz3O67DmQ
	 8gf1lwilsikC7HS0wTxFAH/8C3gY6jNPM0ZySJDXvwqqgpZaKiX0EdmOrnUREzLQiQgmb
	 +oSFysZ/T19sqiUaVF0ZUCfFmWDqUgEUHzr5eB3/P1Nh8iQCXgkDi+2YhjijxtkaCpS8H
	 +Gsvuf1SfEDWcTuwhdbXi222JKkWzASuWv9htI4hrMJcXIuezREd7mLCen6okJy1xRiUV
	 mjzGGgMe/KFsUjnh8FMEaLspjOVhRRKkU7L4WNIX//dk1qBWwwaL6K+5Ow9DGDbFcNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Tz9QEF3auLGiuRf6bFNkF11Tby7OaEjp4tW2PDv6l8E=;
	b=DEp8GrMW3u3/rlikxyBZzsx6/i4dQ8xfdDvVVvf9cvgSto1ls2IDALBE5eKSZQqx0rK6
	 FXuBTXfM5DNjEbRQ4iuRrvJleVeHlk5D1hlXtMlEQBsQeSWvpBKWdmm4UttBtM7R2Km+T
	 ZOzhGxZNUjVrnv44TARCV/TA3wp20jRRCjd4XS2eSPv/QlGShLUVL48TCMsKhfBRAmXtl
	 UvSyFprN8KfP8PIPOaq9lmLO7iMqtqTp1s0WAmLI5Yt856tGhvZ65WUz3qR48vD1O3KuG
	 PDzgYU9i51kOmS6G+C4YA0vXfInYuIDKpJfmxh4O/V5qBT2ijckx9A1ZuQbmcP8M53g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t+BT+yDh;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B42D606A6A5
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B42D606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t+BT+yDh
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so4020747a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273749; x=1798878549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tz9QEF3auLGiuRf6bFNkF11Tby7OaEjp4tW2PDv6l8E=;
        b=t+BT+yDhAZGo1Gc2ykI94tYgmvYXDLzNep98fFW6I8QCx1rP6xj5+g0F3rf/Pz7J/5
         DWczRbBRQCRjSbrPqutwDW9B5m7nchWoKGSYykD0u9/iD4MFNosgxH7FdGOwYqGmMbSw
         JGE2OvZidg9eZjK+3FGKLhDvpDCsoWBIn8z9o+r6WoeUTl0yz0OIaDfXOqedzy9bjcNi
         E7A6ofLl3LzE+bf5TOcd7c97ZozwgGFSicAx2FmlwcM/w5hGZihl8TTFsucTc0d631+8
         vZyYtcTvYyx82YCfc+4Qa9ymDbVQJut9aojskosJD8Zg1RtFLy5Tk/ZBr+j7OTRAs6UK
         5bAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273749; x=1798878549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tz9QEF3auLGiuRf6bFNkF11Tby7OaEjp4tW2PDv6l8E=;
        b=by5pZmCVOj8IhaTYpF4dsgf+P6uq2RCSiN1uOXX8tZgu4P5ojQc7lv15qT2v+9YCpb
         5D+L2K2NWWffcje4B4D+fm0naieWSecZOpeIC1+9wJmIeokZUEDNeu+RJm77s+GS40Mq
         lOAWaYmrG8EwNV3u4+FepPFG+NBKQsO0LNCr7CdLBbMsKuHtjmn30rnoIhAbjDAm9SBt
         E/WI77CunCf63rXgYOHelFIYDjy2QqCuxJOqL8ewJpU0H15XYNtVYdAZ35hWwqysxEh2
         jo4fHCOhKjIvTJSGvUNWzemhcTcA7bJkxWRaEt3W+0R5ux9BVDO4EL7++FDI6a7yjBnf
         rn1Q==
X-Forwarded-Encrypted: i=1; AL+hErFPFAonr+YQaefDWd9c5UpMjesgJUEDUtEOJM8XtPjT99hM7k0MUptl2ntXXieXNHFoveYAtgJvBLIUG/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3s9gNmNnPDcGT4EOgSHB8PzKSTJgALkpGVNwdlFsXqWZ47gZI
	AFeDYYG9x+d7U7gg+j4gPIxpQSg5nrblmiUvfhqUlRRXHPr6PC/OSX/EPrV4dbvHNEo=
X-Gm-Gg: AZFdTZdu6OVw6ZNtjns0p8xHLKlTQK7WTYxZXOeB36zhyfJebtBXzLjwlE3Bo3LK2gN
	UdJsFqU5YetDYzA9/pF8r4c4/q/m0WRelDiConqhxYxmSCeh7ggVFliYZBY2YTE1taUgeDH1XjK
	9CLiYtvSyPbD31VvMyerODsb83nQHPiX2kYap7AVMVnRHZpDv/L7cdj3v2YGqEIP4fGAyzAehov
	4KcUAr5MiTzBgmEwUVhul0daE3Xwnd7iY6A7ccc8rJQ7HapHdi7+pQOoht5Fb1tM9xXYZJ5x6YO
	EXK2xMuAFBu4asIv+F9V4TB9k9En2dlM6Kz1fAvnU/eFgdMftc78mradGjQTebTqI6Hr3NLwkhF
	uW1mMNl5ENCJLvbH1R0YYfd/UenfaXLD4vCAnWuy1xeQP9cnNszNP8ePl72VGAZEGN1PGeBGVMF
	+hAfyr1We9viUsSIsQyj0wLLl2N3St2YMW4cgYREwAzS4vcWXFL1+UYfCCmEqPB8f/9z9QN0vDL
	TehVF+I5azkbDCPytSq813oEjxO5wp5qQIaQyd65a8ordsbH5WTSCgJtvyL1v9PhLZblSbMq/Xx
	UYb4Gd3+twEMzPqnDg1PnugRjaAL6MWkIVQppTXAFJX3Dt5+q+7c54hmMqUtFk5BmLiTG8N3qb4
	fO2EP9bfv/ms1LlqzY4G/V5C6aAtzTuLzHeFJkbs=
X-Received: by 2002:a05:6402:4445:b0:6c5:fa3:fa39 with SMTP id 4fb4d7f45d1cf-6d2fff9067cmr7349486a12.35.1798273748848;
        Sat, 26 Dec 2026 00:29:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:58 +0000
Subject: [PATCH v9 5/9] pmdomain: samsung: use dev_err() instead of
 pr_err()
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
Message-Id: <20261226-gs101-pd-v9-5-82aed26e3e52@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

dev_err() gives us more consistent error messages, which include the
device. Switch to using dev_err().

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 3005364fc8f5..7c0237aae31c 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -32,6 +32,7 @@ struct exynos_pm_domain_config {
  */
 struct exynos_pm_domain {
 	struct regmap *regmap;
+	struct device *dev;
 	struct generic_pm_domain pd;
 	struct of_phandle_args parent;
 	u32 local_pwr_cfg;
@@ -50,8 +51,9 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	pwr = power_on ? pd->local_pwr_cfg : 0;
 	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
-		pr_err("Regmap write for power domain %s %sable failed: %d\n",
-		       domain->name, power_on ? "en" : "dis", err);
+		dev_err(pd->dev,
+			"Regmap write for power domain %s %sable failed: %d\n",
+			domain->name, power_on ? "en" : "dis", err);
 		return err;
 	}
 
@@ -82,8 +84,8 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	}
 
 	if (err)
-		pr_err("Power domain %s %sable failed: %d\n", domain->name,
-		       power_on ? "en" : "dis", err);
+		dev_err(pd->dev, "Power domain %s %sable failed: %d\n",
+			domain->name, power_on ? "en" : "dis", err);
 
 	return err;
 }
@@ -168,6 +170,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (!pd)
 		return -ENOMEM;
 
+	pd->dev = dev;
+
 	pd->pd.name = exynos_get_domain_name(dev, np);
 	if (!pd->pd.name)
 		return -ENOMEM;

-- 
2.98.0.rc2.307.g244b56dba8-goog

