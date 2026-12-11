Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022149;
	b=j+bN+E0db9yaDIAQVKzo2U9Dk1ZqeCgeTUaqMQhUaznlho0HcVc63gIFE8DnkgI2ExYG
	 +3o7A6bgnIGW5qkYg+5ClaZKK9TfkOlMGsSHZsO+AbF60aX3HfmfpgrVmhbj+YxSusDrM
	 Htcb3tNj8p3LUtIuRi9r/IDWt1IKg5CfMILZQst+cVNRe0ViDDbVXb3ueHfkwu1VWswY1
	 AbQp18LeTLR4HelQQHlia1H8oMeBSpidiwJ3sWpogxO1hisLkhvOw7PqLackinDR1Tm0I
	 MBZ42DWSfwROX7aIOW9Dr2flpl3Ly4gHYDKaxZJOPfXXjLimDGSxNHWKqenMkxDv3pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s1k0TIrJcWv5aM1jm632DsJqqsO2OCwrqTBJttIM1mA=;
	b=3QUV0xXTMiDuKXs13etLxHXS2ZXIIX1vbK5e1GpL+p9VM1+UxUatT9t8DygkE3dNNXWE
	 NHZiMkVijES/me4HqiDYOyJurPNu1vWts3IPQhVHYGX4XIFsIspE3Gnr1mxkdnjdcSPwm
	 HJF5lleOV4dlGzXdyXxmrok4FW1weYRtFLWx6QsUoIj96HSAQKvXFd8aZPOo+wI7gVReP
	 2quyKEkr6LIOvPkcma0KvCoNUGvO4kPY/hBAYDKjshosxCn9qlAop9JOKWmymF/kBvIY4
	 rbwFB85T946ijPz9BvtIQI4lSlrRrsvbw7QYJ4hLP/rIB1XAZ3BKVTMB0zcGuLhhZOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0IxUgoF;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED32B606A697
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED32B606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0IxUgoF
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso14367315e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022147; x=1797626947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s1k0TIrJcWv5aM1jm632DsJqqsO2OCwrqTBJttIM1mA=;
        b=k0IxUgoFnXAkTQ9a74fJzHEAulh29ZVlz00iyJuntfFczFZoDF4Y06/ACSta2TzQYv
         XTymZD91GHN9ckPhN8y5O6XN3LUYWPSPyrFduMNKxYIiQZrRcAQkFG+afRVsSJvrKVWx
         9js66XcqC0Vx1CCVW9Y4SPRYmLgzsqoZue42hkZJ9wXWTfRLRQVjWtzkqwVYjxur1rBa
         6WrCoThy6O/qNfgdzWNry7q2QjVDI5VoqsbvWaBDTGMX4C+2MvJmOT1CDGhOpBFsWjcv
         Tdjxlvb7Lc8OV+bME5u7XfpxzE97wyQjMchQVvtMCye1iZN6W+2IHXEUgQhzk/Ei5383
         fcoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022147; x=1797626947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s1k0TIrJcWv5aM1jm632DsJqqsO2OCwrqTBJttIM1mA=;
        b=BeXO1xRCSjVN9xSg3DZvbLpmFhz+LwqxFMTVccd9xj8B1UtfzEVMsnxz/6gAc45Zer
         SY/PUj9HILJmOe8LWL/FtxzFyDSS2iKV0+XCeUSh4RjE+/bXKuGoDJMaNmvBG5vwN7JZ
         PS8tweLvc8sbQyeGWFLJt9p6YKNBnUw9Qh24gerEfkTu9KN0WyGvoCYcJT+hOo+z+K5X
         tROoTCOFg3cFTiW5RrAy1XGzjq7584EtFuF8YTCzYBovz2hRZqbYFWcS4k4XdJjt4HgV
         4yHsII9WvwKk57e0UY5saXWyim7K/0hqqlCRnCywyEuhpj3zBYSM1KPPIIJvmoL2qOGl
         Dxfw==
X-Forwarded-Encrypted: i=1; AL+hErFFowrBo1Ypi+Zq7ewYpGnFWhN/89In4zVWQjKt8SCz0+5FhNdee1V3WcRW9+auO0BdUG+i1Qo2UN0sW/w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qmldW70DL4OVBpthQU5OM9Mm2fxVvxv4m/YcT251hYS1vTu6l
	XyWQdT+N4q2XgaBLJDP03ShLwaHzrPcQDlQtW2VmMwnrl7/FEVNWSFO/
X-Gm-Gg: AZFdTZffraEVFFUQtqJZx4rkmIazpwPu0DdBVdKDR+G2iuUEp6NVdNQR7KfLTgdy3WI
	l38MBt85+AXZndjKlUfyQlCNdJQl8uripkJgDG0hNdIswwq44uQqDkhAx4vWw5pObc12TSjfA+O
	wCtk8FmRuYdT7qbAoFdNwy3Fnqi4ji0B1eQUhAkHfFDDPwiMgT1JSsAzEPvjB1utyusM/jqwCua
	jXacAX92bx8eRyXQ/kvGuct2Op1TkuUKeI8wu5q5EB1IjH9QGVoCUROmbelHAq5HyV7pHqNfQVe
	VYi5nFbt8aOkMCjfZgtoDplJg0ibEnpuO9rZ4b6sPiYGkMMtO69sT0bpWMY6+g4m/yI7G5Z0fLq
	yZGcb34lThSTOLOe9QVXs+MXxfbYayHBAiirlqppKDzSa4B4UquxV2VJDzEPG1vYCj1M1ha9y+q
	audLdznTAi9ua3ZRgstQI3EZsAwjhh45iX16aP22WBbqpIG+pk8tLwLFJ2r3QXdxYZCEm/AJDIO
	7anq174IJ2CQkpQT0nEv/YS1AH37g/qxByD3UChK+8dMWSHIEKyB0ZazT+qrGn+MsvDayoIMK/Z
	2HUaLRTOhM+v8uMUcX2I8PGNVfuHXjzRiS+QJHsE+P5EyVSlJrQ=
X-Received: by 2002:a05:600c:4e01:b0:4bc:290e:3f46 with SMTP id 5b1f17b1804b1-4bc290e4118mr75514105e9.33.1797022147159;
        Fri, 11 Dec 2026 12:49:07 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm71566955e9.0.2026.12.11.12.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:49:06 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] spi: Add MStar/SigmaStar SPI flash controller driver
Date: Fri, 11 Dec 2026 21:49:02 +0100
Message-ID: <20261211204902.2497797-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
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

Add a spi-mem driver for the controller of the boot SPI flash of the
SigmaStar SSD201 and SSD202D. The file name follows the msc313 prefix
of the other drivers of this platform.

The controller has two parts:
- FSP, a command engine: it sends up to 15 bytes from a write buffer,
  then receives up to 10 bytes into a read buffer. The driver uses it
  on one line only.
- A memory-mapped window: each CPU read sends a read command with the
  window offset as address. The opcode, the address length and the
  data bus width are set in the QSPI registers.

Every op goes through FSP, split to the buffer sizes, except reads
that fit the window: one opcode line, 2 or 3 address bytes, 8 dummy
cycles and data on 1, 2 or 4 lines. Those cover the SPI NAND read from
cache ops and the SPI NOR fast read ops.

The SPI NAND core already splits page writes into random program loads
(84h), so the small FSP buffer works for writes too.

Other notes:
- The window cannot keep the chip select asserted across accesses, so
  the driver sets no_cs_assertion. The SPI NAND core then does not use
  continuous reads.
- FSP raises an interrupt when a command ends. Commands are short, so
  the driver polls the done flag instead.
- The second chip select of the controller is not used.
- Probe sets the registers the driver depends on, so it does not rely
  on the boot loader.

Tested with SPI NAND only.

Add the driver to the MStar/SigmaStar platform entry of MAINTAINERS.

The register layout comes from the vendor kernel [1] and from the
QSPI register table of the datasheet [2].

[1] https://github.com/OpenIPC/linux/tree/sigmastar-infinity2m
[2] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 MAINTAINERS                   |   1 +
 drivers/spi/Kconfig           |  11 +
 drivers/spi/Makefile          |   1 +
 drivers/spi/spi-msc313-qspi.c | 391 ++++++++++++++++++++++++++++++++++
 4 files changed, 404 insertions(+)
 create mode 100644 drivers/spi/spi-msc313-qspi.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 609b3f96bb69a..8c9228acbcd87 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3333,6 +3333,7 @@ F:	drivers/clk/mstar/
 F:	drivers/clocksource/timer-msc313e.c
 F:	drivers/gpio/gpio-msc313.c
 F:	drivers/rtc/rtc-msc313.c
+F:	drivers/spi/spi-msc313-qspi.c
 F:	drivers/watchdog/msc313e_wdt.c
 F:	include/dt-bindings/clock/mstar-*
 F:	include/dt-bindings/gpio/msc313-gpio.h
diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 045e96837d2dd..13dd5699db0e0 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -760,6 +760,17 @@ config SPI_MPC512x_PSC
 	  This enables using the Freescale MPC5121 Programmable Serial
 	  Controller in SPI master mode.
 
+config SPI_MSC313_QSPI
+	tristate "MStar/SigmaStar SPI flash controller"
+	depends on ARCH_MSTARV7 || COMPILE_TEST
+	depends on SPI_MEM
+	help
+	  This enables the controller of the boot SPI flash of the SigmaStar
+	  SSD201 and SSD202D SoCs.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called spi-msc313-qspi.
+
 config SPI_MT65XX
 	tristate "MediaTek SPI controller"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/spi/Makefile b/drivers/spi/Makefile
index 3af58eaa391a3..6168a3bc2735b 100644
--- a/drivers/spi/Makefile
+++ b/drivers/spi/Makefile
@@ -96,6 +96,7 @@ obj-$(CONFIG_SPI_MICROCHIP_CORE_SPI)	+= spi-microchip-core-spi.o
 obj-$(CONFIG_SPI_MPC512x_PSC)		+= spi-mpc512x-psc.o
 obj-$(CONFIG_SPI_MPC52xx_PSC)		+= spi-mpc52xx-psc.o
 obj-$(CONFIG_SPI_MPC52xx)		+= spi-mpc52xx.o
+obj-$(CONFIG_SPI_MSC313_QSPI)		+= spi-msc313-qspi.o
 obj-$(CONFIG_SPI_MT65XX)                += spi-mt65xx.o
 obj-$(CONFIG_SPI_MT7621)		+= spi-mt7621.o
 obj-$(CONFIG_SPI_MTK_NOR)		+= spi-mtk-nor.o
diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
new file mode 100644
index 0000000000000..57f9297e2b9c6
--- /dev/null
+++ b/drivers/spi/spi-msc313-qspi.c
@@ -0,0 +1,391 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MStar/SigmaStar SPI flash controller (QSPI)
+ *
+ * Copyright (C) 2026 Angelo Compagnucci <angelo.compagnucci@gmail.com>
+ *
+ * The controller has two parts:
+ * - FSP, a small command engine: up to 15 bytes are sent from a write
+ *   buffer, then up to 10 bytes are received into a read buffer. The
+ *   driver uses it on one line only.
+ * - A memory-mapped window: a CPU read from the window sends a read
+ *   command with the window offset as address and returns the data.
+ *   The opcode, the address length and the data bus width are set in
+ *   the QSPI registers.
+ *
+ * All registers are 16 bits wide, at a 4-byte stride.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/minmax.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/spi/spi.h>
+#include <linux/spi/spi-mem.h>
+#include <linux/string.h>
+#include <linux/types.h>
+
+#define MSC313_REG(n)			((n) * 4)
+
+/* FSP registers */
+#define FSP_WBUF(n)			MSC313_REG(0x60 + (n))
+#define FSP_WBUF2(n)			MSC313_REG(0x70 + (n))
+#define FSP_RBUF(n)			MSC313_REG(0x65 + (n))
+#define FSP_WSIZE			MSC313_REG(0x6a)
+#define FSP_RSIZE			MSC313_REG(0x6b)
+#define FSP_CTRL			MSC313_REG(0x6c)
+#define   FSP_CTRL_EN			BIT(0)
+#define   FSP_CTRL_NRESET		BIT(1)
+#define FSP_TRIGGER			MSC313_REG(0x6d)
+#define   FSP_TRIGGER_GO		BIT(0)
+#define FSP_DONE			MSC313_REG(0x6e)
+#define   FSP_DONE_FLAG			BIT(0)
+#define FSP_CLEAR			MSC313_REG(0x6f)
+#define   FSP_CLEAR_DONE		BIT(0)
+#define FSP_QUAD			MSC313_REG(0x75)
+
+/* The first 10 write buffer bytes are at FSP_WBUF, the others at FSP_WBUF2 */
+#define FSP_WBUF_LEN			10
+/* FSP_WSIZE and FSP_RSIZE are 4-bit fields */
+#define FSP_WRITE_MAX			15
+#define FSP_READ_MAX			10
+
+/* QSPI registers */
+#define QSPI_REG(n)			(0x200 + MSC313_REG(n))
+#define QSPI_SW_MODE			QSPI_REG(0x0a)
+#define   QSPI_SW_MODE_CS_EN		BIT(0)
+#define QSPI_CMD_111			QSPI_REG(0x50)
+#define   QSPI_CMD_111_FAST		GENMASK(15, 8)
+#define QSPI_CMD_112			QSPI_REG(0x51)
+#define   QSPI_CMD_112_OP		GENMASK(7, 0)
+#define QSPI_CMD_114			QSPI_REG(0x52)
+#define   QSPI_CMD_114_OP		GENMASK(7, 0)
+#define QSPI_CFG			QSPI_REG(0x70)
+#define   QSPI_CFG_4BYTE		BIT(11)
+#define QSPI_MODE_SEL			QSPI_REG(0x72)
+#define   QSPI_MODE_111_FAST		0x1
+#define   QSPI_MODE_112			0x2
+#define   QSPI_MODE_114			0xa
+#define QSPI_FUNC			QSPI_REG(0x7d)
+#define   QSPI_FUNC_USER_CMD		BIT(3)
+#define   QSPI_FUNC_ADDR_2BYTE		BIT(11)
+#define QSPI_ENDIAN			QSPI_REG(0x7f)
+
+#define MSC313_QSPI_TIMEOUT_US		10000
+
+struct msc313_qspi {
+	void __iomem *base;
+	void __iomem *window;
+	resource_size_t window_size;
+	struct clk *clk;
+	unsigned int freq;
+};
+
+static void msc313_qspi_fsp_set_wbuf(struct msc313_qspi *qspi,
+				     const u8 *buf, unsigned int len)
+{
+	unsigned int i;
+	u16 val;
+
+	for (i = 0; i < len; i += 2) {
+		val = buf[i];
+		if (i + 1 < len)
+			val |= buf[i + 1] << 8;
+
+		if (i < FSP_WBUF_LEN)
+			writew(val, qspi->base + FSP_WBUF(i / 2));
+		else
+			writew(val, qspi->base + FSP_WBUF2((i - FSP_WBUF_LEN) / 2));
+	}
+}
+
+static void msc313_qspi_fsp_get_rbuf(struct msc313_qspi *qspi,
+				     u8 *buf, unsigned int len)
+{
+	unsigned int i;
+	u16 val = 0;
+
+	for (i = 0; i < len; i++) {
+		if (!(i & 1))
+			val = readw(qspi->base + FSP_RBUF(i / 2));
+		buf[i] = val >> (8 * (i & 1));
+	}
+}
+
+static unsigned int msc313_qspi_hdr_len(const struct spi_mem_op *op)
+{
+	return op->cmd.nbytes + op->addr.nbytes + op->dummy.nbytes;
+}
+
+static int msc313_qspi_fsp_exec(struct msc313_qspi *qspi,
+				const struct spi_mem_op *op)
+{
+	unsigned int hdr = msc313_qspi_hdr_len(op);
+	unsigned int wlen = hdr, rlen = 0;
+	u8 buf[FSP_WRITE_MAX] = { };
+	unsigned int i;
+	u16 val;
+	int ret;
+
+	buf[0] = op->cmd.opcode;
+	for (i = 0; i < op->addr.nbytes; i++)
+		buf[1 + i] = op->addr.val >> (8 * (op->addr.nbytes - i - 1));
+	/* Dummy bytes are sent as 0x00 */
+
+	if (op->data.dir == SPI_MEM_DATA_OUT) {
+		memcpy(&buf[hdr], op->data.buf.out, op->data.nbytes);
+		wlen += op->data.nbytes;
+	} else if (op->data.dir == SPI_MEM_DATA_IN) {
+		rlen = op->data.nbytes;
+	}
+
+	msc313_qspi_fsp_set_wbuf(qspi, buf, wlen);
+	writew(wlen, qspi->base + FSP_WSIZE);
+	writew(rlen, qspi->base + FSP_RSIZE);
+	writew(FSP_TRIGGER_GO, qspi->base + FSP_TRIGGER);
+
+	ret = readw_poll_timeout(qspi->base + FSP_DONE, val,
+				 val & FSP_DONE_FLAG, 0,
+				 MSC313_QSPI_TIMEOUT_US);
+	writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
+	if (ret)
+		return ret;
+
+	if (rlen)
+		msc313_qspi_fsp_get_rbuf(qspi, op->data.buf.in, rlen);
+
+	return 0;
+}
+
+/* The window offset is the flash address: it cannot go past either */
+static u64 msc313_qspi_window_end(struct msc313_qspi *qspi,
+				  const struct spi_mem_op *op)
+{
+	return min_t(u64, qspi->window_size, BIT_ULL(8 * op->addr.nbytes));
+}
+
+/*
+ * The window reads with an opcode set by software, 2 or 3 address bytes
+ * on one line, 8 dummy cycles on one line, and data on 1, 2 or 4 lines.
+ * Each CPU access sends a new command, so a read cannot rely on the chip
+ * select staying asserted.
+ */
+static bool msc313_qspi_is_window_op(struct msc313_qspi *qspi,
+				     const struct spi_mem_op *op)
+{
+	if (op->data.dir != SPI_MEM_DATA_IN || !op->data.nbytes)
+		return false;
+
+	if (op->addr.nbytes != 2 && op->addr.nbytes != 3)
+		return false;
+
+	if (op->addr.val >= msc313_qspi_window_end(qspi, op))
+		return false;
+
+	return op->dummy.nbytes == 1;
+}
+
+static void msc313_qspi_update_bits(struct msc313_qspi *qspi,
+				    unsigned int reg, u16 mask, u16 val)
+{
+	writew((readw(qspi->base + reg) & ~mask) | val, qspi->base + reg);
+}
+
+static void msc313_qspi_window_read(struct msc313_qspi *qspi,
+				    const struct spi_mem_op *op)
+{
+	u16 func = QSPI_FUNC_USER_CMD;
+	u16 mode;
+
+	if (op->addr.nbytes == 2)
+		func |= QSPI_FUNC_ADDR_2BYTE;
+
+	switch (op->data.buswidth) {
+	case 4:
+		msc313_qspi_update_bits(qspi, QSPI_CMD_114, QSPI_CMD_114_OP,
+					FIELD_PREP(QSPI_CMD_114_OP, op->cmd.opcode));
+		mode = QSPI_MODE_114;
+		break;
+	case 2:
+		msc313_qspi_update_bits(qspi, QSPI_CMD_112, QSPI_CMD_112_OP,
+					FIELD_PREP(QSPI_CMD_112_OP, op->cmd.opcode));
+		mode = QSPI_MODE_112;
+		break;
+	default:
+		msc313_qspi_update_bits(qspi, QSPI_CMD_111, QSPI_CMD_111_FAST,
+					FIELD_PREP(QSPI_CMD_111_FAST, op->cmd.opcode));
+		mode = QSPI_MODE_111_FAST;
+		break;
+	}
+
+	writew(func, qspi->base + QSPI_FUNC);
+	writew(mode, qspi->base + QSPI_MODE_SEL);
+
+	memcpy_fromio(op->data.buf.in, qspi->window + op->addr.val,
+		      op->data.nbytes);
+}
+
+static bool msc313_qspi_supports_op(struct spi_mem *mem,
+				    const struct spi_mem_op *op)
+{
+	struct msc313_qspi *qspi = spi_controller_get_devdata(mem->spi->controller);
+	unsigned int hdr = msc313_qspi_hdr_len(op);
+
+	/* Only data in can be on more than one line (see mode_bits) */
+	if (!spi_mem_default_supports_op(mem, op))
+		return false;
+
+	if (msc313_qspi_is_window_op(qspi, op))
+		return op->addr.val + op->data.nbytes <=
+		       msc313_qspi_window_end(qspi, op);
+
+	if (op->data.nbytes && op->data.buswidth != 1)
+		return false;
+
+	if (op->data.dir == SPI_MEM_DATA_OUT)
+		return hdr + op->data.nbytes <= FSP_WRITE_MAX;
+
+	if (op->data.dir == SPI_MEM_DATA_IN && op->data.nbytes > FSP_READ_MAX)
+		return false;
+
+	return hdr <= FSP_WRITE_MAX;
+}
+
+static int msc313_qspi_adjust_op_size(struct spi_mem *mem,
+				      struct spi_mem_op *op)
+{
+	struct msc313_qspi *qspi = spi_controller_get_devdata(mem->spi->controller);
+	unsigned int hdr = msc313_qspi_hdr_len(op);
+
+	if (msc313_qspi_is_window_op(qspi, op)) {
+		op->data.nbytes = min_t(u64, op->data.nbytes,
+					msc313_qspi_window_end(qspi, op) -
+					op->addr.val);
+		return 0;
+	}
+
+	if (hdr > FSP_WRITE_MAX ||
+	    (op->data.dir == SPI_MEM_DATA_OUT && hdr == FSP_WRITE_MAX))
+		return -EOPNOTSUPP;
+
+	if (op->data.dir == SPI_MEM_DATA_OUT)
+		op->data.nbytes = min(op->data.nbytes, FSP_WRITE_MAX - hdr);
+	else if (op->data.dir == SPI_MEM_DATA_IN)
+		op->data.nbytes = min(op->data.nbytes, FSP_READ_MAX);
+
+	return 0;
+}
+
+static int msc313_qspi_exec_op(struct spi_mem *mem,
+			       const struct spi_mem_op *op)
+{
+	struct msc313_qspi *qspi = spi_controller_get_devdata(mem->spi->controller);
+	int ret;
+
+	if (op->max_freq && op->max_freq != qspi->freq) {
+		ret = clk_set_rate(qspi->clk, op->max_freq);
+		if (ret)
+			return ret;
+		qspi->freq = op->max_freq;
+	}
+
+	if (msc313_qspi_is_window_op(qspi, op)) {
+		msc313_qspi_window_read(qspi, op);
+		return 0;
+	}
+
+	return msc313_qspi_fsp_exec(qspi, op);
+}
+
+static const struct spi_controller_mem_ops msc313_qspi_mem_ops = {
+	.adjust_op_size = msc313_qspi_adjust_op_size,
+	.supports_op = msc313_qspi_supports_op,
+	.exec_op = msc313_qspi_exec_op,
+};
+
+static const struct spi_controller_mem_caps msc313_qspi_mem_caps = {
+	.per_op_freq = true,
+	.no_cs_assertion = true,
+};
+
+/* Do not depend on what the boot loader left in the registers */
+static void msc313_qspi_hw_init(struct msc313_qspi *qspi)
+{
+	/* FSP on one line, with no command done pending */
+	writew(FSP_CTRL_EN | FSP_CTRL_NRESET, qspi->base + FSP_CTRL);
+	writew(0, qspi->base + FSP_QUAD);
+	writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
+
+	/* Hardware chip select, 3-byte window addresses, CPU byte order */
+	msc313_qspi_update_bits(qspi, QSPI_SW_MODE, QSPI_SW_MODE_CS_EN, 0);
+	msc313_qspi_update_bits(qspi, QSPI_CFG, QSPI_CFG_4BYTE, 0);
+	writew(0, qspi->base + QSPI_ENDIAN);
+}
+
+static int msc313_qspi_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct spi_controller *ctlr;
+	struct msc313_qspi *qspi;
+	struct resource *res;
+	struct clk *mmap_clk;
+
+	ctlr = devm_spi_alloc_host(dev, sizeof(*qspi));
+	if (!ctlr)
+		return -ENOMEM;
+
+	qspi = spi_controller_get_devdata(ctlr);
+
+	qspi->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(qspi->base))
+		return PTR_ERR(qspi->base);
+
+	qspi->window = devm_platform_get_and_ioremap_resource(pdev, 1, &res);
+	if (IS_ERR(qspi->window))
+		return PTR_ERR(qspi->window);
+	qspi->window_size = resource_size(res);
+
+	qspi->clk = devm_clk_get_enabled(dev, "spi");
+	if (IS_ERR(qspi->clk))
+		return dev_err_probe(dev, PTR_ERR(qspi->clk),
+				     "failed to get the spi clock\n");
+
+	/* A window read hangs the bus when this clock is off */
+	mmap_clk = devm_clk_get_enabled(dev, "mmap");
+	if (IS_ERR(mmap_clk))
+		return dev_err_probe(dev, PTR_ERR(mmap_clk),
+				     "failed to get the mmap clock\n");
+
+	msc313_qspi_hw_init(qspi);
+
+	ctlr->num_chipselect = 1;
+	ctlr->mem_ops = &msc313_qspi_mem_ops;
+	ctlr->mem_caps = &msc313_qspi_mem_caps;
+	ctlr->mode_bits = SPI_RX_DUAL | SPI_RX_QUAD;
+
+	return devm_spi_register_controller(dev, ctlr);
+}
+
+static const struct of_device_id msc313_qspi_of_match[] = {
+	{ .compatible = "sstar,ssd20xd-qspi" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, msc313_qspi_of_match);
+
+static struct platform_driver msc313_qspi_driver = {
+	.probe = msc313_qspi_probe,
+	.driver = {
+		.name = "msc313-qspi",
+		.of_match_table = msc313_qspi_of_match,
+	},
+};
+module_platform_driver(msc313_qspi_driver);
+
+MODULE_AUTHOR("Angelo Compagnucci <angelo.compagnucci@gmail.com>");
+MODULE_DESCRIPTION("MStar/SigmaStar SPI flash controller driver");
+MODULE_LICENSE("GPL");
-- 
2.53.0

