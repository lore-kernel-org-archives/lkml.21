Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790387;
	b=1Rmv1We/2fYt22lvW02DIHRB0R3MVmh0qR4RnXnixW6/5Edx6IDJ/I3oe7se9xldV8bE
	 qHWrapf/VF7OYvM8Bk06MrapkfJhu2zeh3uSpoLai1f56pViqqPLSwcPXi642Djm91dq1
	 64LTC7ig0dlJUd+tU+TGfLmb5fYjOUgbPnU4Y+USqbFVRxzdBO5Tmh2ubHB6JzNIUJaxP
	 EBDHTNPnprUZi+UzRvJjVazGduHB5bEeTg+bciWQ2Iw0U3YjhiWXqssAdL9N29GPtE+IU
	 scof9giXKchn8H7vRkCDDwaz+Lz+94KG5euoJMdnJaG5usNfcj1xVC5l2MgErmLvZjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PgzZsAKfBWRjAFrygND+28ippvSbng55TBEoJdse+SE=;
	b=488H2SB7knAbMIAk4xlrGGMfHC2cFRS79tZdL+tqC3tBLTTqcESa6qchNtFUjLYLvDDV
	 g26X70kDxGQPLHlcU10PWs4wt0fWZsw9pi7k+HryPLY/54SsD/GkgzJZ/C140tdTVvMlU
	 YuWLBBO9uZGcBPDntVC4s3dgtuQNVFEHVEY0domjyACuICXNZtmkKQgbkRpZZDyYtDwLV
	 Io4fqMVnuV3+HtWS0WFTM1dTbyac1psK1NEBN8chjDSLEemiFpf/t+7d2HnaOm7+/Nu4x
	 Ew22V1SbA/XfmrAdzTAynF353I6XYfpTJ8V6fQBYm2khKbOKsT1eqfpNpoJ90xzxJ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e31jRY9O;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FCF606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 07:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6FCF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e31jRY9O
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c5a63083acso6579337e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790384; x=1799395184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PgzZsAKfBWRjAFrygND+28ippvSbng55TBEoJdse+SE=;
        b=e31jRY9OgHxq9aBEGskcxaDhcjDdqJ5AlYUNSolE1ptWAm5JIIB29D+mAqhAEaf3Vq
         Y4yz2n37UHwYFbHuauEXhhpZCXreT41Rg5WNYH7yn97CTfdpC3773HJ+Pq4vlrFY1BMZ
         Avc/XB2T7GAs5kPd06aQOo05/gZYbBsAbp7VJjbwEa7Nqomny+tIyT2H1jN2T2IkBaPz
         V2jWBnGOMkR0rQFP70apq/sMUe4fvtWSVNnWod6kHvTiz3f6CWdJ232Y0A+PwdbzUIzF
         y4iFhRLhZN4G02UkztPS51p5D7OsbNfrVUjgKFgpt0t5P7lnWX4Bp/V6ar17+SaZZ7KJ
         raXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790384; x=1799395184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PgzZsAKfBWRjAFrygND+28ippvSbng55TBEoJdse+SE=;
        b=qKr50Bb0MjaUFWTMwgQuFXpz5OfwxWWa6LNGJmNeEQlqC0+yGODIg8AhGq2Dn1uLG9
         kP6sozCH+CsW1H3kUUyy9D84Tsj5Z7jL+qQvEPBPfi+WPo9Q+ykcQ65IY0fAJKCcKMHf
         DYCKQaE5pZqOSVX0OAzDUGRHEleyzrwqbCdWssaOwSovJkLo6l2uwNJCAn7l0TD1KV93
         t6x+vZxAwYQupiDpwFM0J+4gkE0iVkuI47p4KYHgujRyZha8U8e7De5SFKrosM7ACDNe
         c8AdfK0I+CN2JKwT4V1aK7JFBNN8JmJIvUt3v77AytM6iacq3NdbSyMqTnef06FSnGVf
         eCvQ==
X-Forwarded-Encrypted: i=1; AL+hErHn5HXRZEkRflAm05xl+/EEID1KkF5pTxN0tXmdvP3L7e0WzLjxwX+O9Qy8r1A+RyrTn92YKirdlNb19jU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaV/RKYZP/U99t4z9PkjceUQV6i2FsJ8j4SM4XiJpnBFMx48Fz
	+w2QYDtVqnomHIcTyDZbhCFOlZP2Bv2F4Ak7qehxtJgJ82CqWX+QHPZNJTf9Phhy3xyHhQ==
X-Gm-Gg: AZFdTZdAfhUh6Hj430OycjhkEzOIqkNuePBCf4x4shmhatm7nlmMCV3/rYcTRl3q+Hb
	Qxq8RZx+Fsnmat6IWPGg9vmJLJDpAzg2PPV5TXGh5/d33iCz0AyQZ9S2uMjjXxtj79sCyxRsl7V
	8XTb81D8EREGY0nbqkHA7uVgizG+MLhznBScxZsXqMbGIambxZus5oQd5XCTfcDPPNkiCQjoGhL
	pJPXxCdReV1TZCG7iO8GqXfZQ6dz/oHe8h729xtwnd9kTLPOpYQ6acO3IDA7MERJ2wZDvsBl94k
	cTCcqbQuZNkO3XPYr4cupXTjtzIvRj96BxRT/n3YtgjIu7NPbQIyPK2AUljlQPdFvbIyyX4FU7t
	YywkFLMQ3e5lBlS5tVeVfJ9wo4LYO11H8+EQw22M6dC9J8H1fOH08mrxP6iY6A1bmfGinhTGkiD
	L1N4yr7xFc1ez8mrWUWrPBG0bEKmqrsuWWCIc+S/bPdsyc5I+AGydiLafq+L0FLMBpmVBo6ADzx
	AdBtG70XAwZgQcGQI7IRh93btJ/9j9+wCITAcBHjCvmwt7GioTTCY2HB6SU5m6I1oEM931Sxij3
	H0pNnmJIxZgVZJimDMd/EsgQLHE/8lrKz3uxR39wP0MtF+R3+4E=
X-Received: by 2002:a05:6512:4207:b0:5c5:ac2e:df1 with SMTP id 2adb3069b0e04-5c5ac2e11cbmr5719454e87.17.1798790384451;
        Thu, 31 Dec 2026 23:59:44 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:59:44 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: rt5033_charger: report charger property read errors
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.324-1-liu1298662399@gmail.com>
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

RT5033 charger property helpers do not check I2C read errors for
status, charge type, current limit or charge voltage. They can use an
uninitialized register value while get_property() returns success.

Return each read error through get_property() instead of reporting a
value from the failed transfer.

AI helped review and draft the changes. QEMU injected read errors into
get_property() without charger hardware.

Fixes: b7653853d5b1 ("power: supply: rt5033_charger: Add RT5033 charger device driver")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/power/supply/rt5033_charger.c b/drivers/power/supply/rt5033_charger.c
index 5d5419807970..3dd88bee3116 100644
--- a/drivers/power/supply/rt5033_charger.c
+++ b/drivers/power/supply/rt5033_charger.c
@@ -44,12 +44,14 @@ static int rt5033_get_charger_state(struct rt5033_charger *charger)
 {
 	struct regmap *regmap = charger->regmap;
 	unsigned int reg_data;
-	int state;
+	int state, ret;
 
 	if (!regmap)
 		return POWER_SUPPLY_STATUS_UNKNOWN;
 
-	regmap_read(regmap, RT5033_REG_CHG_STAT, &reg_data);
+	ret = regmap_read(regmap, RT5033_REG_CHG_STAT, &reg_data);
+	if (ret)
+		return ret;
 
 	switch (reg_data & RT5033_CHG_STAT_MASK) {
 	case RT5033_CHG_STAT_DISCHARGING:
@@ -79,9 +81,11 @@ static int rt5033_get_charger_type(struct rt5033_charger *charger)
 {
 	struct regmap *regmap = charger->regmap;
 	unsigned int reg_data;
-	int state;
+	int state, ret;
 
-	regmap_read(regmap, RT5033_REG_CHG_STAT, &reg_data);
+	ret = regmap_read(regmap, RT5033_REG_CHG_STAT, &reg_data);
+	if (ret)
+		return ret;
 
 	switch (reg_data & RT5033_CHG_STAT_TYPE_MASK) {
 	case RT5033_CHG_STAT_TYPE_FAST:
@@ -101,8 +105,11 @@ static int rt5033_get_charger_current_limit(struct rt5033_charger *charger)
 {
 	struct regmap *regmap = charger->regmap;
 	unsigned int state, reg_data, data;
+	int ret;
 
-	regmap_read(regmap, RT5033_REG_CHG_CTRL5, &reg_data);
+	ret = regmap_read(regmap, RT5033_REG_CHG_CTRL5, &reg_data);
+	if (ret)
+		return ret;
 
 	state = (reg_data & RT5033_CHGCTRL5_ICHG_MASK)
 		 >> RT5033_CHGCTRL5_ICHG_SHIFT;
@@ -117,8 +124,11 @@ static int rt5033_get_charger_const_voltage(struct rt5033_charger *charger)
 {
 	struct regmap *regmap = charger->regmap;
 	unsigned int state, reg_data, data;
+	int ret;
 
-	regmap_read(regmap, RT5033_REG_CHG_CTRL2, &reg_data);
+	ret = regmap_read(regmap, RT5033_REG_CHG_CTRL2, &reg_data);
+	if (ret)
+		return ret;
 
 	state = (reg_data & RT5033_CHGCTRL2_CV_MASK)
 		 >> RT5033_CHGCTRL2_CV_SHIFT;
@@ -520,32 +530,36 @@ static int rt5033_charger_get_property(struct power_supply *psy,
 			union power_supply_propval *val)
 {
 	struct rt5033_charger *charger = power_supply_get_drvdata(psy);
+	int result;
 
 	switch (psp) {
 	case POWER_SUPPLY_PROP_STATUS:
-		val->intval = rt5033_get_charger_state(charger);
+		result = rt5033_get_charger_state(charger);
 		break;
 	case POWER_SUPPLY_PROP_CHARGE_TYPE:
-		val->intval = rt5033_get_charger_type(charger);
+		result = rt5033_get_charger_type(charger);
 		break;
 	case POWER_SUPPLY_PROP_CURRENT_MAX:
-		val->intval = rt5033_get_charger_current_limit(charger);
+		result = rt5033_get_charger_current_limit(charger);
 		break;
 	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE:
-		val->intval = rt5033_get_charger_const_voltage(charger);
+		result = rt5033_get_charger_const_voltage(charger);
 		break;
 	case POWER_SUPPLY_PROP_MODEL_NAME:
 		val->strval = RT5033_CHARGER_MODEL;
-		break;
+		return 0;
 	case POWER_SUPPLY_PROP_MANUFACTURER:
 		val->strval = RT5033_MANUFACTURER;
-		break;
+		return 0;
 	case POWER_SUPPLY_PROP_ONLINE:
-		val->intval = charger->online;
+		result = charger->online;
 		break;
 	default:
 		return -EINVAL;
 	}
+	if (result < 0)
+		return result;
+	val->intval = result;
 
 	return 0;
 }

