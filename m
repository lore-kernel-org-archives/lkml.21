Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607262;
	b=2XYBafFuyRSz5opiHWy0/9vf49voGr2OhByf2dKSg8g3rQ6e5xbWau1O64CTO9qi4OPM
	 oB3rVRqQ6tU9V/6LPjiRE1icIpSABVleSBeGDH/e/8Wna+xCDHVVpTYzvJlUXVgMpUjs0
	 +uhDq88XEMwaKZcdFGAmaefgHvFTJRGXVmEi7mzCfnxC6hqs3mPpKvrYT7nPZQ5HMr+uz
	 WTEIzD48Xcbo257PW3CKZ0vooSFZYOiPpgLXJA0MHQoF2tGDOn1fWto9jEqCfdLC4sQOV
	 G9xhJLCP+R+KcWCYt4W3+tp9UAjdS49lZ8HTzgonsODgqKxZJXyRmnTXvWaZLeNUilQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rac3vc82c6ZNFXoEuleO3kgAR2QGO3LdzDOl902ECqM=;
	b=Rqe0Xsi/9XvKqUb6FelH1sISknUzKMbC9+SD6n1V0Eq+aouXThqTlQo8BsyK4YwmLgj1
	 FEqoRfHR5E5S2NGV1vN5RKSIdzgnaE9LqgRT8HxSTBiHHG4U4CHKEZAvF+h1XCvy9P0gG
	 r46rsoI8+SL80dGhT1QLxbDF6ORuZHkA0/Pu+SKBApoTIGMrrx6943SOE7U73gFLEj7xT
	 L8RsJLW/d9j8UpJWMAUK6T8nbBkTgdyHzIoAW0vbBPFJ6Jk3uy5LOke5UKW2PW3+V3TKj
	 RbcSyiQBdXjN3nkxkeTSDZsd3ToKDA1CrGmQrR9KQCtihpTuIhPcgaF5jSqSFpnGHqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AaHcM87V;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6C5606A68C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6C5606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AaHcM87V
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f56acfa9beso6672125ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607261; x=1798212061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rac3vc82c6ZNFXoEuleO3kgAR2QGO3LdzDOl902ECqM=;
        b=AaHcM87VsTr2c+gSBtPj4gt1h/u/0PUbqrmFPK0IJxSyzSlp4Q4ihTLeg8YnyBrogr
         bm/tsxZ2nJlcL3WTvJPTUzDFiVMGEy3gUgr7nuKntvHieODnlk3g0rv9e4Nq+smRHbdE
         x3rplDAmfS8vqgFC5gDwTWxH2Gm9A0WNXp2uF2JDyb6e8WMt318zGrHSxzXKJsMI59fB
         hA9PNZCpo/Brues1XDXw4ho1uRfGEDJ/g+eyWUHvpbT0LCblVV2GHd0b2hv4RZMmwE29
         icZ1KD5RbMmBpQqdogoI+jBnVTwepBvRJbhGvJqlc5rkA/TW3m9xvhkqKcrR5URoi6FE
         rE7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607261; x=1798212061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rac3vc82c6ZNFXoEuleO3kgAR2QGO3LdzDOl902ECqM=;
        b=Fc183chHfNQp/eHeR2OxC+aJm+xlwTXafzqo/Wg50+D27U5bK7pczYBZmy1NZQD4Is
         BcZ6odqYaI+hjjYvX1i2LZg3fkwMO/KIviTq2NkEAqcuQSc4V6dRQlICho4mazzDNQTX
         6wB3Gs/URNQVoLCYjuO1wJvDEJ5bSseBR/KwJ7rUqZxfZj5V8hVpH4h6cuf3NNmSWlfU
         lMAIF1wXsnDHbiquv1oBDTcReZh/iSWXLw1bqsmBMtmZgLrd0QZKPIlaxGohHbT6qbcG
         QGlN/YsBwYkDsPjrEBoCGFEtXp9zlR3GPz2/wzJopdswLrqkIkBTHaMoDL4Zo19KbSxB
         HrqA==
X-Forwarded-Encrypted: i=1; AL+hErH3pxNSiPJIexYiCnLMAbiIY+Mz8YdeTAcSTgRG0MbLJsaDyNdjni3pAt5ECS1Meh7/lL3MFYpGvIhmfPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxxSLK9mnnLMJkyNdSHCZcoP8JPaE5+W2G/T3G37ayoWfUEO/y
	xigERX+EJhH9tfk6v3W/vw9ldmHFvrI2M6qkrj8Kg8UPB4jc2YNDNd5U
X-Gm-Gg: AZFdTZdqlFEfmrkZl5DjHEIfN4fgjjFDM9m/pAxx7Sc9orKf3+Pt0ZH8fvp5cU4RNxD
	O0tR/ouTdgsFiXQSUuSX6Qw+H26V7DZBWcFF40PnjMX/euUKMZdHEtgWW0ed+DJjpBmOR1OCmNE
	hJgrHu04i8AV0rDkyhpSoIggbbLUmC3CpPzqOOShYt7fG9fldXW9gcSesb6FtUDMixyb/8fGjSz
	4+qEy9VeUrCfEGPufIsWB3UHfzoxI2SVbeWkyd01vR+xsWl+Me18JUzYL82ZXmPEIy9EXqbc3OU
	hJJJbyWrN0rmRY3y9vdTOGqcXctLBZkEfAcZOXNN/AKVAFeIXCJX21qwgjYss4ypzuaZXu6TB1B
	s+KRCDFmjHokKh4HTVBQ0l0AzJpE5lu+bSgpAGvcAb6EC/cmFgfhmKsFbg1yPyhWfnv2B+Cxje3
	jDxglm+dspSm5kMt7o6dFsgkS5L/91gP0YarVtwo2veINyQXV+4V9t9X9ku5LEKyzBf1lZjjTFZ
	iYBQoVfZ0sv3pMw3itRJFBPtMESHFbr1zDOenEEgjC4iryNXdrp8u6FU7XxIeYGKQc/M2NW+M4V
	xLZztQKBiSMgyzjt62MXPWFTkcISeTh/K9Z82Uxpc7g/C/Ylhn7mUOQPDyMzk5PTs/YHNYaXGGZ
	SV213V93rJKnugoJnnIpeabcjgl/9ghajZxKbGqFUNgTnW+zqJ5qtmDvuulEwG0d1ltDHhosrff
	jW
X-Received: by 2002:a17:903:36d0:b0:2f1:2761:b2d4 with SMTP id d9443c01a7336-2f5488dc906mr52994095ad.1.1797607260656;
        Fri, 18 Dec 2026 07:21:00 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:00 -0800 (PST)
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
Subject: [PATCH v4 4/8] power: supply: bq257xx: Add SC8886/SC8886S support
Date: Fri, 18 Dec 2026 23:20:18 +0800
Message-ID: <20261218152022.13561-5-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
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
