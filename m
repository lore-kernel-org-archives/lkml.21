Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381053;
	b=fz/z825RmEEhNaDGIMMy/4U+nKUi3mqs/Q4aebGcMeNswrTY9s8JFEMUEaD8V8ob7Jhs
	 rT0b1DqI3D+gQlA7Lxo/vVd0aaeBGuETme/41zze37ubwWsVJBk6SICpQw8CQzqjcjRPr
	 V/WXYfCzhta6dlBll729+uq9I/Lz60n++ob/dysVc8cr5ALlBStxraTiFmF9dvTi8tDbQ
	 /3UStd1PM6Om8R83IMFT3EOOTd+8gKR/SybjNXnyO7KZ6jM6v0ebBBUDvoW9c4p3M0ypM
	 sGKAxq2AKDITk9gV47pHOyRAlZIHXJcDMPwhhgv8YvHQE7aVxcZ32i50bxAT2pkOdyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OsnEA+1yxESH02+i0eoBJBcRi/MMIDuMD5Cn7qBY+M4=;
	b=3VrkDjyB85lkvPCR0rydFYtJCshW5z1mjriAN9TeiGk2940HAeOJ+DYx3qO8d/1h8x6a
	 o1T8EqG1H2s1A6z/y9NhWvWZgAOF8b7sDFR3UspqKKtSSu0lwrqVkDFobOMX/EUi8SC3V
	 k1WxgVixUm4I92xwMhreM/vK3m62jQJzm2ynPYaroCBEVkfiai/oAqpf/jMt4NueWx8hm
	 2fPTZO1psjqK3RDLC8yGn7kIY9BfgVFEzZxF+hbvz7SPViE0w0LuQqbboTKf7L6YOeQAp
	 L3cPiFXt/KwpT/g+0X2rX7WKpQk1xMtu4/hyODg9qPQPT1xvl/EmFdVCMBnbcjT5Q+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QRZUr/nl";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0329F606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0329F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRZUr/nl
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso369644a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381052; x=1796985852; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OsnEA+1yxESH02+i0eoBJBcRi/MMIDuMD5Cn7qBY+M4=;
        b=QRZUr/nlJlA9GqP1SG4lC/WfIIp/KA5/SAva6VQAGqMrPd4j/gpZDSi275ZqKrOAoR
         RzLIDaqqD6ft+LGDVZYZNAwlpcEtUqHihlTr2Vij615Ff3jq973K/hr5WPJke7kTYHWy
         HIQfPJZKZqU7HIPl97tmga9yiCubkMU5G7t4C48ivIrgQqxOeU1TYBJXgqhOzRv7bX+x
         kgn60//FGVVUMQ88lZ1nOOHORzhwYsLfiQXPHDrz3rDIKNCQVaSc7XgO1+h78astlMri
         s8GIL1ne4PTz+8qvylWmHOt0C2/KJ/CGCtMWd8d/9LXCiE0LYRDQ703CYqAwhbf+OHed
         er8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381052; x=1796985852;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OsnEA+1yxESH02+i0eoBJBcRi/MMIDuMD5Cn7qBY+M4=;
        b=WbgpnSqDN31HBpnAf3jzp/VKf+coVwwolC8tvDyUFpDDQKdYMh2Uzym8JigPimzNt0
         h3rZAu4y4Grrvp9SHyhyh+8LdJnx36xbhIk8/4aVjGYh26Cld8ajq8vV2Id0u4f7Mqp4
         u39sAPnR3Rna2AHZIxIMwuXEqWQDVlQa8Ce1CXXPCg3uJuJKA2rUJMFwvMNnklnWLht4
         GEK3c+IG/NCY38Ssf+mtYI6ZXm8vpdFrTSH5H0b4U4yojTyYbO5ea+7pdHbc4CYRA6T3
         70rwtOiyXC3pAMsQ+KELzuae5ezdbH9NdaWmDUgFTwHN67zJoj7xZWap2P6CJ1lc6mNy
         2VEQ==
X-Forwarded-Encrypted: i=1; AL+hErEUN6U003viUUINvQWIivUMXBw3nqMjM1USj5noRe6r3U6Ecca3f4dGd5K1z8VKorkVhiA504zCRU06kRo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kPeHna1QU+acxbPJg+gAhXpbvcuScpalyFkqE9KQEQitxLbBp
	cogZaJm2F8qIPAdolDBu+ITfH1x6R8NXiVH/7AsO7zCDgzwh3f/fhkfw
X-Gm-Gg: AZFdTZf1akx4Q4/xBpWyCkKJT2wpU9zGzV+oFWXZz0Qj6ADJGdIQLt8XAxX0AwiTLKW
	I5EGHNazoME/ZbbvMyu0nm1mRZV/pVy5od+soIjB4ErZuvXeMkeRMwRI3rhHdgga2qNlHIulZpz
	3Nl4nkuDuMDQAo6ZvN6lJ4CNKV1hYNiX/1BzLm2nfbTSdB02MndYGkVQZyXn5xigwab7iucaTFS
	bX/Pk1/+fhB4TiILwy7paahNazFpwGjAFDYQqhckU8OQ+ZaaLJEB9XmDK7bPuFkBOnNqK1c4NPW
	RbGtSUuoR1g+N3CJYtmtcSyTF+beuNfzcR0PGeTwJH9iKzHTzi0ZgODueogDNCPbK6kNQ38qJiz
	+dWOBj3X46UamIxv3y39QS7XMabo0oehAzUkfdDqozbUxOYrrsAOUFh22IHvSce4aqBGDRGp6gR
	xTmzRkBYC4EnROsqONpPZP6hmnS97+cbA5G5C6KByh12Wfihh8sjf+EkoiEUFQGpOQCVSn8+FKE
	Xqx/pO43Qfqrym7pQ1FM5ws2jnYSvzOmiU5/SUubJXwzoaL5UQZzqlZ6X+RJzTmegdmKffu
X-Received: by 2002:a05:6a21:9d95:b0:400:548f:75a9 with SMTP id adf61e73a8af0-4155f120998mr1602831637.2.1796381052205;
        Fri, 04 Dec 2026 02:44:12 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12a8d1edfsm399280a12.29.2026.12.04.02.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:44:11 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Vasily Khoruzhick <anarsoul@gmail.com>,
	Yangtao Li <tiny.windzz@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	=?UTF-8?q?Juan=20Manuel=20L=C3=B3pez=20Carrillo?= <juanmanuellopezcarrillo@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v7 4/5] thermal/drivers/sun8i: Add support for A523 THS0/1 controllers
Date: Fri,  4 Dec 2026 18:43:05 +0800
Message-ID: <0ffd22347841e102ba4cc9e806894c7e714a4ec8.1796378254.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796378254.git.iuncuim@gmail.com>
References: <cover.1796378254.git.iuncuim@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The A523 processor has two temperature controllers, THS0 and THS1.
THS0 has only one temperature sensor, which is located in the DRAM
controller. THS1 does have 4 sensors:
ths1_0 - "big" cores
ths1_1 - "little" cores
ths1_2 - gpu
ths1_3 - npu

The user manual for the T527 processor describes 4 sensors, whereas
the one for the A523 describes only 3. As additional information, the BSP
driver was used, in which the value SUN55IW3_CAL_COM(5000) is used as
the calibration value in the formula; in the mainline driver it is
treated as the ft_deviation value. Also, in the BSP driver the NPU sensor
is used for both the GPU and the NPU — its actual purpose is unclear;
both sensors are functional and show temperature changes depending on
load.

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
---
 drivers/thermal/sun8i_thermal.c | 147 ++++++++++++++++++++++++++++++++
 1 file changed, 147 insertions(+)

diff --git a/drivers/thermal/sun8i_thermal.c b/drivers/thermal/sun8i_thermal.c
index 72ede1bb2..9533a998d 100644
--- a/drivers/thermal/sun8i_thermal.c
+++ b/drivers/thermal/sun8i_thermal.c
@@ -59,6 +59,12 @@
 #define SUN50I_H6_THS_PC_TEMP_PERIOD(x)		((GENMASK(19, 0) & (x)) << 12)
 #define SUN50I_H6_THS_DATA_IRQ_STS(x)		BIT(x)
 
+#define SUN55I_A523_DELIMITER			0x7c8
+#define SUN55I_A523_OFFSET_BELOW		2736
+#define SUN55I_A523_OFFSET_ABOVE		2825
+#define SUN55I_A523_SCALE_BELOW			74
+#define SUN55I_A523_SCALE_ABOVE			65
+
 struct tsensor {
 	struct ths_device		*tmdev;
 	struct thermal_zone_device	*tzd;
@@ -114,6 +120,21 @@ static int sun50i_h5_calc_temp(struct ths_device *tmdev,
 		return -1590 * reg / 10 + 276000;
 }
 
+/*
+ * The constant names were chosen in accordance with the BSP driver;
+ * they indicate whether the value corresponds to a high or low
+ * temperature (relative to a value of ~55 °C), rather than the reg value
+ * that was read.
+ */
+static int sun55i_a523_calc_temp(struct ths_device *tmdev,
+				 int id, int reg)
+{
+	if (reg >= SUN55I_A523_DELIMITER)
+		return SUN55I_A523_SCALE_BELOW * (SUN55I_A523_OFFSET_BELOW - reg);
+	else
+		return SUN55I_A523_SCALE_ABOVE * (SUN55I_A523_OFFSET_ABOVE - reg);
+}
+
 static int sun8i_ths_get_temp(struct thermal_zone_device *tz, int *temp)
 {
 	struct tsensor *s = thermal_zone_device_priv(tz);
@@ -298,6 +319,105 @@ static int sun50i_h6_ths_calibrate(struct ths_device *tmdev,
 	return 0;
 }
 
+/*
+ * The A523 calibration data is stored in the eFuse, split across two
+ * nvmem cells. THS1 has four sensors, including ths1_3 which is used
+ * for the NPU, each with its own calibration value. The fields are
+ * packed as shown in the layouts below.
+ *
+ * efuse layout 0x38-0x3F (caldata[0..3]):
+ *     caldata[0]      caldata[1]      caldata[2]      caldata[3]
+ * 0               16      24      32  36          48          60 64
+ * +---------------+---------------+---------------+---------------+
+ * |               |       |   temp    |  ths1_0   |  ths1_1   |   +
+ * +---------------+---------------+---------------+---------------+
+ *
+ * efuse layout 0x44-0x4B (caldata[4..7]):
+ *     caldata[4]      caldata[5]      caldata[6]      caldata[7]
+ * 0           12  16      24      32  36          48             64
+ * +---------------+---------------+---------------+---------------+
+ * |  ths1_2   |  ths1_3   |    ths0   |           |               +
+ * +---------------+---------------+---------------+---------------+
+ */
+static int sun55i_a523_ths_calibrate(struct ths_device *tmdev,
+				     u16 *caldata, int callen)
+{
+	struct device *dev = tmdev->dev;
+	int i, ft_temp;
+
+	if (!caldata[1])
+		return -EINVAL;
+
+	ft_temp = (((caldata[2] << 8) | (caldata[1] >> 8)) & FT_TEMP_MASK) * 100;
+
+	for (i = 0; i < tmdev->chip->sensor_num; i++) {
+		int sensor_reg, sensor_temp, cdata, offset;
+		/*
+		 * Chips ths0 and ths1 have common parameters for value
+		 * calibration. To separate them we can use the number of
+		 * temperature sensors on each chip.
+		 * For ths0 this value is 1.
+		 */
+		if (tmdev->chip->sensor_num == 1) {
+			sensor_reg = ((caldata[5] >> 8) |
+				      (caldata[6] << 8)) & TEMP_CALIB_MASK;
+		} else {
+			switch (i) {
+			case 0:
+				sensor_reg = (caldata[2] >> 4) & TEMP_CALIB_MASK;
+				break;
+			case 1:
+				sensor_reg = caldata[3] & TEMP_CALIB_MASK;
+				break;
+			case 2:
+				sensor_reg = caldata[4] & TEMP_CALIB_MASK;
+				break;
+			case 3:
+				sensor_reg = ((caldata[4] >> 12) |
+					      (caldata[5] << 4)) & TEMP_CALIB_MASK;
+				break;
+			default:
+				sensor_reg = 0;
+				break;
+			}
+		}
+
+		sensor_temp = tmdev->chip->calc_temp(tmdev, i, sensor_reg);
+
+		/*
+		 * Calibration data is CALIBRATE_DEFAULT - (calculated
+		 * temperature from sensor reading at factory temperature
+		 * minus actual factory temperature) * X (scale from
+		 * temperature to register values).
+		 *
+		 * The BSP's SUN55IW3_CAL_COM(5000) is applied as ft_deviation
+		 * in sun8i_ths_get_temp(), after calc_temp(), and therefore
+		 * intentionally not repeated here.
+		 */
+		cdata = CALIBRATE_DEFAULT -
+			((sensor_temp - ft_temp) / SUN55I_A523_SCALE_BELOW);
+
+		if (cdata & ~TEMP_CALIB_MASK) {
+			/*
+			 * Calibration value more than 12-bit, but calibration
+			 * register is 12-bit. In this case, ths hardware can
+			 * still work without calibration, although the data
+			 * won't be so accurate.
+			 */
+			dev_warn(dev, "sensor%d is not calibrated.\n", i);
+			continue;
+		}
+
+		offset = (i % 2) * 16;
+		regmap_update_bits(tmdev->regmap,
+				   SUN50I_H6_THS_TEMP_CALIB + (i / 2 * 4),
+				   TEMP_CALIB_MASK << offset,
+				   cdata << offset);
+	}
+
+	return 0;
+}
+
 static int sun8i_ths_calibrate(struct ths_device *tmdev)
 {
 	struct nvmem_cell *calcell = NULL;
@@ -719,6 +839,31 @@ static const struct ths_thermal_chip sun50i_h616_ths = {
 	.calc_temp = sun8i_ths_calc_temp,
 };
 
+/* The A523 has a shared reset line for both chips */
+static const struct ths_thermal_chip sun55i_a523_ths0 = {
+	.sensor_num = 1,
+	.has_bus_clk_reset = true,
+	.has_mod_clk = true,
+	.ft_deviation = 5000,
+	.temp_data_base = SUN50I_H6_THS_TEMP_DATA,
+	.calibrate = sun55i_a523_ths_calibrate,
+	.init = sun50i_h6_thermal_init,
+	.irq_ack = sun50i_h6_irq_ack,
+	.calc_temp = sun55i_a523_calc_temp,
+};
+
+static const struct ths_thermal_chip sun55i_a523_ths1 = {
+	.sensor_num = 4,
+	.has_bus_clk_reset = true,
+	.has_mod_clk = true,
+	.ft_deviation = 5000,
+	.temp_data_base = SUN50I_H6_THS_TEMP_DATA,
+	.calibrate = sun55i_a523_ths_calibrate,
+	.init = sun50i_h6_thermal_init,
+	.irq_ack = sun50i_h6_irq_ack,
+	.calc_temp = sun55i_a523_calc_temp,
+};
+
 static const struct of_device_id of_ths_match[] = {
 	{ .compatible = "allwinner,sun8i-a83t-ths", .data = &sun8i_a83t_ths },
 	{ .compatible = "allwinner,sun8i-h3-ths", .data = &sun8i_h3_ths },
@@ -729,6 +874,8 @@ static const struct of_device_id of_ths_match[] = {
 	{ .compatible = "allwinner,sun50i-h6-ths", .data = &sun50i_h6_ths },
 	{ .compatible = "allwinner,sun20i-d1-ths", .data = &sun20i_d1_ths },
 	{ .compatible = "allwinner,sun50i-h616-ths", .data = &sun50i_h616_ths },
+	{ .compatible = "allwinner,sun55i-a523-ths0", .data = &sun55i_a523_ths0 },
+	{ .compatible = "allwinner,sun55i-a523-ths1", .data = &sun55i_a523_ths1 },
 	{ /* sentinel */ },
 };
 MODULE_DEVICE_TABLE(of, of_ths_match);
-- 
2.56.1

