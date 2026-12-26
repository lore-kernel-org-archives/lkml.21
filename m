Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273757;
	b=22qPcnsrEqBfnLBIpvlYniBaSw7psGOHbhLouYW8uLWl/u7bK5lbrGRoRVUXOIo09ibi
	 Hb7iylmIg0fM+ZA84rAWjvGJwPkxBJHhe25ghGUD1Tyrwu+XkZ7QL9dXkWfoVWNelpXB9
	 o0OzqafMFYxwDfU+7M+wNXe0J6lchS99sznsXhGIRnfYU5dbviA2Pd3QKdmKsRu37WBle
	 2EpcVJHcFAHl/jqbldMOQYWeEypRpfARcj3MdrYoaAJitEbDZgNuduxnmyNGz1yNQJ3hV
	 L+6oH1eAxSaJlSd4Mf4bgsfeRg4dG0kxuhWn9eV4EApHVMBoNVKvEbNRMLxzzvhh5lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZbReEeCiz1a7mESAS4S8NlFq4tKE/B/3sF8HQuXT1fA=;
	b=4EDQzW0VvrN9p15oN4OpZk5q0yFRjN5JQFV2el78bWjXVVtdAUcHm7N9/0HvOac1ypFw
	 GV6kWFcM5Em9B6zRcK5VQB/+10bCm5lfFjSioP9RFqa6MXHgEpfR6oitKVc9rGlo+YNGa
	 nGNb9L38WDKOhJztRNc69FUa+Hd8O8G2PD+yAL3n2lUhnlgro6au6cx7ONLCr8GfyFYBj
	 B0ed1G8JPeJqxXOa9vRRTL9BhPt/58eb4EUQnBtd+WK9BnVflFBcsZlSk/Es8L6LEA5LV
	 7YDhvL2ub3OZOzHEtLOOrsJpBgGKL6vIzK5v+637GqtA4IBJz0QuMS1sUTZb1e+2kfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pFzQjycv;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA585606A337
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA585606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pFzQjycv
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso4371057a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273755; x=1798878555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbReEeCiz1a7mESAS4S8NlFq4tKE/B/3sF8HQuXT1fA=;
        b=pFzQjycvlx20Wv6fOWO3kCb2nTayUHKFKvt7jPulDj0krvvuPWXn2CfTPrESB3fhFv
         uqQJkW9dLIg1Mk8wAPUg9bJ4nQVyEom+zfa0KhV/MtMU0jNDYFORTRsIFG6lUAKTYrnD
         Ta0iiPyQYnazaqwajCyu5FG9glAh1UOhEs2aR1AsPrGWDwR/FgsGvG2gOdcUEB+5wkqB
         t7M+wFq734SRNX5iqRkTyU0nZ+9DnS1B9DnD+Bfot8rD/uPBwZxYTqZd0OJCLcoUF1EZ
         K0nxfkuMvniYQOHOyzoxONwkPQBL/tVxyRi51mVYGvJZ1cL1omyqyGyTDusIodc/OBJE
         8GGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273755; x=1798878555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZbReEeCiz1a7mESAS4S8NlFq4tKE/B/3sF8HQuXT1fA=;
        b=g8wY8rYWcPlx2wLfL/ACan0SNUWLoYPANnjARZ6jVxosuuGpN5kNugyGhUsJAnl8n0
         fCv0/2zoBZRUCh4iFMPDZIVXOI6aKnYBvX19CwEzTtnF1xWcv4CdT8kq7SwIX+Fbf5iI
         LTCiWZBjHD0jbdByamMqvNJcTgbGo5jq0k9Fmzc0GKrB7xKzqOElz90gzHj2xmHZzKTz
         vTWdUwSkYfSB6Lum4tkO0VWa8HU8decgkgBJH1ViaVFPIsdJggNh9dnftaVZC207eDVx
         Sd+XCkx80ERpeZ5DHB+Vq7CFucZ5C8m01iHD57hlTwxdRN5zvTTxfAy5chcO2TsLlWVM
         lDtg==
X-Forwarded-Encrypted: i=1; AL+hErFzMua+HvEjvKdiVychipO+mKq5YoA1AhM9pWJao1BdzYBa9Z3NmBmMP0tnT0pAGLiLyM3FISPiliGojGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDB0xX8IdrWJawjU/TFyuNgfFeK9OeIXxKkYqSzDvOwnCoAXjr
	ZHjPR98ypnnJjRcb4PhVYlaoT+++QJacN6RrsAksqf8lnqV0KsOLKvVVT5Q/FJrhrl8=
X-Gm-Gg: AZFdTZe4blH1RCzPNdITga/t1nz2H1VYXsL82PZwIt9jGo9q0pVl8FqfrvgPfXGmFUe
	sUEeOqYRZSkow5c5A08K9Pwh6Df2Ir/Grq1R3lGINQrqkWLQutyQ49gcWrS7KX0jFaz4tRWsuW9
	1GfRXnQXqplKUXS9QC3Nn3VuaS2fOzEPnO2GGxetcI+UERRLTjTp/GxLpc5pWwO/I/UXE255M9g
	3jdq50wSZc9gm4vTv+gtfk42nTh0grGdkKj7LnV1nlfzqWgv3tZHf6edjnjeVtr6h1GuOesQyL/
	AtIAH066NYDH7gc5v+V8htnZjgVTplwFbsFTbLs9uSI5iKEf1Ky4HfeUfX8KT0cP0ljJMSn7yh/
	QL16vU6PaOlPzxl3saxnkDZ4fOQIp6nV/RZ/Z67YQX4lXAQB/OoPcimKzDRZ66V2KeRVUvoLNgM
	WpiIl5rTsjiOBjOcrpJhWHjGzZP7s3SiY79yYSZpt5ABDnW8IMiVgTXEuQ7dgALPN29NqvlobiR
	mVoqdlM3w5heUa0m/e7V3HMGQey8OHNxC1Ev55lHgLqHEl4iMVWGqSFIUN+G03cajcucsyfSlEV
	JMdfxX4npV9Gp64j+dQFDRbrVz7XMSHW603cvCzm5t3x9ve+ZQCqQLsNNrsZz2zGbmjJc0kDxpE
	sHnTy7B0upzeaYfH6/ljq/qQJah/+MJWFFlOqmjY=
X-Received: by 2002:a05:6402:4597:b0:6bb:3374:42c1 with SMTP id 4fb4d7f45d1cf-6d2ff9c68f0mr7723577a12.19.1798273755291;
        Sat, 26 Dec 2026 00:29:15 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:29:02 +0000
Subject: [PATCH v9 9/9] pmdomain: samsung: add support for google,gs101-pd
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
Message-Id: <20261226-gs101-pd-v9-9-82aed26e3e52@linaro.org>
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

Now that parent-PMU regmap lookup, driver removal, DTZPC SMC
save/restore, and optional domain-supply regulator control are in
place, wire up Google GS101 power domains.

On GS101, power domain local power configuration and status use a
single bit (BIT(0)), registers are accessed via the parent PMU's
regmap, and DTZPC SMC calls use offset 0x0204 from the access
controller base address.

Add gs101_cfg and the google,gs101-pd match table entry.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 6e42ca8f5a4d..ff9976aee88b 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -10,6 +10,7 @@
 // based power domain support is included.
 
 #include <linux/arm-smccc.h>
+#include <linux/bits.h>
 #include <linux/container_of.h>
 #include <linux/delay.h>
 #include <linux/err.h>
@@ -265,8 +266,17 @@ static const struct exynos_pm_domain_config exynos5433_cfg = {
 	.local_pwr_cfg		= 0xf,
 };
 
+static const struct exynos_pm_domain_config gs101_cfg = {
+	.local_pwr_cfg		= BIT(0),
+	.smc_offset		= 0x0204,
+	.use_parent_regmap	= true,
+};
+
 static const struct of_device_id exynos_pm_domain_of_match[] = {
 	{
+		.compatible = "google,gs101-pd",
+		.data = &gs101_cfg,
+	}, {
 		.compatible = "samsung,exynos4210-pd",
 		.data = &exynos4210_cfg,
 	}, {

-- 
2.98.0.rc2.307.g244b56dba8-goog

