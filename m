Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914844;
	b=HLmrcEYAmNX4dDlOa+OarVdePajGWrk4RUHbgXLCGSEZ7kXzAr9dicxv8gQLW3XMYcdD
	 Vux1I9qa39+Z0WTpwgky7TCHYwVdKG+ySiyr/awbxmOSj7MAz4M22nbYVj4QUJOHcPRUk
	 nf/NCGKq7drep9m2k//iBwvOHlk0cm9X68i0T25sLFcGQmKpObuES+haf70MEsbWQXalb
	 34GwsWbGvbIbIJRidBBWGzxrxate9Gfsz/Uaqol8YcCTEAkTfYi2kOy0MbW4e2ju6Boy2
	 NGj+ASx5uy47F0mkMF5nn3kQ7IZQJi1UoyR3CJFSWvlOpeBGZJyK7v5S1iVmjVr0obQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IfyYNTYCd4R+tUTfm0kwF26j9N1Ixx1LFsmV6awtXuE=;
	b=tlxF7QfoqxVSx7roHS5APXsay7ej/yeAzRxjM1tFjQ1shBr3MhuuGxwcW7NyI6KdQ+XJ
	 1XAza3mLKrChInaP5PTpHD7F3n0OVt3qhHqKVZXZ5ITrQtQCbeMIygoAXNcERtpzZoULR
	 5VrmsZ3/qxqkdyjZ77gZ70ELUmu7Hhm+gDooRCMErBaLqAlrBz+NtR8Z3IW7GgfqaZw+2
	 b/fDDmilmBsSsWrex44U2CnhrmfoPj0j3U16hDJbT98f6b+lkiX8E4TXK/aW/yJDWLlHM
	 F8JgaV5LSbFz4QEVGIoVhN9AI0V5qVvxcMlVlZwdAYHtGjrZXLKnV7IIxiTitUkrFgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWlNXgap;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075AB606A682
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075AB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWlNXgap
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso338688a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914843; x=1797519643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IfyYNTYCd4R+tUTfm0kwF26j9N1Ixx1LFsmV6awtXuE=;
        b=pWlNXgap6rH7KGhLRET3yh/cKFZDy0EQwsa0PMGaNn3gPUDnid5ZXsvyBOBrk9LG+z
         aKmUsmso5Sl3fG1MFyR+lElYDzrxzJrOtoj8vKW4k4K51jJj6F58bU8hZBmkGx+BZesw
         LTeaSIsPEuQ8beJH8BTLiTiNtTVbDGegaanFX8Y0z2VM9jL+2soz8l2zxQ2zi70qp7Xj
         aZULThf1XQHtrR6vVsZlbv+tWbqBmSxEGoa99ej9BdcvZDphCQUq+/YsGAGvjTdE3ldq
         73f0XCcDQR8pGkYwteT243dept4OjOlj1OhYrTJtf8gDK9TUihkgN5mVO/wHmhbC7VHr
         g16w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914843; x=1797519643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IfyYNTYCd4R+tUTfm0kwF26j9N1Ixx1LFsmV6awtXuE=;
        b=wVI9mTz5NEqTs0o/XumjMvmlB1cYueL2EUh5eglhWktxhHoYBdE4Vr/9alLA93vf2W
         cpZGnfSnW8Bm4EMTpXriogk4Bu+LkvciIsRfTnBDdxmM9jr/GGiyvkbJJJcW63Tj1/g7
         gbl+bMRucQDhHPSX78Lv9cTGvOvmb3SWnKTdJWap19nalur4/YC8DtktRH9KHBFDbMfM
         6Dd0clDfnvC/ExrMv+laQKAgWEVdCykfaxknjEoKZJWwGV4w53OooWVVbbOA29+3R4UJ
         vcWtvW4/sIVNJoPMqaRmrwZDt85r0h5oOxPghGhIthwxra2FR+U7cywrCDvYQJ43K+ra
         seVg==
X-Forwarded-Encrypted: i=1; AL+hErFc47quKDwY0ODkVqzxgrlBcR9FRk09VqYrydoa7p68opjatcF18sBrUjJaXSyScDM3bdqxWUkWo/AES+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOeHuQD8rfR7BjSuOCoScf6IQ1BVPBaUOqDaHSV556etmpFXfY
	HvrSEcZ3vCyf2k/PbMGzAT4Af20Mh+ZVeYzjA+V/9NVcxjLudsWjnICO
X-Gm-Gg: AZFdTZdcCJOTEc/3ToCUDUxfzh3sn8vftRRehvzPX6apZVAnolf/og5kJGHUEwvEBSf
	uMR8eubLctIvY2AkVolXpikf7dq03DXHY+9+PlqUKciIEtHYiH/szyWO/9XAPK91wK/GBf30IGu
	p/VUsaqv553a+LLe3894Tc1zbb6/fJTvSVOa3+vEmBsBD/LB4fSo+kxuLhyRVNtI9DtZKXT2EVF
	rGaIWN39uClbdjY/Mn6geLqJFzxwyd1bPJ7NHbr/mqhCL/hIlCFfbiftE/1sU0oj4FJD01t1AfA
	l1zpCWTBawaiciflRt2qDQQaK9w/FMLM9KrEeqF/3ZNqjbzP+NjPjsn/dSyP4nEoe+vqaQGvEA0
	YPStCT4qur5JjWG/smsDnvL7+PoytaMrIcVIOD0cmr19QmErt4s9FSVQsfQU/GMXy1S6mMwJMtu
	EytRsbLkxz8WmPzlZDlxnmXXP4ZXDJCmUHbj8yXxHg6gnWgl6KCT9cYnksmTvXVEIhgLaxoyG0m
	2Vh6gHlJn3SW1jQjfuHYNRTQqS6vNa/EEvt5/ByeUQAkkvDc3xrmbzFq463mkxz1QUwedvhPiBE
	VXEyOEKuTGhwUFDoDOLZ8kNXm1qzAjaxmjivJ3zdDFj/T8iHD4TvHOUYRo4Ccwk6EEJZP9Pjz2+
	bh6Q/4+o+kvIMu69nl8E=
X-Received: by 2002:a17:90a:c2c5:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b86f32e18emr6476305a91.35.1796914843030;
        Thu, 10 Dec 2026 07:00:43 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:42 -0800 (PST)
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
Subject: [PATCH v2 5/8] regulator: bq257xx: Add SC8886S OTG voltage range support
Date: Thu, 10 Dec 2026 23:00:00 +0800
Message-ID: <20261210150003.853955-6-jerrysteve1101@gmail.com>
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

The SC8886S OTG voltage DAC is 12 bits at 8 mV per LSB in bits [13:2],
with a DC offset selected by the OTG_RANGE_LOW bit (ChargeOption3[2]):
3.00-22.72 V at a 0 V offset with the bit set, or 4.28-24.00 V at a
1.28 V offset with it cleared. The BQ25703A supports a single
4480-20800 mV range instead.

Add a two-range voltage getter and a selector-based setter, plus a
matching regulator description.

The setter keeps the current range while the requested voltage fits in
it, and orders the range and DAC writes so the intermediate output stays
below the target. The two registers are written separately, so a range
change while OTG is enabled would otherwise step the output by the
1.28 V offset. Restore the first write if the second one fails.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 176 +++++++++++++++++++++++++-
 1 file changed, 175 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index 02221a822471..aa5ebe3750c9 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -73,6 +73,140 @@ static int bq25703_vbus_disable(struct regulator_dev *rdev)
 	return regulator_disable_regmap(rdev);
 }
 
+/*
+ * The SC8886S OTG voltage DAC has an extra range-select bit: depending on
+ * it, the programmed value either maps directly to the output voltage or is
+ * offset by a fixed DC voltage. The setter translates the regulator selector
+ * to the DAC field; the getter returns the actual output voltage.
+ */
+static int sc8886s_vbus_get_voltage(struct regulator_dev *rdev)
+{
+	struct regmap *regmap = rdev_get_regmap(rdev);
+	unsigned int field, option3;
+	int ret;
+
+	ret = regmap_read(regmap, BQ25703_OTG_VOLT, &field);
+	if (ret)
+		return ret;
+	field = FIELD_GET(SC8886S_OTG_VOLT_MASK, field);
+
+	ret = regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &option3);
+	if (ret)
+		return ret;
+
+	/*
+	 * The low range stores the voltage directly in DAC steps; the high
+	 * range stores it relative to the fixed offset.
+	 */
+	if (option3 & SC8886S_OTG_RANGE_LOW)
+		return field * SC8886S_OTG_VOLT_STEP_UV;
+
+	return SC8886S_OTG_VOLT_OFFSET_UV +
+	       field * SC8886S_OTG_VOLT_STEP_UV;
+}
+
+static int sc8886s_vbus_set_voltage_sel(struct regulator_dev *rdev,
+					unsigned int sel)
+{
+	struct regmap *regmap = rdev_get_regmap(rdev);
+	unsigned int vout_mv, option3, old_field, field;
+	bool low_range, new_low_range;
+	int ret;
+
+	vout_mv = SC8886S_OTG_VOLT_MIN_UV / 1000 +
+		  sel * (SC8886S_OTG_VOLT_STEP_UV / 1000);
+
+	ret = regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &option3);
+	if (ret)
+		return ret;
+	ret = regmap_read(regmap, BQ25703_OTG_VOLT, &old_field);
+	if (ret)
+		return ret;
+	old_field = FIELD_GET(SC8886S_OTG_VOLT_MASK, old_field);
+	low_range = !!(option3 & SC8886S_OTG_RANGE_LOW);
+
+	/*
+	 * Keep the current range whenever it can produce the requested
+	 * voltage: the ranges overlap between SC8886S_OTG_VOLT_MIN_UV +
+	 * SC8886S_OTG_VOLT_OFFSET_UV and SC8886S_OTG_VOLT_LOW_MAX_UV, and
+	 * changing the range while OTG is enabled makes the output jump by
+	 * the SC8886S_OTG_VOLT_OFFSET_UV offset.
+	 */
+	if (vout_mv > SC8886S_OTG_VOLT_LOW_MAX_UV / 1000)
+		new_low_range = false;
+	else if (vout_mv < (SC8886S_OTG_VOLT_MIN_UV +
+			    SC8886S_OTG_VOLT_OFFSET_UV) / 1000)
+		new_low_range = true;
+	else
+		new_low_range = low_range;
+
+	if (new_low_range)
+		field = vout_mv / (SC8886S_OTG_VOLT_STEP_UV / 1000);
+	else
+		field = (vout_mv - SC8886S_OTG_VOLT_OFFSET_UV / 1000) /
+			(SC8886S_OTG_VOLT_STEP_UV / 1000);
+
+	if (new_low_range == low_range) {
+		if (field == old_field)
+			return 0;
+
+		return regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+					  SC8886S_OTG_VOLT_MASK,
+					  FIELD_PREP(SC8886S_OTG_VOLT_MASK,
+						     field));
+	}
+
+	if (!new_low_range) {
+		/*
+		 * Moving to the high range: write the DAC first so the
+		 * intermediate voltage is below the target instead of adding
+		 * the offset to the old value.
+		 */
+		ret = regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+					 SC8886S_OTG_VOLT_MASK,
+					 FIELD_PREP(SC8886S_OTG_VOLT_MASK,
+						    field));
+		if (ret)
+			return ret;
+
+		ret = regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+					 SC8886S_OTG_RANGE_LOW, 0);
+		if (ret)
+			goto restore_field;
+
+		return 0;
+	}
+
+	/*
+	 * Moving to the low range: change the range bit first so the
+	 * intermediate voltage is below the target as well.
+	 */
+	ret = regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+				 SC8886S_OTG_RANGE_LOW,
+				 SC8886S_OTG_RANGE_LOW);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+				 SC8886S_OTG_VOLT_MASK,
+				 FIELD_PREP(SC8886S_OTG_VOLT_MASK, field));
+	if (ret)
+		goto restore_range;
+
+	return 0;
+
+restore_range:
+	regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+			   SC8886S_OTG_RANGE_LOW, 0);
+	return ret;
+
+restore_field:
+	regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+			   SC8886S_OTG_VOLT_MASK,
+			   FIELD_PREP(SC8886S_OTG_VOLT_MASK, old_field));
+	return ret;
+}
+
 static const struct regulator_ops bq25703_vbus_ops = {
 	.enable = bq25703_vbus_enable,
 	.disable = bq25703_vbus_disable,
@@ -102,6 +236,35 @@ static const struct regulator_desc bq25703_vbus_desc = {
 	.vsel_mask = BQ25703_OTG_VOLT_MASK,
 };
 
+static const struct regulator_ops sc8886s_vbus_ops = {
+	.enable = bq25703_vbus_enable,
+	.disable = bq25703_vbus_disable,
+	.is_enabled = regulator_is_enabled_regmap,
+	.list_voltage = regulator_list_voltage_linear,
+	.get_voltage = sc8886s_vbus_get_voltage,
+	.set_voltage_sel = sc8886s_vbus_set_voltage_sel,
+	.get_current_limit = bq25703_vbus_get_cur_limit,
+	.set_current_limit = bq25703_vbus_set_cur_limit,
+};
+
+static const struct regulator_desc sc8886s_vbus_desc = {
+	.name = "vbus",
+	.of_match = of_match_ptr("vbus"),
+	.regulators_node = of_match_ptr("regulators"),
+	.type = REGULATOR_VOLTAGE,
+	.owner = THIS_MODULE,
+	.ops = &sc8886s_vbus_ops,
+	.min_uV = SC8886S_OTG_VOLT_MIN_UV,
+	.uV_step = SC8886S_OTG_VOLT_STEP_UV,
+	.n_voltages = SC8886S_OTG_VOLT_NUM_VOLT,
+	.enable_mask = BQ25703_EN_OTG_MASK,
+	.enable_reg = BQ25703_CHARGE_OPTION_3,
+	.enable_val = BQ25703_EN_OTG_MASK,
+	.disable_val = 0,
+	.vsel_reg = BQ25703_OTG_VOLT,
+	.vsel_mask = SC8886S_OTG_VOLT_MASK,
+};
+
 /* Get optional GPIO for OTG regulator enable. */
 static void bq257xx_reg_dt_parse_gpio(struct platform_device *pdev)
 {
@@ -142,6 +305,7 @@ static void bq257xx_reg_dt_parse_gpio(struct platform_device *pdev)
 static int bq257xx_regulator_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	struct bq257xx_device *bq = dev_get_drvdata(pdev->dev.parent);
 	struct bq257xx_reg_data *pdata;
 	struct regulator_config cfg = {};
 
@@ -151,7 +315,17 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	if (!pdata)
 		return -ENOMEM;
 
-	pdata->desc = bq25703_vbus_desc;
+	switch (bq->type) {
+	case BQ25703A:
+	case BQ25792:
+		pdata->desc = bq25703_vbus_desc;
+		break;
+	case SC8886S:
+		pdata->desc = sc8886s_vbus_desc;
+		break;
+	default:
+		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
+	}
 
 	platform_set_drvdata(pdev, pdata);
 	bq257xx_reg_dt_parse_gpio(pdev);
