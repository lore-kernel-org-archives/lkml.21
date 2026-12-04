Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385780;
	b=LqiEZVhlUL3OMD4PRFUu4i6ApynHroBl4AaQiDWc5FhAsUH15MQj5YJP7Hl4fwva+6Eo
	 abE57VS6SbX0fyMzaUBzcq25cwFvbx00rdKzwIgq3tblkmTbQbd5oe9MN2tTWaglj+Ik4
	 3AM2H6WSVosOF0Dt4nKwuitaUeusdJqBJ4f33uqXY33zT0oKTsmAyKhJphOVAEJ0xhDcS
	 rFI4L1SvHItWPz1YPNGG+LygOBljWlViyFVbw9+q34bnnCRMXyHNkmI0BnwZhRdC02iCQ
	 2a6jUj/aRn8O1WwChpVs+3J1IReJ8wRRHD1Wt5iE1pkjv4K06v7diFJ/tKmqrLfVjSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385780;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=qqr1SA0qZXjnpbxKIm/kfOJEE5nJnevbOr3YVi8w/9Q=;
	b=qlVwId8vHkwfm32tcuygBN51rXnan6zOz7MSv6xGb6E6s4hDrLMx9Yv4jOxrURfVnfEO
	 QAiIyLrPsDsR9UgEeQS+bwPb4abu4fYQHRYLLAwYFTMP8qzIJirlaA6Qdshzl9tECUMRG
	 c5+hqkdBcHryAFcARfoqEO1yuoiz+X+LU1YvsvIKKhWYju7aNOZFcIWwl+YgTXtS8XyOF
	 u0Veqz0mN3qi4BBp8vHwucZRwzrSwsq01F5t5p0XCPI2AEyQy6t5Tps+zN2o2ICrsw+Lh
	 iW3GK21MrmPxS0oEeFrQmwiVM141pDVtP9pEb0YV2jCokoiv4YGuxzj2t42Q6RX0bYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=wHDy4Fok;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F9A606A680;
	Fri,  4 Dec 2026 12:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F9A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=wHDy4Fok
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796385788; x=1827921788;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=WaWnwV+Ny4M9BONWQC4I6Ol+Nn2rF5A/PJ/GzV7V0ZM=;
  b=wHDy4FokMcsiH3qPpeN2wr/MWqrZFjcDNrtv5GjA6aJHnyaIyUrSMO5C
   nP4Yb2XkmSLEvjFG6rkIjxc2eZPkSOR9r5uLX74Iiv2TdMlk5L3cBht2L
   RnjiJNXD2a81oB0FQs9H+Wkf4RR8mDQjXH3nwLEfxSrhcBhWiQHWeypUt
   eXeZ5jhcSHv/ZQhadSdiwt0EoGuZfxYnx4No4F0KIuZdoKIGQ81BlIQ1x
   AzV1Sf2IhzzoMiQDPNP9uKjpUhT4ZGNviuzMNbnjyhuqYl9MU6KknKRrl
   aNJDWoUfwhJmRITLsuIOFJw2wlN/LKqvROtbBFQ5ZM3wQzazH68sGeKFG
   Q==;
X-CSE-ConnectionGUID: 8yaN9iDjRzG5PJ/bWYx1ig==
X-CSE-MsgGUID: vuS6uOEbRwu54banMpjiew==
X-IronPort-AV: E=Sophos;i="6.29,78,1794898800"; 
   d="scan'208";a="298871497"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 05:03:08 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 4 Dec 2026 05:02:59 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Fri, 4 Dec 2026 05:02:56 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Fri, 4 Dec 2026 13:02:39 +0100
Subject: [PATCH v2 4/5] mfd: ocelot: Add support for the LAN9645x switch
 family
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
Message-ID: <20261204-mfd-ocelot-add-lan9645x-support-v2-4-d0b811aebfbf@microchip.com>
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

The LAN9645x switch is controlled over SPI like the VSC7512, with the
serial interface configuration in the General Configuration Block
SI_REGS group.

The padding bytes cover the register access time. A read of a register
group that is mapped onto a RAM waits while the hardware uses that RAM,
so the access time depends on the register and on the traffic. Base the
padding bytes on a 2 us access time, as recommended by the chip
designers.

A soft reset returns IF_CFGSTAT.IF_CFG to its default of 15 padding
bytes, and a read with another number of padding bytes than the chip is
configured for returns wrong data. Configure 15 padding bytes before
the reset, so the reset status reads correctly both before and after
the reset takes effect, and configure the padding bytes for the bus
speed after the reset. The reset also returns IF_CTRL to big-endian,
which does not affect the poll as the reset register reads zero in
either byte order once the reset is complete.

The serial interface configuration and the soft reset register share a
target, use one regmap for both.

The switch cell gets the whole General Configuration Block and chip top
targets, so the switch driver keeps its register offsets relative to
the target. The GPIO and MIIM register groups of the other cells lie
within these targets, and the switch driver only accesses its own
registers in them.

IF_CFGSTAT.IF_CFG holds at most 15 padding bytes on both chips. Fail
the probe before the reset when the bus speed needs more.

The SPI modalias is taken from the first compatible, which is the SKU
specific one. List every SKU in the SPI device ID table, so the module
is loaded for all of them.

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
Changes in v2:
- Add the LAN9645x cases to the switch statements of the previous patch
  instead of entries in per chip tables (Lee)
- Define the cells with the MFD_CELL_* macros (Lee)
- Drop the regmap access tables of the switch gcb and chip_top regmaps
  and struct ocelot_regmap_access (Lee)
- Compute the padding bytes from the bus clock in Hz instead of kHz, so
  they are always rounded up
- Mention the 2us LAN9645x access time in the padding bytes comment
---
 drivers/mfd/Kconfig       |   2 +-
 drivers/mfd/ocelot-core.c | 122 ++++++++++++++++++++++++++++++++++++++++++++++
 drivers/mfd/ocelot-spi.c  |  77 ++++++++++++++++++++++++-----
 drivers/mfd/ocelot.h      |  13 +++--
 4 files changed, 196 insertions(+), 18 deletions(-)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 87ed55c155f0..74a5cffbdecb 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -1208,7 +1208,7 @@ config MFD_OCELOT
 	  through different interfaces, including SPI, I2C, and PCIe.
 
 	  Say yes here to add support for Ocelot chips (VSC7511, VSC7512,
-	  VSC7513, VSC7514) controlled externally.
+	  VSC7513, VSC7514) and LAN9645x chips controlled externally.
 
 	  To compile this driver as a module, choose M here: the module will be
 	  called ocelot-soc.
diff --git a/drivers/mfd/ocelot-core.c b/drivers/mfd/ocelot-core.c
index 348f613d7883..6b046d766a8b 100644
--- a/drivers/mfd/ocelot-core.c
+++ b/drivers/mfd/ocelot-core.c
@@ -80,6 +80,69 @@
 #define VSC7512_PORT_10_RES_START	0x71280000
 #define VSC7512_PORT_RES_SIZE		0x00010000
 
+#define LAN9645X_GCB_SOFT_RST		0x0010
+/* Despite its name, this resets the entire LAN9645x chip */
+#define LAN9645X_SOFT_SWC_RST		BIT(1)
+
+#define LAN9645X_GPIO_RES_START		0x00004028
+#define LAN9645X_GPIO_RES_SIZE		0x00000068
+
+#define LAN9645X_MIIM0_RES_START	0x00004098
+#define LAN9645X_MIIM1_RES_START	0x000040bc
+#define LAN9645X_MIIM_RES_SIZE		0x00000024
+
+#define LAN9645X_PHY_RES_START		0x00010048
+#define LAN9645X_PHY_RES_SIZE		0x00000004
+
+#define LAN9645X_QS_RES_START		0x00008000
+#define LAN9645X_QS_RES_SIZE		0x0000004c
+
+#define LAN9645X_PTP_RES_START		0x0000c000
+#define LAN9645X_PTP_RES_SIZE		0x000001f0
+
+#define LAN9645X_CHIP_TOP_RES_START	0x00010000
+#define LAN9645X_CHIP_TOP_RES_SIZE	0x00000134
+
+#define LAN9645X_TAS_RES_START		0x00014000
+#define LAN9645X_TAS_RES_SIZE		0x000002c8
+
+#define LAN9645X_REW_RES_START		0x00018000
+#define LAN9645X_REW_RES_SIZE		0x00001910
+
+#define LAN9645X_MEP_RES_START		0x00020000
+#define LAN9645X_MEP_RES_SIZE		0x00001480
+
+#define LAN9645X_SYS_RES_START		0x0002c000
+#define LAN9645X_SYS_RES_SIZE		0x000012d4
+
+#define LAN9645X_HSIO_RES_START		0x00030000
+#define LAN9645X_HSIO_RES_SIZE		0x000000e4
+
+#define LAN9645X_QSYS_RES_START		0x00100000
+#define LAN9645X_QSYS_RES_SIZE		0x0000a000
+
+#define LAN9645X_AFI_RES_START		0x00120000
+#define LAN9645X_AFI_RES_SIZE		0x00001998
+
+#define LAN9645X_ANA_RES_START		0x00140000
+#define LAN9645X_ANA_RES_SIZE		0x00007468
+
+#define LAN9645X_VCAP0_RES_START	0x0001c000
+#define LAN9645X_VCAP1_RES_START	0x00024000
+#define LAN9645X_VCAP2_RES_START	0x00028000
+#define LAN9645X_VCAP_RES_SIZE		0x00000468
+
+#define LAN9645X_DEV_0_RES_START	0x00038000
+#define LAN9645X_DEV_1_RES_START	0x0003c000
+#define LAN9645X_DEV_2_RES_START	0x00040000
+#define LAN9645X_DEV_3_RES_START	0x00044000
+#define LAN9645X_DEV_4_RES_START	0x00048000
+#define LAN9645X_DEV_5_RES_START	0x0004c000
+#define LAN9645X_DEV_6_RES_START	0x00050000
+#define LAN9645X_DEV_7_RES_START	0x00054000
+#define LAN9645X_DEV_8_RES_START	0x00058000
+#define LAN9645X_DEV_RES_SIZE		0x000000b8
+
 #define VSC7512_GCB_RST_SLEEP_US	100
 #define VSC7512_GCB_RST_TIMEOUT_US	100000
 
@@ -95,6 +158,10 @@ int ocelot_chip_reset(struct device *dev)
 		reg = VSC7512_GCB_SOFT_RST;
 		mask = VSC7512_SOFT_CHIP_RST;
 		break;
+	case OCELOT_CHIP_LAN9645X:
+		reg = LAN9645X_GCB_SOFT_RST;
+		mask = LAN9645X_SOFT_SWC_RST;
+		break;
 	default:
 		return -EINVAL;
 	}
@@ -174,6 +241,57 @@ static const struct mfd_cell vsc7512_devs[] = {
 		    "mscc,vsc7512-switch"),
 };
 
+static const struct resource lan9645x_pinctrl_resources[] = {
+	DEFINE_RES_REG_NAMED(LAN9645X_GPIO_RES_START, LAN9645X_GPIO_RES_SIZE, "gcb_gpio"),
+};
+
+static const struct resource lan9645x_miim0_resources[] = {
+	DEFINE_RES_REG_NAMED(LAN9645X_MIIM0_RES_START, LAN9645X_MIIM_RES_SIZE, "gcb_miim0"),
+};
+
+static const struct resource lan9645x_miim1_resources[] = {
+	DEFINE_RES_REG_NAMED(LAN9645X_MIIM1_RES_START, LAN9645X_MIIM_RES_SIZE, "gcb_miim1"),
+	DEFINE_RES_REG_NAMED(LAN9645X_PHY_RES_START, LAN9645X_PHY_RES_SIZE, "gcb_phy"),
+};
+
+static const struct resource lan9645x_switch_resources[] = {
+	DEFINE_RES_REG_NAMED(LAN9645X_GCB_RES_START, LAN9645X_GCB_RES_SIZE, "gcb"),
+	DEFINE_RES_REG_NAMED(LAN9645X_QS_RES_START, LAN9645X_QS_RES_SIZE, "qs"),
+	DEFINE_RES_REG_NAMED(LAN9645X_PTP_RES_START, LAN9645X_PTP_RES_SIZE, "ptp"),
+	DEFINE_RES_REG_NAMED(LAN9645X_CHIP_TOP_RES_START, LAN9645X_CHIP_TOP_RES_SIZE, "chip_top"),
+	DEFINE_RES_REG_NAMED(LAN9645X_TAS_RES_START, LAN9645X_TAS_RES_SIZE, "tas"),
+	DEFINE_RES_REG_NAMED(LAN9645X_REW_RES_START, LAN9645X_REW_RES_SIZE, "rew"),
+	DEFINE_RES_REG_NAMED(LAN9645X_VCAP0_RES_START, LAN9645X_VCAP_RES_SIZE, "vcap0"),
+	DEFINE_RES_REG_NAMED(LAN9645X_MEP_RES_START, LAN9645X_MEP_RES_SIZE, "mep"),
+	DEFINE_RES_REG_NAMED(LAN9645X_VCAP1_RES_START, LAN9645X_VCAP_RES_SIZE, "vcap1"),
+	DEFINE_RES_REG_NAMED(LAN9645X_VCAP2_RES_START, LAN9645X_VCAP_RES_SIZE, "vcap2"),
+	DEFINE_RES_REG_NAMED(LAN9645X_SYS_RES_START, LAN9645X_SYS_RES_SIZE, "sys"),
+	DEFINE_RES_REG_NAMED(LAN9645X_HSIO_RES_START, LAN9645X_HSIO_RES_SIZE, "hsio"),
+	DEFINE_RES_REG_NAMED(LAN9645X_DEV_0_RES_START, LAN9645X_DEV_RES_SIZE, "dev0"),
+	DEFINE_RES_REG_NAMED(LAN9645X_DEV_1_RES_START, LAN9645X_DEV_RES_SIZE, "dev1"),
+	DEFINE_RES_REG_NAMED(LAN9645X_DEV_2_RES_START, LAN9645X_DEV_RES_SIZE, "dev2"),
+	DEFINE_RES_REG_NAMED(LAN9645X_DEV_3_RES_START, LAN9645X_DEV_RES_SIZE, "dev3"),
+	DEFINE_RES_REG_NAMED(LAN9645X_DEV_4_RES_START, LAN9645X_DEV_RES_SIZE, "dev4"),
+	DEFINE_RES_REG_NAMED(LAN9645X_DEV_5_RES_START, LAN9645X_DEV_RES_SIZE, "dev5"),
+	DEFINE_RES_REG_NAMED(LAN9645X_DEV_6_RES_START, LAN9645X_DEV_RES_SIZE, "dev6"),
+	DEFINE_RES_REG_NAMED(LAN9645X_DEV_7_RES_START, LAN9645X_DEV_RES_SIZE, "dev7"),
+	DEFINE_RES_REG_NAMED(LAN9645X_DEV_8_RES_START, LAN9645X_DEV_RES_SIZE, "dev8"),
+	DEFINE_RES_REG_NAMED(LAN9645X_QSYS_RES_START, LAN9645X_QSYS_RES_SIZE, "qsys"),
+	DEFINE_RES_REG_NAMED(LAN9645X_AFI_RES_START, LAN9645X_AFI_RES_SIZE, "afi"),
+	DEFINE_RES_REG_NAMED(LAN9645X_ANA_RES_START, LAN9645X_ANA_RES_SIZE, "ana"),
+};
+
+static const struct mfd_cell lan9645x_devs[] = {
+	MFD_CELL_OF("lan9645x-pinctrl", lan9645x_pinctrl_resources, NULL, 0, 0,
+		    "microchip,lan96455f-pinctrl"),
+	MFD_CELL_OF_REG("lan9645x-miim0", lan9645x_miim0_resources, NULL, 0, 0,
+			"microchip,lan966x-miim", LAN9645X_MIIM0_RES_START),
+	MFD_CELL_OF_REG("lan9645x-miim1", lan9645x_miim1_resources, NULL, 0, 0,
+			"microchip,lan966x-miim", LAN9645X_MIIM1_RES_START),
+	MFD_CELL_OF("lan9645x-switch", lan9645x_switch_resources, NULL, 0, 0,
+		    "microchip,lan96455s-switch"),
+};
+
 static void ocelot_core_try_add_regmap(struct device *dev,
 				       const struct resource *res)
 {
@@ -203,6 +321,10 @@ int ocelot_core_init(struct device *dev)
 		devs = vsc7512_devs;
 		ndevs = ARRAY_SIZE(vsc7512_devs);
 		break;
+	case OCELOT_CHIP_LAN9645X:
+		devs = lan9645x_devs;
+		ndevs = ARRAY_SIZE(lan9645x_devs);
+		break;
 	default:
 		return -EINVAL;
 	}
diff --git a/drivers/mfd/ocelot-spi.c b/drivers/mfd/ocelot-spi.c
index b02f8a5eaab9..eb040be91204 100644
--- a/drivers/mfd/ocelot-spi.c
+++ b/drivers/mfd/ocelot-spi.c
@@ -3,10 +3,10 @@
  * SPI core driver for the Ocelot chip family.
  *
  * This driver will handle everything necessary to allow for communication over
- * SPI to the VSC7511, VSC7512, VSC7513 and VSC7514 chips. The main functions
- * are to prepare the chip's SPI interface for a specific bus speed, and a host
- * processor's endianness. This will create and distribute regmaps for any
- * children.
+ * SPI to the VSC7511, VSC7512, VSC7513 and VSC7514 chips and the LAN9645x
+ * family. The main functions are to prepare the chip's SPI interface for a
+ * specific bus speed, and a host processor's endianness. This will create and
+ * distribute regmaps for any children.
  *
  * Copyright 2021-2022 Innovative Advantage Inc.
  *
@@ -40,6 +40,13 @@
 #define VSC7512_CHIP_REGS_RES_START	0x71070000
 #define VSC7512_CHIP_REGS_RES_SIZE	0x14
 
+#define LAN9645X_IF_CTRL		0x1c
+#define LAN9645X_IF_CFGSTAT		0x20
+#define LAN9645X_RESET_PADDING_BYTES	15
+#define LAN9645X_REG_ACCESS_TIME_US	2
+
+#define OCELOT_SPI_MAX_PADDING_BYTES	15
+
 static const struct resource vsc7512_dev_cpuorg_resource =
 	DEFINE_RES_REG_NAMED(VSC7512_DEVCPU_ORG_RES_START,
 			     VSC7512_DEVCPU_ORG_RES_SIZE,
@@ -50,6 +57,10 @@ static const struct resource vsc7512_gcb_resource =
 			     VSC7512_CHIP_REGS_RES_SIZE,
 			     "devcpu_gcb_chip_regs");
 
+static const struct resource lan9645x_gcb_resource =
+	DEFINE_RES_REG_NAMED(LAN9645X_GCB_RES_START, LAN9645X_GCB_RES_SIZE,
+			     "devcpu_gcb");
+
 static int vsc7512_spi_padding_bytes(u32 max_speed_hz)
 {
 	if (max_speed_hz <= 500000)
@@ -64,6 +75,16 @@ static int vsc7512_spi_padding_bytes(u32 max_speed_hz)
 	return 1 + (max_speed_hz / HZ_PER_MHZ + 2) / 8;
 }
 
+static int lan9645x_spi_padding_bytes(u32 max_speed_hz)
+{
+	/*
+	 * The datasheet gives the maximum SPI clock for a number of padding
+	 * bytes as (IF_CFGSTAT.IF_CFG * 8 - 1.5) / access_time.
+	 */
+	return DIV_ROUND_UP_ULL((u64)max_speed_hz * LAN9645X_REG_ACCESS_TIME_US + 1500000,
+				8000000);
+}
+
 static int ocelot_spi_initialize(struct device *dev)
 {
 	struct ocelot_ddata *ddata = dev_get_drvdata(dev);
@@ -100,8 +121,9 @@ static int ocelot_spi_initialize(struct device *dev)
 
 	/*
 	 * Apply the number of padding bytes between a read request and the data
-	 * payload. Some registers have access times of up to 1us, so if the
-	 * first payload bit is shifted out too quickly, the read will fail.
+	 * payload. Some registers have access times of up to 1us on the VSC7512
+	 * and 2us on the LAN9645x, so if the first payload bit is shifted out
+	 * too quickly, the read will fail.
 	 */
 	val = ddata->spi_padding_bytes;
 	err = regmap_write(ddata->cpuorg_regmap, ddata->if_cfgstat, val);
@@ -121,7 +143,8 @@ static int ocelot_spi_initialize(struct device *dev)
 	 *
 	 * The last check is for bits 31:24, which define the interface by which
 	 * the registers are being accessed. Since we're accessing them via the
-	 * serial interface, it must return IF_NUM_SI.
+	 * serial interface, it must return IF_NUM_SI. LAN9645x does not have
+	 * this field.
 	 */
 	check = val | ddata->if_cfgstat_si;
 
@@ -211,6 +234,7 @@ EXPORT_SYMBOL_NS(ocelot_spi_init_regmap, "MFD_OCELOT_SPI");
 static int ocelot_spi_probe(struct spi_device *spi)
 {
 	const struct resource *cpuorg_res, *gcb_res;
+	int padding, reset_padding = 0, dummy_len;
 	struct device *dev = &spi->dev;
 	struct ocelot_ddata *ddata;
 	struct regmap *r;
@@ -229,7 +253,15 @@ static int ocelot_spi_probe(struct spi_device *spi)
 		ddata->if_ctrl = REG_DEV_CPUORG_IF_CTRL;
 		ddata->if_cfgstat = REG_DEV_CPUORG_IF_CFGSTAT;
 		ddata->if_cfgstat_si = CFGSTAT_IF_NUM_SI;
-		ddata->spi_padding_bytes = vsc7512_spi_padding_bytes(spi->max_speed_hz);
+		padding = vsc7512_spi_padding_bytes(spi->max_speed_hz);
+		break;
+	case OCELOT_CHIP_LAN9645X:
+		cpuorg_res = &lan9645x_gcb_resource;
+		gcb_res = &lan9645x_gcb_resource;
+		ddata->if_ctrl = LAN9645X_IF_CTRL;
+		ddata->if_cfgstat = LAN9645X_IF_CFGSTAT;
+		reset_padding = LAN9645X_RESET_PADDING_BYTES;
+		padding = lan9645x_spi_padding_bytes(spi->max_speed_hz);
 		break;
 	default:
 		return dev_err_probe(dev, -ENODEV, "Unknown chip %d\n", ddata->chip);
@@ -237,8 +269,14 @@ static int ocelot_spi_probe(struct spi_device *spi)
 
 	spi_set_drvdata(spi, ddata);
 
-	if (ddata->spi_padding_bytes) {
-		ddata->dummy_buf = devm_kzalloc(dev, ddata->spi_padding_bytes, GFP_KERNEL);
+	if (padding > OCELOT_SPI_MAX_PADDING_BYTES)
+		return dev_err_probe(dev, -EINVAL,
+				     "SPI clock of %u Hz needs more than %d padding bytes\n",
+				     spi->max_speed_hz, OCELOT_SPI_MAX_PADDING_BYTES);
+
+	dummy_len = max(padding, reset_padding);
+	if (dummy_len) {
+		ddata->dummy_buf = devm_kzalloc(dev, dummy_len, GFP_KERNEL);
 		if (!ddata->dummy_buf)
 			return -ENOMEM;
 	}
@@ -255,9 +293,11 @@ static int ocelot_spi_probe(struct spi_device *spi)
 
 	ddata->cpuorg_regmap = r;
 
-	r = ocelot_spi_init_regmap(dev, gcb_res);
-	if (IS_ERR(r))
-		return PTR_ERR(r);
+	if (gcb_res != cpuorg_res) {
+		r = ocelot_spi_init_regmap(dev, gcb_res);
+		if (IS_ERR(r))
+			return PTR_ERR(r);
+	}
 
 	ddata->gcb_regmap = r;
 
@@ -266,6 +306,8 @@ static int ocelot_spi_probe(struct spi_device *spi)
 	 * This must be done before calling init, and after a chip reset is
 	 * performed.
 	 */
+	ddata->spi_padding_bytes = reset_padding ?: padding;
+
 	err = ocelot_spi_initialize(dev);
 	if (err)
 		return dev_err_probe(dev, err, "Error initializing SPI bus\n");
@@ -278,6 +320,8 @@ static int ocelot_spi_probe(struct spi_device *spi)
 	 * A chip reset will clear the SPI configuration, so it needs to be done
 	 * again before we can access any registers.
 	 */
+	ddata->spi_padding_bytes = padding;
+
 	err = ocelot_spi_initialize(dev);
 	if (err)
 		return dev_err_probe(dev, err, "Error initializing SPI bus after reset\n");
@@ -290,12 +334,19 @@ static int ocelot_spi_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id ocelot_spi_ids[] = {
+	{ .name = "lan96455f", .driver_data = OCELOT_CHIP_LAN9645X },
+	{ .name = "lan96455s", .driver_data = OCELOT_CHIP_LAN9645X },
+	{ .name = "lan96457f", .driver_data = OCELOT_CHIP_LAN9645X },
+	{ .name = "lan96457s", .driver_data = OCELOT_CHIP_LAN9645X },
+	{ .name = "lan96459f", .driver_data = OCELOT_CHIP_LAN9645X },
+	{ .name = "lan96459s", .driver_data = OCELOT_CHIP_LAN9645X },
 	{ .name = "vsc7512", .driver_data = OCELOT_CHIP_VSC7512 },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ocelot_spi_ids);
 
 static const struct of_device_id ocelot_spi_of_match[] = {
+	{ .compatible = "microchip,lan96455s", .data = (void *)OCELOT_CHIP_LAN9645X },
 	{ .compatible = "mscc,vsc7512", .data = (void *)OCELOT_CHIP_VSC7512 },
 	{ }
 };
diff --git a/drivers/mfd/ocelot.h b/drivers/mfd/ocelot.h
index 2cfb21aa10cb..802a7db1722e 100644
--- a/drivers/mfd/ocelot.h
+++ b/drivers/mfd/ocelot.h
@@ -11,8 +11,12 @@ struct device;
 struct regmap;
 struct resource;
 
+#define LAN9645X_GCB_RES_START		0x00004000
+#define LAN9645X_GCB_RES_SIZE		0x00000244
+
 enum ocelot_chip {
 	OCELOT_CHIP_VSC7512 = 1,
+	OCELOT_CHIP_LAN9645X,
 };
 
 /**
@@ -29,10 +33,11 @@ enum ocelot_chip {
  *			interface.
  * @spi_padding_bytes:	Number of padding bytes that must be thrown out before
  *			read data gets returned. This is calculated during
- *			initialization based on bus speed.
- * @dummy_buf:		Zero-filled buffer of spi_padding_bytes size. The dummy
- *			bytes that will be sent out between the address and
- *			data of a SPI read operation.
+ *			initialization based on bus speed, or set to the
+ *			reset default of the chip around a chip reset.
+ * @dummy_buf:		Zero-filled buffer of at least spi_padding_bytes size.
+ *			The dummy bytes that will be sent out between the
+ *			address and data of a SPI read operation.
  */
 struct ocelot_ddata {
 	enum ocelot_chip chip;

-- 
2.52.0

