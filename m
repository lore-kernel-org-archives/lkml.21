Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528259;
	b=fAikZuMZ5IWDU64c7YAUeXczq+SrBRKdk4DgdnxPQkyXYehqR5UHA1lvZdzlNyZRUak3
	 2R7eIE3LB/FkmfFQFaISzXxslPBFgtkpIHyJ8rxdwIlzDhLioyIxBk8Z4KtpARTWBmlJa
	 6hYLolPgN1MLhfnsfSZlSdOhExx1GpiXY4pZkVHA66AdvaE73rsIyFZrhWoeCYu1dRi1R
	 y5h70W4Tn68vCZDRiIcmY+CjUjz4Zgh9/RCd1bDzbeJxgNyBaLAxOddIXbt59yznBIf9r
	 wcHn8zEKjpF+1PUVhdW774t0M7A/ctxWymp3XUCYvS3mr3hLenOxlI8MxPpG2KMZkaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=BCu6Hrv267z9Q4UN8kx4Q2ict1EA/4WewiIhJbZ5b2I=;
	b=lboz1LQKh8v/NHiSVTu2OKU6OadQTloUaK3kToFYEKNKdgCKOkv9dqZvDiaC/8UeEbDP
	 Dih9EFyLrcYpz8Zb998pEAcJc86sgEViKv83kbrVQFfU88XwVwgON4EpbKsMgfrIMPkoM
	 Rons+3knnqficgR7CZwFoZg4daoOIHNeGR8XK6591IEiaTRxL8DxB7NzDTyzXS88rPIrT
	 /QrFtRpVezOOLgL5zNm7voHCcDmV7l+nvTHpb7aVxhfiF1rDGNf1T/3Yoqm1ZVVwsiPDc
	 xZXGXBgBB28Q2m0/1YYxOZ1HR0vK1ZXbCgRSAhCvIrq1BoVhKrSbCJECqTyO8OrtvEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="gAqip/1/";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3AE606A690
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C3AE606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=gAqip/1/
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so8426025e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528252; x=1798133052; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCu6Hrv267z9Q4UN8kx4Q2ict1EA/4WewiIhJbZ5b2I=;
        b=gAqip/1/lcp/7yZWoZIn0XYblc/b7sPL3oX13SN/X6AR8+Bbj6o7CS0Vb6n9NllGQD
         O+nDNPGGFmb0GMRNV7i2f7NsJ9M0EeOc6Z/s/2AON3kV8mjCdQkDIJSIj24ypEOC9uxX
         nG+EasW7tkKKGhqIbIQOI9g1wlw0xESm1o6K8Rk+5gc7HTeToii/CbRrP4K5vOOzmCIo
         4y1WAtFNb9jPJzOYEY1COpoaStDHuY6M6Kd87XMsMhbMBS4ujKgriWLXKsrKUSx/zbkM
         JFkD95LTHZWe13h3NJubB9COaVT6DUl/6NSP9KcjQn2KsBGtHnzSfyOX9nZ3x/dzsZji
         Y4gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528252; x=1798133052;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BCu6Hrv267z9Q4UN8kx4Q2ict1EA/4WewiIhJbZ5b2I=;
        b=J+RoXoD5c+eshkNE2w1aKq1uuXgOKYd9NE17ZgxwvYcGRtzzCLvkG0sFKdTDHypK+g
         w35Bqp7eYSTZAEDgoD7GksZf7mFuA7aG8iOh9OJxdn3gGWpZ6XsbBWbgwPu26TuGMUy/
         KGQ51d+8RJO1E/FxwyxuQkYMa6DjWBqo0uV6aJZrlv2/D7GvlH0YWY2iwj0Ocsl/IhzV
         cSrmjCsPY03wRHl4ik4abW6ZCC0x0oPk3qtGs825TrgRalyCO+nFP0W21eLpoiimkJER
         pJfn1TMbaVbhm1lL+i8isJLDcakDQvgjZr6jj6k951rX8hS71DPr7lSHvN0p2tePKs5m
         rQTw==
X-Forwarded-Encrypted: i=1; AL+hErHoG3fIKOsbwJdIhuXOMWBDVxc4C4GwnN5GPwheGiVJSKyxxgCgKJzjmpnoryqO8LmF3Gl/nL5XzeyFhAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1IC3dN+2yY8n8Uok2V3UGg5y8Fu1eeTtYedCdqPT/qCHPU3X7
	WV85qdX3IhzWuEWACiPPgB5xW3+YPCRIOn6NAeBw4/NXYwbAMja0+wrcRmlUi4uFpw==
X-Gm-Gg: AZFdTZdJw1GoCeYjCkxD8fcWQpZtkluC1q0Fqebj0JmQdDrn/3BX+ITYYKJ+M4GLSIi
	9ZOnAnTKnnnVmIup+vyBY7BwmN+4/uewvS3NVzipFlp7dYXD6JYZtRtfdAxcFA1rlPEQWnRVnQq
	kmTBhiHWl82LITV8XSpQMpToxZlFbpnKmzdGfWUyOH935pdXmdpVAO/WGmIbpzlv+6mHUCiaZxw
	5yZCrrDlzX2ZwofuHt08Q17F48EH6QVuvdY7Lys13BST8RD5yg8SYPSAHankBTv2qN18jlD5qJ3
	WYgISw+2dUhPhKneJra3RNSJrdTyxzmdwPyJXVMR04Bt95DO+ieRONVHLMLReDNeXdb5qxDIaN8
	XTBRUyssiDSnIsrdfX+hRmvfZPF+bMe50yeAIGpbfetlCWMTPHVPWssOB/IX2GL1Mvo1s8WaWHX
	SS9XHrWbSmwaTqgZlEeh15El1mSa4UYExrSXsLU5CeaEkpoNTacY1UQJG6GSUkDXpiT1Joxx0cn
	sZlhNvXIvM0D4QpHBqz/9smcEwd7Lf0ffRqoQjRCsXyjPwWHV0hBBEee7ev/f8mwoq64SsC/71T
	On9h4x10yr5ip1YMMl1wVm+LH5CcIAG+Wqty1xXaHiEnc3I74xO9zO/WTEqi
X-Received: by 2002:a05:600c:4ecd:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bd9e0bb001mr52791245e9.13.1797528251662;
        Thu, 17 Dec 2026 09:24:11 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm3531625e9.5.2026.12.17.09.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:24:11 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 17 Dec 2026 18:23:40 +0100
Subject: [PATCH net-next v4 5/6] net: ethernet: add HPE GXP UMAC driver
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-umac-v4-5-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
In-Reply-To: <20261217-umac-v4-0-5b09ed224277@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Po-Yu Chuang <ratbert@faraday-tech.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 Georg Hackel <georg.hackel@9elements.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=44538;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=UOpnU2nHz96E2uvigs/ygyg4/oatIFdbTccRfFhq4JA=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrJBqrcn3CtVtVtbarK3wc+Ca21onBCPRYT+Pgk
 5Pj2ll6pGiJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayQaqwAKCRBimpLMgN6T
 y7VHD/4nNxHV6znYKHHxflIn+wXfCvgeloaylNVAkNJgI2tV+yiTjVMer4c7GX+tJ5WaVzdKUoj
 QlshnlGLSsGKxZYwXj7oTSIEIClQ+PCLfCJF1oslTIgBaTptRVg9s9hg5ahtbjVlU38MiZ4+kVW
 LB5rgSTvsPkeOLf7cyDsmLvQe9qHXLXMegiZ17zaDaaHFVsOiUQ8S84+Q54YbIElqEkgOatd8oF
 Q6KOvE0iVma5XUBDTK7q8tqUJo2d/GiAijd7nZ+tr+E0gV8XBOm3aYHnXh6jP+miVh8bohhf6GM
 ozOj/GDUCETRUXWAe5/0g7AbqFlQgqCpmml77yzSSuI7Xok0jXtYV6HCU0qEHIrZfRwSae+a2ox
 2XlzCJ3OHv/as429bnFgfJVJXAxT1un1qIpKEvF+0tkcs9YQV+Y2xRrKzDFzM2W1H3Q6937pnGf
 z2TiXrt/qY1I4eTxxPCDgWvr86Iic/dNQ/HC06hvLwhDMX6kYMCMwu1SYpNWnQzApg4RtHDw2/P
 q4HIbmHi4+GvSs/ImluBNJl/2U2lz6azbGqmRpLDE5q0ND9V2FO51VcZQfdeQlVaLyKOLLacr+B
 ykVll9rW7Olo3f+jhDIEKC43LNRqruCITzEEs6m6Jr6AnPEOPsLJLOsCeclrlxtlpD3reD9rYlJ
 nKpMmTUDh63lNKQ==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Add the Ethernet MAC driver for the HPE GXP BMC SoC used in ProLiant
Gen10/Gen11 servers. The GXP includes two UMAC instances: one for
dedicated BMC management connected to an external PHY, and one for
NC-SI communication. The UMAC driver supports:

- SGMII via internal SGMII PHY modelled as phylink PCS
- NC-SI support for sideband management through host NIC
- NAPI with page_pool based RX ring
- Multicast hash filtering and promiscuous mode
- Standard ethtool operations

Co-developed-by: Jean-Marie Verdun <verdun@hpe.com>
Signed-off-by: Jean-Marie Verdun <verdun@hpe.com>
Co-developed-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
Signed-off-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
Signed-off-by: Georg Hackel <georg.hackel@9elements.com>
Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 drivers/net/ethernet/Kconfig        |    1 +
 drivers/net/ethernet/Makefile       |    1 +
 drivers/net/ethernet/hpe/Kconfig    |   37 +
 drivers/net/ethernet/hpe/Makefile   |    6 +
 drivers/net/ethernet/hpe/gxp_umac.c | 1409 +++++++++++++++++++++++++++++++++++
 drivers/net/ethernet/hpe/gxp_umac.h |  117 +++
 6 files changed, 1571 insertions(+)

diff --git a/drivers/net/ethernet/Kconfig b/drivers/net/ethernet/Kconfig
index c2b0161d0bec..c6f3c722ca98 100644
--- a/drivers/net/ethernet/Kconfig
+++ b/drivers/net/ethernet/Kconfig
@@ -65,6 +65,7 @@ source "drivers/net/ethernet/freescale/Kconfig"
 source "drivers/net/ethernet/fungible/Kconfig"
 source "drivers/net/ethernet/google/Kconfig"
 source "drivers/net/ethernet/hisilicon/Kconfig"
+source "drivers/net/ethernet/hpe/Kconfig"
 source "drivers/net/ethernet/huawei/Kconfig"
 source "drivers/net/ethernet/i825xx/Kconfig"
 source "drivers/net/ethernet/ibm/Kconfig"
diff --git a/drivers/net/ethernet/Makefile b/drivers/net/ethernet/Makefile
index a306dae23bcb..65e00a93049b 100644
--- a/drivers/net/ethernet/Makefile
+++ b/drivers/net/ethernet/Makefile
@@ -44,6 +44,7 @@ obj-$(CONFIG_NET_VENDOR_FREESCALE) += freescale/
 obj-$(CONFIG_NET_VENDOR_FUNGIBLE) += fungible/
 obj-$(CONFIG_NET_VENDOR_GOOGLE) += google/
 obj-$(CONFIG_NET_VENDOR_HISILICON) += hisilicon/
+obj-$(CONFIG_NET_VENDOR_HPE) += hpe/
 obj-$(CONFIG_NET_VENDOR_HUAWEI) += huawei/
 obj-$(CONFIG_NET_VENDOR_IBM) += ibm/
 obj-$(CONFIG_NET_VENDOR_INTEL) += intel/
diff --git a/drivers/net/ethernet/hpe/Kconfig b/drivers/net/ethernet/hpe/Kconfig
new file mode 100644
index 000000000000..6375f0373644
--- /dev/null
+++ b/drivers/net/ethernet/hpe/Kconfig
@@ -0,0 +1,37 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# HPE network device configuration
+
+config NET_VENDOR_HPE
+	bool "Hewlett Packard Enterprise devices"
+	default y
+	depends on ARCH_HPE || COMPILE_TEST
+	help
+	  If you have a network (Ethernet) card belonging to this class, say Y.
+
+	  Note that the answer to this question doesn't directly affect the
+	  kernel: saying N will just cause the configurator to skip all
+	  the questions about HPE devices. If you say Y, you will be asked
+	  for your specific card in the following questions.
+
+if NET_VENDOR_HPE
+
+config GXP_UMAC
+	tristate "HPE GXP UMAC support"
+	depends on ARCH_HPE || COMPILE_TEST
+	depends on NET_NCSI
+	depends on HAS_IOMEM
+	select CRC32
+	select PHYLINK
+	select PAGE_POOL
+	select RESET_CONTROLLER
+	help
+	  This driver supports the UMAC ethernet controller found on
+	  HPE GXP BMC SoCs. The GXP is used in HPE ProLiant Gen10/Gen11
+	  servers. Say Y here if you want to use the ethernet interface
+	  on these systems.
+
+	  To compile this driver as a module, choose M here. The module
+	  will be called gxp_umac.
+
+endif # NET_VENDOR_HPE
diff --git a/drivers/net/ethernet/hpe/Makefile b/drivers/net/ethernet/hpe/Makefile
new file mode 100644
index 000000000000..654b6b947106
--- /dev/null
+++ b/drivers/net/ethernet/hpe/Makefile
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Makefile for HPE network device drivers
+#
+
+obj-$(CONFIG_GXP_UMAC) += gxp_umac.o
diff --git a/drivers/net/ethernet/hpe/gxp_umac.c b/drivers/net/ethernet/hpe/gxp_umac.c
new file mode 100644
index 000000000000..40cb5de17981
--- /dev/null
+++ b/drivers/net/ethernet/hpe/gxp_umac.c
@@ -0,0 +1,1409 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * HPE GXP UMAC Ethernet driver
+ *
+ * Copyright (C) 2019 Hewlett Packard Enterprise Development LP.
+ * Copyright (C) 2026 9elements GmbH
+ */
+
+#include <linux/bitfield.h>
+#include <linux/crc32.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/dma-mapping.h>
+#include <linux/err.h>
+#include <linux/etherdevice.h>
+#include <linux/ethtool.h>
+#include <linux/if_vlan.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/mdio.h>
+#include <linux/mii.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/netdevice.h>
+#include <linux/of.h>
+#include <linux/of_mdio.h>
+#include <linux/of_net.h>
+#include <linux/phy.h>
+#include <linux/phylink.h>
+#include <linux/platform_device.h>
+#include <linux/reset.h>
+#include <linux/rtnetlink.h>
+#include <linux/spinlock.h>
+#include <linux/workqueue.h>
+#include <net/ncsi.h>
+#include <net/netdev_queues.h>
+#include <net/page_pool/helpers.h>
+
+#include "gxp_umac.h"
+
+#define DRV_NAME "gxp-umac"
+
+struct umac_priv {
+	struct platform_device *pdev;
+	void __iomem *base;
+
+	struct phylink_config phylink_config;
+	struct phylink *phylink;
+	phy_interface_t phy_mode;
+
+	struct mdio_device *pcs_phy;
+	struct phylink_pcs pcs;
+
+	struct umac_tx_descs *tx_descs;
+	struct umac_rx_descs *rx_descs;
+	dma_addr_t tx_descs_dma_addr;
+	dma_addr_t rx_descs_dma_addr;
+
+	unsigned int rx_offset[UMAC_MAX_RX_DESC_ENTRIES];
+	struct page *rx_page[UMAC_MAX_RX_DESC_ENTRIES];
+	struct page_pool *page_pool;
+
+	struct sk_buff *tx_skb[UMAC_MAX_TX_DESC_ENTRIES];
+	dma_addr_t tx_dma[UMAC_MAX_TX_DESC_ENTRIES];
+
+	/* For UMAC_INTERRUPT */
+	spinlock_t lock;
+
+	/*
+	 * For UMAC_CONFIG_STATUS, UMAC_RING_PTR, link/speed/duplex/promisc,
+	 * mc_hash, UMAC_MC_ADDR_FILT_{LO,HI}, and the TX recovery sequence.
+	 */
+	struct mutex cfg_lock;
+
+	/* For MAC reset, also serializes MDIO R/W. */
+	struct mutex reset_lock;
+
+	int duplex;
+	int speed;
+	bool link;
+
+	bool promisc;
+
+	struct reset_control *rst;
+	u32 mc_hash[2];
+
+	struct work_struct tx_timeout_task;
+	unsigned int tx_done;
+	unsigned int tx_cur;
+	unsigned int rx_cur;
+
+	struct napi_struct napi;
+	struct net_device *ndev;
+
+	struct ncsi_dev *ncsidev;
+	bool use_ncsi;
+
+	struct mii_bus *mii_bus;
+};
+
+static int umac_ioctl(struct net_device *ndev, struct ifreq *ifr, int cmd)
+{
+	struct umac_priv *umac = netdev_priv(ndev);
+
+	if (!netif_running(ndev))
+		return -EINVAL;
+
+	return phylink_mii_ioctl(umac->phylink, ifr, cmd);
+}
+
+static void umac_set_mac_address(struct net_device *ndev, const u8 *addr)
+{
+	struct umac_priv *umac = netdev_priv(ndev);
+	unsigned int value;
+
+	value = addr[0] << 8 | addr[1];
+	writel(value, umac->base + UMAC_MAC_ADDR_HI);
+	value = addr[2] << 8 | addr[3];
+	writel(value, umac->base + UMAC_MAC_ADDR_MID);
+	value = addr[4] << 8 | addr[5];
+	writel(value, umac->base + UMAC_MAC_ADDR_LO);
+}
+
+static int umac_eth_mac_addr(struct net_device *ndev, void *p)
+{
+	int ret;
+
+	ret = eth_mac_addr(ndev, p);
+	if (ret)
+		return ret;
+
+	umac_set_mac_address(ndev, ndev->dev_addr);
+	return 0;
+}
+
+static void umac_channel_enable(struct umac_priv *umac)
+{
+	unsigned int value;
+
+	value = readl(umac->base + UMAC_CONFIG_STATUS);
+	value |= UMAC_CFG_TXEN | UMAC_CFG_RXEN;
+	writel(value, umac->base + UMAC_CONFIG_STATUS);
+
+	writel(0, umac->base + UMAC_RING_PROMPT);
+}
+
+static void umac_channel_disable(struct umac_priv *umac)
+{
+	writel(0, umac->base + UMAC_CONFIG_STATUS);
+	readl(umac->base + UMAC_CONFIG_STATUS);
+}
+
+static int umac_mdio_op(struct umac_priv *umac, int addr, int regnum, u32 dir)
+{
+	u32 val;
+
+	val = readl(umac->base + UMAC_MDIO_MII);
+	val &= ~(UMAC_MDIO_PHY_ADDR | UMAC_MDIO_REG_ADDR | UMAC_MDIO_MRNW);
+	val |= FIELD_PREP(UMAC_MDIO_PHY_ADDR, addr) |
+	       FIELD_PREP(UMAC_MDIO_REG_ADDR, regnum) | dir;
+	writel(val, umac->base + UMAC_MDIO_MII);
+	writel(val | UMAC_MDIO_MOWNER, umac->base + UMAC_MDIO_MII);
+
+	return readl_poll_timeout(umac->base + UMAC_MDIO_MII, val,
+				  !(val & UMAC_MDIO_MOWNER), UMAC_SLEEP_US,
+				  UMAC_TIMEOUT_US);
+}
+
+static int umac_mdio_read(struct mii_bus *bus, int addr, int regnum)
+{
+	struct umac_priv *umac = bus->priv;
+	int ret;
+
+	mutex_lock(&umac->reset_lock);
+	ret = umac_mdio_op(umac, addr, regnum, UMAC_MDIO_MRNW);
+	if (!ret)
+		ret = readl(umac->base + UMAC_MDIO_DATA) & UMAC_MDIO_DATA_MASK;
+	mutex_unlock(&umac->reset_lock);
+
+	return ret;
+}
+
+static int umac_mdio_write(struct mii_bus *bus, int addr, int regnum, u16 val)
+{
+	struct umac_priv *umac = bus->priv;
+	int ret;
+
+	mutex_lock(&umac->reset_lock);
+	writel(val, umac->base + UMAC_MDIO_DATA);
+	ret = umac_mdio_op(umac, addr, regnum, 0);
+	mutex_unlock(&umac->reset_lock);
+
+	return ret;
+}
+
+static int umac_wait_idle(struct umac_priv *umac, u32 mask)
+{
+	u32 status;
+
+	return readl_poll_timeout(umac->base + UMAC_CONFIG_STATUS2, status,
+				  (status & mask) == mask, UMAC_SLEEP_US,
+				  UMAC_TIMEOUT_US);
+}
+
+static int umac_alloc_rings(struct net_device *ndev)
+{
+	struct umac_priv *umac = netdev_priv(ndev);
+	struct platform_device *pdev = umac->pdev;
+	int err;
+
+	err = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
+	if (err) {
+		dev_err(&pdev->dev, "No suitable DMA available\n");
+		return err;
+	}
+
+	umac->tx_descs =
+		dmam_alloc_coherent(&pdev->dev, sizeof(*umac->tx_descs),
+				    &umac->tx_descs_dma_addr, GFP_KERNEL);
+	if (!umac->tx_descs)
+		return -ENOMEM;
+
+	umac->rx_descs =
+		dmam_alloc_coherent(&pdev->dev, sizeof(*umac->rx_descs),
+				    &umac->rx_descs_dma_addr, GFP_KERNEL);
+	if (!umac->rx_descs)
+		return -ENOMEM;
+
+	return 0;
+}
+
+static int umac_create_page_pool(struct umac_priv *umac)
+{
+	struct page_pool_params pp = {
+		.order = 0,
+		.flags = PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV,
+		.pool_size = UMAC_MAX_RX_DESC_ENTRIES,
+		.nid = NUMA_NO_NODE,
+		.dev = &umac->pdev->dev,
+		.napi = &umac->napi,
+		.netdev = umac->ndev,
+		.dma_dir = DMA_FROM_DEVICE,
+		.offset = 0,
+		.max_len = PAGE_SIZE,
+	};
+	struct page_pool *pool;
+
+	pool = page_pool_create(&pp);
+	if (IS_ERR(pool))
+		return PTR_ERR(pool);
+
+	umac->page_pool = pool;
+	return 0;
+}
+
+static void umac_rx_arm(struct umac_priv *umac, unsigned int i)
+{
+	struct umac_rx_desc_entry *prxdesc = &umac->rx_descs->entrylist[i];
+
+	prxdesc->dmaaddress =
+		cpu_to_le32(page_pool_get_dma_addr(umac->rx_page[i])
+			+ umac->rx_offset[i]);
+	prxdesc->count = cpu_to_le16(UMAC_MAX_RX_FRAME_SIZE);
+	dma_wmb();
+	WRITE_ONCE(prxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
+}
+
+static int umac_rx_refill(struct umac_priv *umac, unsigned int i)
+{
+	unsigned int offset;
+	struct page *page;
+
+	page = page_pool_dev_alloc_frag(umac->page_pool, &offset,
+					UMAC_RX_BUF_SIZE);
+	if (!page)
+		return -ENOMEM;
+
+	umac->rx_page[i] = page;
+	umac->rx_offset[i] = offset + NET_IP_ALIGN;
+	umac_rx_arm(umac, i);
+
+	return 0;
+}
+
+static void umac_free_rx_pages(struct umac_priv *umac)
+{
+	unsigned int i;
+
+	for (i = 0; i < UMAC_MAX_RX_DESC_ENTRIES; i++) {
+		if (!umac->rx_page[i])
+			continue;
+
+		page_pool_put_full_page(umac->page_pool, umac->rx_page[i],
+					false);
+
+		umac->rx_page[i] = NULL;
+	}
+}
+
+static void umac_destroy_page_pool(struct umac_priv *umac)
+{
+	umac_free_rx_pages(umac);
+	page_pool_destroy(umac->page_pool);
+	umac->page_pool = NULL;
+}
+
+static int umac_alloc_rx_pages(struct umac_priv *umac)
+{
+	unsigned int i;
+
+	for (i = 0; i < UMAC_MAX_RX_DESC_ENTRIES; i++) {
+		if (umac_rx_refill(umac, i)) {
+			umac_free_rx_pages(umac);
+			return -ENOMEM;
+		}
+	}
+
+	return 0;
+}
+
+static void umac_free_tx_skbs(struct umac_priv *umac)
+{
+	struct device *dev = &umac->pdev->dev;
+	unsigned int i;
+
+	for (i = 0; i < UMAC_MAX_TX_DESC_ENTRIES; i++) {
+		if (!umac->tx_skb[i])
+			continue;
+
+		dma_unmap_single(dev, umac->tx_dma[i], umac->tx_skb[i]->len,
+				 DMA_TO_DEVICE);
+		dev_kfree_skb_any(umac->tx_skb[i]);
+		umac->tx_skb[i] = NULL;
+	}
+
+	WRITE_ONCE(umac->tx_done, umac->tx_cur);
+	netdev_reset_queue(umac->ndev);
+}
+
+static int umac_drop_tx(struct umac_priv *umac)
+{
+	int ret;
+
+	umac_wait_idle(umac, UMAC_STS2_IDLE_MASK);
+
+	/*
+	 * With MAC stopped under load, and rings are re-initialised
+	 * afterwards, the first frame after re-enabling may be lost.
+	 * Thus reset on every path that drops the rings.
+	 */
+	mutex_lock(&umac->reset_lock);
+	ret = reset_control_assert(umac->rst);
+	if (!ret) {
+		usleep_range(10000, 20000);
+		ret = reset_control_deassert(umac->rst);
+	}
+	mutex_unlock(&umac->reset_lock);
+
+	if (ret)
+		netdev_err(umac->ndev, "MAC reset failed: %d\n", ret);
+
+	umac_free_tx_skbs(umac);
+
+	return ret;
+}
+
+static void umac_init_ring_descriptors(struct net_device *ndev)
+{
+	struct umac_priv *umac = netdev_priv(ndev);
+	unsigned int i;
+
+	memset(umac->tx_descs, 0, sizeof(*umac->tx_descs));
+
+	for (i = 0; i < UMAC_MAX_RX_DESC_ENTRIES; i++)
+		umac_rx_arm(umac, i);
+
+	umac->tx_cur = 0;
+	umac->tx_done = 0;
+	umac->rx_cur = 0;
+}
+
+static int umac_init_hw(struct net_device *ndev)
+{
+	struct umac_priv *umac = netdev_priv(ndev);
+	unsigned long flags;
+	unsigned int value;
+	int err;
+
+	umac_channel_disable(umac);
+	err = umac_wait_idle(umac, UMAC_STS2_IDLE_MASK);
+	if (err) {
+		netdev_err(ndev, "MAC failed to stop\n");
+		return err;
+	}
+
+	writel(0, umac->base + UMAC_RING_PTR);
+	writel(0, umac->base + UMAC_CLEAR_STATUS);
+	writel(0, umac->base + UMAC_CKSUM_CONFIG);
+
+	value = FIELD_PREP(UMAC_TX_RING_SIZE_MASK,
+			   UMAC_RING_SIZE_VAL(UMAC_MAX_TX_DESC_ENTRIES)) |
+		FIELD_PREP(UMAC_RX_RING_SIZE_MASK,
+			   UMAC_RING_SIZE_VAL(UMAC_MAX_RX_DESC_ENTRIES));
+	writel(value, umac->base + UMAC_RING_SIZE);
+
+	writel(umac->rx_descs_dma_addr, umac->base + UMAC_RX_RING_ADDR);
+	writel(umac->tx_descs_dma_addr, umac->base + UMAC_TX_RING_ADDR);
+
+	writel(UMAC_DMA_CFG_BURST_SIZE, umac->base + UMAC_DMA_CONFIG);
+
+	spin_lock_irqsave(&umac->lock, flags);
+	writel(UMAC_RX_INT | UMAC_TX_INT, umac->base + UMAC_INTERRUPT);
+	spin_unlock_irqrestore(&umac->lock, flags);
+
+	umac_set_mac_address(ndev, ndev->dev_addr);
+	writel(umac->mc_hash[0], umac->base + UMAC_MC_ADDR_FILT_LO);
+	writel(umac->mc_hash[1], umac->base + UMAC_MC_ADDR_FILT_HI);
+
+	return 0;
+}
+
+static unsigned int umac_tx_avail(struct umac_priv *umac)
+{
+	return UMAC_MAX_TX_DESC_ENTRIES -
+	       (READ_ONCE(umac->tx_cur) - READ_ONCE(umac->tx_done));
+}
+
+static netdev_tx_t umac_start_xmit(struct sk_buff *skb, struct net_device *ndev)
+{
+	struct netdev_queue *txq = netdev_get_tx_queue(ndev, 0);
+	struct umac_priv *umac = netdev_priv(ndev);
+	struct device *dev = &umac->pdev->dev;
+	struct umac_tx_desc_entry *ptxdesc;
+	unsigned int cur = umac->tx_cur;
+	unsigned int idx;
+	dma_addr_t dma;
+
+	if (unlikely(cur - READ_ONCE(umac->tx_done) >=
+		     UMAC_MAX_TX_DESC_ENTRIES)) {
+		netif_stop_queue(ndev);
+		netdev_warn_once(ndev, "Tx Ring full when queue awake!\n");
+		return NETDEV_TX_BUSY;
+	}
+
+	if (skb_put_padto(skb, ETH_ZLEN)) {
+		DEV_STATS_INC(ndev, tx_dropped);
+		goto kick;
+	}
+
+	if (unlikely(skb->len > UMAC_MAX_FRAME_SIZE)) {
+		dev_err_ratelimited(dev, "send data %u bytes > %u\n", skb->len,
+				    UMAC_MAX_FRAME_SIZE);
+		DEV_STATS_INC(ndev, tx_dropped);
+		dev_kfree_skb_any(skb);
+		goto kick;
+	}
+
+	dma = dma_map_single(dev, skb->data, skb->len, DMA_TO_DEVICE);
+	if (unlikely(dma_mapping_error(dev, dma))) {
+		DEV_STATS_INC(ndev, tx_dropped);
+		dev_kfree_skb_any(skb);
+		goto kick;
+	}
+
+	idx = cur % UMAC_MAX_TX_DESC_ENTRIES;
+	umac->tx_skb[idx] = skb;
+	umac->tx_dma[idx] = dma;
+
+	ptxdesc = &umac->tx_descs->entrylist[idx];
+	ptxdesc->dmaaddress = cpu_to_le32(dma);
+	ptxdesc->count = cpu_to_le16(skb->len);
+	ptxdesc->cksumoffset = cpu_to_le32(0);
+
+	skb_tx_timestamp(skb);
+	netdev_tx_sent_queue(txq, skb->len);
+
+	dma_wmb();
+	WRITE_ONCE(ptxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
+
+	WRITE_ONCE(umac->tx_cur, cur + 1);
+	netif_txq_maybe_stop(txq, umac_tx_avail(umac), 1,
+			     UMAC_MAX_TX_DESC_ENTRIES / 4);
+
+kick:
+	if (!netdev_xmit_more() || netif_xmit_stopped(txq))
+		writel(0, umac->base + UMAC_RING_PROMPT);
+
+	return NETDEV_TX_OK;
+}
+
+static int umac_rx(struct net_device *ndev, int budget)
+{
+	struct umac_priv *umac = netdev_priv(ndev);
+	struct umac_rx_desc_entry *prxdesc;
+	struct sk_buff *skb;
+	unsigned int offset;
+	int rxpktcount = 0;
+	struct page *page;
+	unsigned int len;
+	u16 status;
+
+	while (rxpktcount < budget) {
+		prxdesc = &umac->rx_descs->entrylist[umac->rx_cur];
+		status = le16_to_cpu(READ_ONCE(prxdesc->status));
+		if (status & UMAC_RING_ENTRY_HW_OWN)
+			break;
+
+		dma_rmb();
+		len = le16_to_cpu(READ_ONCE(prxdesc->count));
+
+		offset = umac->rx_offset[umac->rx_cur];
+		page = umac->rx_page[umac->rx_cur];
+
+		if (unlikely(status & UMAC_RING_RX_ERR_MASK)) {
+			DEV_STATS_INC(ndev, rx_errors);
+			if (status & UMAC_RING_RX_CRC_ERR)
+				DEV_STATS_INC(ndev, rx_crc_errors);
+			if (status & UMAC_RING_RX_LEN_ERR)
+				DEV_STATS_INC(ndev, rx_length_errors);
+			if (status & UMAC_RING_RX_OVERRUN)
+				DEV_STATS_INC(ndev, rx_over_errors);
+			goto rearm;
+		}
+
+		if (unlikely(status & UMAC_RING_RX_FRAME_ERR)) {
+			DEV_STATS_INC(ndev, rx_errors);
+			DEV_STATS_INC(ndev, rx_frame_errors);
+			goto rearm;
+		}
+
+		if (unlikely(len < ETH_HLEN + ETH_FCS_LEN ||
+			     len > UMAC_MAX_RX_FRAME_SIZE)) {
+			DEV_STATS_INC(ndev, rx_errors);
+			DEV_STATS_INC(ndev, rx_length_errors);
+			goto rearm;
+		}
+
+		len -= ETH_FCS_LEN;
+
+		skb = napi_alloc_skb(&umac->napi, ETH_HLEN);
+		if (unlikely(!skb))
+			goto drop;
+
+		if (unlikely(umac_rx_refill(umac, umac->rx_cur))) {
+			napi_consume_skb(skb, budget);
+			goto drop;
+		}
+
+		page_pool_dma_sync_for_cpu(umac->page_pool, page, offset, len);
+		skb_add_rx_frag(skb, 0, page, offset, len, UMAC_RX_BUF_SIZE);
+		skb_mark_for_recycle(skb);
+		__pskb_pull_tail(skb, ETH_HLEN);
+
+		skb->protocol = eth_type_trans(skb, ndev);
+		if (unlikely((umac->use_ncsi &&
+			      eth_type_vlan(skb->protocol)) ||
+			      (skb->protocol == htons(ETH_P_NCSI) &&
+			      skb_linearize(skb)))) {
+			dev_kfree_skb_any(skb);
+			DEV_STATS_INC(ndev, rx_dropped);
+			goto next;
+		}
+		dev_sw_netstats_rx_add(ndev, len);
+		napi_gro_receive(&umac->napi, skb);
+		goto next;
+drop:
+		DEV_STATS_INC(ndev, rx_dropped);
+rearm:
+		umac_rx_arm(umac, umac->rx_cur);
+next:
+		umac->rx_cur = (umac->rx_cur + 1) % UMAC_MAX_RX_DESC_ENTRIES;
+		rxpktcount++;
+	}
+
+	if (rxpktcount)
+		writel(0, umac->base + UMAC_RING_PROMPT);
+
+	return rxpktcount;
+}
+
+static void umac_tx_done(struct net_device *ndev, int budget)
+{
+	struct netdev_queue *txq = netdev_get_tx_queue(ndev, 0);
+	struct umac_priv *umac = netdev_priv(ndev);
+	unsigned int cur = READ_ONCE(umac->tx_cur);
+	struct umac_tx_desc_entry *ptxdesc;
+	unsigned int done = umac->tx_done;
+	unsigned int pkts = 0, bytes = 0;
+	struct sk_buff *skb;
+	unsigned int idx;
+
+	while (done != cur) {
+		idx = done % UMAC_MAX_TX_DESC_ENTRIES;
+		ptxdesc = &umac->tx_descs->entrylist[idx];
+
+		if (le16_to_cpu(READ_ONCE(ptxdesc->status)) &
+		    UMAC_RING_ENTRY_HW_OWN)
+			break;
+
+		dma_rmb();
+		skb = umac->tx_skb[idx];
+		dma_unmap_single(&umac->pdev->dev, umac->tx_dma[idx], skb->len,
+				 DMA_TO_DEVICE);
+		pkts++;
+		bytes += skb->len;
+		napi_consume_skb(skb, budget);
+		umac->tx_skb[idx] = NULL;
+		done++;
+	}
+
+	if (!pkts)
+		return;
+
+	WRITE_ONCE(umac->tx_done, done);
+
+	dev_sw_netstats_tx_add(ndev, pkts, bytes);
+	netif_txq_completed_wake(txq, pkts, bytes, umac_tx_avail(umac),
+				 UMAC_MAX_TX_DESC_ENTRIES / 4);
+}
+
+static void umac_irq_enable(struct umac_priv *umac)
+{
+	unsigned long flags;
+	unsigned int value;
+
+	spin_lock_irqsave(&umac->lock, flags);
+	value = readl(umac->base + UMAC_INTERRUPT);
+	value &= ~(UMAC_RX_INT | UMAC_TX_INT);
+	value |= (UMAC_RX_INTEN | UMAC_TX_INTEN);
+	writel(value, umac->base + UMAC_INTERRUPT);
+	spin_unlock_irqrestore(&umac->lock, flags);
+}
+
+static void umac_irq_disable(struct umac_priv *umac)
+{
+	unsigned long flags;
+	unsigned int value;
+
+	spin_lock_irqsave(&umac->lock, flags);
+	value = readl(umac->base + UMAC_INTERRUPT);
+	value |= (UMAC_RX_INT | UMAC_TX_INT);
+	value &= ~(UMAC_RX_INTEN | UMAC_TX_INTEN);
+	writel(value, umac->base + UMAC_INTERRUPT);
+	spin_unlock_irqrestore(&umac->lock, flags);
+}
+
+static irqreturn_t umac_interrupt(int irq, void *p_ndev)
+{
+	struct net_device *ndev = (struct net_device *)p_ndev;
+	struct umac_priv *umac = netdev_priv(ndev);
+
+	if (!(readl(umac->base + UMAC_INTERRUPT) & (UMAC_RX_INT | UMAC_TX_INT)))
+		return IRQ_NONE;
+
+	umac_irq_disable(umac);
+	napi_schedule(&umac->napi);
+
+	return IRQ_HANDLED;
+}
+
+static void umac_resync_ring_ptr(struct umac_priv *umac)
+{
+	struct netdev_queue *txq = netdev_get_tx_queue(umac->ndev, 0);
+	unsigned int rx = umac->rx_cur, tx, n;
+	u32 ptr;
+
+	for (n = 0; n < UMAC_MAX_RX_DESC_ENTRIES; n++) {
+		if (le16_to_cpu(READ_ONCE(umac->rx_descs->entrylist[rx].status))
+				& UMAC_RING_ENTRY_HW_OWN)
+			break;
+		rx = (rx + 1) % UMAC_MAX_RX_DESC_ENTRIES;
+	}
+
+	__netif_tx_lock_bh(txq);
+	tx = umac->tx_done;
+	while (tx != umac->tx_cur &&
+	       !(le16_to_cpu(READ_ONCE(umac->tx_descs->entrylist[tx
+				       % UMAC_MAX_TX_DESC_ENTRIES].status)) &
+					UMAC_RING_ENTRY_HW_OWN))
+		tx++;
+
+	ptr = readl(umac->base + UMAC_RING_PTR) &
+	      ~(UMAC_TX_RING_PTR_MASK | UMAC_RX_RING_PTR_MASK);
+	ptr |= FIELD_PREP(UMAC_RX_RING_PTR_MASK, rx) |
+	       FIELD_PREP(UMAC_TX_RING_PTR_MASK, tx % UMAC_MAX_TX_DESC_ENTRIES);
+	writel(ptr, umac->base + UMAC_RING_PTR);
+	__netif_tx_unlock_bh(txq);
+}
+
+static int umac_set_link(struct umac_priv *umac)
+{
+	u32 value;
+	int err;
+
+	umac_channel_disable(umac);
+	err = umac_wait_idle(umac, UMAC_STS2_IDLE_MASK);
+	if (err) {
+		netdev_err(umac->ndev, "MAC failed to stop\n");
+		return err;
+	}
+
+	umac_resync_ring_ptr(umac);
+
+	/* clocks gated by umac_channel_disable(), keep them off for 2us */
+	udelay(2);
+
+	value = readl(umac->base + UMAC_CONFIG_STATUS);
+	if (umac->speed == SPEED_1000)
+		value |= UMAC_CFG_GTX_CLK_EN | UMAC_CFG_GIGABIT_MODE;
+	else
+		value |= UMAC_CFG_TX_CLK_EN;
+	if (umac->duplex == DUPLEX_FULL)
+		value |= UMAC_CFG_FULL_DUPLEX;
+	if (umac->promisc)
+		value |= UMAC_CFG_PROMISC;
+	writel(value, umac->base + UMAC_CONFIG_STATUS);
+	udelay(2);
+
+	umac_channel_enable(umac);
+
+	return 0;
+}
+
+static struct umac_priv *pcs_to_umac(struct phylink_pcs *pcs)
+{
+	return container_of(pcs, struct umac_priv, pcs);
+}
+
+static int umac_pcs_enable(struct phylink_pcs *pcs)
+{
+	struct mdio_device *mdio = pcs_to_umac(pcs)->pcs_phy;
+	int value;
+	int err;
+
+	err = mdiodev_modify(mdio, MII_BMCR, BMCR_LOOPBACK | BMCR_ANENABLE,
+			     BMCR_RESET);
+	if (err)
+		return err;
+
+	err = read_poll_timeout(mdiodev_read, value,
+				value < 0 || !(value & BMCR_RESET),
+				UMAC_SLEEP_US, UMAC_TIMEOUT_US, true, mdio,
+				MII_BMCR);
+	if (err)
+		return err;
+
+	if (value < 0)
+		return value;
+
+	return 0;
+}
+
+static unsigned int umac_pcs_inband_caps(struct phylink_pcs *pcs,
+					 phy_interface_t interface)
+{
+	return LINK_INBAND_DISABLE;
+}
+
+static void umac_pcs_get_state(struct phylink_pcs *pcs, unsigned int neg_mode,
+			       struct phylink_link_state *state)
+{
+	phylink_mii_c22_pcs_get_state(pcs_to_umac(pcs)->pcs_phy, neg_mode,
+				      state);
+}
+
+static int umac_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
+			   phy_interface_t interface,
+			   const unsigned long *advertising,
+			   bool permit_pause_to_mac)
+{
+	return phylink_mii_c22_pcs_config(pcs_to_umac(pcs)->pcs_phy, interface,
+					  advertising, neg_mode);
+}
+
+static void umac_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
+			     phy_interface_t interface, int speed, int duplex)
+{
+	struct mdio_device *mdio = pcs_to_umac(pcs)->pcs_phy;
+	u16 bmcr;
+	int val;
+
+	switch (speed) {
+	case SPEED_1000:
+		bmcr = BMCR_SPEED1000;
+		break;
+	case SPEED_100:
+		bmcr = BMCR_SPEED100;
+		break;
+	case SPEED_10:
+		bmcr = BMCR_SPEED10;
+		break;
+	default:
+		return;
+	}
+
+	if (duplex == DUPLEX_FULL)
+		bmcr |= BMCR_FULLDPLX;
+
+	if (mdiodev_modify(mdio, MII_BMCR,
+			   BMCR_ANENABLE | BMCR_SPEED1000 | BMCR_SPEED100 |
+				   BMCR_FULLDPLX,
+			   bmcr | BMCR_RESET) < 0)
+		return;
+
+	if (read_poll_timeout(mdiodev_read, val, val < 0 || !(val & BMCR_RESET),
+			      UMAC_SLEEP_US, UMAC_TIMEOUT_US, true, mdio,
+			      MII_BMCR))
+		dev_err(&mdio->dev, "PCS reset timed out\n");
+
+	if (val < 0)
+		dev_err(&mdio->dev, "MDIO read failed\n");
+}
+
+static const struct phylink_pcs_ops umac_pcs_ops = {
+	.pcs_enable = umac_pcs_enable,
+	.pcs_inband_caps = umac_pcs_inband_caps,
+	.pcs_get_state = umac_pcs_get_state,
+	.pcs_config = umac_pcs_config,
+	.pcs_link_up = umac_pcs_link_up,
+};
+
+static void umac_mac_config(struct phylink_config *config, unsigned int mode,
+			    const struct phylink_link_state *state)
+{
+	/* nothing meaningful to do */
+}
+
+static void umac_mac_link_down(struct phylink_config *config, unsigned int mode,
+			       phy_interface_t interface)
+{
+	struct umac_priv *umac = netdev_priv(to_net_dev(config->dev));
+	u32 value;
+
+	mutex_lock(&umac->cfg_lock);
+	umac->link = false;
+	value = readl(umac->base + UMAC_CONFIG_STATUS);
+	value &= ~(UMAC_CFG_TXEN | UMAC_CFG_RXEN);
+	writel(value, umac->base + UMAC_CONFIG_STATUS);
+	if (umac_wait_idle(umac, UMAC_STS2_IDLE_MASK))
+		netdev_err(umac->ndev, "MAC failed to stop\n");
+	mutex_unlock(&umac->cfg_lock);
+}
+
+static void umac_mac_link_up(struct phylink_config *config,
+			     struct phy_device *phy, unsigned int mode,
+			     phy_interface_t interface, int speed, int duplex,
+			     bool tx_pause, bool rx_pause)
+{
+	struct net_device *ndev = to_net_dev(config->dev);
+	struct umac_priv *umac = netdev_priv(ndev);
+	int err;
+
+	mutex_lock(&umac->cfg_lock);
+	umac->speed = speed;
+	umac->duplex = duplex;
+	umac->link = true;
+
+	if (netif_device_present(ndev)) {
+		napi_disable(&umac->napi);
+		umac_irq_disable(umac);
+		err = umac_set_link(umac);
+		napi_enable(&umac->napi);
+		umac_irq_enable(umac);
+		napi_schedule(&umac->napi);
+
+		if (err)
+			schedule_work(&umac->tx_timeout_task);
+	}
+
+	mutex_unlock(&umac->cfg_lock);
+}
+
+static int umac_set_rx_mode(struct net_device *ndev,
+			    struct netdev_hw_addr_list *uc,
+			    struct netdev_hw_addr_list *mc)
+{
+	struct umac_priv *umac = netdev_priv(ndev);
+	struct netdev_hw_addr *ha;
+	u32 hash[2] = {};
+	u32 value;
+
+	if (ndev->flags & (IFF_PROMISC | IFF_ALLMULTI)) {
+		hash[0] = ~0U;
+		hash[1] = ~0U;
+	} else {
+		netdev_hw_addr_list_for_each(ha, mc) {
+			u32 bit = ether_crc_le(ETH_ALEN, ha->addr) >> 26;
+
+			hash[bit >> 5] |= BIT(bit & 31);
+		}
+	}
+
+	mutex_lock(&umac->cfg_lock);
+	umac->mc_hash[0] = hash[0];
+	umac->mc_hash[1] = hash[1];
+	writel(umac->mc_hash[0], umac->base + UMAC_MC_ADDR_FILT_LO);
+	writel(umac->mc_hash[1], umac->base + UMAC_MC_ADDR_FILT_HI);
+
+	umac->promisc = !!(ndev->flags & IFF_PROMISC);
+	value = readl(umac->base + UMAC_CONFIG_STATUS);
+	if (umac->promisc)
+		value |= UMAC_CFG_PROMISC;
+	else
+		value &= ~UMAC_CFG_PROMISC;
+	writel(value, umac->base + UMAC_CONFIG_STATUS);
+	mutex_unlock(&umac->cfg_lock);
+
+	return 0;
+}
+
+static struct phylink_pcs *umac_mac_select_pcs(struct phylink_config *config,
+					       phy_interface_t interface)
+{
+	struct umac_priv *umac = netdev_priv(to_net_dev(config->dev));
+
+	if (interface == PHY_INTERFACE_MODE_SGMII)
+		return &umac->pcs;
+
+	return NULL;
+}
+
+static const struct phylink_mac_ops umac_phylink_ops = {
+	.mac_select_pcs = umac_mac_select_pcs,
+	.mac_config = umac_mac_config,
+	.mac_link_down = umac_mac_link_down,
+	.mac_link_up = umac_mac_link_up,
+};
+
+static int umac_poll(struct napi_struct *napi, int budget)
+{
+	struct umac_priv *umac = container_of(napi, struct umac_priv, napi);
+	struct net_device *ndev = umac->ndev;
+	int rx_done;
+
+	umac_tx_done(ndev, budget);
+
+	rx_done = umac_rx(ndev, budget);
+
+	if (rx_done < budget && napi_complete_done(napi, rx_done))
+		umac_irq_enable(umac);
+
+	return rx_done;
+}
+
+static int umac_open(struct net_device *ndev)
+{
+	struct umac_priv *umac = netdev_priv(ndev);
+	int err;
+
+	err = request_irq(ndev->irq, umac_interrupt, 0, ndev->name, ndev);
+	if (err) {
+		netdev_err(ndev, "failed to register irq\n");
+		return err;
+	}
+
+	err = umac_create_page_pool(umac);
+	if (err) {
+		free_irq(ndev->irq, ndev);
+		return err;
+	}
+
+	err = umac_alloc_rx_pages(umac);
+	if (err) {
+		umac_destroy_page_pool(umac);
+		free_irq(ndev->irq, ndev);
+		return err;
+	}
+
+	umac_init_ring_descriptors(ndev);
+	err = umac_init_hw(ndev);
+
+	if (err) {
+		free_irq(ndev->irq, ndev);
+		umac_drop_tx(umac);
+		umac_destroy_page_pool(umac);
+		return err;
+	}
+
+	napi_enable(&umac->napi);
+	umac_irq_enable(umac);
+	napi_schedule(&umac->napi);
+
+	netif_start_queue(ndev);
+
+	err = phylink_of_phy_connect(umac->phylink, umac->pdev->dev.of_node, 0);
+	if (err)
+		goto cleanup;
+
+	phylink_start(umac->phylink);
+
+	if (umac->use_ncsi) {
+		err = ncsi_start_dev(umac->ncsidev);
+		if (err) {
+			netdev_err(ndev, "failed to start ncsi\n");
+			phylink_stop(umac->phylink);
+			goto cleanup;
+		}
+	}
+
+	return 0;
+
+cleanup:
+	netif_tx_disable(ndev);
+	umac_channel_disable(umac);
+	napi_disable(&umac->napi);
+	umac_irq_disable(umac);
+	free_irq(ndev->irq, ndev);
+
+	umac_drop_tx(umac);
+	umac_destroy_page_pool(umac);
+
+	return err;
+}
+
+static int umac_stop(struct net_device *ndev)
+{
+	struct umac_priv *umac = netdev_priv(ndev);
+
+	netif_tx_disable(ndev);
+
+	if (umac->use_ncsi)
+		ncsi_stop_dev(umac->ncsidev);
+
+	phylink_stop(umac->phylink);
+	phylink_disconnect_phy(umac->phylink);
+
+	cancel_work(&umac->tx_timeout_task);
+
+	napi_disable(&umac->napi);
+	umac_irq_disable(umac);
+	free_irq(ndev->irq, ndev);
+
+	umac_channel_disable(umac);
+	/*
+	 * Failed TX timeout recovery leaves the device detached.
+	 * Attach it again so that the interface can be brought back up.
+	 */
+	netif_device_attach(ndev);
+
+	umac_drop_tx(umac);
+	umac_destroy_page_pool(umac);
+
+	return 0;
+}
+
+static void umac_tx_timeout(struct net_device *ndev, unsigned int txqueue)
+{
+	struct umac_priv *umac = netdev_priv(ndev);
+
+	schedule_work(&umac->tx_timeout_task);
+}
+
+static void umac_tx_timeout_task(struct work_struct *work)
+{
+	struct net_device *ndev;
+	struct umac_priv *umac;
+
+	umac = container_of(work, struct umac_priv, tx_timeout_task);
+	ndev = umac->ndev;
+
+	rtnl_lock();
+
+	if (!netif_running(ndev) || !netif_device_present(ndev))
+		goto unlock;
+
+	mutex_lock(&umac->cfg_lock);
+
+	netdev_err(ndev, "restarting after TX timeout\n");
+	napi_disable(&umac->napi);
+	netif_tx_disable(ndev);
+	umac_irq_disable(umac);
+	umac_channel_disable(umac);
+	if (umac_drop_tx(umac))
+		goto fail;
+
+	umac_init_ring_descriptors(ndev);
+	if (umac_init_hw(ndev))
+		goto fail;
+
+	if (umac->link && umac_set_link(umac))
+		goto fail;
+
+	napi_enable(&umac->napi);
+	umac_irq_enable(umac);
+	napi_schedule(&umac->napi);
+
+	netif_trans_update(ndev);
+	netif_wake_queue(ndev);
+
+	mutex_unlock(&umac->cfg_lock);
+	rtnl_unlock();
+	return;
+
+fail:
+	netif_device_detach(ndev);
+	napi_enable(&umac->napi);
+	mutex_unlock(&umac->cfg_lock);
+unlock:
+	rtnl_unlock();
+}
+
+static int umac_ethtool_get_link_ksettings(struct net_device *ndev,
+					   struct ethtool_link_ksettings *cmd)
+{
+	struct umac_priv *umac = netdev_priv(ndev);
+
+	return phylink_ethtool_ksettings_get(umac->phylink, cmd);
+}
+
+static int
+umac_ethtool_set_link_ksettings(struct net_device *ndev,
+				const struct ethtool_link_ksettings *cmd)
+{
+	struct umac_priv *umac = netdev_priv(ndev);
+
+	return phylink_ethtool_ksettings_set(umac->phylink, cmd);
+}
+
+static int umac_ethtool_nway_reset(struct net_device *ndev)
+{
+	struct umac_priv *umac = netdev_priv(ndev);
+
+	return phylink_ethtool_nway_reset(umac->phylink);
+}
+
+static const struct ethtool_ops umac_ethtool_ops = {
+	.get_ts_info = ethtool_op_get_ts_info,
+	.get_link_ksettings = umac_ethtool_get_link_ksettings,
+	.set_link_ksettings = umac_ethtool_set_link_ksettings,
+	.nway_reset = umac_ethtool_nway_reset,
+	.get_link = ethtool_op_get_link,
+};
+
+static const struct net_device_ops umac_netdev_ops = {
+	.ndo_open = umac_open,
+	.ndo_stop = umac_stop,
+	.ndo_start_xmit = umac_start_xmit,
+	.ndo_get_stats64 = dev_get_tstats64,
+	.ndo_eth_ioctl = umac_ioctl,
+	.ndo_tx_timeout = umac_tx_timeout,
+	.ndo_validate_addr = eth_validate_addr,
+	.ndo_set_mac_address = umac_eth_mac_addr,
+	.ndo_set_rx_mode_async = umac_set_rx_mode,
+};
+
+static int umac_init_mac_address(struct net_device *ndev)
+{
+	struct umac_priv *umac = netdev_priv(ndev);
+	struct device *dev = &umac->pdev->dev;
+	int ret;
+
+	ret = of_get_ethdev_address(dev->of_node, ndev);
+	if (ret == -EPROBE_DEFER)
+		return ret;
+
+	if (ret) {
+		eth_hw_addr_random(ndev);
+		dev_warn(dev, "using random MAC address %pM\n", ndev->dev_addr);
+	}
+
+	return 0;
+}
+
+static void umac_ncsi_handler(struct ncsi_dev *ncsidev)
+{
+	if (unlikely(ncsidev->state != ncsi_dev_state_functional))
+		return;
+
+	netdev_info(ncsidev->dev, "NCSI interface %s\n",
+		    ncsidev->link_up ? "up" : "down");
+}
+
+static void umac_cancel_tx_timeout(void *data)
+{
+	struct umac_priv *umac = data;
+
+	cancel_work_sync(&umac->tx_timeout_task);
+}
+
+static void umac_cleanup_phys(void *data)
+{
+	struct umac_priv *umac = data;
+
+	if (umac->phylink) {
+		phylink_destroy(umac->phylink);
+		umac->phylink = NULL;
+	}
+
+	if (umac->pcs_phy) {
+		put_device(&umac->pcs_phy->dev);
+		umac->pcs_phy = NULL;
+	}
+}
+
+static void umac_unregister_ncsi(void *data)
+{
+	struct umac_priv *umac = data;
+
+	rtnl_lock();
+	dev_close(umac->ndev);
+	netif_device_detach(umac->ndev);
+	rtnl_unlock();
+	ncsi_unregister_dev(umac->ncsidev);
+}
+
+static int umac_setup_phy(struct net_device *ndev)
+{
+	static const struct phylink_link_state state = {
+		.speed = SPEED_100,
+		.duplex = DUPLEX_FULL,
+	};
+	struct umac_priv *umac = netdev_priv(ndev);
+	struct device_node *pcs_np;
+	struct device_node *np;
+	int err;
+
+	np = umac->pdev->dev.of_node;
+
+	if (umac->use_ncsi) {
+		umac->phy_mode = PHY_INTERFACE_MODE_RMII;
+		__set_bit(PHY_INTERFACE_MODE_RMII,
+			  umac->phylink_config.supported_interfaces);
+	} else {
+		err = of_get_phy_mode(np, &umac->phy_mode);
+		if (err)
+			return err;
+
+		pcs_np = of_parse_phandle(np, "pcs-handle", 0);
+		if (!pcs_np)
+			return -EINVAL;
+
+		umac->pcs_phy = of_mdio_find_device(pcs_np);
+		of_node_put(pcs_np);
+		if (!umac->pcs_phy)
+			return -EPROBE_DEFER;
+
+		if (umac->pcs_phy->bus != umac->mii_bus &&
+		    !device_link_add(&umac->pdev->dev,
+				     umac->pcs_phy->bus->parent,
+				     DL_FLAG_AUTOREMOVE_CONSUMER)) {
+			put_device(&umac->pcs_phy->dev);
+			umac->pcs_phy = NULL;
+			return -EINVAL;
+		}
+
+		umac->pcs.ops = &umac_pcs_ops;
+		__set_bit(PHY_INTERFACE_MODE_SGMII,
+			  umac->pcs.supported_interfaces);
+		__set_bit(PHY_INTERFACE_MODE_SGMII,
+			  umac->phylink_config.supported_interfaces);
+	}
+
+	umac->phylink_config.dev = &ndev->dev;
+	umac->phylink_config.type = PHYLINK_NETDEV;
+	umac->phylink_config.mac_capabilities = MAC_10 | MAC_100 | MAC_1000FD;
+
+	umac->phylink = phylink_create(&umac->phylink_config,
+				       of_fwnode_handle(np), umac->phy_mode,
+				       &umac_phylink_ops);
+
+	if (IS_ERR(umac->phylink)) {
+		err = PTR_ERR(umac->phylink);
+		umac->phylink = NULL;
+		umac_cleanup_phys(umac);
+		return err;
+	}
+
+	if (umac->use_ncsi) {
+		err = phylink_set_fixed_link(umac->phylink, &state);
+		if (err) {
+			umac_cleanup_phys(umac);
+			return err;
+		}
+	}
+
+	return 0;
+}
+
+static int umac_probe(struct platform_device *pdev)
+{
+	struct device_node *mdio_np;
+	struct net_device *ndev;
+	struct umac_priv *umac;
+	int ret;
+
+	ndev = devm_alloc_etherdev(&pdev->dev, sizeof(*umac));
+	if (!ndev)
+		return -ENOMEM;
+
+	SET_NETDEV_DEV(ndev, &pdev->dev);
+
+	umac = netdev_priv(ndev);
+	umac->pdev = pdev;
+	umac->ndev = ndev;
+	spin_lock_init(&umac->lock);
+	mutex_init(&umac->cfg_lock);
+	mutex_init(&umac->reset_lock);
+
+	umac->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(umac->base))
+		return PTR_ERR(umac->base);
+
+	ndev->irq = platform_get_irq(pdev, 0);
+	if (ndev->irq < 0)
+		return ndev->irq;
+
+	platform_set_drvdata(pdev, ndev);
+
+	ndev->netdev_ops = &umac_netdev_ops;
+	ndev->ethtool_ops = &umac_ethtool_ops;
+	ndev->pcpu_stat_type = NETDEV_PCPU_STAT_TSTATS;
+	ndev->max_mtu = UMAC_MAX_PAYLOAD_SIZE;
+	ndev->features |= NETIF_F_VLAN_CHALLENGED;
+
+	umac->rst =
+		devm_reset_control_get_exclusive_deasserted(&pdev->dev, NULL);
+	if (IS_ERR(umac->rst))
+		return dev_err_probe(&pdev->dev, PTR_ERR(umac->rst),
+				     "failed to get reset\n");
+
+	ret = umac_init_mac_address(ndev);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret,
+				     "failed to set MAC address\n");
+	umac_channel_disable(umac);
+
+	umac->use_ncsi = of_property_read_bool(pdev->dev.of_node, "use-ncsi");
+
+	ret = umac_alloc_rings(ndev);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret,
+				     "failed to allocate rings\n");
+
+	umac->mii_bus = devm_mdiobus_alloc(&pdev->dev);
+	if (!umac->mii_bus)
+		return -ENOMEM;
+
+	umac->mii_bus->name = "gxp-umac-mdio";
+	snprintf(umac->mii_bus->id, MII_BUS_ID_SIZE, "%s",
+		 dev_name(&pdev->dev));
+	umac->mii_bus->parent = &pdev->dev;
+	umac->mii_bus->priv = umac;
+	umac->mii_bus->read = umac_mdio_read;
+	umac->mii_bus->write = umac_mdio_write;
+
+	mdio_np = of_get_child_by_name(pdev->dev.of_node, "mdio");
+	ret = devm_of_mdiobus_register(&pdev->dev, umac->mii_bus, mdio_np);
+	of_node_put(mdio_np);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret,
+				     "failed to register MDIO bus\n");
+
+	ret = umac_setup_phy(ndev);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "failed to setup PHY\n");
+
+	ret = devm_add_action_or_reset(&pdev->dev, umac_cleanup_phys, umac);
+	if (ret)
+		return ret;
+
+	netif_napi_add(ndev, &umac->napi, umac_poll);
+
+	INIT_WORK(&umac->tx_timeout_task, umac_tx_timeout_task);
+	ret = devm_add_action_or_reset(&pdev->dev, umac_cancel_tx_timeout,
+				       umac);
+	if (ret)
+		return ret;
+
+	if (umac->use_ncsi) {
+		dev_info(&pdev->dev, "Using NCSI interface\n");
+		umac->ncsidev = ncsi_register_dev(ndev, umac_ncsi_handler);
+		if (!umac->ncsidev)
+			return -ENODEV;
+	}
+
+	ret = devm_register_netdev(&pdev->dev, ndev);
+	if (ret) {
+		if (umac->use_ncsi)
+			ncsi_unregister_dev(umac->ncsidev);
+		return ret;
+	}
+
+	if (umac->use_ncsi)
+		return devm_add_action_or_reset(&pdev->dev,
+						umac_unregister_ncsi, umac);
+
+	return 0;
+}
+
+static const struct of_device_id umac_of_matches[] = {
+	{ .compatible = "hpe,gxp-umac" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, umac_of_matches);
+
+static struct platform_driver umac_driver = {
+	.driver	= {
+		.name    = DRV_NAME,
+		.of_match_table = umac_of_matches,
+	},
+	.probe   = umac_probe,
+};
+
+module_platform_driver(umac_driver);
+
+MODULE_AUTHOR("Michal Gorlas <michal.gorlas@9elements.com>");
+MODULE_DESCRIPTION("HPE GXP UMAC driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/net/ethernet/hpe/gxp_umac.h b/drivers/net/ethernet/hpe/gxp_umac.h
new file mode 100644
index 000000000000..284dcf177a35
--- /dev/null
+++ b/drivers/net/ethernet/hpe/gxp_umac.h
@@ -0,0 +1,117 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * HPE GXP UMAC ethernet driver
+ *
+ * Copyright (C) 2019 Hewlett Packard Enterprise Development LP.
+ * Copyright (C) 2026 9elements GmbH
+ */
+
+#ifndef _GXP_UMAC_H_
+#define _GXP_UMAC_H_
+
+#include <linux/bits.h>
+#include <linux/types.h>
+
+#define UMAC_CONFIG_STATUS 0x00
+#define UMAC_CFG_PROMISC BIT(15)
+#define UMAC_CFG_TXEN BIT(12)
+#define UMAC_CFG_RXEN BIT(11)
+#define UMAC_CFG_GTX_CLK_EN BIT(10)
+#define UMAC_CFG_TX_CLK_EN BIT(9)
+#define UMAC_CFG_GIGABIT_MODE BIT(2)
+#define UMAC_CFG_FULL_DUPLEX BIT(0)
+
+#define UMAC_RING_PTR 0x04
+#define UMAC_TX_RING_PTR_MASK GENMASK(30, 16)
+#define UMAC_RX_RING_PTR_MASK GENMASK(14, 0)
+
+#define UMAC_RING_PROMPT 0x08
+#define UMAC_CLEAR_STATUS 0x0C
+#define UMAC_CKSUM_CONFIG 0x10
+
+#define UMAC_RING_SIZE 0x14
+#define UMAC_TX_RING_SIZE_MASK GENMASK(31, 24)
+#define UMAC_RX_RING_SIZE_MASK GENMASK(23, 16)
+#define UMAC_RING_SIZE_VAL(n) ((n) / 4 - 1)
+
+#define UMAC_MAC_ADDR_HI 0x18
+#define UMAC_MAC_ADDR_MID 0x1C
+#define UMAC_MAC_ADDR_LO 0x20
+#define UMAC_MC_ADDR_FILT_HI 0x24
+#define UMAC_MC_ADDR_FILT_LO 0x28
+
+#define UMAC_CONFIG_STATUS2 0x2C
+#define UMAC_STS2_TX_IDLE BIT(16)
+#define UMAC_STS2_RX_IDLE BIT(15)
+#define UMAC_STS2_IDLE_MASK (UMAC_STS2_TX_IDLE | UMAC_STS2_RX_IDLE)
+
+#define UMAC_INTERRUPT 0x30
+#define UMAC_RX_INTEN BIT(3)
+#define UMAC_RX_INT BIT(2)
+#define UMAC_TX_INTEN BIT(1)
+#define UMAC_TX_INT BIT(0)
+
+#define UMAC_RX_RING_ADDR 0x4C
+#define UMAC_TX_RING_ADDR 0x50
+
+#define UMAC_DMA_CONFIG 0x54
+#define UMAC_DMA_CFG_BURST_SIZE 0x22
+
+#define UMAC_MDIO_MII 0x80
+#define UMAC_MDIO_PHY_ADDR GENMASK(20, 16)
+#define UMAC_MDIO_MOWNER BIT(9)
+#define UMAC_MDIO_MRNW BIT(8)
+#define UMAC_MDIO_REG_ADDR GENMASK(4, 0)
+#define UMAC_MDIO_DATA 0x84
+#define UMAC_MDIO_DATA_MASK GENMASK(15, 0)
+
+#define UMAC_MAX_TX_DESC_ENTRIES 256
+#define UMAC_MAX_RX_DESC_ENTRIES 256
+#define UMAC_MAX_RX_FRAME_SIZE 1536
+#define UMAC_RX_BUF_SIZE 2048
+
+#define UMAC_MAX_PAYLOAD_SIZE 1500
+#define UMAC_MAX_FRAME_SIZE 1514
+
+#define UMAC_TIMEOUT_US 10000
+#define UMAC_SLEEP_US 100
+
+#define UMAC_RING_ENTRY_HW_OWN BIT(15)
+#define UMAC_RING_RX_FRAME_ERR BIT(14)
+#define UMAC_RING_RX_CRC_ERR BIT(13)
+#define UMAC_RING_RX_LEN_ERR BIT(12)
+#define UMAC_RING_RX_OVERRUN BIT(11)
+#define UMAC_RING_RX_MII_ERR BIT(7)
+#define UMAC_RING_RX_CAR_EXT_ERR BIT(6)
+#define UMAC_RING_RX_BAD_PAUSE_ERR BIT(5)
+#define UMAC_RING_RX_ERR_MASK                                                 \
+	(UMAC_RING_RX_CRC_ERR | UMAC_RING_RX_LEN_ERR | UMAC_RING_RX_OVERRUN | \
+	 UMAC_RING_RX_MII_ERR | UMAC_RING_RX_CAR_EXT_ERR |                    \
+	 UMAC_RING_RX_BAD_PAUSE_ERR)
+
+struct umac_rx_desc_entry {
+	__le32 dmaaddress;
+	__le16 status;
+	__le16 count;
+	__le16 checksum;
+	__le16 control;
+	__le32 reserved;
+} __aligned(16);
+
+struct umac_rx_descs {
+	struct umac_rx_desc_entry entrylist[UMAC_MAX_RX_DESC_ENTRIES];
+};
+
+struct umac_tx_desc_entry {
+	__le32 dmaaddress;
+	__le16 status;
+	__le16 count;
+	__le32 cksumoffset;
+	__le32 reserved;
+} __aligned(16);
+
+struct umac_tx_descs {
+	struct umac_tx_desc_entry entrylist[UMAC_MAX_TX_DESC_ENTRIES];
+};
+
+#endif

-- 
2.56.1

