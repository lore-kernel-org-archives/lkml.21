Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430639;
	b=kg3FgUz+rKKCMITK6cmdHA/19Zj3UEzbgfdz2zhzyiaW6fPEffxiQLlNyI04mghkz2DA
	 wFnnbBN2blM1RAgGg7ckUp/3v6+ukfwiR98Ihv2m4PoPo3w4IPBVvht2vy4C8bmChpIJP
	 1U61RKME2uM4XB60PxPv6v3HcT8gv7V1x9IAtn5O24MNDQW8KnFMZkmqrRFRSqL6pdU5g
	 0YaJWwOQTtfk0NrlX+BsRzaqC3dniSC1+T6k0Fz7C9pD1OSC89ejZ9M9ZZVpGVMUPJolE
	 XRvmErjcSWXD186Aod5IxJyNsJAWe+oFX3hz1LTKI6eEiJ9AHk1hIRxWzzNlJ0zy0yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mb7rwjo9iSJJbOPovW7cF7v7Jvzd0jwh/mGQfgwiyQk=;
	b=nYay/8eqjPa6xX1bcimLEzXHXalmw09BeRHgrS0sKZ9UbRMs76wZZIyvh7NrDrZ/4AGN
	 YiNd1WdscW59MC3RbYF6Qub77YJxm+5fECGPfrnyWESzMtIVEbKj2vM8HxI5fh3CXGauC
	 OZJAc4+JEQuYFT60YreSog5ZYe1GWiVvOZifnBCVX0BIMXMX7sKOOZAu99fgRmnQa+BDz
	 2Es/q5BPRa50S425Y5csfS4C4tFGHBiGqqguQ9uEmxSW+t8rsqAyy1ROom4gfvCom+ntW
	 mTO06yQEaY7psZaenMd7tWwtVyUjQB+L4thllFRbaxgM/SU4MzrzU8hcr7Lweb3ntuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Z689ZS/6";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82E8606A334
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B82E8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z689ZS/6
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c516a192844so324532666b.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797430637; x=1798035437; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mb7rwjo9iSJJbOPovW7cF7v7Jvzd0jwh/mGQfgwiyQk=;
        b=Z689ZS/6b0tY2EMV2asm7rs0OgDJpPYPxXiwCoQq/rdO+DDk2sLdb/JgHPdWV+Z/rL
         jjl8tCZS3+i2OwsIArdOUDRQ4CmYBYFDA5c5TLhiZaYufwSutDdO4gS8M4XxkqDR/RXw
         KmXPdmAUpNK8lwbaZ1RX/dK0sm6JuhXrHMEA+j3Z5wZKmOpkocv8L3mFzPagYTMkLkQB
         pQnqDlY53j7hFcJ/5RDxJR172/7WIjPyT+/dKRbZvVS/EMc32jjdj2oxYIyrGV5h8tUC
         t7YyVML5beBPrsFYpbj8jDLHe3ezq2HVV5rUwV/s/SM57qBay7NiT7d+mlVCrqhENf0v
         ImKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430637; x=1798035437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mb7rwjo9iSJJbOPovW7cF7v7Jvzd0jwh/mGQfgwiyQk=;
        b=iqJDhHnGmYhKeaWULFsAHE/Y6JCsxbGoD8d/fZoqAFJbUUvyIBGpFS6Lc2R9KmrWVM
         d6jzgrcKZrkTUpXEZeTod6J7MEmQVWAfQCLuyY12s61x9JeHe3Ls2qPzliUcgqggCgFd
         q0rfvD5h/Z4gR+B4PUWtSp309bKiaZj51NrmPLoF+2VYwN+ps4ZVE4awtNPvfSubUJil
         ANBIt4jjL5miWIcaDkrR79mYBCWjn+wqH9nydtdm7/LNs4qanCKpFQXta26ke5Wx6H0U
         LmUPmi13OOuz4tt/+MfGtti8VlU1HHSi8SCEnsw+y6qyxaVNOaQ9oJcXifdP8ZYvQSJJ
         9b3g==
X-Forwarded-Encrypted: i=1; AL+hErGnmFrGy0cW6en5XnLkQNSg5S49f4ZrpCWlP+2eecpY4vtKurysNM65dXZ3+1GNweDzQ0QOebPBmYxV9tA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNHPAb5uOs2cZxMORv1E+x8A85YP28KnKQHA79hk8CPNQhqi9F
	3ufyZFkk/qiqcMqb/sGjmA69hw9AnfkWjEnDdEyXGIQhUYthOfKYjWE2FiEH/ttPbYI=
X-Gm-Gg: AZFdTZdDu5Et06s0IZi82yaOakgTbaoFNYGccT2lRGzfpHWtFBNc/R+JYwvYZP/9W+o
	5AGRdfjc4lgRMKwcNOK6JrRRMzrEY7xOgCctprGRk1eS+6U85jitG1nG1Pt/xTnYakICYqudSCo
	rIh7hMGUC5qp1tJOc2PSyU4UE9aUIGQVwOK3h/vgm+xSYLx/Pc6YvUMkKAnC8sFUzIwTFRMexUp
	dAvdpWA+8EKIDz6okFmwWlWiRBl6pYNidvfNWihnQ2uBxwnUKDZgWtEg0iocVlbtUbPXEc1LyfE
	A+54eS0KrHOuwcGRUWR9R6Dt+IgOumBjKLGjBPOioZZ02ZFGuWo7EmCuYi8tJyaSEjmZaStwFmx
	noEsKr7IOVnDUIMzvBub22b0Xu8kdMHk5fZ1ic9gOWRXmkBBZeum8g3X5Ne9pMvrZer9IygbLKo
	GkMXenKZVuNdm2Ohjtn/uAnIXrEV1UvgOEOEWeZA29LNBLtcFxV3nsvI+82iuPH/Z7APcA29REW
	yQhZiyUtTGl6APMeBrWY2bXvaEg0Xh/xpHCMQ/4jRnUjzEXQ9FXHSRKiC+Wn5lb7fQMmEteOsh5
	kJBMfKy3eXLGtCEtSaYO5gGC/2bEmpckPlz8rvR2tzvWlh9Fral5xFrav2A6DJefTeyiXk0EEh/
	eRu0UIvVXw18yRZiVvfYX8yyld67mwmAgYgLHrVA=
X-Received: by 2002:a17:907:2d9e:b0:c56:9055:25d7 with SMTP id a640c23a62f3a-c56905527b4mr26660366b.15.1797430637155;
        Wed, 16 Dec 2026 06:17:17 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm85262166b.61.2026.12.16.06.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 16 Dec 2026 14:17:01 +0000
Subject: [PATCH v2 2/2] mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps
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
Message-Id: <20261216-sec-acpm-fixes-v2-2-6f20d64def7a@linaro.org>
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
In-Reply-To: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

All S2MPG10 and S2MPG11 regmaps in sec-acpm use REGCACHE_FLAT with
.num_reg_defaults_raw. This causes two problems:

  * REGCACHE_FLAT does not implement .drop, so when an ACPM write to a
    non-volatile register fails, regmap cannot invalidate the cached
    entry and subsequent reads return the failed write's value instead
    of hardware state.
  * The common and meter regmaps on both PMICs, as well as the S2MPG11
    PMIC regmap, have unreadable register gaps left invalid in the cache
    bitmap by regcache_hw_init(). When debugfs inspects those gaps,
    regcache_flat_read() warns about a zero-initialized flat cache and
    returns 0.

Switch all seven s2mpg1x regmap configs to REGCACHE_FLAT_S so failed
writes drop their cache entry and unpopulated entries return -ENOENT.
Also drop .num_reg_defaults_raw so cacheable registers are populated
from hardware on demand instead of triggering eager probe-time ACPM
reads.

Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-acpm.c | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
index b62372235a88..dbf0fa7bd2df 100644
--- a/drivers/mfd/sec-acpm.c
+++ b/drivers/mfd/sec-acpm.c
@@ -89,8 +89,7 @@ static const struct regmap_config s2mpg10_regmap_config_common = {
 	.rd_table = &s2mpg10_common_rd_table,
 	.volatile_table = &s2mpg10_common_volatile_table,
 	.precious_table = &s2mpg10_common_precious_table,
-	.num_reg_defaults_raw = S2MPG10_COMMON_SPD_DEBUG4 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg10_pmic_registers[] = {
@@ -142,8 +141,7 @@ static const struct regmap_config s2mpg10_regmap_config_pmic = {
 	.rd_table = &s2mpg10_pmic_rd_table,
 	.volatile_table = &s2mpg10_pmic_volatile_table,
 	.precious_table = &s2mpg10_pmic_precious_table,
-	.num_reg_defaults_raw = S2MPG10_PMIC_LDO_SENSE4 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg10_rtc_registers[] = {
@@ -172,8 +170,7 @@ static const struct regmap_config s2mpg10_regmap_config_rtc = {
 	.max_register = S2MPG10_RTC_OSC_CTRL,
 	.rd_table = &s2mpg10_rtc_rd_table,
 	.volatile_table = &s2mpg10_rtc_volatile_table,
-	.num_reg_defaults_raw = S2MPG10_RTC_OSC_CTRL + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg10_meter_registers[] = {
@@ -217,8 +214,7 @@ static const struct regmap_config s2mpg10_regmap_config_meter = {
 	.wr_table = &s2mpg10_meter_wr_table,
 	.rd_table = &s2mpg10_meter_rd_table,
 	.volatile_table = &s2mpg10_meter_volatile_table,
-	.num_reg_defaults_raw = S2MPG10_METER_BUCK_METER_TRIM3 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg11_common_registers[] = {
@@ -273,8 +269,7 @@ static const struct regmap_config s2mpg11_regmap_config_common = {
 	.rd_table = &s2mpg11_common_rd_table,
 	.volatile_table = &s2mpg11_common_volatile_table,
 	.precious_table = &s2mpg11_common_precious_table,
-	.num_reg_defaults_raw = S2MPG11_COMMON_SPD_DEBUG4 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg11_pmic_registers[] = {
@@ -327,8 +322,7 @@ static const struct regmap_config s2mpg11_regmap_config_pmic = {
 	.rd_table = &s2mpg11_pmic_rd_table,
 	.volatile_table = &s2mpg11_pmic_volatile_table,
 	.precious_table = &s2mpg11_pmic_precious_table,
-	.num_reg_defaults_raw = S2MPG11_PMIC_LDO_SENSE2 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg11_meter_registers[] = {
@@ -371,8 +365,7 @@ static const struct regmap_config s2mpg11_regmap_config_meter = {
 	.wr_table = &s2mpg11_meter_wr_table,
 	.rd_table = &s2mpg11_meter_rd_table,
 	.volatile_table = &s2mpg11_meter_volatile_table,
-	.num_reg_defaults_raw = S2MPG11_METER_LPF_DATA_NTC7_2 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 struct sec_pmic_acpm_shared_bus_context {

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

