Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087495;
	b=yAkqFJEGJ1G+6YMZNs9D6Ii8QKdC+EBZiIgb9nagO4MYnNh7lmFYDkpmixhYp3QQIDcj
	 1ZGslqDzfIfVrQkR1CFD5lFI2JMp5jNM1tvy1Fwbq8GZ67A1ki4FTPNIk81tTXu86L9ea
	 j4VBsaNdNXD5JJpdsHCi8bfi/tPKbB2iX/WhnpGXQbtr2/b2vCzaE7/wFOLpF6L6xKhwJ
	 QXWcuC1hq+o7tOuGb81MX0eTe85RwdCfAwSl4t1cnqhgkc49LDM/ASBg/VcQBp9jdhZVx
	 TtGHrsujWvjfatHxJ4TJTac6VQTlBhAIfdsQJFqqJ8B4jPKTuP4K9VqKgbGTxrmKkMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087495;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tmdhnx3xw/Oaj9wA/wtqwUXvcFPCZ0OsOSf/CpXm7n0=;
	b=KHaQTj1Enmb+h8I7GTg5ZWBjObTIM+DYEQd63rTMmsYqsxoA8v2/Pfsf5HI04BNG0Tfu
	 ktHJhblN5JDypZwhUdnh4zRtDlzcdoFrSQTCAXaPzdJ4GQQ8o/k0VyqR2y0RU613vflB6
	 Z/kRNKxdvUZTI/Jh632bbV3QYwQlDQI07hmeUf//Zj+yiDn7G44rUkSWph7I8TBwzA140
	 l1YUJqwIbZD1ctLzaCSGgXcLniEcb0ODbP6skMVkR5V8tGOlI3Ohhc1MR5HrIZ4+XfrGp
	 3vTXzPyzcuhVgkIcS7yP0CrrpgHLXiFzfE0TMF4/h6/ylsRFv0+/xF4lTwai5Bqm25g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbMyuv+U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDD960A2604;
	Sat, 12 Dec 2026 14:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbMyuv+U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797087494;
	b=0VoARcTpr/3N9M/yYl4XkDeUK8YX3l52CqGIPvBtLaar3OggceJmroX0OgK2wmVOl46E
	 o2LDRCGgeTfXJCxPQ+XcSOK0j1ujthaOlOB9mTTarqZJ/K2iwTypSE/HXqgrgAEedg8S4
	 ScyRktPWI0AdcnOP1TIWbajSO/Un3j+JOzV9JU9Yua2htb4OZhowy2dSQcZ4mR2/RQTiN
	 Y7OXzOA5g8BuAcZBFrCJUf+2X/HUcgxyxGZPQrv4gW4/Xnehe5Jm32nhKutYTZq9QuPun
	 YkB7hTm0RvZaTmBg7N22QkKthUz9yRNQBOFjecDn/D7qHwa4wO/GlunbnqtcbAlp0+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797087494;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tmdhnx3xw/Oaj9wA/wtqwUXvcFPCZ0OsOSf/CpXm7n0=;
	b=ZNzaN/7Pdao+3sGCQUxjKB45WSUGfaX1K4I4eofMBy0Lz2YJbi+qUFkaWH6lPinQY2y6
	 3g64w5lo2Vf/OtaFg8hIo7o6gPgKCcFaaFKI02rd7inkRRleSWeUL6CRKjfQ5HyS65INS
	 pXk/FF1hb/7Qrim+9gdzaxd0ESuadI+b4/NQxntfGBXYyB5g4/8plrbf7QAY13n0ybEnp
	 LFToe+umgDJkfJ2jmkg6mVo7Vkz7Sw3/ll4TjAER9eEMTf2mcP2rq/MQTmqvdHCsOxBI6
	 IbZyHrpjSjOB/FDz8tk7j/Tpyp/7Ytynt1CbtSfq+M9x0cYf4zqKvaLwO8llVTAfn0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A9201F0156E;
	Sat, 12 Dec 2026 14:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087494;
	bh=tmdhnx3xw/Oaj9wA/wtqwUXvcFPCZ0OsOSf/CpXm7n0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LbMyuv+Ut6MDR4f9Me9aaMILwrAGV9fbYE7EDcX3SJoDZviOceqIt5enmOaZk1YDN
	 ApmdxOvC96UDURjaQwBVqD6EyVAdF2I5gpxrSG+RPLDZ1/8qRK42Q+4d04rvi2Rqes
	 ROkJftmXGj/eNvjm5nGpIHmxISy75Q3ztRKG/OggGvrdp47JY0g4jN7DnLVTn3JHM7
	 5kfpH0J/F6C9wxO+xcDU82mOU4XZPRAsdRaYAazZ35aMjhlad/eHJFIKYfCn5Grqwl
	 UsUF6Nfj/H5hLUDRlQQ0lxVZy8LBHUZKjSsSiUvvTWlyQgQ+hedq/PFJrdJBNYkyhg
	 nD+m33vQK0Jkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A9A752F3F;
	Sat, 12 Dec 2026 14:58:11 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 17:58:11 +0300
Subject: [PATCH net-next v10 2/3] net: mdio: Add Cortina CS7542 bus
 controller
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-b4-cs7542-mdio-v10-2-acff498e6b00@gmail.com>
References: <20261212-b4-cs7542-mdio-v10-0-acff498e6b00@gmail.com>
In-Reply-To: <20261212-b4-cs7542-mdio-v10-0-acff498e6b00@gmail.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Markus Elfring <Markus.Elfring@web.de>, 
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087489; l=9204;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=DkLjfeDt14ttizb44iHHuiyg+DhmO13LkneQH9eI0ys=;
 b=ITU8xfdIa6Rx8wjFYJkaqo1sNQMKxaCY7E+iCk2YTm6B52FCEjJoDI4DlYVadQIH3/4shzM/9
 FTDD+ZW7ZVWAOX6zSUxNo/59kbgIEpP6CYPQZmOYZC2PupFarx0b974
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Register a Clause 22 MDIO bus clocked from APB. Set MDC from
clock-frequency when supplied and retain a nonzero divider from
firmware otherwise. Scale the poll timeout for slow MDC rates.
Read the result before acknowledging DONE. Use one bounded poll per
transaction and return any timeout to the caller.

Require firmware to leave the controller in manual mode. On Almond+
switching from active auto-poll stalled subsequent manual transfers,
including after the slot maps were disabled.

Serialize system sleep and transfers with the MDIO bus lock. Reject
access while suspended. On resume restore the divider if the
controller retained manual mode. If manual mode was lost, report the
error and keep the bus unavailable.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/net/mdio/Kconfig       |  12 +++
 drivers/net/mdio/Makefile      |   1 +
 drivers/net/mdio/mdio-cs75xx.c | 222 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 235 insertions(+)

diff --git a/drivers/net/mdio/Kconfig b/drivers/net/mdio/Kconfig
index 6f272fae4bb5..3fd35d6be760 100644
--- a/drivers/net/mdio/Kconfig
+++ b/drivers/net/mdio/Kconfig
@@ -87,6 +87,18 @@ config MDIO_BCM_UNIMAC
 config MDIO_CAVIUM
 	tristate
 
+config MDIO_CS75XX
+	tristate "Cortina Systems CS7542 MDIO controller"
+	depends on OF_MDIO && HAS_IOMEM
+	help
+	  Support Clause 22 PHY register access through the CS7542 MDIO
+	  controller, retaining the prescaler configured by platform firmware.
+	  Transactions use bounded polling.
+	  Device Tree describes the PHYs sharing this management bus.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called mdio-cs75xx.
+
 config MDIO_GPIO
 	tristate "GPIO lib-based bitbanged MDIO buses"
 	depends on MDIO_BITBANG
diff --git a/drivers/net/mdio/Makefile b/drivers/net/mdio/Makefile
index e02c66a02545..3680c781c806 100644
--- a/drivers/net/mdio/Makefile
+++ b/drivers/net/mdio/Makefile
@@ -11,6 +11,7 @@ obj-$(CONFIG_MDIO_BCM_IPROC)		+= mdio-bcm-iproc.o
 obj-$(CONFIG_MDIO_BCM_UNIMAC)		+= mdio-bcm-unimac.o
 obj-$(CONFIG_MDIO_BITBANG)		+= mdio-bitbang.o
 obj-$(CONFIG_MDIO_CAVIUM)		+= mdio-cavium.o
+obj-$(CONFIG_MDIO_CS75XX)		+= mdio-cs75xx.o
 obj-$(CONFIG_MDIO_GPIO)			+= mdio-gpio.o
 obj-$(CONFIG_MDIO_I2C)			+= mdio-i2c.o
 obj-$(CONFIG_MDIO_IPQ4019)		+= mdio-ipq4019.o
diff --git a/drivers/net/mdio/mdio-cs75xx.c b/drivers/net/mdio/mdio-cs75xx.c
new file mode 100644
index 000000000000..61b88c7c6726
--- /dev/null
+++ b/drivers/net/mdio/mdio-cs75xx.c
@@ -0,0 +1,222 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/math64.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_mdio.h>
+#include <linux/phy.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/property.h>
+
+#define PER_MDIO_CFG			0x00
+#define   MDIO_CFG_MANUAL		BIT(0)
+#define   MDIO_CFG_DIVIDER		GENMASK(31, 16)
+#define PER_MDIO_ADDR			0x04
+#define   MDIO_ADDR_PHY			GENMASK(4, 0)
+#define   MDIO_ADDR_REG			GENMASK(12, 8)
+#define   MDIO_ADDR_READ		BIT(15)
+#define PER_MDIO_WRDATA			0x08
+#define PER_MDIO_RDDATA			0x0c
+#define PER_MDIO_CTRL			0x10
+#define   MDIO_CTRL_DONE		BIT(0)
+#define   MDIO_CTRL_START		BIT(7)
+
+#define CS75XX_MDIO_POLL_US		20
+#define CS75XX_MDIO_TIMEOUT_US		10000
+#define CS75XX_MDIO_DEFAULT_HZ		2500000
+#define CS75XX_MDIO_FRAME_CYCLES		80
+
+struct cs75xx_mdio {
+	void __iomem *base;
+	unsigned long apb_rate;
+	unsigned int timeout_us;
+	u16 divider;
+	bool suspended;
+};
+
+static u64 cs75xx_mdio_frame_us(struct cs75xx_mdio *priv, u32 divider)
+{
+	/* Allow for frame overhead in addition to the 64 Clause 22 bits. */
+	return DIV64_U64_ROUND_UP(2ULL * divider * CS75XX_MDIO_FRAME_CYCLES *
+				  USEC_PER_SEC, priv->apb_rate);
+}
+
+static int cs75xx_mdio_configure(struct cs75xx_mdio *priv)
+{
+	u32 cfg = readl(priv->base + PER_MDIO_CFG);
+	u32 previous = FIELD_GET(MDIO_CFG_DIVIDER, cfg);
+
+	/* Switching from active automatic polling can stall the engine. */
+	if (!(cfg & MDIO_CFG_MANUAL))
+		return -EOPNOTSUPP;
+
+	/* Finish any outstanding manual frame at its original MDC rate. */
+	fsleep(cs75xx_mdio_frame_us(priv, previous ?: U16_MAX + 1U));
+	cfg &= ~MDIO_CFG_DIVIDER;
+	cfg |= FIELD_PREP(MDIO_CFG_DIVIDER, priv->divider);
+	writel(cfg, priv->base + PER_MDIO_CFG);
+	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
+	return 0;
+}
+
+static int cs75xx_mdio_wait(struct cs75xx_mdio *priv)
+{
+	u32 val;
+
+	return readl_poll_timeout(priv->base + PER_MDIO_CTRL, val,
+				  val & MDIO_CTRL_DONE, CS75XX_MDIO_POLL_US,
+				  priv->timeout_us);
+}
+
+static int cs75xx_mdio_xfer(struct mii_bus *bus, u32 addr, u16 data)
+{
+	struct cs75xx_mdio *priv = bus->priv;
+	int ret;
+
+	if (priv->suspended)
+		return -EHOSTDOWN;
+
+	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
+	writel(addr, priv->base + PER_MDIO_ADDR);
+	if (!(addr & MDIO_ADDR_READ))
+		writel(data, priv->base + PER_MDIO_WRDATA);
+	writel(MDIO_CTRL_START, priv->base + PER_MDIO_CTRL);
+
+	ret = cs75xx_mdio_wait(priv);
+	if (ret)
+		return ret;
+
+	if (addr & MDIO_ADDR_READ)
+		ret = readl(priv->base + PER_MDIO_RDDATA) & 0xffff;
+	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
+
+	return ret;
+}
+
+static int cs75xx_mdio_read(struct mii_bus *bus, int phy, int reg)
+{
+	return cs75xx_mdio_xfer(bus, MDIO_ADDR_READ |
+			       FIELD_PREP(MDIO_ADDR_REG, reg) |
+			       FIELD_PREP(MDIO_ADDR_PHY, phy), 0);
+}
+
+static int cs75xx_mdio_write(struct mii_bus *bus, int phy, int reg, u16 val)
+{
+	return cs75xx_mdio_xfer(bus, FIELD_PREP(MDIO_ADDR_REG, reg) |
+			       FIELD_PREP(MDIO_ADDR_PHY, phy), val);
+}
+
+static int cs75xx_mdio_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct cs75xx_mdio *priv;
+	struct mii_bus *bus;
+	struct clk *clk;
+	u64 divider;
+	u32 freq;
+	int ret;
+
+	bus = devm_mdiobus_alloc_size(dev, sizeof(*priv));
+	if (!bus)
+		return -ENOMEM;
+
+	priv = bus->priv;
+	priv->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(priv->base))
+		return PTR_ERR(priv->base);
+
+	clk = devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "failed to enable APB clock\n");
+
+	priv->apb_rate = clk_get_rate(clk);
+	if (!priv->apb_rate ||
+	    cs75xx_mdio_frame_us(priv, U16_MAX + 1U) > UINT_MAX / 2)
+		return dev_err_probe(dev, -EINVAL, "invalid APB clock rate\n");
+
+	divider = FIELD_GET(MDIO_CFG_DIVIDER, readl(priv->base + PER_MDIO_CFG));
+	if (device_property_present(dev, "clock-frequency")) {
+		ret = device_property_read_u32(dev, "clock-frequency", &freq);
+		if (ret || !freq)
+			return dev_err_probe(dev, -EINVAL, "invalid MDC clock rate\n");
+		divider = DIV64_U64_ROUND_UP(priv->apb_rate, 2ULL * freq);
+	} else if (!divider) {
+		divider = DIV64_U64_ROUND_UP(priv->apb_rate,
+					     2 * CS75XX_MDIO_DEFAULT_HZ);
+	}
+	if (divider > U16_MAX)
+		return dev_err_probe(dev, -ERANGE, "MDC clock rate too low\n");
+
+	priv->divider = divider;
+	priv->timeout_us = max_t(u64, CS75XX_MDIO_TIMEOUT_US,
+				 2 * cs75xx_mdio_frame_us(priv, divider));
+	ret = cs75xx_mdio_configure(priv);
+	if (ret)
+		return dev_err_probe(dev, ret, "firmware left automatic MDIO polling active\n");
+	platform_set_drvdata(pdev, bus);
+
+	bus->name = "cs75xx-mdio";
+	bus->read = cs75xx_mdio_read;
+	bus->write = cs75xx_mdio_write;
+	bus->parent = dev;
+	snprintf(bus->id, MII_BUS_ID_SIZE, "%s", dev_name(dev));
+
+	return devm_of_mdiobus_register(dev, bus, dev->of_node);
+}
+
+static int cs75xx_mdio_suspend(struct device *dev)
+{
+	struct mii_bus *bus = dev_get_drvdata(dev);
+	struct cs75xx_mdio *priv = bus->priv;
+
+	guard(mutex)(&bus->mdio_lock);
+	priv->suspended = true;
+	return 0;
+}
+
+static int cs75xx_mdio_resume(struct device *dev)
+{
+	struct mii_bus *bus = dev_get_drvdata(dev);
+	struct cs75xx_mdio *priv = bus->priv;
+	int ret;
+
+	guard(mutex)(&bus->mdio_lock);
+	ret = cs75xx_mdio_configure(priv);
+	if (ret) {
+		dev_err(dev, "manual MDIO mode was lost during sleep\n");
+		return ret;
+	}
+
+	priv->suspended = false;
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(cs75xx_mdio_pm_ops, cs75xx_mdio_suspend,
+				cs75xx_mdio_resume);
+
+static const struct of_device_id cs75xx_mdio_of_match[] = {
+	{ .compatible = "cortina,cs7542-mdio" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, cs75xx_mdio_of_match);
+
+static struct platform_driver cs75xx_mdio_driver = {
+	.probe = cs75xx_mdio_probe,
+	.driver = {
+		.name = "cs75xx-mdio",
+		.of_match_table = cs75xx_mdio_of_match,
+		.pm = pm_sleep_ptr(&cs75xx_mdio_pm_ops),
+	},
+};
+module_platform_driver(cs75xx_mdio_driver);
+
+MODULE_AUTHOR("Fil Dunsky <filipp.dunsky@gmail.com>");
+MODULE_DESCRIPTION("Cortina CS75xx MDIO bus driver");
+MODULE_LICENSE("GPL");

-- 
2.53.0


