Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914838;
	b=PQ3X3uNcwoMei0xFhdZqzou65eFLNNdRVtSzD1qZgJPUofuF+sUoFONMfPNqMbeiglhm
	 70M+JRYSNFW85RoST6daMkWYWcK7FisVBpYdEOvjF896CFPMKZKWMjWAkIFTtSw/vklyz
	 BNfZagJ+gm3zgJPXV3Cn8aDLn1M2+NXFwcWvUod0ZrZWXhZ8XjJ9iw9uQm2QecRQePOJy
	 LaSM2/UXl+k5iXPavGZ70cjTWBfpuQvRNNZXTseguHfLPYqdcVqTm2+AkqSEwFanezynF
	 D6WRVUVXLzLs2UKTHLgLzlzRSy43g2sc7eY3nQWuactwBWoRzkWUim/4eXIxMscUXwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
	b=CAIafS6RpctpWCTa5HrexPLNtng0O2Bl0UUOiR/DGjXPbb+raNbHUW/d2au48GehHNr9
	 yj+/rNONbh0qlu1yLPmSrkPxRA0wc3RAUVqQ+nHOO3eh98/u/kVvEmzmYpyGbi4DiLKC4
	 VCaLzllf1YNIGW7bOmzQnIlbsZQdw+X7HR+zEPHFkvcKd5fivwNnHwb24lFny8ubF35Pi
	 GraKsZIbYpA+WV4t5e0phK5SWJ9vjdOmh8BN6LwC1E/HXKbQoBJrLW5LQvlwfwONWsL9/
	 8A71NNiLkNWjD6uJSQPeA1E/iwqDB2yDKLFcqpnDa+CyW54KziJJOxxwKpeNEvZjVYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsmfXrLM;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D98606A6B3
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D98606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsmfXrLM
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso338615a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914837; x=1797519637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
        b=dsmfXrLMRrNrR4H+JvK+VeNCohZnBm7tuB+Q7q4bEc+W+A95wQlEMJQQfpDQeIXw8c
         AFuWIIMYcviGNrKAOexgBz2J6MCGXkMSPn1YABJq/K6mcq2WzOUAhq7eI4cR0x795QL2
         mMDkoZDWbfBFybCCNjiMYomFP/WPMV/IfRa0qHBpRur59jqpxp9zWBfZgTOig2NbdsyQ
         1VNHCJR4ZYTsdv/uuNbtMrlgnKZ2i6Sr4IYw3KGm+8/VsJeeROfJAwYxTZxTPDmywZC3
         CXSsYxSmGAWhLk6P0pN3yZy6SRqM1ocH7QQxnKRf2QXcY4TN2OUWLbCxKukfZW3nkbML
         XvwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914837; x=1797519637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
        b=IwM/TdAdx7POt9imATEGTy10UEM7wokmweCI1yho4vd3o0glVJeqORxX+qjDRK2A6b
         vHEYNoe38Pz31Dfiyuvectyl5NUjjZ4PQpqbU4phPqrobRsuFzJDzMqkXPBEihBNhwZk
         rnK0zoSTGqz5kahmMsIXLeLoPZ53IjdFkEkdIJEquHJMy3LmWbCjRo1/TzR4sGvXBHGJ
         h5GJPCJBvDQSD+N9eD1JTegoUR3FlME2e51eWpK7tCooGiaJjToUnHIuXNtpCANqQzli
         sx70rZr6SeYzPMW3RsFtulEG+kwTs4YB/dAF6JRoQxTOV3/PYIp9d+ez7gOlA/I8SGcj
         YBNg==
X-Forwarded-Encrypted: i=1; AL+hErHF6yTe3Uh4y7VVnC86hjsDiPqGqFFce0Qn8bRuCghgzU0DU5xTVkgv5WSvcsJPp2/51sM0dilqEnT8wrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBuhTLPMcTxRxfESIMMPIHnnDSaBWXcGK4S59cLkXIByUxgnD2
	FNiZH4DT+hUqLxjPOMm+uEMp2nrW1Z3MSy/mF9Yc+k+RyJA4w1tCy4W1
X-Gm-Gg: AZFdTZedHb2TJRUmLM4ctoiQnLX3IK8Nw5aZ5wUOLGEQLykQEjBd2NA+YCm6agdkKLb
	jMHs0D1MKt3HZfE5hTO1RrAHEo+GJYH4YDwLxpMuachz+0ogmP44AAmUMKDx5Ip/1YnqBgHL5mf
	U+fhgGzKFzCkVqgmsIHSzJII7vBWk9QgDesLRtA6jIuhVpBCanz7Za7+VI7xvqoPbcOhl+kwP18
	0vgP4tQN1Kc5l8Cw52tHzEaDZmVRa68sHCbuO1jNH5+NwaFZ7+TzaGdvJxJ4y1pcazraaeikWzI
	YQ8vdhGkbWCV7SuArrt7tKAYUJ1G5HGc7NMs6qxnRaUDrIt+JcJT0hoAdzSS3Sg0bUcPnACoDwC
	FmNdGGLj7FNIOezN/BViw1j3DaXTR33Z6idfcI1NUUt4ekaiAKEbYlJNnGmuzhG6GbeZqB7lTzu
	/Bul8jKkeofatKbUFFQ/TojIKuv0L/4Ivh5xUAuM8NsXT/UcTWU6tM23pTnTlbV2uF1J6CPAuun
	sNejtxoeFtYb232HlW8syscdHoLTYkzGA10syRUmKnI2iyotanSaKwo42sk13jX5hrsktn49bVs
	DhJ0mpdlwfs0QFU2izXD1V72UFWlYpA4kq/50FkFD2+goltVR+ttOv31bXu/XvVXWf6NQLCe/tb
	wQg6FMXD/d6ynss//H+g=
X-Received: by 2002:a17:90b:5610:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b86f30a65emr6552280a91.14.1796914836829;
        Thu, 10 Dec 2026 07:00:36 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:36 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 4/8] power: supply: bq257xx: Add SC8886S support
Date: Thu, 10 Dec 2026 22:59:59 +0800
Message-ID: <20261210150003.853955-5-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The SC8886S reports a Southchip manufacturer string instead of the TI
name, and its charge voltage DAC is 12 bits at 8 mV per LSB in bits
[14:3], while the BQ25703A uses 11 bits at 16 mV per LSB.

Select the manufacturer from the device type at probe, and add the
SC8886S chip info with get/set selectors that program the charge voltage
using the finer 8 mV step.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 67 +++++++++++++++++++++++++-
 1 file changed, 66 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 36e675237f97..373e1c8dccb1 100644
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
+ * sc8886s_get_chrg_volt() - Get the maximum charge voltage
+ * @pdata: driver platform data
+ * @intval: maximum charge voltage value
+ *
+ * Return: Returns 0 on success or error if unable to read value.
+ */
+static int sc8886s_get_chrg_volt(struct bq257xx_chg *pdata, int *intval)
+{
+	unsigned int reg;
+	int ret;
+
+	ret = regmap_read(pdata->bq->regmap, BQ25703_MAX_CHARGE_VOLT, &reg);
+	if (ret)
+		return ret;
+
+	*intval = FIELD_GET(SC8886S_MAX_CHARGE_VOLT_MASK, reg) *
+		  SC8886S_VBATREG_STEP_UV;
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
+ * sc8886s_set_chrg_volt() - Set the maximum charge voltage
+ * @pdata: driver platform data
+ * @vbat: voltage value to set in uV.
+ *
+ * Return: Returns 0 on success or error if an error occurs.
+ */
+static int sc8886s_set_chrg_volt(struct bq257xx_chg *pdata, int vbat)
+{
+	unsigned int reg;
+	int vbat_max = pdata->vbat_max;
+
+	vbat = clamp(vbat, BQ25703_VBATREG_MIN_UV, vbat_max);
+	reg = FIELD_PREP(SC8886S_MAX_CHARGE_VOLT_MASK,
+			 vbat / SC8886S_VBATREG_STEP_UV);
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
 
+static const struct bq257xx_chip_info sc8886s_chip_info = {
+		.default_iindpm_uA = BQ25703_IINDPM_DEFAULT_UA,
+		.bq257xx_hw_init = &bq25703_hw_init,
+		.bq257xx_hw_shutdown = &bq25703_hw_shutdown,
+		.bq257xx_get_state = &bq25703_get_state,
+		.bq257xx_get_ichg = &bq25703_get_ichg_cur,
+		.bq257xx_set_ichg = &bq25703_set_ichg_cur,
+		.bq257xx_get_vbatreg = &sc8886s_get_chrg_volt,
+		.bq257xx_set_vbatreg = &sc8886s_set_chrg_volt,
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
@@ -1239,11 +1298,17 @@ static int bq257xx_charger_probe(struct platform_device *pdev)
 
 	switch (bq->type) {
 	case BQ25703A:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25703_chip_info;
 		break;
 	case BQ25792:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25792_chip_info;
 		break;
+	case SC8886S:
+		pdata->manufacturer = "Southchip Semiconductor";
+		pdata->chip = &sc8886s_chip_info;
+		break;
 	default:
 		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
 	}
