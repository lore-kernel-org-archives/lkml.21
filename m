Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480894;
	b=l3iRhoxMV3y0I9F3iizfdAZoFE9d9kb8Rj/pQm8BOnDuJXyDH5gdhTlk9VAIBBl+6N9o
	 3g/X+hCfxnSwEopldXmeEAHDwboQ9Da/DDx4enTTmJ2E+QnHRkuTXXefBhYX6fRZB+khS
	 tNJgveioiAamXVC9waNMiKZ4YT6AxnARpvS+jT+UUcz7JJbZbOB+aCaVW3qcIcd0iCR1F
	 s/VkQ/2/2/5eseyh3XPd+SCR9lHfqSQhwfO9c783IOVGyJphB6C25oEQr3yRZelOy6Cc+
	 t6chsSjQ5F2nYbZsqHq2oD5m+oQ1tp1Rpdw5FxIBRUz4cTSmXPMMSzl8QZgki25AXMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
	b=c9m3eY8bx13R0B7EwyIBjP8u+S7sQAKnvzVDEhdHB+AqGM5fiK32Z7xJPF0WTcJNPmjb
	 GiAelS0uMbAUK+bmg196cmgv3YV7NHsnmDkYGzbyfKUY1zgJF6rX/P5QHt3fokrAhculy
	 7z37EIIzqT35wPx33cVV5Lzn2zLVDYFQt/p9mNQnsH37SSnqCOdLuHaa88O/unWamWhc1
	 2M2e3Nbibuc0DNysnm2Wonn6w+A2bcDXxsxQEDRVvBkkf3IyYv8ImriF9KdQgz5s77H3O
	 KXD+lV/X9o2aL0RXwa5WJt0HLycK7l2hOjE3YEqVjWtNQjy0CwPDOQkyGhmSOyldg/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDqdsn6M;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F73606A322
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F73606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDqdsn6M
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso804133eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480893; x=1798085693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=IDqdsn6MQieU3Bldt/eG2iAkmotULitZX2IkwR2ybTdyDSCuiFHUzzwCoV7HprydL5
         8FkhaV4Dm6yTicEknFkdEq6dV5r032/AblecJa9tqiM3MOwpUDgr9fGhweSfQTbfowPy
         mKnC4WzuIYHu7Zl81ME1xB8eZWbdPFLSxOYoYTUeXA4KejHMT29TKbncbD4wfJtudcAr
         QdCqic2N6TOQnarTBiwpcvanQPDdJmsvYgGa2EkxxpgpdjE8ICg8RxSdoljbwUtUTkqn
         sAuEx4y7zrWTCBL/VAWEcYwGXbTu/h7pnDAjskMebuV6hxdPDd+60kWFARkVbC8DM+d2
         06xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480893; x=1798085693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=E/VCpJ01g/n7HayrEe7KN8/qm/1mow0MoNyGHSBTmXN3t2OZlbXYtd6lJ5SDqM/dXn
         wuKd8V2Yu0rnR7iX9GeNQGVIx4COgok3QQc4MPLI2dW7akEPuXTdmXQWPf4aM9P+XnmW
         SCliNuKz53AG9BuQ4ze7NBcGcv2e3v6mIPdhD5VOoECM/Qs9hUYdFlqNwdcWX08l8A4x
         e8RZ1gsBI1Vu0pIATLGn3yl9tBgf6/vfjdx9avRPX5rDODzKEBoVe6prj/nC1G5gUZGP
         BKsmNtQSo1dbYYyGDtEZRIbLl85VtmfYEvxOoEpJajyRA4gosmYyCkaq57WuYKQilxzr
         8UFg==
X-Forwarded-Encrypted: i=1; AL+hErENAPSBZaJMymTMkxuqODyyInkP9wyArjAWG+rc1Hp8cUlohdqcFn8ueRL3GhGtPHLCZXseLXeGJkqb1R0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAnQSWClQlMWGEaCzd8jMok2oOi/2AOsVP1AYGkjDqMkxw8Q5r
	wVwqwpPbnccXMKPqzbcegM+xjKdvVTDfhOX3WpxuRfPYQRn3WSL43flC
X-Gm-Gg: AZFdTZfKy9CQKWkJTCRKzEQMrpsrWDu0WSappZltJ2Woc59bQSImV+31uMQHvMQH4WS
	/q5DyZPwdkLgWl2ZWs1iTccq/0T2sN+GdOE4ohauPkF4NOBy0HJdnm1T8BC1kTHQp1w/7jLWuOi
	Dl6SRfzRLDeKRXQurILj2COAzx2UDh3kVIk628Kzorl2VbzVzvhQnDJX565BDtbNSvGAdnXM9Yp
	FNweJ9xAsdPynp7Fv1b0/luJqMIKl893eR2OYs2oj2Px4OhFXMpzYpOf3XPxz1EELWi6EEByIAO
	RIHMFkQw62wy7SDEyKtQu7hmkdQXKIayRfIaSs60b811DEg9do+zrkj6/mlVH3tUr8ID+GPUgIT
	ddaUCaCWQHWGZX+Pu/lZ7veMMT/yBd6KGz8G8eHYrs7YU3nV0kevnqOjt2VxMbrGOqO3eZKQImH
	CPrWbSlqcum8m0jQlLwQ5fzw6B1ZuO97JC/ehHNduDEoePnsUr36IhKRa+kJ1V5V2OcJwKE2ggO
	6a9due3cprWGMWe3XvzMJU3rhYTgVAS/ONY76mqNOCEMEPJNLdGIdlRzkOavPgdPcsi7foHeSmp
	MR2jFIfauqOTvOP0D9eDu/S7eL3KjnXF1IDi1Uv/67AQuVVb0r+T/RZB+OULXUvFix8=
X-Received: by 2002:a05:7301:4593:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a721ec931mr804278eec.3.1797480892725;
        Wed, 16 Dec 2026 20:14:52 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm18143399eec.27.2026.12.16.20.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:14:52 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 2/3] mfd: rk8xx: Release power hold GPIOs in power-off prepare
Date: Thu, 17 Dec 2026 12:14:25 +0800
Message-ID: <20261217041427.926-3-yaozhonguwl@gmail.com>
In-Reply-To: <20261217041427.926-1-yaozhonguwl@gmail.com>
References: <20261217041427.926-1-yaozhonguwl@gmail.com>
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

Some boards require the SoC's power hold GPIOs to be released before
the PMIC shutdown write. Request the GPIOs before adding MFD children
so a deferred GPIO provider does not require tearing them down again.

The final power-off callback runs with interrupts disabled. Release
the GPIOs in order and wait for the optional settling interval in a
blocking power-off prepare handler. Register it only when GPIOs are
present. Leave the PMIC write in the final power-off callback.

OpenAI Codex assisted with the driver changes and commit message.

Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
 drivers/mfd/rk8xx-core.c  | 46 +++++++++++++++++++++++++++++++++++++--
 include/linux/mfd/rk808.h |  4 ++++
 2 files changed, 48 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
index 058cd4ed..7d887b68 100644
--- a/drivers/mfd/rk8xx-core.c
+++ b/drivers/mfd/rk8xx-core.c
@@ -11,6 +11,8 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
 #include <linux/mfd/rk808.h>
 #include <linux/mfd/core.h>
@@ -667,6 +669,21 @@ static const struct regmap_irq_chip rk818_irq_chip = {
 	.init_ack_masked = true,
 };
 
+static int rk808_power_off_prepare(struct sys_off_data *data)
+{
+	struct rk808 *rk808 = data->cb_data;
+	unsigned int i;
+
+	/* Release the power hold lines before the PMIC shutdown write. */
+	for (i = 0; i < rk808->power_hold_gpios->ndescs; i++)
+		gpiod_set_value_cansleep(rk808->power_hold_gpios->desc[i], 0);
+
+	if (rk808->power_hold_delay_ms)
+		msleep(rk808->power_hold_delay_ms);
+
+	return NOTIFY_DONE;
+}
+
 static int rk808_power_off(struct sys_off_data *data)
 {
 	struct rk808 *rk808 = data->cb_data;
@@ -766,6 +783,7 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	struct rk808 *rk808;
 	const struct rk808_reg_data *pre_init_reg;
 	const struct mfd_cell *cells;
+	bool system_power_controller;
 	int dual_support = 0;
 	int nr_pre_init_regs;
 	u32 rst_fun = 0;
@@ -851,6 +869,22 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	if (!irq)
 		return dev_err_probe(dev, -EINVAL, "No interrupt support, no core IRQ\n");
 
+	system_power_controller =
+		device_property_read_bool(dev, "system-power-controller") ||
+		device_property_read_bool(dev, "rockchip,system-power-controller");
+
+	/* Request the optional GPIOs before registering the MFD children. */
+	if (system_power_controller) {
+		rk808->power_hold_gpios = devm_gpiod_get_array_optional(dev, "power-hold",
+								      GPIOD_OUT_HIGH);
+		if (IS_ERR(rk808->power_hold_gpios))
+			return dev_err_probe(dev, PTR_ERR(rk808->power_hold_gpios),
+					     "Failed to get power hold GPIOs\n");
+
+		device_property_read_u32(dev, "power-hold-delay-ms",
+					 &rk808->power_hold_delay_ms);
+	}
+
 	ret = devm_regmap_add_irq_chip(dev, rk808->regmap, irq,
 				       IRQF_ONESHOT | dual_support, -1,
 				       rk808->regmap_irq_chip, &rk808->irq_data);
@@ -872,8 +906,16 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to add MFD devices\n");
 
-	if (device_property_read_bool(dev, "system-power-controller") ||
-	    device_property_read_bool(dev, "rockchip,system-power-controller")) {
+	if (system_power_controller) {
+		if (rk808->power_hold_gpios) {
+			ret = devm_register_sys_off_handler(dev, SYS_OFF_MODE_POWER_OFF_PREPARE,
+							    SYS_OFF_PRIO_HIGH,
+							    rk808_power_off_prepare, rk808);
+			if (ret)
+				return dev_err_probe(dev, ret,
+						     "failed to register poweroff prepare handler\n");
+		}
+
 		ret = devm_register_sys_off_handler(dev,
 				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
 				    &rk808_power_off, rk808);
diff --git a/include/linux/mfd/rk808.h b/include/linux/mfd/rk808.h
index 7ffc904c..eda111e4 100644
--- a/include/linux/mfd/rk808.h
+++ b/include/linux/mfd/rk808.h
@@ -1459,6 +1459,8 @@ enum {
 	RK818_ID = 0x8180,
 };
 
+struct gpio_descs;
+
 struct rk808 {
 	struct device			*dev;
 	struct regmap_irq_chip_data	*irq_data;
@@ -1466,6 +1468,8 @@ struct rk808 {
 	long				variant;
 	const struct regmap_config	*regmap_cfg;
 	const struct regmap_irq_chip	*regmap_irq_chip;
+	struct gpio_descs		*power_hold_gpios;
+	u32				power_hold_delay_ms;
 };
 
 void rk8xx_shutdown(struct device *dev);
