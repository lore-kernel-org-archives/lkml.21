Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504960;
	b=3WFDKNd/rnvzdLudGFIRwLZJ+tmAV63msesq5+iw0jhQbGaf/E38kYa49o82zscg6ZkM
	 gTA/dbEKuZTGV5e0/MS9HTlEYs4W6M8JuIqiFzQl2poSB0JgHM0Fw3esaMiYvouV/CVeB
	 C+Sg+rhKhYk6p/l4vprZww8Gofk3Eqw3P4f6/3WAiPNRo4WUdbxnf8EOag7bujSf8D6vV
	 ZCPX2R7KbVmGNcyDFoIGsgfRBbo+/S9s+dpGuQKbSFk/GL58xoMlUtzG9b0MXfe+9CLNK
	 dWTL/aqniAZJCkyKSNjQ7yBvW00EU47DfhzEwBHu+5t3GWPYBBEZ37KZ07gTR3yAYYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kkWnq4oOK+NMsF/YgSJFxr0woEd6ycmzc/ehHguD+NE=;
	b=kpIAI/N70AgqS19wjUU1B4jYIZRoEKMuVqGuv0fGEWZUmkD7b7X+3NvtODHFL/k6rxpz
	 8Z+D6Mf/3GZ8R47+et13OAXrdU6ZYyZU9bEteWQYHngsTFF0SK9Y/ECuMZ1VF1ebSZfFm
	 ANIxEydtOaSylUEDuhdasYJIfR4bOupYkoGDGgXAWOvtXFfvgpR4Ov6UFnI3WTAtN/93T
	 rYaxKCC+QsTC9goiVS8i1eUU7xQw36IOBNWGZw4V6qgA3T/vGgojkBQMsQORXBQJh/c4j
	 7hcuneXN5JaIFhoFBqxUSGfKMySg+8kA5UMenmXUc20RDk3ME1FbpDqoUvlUgB1fOjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ATZfr+FQ;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A55606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A55606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ATZfr+FQ
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so714763a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797504958; x=1798109758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkWnq4oOK+NMsF/YgSJFxr0woEd6ycmzc/ehHguD+NE=;
        b=ATZfr+FQ9KUDyppTghf7PWoXV4LUxwfWh639OtdkIuW/Kc5Os7blCEy3kX+nuUTS/m
         4y6YHcnQVA9VVP8q5kLiCn18g8At+4zH59lxy4M/ieJFPi6lfOm22U1JoCz8c66BKhkx
         3abP6RU/oSDry5te/6yAp50sT1Q7RtePh3IvDe714eNzPDYSTs11p3Glv4ExS7MOI4fu
         YHu+1Sb/Oo6JUydSfrED1WX07g2U5eMHuTtt/S8UHuWmWVIEG4r9tjRmK21MQWOBf5mL
         oM6T6h8ohfj6nVX1nljcYnK7feCLGs+bUaTJYJgFkMi0p5bHSrDFx1jR3V9wJNfQKs39
         hxGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504958; x=1798109758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkWnq4oOK+NMsF/YgSJFxr0woEd6ycmzc/ehHguD+NE=;
        b=dySXj6kf2wxqqFGwqK6nBoyE9LsapvpDInCbVA6h5Wved8UA2somNp4ijCohThRX5+
         2rm9j4gwKZ5AOnf7fU9dHraljkftJat2CTu0iUBUKy5e2rvd62gKfMAChBGw8oCuSGT3
         TXmOjhrdEbJvfQ5kMTzNh8BKFk3tq7bipFSG/+JreITfaVYcXGz9Zak6uDk3rr6uIip9
         Lhjx7a42SmhewN0jdn0IHvR9jovwNYDGMdCrbHJLoNrxoZH10rDfQ+sCF6Eh71PbZk54
         XDvjd8YqlOXsCz58WDSJGWmb1/b2ButE8H8YFMQSkh2ofYpdkpROrKYDcpi5e7/0Xv+j
         YSAQ==
X-Forwarded-Encrypted: i=1; AL+hErFVNHdVgCsdbG3DzvEOWTDOLE0TfwkrYACzwAiT8FVsZLM1TnXbi36hl/tAY5es4D0VW+Dt2HJ2jpShFWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbuf1W1x25uJiyf9WWDK6FQfJXkJ861OAfFeXVP+GTzIsT5yrN
	+CpcTTo4muxekap78LaTp6XZUw8PdS58pPsI0PMfFXdw7al0Guh7DcS5NndAcC4NyDg=
X-Gm-Gg: AZFdTZf0A8Lp/WU1Zl6VdiLP5LfBBeNTGGmNFfEEHri0bYcNYJHiOjvsbV213n/+lt0
	6p+r6IOnGjZM1CjO+e80QmCVWJy5JU0Cqsw4I18mpFDmt3NKqR6PXFtJSc8xKnHIAA6YWTIbFHG
	ilXLKUtx2PleWiv1dDM3sc4YHHQIFpHeu0IY9KMN0kVa3KSL+cCzcVW1SLM+tBS9aWYgnq/i2hh
	NB0t5EKnkMujEKpLin3aBP/9a8kFkGsVw9n59WIVVZ/2tHfWh6mBzpV2tZTeTgTE6mToecxX+hZ
	arU01ksqjavyvw2N9gENhPJLUg+xEB6jG0QkZy7Upk/bmQWynvtd/onulsPJw/CBfPGZp6xaYg6
	NJy8vFIffANOq3MH/pNPAf3yg5FIVLUMyCDS5Xi+8WOILs7lxMR6yeXhEzP1pConr1PELyNIWM2
	GEI1ThSXOz7UdrfxK4rvM5Ztt76I3qNetgtNEnh+GRmo3+esvqF7jg4QI/be8xXV1khxlKNCqF/
	pp6yGlvBAxGr/lsSgVpnpIFiqKPycnU9sYl21QPcr5onhe1qGLfJsRfSX92eWZb1oMOIxsIoBEc
	xnr0Kkm9lVEUKknX3LNzdZsBUbHf8au1r2t6d+XrwjwQfFN8yRA9elQOT877ln+U9Ea97qbDAhP
	7WBh2S7yM96eitZEHixNebSpeZGmX+ma8XoBI6G4=
X-Received: by 2002:a05:6402:3717:b0:6b7:8591:4824 with SMTP id 4fb4d7f45d1cf-6cb35a51eaemr809451a12.37.1797504958349;
        Thu, 17 Dec 2026 02:55:58 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm559422a12.11.2026.12.17.02.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:55:58 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 10:55:48 +0000
Subject: [PATCH v3 2/2] mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps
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
Message-Id: <20261217-sec-acpm-fixes-v3-2-4eb28709fbfa@linaro.org>
References: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
In-Reply-To: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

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
Cc: stable@vger.kernel.org # v6.19+
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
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

