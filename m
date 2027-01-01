Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790433;
	b=RlQZgIDNZjwPJk0MwCdPwZ6we/e7ZTjrFKt+tH5PwABrqyHI1B1DMPum0zVDgqJll4Rj
	 fo8eZGQBvTHvqoOR+yigKy4OtEkQ6sY89YCyaKiAmeGZFL61EXM1/U+JpO33fzZCtMvUD
	 0G6Hdbu/VBlS2ePL5C3kFZNtjav5fJ8UmhNB5VYQ2vS+TaJBKwC1QFnEuF+mHmj5DW38b
	 ac4AcdUlAkFAAXVw8JrOByXwKJBAyUTVoPhRpJAIn1R0zE3BOWWfx/3m6BltBdS0jWZlK
	 V4hkbNYpL/K6+Up3z35f2Dz+P7M7DNdQ7WjXdyXcilhwx9T5rZdPCsIkP/BwfCbBuBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3IAVK7np3IQB+CMUaZNKlPYOLRVSXj5YfWr3Is2qCGo=;
	b=kYTbTYXxgcJ+Q5MoSfxXTnSNG9My5HlHX1eEvgyObDGj/7lafMBeJOww13ol3ynrVW43
	 6qoI39VwI/KU1rL0NQKha91ja9ySidhdAy024McaW1go2dmTuIztaaO9CFDb6mKmeLxQi
	 +ZeWCPfsRY7OQzvpSQBz5DazPGvfd/1QIJAanjDPpYe548UYX9twT+3urudiRIv3FsLUq
	 EVMWidPulEmCt/uuxbRlmIRVacWS9XW9yVyQEqasgGAkd2fwW5CCZhnsndLiJZUvXyukK
	 ldjdxN71e6U16DcDPxYoHtgQBbVT3zCrWXo57uwJGCDFSysIHq4gwOxpixoqrAgMnjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mr3vL8bm;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D75606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 08:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D75606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mr3vL8bm
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3cf68dd5a2eso8137171fa.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 00:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790432; x=1799395232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3IAVK7np3IQB+CMUaZNKlPYOLRVSXj5YfWr3Is2qCGo=;
        b=mr3vL8bmgdPacIVZ/ZflDs3jzyKAwiIur+EITwtaDasXdD941/mrEeZ6Y50EvqDoHe
         LwCLdy23/8ShrGU9d2egaeshcUt1siBFrsijvNyD5MYmTStxHn4fuj3po0XH+63m/IXT
         AETSX1wlA7gAtyRD6UxZ2Lo3pNq542nWFy1/tLJNvtD332SEWhVFf/4kphwqENk+MUOZ
         h4wMAw5EkQYjhFP2DrEj/BTLXjMZmIdShVhPx8dTDA6CmRdat+JXaj7wuWyYY+o7BJfq
         StICbuHpMnxwpo5Eiol+pHnzy8aafFHqBRJ88elSgbvu2ixserV1xn6YrzwoRYkMb47f
         WaJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790432; x=1799395232;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IAVK7np3IQB+CMUaZNKlPYOLRVSXj5YfWr3Is2qCGo=;
        b=AX7/jMiAulwZotqHy0zXEwysA2oFrTlbNKIzaChxVVJOOfBAEMgeeCR7kn9YEtFZuO
         6BSb+p5zLb89h+J1QBhDk22bCvjC4tWeyl38WrgXWKyGVIyUIms6XM1XX4YRzVWgLwqp
         qqN/0DS64FRCRUYHGkbH+LP+kHps2w8pviNiRz3SXHPHfmbiK6OuQYpFSLWvIyFMCpFe
         k8SQA08wVDpCC6ExzXU/pmT4yen/whsnU3SdYUGgptIPrWhLypc676hdblP0+uVml9bt
         ikwJhauFK32AonCg+PFcqDTSSXVs0zlpmf/ycvuDi1OGsOsdliDDnYy5of4S8eK4Z8eQ
         asVA==
X-Forwarded-Encrypted: i=1; AL+hErEy/3bqMGpBUllTOJGCbXfG/o69lFgoHzFHBnqEEDE+e4SYtKn/BBRVd5N2cOaMBqD4tQfer4Q6viVA0UY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWu2F6L5L7Ffm+fsYLkxR2wZsG7J9pdKlFZTXm+RjccnSTZXgb
	ODVzLcOA2iibvbmcjGlc1fjCmZebKcQEvbKpGUQ279NqbeFcXyq6cLax
X-Gm-Gg: AZFdTZf5oo5Oi1+RbFdBNYR/62eOH8F8k8JG/ZhtdIMIY9k5LfBl+T0qCF4I9m6ckwy
	Z6msloIF6DpJheOObJIFbuxh6aDhiSUO7/T/vZQ6sfJ2wzV6VqlHcON84dMAQZMDahO4btp1ztZ
	fglv8O8z6CYLLALL61t7J5ILbtd09R/k9dnBeG+7T4OeWoVsha8Y/l3c8t/zW6mXVWPKcC897hp
	WXeQVyKj56wR3vA9ZY9cDVJjEUznEv2/WM9DOK2WroT/NLOL0sji+YImw7Clb2gCklnxXgCuuTG
	qX0WtGqqK0CYJ5FGPKOVEe37Aa2Cq7+VctAH2hzsVPE87xjV7NI3a8Z6WGT4ux9TNw+5JlKIx1F
	hOY33yUrh75+uwtMMgO+sCQXvVdH/1dWFE3hi4cOmNLfyfcwCziheAOJi/j3poQFX1yyNaegYR6
	qX0pSI/r8IbW4mcPql1lVlpfVXf1orcoiqfxa7hP44n8tbIHCL9PJy9jNHlHTXErK3q1fKc4NPP
	H3MuJUb5yXtPJ22azC8xAx0G+D4cXmKRHBYY8AV/Fhi80s9x8VgHUO0enmgAYYEPXRwIyl08vib
	/dvWHTV75NFzsMRBg+51EMTJnbQFMM7aJxLCN4nJeq0npm6tlT1u
X-Received: by 2002:a2e:be06:0:b0:3c3:ec5a:60e9 with SMTP id 38308e7fff4ca-3c3ec5a62c8mr61755941fa.19.1798790431488;
        Fri, 01 Jan 2027 00:00:31 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:00:31 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: max77705: Propagate charger property read errors
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.380-1-liu1298662399@gmail.com>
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

Several MAX77705 charger getters use register values after an
I2C read fails. The property callback can then report battery
presence, charge state, current or voltage from undefined data.

Check the nine affected reads and return their errors before using
the output values. The in-tree StarQLTechn device tree enables this
charger.

AI helped review and draft the changes. QEMU fault injection covered
get_property(); no MAX77705 board was tested.

Fixes: a6a494c8e3ce ("power: supply: max77705: Add charger driver for Maxim 77705")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/power/supply/max77705_charger.c b/drivers/power/supply/max77705_charger.c
index f9878358e53d..760c7a597221 100644
--- a/drivers/power/supply/max77705_charger.c
+++ b/drivers/power/supply/max77705_charger.c
@@ -153,12 +153,17 @@ static int max77705_check_battery(struct max77705_charger_data *chg, int *val)
 	unsigned int reg_data;
 	unsigned int reg_data2;
 	struct regmap *regmap = chg->regmap;
+	int ret;
 
-	regmap_read(regmap, MAX77705_CHG_REG_INT_OK, &reg_data);
+	ret = regmap_read(regmap, MAX77705_CHG_REG_INT_OK, &reg_data);
+	if (ret)
+		return ret;
 
 	dev_dbg(chg->dev, "CHG_INT_OK(0x%x)\n", reg_data);
 
-	regmap_read(regmap, MAX77705_CHG_REG_DETAILS_00, &reg_data2);
+	ret = regmap_read(regmap, MAX77705_CHG_REG_DETAILS_00, &reg_data2);
+	if (ret)
+		return ret;
 
 	dev_dbg(chg->dev, "CHG_DETAILS00(0x%x)\n", reg_data2);
 
@@ -174,14 +179,19 @@ static int max77705_get_charge_type(struct max77705_charger_data *chg, int *val)
 {
 	struct regmap *regmap = chg->regmap;
 	unsigned int reg_data, chg_en;
+	int ret;
 
-	regmap_field_read(chg->rfield[MAX77705_CHG_EN], &chg_en);
+	ret = regmap_field_read(chg->rfield[MAX77705_CHG_EN], &chg_en);
+	if (ret)
+		return ret;
 	if (!chg_en) {
 		*val = POWER_SUPPLY_CHARGE_TYPE_NONE;
 		return 0;
 	}
 
-	regmap_read(regmap, MAX77705_CHG_REG_DETAILS_01, &reg_data);
+	ret = regmap_read(regmap, MAX77705_CHG_REG_DETAILS_01, &reg_data);
+	if (ret)
+		return ret;
 	reg_data &= MAX77705_CHG_DTLS;
 
 	switch (reg_data) {
@@ -202,14 +212,19 @@ static int max77705_get_status(struct max77705_charger_data *chg, int *val)
 {
 	struct regmap *regmap = chg->regmap;
 	unsigned int reg_data, chg_en;
+	int ret;
 
-	regmap_field_read(chg->rfield[MAX77705_CHG_EN], &chg_en);
+	ret = regmap_field_read(chg->rfield[MAX77705_CHG_EN], &chg_en);
+	if (ret)
+		return ret;
 	if (!chg_en) {
 		*val = POWER_SUPPLY_CHARGE_TYPE_NONE;
 		return 0;
 	}
 
-	regmap_read(regmap, MAX77705_CHG_REG_DETAILS_01, &reg_data);
+	ret = regmap_read(regmap, MAX77705_CHG_REG_DETAILS_01, &reg_data);
+	if (ret)
+		return ret;
 	reg_data &= MAX77705_CHG_DTLS;
 
 	switch (reg_data) {
@@ -337,8 +352,11 @@ static int max77705_get_input_current(struct max77705_charger_data *chg,
 {
 	unsigned int reg_data;
 	int get_current = 0;
+	int ret;
 
-	regmap_field_read(chg->rfield[MAX77705_CHG_CHGIN_LIM], &reg_data);
+	ret = regmap_field_read(chg->rfield[MAX77705_CHG_CHGIN_LIM], &reg_data);
+	if (ret)
+		return ret;
 
 	if (reg_data <= 3)
 		get_current = MAX77705_CURRENT_CHGIN_MIN;
@@ -354,8 +372,11 @@ static int max77705_get_charge_current(struct max77705_charger_data *chg,
 					int *val)
 {
 	unsigned int reg_data;
+	int ret;
 
-	regmap_field_read(chg->rfield[MAX77705_CHG_CC_LIM], &reg_data);
+	ret = regmap_field_read(chg->rfield[MAX77705_CHG_CC_LIM], &reg_data);
+	if (ret)
+		return ret;
 
 	*val = reg_data <= 0x2 ? MAX77705_CURRENT_CHGIN_MIN : reg_data * MAX77705_CURRENT_CHG_STEP;
 
@@ -382,8 +403,11 @@ static int max77705_get_float_voltage(struct max77705_charger_data *chg,
 {
 	unsigned int reg_data = 0;
 	int voltage_mv;
+	int ret;
 
-	regmap_field_read(chg->rfield[MAX77705_CHG_CV_PRM], &reg_data);
+	ret = regmap_field_read(chg->rfield[MAX77705_CHG_CV_PRM], &reg_data);
+	if (ret)
+		return ret;
 	voltage_mv = reg_data <= 0x04 ? reg_data * 50 + 4000 :
 					(reg_data - 4) * 10 + 4200;
 	*val = voltage_mv * 1000;

