Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630085;
	b=NenghWm7XnKbDBAAV2kVA8U9wD5/DsgxyBiS5h/FuoQtfFbX3KvpPPBNCm4qubahznYb
	 5XCC9NS/VtVL1+MBb/zNCQJwnu5JfOYTFHmr6yygnNN3r+ybn7kWuQN3SA8hiIjZo2Eay
	 3s6nihvShq1J6x7Kf7pOkchYd6LTuWLTN1G3hgKqiSKasHVQwxWUkv0z9wSX0lrza5pSp
	 YHigwWmvGCWL8KeyLBqoPt6U0ccb8srEFt4T5e75AypaoDiEhZ4bPHzFrR06I6sanfLow
	 r3BYmhoVa+S8G2dP0QnO+cSO+7YDh3zkRBwwGj5lCL/QqM5Tbhf1ViwTOe5kvP6Gcsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630085;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xM9qEmJcdeFHG495h38xQniBU4io91t+2+TXyaTjgNM=;
	b=BfBdomaxOQJK680sjW1RWObUPazrdYCtpKs1Q/OUcn4ZGa4EhHtMw7Ariz/ljsJxJAu5
	 HdQB8HFCPFqf5Fenh6yVxl1nQbIRingJqF3/pDe6R9Ou0v5v2NehB98oDdzkHwLw1kU51
	 oTD5N0m5g+V4DQNZT34pG7Jp3knEQIVO3/vLZZWSjbe00WhJ0gIRbEilCEhok5orYgwG3
	 QXgkVmuTRLVWB8MTyqSucPEcAxk4Sc+Ls2J7zGtYsTp7gFxp2kYSjc3rBd7ZVEVFX89Cf
	 FYu4XA71KlQeSrD2ysVkK72lY+E0TRyL2xUWJdI9nJrenLrPhPhHN7fodT4HyuXh/Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6QV5bEB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B4B606A330;
	Mon,  7 Dec 2026 07:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6QV5bEB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796630084;
	b=1/hA4EzOXyDnXV25rPdl/P91Mwqwz5as5ehSkQjF+s4JaNU1U1FU+w/U/pet9AQ5trxT
	 EVWPwCgppghOjIxNsvjflyclq8iaO/A54zYYRt+AsCBSNTtrf1Rm1umLKKTWF/PZp+pdE
	 QEhXXI0EIvzrQi8zhWQP7qjDUKcPWgv0ZtxTdtrRxEUwC39lDxVQZE1aKteVfuaNxgA7E
	 qhps4TUmZEluiD84oAUcg8Lt1vLDHPCJuih8W2LZjSFQQP/shPMFSlqm5Wl6twCyloMk4
	 uEDJ0pOgqLWbvGPCM8RbYHo/lsxhUb/fLQaaE+zbxejMWFSyIdjJY7JVtwFSKJsYJGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796630084;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xM9qEmJcdeFHG495h38xQniBU4io91t+2+TXyaTjgNM=;
	b=N0nf5F2Ic3/e11Zs/my6tf1T0EX7KwNk+8R6gXJwBS64ivAefU+sNHrxbRvpSVs+DnAd
	 VNdO0gpKjGqIx8bJcoPDloHMKv1x3/wWW/YwWq5iT1PcjUnD9hjap5q9dHI8sZT8Sc8nO
	 3+GXvO8Ki5PXCfWzUDcGQZKr8k0KVuCOug6e0CV/HFkEuvaknqXNYdpCQM1h/1kAZ8TQt
	 SSEkcMWtL2bTAtao5GyevFGWp9v72jRIaTvltRL+V8zcmPMwPEpZq87lKPOcj9WK04vVD
	 OkX0POOfImAxdHYaIkc+iLqf947kFYnM1VmQhY+rJzMxM8akgM/NE4P0yDhXdfghTrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C2AE51F00A10;
	Mon,  7 Dec 2026 07:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630084;
	bh=xM9qEmJcdeFHG495h38xQniBU4io91t+2+TXyaTjgNM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O6QV5bEBPSVWcqkv/uKBhw6vnCjPnJbcwEd3gSP441wGyRsV22hz0arZXk81rI4rF
	 zUoZ0q5qqG8gTz5/W3N8xXuGJ1YJYJ5XVHaqQnu7bFLLyqLB+Pno47t6llxe11WhQ7
	 KWzI70nwTsYrfkQmpkimWFQMmr5CcT55F/34+K5bOcxakT8GnuAi9KICF4f9OgGUGx
	 Z0nvrFNS9GJ3dETgWJzKyLbLJIJRLrjP5ccRHFr4uIOJzr53DRFQW4HkjKFuRORjR1
	 cto4ydSceUva8NbZ6tZwsrcIZSsKEhuhaHJ13tGSaLl5yC+bpL06HXxxgGVWVxFhwv
	 ynjU4bq+VAEJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4FAE550B9C;
	Mon,  7 Dec 2026 07:54:43 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 10:54:42 +0300
Subject: [PATCH net-next v7 2/3] net: mdio: Add Cortina CS7542 bus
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
Message-Id: <20261207-b4-cs7542-mdio-v7-2-6c0301b27eaf@gmail.com>
References: <20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com>
In-Reply-To: <20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796630080; l=6003;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=tWaED5R1GeuzFaneLfny7icP18I5eSlfVq9D689JUQ0=;
 b=9oiXWtZT4mz1asrcBEUWTU3gVnjC05u0tRchZ7yGVx4y6FA7vqpqw6pmp7p/oxxK3TFOhFUA0
 bXj87M84bUrD9sXpgQVU3HyyjKRGnCd8OiSqLuaS2eswN0SV6E4l1ou
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Register an MDIO bus for Clause 22 reads and writes through the CS7542
management interface. Enable software-initiated transactions while
preserving the MDC prescaler and unrelated configuration bits.

Bound each transaction with sleepable polling of the completion bit.
Enable the APB clock before accessing the controller and retain it until
after the managed MDIO bus has been unregistered.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/net/mdio/Kconfig       |  12 ++++
 drivers/net/mdio/Makefile      |   1 +
 drivers/net/mdio/mdio-cs75xx.c | 128 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 141 insertions(+)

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
index 000000000000..48d755bb7449
--- /dev/null
+++ b/drivers/net/mdio/mdio-cs75xx.c
@@ -0,0 +1,128 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_mdio.h>
+#include <linux/phy.h>
+#include <linux/platform_device.h>
+
+#define PER_MDIO_CFG			0x00
+#define   MDIO_CFG_MANUAL		BIT(0)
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
+
+struct cs75xx_mdio {
+	void __iomem *base;
+};
+
+static int cs75xx_mdio_wait(struct cs75xx_mdio *priv)
+{
+	u32 val;
+	int ret;
+
+	ret = readl_poll_timeout(priv->base + PER_MDIO_CTRL, val,
+				 val & MDIO_CTRL_DONE, CS75XX_MDIO_POLL_US,
+				 CS75XX_MDIO_TIMEOUT_US);
+	if (!ret)
+		writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
+	return ret;
+}
+
+static int cs75xx_mdio_read(struct mii_bus *bus, int phy, int reg)
+{
+	struct cs75xx_mdio *priv = bus->priv;
+	int ret;
+
+	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
+	writel(MDIO_ADDR_READ | FIELD_PREP(MDIO_ADDR_REG, reg) |
+	       FIELD_PREP(MDIO_ADDR_PHY, phy), priv->base + PER_MDIO_ADDR);
+	writel(MDIO_CTRL_START, priv->base + PER_MDIO_CTRL);
+	ret = cs75xx_mdio_wait(priv);
+	if (ret)
+		return ret;
+	return readl(priv->base + PER_MDIO_RDDATA) & 0xffff;
+}
+
+static int cs75xx_mdio_write(struct mii_bus *bus, int phy, int reg, u16 val)
+{
+	struct cs75xx_mdio *priv = bus->priv;
+
+	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
+	writel(FIELD_PREP(MDIO_ADDR_REG, reg) | FIELD_PREP(MDIO_ADDR_PHY, phy),
+	       priv->base + PER_MDIO_ADDR);
+	writel(val, priv->base + PER_MDIO_WRDATA);
+	writel(MDIO_CTRL_START, priv->base + PER_MDIO_CTRL);
+	return cs75xx_mdio_wait(priv);
+}
+
+static int cs75xx_mdio_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct cs75xx_mdio *priv;
+	struct mii_bus *bus;
+	struct clk *clk;
+	u32 cfg;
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
+	/*
+	 * Select software-initiated accesses instead of automatic PHY polling.
+	 * Read-modify-write preserves the firmware MDC prescaler in bits 31:16.
+	 */
+	cfg = readl(priv->base + PER_MDIO_CFG);
+	cfg |= MDIO_CFG_MANUAL;
+	writel(cfg, priv->base + PER_MDIO_CFG);
+	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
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
+	},
+};
+module_platform_driver(cs75xx_mdio_driver);
+
+MODULE_DESCRIPTION("Cortina CS75xx MDIO bus driver");
+MODULE_LICENSE("GPL");

-- 
2.53.0


