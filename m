Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790363;
	b=ksPcA0pPQKYhF+DemH/QLuu58+K0wDgIBpSf8XEeRznEVyEOf3tayvo/5yeagETH2vRM
	 72dI2y6aawGSi70IOAZR4SEiaBGD8nVCeyZV72F5s7GyCewiABJEp3FbUWnz1hG83kyEA
	 XrmJzQ3U1racF3Of/E5d2ovGAei+V0NKwEEdipBgLfASLnB8hjt0AQEgG21Tt8SI2B1qV
	 Nv6N7MYJNBbdlgvVj4YKFEeKsNHziQMi///hr7dwWeKeLdldHFkzUuXapzRpl8fbpl07w
	 +qKhLzbvunKFSeViXQbJiwjifhShkvciiAGuG9wA3M3PCBhkjlurN4U9ssDDAtgQUPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/kUS6EqPLrI+vJmM7+uBq5PCMjEbyvRbFmtdJWiqTYI=;
	b=QYlV8PxOQeBcR9PJKfHN4Dv8WjRizR7tmpvzscrLU2raRuWcQFEUgBlNGVVNTwQ71Hbd
	 6cAC67JqcZh3AzxfuoP9NdjOagaWRRsn4yIhREdDWaLowC62cNvbDUiPKW8zMm8dedDlG
	 s00HJllyxulX4okraTP8yuq8PlygdIOJ/OBHY869CipLzaypid1DWXEGODub1N7NZIeEw
	 kWv/FcWlqIIaijt+Jv3zKPS4wveGBZW/4kzE2lLn2rKrgVJMOM+ErzlsgLbtj4s2eK7pr
	 kSWxd7oYKduski7WYqiSBn+mlLoVcB1X2iOG8TUih/XTTaKoV3gBkYf0bPZmPe89VHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbwTdj0u;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110AD606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 07:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbwTdj0u
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3c9b204179cso39237541fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790361; x=1799395161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/kUS6EqPLrI+vJmM7+uBq5PCMjEbyvRbFmtdJWiqTYI=;
        b=gbwTdj0uAzCyIaZK3k0lHYPYwGNuHGkimHuniya08R7QmKPV97eZ599mjxZrdltRTF
         THksOhbUPhXqls5hxypYrKAz5eWbMfbtcRDueYlzqIbGswghd23GlcYeMO9JsQqx6jbV
         d2q7aoL8+UqjqVkYApg0jjwAw/Qa6FxN4vNyzPJY/b9nhrB2KyCK7UAE3L/tqByskuQ1
         FBXUeHdiB85q8EcBLGoydG1iodEyoTw78Y+AAepJMIqISvAKQGJeSUe+zYuzP6nBZFwQ
         W6g3LNDRBf1U/ennN56X1QOxxrn9Q0uZlYTIBDZODm66vQrLBXvczPcHyJ89D3pU963z
         os5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790361; x=1799395161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/kUS6EqPLrI+vJmM7+uBq5PCMjEbyvRbFmtdJWiqTYI=;
        b=LT+mvuL5wWAeXssM0j2DuIHmUme5A4EvrDSWrvlUCSi3ljItXdYA9o82Xoon5qJRdA
         IwTkviHMYzoy05E4bGKVwxQMP4mxu+4IPIvfS4WgCkBWXFIigs325E6SQREoet5iU3Fr
         O0PuuvZ0P3PfWeK+fYkqmxBesbxLU15wwAqlCP00qTcH0GtudogQw99kpCegVqJnmnAZ
         zeWzo0UmzdXQcntpjkc3mZyifAWO47G1OsS/yL3ZEBBFkj6bKCpSybA/w5bdUeYq8OpT
         lE1aat+s1iA2dInmSmvvktH8HlXiyOPfS2rzPVg9hG9nY1Z5I5OAB38VX6DPwjjNK2D+
         z5sQ==
X-Forwarded-Encrypted: i=1; AL+hErF6YQ2efLSn8Eak0YMn5mpR4uCycPMFXGLoZ8ZqcbXwQrsTZhPYtvvbO+jmzzj6RUa7dXBSUhBRYfw6ask=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3i7AVOIjLc2ka7Iexr1dTAnId0vAqWOgX+2dwiJDXBfFnNKGu
	LJaHfEa35WmcSjZ8ekdM0MgTrIxdcnRdKFLYeUHaGnbV0UrP4fbndVXa
X-Gm-Gg: AZFdTZfzOWcZLnEQvzm+MVmHnRua2vZZfbSIpCeE6tod9n4OYhMyEYKmbWjYzD1MMEf
	eh/gMtBZXWcMDPDaAUxTSbElNn58cSlnajO4HUsX99NDw6dTBGmEsqg/jIUeSp1PRgCvMgWRaw1
	ytCYZSDvSkuAbchjje4H43NpAX9KdqfYw48PvoQFu+/qI1JIpLMQWshYIi4P/AZuYLbbpVG4es4
	dg9gO2pu2JLSxSc6VJtONfGdxPLtT+bkKoD+CpbbuXGfz0PXKEhvNKFMO6oC3YznnkSdAJMp+XE
	8s5dK/aKkwxMtPm5uYRC7WgwjmKPlNBwlqF+CQGxqCmkkItrPumU7pyeLd7yngI4p8GPwUoURHg
	ha5Xktfxh7nKXxQJbajiSE0QUTsvR9y1PJkeiDRdkqsjNKQg8owEwVSqYtsUpirCJWfi85jm/Pi
	t9wuTPmGAiCBIZL6QQFuswggHRX48x8RE8Q8gTVLDY52ivCdoVu8Fuigt892jmg7dyXorZos/jB
	vnNto4g7/aYOta4gArBOG99EFQtJf8eZg1dl5X77EOAx0+65l6TOymOKphIkaPbdJa0DXlMc6KM
	JssNKQKfYrLBTz20r6R6BVjPs1IaSDik0LJyR7QoUtcA7qZyqNg=
X-Received: by 2002:a05:651c:506:b0:3bd:87f0:60 with SMTP id 38308e7fff4ca-3c1ea46ba68mr62463131fa.0.1798790361117;
        Thu, 31 Dec 2026 23:59:21 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:59:20 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] regulator: axp20x: fail probe on polyphase read error
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.296-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On the Pine64's AXP803, the polyphase setting determines whether a
DCDC output is a slave. The driver treats a failed RSB read as zero,
which can register a slave output as an independent regulator.

Read the setting before registering regulators and stop probe on a
read error. Pass the checked value to the slave detection helper.

AI helped review and draft the changes. QEMU failed the read before
registration; no PMIC was used.

Fixes: 2ca342d391e3 ("regulator: axp20x: Support AXP806 variant")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/regulator/axp20x-regulator.c b/drivers/regulator/axp20x-regulator.c
index c291d76df2f0..7e4de7554311 100644
--- a/drivers/regulator/axp20x-regulator.c
+++ b/drivers/regulator/axp20x-regulator.c
@@ -1768,19 +1768,14 @@ static int axp20x_set_dcdc_workmode(struct regulator_dev *rdev, int id, u32 work
  * This function checks whether a regulator is part of a poly-phase
  * output setup based on the registers settings. Returns true if it is.
  */
-static bool axp20x_is_polyphase_slave(struct axp20x_dev *axp20x, int id)
+static bool axp20x_is_polyphase_slave(struct axp20x_dev *axp20x, int id, u32 reg)
 {
-	u32 reg = 0;
-
 	/*
-	 * Currently in our supported AXP variants, only AXP803, AXP806,
-	 * AXP813 and AXP15060 have polyphase regulators.
+	 * Only some AXP variants have polyphase regulators.
 	 */
 	switch (axp20x->variant) {
 	case AXP803_ID:
 	case AXP813_ID:
-		regmap_read(axp20x->regmap, AXP803_POLYPHASE_CTRL, &reg);
-
 		switch (id) {
 		case AXP803_DCDC3:
 			return !!(reg & AXP803_DCDC23_POLYPHASE_DUAL);
@@ -1790,8 +1785,6 @@ static bool axp20x_is_polyphase_slave(struct axp20x_dev *axp20x, int id)
 		break;
 
 	case AXP806_ID:
-		regmap_read(axp20x->regmap, AXP806_DCDC_MODE_CTRL2, &reg);
-
 		switch (id) {
 		case AXP806_DCDCB:
 			return (((reg & AXP806_DCDCABC_POLYPHASE_MASK) ==
@@ -1807,8 +1800,6 @@ static bool axp20x_is_polyphase_slave(struct axp20x_dev *axp20x, int id)
 		break;
 
 	case AXP15060_ID:
-		regmap_read(axp20x->regmap, AXP15060_DCDC_MODE_CTRL1, &reg);
-
 		switch (id) {
 		case AXP15060_DCDC3:
 			return !!(reg & AXP15060_DCDC23_POLYPHASE_DUAL_MASK);
@@ -1818,8 +1809,6 @@ static bool axp20x_is_polyphase_slave(struct axp20x_dev *axp20x, int id)
 		break;
 
 	case AXP323_ID:
-		regmap_read(axp20x->regmap, AXP323_DCDC_MODE_CTRL2, &reg);
-
 		switch (id) {
 		case AXP313A_DCDC2:
 			return !!(reg & BIT(1));
@@ -1827,8 +1816,6 @@ static bool axp20x_is_polyphase_slave(struct axp20x_dev *axp20x, int id)
 		break;
 
 	case AXP318_ID:
-		regmap_read(axp20x->regmap, AXP318_DCDC_MODE_CTRL1, &reg);
-
 		switch (id) {
 		case AXP318_DCDC3:
 			return !!(reg & AXP318_DCDC23_POLYPHASE_CTRL);
@@ -1855,7 +1842,8 @@ static int axp20x_regulator_probe(struct platform_device *pdev)
 		.driver_data = axp20x,
 	};
 	int ret, i, nregulators;
-	u32 workmode;
+	int polyphase_reg = -1;
+	u32 workmode, polyphase = 0;
 	const char *dcdc1_name = axp22x_regulators[AXP22X_DCDC1].name;
 	const char *dcdc5_name = axp22x_regulators[AXP22X_DCDC5].name;
 	const char *aldo1_name = axp15060_regulators[AXP15060_ALDO1].name;
@@ -1878,10 +1866,13 @@ static int axp20x_regulator_probe(struct platform_device *pdev)
 	case AXP323_ID:
 		regulators = axp313a_regulators;
 		nregulators = AXP313A_REG_ID_MAX;
+		if (axp20x->variant == AXP323_ID)
+			polyphase_reg = AXP323_DCDC_MODE_CTRL2;
 		break;
 	case AXP318_ID:
 		regulators = axp318_regulators;
 		nregulators = AXP318_REG_ID_MAX;
+		polyphase_reg = AXP318_DCDC_MODE_CTRL1;
 		break;
 	case AXP717_ID:
 		regulators = axp717_regulators;
@@ -1890,12 +1881,14 @@ static int axp20x_regulator_probe(struct platform_device *pdev)
 	case AXP803_ID:
 		regulators = axp803_regulators;
 		nregulators = AXP803_REG_ID_MAX;
+		polyphase_reg = AXP803_POLYPHASE_CTRL;
 		drivevbus = of_property_read_bool(pdev->dev.parent->of_node,
 						  "x-powers,drive-vbus-en");
 		break;
 	case AXP806_ID:
 		regulators = axp806_regulators;
 		nregulators = AXP806_REG_ID_MAX;
+		polyphase_reg = AXP806_DCDC_MODE_CTRL2;
 		break;
 	case AXP809_ID:
 		regulators = axp809_regulators;
@@ -1904,12 +1897,14 @@ static int axp20x_regulator_probe(struct platform_device *pdev)
 	case AXP813_ID:
 		regulators = axp813_regulators;
 		nregulators = AXP813_REG_ID_MAX;
+		polyphase_reg = AXP803_POLYPHASE_CTRL;
 		drivevbus = of_property_read_bool(pdev->dev.parent->of_node,
 						  "x-powers,drive-vbus-en");
 		break;
 	case AXP15060_ID:
 		regulators = axp15060_regulators;
 		nregulators = AXP15060_REG_ID_MAX;
+		polyphase_reg = AXP15060_DCDC_MODE_CTRL1;
 		break;
 	default:
 		dev_err(&pdev->dev, "Unsupported AXP variant: %d\n",
@@ -1917,6 +1912,13 @@ static int axp20x_regulator_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
+	if (polyphase_reg >= 0) {
+		ret = regmap_read(axp20x->regmap, polyphase_reg, &polyphase);
+		if (ret)
+			return dev_err_probe(&pdev->dev, ret,
+					     "Failed to read polyphase configuration\n");
+	}
+
 	/* This only sets the dcdc freq. Ignore any errors */
 	axp20x_regulator_parse_dt(pdev);
 
@@ -1929,7 +1931,7 @@ static int axp20x_regulator_probe(struct platform_device *pdev)
 		 * skip it, as its controls are bound to the master
 		 * regulator and won't work.
 		 */
-		if (axp20x_is_polyphase_slave(axp20x, i))
+		if (axp20x_is_polyphase_slave(axp20x, i, polyphase))
 			continue;
 
 		/* Support for AXP813's FLDO3 is not implemented */

