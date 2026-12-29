Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527665;
	b=iMQUVgX2L1WahIpdhvJLr6SYqZ8yPO32dfza4a3qQWN1dnVbZjerYocyoUrRTEkYHe/Q
	 cStAMe0w97ttAEgjYgZkwSwdzDuTY3L9dQZdh1vTSlxXzCKBI39u1hk/odWK9D1bcxhA9
	 6e6BLXNWXGe6eMh7Z5BwToOpqdL4HL5psBbB+KYS5rfVgzbg7wHd5imn8SMG9GvwHhwLd
	 dbznqS2glc08tx3yfWmCEIIn9fZmHbKiQac/I2mCAGtHyTTO11McZ6KWF5zpI6Jx5hfYz
	 Bc8Vd1pDOSS396aTu/yB5J8kOsi8Hej8rbPFjQsvQB/cqGG/B2tiFxy/w2T2OC1iAPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
	b=MXOwWDea7lv9DYTywfxei+iO9BYdO8kq12ALxKL5PgNyKlSD1E4CnYP3bdL8ne79+yH4
	 bns3Yqrou25kKANKKXOXZJIo8CgYodgpEwbzrLz7HOa+fH6hr4g4zM2a7FrjzYE542TSf
	 Q/d69a/cgHb5redcP1+0KCPngtQ3Vvx9v8QJGSvtRTAWkE8nuYNb5SOQlZltxSc64NQZH
	 D3IUBKnEdXgmWtz5ZXamFVEdfpfJHir3npaDshyib+yDDAZqaJnhbhSm462h/Yd1+y9s4
	 h2ksigZ2A8DWdwntNSzKLFDzHzmpe2UxPq77ZNt5kM3vVnsZiU1dmFOvn1NqaKak9VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifxaziwP;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E97E606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E97E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifxaziwP
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38acbc73b74so5810198eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527664; x=1799132464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=ifxaziwPTqEXkCVkziJOjJtbL0XZaY2rIwJMIuGDlKnhKUDZWxMkI/ygKOxPaow144
         keRpj4ixYb+Qkp9rxnqZomfjrGNKghAd9lRtUvZJvAvNPnveQcnyRoiRwx0RRBBpgHVk
         PAlggYTViLehDownh+vV0HHLMNomdFvXjxyUSk3XhuJWsy4e8n+RNdtPB0b1xRZrH6wi
         KEEzzfq9DNFzLrpex/FH4SDwwXHLZIoVKfpatrDt0WAHNkbiN56IwOXOytjrE4xPk6vA
         EkSl0h2W1I0rCkBuOdS/6p8p6eryKHXkOMnDZz0dTdy0rroFurv71Ahcez5zUwfD3r7O
         AKqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527664; x=1799132464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=1DcwWNp+cZYlVp1yhYfrKDY+inBbLBw18b4zmCoRfMgv5AD4w8GNDM4MKmK/G/NiAx
         m4D0njvrQ85AqCmDaGhv9IVlUA8o0Winii2d8/AwkQ5CNyt3SismJQvssokX+39D09OZ
         h2pwBCRSglJaicuLDtaiMVCdlueyhqNTB+QiAJIBXby8cUdqx01bwpBpc1Sg/Is8wQpa
         1lWge2nuOkkYTleDKUpBmGetxlAUkmzAnF5xaCOhx1vdscfLfjU8/o0djZPFT1VnCLNu
         JB2E1Tlebvdlmv1QzsCGxfLb8YudiS4C5BDo5ALdJ1hcDm4pu4M08qbqjb+p0r8jXuqx
         C9YA==
X-Forwarded-Encrypted: i=1; AL+hErGFUrZnAYFPyZ/9iiuT7qgvNYLuiCyD/UIvqy8hNkOaThdzQ14onEINvXoL8aYxYabDKMHzbdauIPkyl7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvA2FAWavbBb/rG++CVa8TQzJzBecQbBHOj7OvKxeB7KJr7Xk6
	NdaH797dkVvpz3yTRxI6avBZKtOboA3mF+OSpi/anFMgbSmXpb1qwOcA
X-Gm-Gg: AZFdTZcP22e1Ucud/TRa/TcdO8+175/fFJsxa8KXgFEEzLMRgwZ3k9onZVw5ofepZFM
	jfkMYH1VXSUcImzPqaU4q0w8YrHimNSACv0cI9fPOVUAt0qsz4oAdRz/GTk9KgnjREguMTLGPlm
	PkX9JshdQm9TTjVAx3ei6VWZJnTVUfunYkWav/ysw/7ZzYy1sfnUsT3KHbtJcZUXJUObtEagrWP
	ijJ4cEf8EHv/uPqUWUCsYIPbgnMa2wEB2mmT1k5TKauFj/LMkN3fPF4siitcdwxFQtChNc4iGe9
	d9F+8EPamKKML+26KIjuFYKhkSWQQgXjo/xfZIZMXujcATExfWvELhiAgisPgYX0cCNeRR+qbMI
	inSxRkPB1ZwzAAh76FZY4xwdtaNbIKKybXEU8PcfKJrfRv/p/qiuznjvw16gGAu1yuETDl2cDGR
	H1ouJpgEVatJ/7NVTajE/mbD8kTKUpfgftnUwOPaYsg/aRUXWEcfN/t4dLtDCJi8dZUBdi/Sn7k
	yEUjQpRb3rdSUoUbh2Q6Py1hO2Oeg3+s+d2GkKMMcYxToYFy7Zu10G/diKvyr4k9kumvBcXvghX
	eOlmQ0LNjdQBTcA8SkUnh1muZwp8Ic+AxudTjPeBbxnPkqFZXtE6otRDcYKkXaYQoS8=
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr24797180eec.7.1798527663304;
        Mon, 28 Dec 2026 23:01:03 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.00.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:01:03 -0800 (PST)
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
Subject: [PATCH v8 2/3] mfd: rk8xx: Release power hold GPIOs in power-off prepare
Date: Tue, 29 Dec 2026 15:00:24 +0800
Message-ID: <20261229070025.647-3-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261229070025.647-1-yaozhonguwl@gmail.com>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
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
