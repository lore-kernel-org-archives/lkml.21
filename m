Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485066;
	b=opu2eYD/RHZ2XfKfB54XF0qSpyLaZojr7iHRaEjVvQwrmWSaKKCZKz+BS4FUhuXrWHP6
	 lrK9JKVqHVE9uJOO9rN3YtzaWwNmZjcq/9++KACXX0RU8DbtpOQFxCYYEFNz/pYSHXWu3
	 CycB8afWyGh8NhCQg3M/mjy49751/ScRJsPPtWvChdSu+x17Wsju40Ji0m38KOEflGv9Z
	 Ov44qKcZA2sX9Vzpv7QmnglQYPNNV7QrcChhpzwbTLdlJXkgRQE+u2vTIchRlgTtgWfaL
	 PMouJT/I+7FaAbxQT+EQvtNQvEr5YMK1hBSKKD+gPqHmwlRI5/x/opgDupqHdHTYGLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qEYEqyiHlnIPtrVR5rui/ppCWIX2lzD4sMk7nhr05eQ=;
	b=UFYqhiqaj5u2uCiDpjnlfNhUcz77if3NMtV3GuvoYPWZ28OKNU+7utl1CtJ9gEj1ECJK
	 AzHrHkl7P6x7Pi4vuuUpOnkh5Unp4X6cTlSSOxEcK96f19k/BdwgIXMbuWvFSVTksKfJA
	 fHx6l2jVci/QyXNXx7Vpg86Ku4922xxk+u0ESqFhnO7zD6MnUuGsM8KFTUcto7AdRFRm5
	 rSJGItQQEA5kQ31Va59MD3ivv8iZ6ifM23grjvyotJee3y+M/+sHNApiOFG7WwZeY6wf4
	 DV4izye6Vti6D4V1lfRUaJIcoij/17VyojnWvlU5p3WCy5MgA6+1GJoR8xpUh00yzzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=nk6bcVq9;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A48606A6A8
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A48606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=nk6bcVq9
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso810249f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 07:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485065; x=1797089865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEYEqyiHlnIPtrVR5rui/ppCWIX2lzD4sMk7nhr05eQ=;
        b=nk6bcVq93yX5G45dAswq3BJuF6WadKYDWtIo2VEXUWT0wbr+dCuuIrilJe7kQb+W7o
         4CZFHY8aF7vfvWBbLkGNTqzzJpF3mNTsQiz9p3mMRHSVrt/mj3E8qDUdSDAasnMiN3a9
         hI3Y7nZONolGNVSaKsaBkQeWxfeEOqdMIePPmRfAeZ/hkT/0uWMrvdivLKJ649ZsCago
         9lh9K3I+LiTDWgVNSlN3kLOSLuiQBDzgC0qBSVb551ZPeMXsgf2lIZOnghd/qdefLwrQ
         1pu/ezoCTh98gceanFBeQH0S+0Z0u99f/iQaTbb4OXaQvSZOxj055uFKZyYK7huT3Ngm
         oGog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485065; x=1797089865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qEYEqyiHlnIPtrVR5rui/ppCWIX2lzD4sMk7nhr05eQ=;
        b=cycrT+weC8iPxOKhsr//+yDGoLR/S0KACiRZSu3A5wqrFq+ZGfw/1XK1kcn+mNkrnm
         H/NbZWVRFO3EdJgFczrXMqiOGp1pD7vBILYEFPPJAGbjEhIKH/q2I1ARPfeNX2wzYmbZ
         WcxRgBFFreIutmy06jVPEnYFzLS63/mSlkicO/6uCFNlRanBOLup2IBRBihfdxrQ1Np3
         JWKqPIjTeEauMWgU/Cvysg8FBtx/UdaTWWh2l+yDLpQYJ+X8CMHux03TOJTvMzgA5Srk
         churkhXHiolWOpIcJsN5pops40F7bDKgYqAzts2X5ud+sm/SgeifBpPc8pQc00fvTIaf
         4RWw==
X-Forwarded-Encrypted: i=1; AL+hErEyq6UawqzgqxNfqOPVmE+dHujfup24qGywKmsHPi1H5+qsvSrKb/cdx+R3FUC0e06I6mu0inVk1Am3pTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFUTrdRFTDoFGEa95dVS1Mh3913PysEMs+1i6AB/pgt7RXJqHr
	rg8c+rcwgJTW8Pa1OZ/aUU8ap6USPmM4nTyi9zcMV1+Io60h2B8ti4itabLXAPr44cI=
X-Gm-Gg: AZFdTZepXY6tXhSlCZHpDvYWS5ZrP4WhI18M3Y6ovNQbHRbCzpvzxCMgNFqYHQN0NJZ
	fd0rnflwCEwnn9s2LlQfkS269s1d/1PUoNab3CIXVGBVmsT8P6v8KqfYHcUv/sdtau+Fu56CT4n
	bg/J++MV9fLa3at7gGyQczvkGrQxH1wdC8i5qGu4GzT9Glkswd7PWE8TneNVIpkq45sJ4UbkQ2z
	2fHvQ1KP4ecT2xWfBKJU+4vJT+3M7JILp7F2k9OtZoKeFUT5wN3fCEJpCWanLrSMbj62Ykjbc8X
	YKoL/zYV9JeWjJ4Nr4ScaSaEPRgsSdM8fWXI2HkXEadCo5RPD4fKlxPYechAupQIeP1UFnl7J54
	4FByTWN6fZGxcASYN9PsZs+Rf132nRabJEKCxDrkdw3TB6kB+HGu//A+cUSnQpOZRHHU9O5pocm
	Cxr+wDqrSYQ439Gf/5ct/DDCq19qzAcyhG4azJye7m1YibMc0rJUZhX8BJUco3k++N/kf9DFLcv
	9RNp36qjN8vDKfePeoXAMcNQUlodJiD6dZ3lzPjl6I/EjI9s0nDCAIgvbp0aXfB3veGi1J45jEF
	twqnr1ucJwPisi6nepe/iZOFQgVVum0GxKLNdmISWUTnKeD2xNHEAyBFZY0qoRQ=
X-Received: by 2002:a5d:64c9:0:b0:4a5:a777:b5d5 with SMTP id ffacd0b85a97d-4d1eb8ccbe9mr10727669f8f.55.1796485065138;
        Sat, 05 Dec 2026 07:37:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:44 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sebastian Reichel <sre@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 5/7] power: supply: axp20x_usb_power: Add support for the AXP2101
Date: Sat,  5 Dec 2026 16:36:22 +0100
Message-ID: <20261205153625.21329-6-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205153625.21329-1-olivier@mgcrea.io>
References: <20261205153625.21329-1-olivier@mgcrea.io>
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

Report whether VBUS is present (bit 5 of the first status register) and
the input current limit (100 mA to 2 A, in IIN_LIM), and update on the
VBUS plug-in and removal interrupts. Nothing is written: the AXP2101's
VBUS input needs no set-up for that.

Tested on a HiBy R1: unplugging and replugging the cable gives one
VBUS_REMOVAL and one VBUS_PLUGIN interrupt, and "online" goes 1, 0, 1.

Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
Acked-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/power/supply/axp20x_usb_power.c | 86 +++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/drivers/power/supply/axp20x_usb_power.c b/drivers/power/supply/axp20x_usb_power.c
index 53e3e05c2..3c6aee54d 100644
--- a/drivers/power/supply/axp20x_usb_power.c
+++ b/drivers/power/supply/axp20x_usb_power.c
@@ -31,6 +31,7 @@
 #define AXP20X_PWR_STATUS_VBUS_USED	BIT(4)
 
 #define AXP717_PWR_STATUS_VBUS_GOOD	BIT(5)
+#define AXP2101_PWR_STATUS_VBUS_GOOD	BIT(5)
 
 #define AXP20X_USB_STATUS_VBUS_VALID	BIT(2)
 
@@ -172,6 +173,24 @@ static void axp717_usb_power_poll_vbus(struct work_struct *work)
 	power->old_status = val;
 }
 
+static void axp2101_usb_power_poll_vbus(struct work_struct *work)
+{
+	struct axp20x_usb_power *power =
+		container_of(work, struct axp20x_usb_power, vbus_detect.work);
+	unsigned int val;
+	int ret;
+
+	ret = regmap_read(power->regmap, AXP2101_PMU_STATUS_1, &val);
+	if (ret)
+		return;
+
+	val &= AXP2101_PWR_STATUS_VBUS_GOOD;
+	if (val != power->old_status)
+		power_supply_changed(power->supply);
+
+	power->old_status = val;
+}
+
 static int axp20x_get_usb_type(struct axp20x_usb_power *power,
 			       union power_supply_propval *val)
 {
@@ -315,6 +334,42 @@ static int axp20x_usb_power_get_property(struct power_supply *psy,
 	return 0;
 }
 
+/* Input current limits of AXP2101_IIN_LIM; 6 and 7 are reserved. */
+static const int axp2101_usb_curr_lim_table[] = {
+	100000, 500000, 900000, 1000000, 1500000, 2000000,
+};
+
+static int axp2101_usb_power_get_property(struct power_supply *psy,
+					  enum power_supply_property psp,
+					  union power_supply_propval *val)
+{
+	struct axp20x_usb_power *power = power_supply_get_drvdata(psy);
+	unsigned int v;
+	int ret;
+
+	switch (psp) {
+	case POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT:
+		ret = regmap_field_read(power->curr_lim_fld, &v);
+		if (ret)
+			return ret;
+		if (v >= ARRAY_SIZE(axp2101_usb_curr_lim_table))
+			return -EINVAL;
+		val->intval = axp2101_usb_curr_lim_table[v];
+		break;
+	case POWER_SUPPLY_PROP_ONLINE:
+	case POWER_SUPPLY_PROP_PRESENT:
+		ret = regmap_read(power->regmap, AXP2101_PMU_STATUS_1, &v);
+		if (ret)
+			return ret;
+		val->intval = !!(v & AXP2101_PWR_STATUS_VBUS_GOOD);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static int axp717_usb_power_get_property(struct power_supply *psy,
 	enum power_supply_property psp, union power_supply_propval *val)
 {
@@ -643,6 +698,12 @@ static enum power_supply_property axp22x_usb_power_properties[] = {
 	POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT,
 };
 
+static enum power_supply_property axp2101_usb_power_properties[] = {
+	POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT,
+	POWER_SUPPLY_PROP_ONLINE,
+	POWER_SUPPLY_PROP_PRESENT,
+};
+
 static enum power_supply_property axp717_usb_power_properties[] = {
 	POWER_SUPPLY_PROP_HEALTH,
 	POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT,
@@ -682,6 +743,14 @@ static const struct power_supply_desc axp22x_usb_power_desc = {
 	.set_property = axp20x_usb_power_set_property,
 };
 
+static const struct power_supply_desc axp2101_usb_power_desc = {
+	.name = "axp20x-usb",
+	.type = POWER_SUPPLY_TYPE_USB,
+	.properties = axp2101_usb_power_properties,
+	.num_properties = ARRAY_SIZE(axp2101_usb_power_properties),
+	.get_property = axp2101_usb_power_get_property,
+};
+
 static const struct power_supply_desc axp717_usb_power_desc = {
 	.name = "axp20x-usb",
 	.type = POWER_SUPPLY_TYPE_USB,
@@ -722,6 +791,11 @@ static const char * const axp22x_irq_names[] = {
 	"VBUS_REMOVAL",
 };
 
+static const char * const axp2101_irq_names[] = {
+	"VBUS_PLUGIN",
+	"VBUS_REMOVAL",
+};
+
 static const char * const axp717_irq_names[] = {
 	"VBUS_PLUGIN",
 	"VBUS_REMOVAL",
@@ -815,6 +889,15 @@ static const struct axp_data axp223_data = {
 	.axp20x_cfg_adc_reg = axp20x_configure_adc_registers,
 };
 
+static const struct axp_data axp2101_data = {
+	.power_desc	= &axp2101_usb_power_desc,
+	.irq_names	= axp2101_irq_names,
+	.num_irq_names	= ARRAY_SIZE(axp2101_irq_names),
+	.curr_lim_fld	= REG_FIELD(AXP2101_IIN_LIM, 0, 2),
+	.vbus_needs_polling = false,
+	.axp20x_read_vbus = &axp2101_usb_power_poll_vbus,
+};
+
 static const struct axp_data axp717_data = {
 	.power_desc     = &axp717_usb_power_desc,
 	.irq_names      = axp717_irq_names,
@@ -1055,6 +1138,9 @@ static const struct of_device_id axp20x_usb_power_match[] = {
 	}, {
 		.compatible = "x-powers,axp717-usb-power-supply",
 		.data = &axp717_data,
+	}, {
+		.compatible = "x-powers,axp2101-usb-power-supply",
+		.data = &axp2101_data,
 	}, {
 		.compatible = "x-powers,axp813-usb-power-supply",
 		.data = &axp813_data,
-- 
2.39.5

