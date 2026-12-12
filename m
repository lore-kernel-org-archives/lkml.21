Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050540;
	b=hKxKuVW4DWKqudWKHwIxQ4OKzVoBfaqVgWP8osk87CRBnrZu2sJxH4Vn6+PvAcHLuU8J
	 8m492RZ0EWa4ezUVFht9OInR+VsA9f8CD/IdlWLwGapGaq7Ypq+8yUbGkWq+evvIkkMxk
	 vHYMEHL/sQ0y8r00A89TtyJki4ZGhsgSxB+qplg9jB+MXX8yJh9WXn3PmuXNTf3p96TKh
	 8gZAWDAG7V9mPqRjv8GX3uNRtCbX7Rcyj41JbuOzFc9spXdWX2fi6kPz9dGQ4P4zk/QoY
	 o+4o6cyxUtjcDq3vuuk07fWItDdW7DfX3WGB/hh3aw96uzvTCX+VpIJEDjn2ljIHqdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N9D3BwTfSqPHDCpS60RtGlpeQ+N60GUL1QMh691OdBM=;
	b=gVEF9WVIOvdTftAGIRJHtfvJt6Oi0RQ+JN+c2attb+QSFpxNYLiK2dm8ogA53RXNaOjD
	 GJypKpQ4WKyt3aEBFWsgad0+xY78XvfvuJwJNWNyk8b9QOJBZAy/mcZZsVSx2Q09PgoCM
	 SpRc5Fv2f3lJGEcW4qIFAbzjRgFpHW0EIuXbc7CNLAFEWTu83JWRwfXU1PyPbY/WdID5d
	 rxtUw/1xe919+6fYe/FOKhNd4S8FLO90FlSotg9hynq1thp3POdgCPYu1KluWR8nZaNLu
	 ToiptCpxJOlYzuvLT9bjygi8bXGvqWT2KPM04wtlyRr7fCFA6/gluA91ujkZxNAQo6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgT34iL4;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3780606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3780606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgT34iL4
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8643d4fae53so797318a34.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797050539; x=1797655339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N9D3BwTfSqPHDCpS60RtGlpeQ+N60GUL1QMh691OdBM=;
        b=zgT34iL4OKKPR/DgbQo4sW4lstMhk2D1u1ZMiJCFv2XD5uY99xWN9J5HJfggul49MT
         6lSj+ofLAM07EgGVSP3D97lh0mHjf+oT4mIb327U9ALAQDLafbjWDtMEBrvKyPs4B/01
         VBLe0zROUyQa1PXTgN6aFyJfMXu/3nPSGZXtiYX/D8zqxAfqoVyrqIBw8ODoGs4weWw2
         V8Ciq9jWS9u7hCsa7iAhUlKsO0fAdnBdRil/YZAoXGk5rAiA9f++XhRcQhiV3Bpr4wfK
         8EBh4nEJmpd4kwBRPlT5McqiGkBLWhcEmlE4DbQT3mW2u6FdHHdRRjG2G+u70j4LowdM
         hiVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797050539; x=1797655339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N9D3BwTfSqPHDCpS60RtGlpeQ+N60GUL1QMh691OdBM=;
        b=j+SMQpI1hw1RPdFSyNNNsSE6GN6mU2K78l3h59mu9xGli0sLZA1yoCfHx0jcuXjIOp
         zvlhl/d7xY4GR9iuCOkbFJ1d1SBzNpUdnay7BFhfOT1xcO44ZkmgeqzTXk2wN2XC+r8x
         7J3U3rZ+TbawMQR+Uz2fYh9qipSZGH3ua1c+H0RG7Vd2Bv7N/luCfLc6MxHxiR8ZHHvk
         LKKORgrgF2ppXwPSS7xhRx7RlUhemSn6RYZ3XtQ/rEMg1Ou3CieVQhJdp+riFNMhXcX9
         he9+wiSWSRlKr7UJ8XY23Q+1fztSI60qxRlPK2BAd6FyRPo+o5PAAvtzbxoT2VjU6TC2
         0V/g==
X-Forwarded-Encrypted: i=1; AL+hErF5JPUzOtulZ0K8MYkYW5Q1fBL7gMEXuYY9j3QA3A61tR1IjRoJvHNBLOOZVd2gdO2x8BakK1v4De8FksY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nyueLadyNriHt06lEthLn7XeEhW65XXVwj2ZtDR7OPia1FIDc
	b85ROOE846Dn0eabKfa9H8A8m0fkd4AFS0kmkCBwJM2tQWDkBeZ/9gq3NfDneU0t
X-Gm-Gg: AZFdTZcDxtQzdAm1MfDhJWjG89SjgzLT+HbtbWdrZoV8fW5J8aqVDZWIYOakxbyHS07
	QSk10iMNdrFkR5ACIufWxyJxWByR8l0YYbH6Bhv8UqYk90yIoagde8ncnZYBmdcmMmWADhjCtQZ
	E3pgQg3ljRirBNGTZe4h5g/5+rhmJp/bJ2vcbGcBDQ0WAA/14GSPfaS6h5keHgIDGa9X4lJkbNp
	z3IVRYprFYL5BA4hbsUTHojmKmYLQRKG3i3ftcQ0S5zWCFwU/wkx/+iZIFxjwgmXPdwwQ/fJ1pY
	gdBmPD3XunB75rcV2htUCNq/NX/S5VIqwWOrn1VCyhmDtfRirfgD/xNuZ1WJu66T6BgIioCg+rj
	Wx0Y2m2bsY3u6pWVs6PnT8p20jLXEXvVlLG1h6uYMjxNDBqPWbTDZ+jFWyLmlHteaq1HL7jp5i/
	REyfi0AbaNP0sXq8//Ra0R37iOA7XI8VU5cUL5aaNwBOjiLi8QjTI1fV2ChyJh4vWmjMavX0tgO
	JeGu+a3VqFWtoMLk3buQ5EBGdqdweg+aIv73YuwK/MHjvDb4WXJq6vmGz3PeMOZMlZb4ZDiA8MP
	lYlU1HKiYxm67MoKambhioSmgNjPNKUMXQpYWiYXGliaL6McNcOigyr2x+94s9QjTQUR/wVxJeb
	Ibs9F9lE5wqI5V2ScvHY=
X-Received: by 2002:a05:6830:2b13:b0:862:b2c2:9abb with SMTP id 46e09a7af769-8645bf4266dmr4983828a34.15.1797050538643;
        Fri, 11 Dec 2026 20:42:18 -0800 (PST)
Received: from brand8arry55-ThinkPad-X1-Tablet-3rd ([2806:2f0:74e1:feb4:64ea:c9c1:5b92:5b70])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd3cc2dsm546311a34.13.2026.12.11.20.42.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:42:18 -0800 (PST)
From: Brandon C Roque <fiestasymaswilly@gmail.com>
To: platform-driver-x86@vger.kernel.org,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: dan.scally@ideasonboard.com,
	sakari.ailus@linux.intel.com,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Brandon C Roque <fiestasymaswilly@gmail.com>
Subject: [PATCH] platform/x86: int3472: Add board data for ThinkPad X1 Tablet Gen 3
Date: Fri, 11 Dec 2026 22:41:51 -0600
Message-ID: <20261212044151.20540-1-fiestasymaswilly@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The Lenovo ThinkPad X1 Tablet Gen 3 (20KKS0S901) has an OV8858 rear
camera (ACPI HID INT3477) with a DW9714 VCM, powered by a TPS68470 PMIC
(INT3472:05) whose CLDB is of the "Windows" control_logic_type. Without
board data the PMIC driver fails with -ENODEV ("No board-data found for
this model") and the rear camera never probes.

The wiring is the same as the one already used for the Dell Latitude
5285: CORE feeds dvdd, ANA feeds avdd, VSIO feeds dovdd, GPIO9 is the
sensor reset and GPIO7 the powerdown line, both active low. In addition,
the VCM regulator supplies the "vcc" input of the DW9714 focus
actuator, which is needed to avoid I2C errors when the lens driver
probes.

No static clock consumers are added: _DEP on the sensor works on this
model, so the sensor clock is provided through the regular path.

The OV8858 sensor and INT3477 are already handled by ov8858 and
ipu-bridge, so only the board data is missing.

Tested on real hardware with kernel 7.3: ipu3-cio2 finds the sensor,
ov8858 detects revision 0xb2, the dw9714 probes without errors, and
libcamera captures frames from the "Internal back camera".

Signed-off-by: Brandon C Roque <fiestasymaswilly@gmail.com>
---
 .../x86/intel/int3472/tps68470_board_data.c   | 98 +++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/drivers/platform/x86/intel/int3472/tps68470_board_data.c b/drivers/platform/x86/intel/int3472/tps68470_board_data.c
index 90094732e..7ee5227a1 100644
--- a/drivers/platform/x86/intel/int3472/tps68470_board_data.c
+++ b/drivers/platform/x86/intel/int3472/tps68470_board_data.c
@@ -617,6 +617,97 @@ static const struct int3472_tps68470_board_data dell_5285_tps68470_board_data =
 	},
 };
 
+/* Settings for Lenovo ThinkPad X1 Tablet Gen 3 */
+
+static struct regulator_consumer_supply lenovo_x1_tablet3_ana_consumer_supplies[] = {
+	REGULATOR_SUPPLY("avdd", "i2c-INT3477:00"),
+};
+
+static struct regulator_consumer_supply lenovo_x1_tablet3_core_consumer_supplies[] = {
+	REGULATOR_SUPPLY("dvdd", "i2c-INT3477:00"),
+};
+
+static struct regulator_consumer_supply lenovo_x1_tablet3_vcm_consumer_supplies[] = {
+	REGULATOR_SUPPLY("vcc", "i2c-INT3477:00-VCM"),
+};
+
+static struct regulator_consumer_supply lenovo_x1_tablet3_vsio_consumer_supplies[] = {
+	REGULATOR_SUPPLY("dovdd", "i2c-INT3477:00"),
+};
+
+static const struct regulator_init_data lenovo_x1_tablet3_tps68470_core_reg_init_data = {
+	.constraints = {
+		.min_uV = 1200000,
+		.max_uV = 1200000,
+		.apply_uV = 1,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(lenovo_x1_tablet3_core_consumer_supplies),
+	.consumer_supplies = lenovo_x1_tablet3_core_consumer_supplies,
+};
+
+static const struct regulator_init_data lenovo_x1_tablet3_tps68470_ana_reg_init_data = {
+	.constraints = {
+		.min_uV = 2815200,
+		.max_uV = 2815200,
+		.apply_uV = 1,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(lenovo_x1_tablet3_ana_consumer_supplies),
+	.consumer_supplies = lenovo_x1_tablet3_ana_consumer_supplies,
+};
+
+static const struct regulator_init_data lenovo_x1_tablet3_tps68470_vcm_reg_init_data = {
+	.constraints = {
+		.min_uV = 2815200,
+		.max_uV = 2815200,
+		.apply_uV = 1,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(lenovo_x1_tablet3_vcm_consumer_supplies),
+	.consumer_supplies = lenovo_x1_tablet3_vcm_consumer_supplies,
+};
+
+static const struct regulator_init_data lenovo_x1_tablet3_tps68470_vsio_reg_init_data = {
+	.constraints = {
+		.min_uV = 1800600,
+		.max_uV = 1800600,
+		.apply_uV = 1,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(lenovo_x1_tablet3_vsio_consumer_supplies),
+	.consumer_supplies = lenovo_x1_tablet3_vsio_consumer_supplies,
+};
+
+static const struct tps68470_regulator_platform_data lenovo_x1_tablet3_tps68470_pdata = {
+	.reg_init_data = {
+		[TPS68470_CORE] = &lenovo_x1_tablet3_tps68470_core_reg_init_data,
+		[TPS68470_ANA] = &lenovo_x1_tablet3_tps68470_ana_reg_init_data,
+		[TPS68470_VCM] = &lenovo_x1_tablet3_tps68470_vcm_reg_init_data,
+		[TPS68470_VIO] = &common_tps68470_vio_reg_init_data,
+		[TPS68470_VSIO] = &lenovo_x1_tablet3_tps68470_vsio_reg_init_data,
+	},
+};
+
+static struct gpiod_lookup_table lenovo_x1_tablet3_int3477_gpios = {
+	.dev_id = "i2c-INT3477:00",
+	.table = {
+		/* Same secondary-camera GPIOs as the Dell Latitude 5285 */
+		GPIO_LOOKUP("tps68470-gpio", 9, "reset", GPIO_ACTIVE_LOW),
+		GPIO_LOOKUP("tps68470-gpio", 7, "powerdown", GPIO_ACTIVE_LOW),
+		{ }
+	}
+};
+
+static const struct int3472_tps68470_board_data lenovo_x1_tablet3_tps68470_board_data = {
+	.dev_name = "i2c-INT3472:05",
+	.tps68470_regulator_pdata = &lenovo_x1_tablet3_tps68470_pdata,
+	.n_gpiod_lookups = 1,
+	.tps68470_gpio_lookup_tables = {
+		&lenovo_x1_tablet3_int3477_gpios,
+	},
+};
+
 static const struct dmi_system_id int3472_tps68470_board_data_table[] = {
 	{
 		.matches = {
@@ -684,6 +775,13 @@ static const struct dmi_system_id int3472_tps68470_board_data_table[] = {
 		},
 		.driver_data = (void *)&dell_5285_tps68470_board_data,
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_VERSION, "ThinkPad X1 Tablet 3rd"),
+		},
+		.driver_data = (void *)&lenovo_x1_tablet3_tps68470_board_data,
+	},
 	{ }
 };
 
-- 
2.55.0

