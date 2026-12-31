Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683213;
	b=43fh7vET0nPSWte5+VCWapXUyj8URMWxpX4ADNRsMFIzvIXRu0jRxncCM1nx5XZfpjwP
	 IASwROuBMtGwxWaOlP07v3CLVVhqarPhnd5YhD99okzdf1HpecoeFj4iNvg1kNH/lUu+C
	 1ElhlT8F7zOHXDHtaGjBeYO4pJTKTKLqigJu/gNopSm94RVhHBn0bDGpVEDmbqViJk1fr
	 iA7a8cUgCQgZQq1wdY8biRDFm5MdwIjlDPTRc0/RytMVugKKWjMd/e4ALZ+FugAG/Cp5o
	 +OU+9o4r7jfkDeZ1fFX2Pj6Z+IjXiMyfaIlx8i96s5mwsqRjnCi6v9VY263WlXDazFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K53Y0cl3LhdrIZL0CBH7qrumirCyLPRiu1kUw2Mj4kc=;
	b=P3Y5OY9iKOTPpQMqUqzZuObCfq3KpLDZqspWcS4z+BA0t5br+g0LHVFK/b5MruEJHQdc
	 H9xN9ebQxqLRHJCz5OFA1OKuYx4guVJ2AgaGjeerGcvldbGjjpKDRsn5sPt+xHFiRfpHA
	 ccUPWRGkjnAVdbSOcsqMB5/yVt9d/GQJWdNRZw597pJAbJd+1p/SVDaiRZ7JR2Hd7eJ/o
	 HDCB+BkZjBxaS8qW5j6n7s0dRZvCPHz4jYzo2F0981DuL+aMBNS1sDfxF0G/2CVvy61+2
	 /ZqcvOMlwJlhw668fTRe5YsQ7JsOvjngpVL6z8iW/t0ZMzFnZQs4QM9lJqTAlzURuUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtbIe81I;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C00606A69D
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C00606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtbIe81I
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-95302c86c24so963749385a.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683212; x=1799288012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K53Y0cl3LhdrIZL0CBH7qrumirCyLPRiu1kUw2Mj4kc=;
        b=MtbIe81IQ3SJOqGwy958kqaAFh5AHLxAunDZLCd2JZK6qBTlkTO+0fRSANl+k1cjH/
         5YOaQfDqAxehLiMa4NS4wFcWZrrxUV4lmv18y6k8GTWUwDpwspNLmqNrL6OJfPgW3Gf9
         D2SfrTfnqhV16tCw9/UFtV4PcvfN5gLVjV9R/8U97/dd8vSne2mBv8yYnhjzjWcQfHf0
         OFh+u67ZHMq0kV4nYkT4HqJHRlyTPxz6t5QYgM9C7q7j5xI01vF03Jogxphhqctll2CP
         wfAGTzRM2cHhPMQN9ODotKTDuJ19d6FrVIIt6wMWoq5ekV/9v22h3nYFsxvhcKMVY3S5
         CGxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683212; x=1799288012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K53Y0cl3LhdrIZL0CBH7qrumirCyLPRiu1kUw2Mj4kc=;
        b=eOukpqkF+ILc/R+lu0uceeQOUQVdV0RwP75geZZoUYzozBGxT0+vg0Nx+GDUo2d/He
         V76Ue8Rv+VdcuK7A06h/Lm8yunV0dxrIlupqZo79iduP1wt+oxfPaUlcfRvXG2gYueCu
         AlaoafJKw+LZt2kVSrMm4dq7qUWlMPNhsIwMT+a6okMSlIBn39BgPfVxkDnPmMhWe6AM
         CTS9xwgfNTzAxx6KY/tTaVKJFkd/c+coJysvuTIh+/lpF5BlQ6LDUUXCd/fPixIiBysI
         3rqP4uU7Dl6C+pEfLVFvkIaO5Ko8Ht0EH09CuxmpDoiKnVuHmbVylGP/xPIKgivnz7pq
         FeJQ==
X-Forwarded-Encrypted: i=1; AL+hErHkPbqzTSdQ2a9V1JQcDRKAlGNOBgahSwvnb+vnKqe4wnjbCUd/k238LeAUUzICxhUKCX9RDe2R8Zg3xSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxbh8w+kwqKZI0hl+/zvgb0ErLZ/agHPowd2pkh7sjnD10+UkP
	ryHpcGA46Qxwy0PYSRJzlilf1CiKhzNi375hbusW2TB6FWg9s0/ay+En
X-Gm-Gg: AZFdTZc4Ex592LDtHRlBpjCp4D1ttE+1kcNrvCR0hjfPMevG6/X7NnCaWQMXYpqKEEj
	B3mB0z1fbf/kssq48bMkEf+XXA8JRZLXZqzYgvyMENmyrxwEIt+zDmmgyhSjepN4TSPzmXRCMJ2
	2/rZp2+m/mOZ263ryPW1BtH5+RQPFLdppyzyE3iARKEzJ4SWdg9vn1VhPTMUdfbtFMGhqj4X8m6
	lxvriym57fZsjsEES2jXoRSOo0ON8k2p1THJYs2wDWFPZbkG68ya0KwCr0QZp92cCVDdx+zh2et
	TB0Gp9zyqPW0P8ODtNkxqwnTArpbkrV5Zlv8WNpSJCLU1eksUxT7m+5Aw6WNFOQysO3S2gyNOpH
	ihsZ38M9ir1TOjWSF4k6R95lvN9ff4cAYHoVKoNnPZUxa5ZUcIhe8GYs+C/58SK6TEs4L5AlnYt
	jGAIHyLbltIadk0FJveb3EwYhYLFCGitrRduf7ZPvr0XK1eLWPogLdU3hvhlhBrH/ygPVCUfG6b
	E350c1u4wAlHMAVzk5TAMi7bUtLzhq9XREkKSYYeKzMQJvIhRH7g1Rd7uGZMGVd8bmswnNSB7fk
	/HOOf4JOrjWAGJJ8/+SWc51wTg3IZA2q+OkQO2L6zbM/R1ZsAEzMHyRByXBUdFwVgDfkkfnuL1F
	kFckhp2KWMNFC/zQFuXLGjHGXyzWk1QLQwIULDsOnlWn2yONzZvCSiUdU28ob
X-Received: by 2002:a05:620a:44c8:b0:94f:2cf:74f1 with SMTP id af79cd13be357-9562bf0c712mr5155738985a.25.1798683211921;
        Wed, 30 Dec 2026 18:13:31 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm2681632085a.20.2026.12.30.18.13.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:13:31 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: sboyd@kernel.org,
	abelvesa@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	luka.gejak@linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 2/3] spmi: Add a GPIO bus controller
Date: Wed, 30 Dec 2026 21:13:24 -0500
Message-ID: <20261231021325.365078-3-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021325.365078-1-trijalsaha2012@gmail.com>
References: <20261231021325.365078-1-trijalsaha2012@gmail.com>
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

On some Google Pixel phones, the clock buffer of the modem is on an SPMI
bus that the host can only reach through GPIOs. Add a controller that
supports short, extended and extended long register reads and writes.

The controller does not detect other masters. The modem uses the same
bus once it runs, so the caller has to keep it in reset during a
transfer. Release both lines even if a transfer fails.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/spmi/Kconfig     |  16 ++
 drivers/spmi/Makefile    |   1 +
 drivers/spmi/spmi-gpio.c | 368 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 385 insertions(+)
 create mode 100644 drivers/spmi/spmi-gpio.c

diff --git a/drivers/spmi/Kconfig b/drivers/spmi/Kconfig
index a80cf4047b86..6a320e1f35d6 100644
--- a/drivers/spmi/Kconfig
+++ b/drivers/spmi/Kconfig
@@ -19,6 +19,22 @@ config SPMI_APPLE
 	  SPMI controller present on many Apple SoCs, including the
 	  t8103 (M1) and t600x (M1 Pro/Max).
 
+config SPMI_GPIO
+	tristate "GPIO-based bitbanging SPMI bus"
+	depends on GPIOLIB || COMPILE_TEST
+	help
+	  Say Y here to support an SPMI bus whose clock and data lines are
+	  GPIOs. The host does not check for other masters, so it needs the
+	  bus for itself during a transfer. On phones that share the bus with
+	  a modem, the modem is held in reset for that.
+
+	  The controller supports short, extended and extended long register
+	  commands. It does not implement the separate Register 0 Write
+	  command.
+
+	  This driver can also be built as a module. If so, the module will be
+	  called spmi-gpio.
+
 config SPMI_HISI3670
 	tristate "Hisilicon 3670 SPMI Controller"
 	select IRQ_DOMAIN_HIERARCHY
diff --git a/drivers/spmi/Makefile b/drivers/spmi/Makefile
index 38ac635645ba..9006a8c6db51 100644
--- a/drivers/spmi/Makefile
+++ b/drivers/spmi/Makefile
@@ -5,6 +5,7 @@
 obj-$(CONFIG_SPMI)	+= spmi.o spmi-devres.o
 
 obj-$(CONFIG_SPMI_APPLE)	+= spmi-apple-controller.o
+obj-$(CONFIG_SPMI_GPIO)		+= spmi-gpio.o
 obj-$(CONFIG_SPMI_HISI3670)	+= hisi-spmi-controller.o
 obj-$(CONFIG_SPMI_MSM_PMIC_ARB)	+= spmi-pmic-arb.o
 obj-$(CONFIG_SPMI_MTK_PMIF)	+= spmi-mtk-pmif.o
diff --git a/drivers/spmi/spmi-gpio.c b/drivers/spmi/spmi-gpio.c
new file mode 100644
index 000000000000..e720bb051efd
--- /dev/null
+++ b/drivers/spmi/spmi-gpio.c
@@ -0,0 +1,368 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SPMI bus on GPIOs
+ *
+ * Copyright (C) 2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+#include <linux/bitops.h>
+#include <linux/delay.h>
+#include <linux/device-id/of.h>
+#include <linux/err.h>
+#include <linux/gpio/consumer.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_device.h>
+#include <linux/spmi.h>
+#include <linux/types.h>
+
+/* Per phase of the clock */
+#define SPMI_GPIO_DELAY_US	10
+
+#define SPMI_GPIO_CMD_BITS	12
+#define SPMI_GPIO_DATA_BITS	8
+
+#define SPMI_GPIO_ARB_HOLD_PHASES	5
+#define SPMI_GPIO_ARB_INPUT_CLOCKS	4
+
+struct spmi_gpio {
+	struct mutex		lock;	/* one transfer at a time */
+	struct gpio_desc	*sclk;
+	struct gpio_desc	*sdata;
+	int			error;
+};
+
+/* Remember the first error of a transfer */
+static void spmi_gpio_check(struct spmi_gpio *bus, int ret)
+{
+	if (ret < 0 && !bus->error)
+		bus->error = ret;
+}
+
+static void spmi_gpio_clk(struct spmi_gpio *bus, bool value)
+{
+	spmi_gpio_check(bus, gpiod_set_value_cansleep(bus->sclk, value));
+}
+
+static void spmi_gpio_data(struct spmi_gpio *bus, bool value)
+{
+	spmi_gpio_check(bus, gpiod_set_value_cansleep(bus->sdata, value));
+}
+
+static bool spmi_gpio_sample(struct spmi_gpio *bus)
+{
+	int ret = gpiod_get_value_cansleep(bus->sdata);
+
+	spmi_gpio_check(bus, ret);
+	return ret > 0;
+}
+
+static void spmi_gpio_delay(void)
+{
+	udelay(SPMI_GPIO_DELAY_US);
+}
+
+static bool spmi_gpio_parity_bit(u32 data)
+{
+	return !(hweight32(data) & 1);
+}
+
+static void spmi_gpio_send(struct spmi_gpio *bus, u32 data, u32 num_bits)
+{
+	unsigned int mask = BIT(num_bits);
+
+	spmi_gpio_clk(bus, 0);
+	while (mask >>= 1) {
+		spmi_gpio_clk(bus, 1);
+		spmi_gpio_data(bus, !!(data & mask));
+		spmi_gpio_delay();
+		spmi_gpio_clk(bus, 0);
+		spmi_gpio_delay();
+	}
+}
+
+static void spmi_gpio_send_frame(struct spmi_gpio *bus, u32 data, u8 num_bits)
+{
+	spmi_gpio_send(bus, data << 1 | spmi_gpio_parity_bit(data),
+		       num_bits + 1);
+}
+
+static void spmi_gpio_send_cmd_frame(struct spmi_gpio *bus, u8 sid, u8 cmd)
+{
+	spmi_gpio_send_frame(bus, (sid & 0xf) << 8 | cmd, SPMI_GPIO_CMD_BITS);
+}
+
+/* Returns false if the parity is wrong */
+static bool spmi_gpio_recv_frame(struct spmi_gpio *bus, u8 *payload)
+{
+	u32 num_bits = SPMI_GPIO_DATA_BITS + 1;
+	u32 data = 0;
+	bool parity;
+
+	spmi_gpio_clk(bus, 0);
+	while (num_bits--) {
+		spmi_gpio_clk(bus, 1);
+		data <<= 1;
+		data |= spmi_gpio_sample(bus);
+		spmi_gpio_delay();
+		spmi_gpio_clk(bus, 0);
+		spmi_gpio_delay();
+	}
+
+	parity = data & 0x1;
+	data >>= 1;
+	*payload = data;
+
+	return parity == spmi_gpio_parity_bit(data);
+}
+
+/* Sequence start condition */
+static void spmi_gpio_ssc(struct spmi_gpio *bus)
+{
+	spmi_gpio_check(bus, gpiod_direction_output(bus->sdata, 0));
+	spmi_gpio_clk(bus, 0);
+	spmi_gpio_data(bus, 1);
+	spmi_gpio_delay();
+	spmi_gpio_data(bus, 0);
+	spmi_gpio_delay();
+}
+
+static void spmi_gpio_bus_park(struct spmi_gpio *bus)
+{
+	spmi_gpio_clk(bus, 1);
+	spmi_gpio_data(bus, 0);
+	spmi_gpio_delay();
+	spmi_gpio_check(bus, gpiod_direction_input(bus->sdata));
+	spmi_gpio_clk(bus, 0);
+	spmi_gpio_delay();
+}
+
+/* The slave parks the bus after it has driven it, so leave SDATA released */
+static void spmi_gpio_slave_park(struct spmi_gpio *bus)
+{
+	spmi_gpio_clk(bus, 1);
+	spmi_gpio_delay();
+	spmi_gpio_clk(bus, 0);
+	spmi_gpio_delay();
+}
+
+/* Returns true if the slave acknowledged */
+static bool spmi_gpio_recv_ack(struct spmi_gpio *bus)
+{
+	bool bit;
+
+	spmi_gpio_bus_park(bus);
+	spmi_gpio_clk(bus, 1);
+	spmi_gpio_delay();
+	spmi_gpio_clk(bus, 0);
+	bit = spmi_gpio_sample(bus);
+	spmi_gpio_delay();
+	spmi_gpio_slave_park(bus);
+
+	return bit;
+}
+
+static void spmi_gpio_arbitrate(struct spmi_gpio *bus)
+{
+	int i;
+
+	udelay(2 * SPMI_GPIO_DELAY_US);
+
+	spmi_gpio_data(bus, 1);
+	for (i = 0; i < SPMI_GPIO_ARB_HOLD_PHASES; i++)
+		spmi_gpio_delay();
+
+	spmi_gpio_clk(bus, 1);
+	spmi_gpio_delay();
+	spmi_gpio_clk(bus, 0);
+	spmi_gpio_delay();
+
+	spmi_gpio_clk(bus, 1);
+	spmi_gpio_data(bus, 0);
+	spmi_gpio_delay();
+	spmi_gpio_clk(bus, 0);
+	spmi_gpio_delay();
+
+	spmi_gpio_clk(bus, 1);
+	spmi_gpio_data(bus, 1);
+	spmi_gpio_delay();
+	spmi_gpio_clk(bus, 0);
+	spmi_gpio_delay();
+
+	/* Release SDATA for the priority level. */
+	spmi_gpio_clk(bus, 1);
+	spmi_gpio_data(bus, 0);
+	spmi_gpio_check(bus, gpiod_direction_input(bus->sdata));
+	spmi_gpio_delay();
+	spmi_gpio_clk(bus, 0);
+	spmi_gpio_delay();
+
+	for (i = 0; i < SPMI_GPIO_ARB_INPUT_CLOCKS; i++) {
+		spmi_gpio_clk(bus, 1);
+		spmi_gpio_delay();
+		spmi_gpio_clk(bus, 0);
+		spmi_gpio_delay();
+	}
+
+	spmi_gpio_clk(bus, 1);
+	spmi_gpio_check(bus, gpiod_direction_output(bus->sdata, 1));
+	spmi_gpio_delay();
+	spmi_gpio_clk(bus, 0);
+	spmi_gpio_delay();
+
+	spmi_gpio_data(bus, 0);
+}
+
+static void spmi_gpio_bus_claim(struct spmi_gpio *bus)
+{
+	spmi_gpio_check(bus, gpiod_direction_output(bus->sclk, 0));
+	spmi_gpio_check(bus, gpiod_direction_output(bus->sdata, 0));
+}
+
+static void spmi_gpio_bus_release(struct spmi_gpio *bus)
+{
+	spmi_gpio_check(bus, gpiod_direction_input(bus->sclk));
+	spmi_gpio_check(bus, gpiod_direction_input(bus->sdata));
+}
+
+/* Sends everything before the data, the SPMI core has checked the length */
+static int spmi_gpio_start(struct spmi_gpio *bus, u8 opcode, u8 sid, u16 addr,
+			   size_t len)
+{
+	u8 cmd;
+
+	switch (opcode) {
+	case SPMI_CMD_READ:
+	case SPMI_CMD_WRITE:
+		cmd = opcode | addr;
+		break;
+	case SPMI_CMD_EXT_READ:
+	case SPMI_CMD_EXT_WRITE:
+	case SPMI_CMD_EXT_READL:
+	case SPMI_CMD_EXT_WRITEL:
+		cmd = opcode | (len - 1);
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	/* Go on after an error from here on, so that both lines are released */
+	bus->error = 0;
+	spmi_gpio_bus_claim(bus);
+	if (bus->error) {
+		spmi_gpio_bus_release(bus);
+		return bus->error;
+	}
+
+	spmi_gpio_arbitrate(bus);
+	spmi_gpio_ssc(bus);
+	spmi_gpio_send_cmd_frame(bus, sid, cmd);
+
+	if (opcode == SPMI_CMD_EXT_READL || opcode == SPMI_CMD_EXT_WRITEL)
+		spmi_gpio_send_frame(bus, addr >> 8, SPMI_GPIO_DATA_BITS);
+	if (opcode != SPMI_CMD_READ && opcode != SPMI_CMD_WRITE)
+		spmi_gpio_send_frame(bus, addr & 0xff, SPMI_GPIO_DATA_BITS);
+
+	return 0;
+}
+
+static int spmi_gpio_write_cmd(struct spmi_controller *ctrl, u8 opcode,
+			       u8 sid, u16 addr, const u8 *buf, size_t len)
+{
+	struct spmi_gpio *bus = spmi_controller_get_drvdata(ctrl);
+	size_t i;
+	bool ack;
+	int ret;
+
+	guard(mutex)(&bus->lock);
+
+	ret = spmi_gpio_start(bus, opcode, sid, addr, len);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < len; i++)
+		spmi_gpio_send_frame(bus, buf[i], SPMI_GPIO_DATA_BITS);
+	ack = spmi_gpio_recv_ack(bus);
+	spmi_gpio_bus_release(bus);
+
+	return bus->error ?: (ack ? 0 : -EIO);
+}
+
+static int spmi_gpio_read_cmd(struct spmi_controller *ctrl, u8 opcode, u8 sid,
+			      u16 addr, u8 *buf, size_t len)
+{
+	struct spmi_gpio *bus = spmi_controller_get_drvdata(ctrl);
+	size_t i;
+	int ret;
+
+	guard(mutex)(&bus->lock);
+
+	ret = spmi_gpio_start(bus, opcode, sid, addr, len);
+	if (ret)
+		return ret;
+
+	/* The slave sends all of the data, even after a parity error */
+	spmi_gpio_bus_park(bus);
+	for (i = 0; i < len; i++) {
+		if (!spmi_gpio_recv_frame(bus, &buf[i]))
+			ret = -EIO;
+	}
+	spmi_gpio_slave_park(bus);
+	spmi_gpio_bus_release(bus);
+
+	return bus->error ?: ret;
+}
+
+static int spmi_gpio_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct spmi_controller *ctrl;
+	struct spmi_gpio *bus;
+	int ret;
+
+	ctrl = devm_spmi_controller_alloc(dev, sizeof(*bus));
+	if (IS_ERR(ctrl))
+		return PTR_ERR(ctrl);
+
+	bus = spmi_controller_get_drvdata(ctrl);
+
+	ret = devm_mutex_init(dev, &bus->lock);
+	if (ret)
+		return ret;
+
+	/* The lines are only driven during a transfer */
+	bus->sclk = devm_gpiod_get(dev, "sclk", GPIOD_IN);
+	if (IS_ERR(bus->sclk))
+		return dev_err_probe(dev, PTR_ERR(bus->sclk), "no sclk GPIO\n");
+
+	bus->sdata = devm_gpiod_get(dev, "sdata", GPIOD_IN);
+	if (IS_ERR(bus->sdata))
+		return dev_err_probe(dev, PTR_ERR(bus->sdata),
+				     "no sdata GPIO\n");
+
+	ctrl->read_cmd = spmi_gpio_read_cmd;
+	ctrl->write_cmd = spmi_gpio_write_cmd;
+
+	return devm_spmi_controller_add(dev, ctrl);
+}
+
+static const struct of_device_id spmi_gpio_of_match[] = {
+	{ .compatible = "spmi-gpio" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, spmi_gpio_of_match);
+
+static struct platform_driver spmi_gpio_driver = {
+	.probe = spmi_gpio_probe,
+	.driver = {
+		.name = "spmi-gpio",
+		.of_match_table = spmi_gpio_of_match,
+	},
+};
+module_platform_driver(spmi_gpio_driver);
+
+MODULE_AUTHOR("Trijal Saha <trijalsaha2012@gmail.com>");
+MODULE_AUTHOR("Luka Gejak <luka.gejak@linux.dev>");
+MODULE_DESCRIPTION("SPMI bus on GPIOs");
+MODULE_LICENSE("GPL");
-- 
2.98.0

