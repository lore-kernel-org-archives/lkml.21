Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690278;
	b=aC7TFawTmzzfb6U+uEGt5vw/dNVAuegB52iDKhUf8H7gGGq7el7ewuWNFnu5EgIZpBFn
	 tlTVrnUa0p4Ar9TLRq9rsPjSPsbz435Q/xs0m2fnL/cbfmj/4KqyGWXW/Y6GOTGgYf9BA
	 s1z5YUuKujaLLHpKuT/UCSDkOuUwu92NCR2mnApKcPPZAvXca1ujZZ75BeVQmgG0V5V4a
	 wmJVM4pESWoL+Qg3fJRU92sE0K3MkpsKbHtgFMTcTj9Ox61bukAxZM4Zie1cRM1/0jEAf
	 FFISVp3YxACI3qy/TuQIKAoHvY6UOP+zGRSEHvcfsTB8M0Xzeh8ZfsTANVTodpcv3hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TkdynoazTWwOVXlK6AmcVb/Jt5Ll7sAJF1MUOeOr3GM=;
	b=pk7k2Fx2653AOG/x5TirskNLxRUWcKsQqJ3sMaYX4NUI6rdRx+k6s20ETXvLlgR9z+G8
	 6Q1KCWimyPXl2q3FSpXgf0C99jIYaVU92B6Mj14w5ZREnTCLeeStdjc+OIJzqyF9uQQlo
	 G7rDGVfMJO2wNYkP/k68GipF+Sf/4eImH2SYGMZBQeBHnlauFvPxv6+GL96kmKrTPrWsA
	 jPRFK+4UUqNCaN4xW0tUNxfRCxuS1HL1z/Jan4y712oz7o89Ed2YOsqNPo1yxmW8MEAyC
	 DPhlnUy5QegIE/pJD/NU6OPuo9AoY1UTKbx1kuVyXs/SXlEZCI8yo3kspGcs/tQrSRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iu27cgWI;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B97A606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B97A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iu27cgWI
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so2829333b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690277; x=1797295077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TkdynoazTWwOVXlK6AmcVb/Jt5Ll7sAJF1MUOeOr3GM=;
        b=iu27cgWIEOgcVmDO0aeCAlr8Xn9qZew29zCLk395wzXFiqwZhaLZCIOpxxpYEbhnwI
         Wk2fecgDKE8t+o993UOWdbrWlwTZMiHrzc41kjrWOR49vAVcgt46RTV5b+x40759eR+l
         EaGmoltmWp/yjS/3JC7naGXB0Dq4TJJt4Sd/WKigrHf9Aj5SqNjUCf4wTT6q1hB6aly7
         ePqX48zigroUwyGhDJTV6vCMJe1Qm9WdpSphIcOgWsq9AckKl4+kzFvbXZ2ASNZxh35r
         Znt/J9lRUzi4u1pWeMiR3sXgrHu/Z6Fv3kwQ64gaCor21ofQTRDxFgpg6cwLu7LOZg1Y
         Xo5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690277; x=1797295077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TkdynoazTWwOVXlK6AmcVb/Jt5Ll7sAJF1MUOeOr3GM=;
        b=lmv0eK8CteEPxTk6k7/ZAAN1R5m5PdpfHPflTCp98RRHnoKF15eRBNsfyQcfL5VrOW
         9uO1EYnrPnej+iWWcukcD/5U0dunSAdEHw4KXk0HnEkdhE3xi9/GVAVflRvxyUl/AY+J
         5QzQfpIdNouH4MnuqW/r8crAXLLZ+ZCccDhhBFtkwmH9ulzqyLhNmXs/dzD3n443kjmJ
         8ejnw87zaQZTra5Y7Iu/An4t9Z86Q1x6Fv1vHqL5q0aXWzObMpqwbFuSayPVB/5srxZv
         KPxH0V5Ej5Xs1z/niiXz3eQb6x57CWra/FoUx1VThB9zhwbrxQVFjEZELt0B4L3waG/E
         ag2g==
X-Forwarded-Encrypted: i=1; AL+hErHt63mmXwnPQA+MM02i2gswHXsuVbPQmOaxtFUBuYwsvH0EIQDcDbNgIiS7udLCw305UpDxWhy8JJ+FVGg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qRHN8ZW9/T4b//6JXME2C3tGmo7HOt3B5ne36pDE5fc9Ic5w3
	zt9saHnsh3sddBJEtK/tL/aSceBqDVPKFX7Vl5xLNTxmpxzRCXmMc44YaIifpOTA
X-Gm-Gg: AZFdTZfYJe8kc0CAX95AGrpyqrifFqADl0/6K3cMO/Esm88A8ScO2IL2Zn2eRxDwSYH
	SOOV2T7652+3i4Zd8bwvvl7jRmX7kEbJh9f5m32v6M4TnCCA15TyR4ovMA+EQOvrya5dJyeR10V
	VsrRkk7ZM8MMFCuL08RR5iffgczU5LpSqWaFZOIUKoVdcRVnUv5OlrrwNFPV9FR0m2MF3OK6q9a
	w9NvhqBc6LYdBFnDTWALvvw4nbqFUbrciOiTAF7BUejFHz+zfJxSa7gGj14rkxpOHhihBL2dPSg
	gWd1wFOZwNkT3nbVPo+vyxFVtNW0HsAG8CCaEBvzLbahVK1jmfrS0ri5ntnqjY3R749EbsWWdvu
	dbeQfn6bOZKGsgYdDzH9WWOkDLMq6Be1Ib7aemZuwVTukdx8KEbvvZU5xbPzIUpwZd2qdxajwOf
	eMGRIi+Rus4JFa+epq54e24GGQrw1m7Mf6X4XVMZioWSW7/nIEeSy06Eij2xOv3zShOr0tYASqI
	jm5i4V+UwVoVQ0Io72AggIR/Rd1dKn7Z+gC3v/1h6p3AtyOjR7AXki+okfxdGiT814qqaV+h2ND
	LTQqWG3dHCeWN48rlowhjAs1EYvGhfKU2ngiSrc9eKi9cCCjRWR+brOaXSVhNQJXchPpTw==
X-Received: by 2002:a05:6a00:1391:b0:8e2:78ae:80dd with SMTP id d2e1a72fcca58-8e278ae826emr3409284b3a.3.1796690277304;
        Mon, 07 Dec 2026 16:37:57 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e227c88afdsm2294450b3a.32.2026.12.07.16.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:37:56 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] power: supply: adc-battery-helper: Initialise work before psy registration
Date: Tue,  8 Dec 2026 08:37:17 +0800
Message-ID: <20261208003717.575670-2-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208003717.575670-1-ericyunlinchiang@gmail.com>
References: <20261208003717.575670-1-ericyunlinchiang@gmail.com>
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

adc_battery_helper_init() is documented to be called after registering
the power supply, but it sets up what the power supply callbacks use.
A supplier change in between makes external_power_changed() queue an
uninitialised work, and a get_property() in between takes an
uninitialised mutex and calls a NULL get_voltage_and_current_now(). On
detach devres releases in reverse order, so the work is cancelled while
the power supply is still registered, and a late supplier change can
queue it again to run after the driver data has been freed.

Split the helper. adc_battery_helper_init() now takes the device, sets
up the callback, lock and work, and is called before registering the
power supply. The new adc_battery_helper_start() takes the registered
power supply, checks its battery info and starts polling. init() leaves
the work disabled and start() enables it once help->psy is set, so a
supplier change before start() cannot run the work with a NULL psy;
start() polls right away, so the dropped event loses nothing. Convert both
users; ug3105_battery used this order before it switched to the helper.
external_power_changed() now takes the device from its own psy argument,
since help->psy is only set by adc_battery_helper_start().

Fixes: 6a93f5433397 ("power: supply: Add adc-battery-helper")
Fixes: dcf1e7b73797 ("power: supply: ug3105_battery: Switch to adc-battery-helper")
Fixes: 8c5795fe5527 ("power: supply: Add new Intel Dollar Cove TI battery driver")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Hans, this follows your review of the devm-helpers change [1]. I kept
the API change small: the existing init moves before registration and
loses the psy argument, and the psy-dependent part becomes a new call.
I also considered keeping adc_battery_helper_init() where it is and
adding an early call for just the lock and work, but get_property() can
run before init too and needs get_voltage_and_current_now(), so the
early call would have taken most of init's arguments anyway. With the
signature change, a caller still using the old order fails to build
instead of silently keeping it.

Tested: built with allmodconfig W=1 for x86_64 (all three files) and
ARM (adc-battery-helper and ug3105_battery; intel_dc_ti_battery is x86
only), no new warnings. Not tested on hardware.

[1] https://lore.kernel.org/r/7c433036-fb74-4428-974d-fe8ae3e7de8e@kernel.org

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.

 drivers/power/supply/adc-battery-helper.c  | 31 +++++++++++++++-------
 drivers/power/supply/adc-battery-helper.h  |  4 ++-
 drivers/power/supply/intel_dc_ti_battery.c | 10 ++++---
 drivers/power/supply/ug3105_battery.c      |  8 ++++--
 4 files changed, 38 insertions(+), 15 deletions(-)

diff --git a/drivers/power/supply/adc-battery-helper.c b/drivers/power/supply/adc-battery-helper.c
index 6e0f5b6d7..8cad8ca3f 100644
--- a/drivers/power/supply/adc-battery-helper.c
+++ b/drivers/power/supply/adc-battery-helper.c
@@ -34,8 +34,10 @@
  *    the battery driver's data struct.
  * 2. Use adc_battery_helper_props[] or add the above properties to
  *    the list of properties in power_supply_desc
- * 3. Call adc_battery_helper_init() after registering the power_supply and
- *    before returning from the probe() function
+ * 3. Call adc_battery_helper_init() before registering the power_supply and
+ *    adc_battery_helper_start() after registering it, before returning from
+ *    the probe() function. Until adc_battery_helper_start() the work is
+ *    disabled; external_power_changed() calls before then do not queue it
  * 4. Use adc_battery_helper_get_prop() as the power-supply's get_property()
  *    method, or call it for the above properties.
  * 5. Use adc_battery_helper_external_power_changed() as the power-supply's
@@ -43,8 +45,8 @@
  * 6. Use adc_battery_helper_[suspend|resume]() as suspend-resume methods or
  *    call them from the driver's suspend-resume methods.
  *
- * The provided get_voltage_and_current_now() method will be called by this
- * helper at adc_battery_helper_init() time and later.
+ * The provided get_voltage_and_current_now() method may be called by this
+ * helper as soon as the power_supply is registered.
  *
  * Copyright (c) 2021-2025 Hans de Goede <hansg@kernel.org>
  */
@@ -250,7 +252,7 @@ void adc_battery_helper_external_power_changed(struct power_supply *psy)
 {
 	struct adc_battery_helper *help = power_supply_get_drvdata(psy);
 
-	dev_dbg(help->psy->dev.parent, "external power changed\n");
+	dev_dbg(psy->dev.parent, "external power changed\n");
 	mod_delayed_work(system_percpu_wq, &help->work, SETTLE_TIME);
 }
 EXPORT_SYMBOL_GPL(adc_battery_helper_external_power_changed);
@@ -264,14 +266,12 @@ static void adc_battery_helper_start_work(struct adc_battery_helper *help)
 	flush_delayed_work(&help->work);
 }
 
-int adc_battery_helper_init(struct adc_battery_helper *help, struct power_supply *psy,
+int adc_battery_helper_init(struct adc_battery_helper *help, struct device *dev,
 			    adc_battery_helper_get_func get_voltage_and_current_now,
 			    struct gpio_desc *charge_finished_gpio)
 {
-	struct device *dev = psy->dev.parent;
 	int ret;
 
-	help->psy = psy;
 	help->get_voltage_and_current_now = get_voltage_and_current_now;
 	help->charge_finished = charge_finished_gpio;
 
@@ -283,6 +283,18 @@ int adc_battery_helper_init(struct adc_battery_helper *help, struct power_supply
 	if (ret)
 		return ret;
 
+	/* The work needs help->psy, adc_battery_helper_start() enables it */
+	disable_delayed_work(&help->work);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(adc_battery_helper_init);
+
+int adc_battery_helper_start(struct adc_battery_helper *help, struct power_supply *psy)
+{
+	struct device *dev = psy->dev.parent;
+
+	help->psy = psy;
+
 	if (!help->psy->battery_info ||
 	    help->psy->battery_info->factory_internal_resistance_uohm == -EINVAL ||
 	    help->psy->battery_info->constant_charge_voltage_max_uv == -EINVAL ||
@@ -299,10 +311,11 @@ int adc_battery_helper_init(struct adc_battery_helper *help, struct power_supply
 	help->intern_res_avg_index = 1;
 	help->intern_res_poll_count = 1;
 
+	enable_delayed_work(&help->work);
 	adc_battery_helper_start_work(help);
 	return 0;
 }
-EXPORT_SYMBOL_GPL(adc_battery_helper_init);
+EXPORT_SYMBOL_GPL(adc_battery_helper_start);
 
 int adc_battery_helper_suspend(struct device *dev)
 {
diff --git a/drivers/power/supply/adc-battery-helper.h b/drivers/power/supply/adc-battery-helper.h
index 4e42181c8..37ef2f2c9 100644
--- a/drivers/power/supply/adc-battery-helper.h
+++ b/drivers/power/supply/adc-battery-helper.h
@@ -10,6 +10,7 @@
 
 #define ADC_BAT_HELPER_MOV_AVG_WINDOW_SIZE		8
 
+struct device;
 struct power_supply;
 struct gpio_desc;
 
@@ -45,9 +46,10 @@ extern const enum power_supply_property adc_battery_helper_properties[];
 /* Must be const cannot be an external. Asserted in adc-battery-helper.c */
 #define ADC_HELPER_NUM_PROPERTIES 7
 
-int adc_battery_helper_init(struct adc_battery_helper *help, struct power_supply *psy,
+int adc_battery_helper_init(struct adc_battery_helper *help, struct device *dev,
 			    adc_battery_helper_get_func get_voltage_and_current_now,
 			    struct gpio_desc *charge_finished_gpio);
+int adc_battery_helper_start(struct adc_battery_helper *help, struct power_supply *psy);
 /*
  * The below functions can be directly used as power-supply / suspend-resume
  * callbacks. They cast the power_supply_get_drvdata() / dev_get_drvdata() data
diff --git a/drivers/power/supply/intel_dc_ti_battery.c b/drivers/power/supply/intel_dc_ti_battery.c
index 5414e8ea4..405aba95e 100644
--- a/drivers/power/supply/intel_dc_ti_battery.c
+++ b/drivers/power/supply/intel_dc_ti_battery.c
@@ -363,14 +363,18 @@ static int dc_ti_battery_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, chip);
 
+	ret = adc_battery_helper_init(&chip->helper, dev,
+				      dc_ti_battery_get_voltage_and_current_now,
+				      charge_finished);
+	if (ret)
+		return ret;
+
 	psy_cfg.drv_data = chip;
 	chip->psy = devm_power_supply_register(dev, &dc_ti_battery_psy_desc, &psy_cfg);
 	if (IS_ERR(chip->psy))
 		return PTR_ERR(chip->psy);
 
-	return adc_battery_helper_init(&chip->helper, chip->psy,
-				       dc_ti_battery_get_voltage_and_current_now,
-				       charge_finished);
+	return adc_battery_helper_start(&chip->helper, chip->psy);
 }
 
 static DEFINE_RUNTIME_DEV_PM_OPS(dc_ti_battery_pm_ops, adc_battery_helper_suspend,
diff --git a/drivers/power/supply/ug3105_battery.c b/drivers/power/supply/ug3105_battery.c
index ff29a3ab6..6eebfb0b1 100644
--- a/drivers/power/supply/ug3105_battery.c
+++ b/drivers/power/supply/ug3105_battery.c
@@ -152,6 +152,11 @@ static int ug3105_probe(struct i2c_client *client)
 	/* Datasheet says 8.1 uV per unit for the current ADC */
 	chip->ua_per_unit = 8100000 / curr_sense_res_uohm;
 
+	ret = adc_battery_helper_init(&chip->helper, dev,
+				      ug3105_get_voltage_and_current_now, NULL);
+	if (ret)
+		goto stop;
+
 	psy_cfg.drv_data = chip;
 	chip->psy = devm_power_supply_register(dev, &ug3105_psy_desc, &psy_cfg);
 	if (IS_ERR(chip->psy)) {
@@ -159,8 +164,7 @@ static int ug3105_probe(struct i2c_client *client)
 		goto stop;
 	}
 
-	ret = adc_battery_helper_init(&chip->helper, chip->psy,
-				      ug3105_get_voltage_and_current_now, NULL);
+	ret = adc_battery_helper_start(&chip->helper, chip->psy);
 	if (ret)
 		goto stop;
 
-- 
2.53.0

