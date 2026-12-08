Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742135;
	b=ScsYfzrOLZXHCtWplbeZCTmn7MWInTUMZ2UknmbOkDiR8Xt/G3GcyDkkghtY4Ak/EcaM
	 ydkKVNvQBz/HoShYjmtjJlxvWRU0tlprjJ1+7viZXFWTeq0rwWhzCZtsim4ztQC68ZrGo
	 iZilzO20WD1u5rB2As5HhQFo6iBzssTkfn4I0seN84D4Ik7DYDUXye5aBecod76056eOQ
	 pH2iSApZBkNxkk4yI78jJPHJ8FVvLYs/wYW2SiGE4p95nYCs68qpaph0XifeiD57+BhUM
	 Lezg2cWCYzUFSFGrj/30vpF0tF+pYkb8lOSTMaiwmJOE0wvq8+OK4m/eQrE4igrO/9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
	b=BhcIrNT2Whqdj3ZFibyfzkyO2R0WNZH+Ml3WqaorMikL1xZ0dyIO7hcoHR2QTkiyFkXg
	 tWkCpoZOcJgRduP8B/e+niYFmYobzmP1ryaGtEE4TxQTsLXWvaA5N4g6o/QyGcUvdRIYk
	 ZU1i1ouFF3zYgD+2KIoAoUrgkcircjJ++JjKp/BlqB2S35evdRelOrYkKOnh9VQ50j5Zg
	 2g0yhOnU7Upmh0keSyrwsvs+GmIQodZXmmQolieYyvYq0kQK5Sjv4b40uOa2Hha00PDQQ
	 W1L1NjialFxrGsvzs/gJ0pPe6o4HwbUG1I6v557wUOlZINi7jBwNokR7XBGHHt+BhdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIxlOn0r;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D872E606A68C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D872E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIxlOn0r
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b6b22be970so1919018b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742134; x=1797346934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
        b=JIxlOn0rpVhyll67HGkmaCnFrZqpznibaos0MqTjPet/nIca60zEXb4IJT599RBFZQ
         wAl4sY/wO8FpjstMCuiPvwV+oe3ANHGDCHXKgdUSAMtDHD7vdmuby1PsYeddpaxcUJ3J
         hIZXZGgv95d7KToa5lTrr+2OmdKwS0cJZ3unYUvLMR/dofdENPOwavB4L9Fcjm6wFelu
         CyCbhojKh0ehKjAuU52YZrDlwfN1zcezce/IOuSXGLbAHpwQWZL4q3FVxRsuxTbXZujr
         wehL4E1ixZz6U+Smstv0jfOHs9lXT8FisZptFkNMxZIyo4DsDFL0UgW4rRPxh749V8fe
         Nviw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742134; x=1797346934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
        b=UPq8XeW2ZfT/r0L/T/REQ146zf8iqZTOf2K7v0lgaYPMdvMHatL+OMsmuiA6BSVLxx
         hve1vAeFUE8W7MkSE1EWMrxNktXN6F0017O9X/+eaH5r/aSPYTX/+sM0IlMPg5Yge5UB
         2GQAag5W9K8GQVPtWwIivLt++b6qSU3YTG0sgKOfUXcDZdUiHgweSWaKNS4zrfs9f6K7
         xvfrCYt3reEm/UgEwFKYbZgOGLj8u+vkVs+eRWgTMb5q1dl5D8H3qkkJwdycK0MJo9Tp
         C5I//8WvZGZ9e+lVOh6Oz0hz2pdo+8fo44bbPjIezox+XHa3z0gVHQdNi9kcoail5W98
         q8iQ==
X-Forwarded-Encrypted: i=1; AL+hErEqmBfWS/37y+RA+lhN54y8MQY5UJ5IhjXcDcsAcyVABv4Iy5WBA25oiHCYfc7/cSFc7Zi80sY1lBfAamE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mETJbZdCN3Uw5iubWcxEwfU9Eh3DH7MZAKf2Daig4twdukDCJ
	oFYILonyCtCSh72r6+kKVjJIC4of2GVF9XreoHXbZmEF9V4U0ktHAVQp
X-Gm-Gg: AZFdTZdqqej74O14ebtxBlDhcTtfHq7Lqbgx8mKXs7Q4szJiJLGKYRaqd5Y5uLOMkad
	Goj5AqRmtP5afCPm1CxE4hcryrdSQVQsSHRfzBzdADY+1MwfMI2dV8KAdmGO1t8qfQegwYpurOa
	RXs1up1dNC3mOqmpKbOcHv2sh0L3LLGmxRZrBLu1UGW2D3NyCEYQw5b/eHiN030ARdUwQySPezn
	WAw8HxlHUwuqiSZyY5eHaq1tzzwDBdKkxWzKrmrzVlQadNNSyWUPYTPIzEc4m7KYI37uavgDlla
	yvAf/VQuxlR3LAUAduXeez5HYQ2zZi10BY6OY7IHNvEWTMIAec94lcmDD7r4fWhqGqbBVrxYwQM
	Nnrnf7Z7Ud3TbPmkZMWbxEAbrOpA0AMwP9Ko8+thR+BsiUIGGNz4vfLX6FiHm6+5M8jqr6gEQ/C
	m3d+0oTDReZj+/9h7rWaprizv7ul5maoNrjMJkFELsceK5LzDc9kU3H6e554laKKiHmiH5QGbhD
	pxLxGRAse3PCrlgKNuj1R+riYGkr9SHe07mn/glS63ChQL48xBahT7htGGYnf+1qA9CdrddaYbi
	vBGh7cRUx47fpkOLLTtoUS4DO6d/7Qx3niGxBEySy3UpRJKvVG/a7eClGufmkpPbZ12J6EEb2vB
	xnyCXLtINqwYybY8Mhw==
X-Received: by 2002:aa7:8892:0:b0:8e0:91dc:994c with SMTP id d2e1a72fcca58-8e091dc9b1fmr8626937b3a.22.1796742134138;
        Tue, 08 Dec 2026 07:02:14 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:13 -0800 (PST)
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
Subject: [PATCH 4/8] power: supply: bq257xx: Add SC8886S support
Date: Tue,  8 Dec 2026 23:01:42 +0800
Message-ID: <20261208150146.591931-5-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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
