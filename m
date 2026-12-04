Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385783;
	b=MqHJVtLoAU66fWe6R8RSFfuQlmxZKZwqXE7A7lvsesNWw5mjrp1KYxFno7ipWTQXmaP1
	 /4lxp0+tu+MzlQlKUFTpOqPJB8VNsgBj4ovvkkiWNLs6B7XrWNyb7/SLH+8i2GH2eSwxJ
	 oaSoBxYFH4I4QuaF4cLk9iTb9k3++QhB4Fsc1/BX7YHuk+Q+7CtfI5J2lTF4x3qd09j6G
	 yxdPfeiJbyx6RE3fEfQXT2cAKR89GsTiMfg6XiFesF37eXlswr1nJhaAoDrq1wYmFG2rW
	 sqid1/McMQpkEQM4rg7rwpEAhxCiwpMIJ5z0TSGmHxl1VFnaXC6kfrzYvzLcSWvOw5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385783;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=+7bgzgGaSm89QRYmEgBRoytz2wQBe/2ALE8AZSv7iBU=;
	b=eebaKiz+12sFP5/kT2HueCVZjbiyac+/c3rFqsBLsXBWY1j4x8LAFPy071DiLKyS3Vjy
	 FgOPN0RaWpFBMkMcLJnSdjgAUhfkQM/7Tm2tBYPvIcJQOMwQqHw5cy3DhI+NEizLxKBz/
	 1WOFzzxe7UIRLznCgVbbJ6y1ojU3BiyIhmY8JQ8AGLHyMXlCmKEwqm4NesyaLq//am90w
	 4R4hiX6JSHjVOjpwdwBVlTVM8/+cwb0oTy+8D4lCRine94o8hLucGjBk4V/vSJMQVdTIX
	 TR/6efxM9vZltn9ZBwuTwnDu4tLzfuj49VuLPg+KBU9VBRdxl2vlbzTq+6KQasHI4FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=xqQtP+e2;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE135606A333;
	Fri,  4 Dec 2026 12:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE135606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=xqQtP+e2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796385783; x=1827921783;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=CqTKVLfH7xb+vWNNIhe4FEbCol8l3HxNfyquKjpMpuw=;
  b=xqQtP+e2UOCnFgVdFbysdS/z1CgDUWmKTxj0yx+Mwp1SGWT9D9S1Mx43
   SB8mHtQaeLRJahLqL3ojAROxVh05eniMnFE888zT4rKGOM5BGVdmbkty9
   G0ArCV0wZIipZ0fm4gjg9ezMeL0LVdY85f2TL8eXbsXrNJkPS57sH3yNX
   6BgeI+rT85xqLttsxm3pzP/zPrqrT1QdeYpyVOxj+SdiLqidnblyV40mG
   OXj6MyNvT1BmVY2iXLhFk12XNz+wTAMKRbi12wqqjAm2N/vCG2xgoacPm
   ryGP0LyKPvx0MQbJBD7iXJIUn866unhuarhEEqnyevLrhCO8pBTjaJDvy
   A==;
X-CSE-ConnectionGUID: oUjOLyK4QDOp69/aiBVP4A==
X-CSE-MsgGUID: +V1B1M2GQoiJ8E79tlunMA==
X-IronPort-AV: E=Sophos;i="6.29,78,1794898800"; 
   d="scan'208";a="67465249"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 05:03:02 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 4 Dec 2026 05:03:01 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Fri, 4 Dec 2026 05:02:59 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Fri, 4 Dec 2026 13:02:40 +0100
Subject: [PATCH v2 5/5] mfd: ocelot: Read LAN9645x registers in a single
 SPI transfer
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
Content-Transfer-Encoding: 8bit
Message-ID: <20261204-mfd-ocelot-add-lan9645x-support-v2-5-d0b811aebfbf@microchip.com>
References: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
In-Reply-To: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
To: Colin Foster <colin.foster@in-advantage.com>, Lee Jones <lee@kernel.org>,
	<UNGLinuxDriver@microchip.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Richard
 Cochran" <richardcochran@gmail.com>
CC: <mfd@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<netdev@vger.kernel.org>, <devicetree@vger.kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: b4 0.15-dev

A register read is three SPI transfers: the address, the padding bytes
and the value. The SPI controller handles each transfer separately, with
its own setup and interrupt.

Read the address, the padding bytes and the value of a LAN9645x register
in one full duplex transfer instead, which removes the handling of two
transfers from every read. The three transfer read works on the
LAN9645x as well, this only reduces the cost of a read. The transmit
and receive buffers are allocated per regmap, so the regmap lock
serializes their use. The transmit buffer stays zero after the
address, so a read only copies the address into it.

With the interrupt driven Atmel SPI controller of a LAN966x host at
25 MHz and a GPIO chip select, a register read takes 35.8 us instead of
62.2 us, with a standard deviation below 0.1 us over seven runs of
13800 reads.

Half duplex controllers and devices in 3-wire mode cannot transmit and
receive in one transfer, so fall back to the three transfer read for
them.

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
Changes in v2:
- Use separate transmit and receive buffers, so a read no longer clears
  the padding bytes (Lee)
- Copy the address and the value with memcpy() (Lee)
- Comment the three transfer read and the dummy buffer allocation (Lee)
- Decide on the single transfer read once in the probe instead of
  looking up the match data per regmap
---
 drivers/mfd/ocelot-spi.c | 87 ++++++++++++++++++++++++++++++++++++++++++++++--
 drivers/mfd/ocelot.h     |  7 +++-
 2 files changed, 91 insertions(+), 3 deletions(-)

diff --git a/drivers/mfd/ocelot-spi.c b/drivers/mfd/ocelot-spi.c
index eb040be91204..dd586f477339 100644
--- a/drivers/mfd/ocelot-spi.c
+++ b/drivers/mfd/ocelot-spi.c
@@ -13,6 +13,7 @@
  * Author: Colin Foster <colin.foster@in-advantage.com>
  */
 
+#include <linux/cache.h>
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/errno.h>
@@ -45,7 +46,12 @@
 #define LAN9645X_RESET_PADDING_BYTES	15
 #define LAN9645X_REG_ACCESS_TIME_US	2
 
+#define OCELOT_SPI_ADDR_SIZE		3
 #define OCELOT_SPI_MAX_PADDING_BYTES	15
+#define OCELOT_SPI_VAL_SIZE		4
+#define OCELOT_SPI_XFER_BUF_SIZE	(OCELOT_SPI_ADDR_SIZE + \
+					 OCELOT_SPI_MAX_PADDING_BYTES + \
+					 OCELOT_SPI_VAL_SIZE)
 
 static const struct resource vsc7512_dev_cpuorg_resource =
 	DEFINE_RES_REG_NAMED(VSC7512_DEVCPU_ORG_RES_START,
@@ -61,6 +67,12 @@ static const struct resource lan9645x_gcb_resource =
 	DEFINE_RES_REG_NAMED(LAN9645X_GCB_RES_START, LAN9645X_GCB_RES_SIZE,
 			     "devcpu_gcb");
 
+struct ocelot_spi_regmap_ctx {
+	struct device *dev;
+	u8 tx[OCELOT_SPI_XFER_BUF_SIZE] __aligned(ARCH_DMA_MINALIGN);
+	u8 rx[OCELOT_SPI_XFER_BUF_SIZE] __aligned(ARCH_DMA_MINALIGN);
+};
+
 static int vsc7512_spi_padding_bytes(u32 max_speed_hz)
 {
 	if (max_speed_hz <= 500000)
@@ -217,8 +229,60 @@ static const struct regmap_bus ocelot_spi_regmap_bus = {
 	.read = ocelot_spi_regmap_bus_read,
 };
 
+static int ocelot_spi_regmap_xfer_read(void *context, const void *reg,
+				       size_t reg_size, void *val,
+				       size_t val_size)
+{
+	struct ocelot_spi_regmap_ctx *ctx = context;
+	struct ocelot_ddata *ddata = dev_get_drvdata(ctx->dev);
+	struct spi_transfer xfer = {};
+	size_t off;
+	int err;
+
+	if (reg_size != OCELOT_SPI_ADDR_SIZE || val_size != OCELOT_SPI_VAL_SIZE ||
+	    ddata->spi_padding_bytes > OCELOT_SPI_MAX_PADDING_BYTES)
+		return -EINVAL;
+
+	off = OCELOT_SPI_ADDR_SIZE + ddata->spi_padding_bytes;
+
+	memcpy(ctx->tx, reg, OCELOT_SPI_ADDR_SIZE);
+
+	xfer.tx_buf = ctx->tx;
+	xfer.rx_buf = ctx->rx;
+	xfer.len = off + OCELOT_SPI_VAL_SIZE;
+
+	err = spi_sync_transfer(to_spi_device(ctx->dev), &xfer, 1);
+	if (err)
+		return err;
+
+	memcpy(val, &ctx->rx[off], OCELOT_SPI_VAL_SIZE);
+
+	return 0;
+}
+
+static int ocelot_spi_regmap_xfer_write(void *context, const void *data,
+					size_t count)
+{
+	struct ocelot_spi_regmap_ctx *ctx = context;
+
+	return spi_write(to_spi_device(ctx->dev), data, count);
+}
+
+static const struct regmap_bus ocelot_spi_regmap_xfer_bus = {
+	.write = ocelot_spi_regmap_xfer_write,
+	.read = ocelot_spi_regmap_xfer_read,
+};
+
+static bool ocelot_spi_full_duplex(struct spi_device *spi)
+{
+	return !(spi->controller->flags & SPI_CONTROLLER_HALF_DUPLEX) &&
+	       !(spi->mode & SPI_3WIRE);
+}
+
 struct regmap *ocelot_spi_init_regmap(struct device *dev, const struct resource *res)
 {
+	struct ocelot_ddata *ddata = dev_get_drvdata(dev);
+	struct ocelot_spi_regmap_ctx *ctx;
 	struct regmap_config regmap_config;
 
 	memcpy(&regmap_config, &ocelot_spi_regmap_config, sizeof(regmap_config));
@@ -227,7 +291,20 @@ struct regmap *ocelot_spi_init_regmap(struct device *dev, const struct resource
 	regmap_config.max_register = resource_size(res) - 1;
 	regmap_config.reg_base = res->start;
 
-	return devm_regmap_init(dev, &ocelot_spi_regmap_bus, dev, &regmap_config);
+	/*
+	 * Without single transfer reads, the address, the padding bytes and
+	 * the value of a read are sent as three transfers.
+	 */
+	if (!ddata->single_xfer_read)
+		return devm_regmap_init(dev, &ocelot_spi_regmap_bus, dev, &regmap_config);
+
+	ctx = devm_kzalloc_obj(dev, *ctx);
+	if (!ctx)
+		return ERR_PTR(-ENOMEM);
+
+	ctx->dev = dev;
+
+	return devm_regmap_init(dev, &ocelot_spi_regmap_xfer_bus, ctx, &regmap_config);
 }
 EXPORT_SYMBOL_NS(ocelot_spi_init_regmap, "MFD_OCELOT_SPI");
 
@@ -260,6 +337,7 @@ static int ocelot_spi_probe(struct spi_device *spi)
 		gcb_res = &lan9645x_gcb_resource;
 		ddata->if_ctrl = LAN9645X_IF_CTRL;
 		ddata->if_cfgstat = LAN9645X_IF_CFGSTAT;
+		ddata->single_xfer_read = ocelot_spi_full_duplex(spi);
 		reset_padding = LAN9645X_RESET_PADDING_BYTES;
 		padding = lan9645x_spi_padding_bytes(spi->max_speed_hz);
 		break;
@@ -274,8 +352,13 @@ static int ocelot_spi_probe(struct spi_device *spi)
 				     "SPI clock of %u Hz needs more than %d padding bytes\n",
 				     spi->max_speed_hz, OCELOT_SPI_MAX_PADDING_BYTES);
 
+	/*
+	 * A single transfer read sends the padding bytes from the transfer
+	 * buffer of its regmap, so the dummy buffer is only needed for reads
+	 * in three transfers.
+	 */
 	dummy_len = max(padding, reset_padding);
-	if (dummy_len) {
+	if (!ddata->single_xfer_read && dummy_len) {
 		ddata->dummy_buf = devm_kzalloc(dev, dummy_len, GFP_KERNEL);
 		if (!ddata->dummy_buf)
 			return -ENOMEM;
diff --git a/drivers/mfd/ocelot.h b/drivers/mfd/ocelot.h
index 802a7db1722e..99909a109e1d 100644
--- a/drivers/mfd/ocelot.h
+++ b/drivers/mfd/ocelot.h
@@ -35,9 +35,13 @@ enum ocelot_chip {
  *			read data gets returned. This is calculated during
  *			initialization based on bus speed, or set to the
  *			reset default of the chip around a chip reset.
+ * @single_xfer_read:	Read a register in one full duplex SPI transfer instead
+ *			of separate transfers for the address, the padding
+ *			bytes and the value.
  * @dummy_buf:		Zero-filled buffer of at least spi_padding_bytes size.
  *			The dummy bytes that will be sent out between the
- *			address and data of a SPI read operation.
+ *			address and data of a SPI read operation. Not
+ *			allocated when reads are done in a single transfer.
  */
 struct ocelot_ddata {
 	enum ocelot_chip chip;
@@ -47,6 +51,7 @@ struct ocelot_ddata {
 	unsigned int if_cfgstat;
 	u32 if_cfgstat_si;
 	int spi_padding_bytes;
+	bool single_xfer_read;
 	void *dummy_buf;
 };
 

-- 
2.52.0

