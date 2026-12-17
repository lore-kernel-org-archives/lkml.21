Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504959;
	b=MeL/G9UBar6CJ4H0HVvcO4tRLxdYH+I8BXS90yOeiJoqdKdEfyjRcmk0E0wuKNxQgoIx
	 1xHgm2bHyfqdgSBkKioGNLqoAK+k/HiuxtDf062lEAh4TOWIgM0CEQaBnjuLy8F7nHgG9
	 5KIfOVZTXiE1jHeAXgwadV+3HwcenyA2CfqPH9zi3H8IYdJZbFz4Gev3ZfZ39/SzjEU9+
	 iEOdzPsyh3V3nbz5FVm9sne2MTqrIfNpLCHWICId76YbUuYnRjVQN3DCIVU75OVi5V2Z/
	 QaJeykD1+ILyDakYzVjj7XUITpBnm+pDP/HPrRyxiqioK3tPEnZIFNyERES04C6kmhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=e3jK9EdyROMqCnNaqCF6g0UaMyHRnBLCsnAbPurXeLI=;
	b=Y+HA/A4/sa4LoY5EUtHD+62m2vHr20mCzwMlRMSPiTnjEEOZ0jEpkNxvL1nt/eEd5T9Z
	 Xoul9MRMagg5wtSlZbTMCuYjOrOvLv04v8M0admNqKBsWv4VSqvPvMwV8yqYtryoaBO6S
	 JAZ+rGkdVWdYCK2q1zHQMtQXeREcqkPTOGB+hbNtELXgeQRgrel0nmJmCXBhfwSinzR7t
	 JpkjxXM7ST8DldUiVBIibpPdpSpSPMsIKv3JWLOh1oHJRQZWThkwvcxiCCw6XZtIHnxLJ
	 JtPsNmRmeKznPaZ2FENZuk6a4A5byQwuUS4MI2DIPvPZro1sFHgWC6Y8nExklQOLg/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aXhlFwRC;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14B0606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B14B0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aXhlFwRC
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso913056a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797504957; x=1798109757; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e3jK9EdyROMqCnNaqCF6g0UaMyHRnBLCsnAbPurXeLI=;
        b=aXhlFwRClsvoWONgeEDWlClU1jjv8QjIFApQqelLG4HVGWXRXfMjQYve5zIjgOfr6n
         DNRuCIrLPqjISkEEMWu0o6lBFzuUizCvUVKfQ2VuKP7WieaLFBkrjm3joa+AapaPcopB
         9i/72KLFbMG4scL3auQ7FP1KcWw+9Ybhwk4bKxI7YLgNdUqsFK3uEsXQTc4sUY51XaiT
         01sjXz3/aYYHdoIIC0gk/fCr8JiIBXVO651ybYgaabV2eqjG2Xsfo+BilIv/yMO28KTH
         tz1g3ubTUmM4ASQsNxSkXoaZ731ajNmfg5AmG0IrVU02buXWLb294Roz4uZwwe4cTmSP
         Nqnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504957; x=1798109757;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e3jK9EdyROMqCnNaqCF6g0UaMyHRnBLCsnAbPurXeLI=;
        b=HMeOj5UjaDcMt3aMJzYmsXjHNfE+cbrgYZtz6StKzW+C2HxpHcPLtR5qNyA8hCXIrq
         KhTg3LTts3dmAzuuVaB5tHHp7Dy1eeJoqQBk3YQFyUsVHMrzFBgAVevQd2waww179siI
         I/IIFvk50pBAp10id1m+yfRQK2aCUp7fVgHPGAv+s10OJNIrPys5kTqClULrvmv/iHVJ
         lpZJlx2JgWFFwmqUNYw1MJ+l4EFjH2m7TZi/ev8elLIr4jCMd9TJjr/KLYz8pFq7vh1F
         5Wcm3chx3kLcQkChsKE4hWSl4xDe5p1pnqzC3ILTuktR2zRUC4+ZhzUhh+/YxER47fAU
         4SGQ==
X-Forwarded-Encrypted: i=1; AL+hErEmxX045W9LVrhmOUCA3qNjBbq3KUvwA5sOwpexnbp8BrwJ/7hApJOfKzBk9GjsPtALsWuwl9bS7qK8rWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo794TkDESuerBl7eDR8CkEWsGpwOa/DClomM4PPQeDK2/PelY
	ScB1/btuYZAKdf2Rcy3e0xg1XJi8KUhLwuXgg3oXJHxlEYCeja3dXnmhPho+cjfHRJI=
X-Gm-Gg: AZFdTZcAQCenwv0/H4RjQqW7vc5rxcY6CtryjLe0Lcp0fJ0TEAwUlK7KCDnCU9cduBb
	mhRMQAc7jHC5jeoRSrWGXvq/OIQ/SRx0NdUUcyVCRqDErytBMhVw95SvJntzHaS5DQhs7DN89pQ
	FbZAYPpdvXXQXtGX4p5lxQfdAFoFmOqNvpdWe4K2f0S0yVAlMO/YqX3/faXpvq3ZBzPNVegrNPo
	LCM+O5U80q73zpLo8OI2K3I5CtMRKQ24U4r28FlZ9BI+CetpnnuXHRkry9AgBM4GClWb5kRUHRF
	QhxOkdVE7Dv1zsnMl0XoUHUSY1YABRN+nxxMoN9Zn9ME7NSQ/UHo4Zss3baEA5EFgPQhbe0JuyO
	nkgrpfCHzzPVkMgxhWrK5ifL2ZnRNUR6e0D8MziW80fACo3EmaT25YEf98sZsAFEAlHhVJN/DFX
	xZ5wr9/OOvl1A5KVDfx9Nml0WTBtJnTOFPS0eEfG6Q/OVdLGSn+rsEe8IrBz1agt8ZILvlHvVjJ
	egBGGDOrtFFKqOTI25JEBXK7WilknEY2McwTk7N575/4f0vPdw/SX7bz+aEfyy7M8T1GFjmhpdK
	0gZ9Bjm4pZIPI82U1vHVs+mv2NiEGlgAyv6VILfqIaItG2EfM7IVvOCOAnd4FIQcvZT9zIIUkif
	+WBDyfmMbCbY6Ia/w7WRN3rR5lAvpFOYbaaB4PCnUmyeXgsAjnT6I4Y/5+jJZ
X-Received: by 2002:a05:6402:4506:b0:6c6:7b14:ebdf with SMTP id 4fb4d7f45d1cf-6cb34ba2df5mr910194a12.33.1797504957194;
        Thu, 17 Dec 2026 02:55:57 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm559422a12.11.2026.12.17.02.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:55:56 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 10:55:47 +0000
Subject: [PATCH v3 1/2] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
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
Message-Id: <20261217-sec-acpm-fixes-v3-1-4eb28709fbfa@linaro.org>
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

The meter regmaps of the S2MPG10 and S2MPG11 cache the METER_CTRL2
register. METER_CTRL2 contains the ASYNC_RD and ONESHOT_RD bits though.
Setting one of them makes the PMIC transfer measurement data into the
readable data registers, and the PMIC clears the bit afterwards.

With the register cached, regmap doesn't notice that the PMIC has
cleared the bit: it skips the write when the bit is set a second time,
and reads return the stale cached value. Measurement data can therefore
be latched only once.

Mark METER_CTRL2 as volatile.

Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-acpm.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
index dfba9e08e09e..b62372235a88 100644
--- a/drivers/mfd/sec-acpm.c
+++ b/drivers/mfd/sec-acpm.c
@@ -187,6 +187,11 @@ static const struct regmap_range s2mpg10_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x8a), /* Meter data */
 };
 
+static const struct regmap_range s2mpg10_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x8a), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg10_meter_wr_table = {
 	.yes_ranges = s2mpg10_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_registers),
@@ -200,8 +205,8 @@ static const struct regmap_access_table s2mpg10_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg10_meter_volatile_table = {
-	.yes_ranges = s2mpg10_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_ro_registers),
+	.yes_ranges = s2mpg10_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg10_regmap_config_meter = {
@@ -336,6 +341,11 @@ static const struct regmap_range s2mpg11_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x9c), /* Meter data */
 };
 
+static const struct regmap_range s2mpg11_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x9c), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg11_meter_wr_table = {
 	.yes_ranges = s2mpg11_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_registers),
@@ -349,8 +359,8 @@ static const struct regmap_access_table s2mpg11_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg11_meter_volatile_table = {
-	.yes_ranges = s2mpg11_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_ro_registers),
+	.yes_ranges = s2mpg11_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg11_regmap_config_meter = {

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

