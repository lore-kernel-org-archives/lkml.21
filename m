Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796481424;
	b=AG8ZS1fscVGkkGtk5LbLmaguEhjdeEYlfSGOdn7P9WarZ0DDmvqEId67YQZk6bp9NUUL
	 zsm/d++p5sbEF3omMb29M2/95NAnjyjdxz0KAanoiSytCtBh+ZM+ZrOuQHubDpzM13HPs
	 sY4O8hCK7IaMyhv+uG4eo4dyUYBhKg4vORiZdTKlZa3q78SVZgpgwHvKGFxxo6xxZIY+k
	 2uht1E0AcsFmRYX8/nGvg/PkRFMMe1g0SbarB9AFQP+42SHyAGM9zV42EKYO2TmZMhgGY
	 OdP53oEajPC46CogXwbUwwB+nukVqsNCVCNziXRBN7lmiQbKKFM76JelkRZ8QMXik5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481424;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eT5/SGb9snglR73QY+7X7CtWAof3UPEMpyolMqarV4g=;
	b=vy/IIz/tkq46e+FjGa/vbtzojdEnnZJ/8T49aVCH8cglHi9jgULuqsP7j+OIWHrBogci
	 Dl0wtgFzHwAov9sRp4rSJuwokl/oCeVefiBrhnaM/yeP+TsayK1kC/pphHHEqSGc51vDp
	 DTWWNOuxrtd8LG71wvwNHZAzlkDZYuXs4DWXB4PXwIEO0fHB9zsDB3tWQj5QtaFhWrWDK
	 YHnbGpwOOwLNUfMy1c/Whc9Xx7w78NAmK9d8SVQgtHUQeNI+FjMXdcpSgjEwRIyljpdQY
	 sLWb9AdThvMaq4EWgNNg2606vK7lQS5kYYljgIEJj32Qu/cob4ofz9R4nuO1xuUGBTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekb3Jyu6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC11D606A335;
	Sat,  5 Dec 2026 14:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekb3Jyu6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796481424;
	b=uESxMgt4jFx2vG8fTOkXWuIgbI4GdxQYgNdxrcWVgBff3p6S/Km82w+7Htuk8eOxQPns
	 6z9veJ/Ai/jnsybY52vtqBNMWWGPjzlf9T8YQ+bYunGiUlVTXuOSwJnJ7pG5YTLTz4Ndl
	 gtpLgohjEW9mL84u1lkAueDXS6m4pHpO9/rKPLM5nykhBOWCJ1D4oL0qqgmSwSNGIvJAD
	 pDtfP7LdCdb9K4+mO1pX+4lE+Xz7mlvhCHdhn4oqOVUolJ76xKyB8NKdgbcivEQV2Lrns
	 83KvyXZhOZNueWmQlFf+pAkehD4hSrjO0Mc2Eqt3V0Sb+iLulsFy8aRdYdSAkc6F+8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796481424;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eT5/SGb9snglR73QY+7X7CtWAof3UPEMpyolMqarV4g=;
	b=xsFA3rwfN0d1b/acJEuBAouIycZFIyWle9aiVRoXOEnPZMhK8swdYl/dE/t4Qoi3vEkn
	 8A+2LAfZn+7wi5qnwwRNH78cBWciL+pp2WJ3UQNKGl6c/+uo3xtNSIYkFgxTuW9GlDqpt
	 IVSP45Nby9XJ3yqA8rspm5mX8QgaWF3zaP7bSi8d/SQ8NEXuXlRUxJp9Aps6bj9wcX85F
	 8E8UdoPZwQIhXDPMFZkvVwLp0zBfKu/TeRmQcOwMNPjVsGloKFVt0YlcUMSr5CVVS1rwp
	 g98xvSBtSlrgKdh8XmexZB0NSAlqYdzVUQNJ0K1wmlng03QRCowzIKwB8Hq0sxetULw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 987E81F00A10;
	Sat,  5 Dec 2026 14:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796481424;
	bh=eT5/SGb9snglR73QY+7X7CtWAof3UPEMpyolMqarV4g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ekb3Jyu6CFkUPdKAWzLf3kZvfoHTskPICWmUEGk3PY1zLs+LwU84HkMmhcF1jCwHb
	 VMnSQPVyIwNoLooHi1DqoOXoTdHvh77Lknd0b+rivcw6XMszcUYYBgnk4XoXPSHWA8
	 VCCB6+D7GYQea+1A7qgph64BRjJ7tEP/dxPy1+YytMnT4tTauyw42eumA5rzS7Ps1d
	 I6+Pmti5pEn7y3fsQdF8+yJSkeAYSYNgcUKvYyXcdEE/V1Lo704lR2f5exnK+rSZWQ
	 yU9kMMEUNShaTLyJKt6aj5bMpxY6qTT/ZSP5O6fDeUnUQQkANPhOBwGN7oY3T+qSR/
	 /EOC1QPwtXuTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2428550375;
	Sat,  5 Dec 2026 14:37:03 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 17:37:01 +0300
Subject: [PATCH net-next v6 2/3] net: mdio: Add Cortina CS7542 bus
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
Message-Id: <20261205-b4-cs7542-mdio-v6-2-228e312ff14b@gmail.com>
References: <20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com>
In-Reply-To: <20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796481420; l=6581;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=KmPBeV5W98OY6DAClHlbTil61nVwmqqO+CE1Oo2NmXA=;
 b=G0PVpURD728Rhq2j3wEc3zUWsVD/oJhUdJUS9R4IxzATx8ZTa0FPef0nvRpym3pjb0lOhOT+V
 H+7UII7TZ7WBpYb3YWzlQ6CkX+mj1U19WqreoJuFkCkOYMrIXqJxQn7
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Support Clause 22 reads and writes through the CS7542 management
interface. Retain the firmware-configured prescaler and unrelated
configuration bits while enabling manual operation.

Use sleepable polling for the bounded wait in the MDIO bus callbacks.
Report timeout errors directly without tracking a pending transaction.
Use managed bus allocation and registration to cover probe failures
and removal.

Acquire and enable the required APB input before accessing registers,
and retain it for the lifetime of the registered bus. Managed bus teardown
runs before the managed clock is disabled. The firmware MDC prescaler is
preserved; no clock-rate or divisor programming is introduced.

Allow a 6 to 20 us timer window between register checks instead of
requesting usleep_range(1, 1). The first check remains immediate
and the transaction timeout remains 10 ms.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/sashiko-outbox-251027@kernel.org/
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/net/mdio/Kconfig       |  12 ++++
 drivers/net/mdio/Makefile      |   1 +
 drivers/net/mdio/mdio-cs75xx.c | 128 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 141 insertions(+)

diff --git a/drivers/net/mdio/Kconfig b/drivers/net/mdio/Kconfig
index 6f272fae4..3fd35d6be 100644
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
index e02c66a02..3680c781c 100644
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
index 000000000..48d755bb7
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


