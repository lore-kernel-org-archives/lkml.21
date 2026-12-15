Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343968;
	b=dEoLAu0yK+rt0JrNxnE9vvDowpu6U3uRdq/8Uamw8EhzO8rAdkPLp4nnzRUY+Z8LGw+f
	 fTg86J6vm7eHMdOvyUDS2VpthxHpNms8JWMgnu8NUxQ8NQVaA0H1ybu9i7o2vV//T4Jfj
	 t6BC7XNZBdGHBn9eziJ8M18T4anQhX7uP6liKrEeXNvp+hRYAcxZbIKTNT9U0tzrY7AjS
	 SdWaoAH46LF/dbx2njXr4fYzM9UN8/AZ6qL4UlpB1WBYS9e6WnWHwjHJpmJRd/59jQ6uY
	 yX62iT8Z1E2G61LbhHEYkT1mHXlzlq2MaRWhQ8LjYVz6ftC4hJD1qodHQqzrU2ZuzAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LdRGna1zq3iTM0dfVbmEvpd7yfGzWk03lNS8g3/qHsc=;
	b=jKYJiHKxpIKLoP/czEFvLFq0Hz3fIXgmb1ZWic10ZC/n775lyh56IF1838e6Np2rFhht
	 Dfx1kREUmwBmBNWs+ttvBuaSHMOGRaNy3W7uQiA6dhW3xHcsbGgUQLRIgEVtoPPVmDfqd
	 YKq66jOninAdSoNSYQ5ZFIJJFTAH3Hc/yAYr1UWCeX+Ng0VEWWu7dHOlfq0kP+IDnnsVO
	 vlg1spUJfF7/8M3vv6ZSbhco0XvVNHGDq0b9qKd2SDT/QXI2oCEpaH8YIQONqi/xWyXj1
	 o36gLqrDkaCOOpGUiCVhCdR0A2hcm1p8zD6pm6EwWbMkKH+LZqRJ6Q9WR9m10Ys4Vdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPfyP1Hq;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F041D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F041D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPfyP1Hq
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so422278a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343967; x=1797948767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LdRGna1zq3iTM0dfVbmEvpd7yfGzWk03lNS8g3/qHsc=;
        b=NPfyP1Hqfje8p8wZwyPgudR+vyVbGNLrryq9uoaH7IxbNOXodj3fI1Y1LBaUcICcDv
         rtMmaJGyZ2Uk9E9GEYzlhD5Gj+QWo80s8xjBTMRs9KH3jSt7c4JZ2vS7qIlX2/lk3z6A
         Sb3FR+k0olNPCgzpryhswJQYFxLcqV26zA+LSIkJPl1NAvyZL3J1mSjY5GSGFCIwuSP7
         9VwM9qMI/xyGywVeiLTm0gw6/QkLpHRmraV/mCbsxjKxgbyIPxvGmJc3LDcjfdcPoS0h
         vnz7c2M6v/By4DtnUyk9IV2w7cfsR20eilDuIdsxfwCkXrl2E84fI1+7YE8Sg6No0u//
         dbIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343967; x=1797948767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LdRGna1zq3iTM0dfVbmEvpd7yfGzWk03lNS8g3/qHsc=;
        b=SIy5xztZYOMJ0UNC3VBSM2hn/Cceyd7ZIJOF8vb1Sr2F4MBmjcfxk+NPzQIeyaO+VV
         cY/4bbSGsMfmRkcYcSvwlzSPRnhrPd7ItgRe53bhloZtcXO11zGD9jCXFrb24jEr4Bb6
         OXcaxLSWRsFIhm8/+mWVpzTs7J8txI04hnwdN7yOGBnwN/t16MBjL9c03OamYKSiS7j/
         FO8F4oqJOfGpjB5F3OP1CHHdvErRcn6H/FkCeefWzUxCBJzmtb9Vo1te70kF8DrL0MDA
         Nbl5pydoMevhW113Gy0Ig5kYQvVuEfezu2oaSTFo22mJK8VLyhQIfCzlNnyewTr+FelE
         0+XA==
X-Forwarded-Encrypted: i=1; AL+hErHE8Pc1nYQUI24DU0TUdxbM7+7+7eMB2BnG5SxDRd5BfspHCn5vZUyP29Z7bsOYdPimtm9yojplCmPYBtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6Ge9zy8x/DCWwHpD/cdK+4UJF/pv+wkD2McC6qNSYn6icuEEI
	mroXCza3SfdNCtHneNOsHq4mshGQ1VVxIJRm/DbivdfIlxR9WyqxjmbM
X-Gm-Gg: AZFdTZcf0bTkyUXTxtCLqISX5On3IGLDQw1mcfcExeVypx6Pv6SvaOACgiRwVFkjHhI
	2HgdGOKFH092vHOrCDDhB5jwBEMLPCmfLXV27+7d9Tf+M2hWXWqtV9xzsfZoaVsyL5w0X74pQgS
	1Xm+m0yBGnIgtCl9AnyU1kg+DgCMFzHFv5dH2wrnCeu9Ho2PO8V1g/6SOtha43y2WRTQ4qnpD6A
	FJ6uwSDLMRa3XBFpHt5InR76ZnrkgsDIi78+2gfiyWXkYEoqjVGcIxnRcD4yk872p5Z8ggGSBEI
	BnxMCRJCmGN3jjZH9KLJEq0CkyB7QyuxSN/OtyJjuIITd4b85xqX3xvwY9I+mNJa/5o2ecmKI6f
	LsP7fDcZAKDfLbTd1iQ5J18zXILJYzdq40QMeI97d5aQg1qvtNHCPDnCyGqKOV27Wh4gvmzqUDe
	xzFot1/YtearNkj8murbratMaM9iub3rBkX7/AsLV4LuGmG9HOnhtxCTcm/jXtvZJ8XXNopKswR
	Lgei6UmsBkD1vSZnzOpyW4LK0WN+8XtJLHSXPKajlICDsnIYLh3bbTtVzNz7JF0gCK0D875RM6/
	0N8owlc2Ig+dXa/V/vKvPHf1ONNLCXMe9w88ESr1vElzzYf3QZvqWHLZayDOiKGD2JtbgpOf13T
	zfQ==
X-Received: by 2002:a17:90b:2550:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b8ea025870mr8138910a91.35.1797343967301;
        Tue, 15 Dec 2026 06:12:47 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:46 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v3 4/8] power: supply: bq257xx: Add SC8886/SC8886S support
Date: Tue, 15 Dec 2026 22:12:05 +0800
Message-ID: <20261215141210.617139-5-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The SC8886 and SC8886S report a Southchip manufacturer string instead of
the TI name, and their charge voltage DAC is 12 bits at 8 mV per LSB in
bits [14:3], while the BQ25703A uses 11 bits at 16 mV per LSB.

Select the manufacturer from the device type at probe, and add the
SC8886 chip info with get/set selectors that program the charge voltage
using the finer 8 mV step. Both parts share the same charger
configuration and differ only in their manufacturer ID and OTG voltage
range.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 68 +++++++++++++++++++++++++-
 1 file changed, 67 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 569608bc0d6a..0876886a0b10 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -69,6 +69,7 @@ struct bq257xx_chip_info {
  * @vbat_max: maximum charge voltage (uV)
  * @ichg_max: maximum charge current (uA)
  * @vsys_min: minimum system voltage (uV)
+ * @manufacturer: charger IC manufacturer name
  */
 struct bq257xx_chg {
 	const struct bq257xx_chip_info *chip;
@@ -89,6 +90,7 @@ struct bq257xx_chg {
 	u32 vbat_max;
 	u32 ichg_max;
 	u32 vsys_min;
+	const char *manufacturer;
 };
 
 /**
@@ -494,6 +496,28 @@ static int bq25792_get_chrg_volt(struct bq257xx_chg *pdata, int *intval)
 	return ret;
 }
 
+/**
+ * sc8886_get_chrg_volt() - Get the maximum charge voltage
+ * @pdata: driver platform data
+ * @intval: maximum charge voltage value
+ *
+ * Return: Returns 0 on success or error if unable to read value.
+ */
+static int sc8886_get_chrg_volt(struct bq257xx_chg *pdata, int *intval)
+{
+	unsigned int reg;
+	int ret;
+
+	ret = regmap_read(pdata->bq->regmap, BQ25703_MAX_CHARGE_VOLT, &reg);
+	if (ret)
+		return ret;
+
+	*intval = FIELD_GET(SC8886_MAX_CHARGE_VOLT_MASK, reg) *
+		  SC8886_VBATREG_STEP_UV;
+
+	return 0;
+}
+
 /**
  * bq25703_set_chrg_volt() - Set the maximum charge voltage
  * @pdata: driver platform data
@@ -543,6 +567,25 @@ static int bq25792_set_chrg_volt(struct bq257xx_chg *pdata, int vbat)
 	return bq25792_write16(pdata, BQ25792_REG01_CHARGE_VOLTAGE_LIMIT, reg);
 }
 
+/**
+ * sc8886_set_chrg_volt() - Set the maximum charge voltage
+ * @pdata: driver platform data
+ * @vbat: voltage value to set in uV.
+ *
+ * Return: Returns 0 on success or error if an error occurs.
+ */
+static int sc8886_set_chrg_volt(struct bq257xx_chg *pdata, int vbat)
+{
+	unsigned int reg;
+	int vbat_max = pdata->vbat_max;
+
+	vbat = clamp(vbat, BQ25703_VBATREG_MIN_UV, vbat_max);
+	reg = FIELD_PREP(SC8886_MAX_CHARGE_VOLT_MASK,
+			 vbat / SC8886_VBATREG_STEP_UV);
+
+	return regmap_write(pdata->bq->regmap, BQ25703_MAX_CHARGE_VOLT, reg);
+}
+
 /**
  * bq25703_get_iindpm() - Get the maximum set input current
  * @pdata: driver platform data
@@ -962,7 +1005,7 @@ static int bq257xx_get_charger_property(struct power_supply *psy,
 		break;
 
 	case POWER_SUPPLY_PROP_MANUFACTURER:
-		val->strval = "Texas Instruments";
+		val->strval = pdata->manufacturer;
 		break;
 
 	case POWER_SUPPLY_PROP_ONLINE:
@@ -1211,6 +1254,22 @@ static const struct bq257xx_chip_info bq25792_chip_info = {
 		.bq257xx_get_min_vsys = &bq25792_get_min_vsys,
 };
 
+static const struct bq257xx_chip_info sc8886_chip_info = {
+		.default_iindpm_uA = BQ25703_IINDPM_DEFAULT_UA,
+		.bq257xx_hw_init = &bq25703_hw_init,
+		.bq257xx_hw_shutdown = &bq25703_hw_shutdown,
+		.bq257xx_get_state = &bq25703_get_state,
+		.bq257xx_get_ichg = &bq25703_get_ichg_cur,
+		.bq257xx_set_ichg = &bq25703_set_ichg_cur,
+		.bq257xx_get_vbatreg = &sc8886_get_chrg_volt,
+		.bq257xx_set_vbatreg = &sc8886_set_chrg_volt,
+		.bq257xx_get_iindpm = &bq25703_get_iindpm,
+		.bq257xx_set_iindpm = &bq25703_set_iindpm,
+		.bq257xx_get_cur = &bq25703_get_cur,
+		.bq257xx_get_vbat = &bq25703_get_vbat,
+		.bq257xx_get_min_vsys = &bq25703_get_min_vsys,
+};
+
 /**
  * bq257xx_charger_probe() - Probe routine for charger platform device
  * @pdev: platform device
@@ -1239,11 +1298,18 @@ static int bq257xx_charger_probe(struct platform_device *pdev)
 
 	switch (bq->type) {
 	case BQ25703A:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25703_chip_info;
 		break;
 	case BQ25792:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25792_chip_info;
 		break;
+	case SC8886:
+	case SC8886S:
+		pdata->manufacturer = "Southchip Semiconductor";
+		pdata->chip = &sc8886_chip_info;
+		break;
 	default:
 		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
 	}
