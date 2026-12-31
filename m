Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719001;
	b=P8VaMYC70yVJqdOkYjJXTw/2VkCh+HIOch7m99S41A+HbdlFQ56emn3PUAT5R0z6LZXJ
	 13y3vwxYscaTbyFQ/K7Wk8e2Gtw6mM8Mh65EsiKHYxP80dhg/7td5C+Wmfdxic50ZJHiW
	 xB0bsIAB5bMgI3/LXUKLdlS6QF7I7GkRwVA8oFCC3p6mW6R0HHw2uiPUjLwvUwWl2rcyV
	 qpLClVr7G3wXAjLVa0ninwfHdPuA9poTpoZCh/nYta+bbJ5Hm21UK4YHfiKzz1++U8WiI
	 y4PDziZzUG35EySCHJmZOVPO7T6HlFkwtRyahnC/5BuieM7pA0jflvkmtujw8rb8BbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719001;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2ca/kIt3gLoCR/JrRcXNiM8EjBGB8+2+TG5hQAfO1zA=;
	b=mO+PXeqQm4uCBaimPnp2bpKghw2oFxT/scNwPuxqPbDSqI9MsDPfJSo+v4mw/h5dcV+b
	 FIm93N2wUj6Tmv0qX3J8bdfuNC1n0fYrotGMgWqI5IsfIawl6WsqKL1wtKbdvGYdGchFR
	 5D456xKo0etojjIYtBPiHYrVOT21hP/rCuITqHT9vwxW44x26QS3lNq/L8s09I97Ek/ja
	 0d7aXwx6q7TnSYfW/t5pkTD0T6Xru+P72OVBbvkmwOUem0uZaGAdUxPRSX7wWpiXBSZVC
	 5tBLmHL1di0UBr3GJ3KQbIXfcfOjLqABHSI1lLOgF/DjCxpRQZ3ciYwgkN/sNZyZadQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QFa2Oz3L;
	arc=none smtp.remote-ip=95.215.58.126
Received: from out-126.mta1.migadu.com (out-126.mta1.migadu.com [95.215.58.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC6F606A68E
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC6F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QFa2Oz3L
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PC+7OViaVAlhTvSvvXQuxWaBS8dmd3nAp6o0hHr4ER0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798718998; v=1; x=1799323798;
 b=QFa2Oz3L9/uMXD5BYcSbRUrbF1IjUpODgpQqwDfkJwrHehz7nNMXje4zVE5rBNVYNytzZy0S
 AyoMUYAkiY0k4t8wYuSfqwZhTgnaBm/wkaCn+L4RcYK5hAjQj0TKAaYHU4PbB+EncmNBJ9uHqef
 +hWx5p7MElQkHZd8roqxbUf0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e6d14ac0514b1e81;
	Thu, 31 Dec 2026 12:09:58 +0000
X-Mizu-Trace-ID: e6d14ac0514b1e81
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Collins <david.collins@oss.qualcomm.com>,
	Trijal Saha <trijalsaha2012@gmail.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 3/4] spmi: Add a GPIO bus controller
Date: Thu, 31 Dec 2026 13:09:30 +0100
Message-ID: <20261231120937.36072-4-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231120937.36072-1-luka.gejak@linux.dev>
References: <20261231120937.36072-1-luka.gejak@linux.dev>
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

From: Trijal Saha <trijalsaha2012@gmail.com>

On some Google Pixel phones, the clock buffer of the modem is on an SPMI
bus that the host can only reach through GPIOs. Add a controller that
supports short, extended and extended long register reads and writes.

The controller does not detect other masters. The modem uses the same
bus once it runs, so the caller has to keep it in reset during a
transfer. Stop clocking the bus on the first GPIO error and try to
release both lines even if a transfer fails.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
Changes in v2:
- Use the same helper to sample data and ACK on the falling clock edge.
- Use the bus park helper to hold SDATA low before releasing it during
  arbitration.
- Keep SDATA low for one more clock phase before the sequence start
  condition.
- Stop on GPIO errors and try to release both lines. Still clock in the
  rest of a read after a parity error.
- Drop Arjun's Tested-by until the new timing has been tested on hardware.

 drivers/spmi/Kconfig     |  16 ++
 drivers/spmi/Makefile    |   1 +
 drivers/spmi/spmi-gpio.c | 364 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 381 insertions(+)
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
index 000000000000..44ce79a662d5
--- /dev/null
+++ b/drivers/spmi/spmi-gpio.c
@@ -0,0 +1,364 @@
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
+/* Stop driving the bus on the first GPIO error. */
+static void spmi_gpio_clk(struct spmi_gpio *bus, bool value)
+{
+	if (!bus->error)
+		bus->error = gpiod_set_value_cansleep(bus->sclk, value);
+}
+
+static void spmi_gpio_data(struct spmi_gpio *bus, bool value)
+{
+	if (!bus->error)
+		bus->error = gpiod_set_value_cansleep(bus->sdata, value);
+}
+
+static void spmi_gpio_delay(struct spmi_gpio *bus)
+{
+	if (!bus->error)
+		udelay(SPMI_GPIO_DELAY_US);
+}
+
+static bool spmi_gpio_recv_bit(struct spmi_gpio *bus)
+{
+	int ret;
+
+	spmi_gpio_clk(bus, 1);
+	spmi_gpio_delay(bus);
+	spmi_gpio_clk(bus, 0);
+	if (bus->error)
+		return false;
+
+	ret = gpiod_get_value_cansleep(bus->sdata);
+	if (ret < 0)
+		bus->error = ret;
+	spmi_gpio_delay(bus);
+
+	return ret > 0;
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
+	while (!bus->error && (mask >>= 1)) {
+		spmi_gpio_clk(bus, 1);
+		spmi_gpio_data(bus, !!(data & mask));
+		spmi_gpio_delay(bus);
+		spmi_gpio_clk(bus, 0);
+		spmi_gpio_delay(bus);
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
+/* Returns false on a GPIO or parity error. */
+static bool spmi_gpio_recv_frame(struct spmi_gpio *bus, u8 *payload)
+{
+	u32 num_bits = SPMI_GPIO_DATA_BITS + 1;
+	u32 data = 0;
+	bool parity;
+
+	spmi_gpio_clk(bus, 0);
+	while (!bus->error && num_bits--)
+		data = (data << 1) | spmi_gpio_recv_bit(bus);
+
+	if (bus->error)
+		return false;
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
+	spmi_gpio_data(bus, 1);
+	spmi_gpio_delay(bus);
+	spmi_gpio_data(bus, 0);
+	spmi_gpio_delay(bus);
+}
+
+static void spmi_gpio_bus_park(struct spmi_gpio *bus)
+{
+	spmi_gpio_clk(bus, 1);
+	spmi_gpio_data(bus, 0);
+	spmi_gpio_delay(bus);
+	if (!bus->error)
+		bus->error = gpiod_direction_input(bus->sdata);
+	spmi_gpio_clk(bus, 0);
+	spmi_gpio_delay(bus);
+}
+
+/* The slave parks the bus after it has driven it, so leave SDATA released */
+static void spmi_gpio_slave_park(struct spmi_gpio *bus)
+{
+	spmi_gpio_clk(bus, 1);
+	spmi_gpio_delay(bus);
+	spmi_gpio_clk(bus, 0);
+	spmi_gpio_delay(bus);
+}
+
+/* Returns true if the slave acknowledged */
+static bool spmi_gpio_recv_ack(struct spmi_gpio *bus)
+{
+	bool bit;
+
+	spmi_gpio_bus_park(bus);
+	bit = spmi_gpio_recv_bit(bus);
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
+		spmi_gpio_delay(bus);
+
+	spmi_gpio_clk(bus, 1);
+	spmi_gpio_delay(bus);
+	spmi_gpio_clk(bus, 0);
+	spmi_gpio_delay(bus);
+
+	spmi_gpio_clk(bus, 1);
+	spmi_gpio_data(bus, 0);
+	spmi_gpio_delay(bus);
+	spmi_gpio_clk(bus, 0);
+	spmi_gpio_delay(bus);
+
+	spmi_gpio_clk(bus, 1);
+	spmi_gpio_data(bus, 1);
+	spmi_gpio_delay(bus);
+	spmi_gpio_clk(bus, 0);
+	spmi_gpio_delay(bus);
+
+	/* Release SDATA for the priority level. */
+	spmi_gpio_bus_park(bus);
+
+	for (i = 0; i < SPMI_GPIO_ARB_INPUT_CLOCKS; i++) {
+		spmi_gpio_clk(bus, 1);
+		spmi_gpio_delay(bus);
+		spmi_gpio_clk(bus, 0);
+		spmi_gpio_delay(bus);
+	}
+
+	spmi_gpio_clk(bus, 1);
+	if (!bus->error)
+		bus->error = gpiod_direction_output(bus->sdata, 1);
+	spmi_gpio_delay(bus);
+	spmi_gpio_clk(bus, 0);
+	spmi_gpio_delay(bus);
+
+	spmi_gpio_data(bus, 0);
+	spmi_gpio_delay(bus);
+}
+
+static void spmi_gpio_bus_claim(struct spmi_gpio *bus)
+{
+	bus->error = gpiod_direction_output(bus->sclk, 0);
+	if (!bus->error)
+		bus->error = gpiod_direction_output(bus->sdata, 0);
+}
+
+static int spmi_gpio_bus_release(struct spmi_gpio *bus)
+{
+	int clk, data;
+
+	clk = gpiod_direction_input(bus->sclk);
+	data = gpiod_direction_input(bus->sdata);
+
+	return bus->error ?: clk ?: data;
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
+	spmi_gpio_bus_claim(bus);
+	if (bus->error)
+		return spmi_gpio_bus_release(bus);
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
+	return bus->error ? spmi_gpio_bus_release(bus) : 0;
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
+	for (i = 0; i < len && !bus->error; i++)
+		spmi_gpio_send_frame(bus, buf[i], SPMI_GPIO_DATA_BITS);
+	ack = !bus->error && spmi_gpio_recv_ack(bus);
+
+	return spmi_gpio_bus_release(bus) ?: (ack ? 0 : -EIO);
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
+	for (i = 0; i < len && !bus->error; i++) {
+		if (!spmi_gpio_recv_frame(bus, &buf[i]))
+			ret = -EIO;
+	}
+	if (!bus->error)
+		spmi_gpio_slave_park(bus);
+
+	return spmi_gpio_bus_release(bus) ?: ret;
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
2.56.1

