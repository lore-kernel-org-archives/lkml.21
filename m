Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607277;
	b=lKck9CWwQ/o/zz9F4oUWNjU1ZIFBt/yF4vPuiP5igO/AXvzxffCU+YzYDTDIT81r3PU7
	 hrlGsoRAYfw2FdX+sm063EbPkv2JFqyn38QSosYSFhKjR27Om7GyFNTa3CQ1g9xBO2i44
	 cpPog6/kuGAPGPR4h5BQTpA3wCM00t+kRmAXVLNYFUqKA/dKRgDwL3vbClOrFd0g4yS6l
	 1vYwXbswX6gd5ONHuU6mHXp+beximziZ6CowC8fof1+P8Pn7v/cn6D4W5RTuCXazByohG
	 bJZ4n313XdfAQvCYk7gpsjkeUPQhp8d90e9rs79GL7vZC14nBz0lhcOgGdvmFksa4Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WFQUDe40SvbAwDFONOFvurzgx66b9r2CS8c5AHPQz2o=;
	b=5gf8YAfdr/1OlG2u7wemGfD4PmWUbsUSxiGBiUUWAzRKhyhU3fvxSbAXCxsmY58yQTv1
	 RGl//C3KDFyWrzH38rs/hQho6XEliUms0LLsX/D1sCk6H39mjUKxCTBxMaM0LD2F0A6DO
	 hmSk1Zy/hWJoK71Vimh3tN5JlWCNfuTozRM/2JOsVhGIC0srS2JgVmjvdC71saECchBlu
	 YRpj3bFjgsHRMJLF0ZQFWUDzjHfLrR3bSjFqAC/by0cOSB8YUvKtc8bTX/K++iyyEml0f
	 Ve9F4Bcli3LqE/xHIKWZt/Cah80GNGigJrTcMsXe3fVm2poWs31p+cmaNm7MY1g2zKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8UgHADS;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBCF606A68C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBCF606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8UgHADS
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f52b18e6d0so10345845ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607265; x=1798212065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WFQUDe40SvbAwDFONOFvurzgx66b9r2CS8c5AHPQz2o=;
        b=p8UgHADS3/6S7Emn1Ws4vYc6DGf+tyop2cchv0WT/4u08tiK1Tc2dkpA3wsswdCpnG
         I2pOF9rm9LIMTy6vLmOX8BZ4nWwD6ihCp248/1nt6uBK8XsSh84JX4rsqQt+EGvVGorX
         UiAgSnT/VeCjKzlb2TaRy+GNMrjnv2cRPzBn2DKUe03otdkzWPNXCrHY65qCXtIYNW2u
         2LMQA0eJPUOQ1xuZF8O9v8/m6t3UW0LgMTyR1HlSkeiJLQ4aRxNZnHyjWMvW/tck/rdd
         OXjuos3P+7ACeixc+n4UNJCa7e1jfNlh9IVpMA8EhbEh8nLVTJFtjAXfo9zKqW3WxLlr
         livg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607265; x=1798212065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WFQUDe40SvbAwDFONOFvurzgx66b9r2CS8c5AHPQz2o=;
        b=yTQgX5Qkl9vZBrXXrSb4AfhuYCCxyG4WlM5Ps812VJLaV+sd9MUWaFaBYXXk9xEcJN
         uuGkPcuz9eWeI7JUscWl58plnkfcBGLNc/XVdShEPc7kF70swUfFZpFeWLILiEtZ2soP
         fNjUjkRlIAFZBDcn8HM0Py8yIKMfxwUyrDqqOyRmZ+IT9bzDX2Z9tfylRYfHgrKFnW93
         3NCCGvufNVyH6vPvSLGsrYCZ7ZJqtt3/o035rhe5GcSLcqAkH7LoASZ4X/EI4O/evcjY
         2wqZxn0v6yCtrAuFEFYvl5JdB5UUHyGEgUNJsgMjFGqt96uWPkQ/vGeFyxetT4AMbRgR
         ewrw==
X-Forwarded-Encrypted: i=1; AL+hErHnyl13aXD8Fg3iC0JZnfRTy9KExZ2YGDUyle+V9VXTidMej7fo3LHmdZDX4odL3MtUx9NUq7uZIcGwwnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOXvCOBorWWmDxQcXBi/BRceG2m7WDzkClyPn9sHc1jThBHkPe
	CECt7jrLxLnZZLPtAruG8APGwj/K14+qPunADkXDs4FcpXHvjuUJS7Gp5VeR8JkPWjwjDA==
X-Gm-Gg: AZFdTZf2iWBr3lFKimjZywJXEMpRTQfpi3ZSIjxlwg0EaMwjC77l9eITJTjygdTghgN
	jphMJAh6ZuXTzBSP8km0HnTGDnttxsohGjQDl/I9IdAGj8cnJNfv9LjUYc41v/IWEEhHDYAY6bH
	qU2qmDDYtcP/AZhzTT3XZzlukD7BkdQkK7ByYtmJHX3Ozsas14jEFk3b0O1jEb219T/GHYNkTDe
	24LfXhIaZfH0ZDmSoxwAXzLkaWzKF/oOaArAZk0qs3lKo3US4pCmtTigOpE6dW4xZ9VdAEOS2DW
	duEcVOx+rmDr3V/KkISwlqxFLMeUJuVt/AZokj8KGbFDqgN3YfwSWFkBufC6EIP15UPUFW4N+/t
	D6YXCXNbPXWAZLn7cWmJtCJWqmt5+ygmYkW8xPiYVVmCmqo18MCwtEYeyG9iwY8bmKuPm20U6ae
	4c6S3xZhR1FmHDaasXFdrFRg4LEAv8mofsgB6ZdJgpRf45MJlbHr+QkyG6sY+icFY4UqsXl+wuY
	PhuNB8wSfZ2PmIfivkLz6qJJ0li4wZyNeI6cgucZHigP9c95rBt23SqydiD5KEmBYc0sDbEZolK
	4bC+XGUkgocLVMOgNw3KKecrTTyDyPc+D5WjQSHl2iSPrweu36FqVOYZ/bWK68FlWfU15q1xE9C
	Uk51YdXvQcU2W/rF48aZ8fjbBUmj+55oGl7Zbe1lO+wVclT6jURjCiAUJsmsiUFCt41qKueRviq
	o=
X-Received: by 2002:a17:902:e551:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f5492c0588mr50521415ad.55.1797607265342;
        Fri, 18 Dec 2026 07:21:05 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:04 -0800 (PST)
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
Subject: [PATCH v4 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
Date: Fri, 18 Dec 2026 23:20:19 +0800
Message-ID: <20261218152022.13561-6-jerrysteve1101@gmail.com>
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

The SC8886 OTG voltage DAC is 12 bits at 8 mV per LSB in bits [13:2],
with a DC offset selected by the OTG_RANGE_LOW bit (ChargeOption3[2]):
3.00-19.52 V at a 0 V offset with the bit set, or 4.28-20.80 V at a
1.28 V offset with it cleared. The SC8886S uses the same DAC with wider
ranges: 3.00-22.72 V and 4.28-24.00 V. The BQ25703A supports a single
4480-20800 mV range instead.

Add a two-range voltage getter and a selector-based setter, plus a
matching regulator description for each part. The hardware ignores
out-of-range DAC commands, including the 0x00 reset value, so the getter
returns -ENOTRECOVERABLE for such codes to let the core program the DT
constraints at probe.

The setter keeps the current range while the requested voltage fits in
it, and orders the range and DAC writes so the intermediate output is
1.28 V below the old output when moving to the low range, or 1.28 V
below the new target when moving to the high range, avoiding overshoot.
The two registers are written separately, so a range change while OTG is
enabled would otherwise step the output by the 1.28 V offset. Restore
the first write if the second one fails.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 214 +++++++++++++++++++++++++-
 1 file changed, 213 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index 577b277efd7f..a1876a355aa6 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -18,6 +18,8 @@ struct bq257xx_reg_data {
 	struct regulator_dev *bq257xx_reg;
 	struct gpio_desc *otg_en_gpio;
 	struct regulator_desc desc;
+	/* Highest voltage the OTG low range can produce */
+	unsigned int otg_low_max_uv;
 };
 
 static int bq25703_vbus_get_cur_limit(struct regulator_dev *rdev)
@@ -73,6 +75,153 @@ static int bq25703_vbus_disable(struct regulator_dev *rdev)
 	return regulator_disable_regmap(rdev);
 }
 
+/*
+ * The SC8886/SC8886S OTG voltage DAC has an extra range-select bit:
+ * depending on it, the programmed value either maps directly to the output
+ * voltage or is offset by a fixed DC voltage. The setter translates the
+ * regulator selector to the DAC field; the getter returns the actual output
+ * voltage.
+ */
+static int sc8886_vbus_get_voltage(struct regulator_dev *rdev)
+{
+	struct bq257xx_reg_data *pdata = rdev_get_drvdata(rdev);
+	struct regmap *regmap = rdev_get_regmap(rdev);
+	unsigned int field, option3;
+	int ret;
+
+	ret = regmap_read(regmap, BQ25703_OTG_VOLT, &field);
+	if (ret)
+		return ret;
+	field = FIELD_GET(SC8886_OTG_VOLT_MASK, field);
+
+	/*
+	 * The hardware ignores out-of-range DAC commands, including the
+	 * 0x00 reset value. Both ranges use the same valid field window
+	 * because the offset shifts the output voltage, not the code range.
+	 */
+	if (field < SC8886_OTG_VOLT_MIN_UV / SC8886_OTG_VOLT_STEP_UV ||
+	    field > pdata->otg_low_max_uv / SC8886_OTG_VOLT_STEP_UV)
+		return -ENOTRECOVERABLE;
+
+	ret = regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &option3);
+	if (ret)
+		return ret;
+
+	/*
+	 * The low range stores the voltage directly in DAC steps; the high
+	 * range stores it relative to the fixed offset.
+	 */
+	if (option3 & SC8886_OTG_RANGE_LOW)
+		return field * SC8886_OTG_VOLT_STEP_UV;
+
+	return SC8886_OTG_VOLT_OFFSET_UV +
+	       field * SC8886_OTG_VOLT_STEP_UV;
+}
+
+static int sc8886_vbus_set_voltage_sel(struct regulator_dev *rdev,
+				       unsigned int sel)
+{
+	struct bq257xx_reg_data *pdata = rdev_get_drvdata(rdev);
+	struct regmap *regmap = rdev_get_regmap(rdev);
+	unsigned int vout_mv, option3, old_field, field;
+	bool low_range, new_low_range;
+	int ret;
+
+	vout_mv = SC8886_OTG_VOLT_MIN_UV / 1000 +
+		  sel * (SC8886_OTG_VOLT_STEP_UV / 1000);
+
+	ret = regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &option3);
+	if (ret)
+		return ret;
+	ret = regmap_read(regmap, BQ25703_OTG_VOLT, &old_field);
+	if (ret)
+		return ret;
+	old_field = FIELD_GET(SC8886_OTG_VOLT_MASK, old_field);
+	low_range = !!(option3 & SC8886_OTG_RANGE_LOW);
+
+	/*
+	 * Keep the current range whenever it can produce the requested
+	 * voltage: the ranges overlap between SC8886_OTG_VOLT_MIN_UV +
+	 * SC8886_OTG_VOLT_OFFSET_UV and the low range maximum, and changing
+	 * the range while OTG is enabled makes the output jump by the
+	 * SC8886_OTG_VOLT_OFFSET_UV offset.
+	 */
+	if (vout_mv > pdata->otg_low_max_uv / 1000)
+		new_low_range = false;
+	else if (vout_mv < (SC8886_OTG_VOLT_MIN_UV +
+			    SC8886_OTG_VOLT_OFFSET_UV) / 1000)
+		new_low_range = true;
+	else
+		new_low_range = low_range;
+
+	if (new_low_range)
+		field = vout_mv / (SC8886_OTG_VOLT_STEP_UV / 1000);
+	else
+		field = (vout_mv - SC8886_OTG_VOLT_OFFSET_UV / 1000) /
+			(SC8886_OTG_VOLT_STEP_UV / 1000);
+
+	if (new_low_range == low_range) {
+		if (field == old_field)
+			return 0;
+
+		return regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+					  SC8886_OTG_VOLT_MASK,
+					  FIELD_PREP(SC8886_OTG_VOLT_MASK,
+						     field));
+	}
+
+	if (!new_low_range) {
+		/*
+		 * Moving to the high range: write the DAC first so the
+		 * intermediate voltage is 1.28 V below the target instead of
+		 * 1.28 V above the old output.
+		 */
+		ret = regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+					 SC8886_OTG_VOLT_MASK,
+					 FIELD_PREP(SC8886_OTG_VOLT_MASK,
+						    field));
+		if (ret)
+			return ret;
+
+		ret = regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+					 SC8886_OTG_RANGE_LOW, 0);
+		if (ret)
+			goto restore_field;
+
+		return 0;
+	}
+
+	/*
+	 * Moving to the low range: change the range bit first so the
+	 * intermediate voltage is 1.28 V below the old output instead of
+	 * 1.28 V above the target.
+	 */
+	ret = regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+				 SC8886_OTG_RANGE_LOW,
+				 SC8886_OTG_RANGE_LOW);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+				 SC8886_OTG_VOLT_MASK,
+				 FIELD_PREP(SC8886_OTG_VOLT_MASK, field));
+	if (ret)
+		goto restore_range;
+
+	return 0;
+
+restore_range:
+	regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+			   SC8886_OTG_RANGE_LOW, 0);
+	return ret;
+
+restore_field:
+	regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+			   SC8886_OTG_VOLT_MASK,
+			   FIELD_PREP(SC8886_OTG_VOLT_MASK, old_field));
+	return ret;
+}
+
 static const struct regulator_ops bq25703_vbus_ops = {
 	.enable = bq25703_vbus_enable,
 	.disable = bq25703_vbus_disable,
@@ -102,6 +251,53 @@ static const struct regulator_desc bq25703_vbus_desc = {
 	.vsel_mask = BQ25703_OTG_VOLT_MASK,
 };
 
+static const struct regulator_ops sc8886_vbus_ops = {
+	.enable = bq25703_vbus_enable,
+	.disable = bq25703_vbus_disable,
+	.is_enabled = regulator_is_enabled_regmap,
+	.list_voltage = regulator_list_voltage_linear,
+	.get_voltage = sc8886_vbus_get_voltage,
+	.set_voltage_sel = sc8886_vbus_set_voltage_sel,
+	.get_current_limit = bq25703_vbus_get_cur_limit,
+	.set_current_limit = bq25703_vbus_set_cur_limit,
+};
+
+static const struct regulator_desc sc8886_vbus_desc = {
+	.name = "vbus",
+	.of_match = of_match_ptr("vbus"),
+	.regulators_node = of_match_ptr("regulators"),
+	.type = REGULATOR_VOLTAGE,
+	.owner = THIS_MODULE,
+	.ops = &sc8886_vbus_ops,
+	.min_uV = SC8886_OTG_VOLT_MIN_UV,
+	.uV_step = SC8886_OTG_VOLT_STEP_UV,
+	.n_voltages = SC8886_OTG_VOLT_NUM_VOLT,
+	.enable_mask = BQ25703_EN_OTG_MASK,
+	.enable_reg = BQ25703_CHARGE_OPTION_3,
+	.enable_val = BQ25703_EN_OTG_MASK,
+	.disable_val = 0,
+	.vsel_reg = BQ25703_OTG_VOLT,
+	.vsel_mask = SC8886_OTG_VOLT_MASK,
+};
+
+static const struct regulator_desc sc8886s_vbus_desc = {
+	.name = "vbus",
+	.of_match = of_match_ptr("vbus"),
+	.regulators_node = of_match_ptr("regulators"),
+	.type = REGULATOR_VOLTAGE,
+	.owner = THIS_MODULE,
+	.ops = &sc8886_vbus_ops,
+	.min_uV = SC8886_OTG_VOLT_MIN_UV,
+	.uV_step = SC8886_OTG_VOLT_STEP_UV,
+	.n_voltages = SC8886S_OTG_VOLT_NUM_VOLT,
+	.enable_mask = BQ25703_EN_OTG_MASK,
+	.enable_reg = BQ25703_CHARGE_OPTION_3,
+	.enable_val = BQ25703_EN_OTG_MASK,
+	.disable_val = 0,
+	.vsel_reg = BQ25703_OTG_VOLT,
+	.vsel_mask = SC8886_OTG_VOLT_MASK,
+};
+
 /* Get optional GPIO for OTG regulator enable. */
 static void bq257xx_reg_dt_parse_gpio(struct platform_device *pdev)
 {
@@ -142,6 +338,7 @@ static void bq257xx_reg_dt_parse_gpio(struct platform_device *pdev)
 static int bq257xx_regulator_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	struct bq257xx_device *bq = dev_get_drvdata(pdev->dev.parent);
 	struct bq257xx_reg_data *pdata;
 	struct regulator_config cfg = {};
 
@@ -151,7 +348,22 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	if (!pdata)
 		return -ENOMEM;
 
-	pdata->desc = bq25703_vbus_desc;
+	switch (bq->type) {
+	case BQ25703A:
+	case BQ25792:
+		pdata->desc = bq25703_vbus_desc;
+		break;
+	case SC8886:
+		pdata->desc = sc8886_vbus_desc;
+		pdata->otg_low_max_uv = SC8886_OTG_VOLT_LOW_MAX_UV;
+		break;
+	case SC8886S:
+		pdata->desc = sc8886s_vbus_desc;
+		pdata->otg_low_max_uv = SC8886S_OTG_VOLT_LOW_MAX_UV;
+		break;
+	default:
+		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
+	}
 
 	platform_set_drvdata(pdev, pdata);
 	bq257xx_reg_dt_parse_gpio(pdev);
