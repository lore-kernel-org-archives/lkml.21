Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797184318;
	b=aIG/S5/VjXYVeeojFWZhlsfRxuY7LcyTAgmm/Z2bLZGyA+StnM590TFR4pgs3yZ7ixzH
	 fiB7qrwlTGDii22w0jwTQy9tAb0VX6XSE2FJEyuFTuSMTBrmUjdGVFGVHApf0XYg6JvD6
	 ozlueKXQZCgEegVndqNJjl9GwYx7GpOzLOzlvNbkziiKPOUWLum7UfxxYqngTTgX8XZZx
	 FvemplC6LUtY1ZuLb6I/45x+2lHlvYm0HFI5x1fbItx6DJLSQ2TxaCWMPIQSO3P2bqR2X
	 6D0Pb9m5T9xHf45qQdj51JY1EXTD/s0jjGXJFjG+Fk4o0bkk+z5hSGOxv4G4axSWTCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184318;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HRPIDcE8vhlpu9Tzu/gu2hN16TwH21JqPjAjMciEbiM=;
	b=oxExmBt5yPJQ43lXscajDoEoUGCbkdbotTd4L6Gio+kQRrfzVwjrTNE4OHXYHCPnfAI5
	 9I0aXEj3gY5G7t+LeWl1bgXCw/458oLrElMlGtkTpHlXuhd94UrpsLbFvoXM2C9U8ehhh
	 7Ftu3ICPX82R605l9t6OkD9HvcBdNJYGt+0aeHE8jA5pQFSHJgao7a8cQj1D9bOaeDhjo
	 x85aBqhhYiNGrGED5nWSOW/n+Dd7NTdcf29SdYxrc+HcKApdd7EIBJaJUtZTBE51OvyOu
	 aMwTIc3i9ebPNDETa+wiWCWXGMWbWRdnQA8D9l8igwm4YiBvOjnaHDmkn2e8DoHHKeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3h9YEcR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B37606A68B;
	Sun, 13 Dec 2026 17:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3h9YEcR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797184318;
	b=0DPK6EZXn+oVamuLodzAhGsb2rCF8YR+t/QGBijHJMx0mU4Q51IGRRFytvtywZ5nDkJ2
	 wCO/U+2BmY8V4Qqbdq4wVznSqBWZ46E4wJvH9njpNMcHe2l0HsYg3/oGT/NjIT6qhIftc
	 Mkk4/k03BiG93tXg4+Q0tLaz1bdk29NbSFM9KdBzYOAsKWDPn5xe3S7QWYs5oI1GPrCu3
	 BmZudLH3mGRxUQ5KJCUY62uebg+cf05/s2anMcNsNC+aM/T9Ri5qutsl/LhkDsoJjG5LE
	 nRMgH8LyH0yPzD19VtRFwNYq2A+bHTcpZ2L7UYGMfBn+f7LOGuwU31OP0PoA+iDQrQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797184318;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HRPIDcE8vhlpu9Tzu/gu2hN16TwH21JqPjAjMciEbiM=;
	b=gKQUl9J28RtRL3mQeadebn1x0ibC6ZykiqnO3XY4ruBElVdvwFcNpd0FA1+xMkm7dZ5w
	 CoNl9Xv7Yh8Yd0xz8gpZEmtwj7rpfZBIm1FlnKgLNVJkDeLTz7ZCgcazA832Oqecz1cpf
	 dgW5hVPaK+B1P8b+EHlWREdYvfXQKB1VjGWtr3CwEJemRzZgXSTJRUnm324H9jkyz7eMP
	 gtfbXXKg46MsuYbEi3cMLM8Gt1IVP5aZZ4Jd1Vh95wL6taFKrYADfspkeRIcKP7FWESdt
	 RYvhGokDj6YhX5c6P2q1VgZ8ky5LyG0mpHKWsqkKQAY4SjE9+bLE5LxXppKWVYA9Y4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A4DE1F01563;
	Sun, 13 Dec 2026 17:51:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184318;
	bh=HRPIDcE8vhlpu9Tzu/gu2hN16TwH21JqPjAjMciEbiM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I3h9YEcRSIrWGnLFJlbUh8Fx8JIRtbXaTbvvQlWT1G+vDc0uPtCDXHnx3I3gjaw+I
	 3T+Jn5oFPs/MJhVNJUfnuaUWn2gCqEH/+UoKQScYkNqDZCSUeEVDhQ0ycnbImKya0r
	 cEKz6GwxT0lLq8PCxvljO755T94qaMCxq4V+HxE5um+t79THt5tX/pnMCKjSQeJXC5
	 5gJVmY9/AR0c4wKLo0c9eE8QN37QSet9sPRMBXC7Fd5xGBxTHSaTYTWHYgBj9Pa0V+
	 iiQFlGW8JHkFPSGvSXHNs9lmcqVXHmXnEu4YDyHL2qmTht89HH9w4LzP0ZhpQHLGpG
	 EiEoZVqeDOhSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E4A15361F;
	Sun, 13 Dec 2026 17:51:56 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 20:51:56 +0300
Subject: [PATCH net-next v11 2/3] net: mdio: Add Cortina CS7542 bus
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
Message-Id: <20261213-b4-cs7542-mdio-v11-2-bf2c61c09dd7@gmail.com>
References: <20261213-b4-cs7542-mdio-v11-0-bf2c61c09dd7@gmail.com>
In-Reply-To: <20261213-b4-cs7542-mdio-v11-0-bf2c61c09dd7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797184314; l=10495;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=VaMMwf9YArqn9pCcNzLHxZ09djUmEtcbZF4MYChecsY=;
 b=bUqxUuA/ITW6iF9occvlMnvb+O6jSSeLfep7n3JJtJzknuF3hUKFVcA2/U11X1DbJu3Mwp3lt
 cVD2lJji7k0CjX7GbPes6A/+bO7YlTecv4Hgu+dh/YYVOGaZQqJytTo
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
firmware otherwise. With neither, limit MDC to 2.5 MHz. Scale the
poll timeout for slow MDC rates.

Read the result before acknowledging DONE. On Almond+ START stays
asserted during a slow manual frame, even when the software timeout
expires. Wait for START to clear before touching the divider or the
command registers, then discard any late DONE before the next frame.

Require firmware to leave the controller in manual mode. On Almond+
switching from active auto-poll stalled subsequent manual transfers,
including after the slot maps were disabled.

Keep APB enabled and serialize system sleep with transfers using the
MDIO bus lock. A MAC managing PHY power may leave its PHY polling
during suspend. Check manual mode and restore a changed divider for
such requests as well as on resume. Never issue a manual command if
firmware has switched to automatic polling.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/net/mdio/Kconfig       |  12 ++
 drivers/net/mdio/Makefile      |   1 +
 drivers/net/mdio/mdio-cs75xx.c | 257 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 270 insertions(+)

diff --git a/drivers/net/mdio/Kconfig b/drivers/net/mdio/Kconfig
index 6f272fae4bb5..a8b40aaee40a 100644
--- a/drivers/net/mdio/Kconfig
+++ b/drivers/net/mdio/Kconfig
@@ -87,6 +87,18 @@ config MDIO_BCM_UNIMAC
 config MDIO_CAVIUM
 	tristate
 
+config MDIO_CS75XX
+	tristate "Cortina Systems CS7542 MDIO controller"
+	depends on OF_MDIO && HAS_IOMEM && COMMON_CLK
+	help
+	  Support Clause 22 PHY register access through the CS7542 MDIO
+	  controller. Set MDC from clock-frequency if present. Otherwise
+	  keep a nonzero firmware divider or choose a rate up to 2.5 MHz.
+	  Transactions use bounded polling.
+
+	  To compile this driver as a module, choose M here. The module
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
index 000000000000..89e97380ce89
--- /dev/null
+++ b/drivers/net/mdio/mdio-cs75xx.c
@@ -0,0 +1,257 @@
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
+/* START remains set while a manual frame is on the wire, including
+ * after a software timeout. Do not clear DONE or replace the address
+ * until the previous command has finished.
+ */
+static int cs75xx_mdio_wait_idle(struct cs75xx_mdio *priv)
+{
+	u32 val;
+
+	return readl_poll_timeout(priv->base + PER_MDIO_CTRL, val,
+				  !(val & MDIO_CTRL_START), CS75XX_MDIO_POLL_US,
+				  priv->timeout_us);
+}
+
+static int cs75xx_mdio_configure(struct cs75xx_mdio *priv)
+{
+	u32 cfg = readl(priv->base + PER_MDIO_CFG);
+	u32 previous = FIELD_GET(MDIO_CFG_DIVIDER, cfg);
+	int ret;
+
+	/* Switching from active automatic polling can stall the engine. */
+	if (!(cfg & MDIO_CFG_MANUAL))
+		return -EOPNOTSUPP;
+
+	/* Allow one firmware frame at its original MDC rate. */
+	fsleep(cs75xx_mdio_frame_us(priv, previous ?: U16_MAX + 1U));
+	ret = cs75xx_mdio_wait_idle(priv);
+	if (ret)
+		return ret;
+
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
+	/* A MAC managing PHY power may keep polling across system sleep.
+	 * The APB clock stays enabled. Check for lost context before
+	 * issuing a command while the resume callback is still pending.
+	 */
+	if (priv->suspended) {
+		u32 cfg = readl(priv->base + PER_MDIO_CFG);
+
+		if (!(cfg & MDIO_CFG_MANUAL))
+			return -EOPNOTSUPP;
+		if (FIELD_GET(MDIO_CFG_DIVIDER, cfg) != priv->divider) {
+			ret = cs75xx_mdio_configure(priv);
+			if (ret)
+				return ret;
+		}
+	}
+
+	ret = cs75xx_mdio_wait_idle(priv);
+	if (ret)
+		return ret;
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
+		return dev_err_probe(dev, ret, "failed to configure manual MDIO mode\n");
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
+		dev_err(dev, "failed to restore manual MDIO mode: %d\n", ret);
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


