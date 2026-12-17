Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477655;
	b=rwXHzjJuLMOg/euWbx54tXaGZvbQ24G7dkLNO1e8tt/Mvv9uucNvEYPyMN3VJXrqIT8n
	 cKnmFPZo8Q0jteku5GGb8bvuZmJV3whjyqy2rvAOknuq9FjMfDRZTAqJV6aNUvz9JyYGX
	 se7x+tbhV+9SQZ2MiOE7CyhZxqdJtpfxSdCDNzPINfcu+lGPoFdZ6S3C70ygDVHJI5vh9
	 6qCOud+jqmtq1GCaRHkRVFVdKC+f4eBuifmv/qXT+6BfX1S5JFZVgqFaGsHbVw7R+yHQr
	 UV1/XMx/Pu+UIllg8E+js89iXcjL4SVuzs0ItT3aYx7TMs3zL/75Rj7IhomJ05AyBvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477655;
	h=DMARC-Filter:DKIM-Signature:From:Date:Mime-Version:Received:
	 Content-Type:To:Subject:Message-Id:X-Original-From:References:
	 X-Lms-Return-Path:Content-Transfer-Encoding:Cc:In-Reply-To;
	bh=x7rEqjoAaXfwkW4zai+tuHR1jUyMZT6+fmWGQUNIBL0=;
	b=Q0Vyzv/+haxJ34bq0fTUPLXu4iDGm6PMjKHsD7iEOGYGKDGGHqcKQR4HE4qeAwLdyL8r
	 DjBSsbZ/1PyunLawfxROgBD01Rvbx6IVf/sZJgube2XRX95CMvBhMoxumUwmXUiRoVl+m
	 CnWE7cQe/7p7kWUfgT7G/RRXRGemZC0OhzyCIh8bbf++c0nZWU3laMNXzhTrOCxryQ8Um
	 8pa0/I8keRRUCc3ALc9DDA22DAEMNQsnOvTiQhmfVhyDMSZ14vzMbG/s0z7rdghpRWkrV
	 gCWKjUSOPuLd6byotfk470SRNEpaqnp+P3qt7Na+VmnNxKUNZ/AygdlNBl47iZXjJBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bedmex.com;
	spf=none smtp.mailfrom=bedmex.com;
	dkim=pass header.d=bedmex-com.20200927.dkim.feishu.cn header.i=@bedmex-com.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=oJLFTrh9;
	arc=none smtp.remote-ip=209.127.231.51
Received: from va-2-51.ptr.blmpb.com (va-2-51.ptr.blmpb.com [209.127.231.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1E1606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B1E1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bedmex.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bedmex.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bedmex-com.20200927.dkim.feishu.cn header.i=@bedmex-com.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=oJLFTrh9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=bedmex-com.20200927.dkim.feishu.cn; t=1797477644;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=x7rEqjoAaXfwkW4zai+tuHR1jUyMZT6+fmWGQUNIBL0=;
 b=oJLFTrh9fSBUxXpwxInQ/NOKzbprcfBMhWWzkcRSyKqNLA9fCcUsgNCZmi6yF0EWIos1sO
 oJglBXbDuy4VB1GSEYNYOcIzh5fNT79hdUEA963oYfKmHCMnpE+WdROJaid5yBR6GkTl1+
 8NpphFX7Jld/LEu+LYRYhu2ELIe6hXyr767meZV1B/K1ftleAQE+gNK1ngjhbcVRPS0AP3
 f/MwDa6xfFrDFDYD8sx8NMmXt6UVaqzKVLKWFi9E6hWG42fQmvUIvd6p1o100b+Ts0INLb
 go+tR97OXn0E9amFCoZ63ptouNksyz55dxmuU92A2Vi38H0z2+HwYusFifL+mg==
From: "Yanli Yang" <yanli.yang@bedmex.com>
Date: Thu, 17 Dec 2026 11:19:35 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Received: from [127.0.1.1] ([36.141.79.164]) by smtp.feishu.cn with ESMTPS; Thu, 17 Dec 2026 11:20:41 +0800
Content-Type: text/plain; charset=UTF-8
To: <linux-wireless@vger.kernel.org>
Subject: [PATCH wireless-next v6 3/3] wifi: aic: Add the AIC8800D80 and D80N FullMAC driver
Message-Id: <fb5b4d91ba3d889743631c34e1a3bb9a75c2bc51.1797474519.git.yanli.yang@bedmex.com>
X-Original-From: Yanli Yang <yanli.yang@bedmex.com>
References: <cover.1797474519.git.yanli.yang@bedmex.com>
X-Lms-Return-Path: <lba+26b23550a+138024+vger.kernel.org+yanli.yang@bedmex.com>
Content-Transfer-Encoding: 7bit
Cc: <johannes@sipsolutions.net>, <robh@kernel.org>, <krzk+dt@kernel.org>, 
	<conor+dt@kernel.org>, <devicetree@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, <zhirunliu@aicsemi.com>, 
	<dijiaxu@aicsemi.com>, <chunqiuliu@aicsemi.com>, <zilinwang@aicsemi.com>, 
	<cindywang@aicsemi.com>, <liheng.wei@bedmex.com>, 
	<yanli.yang@bedmex.com>
In-Reply-To: <cover.1797474519.git.yanli.yang@bedmex.com>

From: Zhirun Liu <zhirunliu@aicsemi.com>

Add the cfg80211 station interface and TX/RX paths for AIC8800D80 U02
and AIC8800D80N SDIO Wi-Fi devices. Expose scanning, connection management,
key configuration and station statistics through cfg80211/nl80211.

Implement transmit queues, receive reordering and packet delivery.
Determine 5 GHz availability from the firmware and propagate cfg80211
channel restrictions and transmit-power limits to the firmware.

Build one aic8800_fdrv module. Restrict the exposed interface types to
station mode and include the AIC vendor and driver Kconfig/Makefiles,
parent wireless build integration and MAINTAINERS entry in this patch.
This makes the driver selectable only when its sources are complete.

Signed-off-by: Chunqiu Liu <chunqiuliu@aicsemi.com>
Signed-off-by: Zhirun Liu <zhirunliu@aicsemi.com>
Signed-off-by: Yanli Yang <yanli.yang@bedmex.com>
---
 MAINTAINERS                                   |   11 +
 drivers/net/wireless/Kconfig                  |    1 +
 drivers/net/wireless/Makefile                 |    1 +
 drivers/net/wireless/aic/Kconfig              |   16 +
 drivers/net/wireless/aic/Makefile             |    3 +
 drivers/net/wireless/aic/aic8800_fdrv/Kconfig |   28 +
 .../net/wireless/aic/aic8800_fdrv/Makefile    |   30 +
 .../wireless/aic/aic8800_fdrv/aicwf_main.c    | 2471 +++++++++++++++++
 .../aic/aic8800_fdrv/aicwf_mod_params.c       |  552 ++++
 .../net/wireless/aic/aic8800_fdrv/aicwf_rx.c  | 1533 ++++++++++
 .../net/wireless/aic/aic8800_fdrv/aicwf_tx.c  |  864 ++++++
 .../net/wireless/aic/aic8800_fdrv/aicwf_txq.c |  797 ++++++
 12 files changed, 6307 insertions(+)
 create mode 100644 drivers/net/wireless/aic/Kconfig
 create mode 100644 drivers/net/wireless/aic/Makefile
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/Kconfig
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/Makefile
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_main.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_mod_params.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_rx.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_tx.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_txq.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..d6f7b5146745 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -757,6 +757,17 @@ L:	linux-scsi@vger.kernel.org
 S:	Maintained
 F:	drivers/scsi/aic7xxx/
 
+AIC8800 WIRELESS DRIVER
+M:	Zhirun Liu <zhirunliu@aicsemi.com>
+M:	Dijia Xu <dijiaxu@aicsemi.com>
+M:	Chunqiu Liu <chunqiuliu@aicsemi.com>
+R:	Liheng Wei <liheng.wei@bedmex.com>
+R:	Yanli Yang <yanli.yang@bedmex.com>
+L:	linux-wireless@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/wireless/aicsemi,aic8800d80-fmac.yaml
+F:	drivers/net/wireless/aic/
+
 AIMSLAB FM RADIO RECEIVER DRIVER
 M:	Hans Verkuil <hverkuil@kernel.org>
 L:	linux-media@vger.kernel.org
diff --git a/drivers/net/wireless/Kconfig b/drivers/net/wireless/Kconfig
index 978976ce8e85..27f90132fb53 100644
--- a/drivers/net/wireless/Kconfig
+++ b/drivers/net/wireless/Kconfig
@@ -19,6 +19,7 @@ menuconfig WLAN
 if WLAN
 
 source "drivers/net/wireless/admtek/Kconfig"
+source "drivers/net/wireless/aic/Kconfig"
 source "drivers/net/wireless/ath/Kconfig"
 source "drivers/net/wireless/atmel/Kconfig"
 source "drivers/net/wireless/broadcom/Kconfig"
diff --git a/drivers/net/wireless/Makefile b/drivers/net/wireless/Makefile
index 26f471a92719..58d9bd6be1f8 100644
--- a/drivers/net/wireless/Makefile
+++ b/drivers/net/wireless/Makefile
@@ -4,6 +4,7 @@
 #
 
 obj-$(CONFIG_WLAN_VENDOR_ADMTEK) += admtek/
+obj-$(CONFIG_WLAN_VENDOR_AIC) += aic/
 obj-$(CONFIG_WLAN_VENDOR_ATH) += ath/
 obj-$(CONFIG_WLAN_VENDOR_ATMEL) += atmel/
 obj-$(CONFIG_WLAN_VENDOR_BROADCOM) += broadcom/
diff --git a/drivers/net/wireless/aic/Kconfig b/drivers/net/wireless/aic/Kconfig
new file mode 100644
index 000000000000..338ab1cb97ff
--- /dev/null
+++ b/drivers/net/wireless/aic/Kconfig
@@ -0,0 +1,16 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config WLAN_VENDOR_AIC
+	bool "AIC devices"
+	default y
+	help
+	  Say Y to expose the AIC8800D80 U02 / AIC8800D80N SDIO Wi-Fi driver.
+	  The first upstreaming target is a narrow D80/D80N SDIO station
+	  configuration; legacy transport, Bluetooth, Android, test and
+	  manufacturing build switches are intentionally not exposed.
+
+if WLAN_VENDOR_AIC
+
+source "drivers/net/wireless/aic/aic8800_fdrv/Kconfig"
+
+endif # WLAN_VENDOR_AIC
diff --git a/drivers/net/wireless/aic/Makefile b/drivers/net/wireless/aic/Makefile
new file mode 100644
index 000000000000..3e4620989aaf
--- /dev/null
+++ b/drivers/net/wireless/aic/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0
+
+obj-$(CONFIG_AIC8800_WLAN_SUPPORT) += aic8800_fdrv/
diff --git a/drivers/net/wireless/aic/aic8800_fdrv/Kconfig b/drivers/net/wireless/aic/aic8800_fdrv/Kconfig
new file mode 100644
index 000000000000..603cc89fe58b
--- /dev/null
+++ b/drivers/net/wireless/aic/aic8800_fdrv/Kconfig
@@ -0,0 +1,28 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+menuconfig AIC8800_WLAN_SUPPORT
+	tristate "AIC8800D80 U02 / AIC8800D80N SDIO station support"
+	depends on MMC
+	depends on CFG80211
+	select CRYPTO_LIB_MD5
+	help
+	  Enable the AIC8800D80 U02 and AIC8800D80N (D80N, D80LN, D40N,
+	  D40LN) FullMAC Wi-Fi driver for the first upstreaming baseline.
+	  This build is restricted to the SDIO station path and uses
+	  cfg80211/nl80211 for normal Wi-Fi operation. The driver also
+	  downloads and starts the chip firmware.
+
+	  Firmware files are loaded from the aic/aic8800d80/ and
+	  aic/aic8800d80n/ subdirectories of the kernel firmware search
+	  path for AIC8800D80 and AIC8800D80N, respectively.
+
+	  If unsure, say N.
+
+if AIC8800_WLAN_SUPPORT
+
+config AIC8800_SDIO_SUPPORT
+	def_bool y
+	help
+	  Build the shared SDIO transport for AIC8800D80 and AIC8800D80N.
+
+endif # AIC8800_WLAN_SUPPORT
diff --git a/drivers/net/wireless/aic/aic8800_fdrv/Makefile b/drivers/net/wireless/aic/aic8800_fdrv/Makefile
new file mode 100644
index 000000000000..4012d9eb6416
--- /dev/null
+++ b/drivers/net/wireless/aic/aic8800_fdrv/Makefile
@@ -0,0 +1,30 @@
+# SPDX-License-Identifier: GPL-2.0
+
+
+obj-$(CONFIG_AIC8800_WLAN_SUPPORT) += aic8800_fdrv.o
+
+aic8800_fdrv-y := \
+	aicwf_msg_tx.o \
+	aicwf_msg_rx.o \
+	aicwf_utils.o \
+	aicwf_cmds.o \
+	aicwf_strs.o \
+	aicwf_rx.o \
+	aicwf_tx.o \
+	aicwf_txq.o \
+	aicwf_main.o \
+	aicwf_mod_params.o \
+	aicwf_platform.o \
+	aicwf_chip_8800d80.o \
+	aicwf_chip_8800d80n.o \
+	aicwf_chip_ops.o \
+	aicwf_compat_8800d80.o \
+	aicwf_compat_8800d80n.o
+
+aic8800_fdrv-$(CONFIG_AIC8800_SDIO_SUPPORT) += \
+	sdio_host.o \
+	aicwf_txrxif.o \
+	aicwf_sdio.o
+
+ccflags-y += -I$(srctree)
+ccflags-y += -I$(src)
diff --git a/drivers/net/wireless/aic/aic8800_fdrv/aicwf_main.c b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_main.c
new file mode 100644
index 000000000000..dd1d061c5ec6
--- /dev/null
+++ b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_main.c
@@ -0,0 +1,2471 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ *
+ * Copyright (C) 2020 AIC semiconductor.
+ *
+ * Entry point of the driver
+ *
+ */
+
+#include "hal_desc.h"
+#include "aicwf_defs.h"
+#include "aicwf_msg_tx.h"
+#include <linux/ctype.h>
+#include <linux/etherdevice.h>
+#include <linux/if_arp.h>
+#include <linux/inetdevice.h>
+#include <linux/module.h>
+#include <linux/netdevice.h>
+#include <linux/pm.h>
+#include <linux/vmalloc.h>
+#include <generated/utsrelease.h>
+#include <net/cfg80211.h>
+#include <net/ip.h>
+#include <net/netlink.h>
+#include "aicwf_txrxif.h"
+#include "aicwf_config.h"
+#include "aicwf_main.h"
+#include "aicwf_sdio.h"
+#include "aicwf_compat_8800d80.h"
+#include "aicwf_chip_ops.h"
+
+#define RW_DRV_DESCRIPTION "RivieraWaves 11nac driver for Linux cfg80211"
+#define RW_DRV_COPYRIGHT   "Copyright(c) 2015-2017 RivieraWaves"
+#define RW_DRV_AUTHOR      "RivieraWaves S.A.S"
+
+#define AICWF_HT_CAPABILITIES								\
+	{										\
+		.ht_supported = true,							\
+		.cap = 0,								\
+		.ampdu_factor = IEEE80211_HT_MAX_AMPDU_64K,				\
+		.ampdu_density = IEEE80211_HT_MPDU_DENSITY_16,				\
+		.mcs =									\
+		{									\
+			.rx_mask =							\
+				{							\
+					0xff,						\
+					0,						\
+					0,						\
+					0,						\
+					0,						\
+					0,						\
+					0,						\
+					0,						\
+					0,						\
+					0,						\
+				},							\
+			.rx_highest = cpu_to_le16(65),					\
+			.tx_params = IEEE80211_HT_MCS_TX_DEFINED,			\
+		},									\
+	}
+
+#define AICWF_VHT_CAPABILITIES									\
+	{											\
+		.vht_supported = false,								\
+		.cap = (7 << IEEE80211_VHT_CAP_MAX_A_MPDU_LENGTH_EXPONENT_SHIFT),		\
+		.vht_mcs = {									\
+			.rx_mcs_map = cpu_to_le16(IEEE80211_VHT_MCS_SUPPORT_0_9 << 0 |		\
+						  IEEE80211_VHT_MCS_NOT_SUPPORTED << 2 |	\
+						  IEEE80211_VHT_MCS_NOT_SUPPORTED << 4 |	\
+						  IEEE80211_VHT_MCS_NOT_SUPPORTED << 6 |	\
+						  IEEE80211_VHT_MCS_NOT_SUPPORTED << 8 |	\
+						  IEEE80211_VHT_MCS_NOT_SUPPORTED << 10 |	\
+						  IEEE80211_VHT_MCS_NOT_SUPPORTED << 12 |	\
+						  IEEE80211_VHT_MCS_NOT_SUPPORTED << 14),	\
+			.tx_mcs_map = cpu_to_le16(IEEE80211_VHT_MCS_SUPPORT_0_9 << 0 |		\
+						  IEEE80211_VHT_MCS_NOT_SUPPORTED << 2 |	\
+						  IEEE80211_VHT_MCS_NOT_SUPPORTED << 4 |	\
+						  IEEE80211_VHT_MCS_NOT_SUPPORTED << 6 |	\
+						  IEEE80211_VHT_MCS_NOT_SUPPORTED << 8 |	\
+						  IEEE80211_VHT_MCS_NOT_SUPPORTED << 10 |	\
+						  IEEE80211_VHT_MCS_NOT_SUPPORTED << 12 |	\
+						  IEEE80211_VHT_MCS_NOT_SUPPORTED << 14),	\
+		}										\
+	}
+
+#define AICWF_HE_CAPABILITIES									\
+	{											\
+		.has_he = false,								\
+		.he_cap_elem = {								\
+				.mac_cap_info[0] = 0,						\
+				.mac_cap_info[1] = 0,						\
+				.mac_cap_info[2] = 0,						\
+				.mac_cap_info[3] = 0,						\
+				.mac_cap_info[4] = 0,						\
+				.mac_cap_info[5] = 0,						\
+				.phy_cap_info[0] = 0,						\
+				.phy_cap_info[1] = 0,						\
+				.phy_cap_info[2] = 0,						\
+				.phy_cap_info[3] = 0,						\
+				.phy_cap_info[4] = 0,						\
+				.phy_cap_info[5] = 0,						\
+				.phy_cap_info[6] = 0,						\
+				.phy_cap_info[7] = 0,						\
+				.phy_cap_info[8] = 0,						\
+				.phy_cap_info[9] = 0,						\
+				.phy_cap_info[10] = 0,						\
+			},									\
+		.he_mcs_nss_supp = {								\
+				.rx_mcs_80 = cpu_to_le16(0xfffa),				\
+				.tx_mcs_80 = cpu_to_le16(0xfffa),				\
+				.rx_mcs_160 = cpu_to_le16(0xffff),				\
+				.tx_mcs_160 = cpu_to_le16(0xffff),				\
+				.rx_mcs_80p80 = cpu_to_le16(0xffff),				\
+				.tx_mcs_80p80 = cpu_to_le16(0xffff),				\
+			},									\
+		.ppe_thres = {0x08, 0x1c, 0x07},						\
+	}
+
+#define RATE(_bitrate, _hw_rate, _flags)							\
+	{											\
+		.bitrate = (_bitrate),								\
+		.flags = (_flags),								\
+		.hw_value = (_hw_rate),								\
+	}
+
+#define CHAN(_freq)										\
+	{											\
+		.center_freq = (_freq), .max_power = 30, /* FIXME */				\
+	}
+
+static struct ieee80211_rate aicwf_ratetable[] = {
+	RATE(10, 0x00, 0),
+	RATE(20, 0x01, IEEE80211_RATE_SHORT_PREAMBLE),
+	RATE(55, 0x02, IEEE80211_RATE_SHORT_PREAMBLE),
+	RATE(110, 0x03, IEEE80211_RATE_SHORT_PREAMBLE),
+	RATE(60, 0x04, 0),
+	RATE(90, 0x05, 0),
+	RATE(120, 0x06, 0),
+	RATE(180, 0x07, 0),
+	RATE(240, 0x08, 0),
+	RATE(360, 0x09, 0),
+	RATE(480, 0x0A, 0),
+	RATE(540, 0x0B, 0),
+};
+
+/* The channels indexes here are not used anymore */
+static struct ieee80211_channel aicwf_2ghz_channels[] = {
+	CHAN(2412),
+	CHAN(2417),
+	CHAN(2422),
+	CHAN(2427),
+	CHAN(2432),
+	CHAN(2437),
+	CHAN(2442),
+	CHAN(2447),
+	CHAN(2452),
+	CHAN(2457),
+	CHAN(2462),
+	CHAN(2467),
+	CHAN(2472),
+	CHAN(2484),
+};
+
+static struct ieee80211_channel aicwf_5ghz_channels[] = {
+	CHAN(5180), /* 36 -   20MHz */
+	CHAN(5200), /* 40 -   20MHz */
+	CHAN(5220), /* 44 -   20MHz */
+	CHAN(5240), /* 48 -   20MHz */
+	CHAN(5260), /* 52 -   20MHz */
+	CHAN(5280), /* 56 -   20MHz */
+	CHAN(5300), /* 60 -   20MHz */
+	CHAN(5320), /* 64 -   20MHz */
+	CHAN(5500), /* 100 -  20MHz */
+	CHAN(5520), /* 104 -  20MHz */
+	CHAN(5540), /* 108 -  20MHz */
+	CHAN(5560), /* 112 -  20MHz */
+	CHAN(5580), /* 116 -  20MHz */
+	CHAN(5600), /* 120 -  20MHz */
+	CHAN(5620), /* 124 -  20MHz */
+	CHAN(5640), /* 128 -  20MHz */
+	CHAN(5660), /* 132 -  20MHz */
+	CHAN(5680), /* 136 -  20MHz */
+	CHAN(5700), /* 140 -  20MHz */
+	CHAN(5720), /* 144 -  20MHz */
+	CHAN(5745), /* 149 -  20MHz */
+	CHAN(5765), /* 153 -  20MHz */
+	CHAN(5785), /* 157 -  20MHz */
+	CHAN(5805), /* 161 -  20MHz */
+	CHAN(5825), /* 165 -  20MHz */
+};
+
+static const struct ieee80211_sband_iftype_data aicwf_he_capa[1] = {
+	{
+		.types_mask = BIT(NL80211_IFTYPE_STATION),
+		.he_cap = AICWF_HE_CAPABILITIES,
+	},
+};
+
+static const struct ieee80211_supported_band aicwf_band_2ghz = {
+	.channels = aicwf_2ghz_channels,
+	.n_channels = ARRAY_SIZE(aicwf_2ghz_channels),
+	.bitrates = aicwf_ratetable,
+	.n_bitrates = ARRAY_SIZE(aicwf_ratetable),
+	.ht_cap = AICWF_HT_CAPABILITIES,
+	.vht_cap = AICWF_VHT_CAPABILITIES,
+};
+
+static const struct ieee80211_supported_band aicwf_band_5ghz = {
+	.channels = aicwf_5ghz_channels,
+	.n_channels = ARRAY_SIZE(aicwf_5ghz_channels),
+	.bitrates = &aicwf_ratetable[4],
+	.n_bitrates = ARRAY_SIZE(aicwf_ratetable) - 4,
+	.ht_cap = AICWF_HT_CAPABILITIES,
+	.vht_cap = AICWF_VHT_CAPABILITIES,
+};
+
+/* There isn't a lot of sense in it, but you can transmit anything you like */
+static const struct ieee80211_txrx_stypes
+	aicwf_default_mgmt_stypes[NUM_NL80211_IFTYPES] = {
+		[NL80211_IFTYPE_STATION] = {
+			.tx = 0xffff,
+			.rx = (BIT(IEEE80211_STYPE_ACTION >> 4) |
+			       BIT(IEEE80211_STYPE_PROBE_REQ >> 4) |
+			       BIT(IEEE80211_STYPE_AUTH >> 4)),
+		},
+};
+
+static const u32 aicwf_cipher_suites[] = {
+	WLAN_CIPHER_SUITE_WEP40,
+	WLAN_CIPHER_SUITE_WEP104,
+	WLAN_CIPHER_SUITE_TKIP,
+	WLAN_CIPHER_SUITE_CCMP,
+	WLAN_CIPHER_SUITE_AES_CMAC,
+	WLAN_CIPHER_SUITE_SMS4,
+};
+
+static const int aicwf_ac2hwq[1][NL80211_NUM_ACS] = {
+	{[NL80211_TXQ_Q_VO] = AICWF_HWQ_VO,
+	 [NL80211_TXQ_Q_VI] = AICWF_HWQ_VI,
+	 [NL80211_TXQ_Q_BE] = AICWF_HWQ_BE,
+	 [NL80211_TXQ_Q_BK] = AICWF_HWQ_BK}};
+
+const int aicwf_tid2hwq[IEEE80211_NUM_TIDS] = {
+	AICWF_HWQ_BE,
+	AICWF_HWQ_BK,
+	AICWF_HWQ_BK,
+	AICWF_HWQ_BE,
+	AICWF_HWQ_VI,
+	AICWF_HWQ_VI,
+	AICWF_HWQ_VO,
+	AICWF_HWQ_VO,
+	/* TID_8 is used for management frames */
+	AICWF_HWQ_VO,
+	/* At the moment, all others TID are mapped to BE */
+	AICWF_HWQ_BE,
+	AICWF_HWQ_BE,
+	AICWF_HWQ_BE,
+	AICWF_HWQ_BE,
+	AICWF_HWQ_BE,
+	AICWF_HWQ_BE,
+	AICWF_HWQ_BE,
+};
+
+/*
+ * helper
+ */
+struct aicwf_sta *aicwf_get_sta(struct aicwf_hw *aicwf_hw, const u8 *mac_addr)
+{
+	int i;
+
+	for (i = 0; i < NX_REMOTE_STA_MAX; i++) {
+		struct aicwf_sta *sta = &aicwf_hw->sta_table[i];
+
+		if (sta->valid && memcmp(mac_addr, &sta->mac_addr, 6) == 0)
+			return sta;
+	}
+	return NULL;
+}
+
+void aicwf_enable_wapi(struct aicwf_hw *aicwf_hw)
+{
+	aicwf_hw->wiphy->n_cipher_suites++;
+	aicwf_hw->wiphy->flags |= WIPHY_FLAG_CONTROL_PORT_PROTOCOL;
+}
+
+/*
+ * Link channel ctxt to a vif and thus increments count for this context.
+ */
+void aicwf_chanctx_link(struct aicwf_vif *vif, u8 ch_idx,
+			struct cfg80211_chan_def *chandef)
+{
+	struct aicwf_chanctx *ctxt;
+
+	if (ch_idx >= NX_CHAN_CTXT_CNT) {
+		WARN(1, "Invalid channel ctxt id %d", ch_idx);
+		return;
+	}
+
+	vif->ch_index = ch_idx;
+	ctxt = &vif->aicwf_hw->chanctx_table[ch_idx];
+	ctxt->count++;
+
+	/* For now chandef is NULL for STATION interface */
+	if (chandef && !ctxt->chan_def.chan)
+		ctxt->chan_def = *chandef;
+}
+
+/*
+ * Unlink channel ctxt from a vif and thus decrements count for this context
+ */
+void aicwf_chanctx_unlink(struct aicwf_vif *vif)
+{
+	struct aicwf_chanctx *ctxt;
+
+	if (vif->ch_index == AICWF_CH_NOT_SET)
+		return;
+
+	ctxt = &vif->aicwf_hw->chanctx_table[vif->ch_index];
+
+	if (ctxt->count == 0)
+		WARN(1, "Chan ctxt ref count is already 0");
+	else
+		ctxt->count--;
+
+	if (ctxt->count == 0) {
+		/* set chan to null, so that if this ctxt is relinked to a vif that
+		 * don't have channel information, don't use wrong information
+		 */
+		ctxt->chan_def.chan = NULL;
+	}
+	vif->ch_index = AICWF_CH_NOT_SET;
+}
+
+int aicwf_chanctx_valid(struct aicwf_hw *aicwf_hw, u8 ch_idx)
+{
+	if (ch_idx >= NX_CHAN_CTXT_CNT ||
+	    !aicwf_hw->chanctx_table[ch_idx].chan_def.chan) {
+		return 0;
+	}
+
+	return 1;
+}
+
+/**
+ * aicwf_external_auth_enable - Enable external authentication on a vif
+ *
+ * @vif: VIF on which external authentication must be enabled
+ *
+ * External authentication requires to start TXQ for unknown STA in
+ * order to send auth frame pusehd by user space.
+ * Note: It is assumed that fw is on the correct channel.
+ */
+void aicwf_external_auth_enable(struct aicwf_vif *vif)
+{
+	vif->sta.external_auth = true;
+	aicwf_txq_unk_vif_init(vif);
+	aicwf_txq_start(aicwf_txq_vif_get(vif, NX_UNK_TXQ_TYPE), 0);
+}
+
+/**
+ * aicwf_external_auth_disable - Disable external authentication on a vif
+ *
+ * @vif: VIF on which external authentication must be disabled
+ */
+void aicwf_external_auth_disable(struct aicwf_vif *vif)
+{
+	if (!vif->sta.external_auth)
+		return;
+
+	vif->sta.external_auth = false;
+	aicwf_txq_unk_vif_deinit(vif);
+}
+
+static const char *const s_conn_state[] = {
+	"AICWF_DRV_STATUS_DISCONNECTED",
+	"AICWF_DRV_STATUS_DISCONNECTING",
+	"AICWF_DRV_STATUS_CONNECTING",
+	"AICWF_DRV_STATUS_CONNECTED",
+	"AICWF_DRV_STATUS_ROAMING",
+};
+
+void aicwf_set_conn_state(atomic_t *drv_conn_state, int state)
+{
+	if ((int)atomic_read(drv_conn_state) != state) {
+		pr_debug("drv_conn_state:%p %s --> %s\n",
+			 drv_conn_state,
+			 s_conn_state[(int)atomic_read(drv_conn_state)],
+			 s_conn_state[state]);
+		atomic_set(drv_conn_state, state);
+	}
+}
+
+/*
+ * netdev callbacks
+ */
+/*
+ * int (*ndo_open)(struct net_device *dev);
+ *     This function is called when network device transistions to the up
+ *     state.
+ *
+ * - Start FW if this is the first interface opened
+ * - Add interface at fw level
+ */
+static int aicwf_open(struct net_device *dev)
+{
+	struct aicwf_vif *aicwf_vif = netdev_priv(dev);
+	struct aicwf_hw *aicwf_hw = aicwf_vif->aicwf_hw;
+	struct mm_add_if_cfm add_if_cfm;
+	int error = 0;
+	u8 aicwf_rx_gain = 0x0E;
+	int waiting_counter = 10;
+
+	while (test_bit(AICWF_DEV_STARTED, &aicwf_vif->drv_flags)) {
+		msleep(100);
+		dev_dbg(&dev->dev, "waiting for aicwf_close\n");
+		waiting_counter--;
+		if (waiting_counter == 0) {
+			dev_err(aicwf_hw->dev, "error waiting for close time out\n");
+			break;
+		}
+	}
+
+	if (READ_ONCE(aicwf_hw->regdom_failed))
+		return -EIO;
+
+	/* Check if it is the first opened VIF */
+	if (aicwf_hw->vif_started == 0) {
+		error = aicwf_send_me_chan_config_req(aicwf_hw);
+		if (error)
+			return error;
+
+		/* Start the FW */
+		error = aicwf_send_start(aicwf_hw);
+		if (error)
+			return error;
+
+		error = aic_chip_set_rx_gain(aicwf_hw, aicwf_rx_gain);
+		if (error)
+			return error;
+
+		/* Device is now started */
+	}
+
+	set_bit(AICWF_DEV_STARTED, &aicwf_vif->drv_flags);
+	aicwf_set_conn_state(&aicwf_vif->drv_conn_state, AICWF_DRV_STATUS_DISCONNECTED);
+	dev_dbg(&dev->dev, "aicwf_vif->drv_flags:%d\n",
+		(int)aicwf_vif->drv_flags);
+
+	/* Forward the information to the LMAC,
+	 * p2p value not used in FMAC configuration, iftype is sufficient
+	 */
+	error = aicwf_send_add_if(aicwf_hw, aicwf_vif->wdev.address,
+				  AICWF_VIF_TYPE(aicwf_vif), false, &add_if_cfm);
+	if (error) {
+		dev_dbg(&dev->dev, "add if fail\n");
+		return error;
+	}
+
+	if (add_if_cfm.status != 0) {
+		dev_err(aicwf_hw->dev, "add_if: Status Error(%d)\n", add_if_cfm.status);
+		return -EIO;
+	}
+
+	/* Save the index retrieved from LMAC */
+	spin_lock_bh(&aicwf_hw->cb_lock);
+	aicwf_vif->vif_index = add_if_cfm.inst_nbr;
+	aicwf_vif->up = true;
+	aicwf_hw->vif_started++;
+	aicwf_hw->vif_table[add_if_cfm.inst_nbr] = aicwf_vif;
+	dev_dbg(&dev->dev, "sta create vif in aicwf_hw->vif_table[%d]\n", aicwf_vif->vif_index);
+	spin_unlock_bh(&aicwf_hw->cb_lock);
+
+	netif_start_queue(dev);
+
+	return error;
+}
+
+bool aicwf_scan_complete(struct aicwf_hw *aicwf_hw, struct wireless_dev *wdev,
+			 bool aborted)
+{
+	struct cfg80211_scan_info info = { .aborted = aborted };
+	struct cfg80211_scan_request *request;
+
+	spin_lock_bh(&aicwf_hw->scan_lock);
+	request = aicwf_hw->scan_request;
+	if (!request || (wdev && request->wdev != wdev)) {
+		spin_unlock_bh(&aicwf_hw->scan_lock);
+		return false;
+	}
+
+	aicwf_hw->scan_request = NULL;
+	WRITE_ONCE(aicwf_hw->scanning, 0);
+	/* Serialize notification with ndo_stop and release PM before a new scan. */
+	cfg80211_scan_done(request, &info);
+	aicwf_sdio_scan_activity_put(aicwf_hw);
+	spin_unlock_bh(&aicwf_hw->scan_lock);
+
+	return true;
+}
+
+static bool aicwf_scan_pending(struct aicwf_hw *aicwf_hw,
+			       struct wireless_dev *wdev)
+{
+	bool pending;
+
+	spin_lock_bh(&aicwf_hw->scan_lock);
+	pending = aicwf_hw->scan_request &&
+		  aicwf_hw->scan_request->wdev == wdev;
+	spin_unlock_bh(&aicwf_hw->scan_lock);
+
+	return pending;
+}
+
+/*
+ * int (*ndo_stop)(struct net_device *dev);
+ *     This function is called when network device transistions to the down
+ *     state.
+ *
+ * - Remove interface at fw level
+ * - Reset FW if this is the last interface opened
+ */
+static int aicwf_close(struct net_device *dev)
+{
+	struct aicwf_vif *aicwf_vif = netdev_priv(dev);
+	struct aicwf_hw *aicwf_hw = aicwf_vif->aicwf_hw;
+	int ret;
+	struct aicwf_bus *bus_if = NULL;
+	struct aic_sdio_dev *sdiodev = NULL;
+	int waiting_counter = 20;
+	int test_counter = 0;
+	bool disconnect;
+
+	test_counter = waiting_counter;
+	while (atomic_read(&aicwf_vif->drv_conn_state) == (int)AICWF_DRV_STATUS_DISCONNECTING ||
+	       atomic_read(&aicwf_vif->drv_conn_state) == (int)AICWF_DRV_STATUS_CONNECTING) {
+		dev_dbg(&dev->dev, "wifi is connecting or disconnecting, waiting 200ms for state to stable\n");
+		msleep(200);
+		test_counter--;
+		if (test_counter == 0) {
+			dev_err(aicwf_hw->dev, "connecting or disconnecting, not finish\n");
+			break;
+		}
+	}
+
+	netdev_info(dev, "close\n");
+
+	/* Abort scan request on the vif */
+	if (aicwf_scan_complete(aicwf_hw, &aicwf_vif->wdev, true)) {
+		ret = aicwf_send_scanu_cancel_req(aicwf_hw, NULL);
+		mdelay(35); /* make sure firmware take affect */
+		if (ret)
+			netdev_warn(dev, "scan cancel failed during close: %d\n", ret);
+	}
+
+	if (aicwf_hw->roc_elem && aicwf_hw->roc_elem->wdev == &aicwf_vif->wdev) {
+		dev_dbg(&dev->dev, "clear roc\n");
+		/* Initialize RoC element pointer to NULL, indicate that RoC can be
+		 * started
+		 */
+		kfree(aicwf_hw->roc_elem);
+		aicwf_hw->roc_elem = NULL;
+	}
+
+	mutex_lock(&aicwf_vif->conn_mutex);
+	aicwf_vif->up = false;
+	dev_dbg(&dev->dev, "aicwf_vif[%d] down\n",
+		aicwf_vif->vif_index);
+
+	if (netif_carrier_ok(dev)) {
+		cfg80211_disconnected(dev, WLAN_REASON_DEAUTH_LEAVING, NULL, 0,
+				      true, GFP_ATOMIC);
+		netif_tx_stop_all_queues(dev);
+		netif_carrier_off(dev);
+		usleep_range(1000, 2000);
+	}
+
+	mutex_unlock(&aicwf_vif->conn_mutex);
+
+	bus_if = dev_get_drvdata(aicwf_hw->dev);
+	if (bus_if)
+		sdiodev = bus_if->sdiodev;
+	if (sdiodev && sdiodev->bus_if->state != BUS_DOWN_ST) {
+		test_counter = waiting_counter;
+		mutex_lock(&aicwf_vif->conn_mutex);
+		disconnect = atomic_read(&aicwf_vif->drv_conn_state) ==
+			     AICWF_DRV_STATUS_CONNECTED;
+		if (disconnect)
+			aicwf_set_conn_state(&aicwf_vif->drv_conn_state,
+					     AICWF_DRV_STATUS_DISCONNECTING);
+		mutex_unlock(&aicwf_vif->conn_mutex);
+		if (disconnect) {
+			aicwf_send_sm_disconnect_req(aicwf_hw, aicwf_vif, 3);
+			while (atomic_read(&aicwf_vif->drv_conn_state) ==
+			       (int)AICWF_DRV_STATUS_DISCONNECTING) {
+				dev_dbg(&dev->dev, "wifi is disconnecting, waiting 100ms for state to stable\n");
+				msleep(100);
+				test_counter--;
+				if (test_counter == 0)
+					break;
+			}
+		}
+		aicwf_send_remove_if(aicwf_hw, aicwf_vif->vif_index, false);
+	}
+	/* Ensure that we won't process disconnect ind */
+	spin_lock_bh(&aicwf_hw->cb_lock);
+
+	aicwf_hw->vif_table[aicwf_vif->vif_index] = NULL;
+
+	aicwf_chanctx_unlink(aicwf_vif);
+
+	aicwf_hw->vif_started--;
+	spin_unlock_bh(&aicwf_hw->cb_lock);
+
+	if (aicwf_hw->vif_started == 0) {
+		/* This also lets both ipc sides remain in sync before resetting */
+		if (sdiodev->bus_if->state != BUS_DOWN_ST) {
+			ret = aicwf_send_reset(aicwf_hw);
+			if (!ret)
+				ret = aicwf_send_me_config_req(aicwf_hw);
+			if (!ret && !READ_ONCE(aicwf_hw->regdom_failed))
+				ret = aicwf_send_me_chan_config_req(aicwf_hw);
+			if (ret) {
+				WRITE_ONCE(aicwf_hw->regdom_failed, true);
+				wiphy_err(aicwf_hw->wiphy,
+					  "Failed to restore firmware configuration: %d\n",
+					  ret);
+			}
+		}
+	}
+
+	clear_bit(AICWF_DEV_STARTED, &aicwf_vif->drv_flags);
+	dev_dbg(&dev->dev, "aicwf_vif->drv_flags:%d\n",
+		(int)aicwf_vif->drv_flags);
+
+	return 0;
+}
+
+/*
+ * struct net_device_stats* (*ndo_get_stats)(struct net_device *dev);
+ *	Called when a user wants to get the network device usage
+ *	statistics. Drivers must do one of the following:
+ *	1. Define @ndo_get_stats64 to fill in a zero-initialised
+ *	rtnl_link_stats64 structure passed by the caller.
+ *	2. Define @ndo_get_stats to update a net_device_stats structure
+ *	(which should normally be dev->stats) and return a pointer to
+ *	it. The structure may be changed asynchronously only if each
+ *	field is written atomically.
+ *	3. Update dev->stats asynchronously and atomically, and define
+ *	neither operation.
+ */
+static struct net_device_stats *aicwf_get_stats(struct net_device *dev)
+{
+	struct aicwf_vif *vif = netdev_priv(dev);
+
+	return &vif->net_stats;
+}
+
+/*
+ * u16 (*ndo_select_queue)(struct net_device *dev, struct sk_buff *skb,
+ *                         struct net_device *sb_dev);
+ *	Called to decide which queue to when device supports multiple
+ *	transmit queues.
+ */
+
+static u16 aicwf_select_queue(struct net_device *dev,
+			      struct sk_buff *skb,
+			      struct net_device *sb_dev)
+{
+	struct aicwf_vif *aicwf_vif = netdev_priv(dev);
+
+	return aicwf_select_txq(aicwf_vif, skb);
+}
+
+static int aicwf_set_mac_address(struct net_device *dev, void *addr)
+{
+	struct aicwf_vif *aicwf_vif = netdev_priv(dev);
+	int ret;
+
+	ret = eth_mac_addr(dev, addr);
+	if (ret)
+		return ret;
+
+	/* aicwf_open() passes this address to the firmware. */
+	ether_addr_copy(aicwf_vif->wdev.address, dev->dev_addr);
+
+	return 0;
+}
+
+static const struct net_device_ops aicwf_netdev_ops = {
+	.ndo_open = aicwf_open,
+	.ndo_stop = aicwf_close,
+	.ndo_start_xmit = aicwf_start_xmit,
+	.ndo_get_stats = aicwf_get_stats,
+	.ndo_select_queue = aicwf_select_queue,
+	.ndo_set_mac_address = aicwf_set_mac_address,
+};
+
+static void aicwf_netdev_setup(struct net_device *dev)
+{
+	ether_setup(dev);
+	dev->priv_flags &= ~IFF_TX_SKB_SHARING;
+	dev->netdev_ops = &aicwf_netdev_ops;
+	dev->needs_free_netdev = true;
+	dev->watchdog_timeo = AICWF_TX_LIFETIME_MS;
+
+	dev->needed_headroom = sizeof(struct aicwf_txhdr) + AICWF_SWTXHDR_ALIGN_SZ;
+
+	dev->hw_features = 0;
+}
+
+/*
+ * Cfg80211 callbacks (and helper)
+ */
+static struct aicwf_vif *aicwf_interface_add(struct aicwf_hw *aicwf_hw,
+					     const char *name,
+					     unsigned char name_assign_type,
+					     enum nl80211_iftype type,
+					     struct vif_params *params)
+{
+	struct net_device *ndev;
+	struct aicwf_vif *vif;
+	int min_idx, max_idx;
+	int vif_idx = -1;
+	int i;
+
+	if (type != NL80211_IFTYPE_STATION)
+		return NULL;
+
+	dev_dbg(aicwf_hw->dev, "%s, %d\n", name, type);
+	/* Look for an available VIF */
+
+	min_idx = 0;
+	max_idx = NX_VIRT_DEV_MAX;
+
+	for (i = min_idx; i < max_idx; i++) {
+		if (aicwf_hw->avail_idx_map & BIT_ULL(i)) {
+			vif_idx = i;
+			break;
+		}
+	}
+	if (vif_idx < 0)
+		return NULL;
+
+	ndev = alloc_netdev_mqs(sizeof(*vif), name, name_assign_type,
+				aicwf_netdev_setup, NX_NB_NDEV_TXQ, 1);
+
+	if (!ndev)
+		return NULL;
+
+	vif = netdev_priv(ndev);
+	mutex_init(&vif->conn_mutex);
+	vif->key_has_add = 0;
+	ndev->ieee80211_ptr = &vif->wdev;
+	vif->wdev.wiphy = aicwf_hw->wiphy;
+	vif->aicwf_hw = aicwf_hw;
+	vif->ndev = ndev;
+	vif->drv_vif_index = vif_idx;
+	SET_NETDEV_DEV(ndev, wiphy_dev(vif->wdev.wiphy));
+	vif->wdev.netdev = ndev;
+	vif->wdev.iftype = type;
+	vif->up = false;
+	vif->ch_index = AICWF_CH_NOT_SET;
+	memset(&vif->net_stats, 0, sizeof(vif->net_stats));
+
+	vif->sta.ap = NULL;
+	vif->sta.external_auth = false;
+
+	unsigned char mac_addr[6];
+
+	memcpy(mac_addr, aicwf_hw->wiphy->perm_addr, ETH_ALEN);
+	mac_addr[5] ^= vif_idx;
+	eth_hw_addr_set(ndev, mac_addr);
+	memcpy(vif->wdev.address, mac_addr, ETH_ALEN);
+
+	dev_dbg(aicwf_hw->dev, "interface add:%x %x %x %x %x %x\n", vif->wdev.address[0],
+		vif->wdev.address[1], vif->wdev.address[2], vif->wdev.address[3],
+		vif->wdev.address[4], vif->wdev.address[5]);
+
+	if (params) {
+		vif->use_4addr = params->use_4addr;
+		ndev->ieee80211_ptr->use_4addr = params->use_4addr;
+	} else {
+		vif->use_4addr = false;
+	}
+	if (cfg80211_register_netdevice(ndev))
+		goto err;
+
+	spin_lock_bh(&aicwf_hw->cb_lock);
+	list_add_tail(&vif->list, &aicwf_hw->vifs);
+	spin_unlock_bh(&aicwf_hw->cb_lock);
+	aicwf_hw->avail_idx_map &= ~BIT_ULL(vif_idx);
+
+	return vif;
+
+err:
+	free_netdev(ndev);
+	return NULL;
+}
+
+/*
+ * @add_virtual_intf: create a new virtual interface with the given name,
+ *	must set the struct wireless_dev's iftype. Beware: You must create
+ *	the new netdev in the wiphy's network namespace! Returns the struct
+ *	wireless_dev, or an ERR_PTR.
+ */
+static struct wireless_dev *
+aicwf_cfg80211_add_iface(struct wiphy *wiphy, const char *name,
+			 unsigned char name_assign_type,
+			 enum nl80211_iftype type, struct vif_params *params)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct aicwf_vif *vif;
+
+	if (type != NL80211_IFTYPE_STATION)
+		return ERR_PTR(-EOPNOTSUPP);
+
+	vif = aicwf_interface_add(aicwf_hw, name, name_assign_type, type, params);
+	if (!vif)
+		return ERR_PTR(-EINVAL);
+
+	return &vif->wdev;
+}
+
+/*
+ * @del_virtual_intf: remove the virtual interface
+ */
+static int aicwf_cfg80211_del_iface(struct wiphy *wiphy,
+				    struct wireless_dev *wdev)
+{
+	struct net_device *dev = wdev->netdev;
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct aicwf_vif *aicwf_vif = container_of(wdev, struct aicwf_vif, wdev);
+
+	dev_dbg(&wiphy->dev, "del_iface: %p, %x\n", wdev, wdev->address[5]);
+
+	netdev_info(dev, "remove interface\n");
+
+	if (dev->reg_state == NETREG_REGISTERED) {
+		/* Will call aicwf_close if interface is UP */
+		cfg80211_unregister_netdevice(dev);
+	}
+
+	spin_lock_bh(&aicwf_hw->cb_lock);
+	list_del(&aicwf_vif->list);
+	spin_unlock_bh(&aicwf_hw->cb_lock);
+	aicwf_hw->avail_idx_map |= BIT_ULL(aicwf_vif->drv_vif_index);
+	aicwf_vif->ndev = NULL;
+
+	/* Clear the priv in adapter */
+	dev->ieee80211_ptr = NULL;
+
+	return 0;
+}
+
+/*
+ * @change_virtual_intf: change type/configuration of virtual interface,
+ *	keep the struct wireless_dev's iftype updated.
+ */
+static int aicwf_cfg80211_change_iface(struct wiphy *wiphy,
+				       struct net_device *dev,
+				       enum nl80211_iftype type,
+				       struct vif_params *params)
+{
+	struct aicwf_vif *vif = netdev_priv(dev);
+	struct mm_add_if_cfm add_if_cfm;
+	int ret;
+
+	dev_dbg(&wiphy->dev, "change_if: %d to %d, %d, %d", vif->wdev.iftype, type,
+		NL80211_IFTYPE_P2P_CLIENT, NL80211_IFTYPE_STATION);
+
+	if (type != NL80211_IFTYPE_STATION)
+		return -EOPNOTSUPP;
+
+	dev->type = ARPHRD_ETHER;
+	dev->netdev_ops = &aicwf_netdev_ops;
+
+	mutex_lock(&vif->conn_mutex);
+	vif->sta.ap = NULL;
+	vif->sta.external_auth = false;
+	mutex_unlock(&vif->conn_mutex);
+
+	vif->wdev.iftype = type;
+	if (params->use_4addr != -1)
+		vif->use_4addr = params->use_4addr;
+
+	if (vif->up) {
+		/* Abort scan request on the vif */
+		if (aicwf_scan_pending(vif->aicwf_hw, &vif->wdev)) {
+			ret = aicwf_send_scanu_cancel_req(vif->aicwf_hw, NULL);
+			if (ret) {
+				dev_err(&wiphy->dev, "scanu_cancel fail\n");
+				return ret;
+			}
+		}
+		ret = aicwf_send_remove_if(vif->aicwf_hw, vif->vif_index, false);
+		if (ret) {
+			dev_dbg(&wiphy->dev, "remove_if fail\n");
+			return ret;
+		}
+		vif->aicwf_hw->vif_table[vif->vif_index] = NULL;
+		dev_dbg(&wiphy->dev, "change_if from %d\n", vif->vif_index);
+		ret = aicwf_send_add_if(vif->aicwf_hw, vif->wdev.address,
+					AICWF_VIF_TYPE(vif), false, &add_if_cfm);
+		if (ret) {
+			dev_dbg(&wiphy->dev, "add if fail\n");
+			return ret;
+		}
+		if (add_if_cfm.status != 0) {
+			dev_dbg(&wiphy->dev, "add if status fail\n");
+			return -EIO;
+		}
+
+		dev_dbg(&wiphy->dev, "change_if to %d\n", add_if_cfm.inst_nbr);
+		/* Save the index retrieved from LMAC */
+		spin_lock_bh(&vif->aicwf_hw->cb_lock);
+		vif->vif_index = add_if_cfm.inst_nbr;
+		vif->aicwf_hw->vif_table[add_if_cfm.inst_nbr] = vif;
+		spin_unlock_bh(&vif->aicwf_hw->cb_lock);
+	}
+
+	return 0;
+}
+
+/*
+ * @scan: Request to do a scan. If returning zero, the scan request is given
+ *	the driver, and will be valid until passed to cfg80211_scan_done().
+ *	For scan results, call cfg80211_inform_bss(); you can call this outside
+ *	the scan/scan_done bracket too.
+ */
+static int aicwf_cfg80211_scan(struct wiphy *wiphy,
+			       struct cfg80211_scan_request *request)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct aicwf_vif *aicwf_vif =
+		container_of(request->wdev, struct aicwf_vif, wdev);
+	int error;
+
+	if ((int)atomic_read(&aicwf_vif->drv_conn_state) == (int)AICWF_DRV_STATUS_CONNECTING) {
+		dev_err(&wiphy->dev, "wifi is connecting, return it\n");
+		return -EBUSY;
+	}
+
+	if (aicwf_vif->sta.external_auth) {
+		dev_err(&wiphy->dev, "scan about: external auth\n");
+		return -EBUSY;
+	}
+
+	spin_lock_bh(&aicwf_hw->scan_lock);
+	if (aicwf_hw->scan_request || !aicwf_sdio_scan_activity_get(aicwf_hw)) {
+		spin_unlock_bh(&aicwf_hw->scan_lock);
+		return -EBUSY;
+	}
+
+	aicwf_hw->scan_request = request;
+	WRITE_ONCE(aicwf_hw->scanning, 1);
+	spin_unlock_bh(&aicwf_hw->scan_lock);
+
+	error = aicwf_send_scanu_req(aicwf_hw, aicwf_vif, request);
+	if (error) {
+		spin_lock_bh(&aicwf_hw->scan_lock);
+		if (aicwf_hw->scan_request == request) {
+			aicwf_hw->scan_request = NULL;
+			WRITE_ONCE(aicwf_hw->scanning, 0);
+			aicwf_sdio_scan_activity_put(aicwf_hw);
+		} else {
+			/* A completion already accepted this request; do not reject it. */
+			error = 0;
+		}
+		spin_unlock_bh(&aicwf_hw->scan_lock);
+		return error;
+	}
+
+	return 0;
+}
+
+/*
+ * @add_key: add a key with the given parameters. @mac_addr will be %NULL
+ *	when adding a group key.
+ */
+static int aicwf_cfg80211_add_key(struct wiphy *wiphy, struct wireless_dev *wdev,
+				  int link_id,
+				  u8 key_index, enum nl80211_key_type key_type,
+				  const u8 *mac_addr, struct key_params *params)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct net_device *netdev = wdev->netdev;
+	struct aicwf_vif *vif = netdev_priv(netdev);
+	int i, error = 0;
+	struct mm_key_add_cfm key_add_cfm;
+	u8 cipher = 0;
+	struct aicwf_sta *sta = NULL;
+	struct aicwf_key *aicwf_key;
+
+	if (key_type != NL80211_KEYTYPE_GROUP &&
+	    key_type != NL80211_KEYTYPE_PAIRWISE)
+		return -EOPNOTSUPP;
+
+	if (mac_addr) {
+		sta = aicwf_get_sta(aicwf_hw, mac_addr);
+		if (!sta)
+			return -EINVAL;
+		aicwf_key = &sta->key;
+		vif->sta.paired_cipher_type = params->cipher;
+	} else {
+		aicwf_key = &vif->key[key_index];
+		vif->key_has_add = 1;
+		vif->sta.group_cipher_type = params->cipher;
+	}
+
+	/* Retrieve the cipher suite selector */
+	switch (params->cipher) {
+	case WLAN_CIPHER_SUITE_WEP40:
+		cipher = MAC_CIPHER_WEP40;
+		break;
+	case WLAN_CIPHER_SUITE_WEP104:
+		cipher = MAC_CIPHER_WEP104;
+		break;
+	case WLAN_CIPHER_SUITE_TKIP:
+		cipher = MAC_CIPHER_TKIP;
+		break;
+	case WLAN_CIPHER_SUITE_CCMP:
+		cipher = MAC_CIPHER_CCMP;
+		break;
+	case WLAN_CIPHER_SUITE_AES_CMAC:
+		cipher = MAC_CIPHER_BIP_CMAC_128;
+		break;
+	case WLAN_CIPHER_SUITE_SMS4: {
+		/* Need to reverse key order */
+		u8 tmp, *key = (u8 *)params->key;
+
+		cipher = MAC_CIPHER_WPI_SMS4;
+		for (i = 0; i < WPI_SUBKEY_LEN / 2; i++) {
+			tmp = key[i];
+			key[i] = key[WPI_SUBKEY_LEN - 1 - i];
+			key[WPI_SUBKEY_LEN - 1 - i] = tmp;
+		}
+		for (i = 0; i < WPI_SUBKEY_LEN / 2; i++) {
+			tmp = key[i + WPI_SUBKEY_LEN];
+			key[i + WPI_SUBKEY_LEN] = key[WPI_KEY_LEN - 1 - i];
+			key[WPI_KEY_LEN - 1 - i] = tmp;
+		}
+		break;
+	}
+	default:
+		return -EINVAL;
+	}
+
+	vif->key_flag = false;
+	error = aicwf_send_key_add(aicwf_hw, vif->vif_index,
+				   (sta ? sta->sta_idx : 0xFF),
+				   key_type == NL80211_KEYTYPE_PAIRWISE,
+				   (u8 *)params->key, params->key_len,
+				   key_index, cipher, &key_add_cfm);
+	if (error)
+		return error;
+
+	if (key_add_cfm.status != 0) {
+		dev_err(&wiphy->dev, "key_add: Status Error(%d)\n", key_add_cfm.status);
+		return -EIO;
+	}
+
+	/* Save the index retrieved from LMAC */
+	aicwf_key->hw_idx = key_add_cfm.hw_key_idx;
+
+	return 0;
+}
+
+/*
+ * @get_key: get information about the key with the given parameters.
+ *	@mac_addr will be %NULL when requesting information for a group
+ *	key. All pointers given to the @callback function need not be valid
+ *	after it returns. This function should return an error if it is
+ *	not possible to retrieve the key, -ENOENT if it doesn't exist.
+ *
+ */
+static int aicwf_cfg80211_get_key(struct wiphy *wiphy, struct wireless_dev *wdev,
+				  int link_id,
+				  u8 key_index, enum nl80211_key_type key_type,
+				  const u8 *mac_addr, void *cookie,
+				  void (*callback)(void *cookie, struct key_params *))
+{
+	return -1;
+}
+
+/*
+ * @del_key: remove a key given the @mac_addr (%NULL for a group key)
+ *	and @key_index, return -ENOENT if the key doesn't exist.
+ */
+static int aicwf_cfg80211_del_key(struct wiphy *wiphy, struct wireless_dev *wdev,
+				  int link_id,
+				  u8 key_index, enum nl80211_key_type key_type,
+				  const u8 *mac_addr)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct net_device *netdev = wdev->netdev;
+	struct aicwf_vif *vif = netdev_priv(netdev);
+	int error;
+	struct aicwf_sta *sta = NULL;
+	struct aicwf_key *aicwf_key;
+
+	if (!vif->key_flag)
+		return 0;
+
+	if (mac_addr) {
+		sta = aicwf_get_sta(aicwf_hw, mac_addr);
+		if (!sta)
+			return -EINVAL;
+		aicwf_key = &sta->key;
+		vif->sta.paired_cipher_type = 0xff;
+	} else {
+		aicwf_key = &vif->key[key_index];
+		vif->key_has_add = 0;
+		vif->sta.group_cipher_type = 0xff;
+	}
+
+	error = aicwf_send_key_del(aicwf_hw, aicwf_key->hw_idx);
+
+	aicwf_key->hw_idx = 0;
+	return error;
+}
+
+/*
+ * @set_default_key: set the default key on an interface
+ */
+static int aicwf_cfg80211_set_default_key(struct wiphy *wiphy,
+					  struct net_device *netdev,
+					  int link_id,
+					  u8 key_index, bool unicast,
+					  bool multicast)
+{
+	return 0;
+}
+
+/*
+ * @set_default_mgmt_key: set the default management frame key on an interface
+ */
+static int aicwf_cfg80211_set_default_mgmt_key(struct wiphy *wiphy,
+					       struct wireless_dev *wdev,
+					       int link_id,
+					       u8 key_index)
+{
+	return 0;
+}
+
+/*
+ * @connect: Connect to the ESS with the specified parameters. When connected,
+ *	call cfg80211_connect_result() with status code %WLAN_STATUS_SUCCESS.
+ *	If the connection fails for some reason, call cfg80211_connect_result()
+ *	with the status from the AP.
+ *	(invoked with the wireless_dev mutex held)
+ */
+static int aicwf_cfg80211_connect(struct wiphy *wiphy, struct net_device *dev,
+				  struct cfg80211_connect_params *sme)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct aicwf_vif *aicwf_vif = netdev_priv(dev);
+	struct sm_connect_cfm sm_connect_cfm = { .status = CO_FAIL };
+	typeof(aicwf_vif->sta) old_sta;
+	enum nl80211_auth_type old_auth_type;
+	bool old_wep_enabled, old_wep_auth_err;
+	int old_state, pending_state;
+	int error;
+	bool is_wep = sme->crypto.cipher_group == WLAN_CIPHER_SUITE_WEP40 ||
+		      sme->crypto.cipher_group == WLAN_CIPHER_SUITE_WEP104 ||
+		      (sme->crypto.n_ciphers_pairwise &&
+		       (sme->crypto.ciphers_pairwise[0] == WLAN_CIPHER_SUITE_WEP40 ||
+			sme->crypto.ciphers_pairwise[0] == WLAN_CIPHER_SUITE_WEP104));
+
+	if (sme->auth_type == NL80211_AUTHTYPE_SAE &&
+	    !(sme->flags & CONNECT_REQ_EXTERNAL_AUTH_SUPPORT))
+		return -EINVAL;
+
+	mutex_lock(&aicwf_vif->conn_mutex);
+	old_state = atomic_read(&aicwf_vif->drv_conn_state);
+	if (old_state != AICWF_DRV_STATUS_DISCONNECTED &&
+	    old_state != AICWF_DRV_STATUS_CONNECTED) {
+		mutex_unlock(&aicwf_vif->conn_mutex);
+		return -EBUSY;
+	}
+
+	old_sta = aicwf_vif->sta;
+	old_wep_enabled = aicwf_vif->wep_enabled;
+	old_wep_auth_err = aicwf_vif->wep_auth_err;
+	old_auth_type = aicwf_vif->last_auth_type;
+	aicwf_vif->connect_result_reported = false;
+	aicwf_vif->sta.is_roam = old_state == AICWF_DRV_STATUS_CONNECTED;
+	pending_state = aicwf_vif->sta.is_roam ? AICWF_DRV_STATUS_ROAMING :
+					       AICWF_DRV_STATUS_CONNECTING;
+	aicwf_set_conn_state(&aicwf_vif->drv_conn_state, pending_state);
+
+	if (is_wep) {
+		if (sme->auth_type == NL80211_AUTHTYPE_AUTOMATIC) {
+			if (aicwf_vif->wep_enabled && aicwf_vif->wep_auth_err) {
+				if (aicwf_vif->last_auth_type == NL80211_AUTHTYPE_SHARED_KEY)
+					sme->auth_type = NL80211_AUTHTYPE_OPEN_SYSTEM;
+				else
+					sme->auth_type = NL80211_AUTHTYPE_SHARED_KEY;
+			} else {
+				if (aicwf_vif->wep_enabled && !aicwf_vif->wep_auth_err)
+					sme->auth_type = aicwf_vif->last_auth_type;
+				else
+					sme->auth_type = NL80211_AUTHTYPE_SHARED_KEY;
+			}
+			dev_dbg(&wiphy->dev, "auto: use sme->auth_type = %d\n",
+				sme->auth_type);
+		} else {
+			if (aicwf_vif->wep_enabled && aicwf_vif->wep_auth_err &&
+			    sme->auth_type == aicwf_vif->last_auth_type) {
+				if (sme->auth_type == NL80211_AUTHTYPE_SHARED_KEY) {
+					sme->auth_type = NL80211_AUTHTYPE_OPEN_SYSTEM;
+					dev_dbg(&wiphy->dev, "start connect, auth_type changed, shared --> open\n");
+				} else if (sme->auth_type == NL80211_AUTHTYPE_OPEN_SYSTEM) {
+					sme->auth_type = NL80211_AUTHTYPE_SHARED_KEY;
+					dev_dbg(&wiphy->dev, "start connect, auth_type changed, open --> shared\n");
+				}
+			}
+		}
+	}
+
+	mutex_unlock(&aicwf_vif->conn_mutex);
+
+	/* For SHARED-KEY authentication, must install key first. */
+	if (sme->auth_type == NL80211_AUTHTYPE_SHARED_KEY && sme->key) {
+		struct key_params key_params = {
+			.key = sme->key,
+			.key_len = sme->key_len,
+			.cipher = sme->crypto.cipher_group,
+		};
+
+		error = aicwf_cfg80211_add_key(wiphy, &aicwf_vif->wdev, 0,
+					       sme->key_idx, NL80211_KEYTYPE_GROUP,
+					       NULL, &key_params);
+		if (error)
+			goto rollback;
+	}
+
+	/* The helper releases conn_mutex before waiting for the confirmation. */
+	error = aicwf_send_sm_connect_req(aicwf_hw, aicwf_vif, sme, &sm_connect_cfm);
+	if (error)
+		goto rollback;
+
+	switch (sm_connect_cfm.status) {
+	case CO_OK:
+		return 0;
+	case CO_BUSY:
+		error = -EINPROGRESS;
+		break;
+	case CO_OP_IN_PROGRESS:
+		error = -EALREADY;
+		break;
+	default:
+		error = -EIO;
+		break;
+	}
+
+rollback:
+	mutex_lock(&aicwf_vif->conn_mutex);
+	/* An indication may have completed the request before the CFM failed. */
+	if (aicwf_vif->connect_result_reported) {
+		error = 0;
+		goto unlock;
+	}
+	if (atomic_read(&aicwf_vif->drv_conn_state) != pending_state)
+		goto unlock;
+
+	if (old_state == AICWF_DRV_STATUS_CONNECTED && old_sta.ap &&
+	    aicwf_vif->sta.ap == old_sta.ap && old_sta.ap->valid) {
+		/* Restore only the connection parameters changed by this request. */
+		memcpy(aicwf_vif->sta.ssid, old_sta.ssid, sizeof(old_sta.ssid));
+		aicwf_vif->sta.ssid_len = old_sta.ssid_len;
+		ether_addr_copy(aicwf_vif->sta.bssid, old_sta.bssid);
+		aicwf_vif->sta.auth_type = old_sta.auth_type;
+		aicwf_vif->sta.paired_cipher_type = old_sta.paired_cipher_type;
+		aicwf_vif->sta.group_cipher_type = old_sta.group_cipher_type;
+		aicwf_vif->wep_enabled = old_wep_enabled;
+		aicwf_vif->wep_auth_err = old_wep_auth_err;
+		aicwf_vif->last_auth_type = old_auth_type;
+		aicwf_set_conn_state(&aicwf_vif->drv_conn_state,
+				     AICWF_DRV_STATUS_CONNECTED);
+	} else {
+		aicwf_set_conn_state(&aicwf_vif->drv_conn_state,
+				     AICWF_DRV_STATUS_DISCONNECTED);
+		aicwf_external_auth_disable(aicwf_vif);
+		/* The old AP may already have been removed during reassociation. */
+		if (old_state == AICWF_DRV_STATUS_CONNECTED && aicwf_vif->up)
+			cfg80211_disconnected(dev, WLAN_REASON_UNSPECIFIED,
+					      NULL, 0, true, GFP_KERNEL);
+	}
+	aicwf_vif->sta.is_roam = false;
+unlock:
+	mutex_unlock(&aicwf_vif->conn_mutex);
+	return error;
+}
+
+/*
+ * @disconnect: Disconnect from the BSS/ESS.
+ *	(invoked with the wireless_dev mutex held)
+ */
+static int aicwf_cfg80211_disconnect(struct wiphy *wiphy, struct net_device *dev,
+				     u16 reason_code)
+{
+	int ret = 0;
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct aicwf_vif *aicwf_vif = netdev_priv(dev);
+
+	dev_dbg(&wiphy->dev, "drv_vif_index:%d disconnect reason:%d\n",
+		aicwf_vif->drv_vif_index, reason_code);
+
+	mutex_lock(&aicwf_vif->conn_mutex);
+	if (atomic_read(&aicwf_vif->drv_conn_state) == AICWF_DRV_STATUS_DISCONNECTED) {
+		dev_err(&wiphy->dev, "this\n");
+		WARN_ON(1);
+		mutex_unlock(&aicwf_vif->conn_mutex);
+		return -EBUSY;
+	}
+
+	if (atomic_read(&aicwf_vif->drv_conn_state) == AICWF_DRV_STATUS_DISCONNECTING) {
+		dev_err(&wiphy->dev, "wifi is disconnecting, return it:%d\n", reason_code);
+		mutex_unlock(&aicwf_vif->conn_mutex);
+		return -EBUSY;
+	}
+
+	if (atomic_read(&aicwf_vif->drv_conn_state) == AICWF_DRV_STATUS_CONNECTED ||
+	    atomic_read(&aicwf_vif->drv_conn_state) == AICWF_DRV_STATUS_CONNECTING ||
+	    atomic_read(&aicwf_vif->drv_conn_state) == AICWF_DRV_STATUS_ROAMING) {
+		aicwf_set_conn_state(&aicwf_vif->drv_conn_state, AICWF_DRV_STATUS_DISCONNECTING);
+		aicwf_vif->key_flag = true;
+		mutex_unlock(&aicwf_vif->conn_mutex);
+		ret = aicwf_send_sm_disconnect_req(aicwf_hw, aicwf_vif, reason_code);
+		if (aicwf_hw->sdiodev->bus_if->state == BUS_DOWN_ST) {
+			dev_dbg(&wiphy->dev, "bus is down %d\n", ret);
+			mutex_lock(&aicwf_vif->conn_mutex);
+			aicwf_set_conn_state(&aicwf_vif->drv_conn_state,
+					     AICWF_DRV_STATUS_DISCONNECTED);
+			mutex_unlock(&aicwf_vif->conn_mutex);
+		}
+		return ret;
+	}
+
+	mutex_unlock(&aicwf_vif->conn_mutex);
+	return 0;
+}
+
+/*
+ * @external_auth: indicates result of offloaded authentication processing from
+ *     user space
+ */
+static int
+aicwf_cfg80211_external_auth(struct wiphy *wiphy, struct net_device *dev,
+			     struct cfg80211_external_auth_params *params)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct aicwf_vif *aicwf_vif = netdev_priv(dev);
+
+	mutex_lock(&aicwf_vif->conn_mutex);
+	if (!aicwf_vif->sta.external_auth) {
+		mutex_unlock(&aicwf_vif->conn_mutex);
+		return -EINVAL;
+	}
+
+	aicwf_external_auth_disable(aicwf_vif);
+	mutex_unlock(&aicwf_vif->conn_mutex);
+	return aicwf_send_sm_external_auth_required_rsp(aicwf_hw, aicwf_vif,
+						       params->status);
+}
+
+/*
+ * @change_station: Modify a given station. Note that flags changes are not much
+ *	validated in cfg80211, in particular the auth/assoc/authorized flags
+ *	might come to the driver in invalid combinations -- make sure to check
+ *	them, also against the existing state! Drivers must call
+ *	cfg80211_check_station_change() to validate the information.
+ */
+static int __maybe_unused aicwf_cfg80211_change_station(struct wiphy *wiphy,
+							struct wireless_dev *wdev,
+							const u8 *mac,
+							struct station_parameters *params)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct aicwf_sta *sta;
+
+	if (params->sta_flags_set & BIT(NL80211_STA_FLAG_TDLS_PEER))
+		return -EOPNOTSUPP;
+
+	sta = aicwf_get_sta(aicwf_hw, mac);
+	if (!sta)
+		return -EINVAL;
+
+	if (params->sta_flags_mask & BIT(NL80211_STA_FLAG_AUTHORIZED))
+		aicwf_send_me_set_control_port_req
+		(aicwf_hw,
+		 (params->sta_flags_set & BIT(NL80211_STA_FLAG_AUTHORIZED)) != 0,
+		 sta->sta_idx);
+
+	return 0;
+}
+
+/*
+ * @set_wiphy_params: Notify that wiphy parameters have changed;
+ *	@changed bitfield (see &enum wiphy_params_flags) describes which values
+ *	have changed. The actual parameter values are available in
+ *	struct wiphy. If returning an error, no value should be changed.
+ */
+static int aicwf_cfg80211_set_wiphy_params(struct wiphy *wiphy, int radio_idx,
+					   u32 changed)
+{
+	return 0;
+}
+
+/*
+ * @set_tx_power: set the transmit power according to the parameters,
+ *	the power passed is in mBm, to get dBm use MBM_TO_DBM(). The
+ *	wdev may be %NULL if power was set for the wiphy, and will
+ *	always be %NULL unless the driver supports per-vif TX power
+ *	(as advertised by the nl80211 feature flag.)
+ */
+static int aicwf_cfg80211_set_tx_power(struct wiphy *wiphy,
+				       struct wireless_dev *wdev,
+				       int radio_idx,
+				       enum nl80211_tx_power_setting type,
+				       int mbm)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct aicwf_vif *vif;
+	int limit, ret;
+
+	if (READ_ONCE(aicwf_hw->regdom_failed))
+		return -EIO;
+
+	switch (type) {
+	case NL80211_TX_POWER_AUTOMATIC:
+		limit = S8_MAX;
+		break;
+	case NL80211_TX_POWER_LIMITED:
+		if (mbm < DBM_TO_MBM(S8_MIN) || mbm >= DBM_TO_MBM(S8_MAX))
+			return -ERANGE;
+		/* Round down so the firmware never exceeds the requested limit. */
+		limit = mbm < 0 ? -DIV_ROUND_UP(-mbm, 100) : MBM_TO_DBM(mbm);
+		break;
+	case NL80211_TX_POWER_FIXED:
+		/* The per-channel firmware interface only specifies upper limits. */
+		return -EOPNOTSUPP;
+	default:
+		return -EINVAL;
+	}
+
+	WRITE_ONCE(aicwf_hw->tx_power_limit, limit);
+	ret = aicwf_send_me_chan_config_req(aicwf_hw);
+	if (ret) {
+		list_for_each_entry(vif, &aicwf_hw->vifs, list) {
+			if (vif->up)
+				cfg80211_stop_iface(wiphy, &vif->wdev, GFP_KERNEL);
+		}
+	}
+	return ret;
+}
+
+static int aicwf_cfg80211_set_txq_params(struct wiphy *wiphy,
+					 struct net_device *dev,
+					 struct ieee80211_txq_params *params)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct aicwf_vif *aicwf_vif = netdev_priv(dev);
+	u8 hw_queue, aifs, cwmin, cwmax;
+	u32 param;
+
+	hw_queue = aicwf_ac2hwq[0][params->ac];
+
+	aifs = params->aifs;
+	cwmin = fls(params->cwmin);
+	cwmax = fls(params->cwmax);
+
+	/* Store queue information in general structure */
+	param = (u32)(aifs << 0);
+	param |= (u32)(cwmin << 4);
+	param |= (u32)(cwmax << 8);
+	param |= (u32)(params->txop) << 12;
+
+	/* Send the MM_SET_EDCA_REQ message to the FW */
+	return aicwf_send_set_edca(aicwf_hw, hw_queue, param, false,
+				  aicwf_vif->vif_index);
+}
+
+/*
+ * @remain_on_channel: Request the driver to remain awake on the specified
+ *	channel for the specified duration to complete an off-channel
+ *	operation (e.g., public action frame exchange). When the driver is
+ *	ready on the requested channel, it must indicate this with an event
+ *	notification by calling cfg80211_ready_on_channel().
+ */
+static int aicwf_cfg80211_remain_on_channel_(struct wiphy *wiphy,
+					     struct wireless_dev *wdev,
+					     struct ieee80211_channel *chan,
+					     unsigned int duration, u64 cookie,
+					     bool mgmt_roc_flag)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct aicwf_vif *aicwf_vif = container_of(wdev, struct aicwf_vif, wdev);
+	struct aicwf_roc_elem *roc_elem;
+	struct mm_remain_on_channel_cfm roc_cfm;
+	int error;
+
+	/* Check that no other RoC procedure has been launched */
+	if (aicwf_hw->roc_elem) {
+		usleep_range(2000, 4000);
+		if (aicwf_hw->roc_elem) {
+			dev_dbg(&wiphy->dev, "remain_on_channel fail\n");
+			return -EBUSY;
+		}
+	}
+
+	dev_dbg(&wiphy->dev, "remain: vif %d\n", aicwf_vif->vif_index);
+	/* Allocate a temporary RoC element */
+	roc_elem = kmalloc_obj(*roc_elem, GFP_KERNEL);
+
+	/* Verify that element has well been allocated */
+	if (!roc_elem)
+		return -ENOMEM;
+
+	/* Initialize the RoC information element */
+	roc_elem->wdev = wdev;
+	roc_elem->chan = chan;
+	roc_elem->duration = duration;
+	roc_elem->cookie = cookie;
+	roc_elem->mgmt_roc = mgmt_roc_flag;
+	roc_elem->on_chan = false;
+
+	/* Initialize the OFFCHAN TX queue to allow off-channel transmissions */
+	aicwf_txq_offchan_init(aicwf_vif);
+
+	/* Forward the information to the FMAC */
+	aicwf_hw->roc_elem = roc_elem;
+	error = aicwf_send_roc(aicwf_hw, aicwf_vif, chan, duration, &roc_cfm);
+
+	/* If no error, keep all the information for handling of end of procedure */
+	if (error == 0) {
+		if (roc_cfm.status) {
+			/* failed to roc */
+			aicwf_hw->roc_elem = NULL;
+			kfree(roc_elem);
+			aicwf_txq_offchan_deinit(aicwf_vif);
+			return -EBUSY;
+		}
+	} else {
+		/* Free the allocated element */
+		aicwf_hw->roc_elem = NULL;
+		kfree(roc_elem);
+		aicwf_txq_offchan_deinit(aicwf_vif);
+	}
+
+	return error;
+}
+
+static int aicwf_cfg80211_remain_on_channel(struct wiphy *wiphy,
+					    struct wireless_dev *wdev,
+					    struct ieee80211_channel *chan,
+					    unsigned int duration, u64 cookie,
+					    const u8 *rx_addr)
+{
+	return aicwf_cfg80211_remain_on_channel_(wiphy, wdev, chan,
+						duration, cookie, false);
+}
+
+/*
+ * @cancel_remain_on_channel: Cancel an on-going remain-on-channel operation.
+ *	This allows the operation to be terminated prior to timeout based on
+ *	the duration value.
+ */
+static int aicwf_cfg80211_cancel_remain_on_channel(struct wiphy *wiphy,
+						   struct wireless_dev *wdev,
+						   u64 cookie)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+
+	/* Check if a RoC procedure is pending */
+	if (!aicwf_hw->roc_elem)
+		return 0;
+
+	/* Forward the information to the FMAC */
+	return aicwf_send_cancel_roc(aicwf_hw);
+}
+
+static bool IS_2P4GHZ(int freq)
+{
+	return (freq >= 2412 && freq <= 2484);
+}
+
+static bool IS_5GHZ(int freq)
+{
+	return (freq >= 4000 && freq <= 5895);
+}
+
+#define DEFAULT_NOISE_FLOOR_2GHZ (-89)
+#define DEFAULT_NOISE_FLOOR_5GHZ (-92)
+
+/*
+ * @dump_survey: get site survey information.
+ */
+static int aicwf_cfg80211_dump_survey(struct wiphy *wiphy,
+				      struct net_device *netdev, int idx,
+				      struct survey_info *info)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct ieee80211_supported_band *sband;
+	struct aicwf_survey_info *aicwf_survey;
+
+	if (idx >= ARRAY_SIZE(aicwf_hw->survey))
+		return -ENOENT;
+
+	aicwf_survey = &aicwf_hw->survey[idx];
+
+	/* Check if provided index matches with a supported 2.4GHz channel */
+	sband = wiphy->bands[NL80211_BAND_2GHZ];
+	if (sband && idx >= sband->n_channels) {
+		idx -= sband->n_channels;
+		sband = NULL;
+	}
+
+	if (aicwf_hw->band_5g_support) {
+		if (!sband) {
+			/* Check if provided index matches with a supported 5GHz channel */
+			sband = wiphy->bands[NL80211_BAND_5GHZ];
+
+			if (!sband || idx >= sband->n_channels)
+				return -ENOENT;
+		}
+	} else {
+		if (!sband || idx >= sband->n_channels)
+			return -ENOENT;
+	}
+
+	/* Fill the survey */
+	info->channel = &sband->channels[idx];
+	info->filled = aicwf_survey->filled;
+
+	if (aicwf_survey->filled != 0) {
+		info->time = (u64)aicwf_survey->chan_time_ms;
+		info->time_busy = (u64)aicwf_survey->chan_time_busy_ms;
+		info->noise =
+			((IS_2P4GHZ(info->channel->center_freq)) ? DEFAULT_NOISE_FLOOR_2GHZ
+			 : (IS_5GHZ(info->channel->center_freq))
+				 ? DEFAULT_NOISE_FLOOR_5GHZ
+				 : DEFAULT_NOISE_FLOOR_5GHZ);
+
+		/* Set the survey report as not used */
+		if (info->noise == 0)
+			aicwf_survey->filled = 0;
+		else
+			aicwf_survey->filled |= SURVEY_INFO_NOISE_DBM;
+	}
+
+	return 0;
+}
+
+/*
+ * @get_channel: Get the current operating channel for the virtual interface.
+ */
+static int aicwf_cfg80211_get_channel(struct wiphy *wiphy,
+				      struct wireless_dev *wdev,
+				      unsigned int link_id,
+				      struct cfg80211_chan_def *chandef)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct aicwf_vif *aicwf_vif = container_of(wdev, struct aicwf_vif, wdev);
+	struct aicwf_chanctx *ctxt;
+
+	if (!aicwf_vif->up)
+		return -ENODATA;
+
+	/* Check if channel context is valid */
+	if (!aicwf_chanctx_valid(aicwf_hw, aicwf_vif->ch_index))
+		return -ENODATA;
+
+	ctxt = &aicwf_hw->chanctx_table[aicwf_vif->ch_index];
+	*chandef = ctxt->chan_def;
+	return 0;
+}
+
+/*
+ * @mgmt_tx: Transmit a management frame.
+ */
+
+static int aicwf_cfg80211_mgmt_tx(struct wiphy *wiphy, struct wireless_dev *wdev,
+				  struct cfg80211_mgmt_tx_params *params,
+				  u64 cookie)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct aicwf_vif *aicwf_vif =
+		container_of(wdev, struct aicwf_vif, wdev);
+	struct aicwf_sta *aicwf_sta;
+	struct ieee80211_channel *channel = params->chan;
+	const u8 *buf = params->buf;
+	struct ieee80211_mgmt *mgmt = (void *)buf;
+	bool offchan = false;
+
+	/* Get STA on which management frame has to be sent */
+	aicwf_sta = aicwf_vif->sta.ap;
+
+	if (aicwf_sta)
+		goto send_frame;
+
+	/* Not an AP interface sending frame to unknown STA:
+	 * This is allowed for external authetication
+	 */
+	if (aicwf_vif->sta.external_auth && ieee80211_is_auth(mgmt->frame_control))
+		goto send_frame;
+
+	/* Otherwise ROC is needed */
+	if (!channel) {
+		dev_dbg(&wiphy->dev, "mgmt_tx fail since channel\n");
+		return -EINVAL;
+	}
+
+	/* Check that a RoC is already pending */
+	if (aicwf_hw->roc_elem) {
+		/* Get VIF used for current ROC */
+		struct aicwf_vif *aicwf_roc_vif =
+			container_of(aicwf_hw->roc_elem->wdev, struct aicwf_vif,
+				     wdev);
+
+		/* Check if RoC channel is the same than the required one */
+		if (aicwf_hw->roc_elem->chan->center_freq != channel->center_freq ||
+		    aicwf_vif->vif_index != aicwf_roc_vif->vif_index) {
+			dev_dbg(&wiphy->dev, "mgmt rx chan invalid: %d, %d",
+				aicwf_hw->roc_elem->chan->center_freq, channel->center_freq);
+			return -EINVAL;
+		}
+	} else {
+		int error;
+
+		dev_dbg(&wiphy->dev, "mgmt rx remain on chan\n");
+
+		/* Start a ROC procedure for 30ms */
+		error = aicwf_cfg80211_remain_on_channel_(wiphy, wdev, channel, 30,
+							  cookie, true);
+		if (error) {
+			dev_dbg(&wiphy->dev, "mgmt rx chan err\n");
+			return error;
+		}
+	}
+	offchan = true;
+
+send_frame:
+	return aicwf_start_mgmt_xmit(aicwf_vif, aicwf_sta, params, offchan, cookie);
+}
+
+/*
+ * @update_ft_ies: Provide updated Fast BSS Transition information to the
+ *	driver. If the SME is in the driver/firmware, this information can be
+ *	used in building Authentication and Reassociation Request frames.
+ */
+static int aicwf_cfg80211_update_ft_ies(struct wiphy *wiphy, struct net_device *dev,
+					struct cfg80211_update_ft_ies_params *ftie)
+{
+	return 0;
+}
+
+/*
+ * @set_cqm_rssi_config: Configure connection quality monitor RSSI threshold.
+ */
+static int aicwf_cfg80211_set_cqm_rssi_config(struct wiphy *wiphy,
+					      struct net_device *dev,
+					      s32 rssi_thold,
+					      u32 rssi_hyst)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	struct aicwf_vif *aicwf_vif = netdev_priv(dev);
+
+	return aicwf_send_cfg_rssi_req(aicwf_hw, aicwf_vif->vif_index, rssi_thold,
+				      rssi_hyst);
+}
+
+static void aicwf_convert_sta_flags(u32 flags, struct station_info *sinfo)
+{
+	struct nl80211_sta_flag_update *sfu;
+
+	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_STA_FLAGS);
+	sfu = &sinfo->sta_flags;
+	sfu->mask = BIT(NL80211_STA_FLAG_WME) | BIT(NL80211_STA_FLAG_AUTHORIZED) |
+		    BIT(NL80211_STA_FLAG_ASSOCIATED) |
+		    BIT(NL80211_STA_FLAG_AUTHENTICATED);
+
+	if (flags == (u32)AICWF_DRV_STATUS_CONNECTED) {
+		sfu->set |= (BIT(NL80211_STA_FLAG_WME) | BIT(NL80211_STA_FLAG_AUTHORIZED) |
+			     BIT(NL80211_STA_FLAG_ASSOCIATED) |
+			     BIT(NL80211_STA_FLAG_AUTHENTICATED));
+	}
+	sfu->mask |= BIT(NL80211_STA_FLAG_TDLS_PEER);
+	sfu->set &= ~BIT(NL80211_STA_FLAG_TDLS_PEER);
+}
+
+static void aicwf_fill_bss_param(struct station_info *sinfo,
+				 struct aicwf_vif *vif)
+{
+	u16 capability = 0;
+
+	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_BSS_PARAM);
+	sinfo->bss_param.beacon_interval =
+		(vif->sta.b_interval > 0) ? vif->sta.b_interval : 100;
+	sinfo->bss_param.dtim_period =
+		(vif->sta.dtim_peroid > 0) ? vif->sta.dtim_peroid : 1;
+
+	capability = vif->sta.capability;
+	if (capability & WLAN_CAPABILITY_SHORT_PREAMBLE)
+		sinfo->bss_param.flags |= BSS_PARAM_FLAGS_SHORT_PREAMBLE;
+	if (capability & WLAN_CAPABILITY_SHORT_SLOT_TIME)
+		sinfo->bss_param.flags |= BSS_PARAM_FLAGS_SHORT_SLOT_TIME;
+}
+
+static int aicwf_fill_station_info(struct aicwf_sta *sta, struct aicwf_vif *vif,
+				   struct station_info *sinfo)
+{
+	struct aicwf_sta_stats *stats = &sta->stats;
+	struct rx_vector_1 *rx_vect1 = &stats->last_rx.rx_vect1;
+	struct aicwf_hw *aicwf_hw = vif->aicwf_hw;
+	union aicwf_rate_ctrl_info *rate_info;
+	struct mm_get_sta_info_cfm cfm = {};
+	int ret;
+
+	ret = aicwf_send_get_sta_info_req(aicwf_hw, sta->sta_idx, &cfm);
+	if (ret)
+		return ret;
+	sinfo->tx_failed = cfm.txfailed;
+	rate_info = (union aicwf_rate_ctrl_info *)&cfm.rate_info;
+
+	if (aicwf_hw)
+		dev_dbg(aicwf_hw->dev,
+			"modTx%d:%d TxIndex:%d ModRx%d:%d RxHTIndex:%d RxVHTIndex:%d RxHEIndex:%d RSSI:%d\n",
+			rate_info->bw_tx, rate_info->format_mod_tx,
+			rate_info->mcs_index_tx, rx_vect1->ch_bw, rx_vect1->format_mod,
+			rx_vect1->ht.mcs, rx_vect1->vht.mcs, rx_vect1->he.mcs,
+			(s8)cfm.rssi);
+
+	switch (rate_info->format_mod_tx) {
+	case FORMATMOD_NON_HT:
+	case FORMATMOD_NON_HT_DUP_OFDM:
+		if (rate_info->mcs_index_tx >= ARRAY_SIZE(tx_legrates_lut_rate))
+			return -EBADMSG;
+		sinfo->txrate.flags = 0;
+		sinfo->txrate.legacy = tx_legrates_lut_rate[rate_info->mcs_index_tx];
+		break;
+	case FORMATMOD_HT_MF:
+	case FORMATMOD_HT_GF:
+		sinfo->txrate.flags = RATE_INFO_FLAGS_MCS;
+		sinfo->txrate.mcs = rate_info->mcs_index_tx;
+		break;
+	case FORMATMOD_VHT:
+		sinfo->txrate.flags = RATE_INFO_FLAGS_VHT_MCS;
+		sinfo->txrate.mcs = rate_info->mcs_index_tx;
+		break;
+	case FORMATMOD_HE_MU:
+	case FORMATMOD_HE_SU:
+	case FORMATMOD_HE_ER:
+		sinfo->txrate.flags = RATE_INFO_FLAGS_HE_MCS;
+		sinfo->txrate.mcs = rate_info->mcs_index_tx;
+		break;
+	default:
+		return -EINVAL;
+	}
+	switch (rate_info->bw_tx) {
+	case PHY_CHNL_BW_20:
+		sinfo->txrate.bw = RATE_INFO_BW_20;
+		break;
+	case PHY_CHNL_BW_40:
+		sinfo->txrate.bw = RATE_INFO_BW_40;
+		break;
+	case PHY_CHNL_BW_80:
+		sinfo->txrate.bw = RATE_INFO_BW_80;
+		break;
+	case PHY_CHNL_BW_160:
+		sinfo->txrate.bw = RATE_INFO_BW_160;
+		break;
+	default:
+		sinfo->txrate.bw = RATE_INFO_BW_HE_RU;
+		break;
+	}
+
+	sinfo->txrate.nss = 1;
+	sinfo->filled |=
+		(BIT_ULL(NL80211_STA_INFO_TX_BITRATE) |
+		 BIT_ULL(NL80211_STA_INFO_TX_FAILED));
+
+	sinfo->connected_time =
+		jiffies_to_msecs(jiffies - vif->sta.link_time) / 1000;
+	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_CONNECTED_TIME);
+
+	sinfo->inactive_time =
+		jiffies_to_msecs(jiffies - vif->aicwf_hw->stats.last_tx);
+	sinfo->rx_bytes = vif->net_stats.rx_bytes;
+	sinfo->tx_bytes = vif->net_stats.tx_bytes;
+	sinfo->tx_packets = vif->net_stats.tx_packets;
+	sinfo->rx_packets = vif->net_stats.rx_packets;
+	sinfo->signal = (s8)cfm.rssi;
+	sinfo->rxrate.nss = 1;
+
+	switch (rx_vect1->ch_bw) {
+	case PHY_CHNL_BW_20:
+		sinfo->rxrate.bw = RATE_INFO_BW_20;
+		break;
+	case PHY_CHNL_BW_40:
+		sinfo->rxrate.bw = RATE_INFO_BW_40;
+		break;
+	case PHY_CHNL_BW_80:
+		sinfo->rxrate.bw = RATE_INFO_BW_80;
+		break;
+	case PHY_CHNL_BW_160:
+		sinfo->rxrate.bw = RATE_INFO_BW_160;
+		break;
+	default:
+		sinfo->rxrate.bw = RATE_INFO_BW_HE_RU;
+		break;
+	}
+
+	switch (rx_vect1->format_mod) {
+	case FORMATMOD_NON_HT:
+	case FORMATMOD_NON_HT_DUP_OFDM:
+		sinfo->rxrate.flags = 0;
+		sinfo->rxrate.legacy = legrates_lut[rx_vect1->leg_rate].rate;
+		break;
+	case FORMATMOD_HT_MF:
+	case FORMATMOD_HT_GF:
+		sinfo->rxrate.flags = RATE_INFO_FLAGS_MCS;
+		if (rx_vect1->ht.short_gi)
+			sinfo->rxrate.flags |= RATE_INFO_FLAGS_SHORT_GI;
+		sinfo->rxrate.mcs = rx_vect1->ht.mcs;
+		break;
+	case FORMATMOD_VHT:
+		sinfo->rxrate.flags = RATE_INFO_FLAGS_VHT_MCS;
+		if (rx_vect1->vht.short_gi)
+			sinfo->rxrate.flags |= RATE_INFO_FLAGS_SHORT_GI;
+		sinfo->rxrate.mcs = rx_vect1->vht.mcs;
+		break;
+	case FORMATMOD_HE_MU:
+		sinfo->rxrate.he_ru_alloc = rx_vect1->he.ru_size;
+		fallthrough;
+	case FORMATMOD_HE_SU:
+	case FORMATMOD_HE_ER:
+		sinfo->rxrate.flags = RATE_INFO_FLAGS_HE_MCS;
+		sinfo->rxrate.mcs = rx_vect1->he.mcs;
+		sinfo->rxrate.he_gi = rx_vect1->he.gi_type;
+		sinfo->rxrate.he_dcm = rx_vect1->he.dcm;
+		break;
+	default:
+		return -EINVAL;
+	}
+	sinfo->filled |=
+		(BIT_ULL(NL80211_STA_INFO_INACTIVE_TIME) |
+		 BIT_ULL(NL80211_STA_INFO_RX_BYTES64) | BIT_ULL(NL80211_STA_INFO_TX_BYTES64) |
+		 BIT_ULL(NL80211_STA_INFO_RX_PACKETS) | BIT_ULL(NL80211_STA_INFO_TX_PACKETS) |
+		 BIT_ULL(NL80211_STA_INFO_SIGNAL) | BIT_ULL(NL80211_STA_INFO_RX_BITRATE));
+	return 0;
+}
+
+/*
+ * @get_station: get station information for the station identified by @mac
+ */
+static int aicwf_cfg80211_get_station(struct wiphy *wiphy,
+				      struct wireless_dev *wdev,
+				      const u8 *mac,
+				      struct station_info *sinfo)
+{
+	struct net_device *dev = wdev->netdev;
+	struct aicwf_vif *vif = netdev_priv(dev);
+	struct aicwf_sta *sta = NULL;
+
+	if (vif->sta.ap && ether_addr_equal(vif->sta.ap->mac_addr, mac))
+		sta = vif->sta.ap;
+	if (sta) {
+		aicwf_convert_sta_flags((u32)atomic_read(&vif->drv_conn_state),
+					sinfo);
+		aicwf_fill_bss_param(sinfo, vif);
+		return aicwf_fill_station_info(sta, vif, sinfo);
+	}
+
+	return -ENOENT;
+}
+
+/*
+ * @dump_station: dump station callback -- resume dump at index @idx
+ */
+static int aicwf_cfg80211_dump_station(struct wiphy *wiphy,
+				       struct wireless_dev *wdev, int idx, u8 *mac,
+				       struct station_info *sinfo)
+{
+	struct net_device *dev = wdev->netdev;
+	struct aicwf_vif *aicwf_vif = netdev_priv(dev);
+	struct cfg80211_bss *bss = NULL;
+	const struct cfg80211_bss_ies *ies;
+	const u8 *tim = NULL;
+
+	if (idx == 0) {
+		bss = cfg80211_get_bss(wiphy, NULL, aicwf_vif->sta.bssid,
+				       aicwf_vif->sta.ssid, aicwf_vif->sta.ssid_len,
+				       dev->ieee80211_ptr->conn_bss_type,
+				       IEEE80211_PRIVACY_ANY);
+		if (bss) {
+			aicwf_vif->sta.capability = bss->capability;
+			aicwf_vif->sta.b_interval = bss->beacon_interval;
+			rcu_read_lock();
+			ies = rcu_dereference(bss->beacon_ies);
+			if (ies && ies->len > 0) {
+				tim = cfg80211_find_ie(WLAN_EID_TIM,
+						       ies->data, ies->len);
+				if (tim && tim[1] >= 2)
+					aicwf_vif->sta.dtim_peroid = *(tim + 3);
+			}
+			rcu_read_unlock();
+			cfg80211_put_bss(wiphy, bss);
+		}
+		memcpy(mac, aicwf_vif->sta.bssid, ETH_ALEN);
+		return aicwf_cfg80211_get_station(wiphy, wdev, mac, sinfo);
+	}
+	return -ENOENT;
+}
+
+static struct cfg80211_ops aicwf_cfg80211_ops = {
+	.add_virtual_intf = aicwf_cfg80211_add_iface,
+	.del_virtual_intf = aicwf_cfg80211_del_iface,
+	.change_virtual_intf = aicwf_cfg80211_change_iface,
+	.scan = aicwf_cfg80211_scan,
+	.connect = aicwf_cfg80211_connect,
+	.disconnect = aicwf_cfg80211_disconnect,
+	.add_key = aicwf_cfg80211_add_key,
+	.get_key = aicwf_cfg80211_get_key,
+	.del_key = aicwf_cfg80211_del_key,
+	.set_default_key = aicwf_cfg80211_set_default_key,
+	.set_default_mgmt_key = aicwf_cfg80211_set_default_mgmt_key,
+	.change_station = aicwf_cfg80211_change_station,
+	.mgmt_tx = aicwf_cfg80211_mgmt_tx,
+	.set_wiphy_params = aicwf_cfg80211_set_wiphy_params,
+	.set_txq_params = aicwf_cfg80211_set_txq_params,
+	.set_tx_power = aicwf_cfg80211_set_tx_power,
+	.get_station = aicwf_cfg80211_get_station,
+	.dump_station = aicwf_cfg80211_dump_station,
+	.remain_on_channel = aicwf_cfg80211_remain_on_channel,
+	.cancel_remain_on_channel = aicwf_cfg80211_cancel_remain_on_channel,
+	.dump_survey = aicwf_cfg80211_dump_survey,
+	.get_channel = aicwf_cfg80211_get_channel,
+	.update_ft_ies = aicwf_cfg80211_update_ft_ies,
+	.set_cqm_rssi_config = aicwf_cfg80211_set_cqm_rssi_config,
+	.external_auth = aicwf_cfg80211_external_auth,
+};
+
+/*
+ * Init/Exit functions
+ */
+static void aicwf_wdev_unregister(struct aicwf_hw *aicwf_hw)
+{
+	struct aicwf_vif *aicwf_vif, *tmp;
+
+	rtnl_lock();
+	/* ndo_stop still needs TX, RX and firmware confirmations. */
+	cfg80211_shutdown_all_interfaces(aicwf_hw->wiphy);
+	wiphy_lock(aicwf_hw->wiphy);
+	aicwf_sdio_quiesce(aicwf_hw->sdiodev);
+	aicwf_platform_off(aicwf_hw);
+	aicwf_cmd_mgr_deinit(aicwf_hw->cmd_mgr);
+	list_for_each_entry_safe(aicwf_vif, tmp, &aicwf_hw->vifs, list)
+		aicwf_cfg80211_del_iface(aicwf_hw->wiphy, &aicwf_vif->wdev);
+	wiphy_unlock(aicwf_hw->wiphy);
+	rtnl_unlock();
+}
+
+static void aicwf_set_vers(struct aicwf_hw *aicwf_hw)
+{
+	u32 vers = aicwf_hw->version_cfm.version_lmac;
+
+	snprintf(aicwf_hw->wiphy->fw_version, sizeof(aicwf_hw->wiphy->fw_version),
+		 "%d.%d.%d.%d", (vers & (0xff << 24)) >> 24,
+		 (vers & (0xff << 16)) >> 16, (vers & (0xff << 8)) >> 8,
+		 (vers & (0xff << 0)) >> 0);
+}
+
+static void aicwf_reg_notifier(struct wiphy *wiphy,
+			       struct regulatory_request *request)
+{
+	struct aicwf_hw *aicwf_hw = wiphy_priv(wiphy);
+	int ret;
+
+	/* cfg80211 has already applied the rules to this wiphy's channels. */
+	ret = aicwf_send_me_chan_config_req(aicwf_hw);
+	if (ret)
+		cfg80211_shutdown_all_interfaces(wiphy);
+}
+
+/*
+ *
+ */
+
+int aicwf_ic_system_init(struct aicwf_hw *aicwf_hw)
+{
+	u32 mem_addr;
+	struct dbg_mem_read_cfm rd_mem_addr_cfm;
+
+	mem_addr = 0x40500000;
+
+	if (aicwf_send_dbg_mem_read_req(aicwf_hw, mem_addr, &rd_mem_addr_cfm))
+		return -1;
+
+	aicwf_hw->chip_id = (u8)(rd_mem_addr_cfm.memdata >> 16);
+
+	if (aicwf_send_dbg_mem_read_req(aicwf_hw, 0x00000020, &rd_mem_addr_cfm)) {
+		dev_err(aicwf_hw->dev, "[0x00000020] rd fail\n");
+		return -1;
+	}
+	aicwf_hw->chip_sub_id = (u8)(rd_mem_addr_cfm.memdata);
+
+	dev_dbg(aicwf_hw->dev, "chip_id=%x, chip_sub_id=%x!!\n", aicwf_hw->chip_id,
+		aicwf_hw->chip_sub_id);
+
+	if (aicwf_platform_on(aicwf_hw))
+		return -1;
+	return 0;
+}
+
+int aicwf_ic_rf_init(struct aicwf_hw *aicwf_hw)
+{
+	struct mm_set_rf_calib_cfm cfm;
+	int ret = 0;
+
+	ret = aic_chip_set_rf_config(aicwf_hw, &cfm);
+	if (ret)
+		return -1;
+	return 0;
+}
+
+/**
+ * aicwf_task - Process the TX hardware queues
+ * @data: Driver private data passed to the tasklet
+ */
+static void aicwf_task(unsigned long data)
+{
+	struct aicwf_hw *aicwf_hw = (struct aicwf_hw *)data;
+
+	spin_lock_bh(&aicwf_hw->tx_lock);
+	aicwf_hwq_process_all(aicwf_hw);
+	spin_unlock_bh(&aicwf_hw->tx_lock);
+}
+
+static void aicwf_wakeup_sources_deinit(struct aicwf_hw *aicwf_hw)
+{
+	wakeup_source_unregister(aicwf_hw->ws_tx);
+	wakeup_source_unregister(aicwf_hw->ws_rx);
+	wakeup_source_unregister(aicwf_hw->ws_irqrx);
+	wakeup_source_unregister(aicwf_hw->ws_pwrctrl);
+	wakeup_source_unregister(aicwf_hw->ws_scan);
+	aicwf_hw->ws_tx = NULL;
+	aicwf_hw->ws_rx = NULL;
+	aicwf_hw->ws_irqrx = NULL;
+	aicwf_hw->ws_pwrctrl = NULL;
+	aicwf_hw->ws_scan = NULL;
+}
+
+static int aicwf_wakeup_sources_init(struct aicwf_hw *aicwf_hw)
+{
+	aicwf_hw->ws_tx = wakeup_source_register(aicwf_hw->dev, "aicwf-tx");
+	if (!aicwf_hw->ws_tx)
+		goto err;
+
+	aicwf_hw->ws_rx = wakeup_source_register(aicwf_hw->dev, "aicwf-rx");
+	if (!aicwf_hw->ws_rx)
+		goto err;
+
+	aicwf_hw->ws_irqrx = wakeup_source_register(aicwf_hw->dev, "aicwf-irq-rx");
+	if (!aicwf_hw->ws_irqrx)
+		goto err;
+
+	aicwf_hw->ws_pwrctrl = wakeup_source_register(aicwf_hw->dev, "aicwf-pwrctrl");
+	if (!aicwf_hw->ws_pwrctrl)
+		goto err;
+
+	aicwf_hw->ws_scan = wakeup_source_register(aicwf_hw->dev, "aicwf-scan");
+	if (aicwf_hw->ws_scan)
+		return 0;
+
+err:
+	aicwf_wakeup_sources_deinit(aicwf_hw);
+	return -ENOMEM;
+}
+
+int aicwf_cfg80211_init(struct aicwf_plat *aicwf_plat, void **platform_data)
+{
+	struct aicwf_hw *aicwf_hw;
+	int ret = 0;
+	struct wiphy *wiphy;
+	struct aicwf_vif *vif;
+	int i;
+	struct mm_get_fw_version_cfm fw_version = {};
+	size_t fw_version_len;
+	struct mm_get_mac_addr_cfm mac_addr_cfm __aligned(2) = {};
+	struct mm_set_stack_start_cfm set_start_cfm;
+
+	/* create a new wiphy for use with cfg80211 */
+	pr_debug("sizeof(struct aicwf_hw):%d\n",
+		 (int)sizeof(struct aicwf_hw));
+	wiphy = wiphy_new(&aicwf_cfg80211_ops, sizeof(struct aicwf_hw));
+
+	if (!wiphy) {
+		dev_err(aicwf_platform_get_dev(aicwf_plat),
+			"failed to create new wiphy\n");
+		ret = -ENOMEM;
+		goto err_out;
+	}
+
+	aicwf_hw = wiphy_priv(wiphy);
+	aicwf_hw->wiphy = wiphy;
+	aicwf_hw->plat = aicwf_plat;
+	aicwf_hw->dev = aicwf_platform_get_dev(aicwf_plat);
+	aicwf_hw->sdiodev = aicwf_plat->sdiodev;
+	aicwf_hw->chip_ops = aic_chip_ops_select(aicwf_hw->sdiodev->chipid);
+	aicwf_defrag_init(aicwf_hw);
+	aicwf_plat->sdiodev->aicwf_hw = aicwf_hw;
+	aicwf_hw->cmd_mgr = &aicwf_plat->sdiodev->cmd_mgr;
+	aicwf_hw->mod_params = &aicwf_mod_params;
+	aicwf_plat_userconfig_init(aicwf_hw);
+	aicwf_hw->tcp_pacing_shift = 7;
+	atomic_set(&aicwf_hw->scan_activity_held, 0);
+	spin_lock_init(&aicwf_hw->scan_lock);
+
+	INIT_LIST_HEAD(&aicwf_hw->vifs);
+	mutex_init(&aicwf_hw->reg_lock);
+	init_completion(&aicwf_hw->chan_config_complete);
+	aicwf_hw->tx_power_limit = S8_MAX;
+	mutex_init(&aicwf_hw->mutex);
+	spin_lock_init(&aicwf_hw->tx_lock);
+	spin_lock_init(&aicwf_hw->cb_lock);
+
+	tasklet_init(&aicwf_hw->task, aicwf_task, (unsigned long)aicwf_hw);
+
+	ret = aicwf_wakeup_sources_init(aicwf_hw);
+	if (ret)
+		goto err_cache;
+	ret = aicwf_init_aic(aicwf_hw);
+	if (ret)
+		goto err_cache;
+
+	ret = aicwf_bus_start(aicwf_hw->sdiodev->bus_if);
+	if (ret)
+		goto err_cache;
+
+	ret = aic_chip_fw_download(aicwf_hw);
+	if (ret)
+		goto err_cache;
+	ret = aicwf_sdio_fw_started(aicwf_hw->sdiodev);
+	if (ret)
+		goto err_cache;
+
+	/* set device pointer for wiphy */
+	set_wiphy_dev(wiphy, aicwf_hw->dev);
+
+	/* Create cache to allocate sw_txhdr */
+	aicwf_hw->sw_txhdr_cache = KMEM_CACHE(aicwf_sw_txhdr, 0);
+	if (!aicwf_hw->sw_txhdr_cache) {
+		wiphy_err(wiphy, "Cannot allocate cache for sw TX header\n");
+		ret = -ENOMEM;
+		goto err_cache;
+	}
+
+	aicwf_hw->vif_started = 0;
+
+	for (i = 0; i < NX_VIRT_DEV_MAX + NX_REMOTE_STA_MAX; i++)
+		aicwf_hw->avail_idx_map |= BIT_ULL(i);
+
+	aicwf_hwq_init(aicwf_hw);
+
+	for (i = 0; i < NX_NB_TXQ; i++)
+		aicwf_hw->txq[i].idx = TXQ_INACTIVE;
+
+	/*
+	 * Initialize RoC element pointer to NULL, indicate that RoC can be started
+	 */
+	aicwf_hw->roc_elem = NULL;
+
+	wiphy->mgmt_stypes = aicwf_default_mgmt_stypes;
+
+	/* init ic system */
+	ret = aicwf_ic_system_init(aicwf_hw);
+	if (ret)
+		goto err_lmac_reqs;
+
+	ret = aic_chip_set_stack_start(aicwf_hw, &set_start_cfm);
+	if (ret)
+		goto err_lmac_reqs;
+
+	pr_debug("is 5g support = %d, vendor_info = 0x%02X\n",
+		 set_start_cfm.is_5g_support, set_start_cfm.vendor_info);
+	aicwf_hw->band_5g_support = set_start_cfm.is_5g_support;
+	aicwf_hw->vendor_info = set_start_cfm.vendor_info;
+
+	ret = aicwf_send_get_fw_version_req(aicwf_hw, &fw_version);
+	if (ret)
+		goto err_lmac_reqs;
+	if (fw_version.fw_version_len > sizeof(fw_version.fw_version)) {
+		dev_err(aicwf_hw->dev, "invalid firmware version length: %u\n",
+			fw_version.fw_version_len);
+		ret = -EBADMSG;
+		goto err_lmac_reqs;
+	}
+	dev_info(aicwf_hw->dev, "firmware version: %.*s\n",
+		 (int)fw_version.fw_version_len, fw_version.fw_version);
+	fw_version_len = min_t(size_t, fw_version.fw_version_len,
+			       sizeof(wiphy->fw_version) - 1);
+	memcpy(wiphy->fw_version, fw_version.fw_version, fw_version_len);
+	wiphy->fw_version[fw_version_len] = '\0';
+	fw_version_len = min_t(size_t, fw_version.fw_version_len,
+			       sizeof(aicwf_hw->fw_version) - 1);
+	memcpy(aicwf_hw->fw_version, fw_version.fw_version, fw_version_len);
+	aicwf_hw->fw_version[fw_version_len] = '\0';
+
+	memcpy(aicwf_hw->he_capa, aicwf_he_capa, sizeof(aicwf_he_capa));
+	aicwf_hw->bands[NL80211_BAND_2GHZ] = aicwf_band_2ghz;
+	memcpy(aicwf_hw->channels_2ghz, aicwf_2ghz_channels,
+	       sizeof(aicwf_2ghz_channels));
+	aicwf_hw->bands[NL80211_BAND_2GHZ].channels = aicwf_hw->channels_2ghz;
+	ieee80211_set_sband_iftype_data(&aicwf_hw->bands[NL80211_BAND_2GHZ],
+					aicwf_hw->he_capa);
+	wiphy->bands[NL80211_BAND_2GHZ] = &aicwf_hw->bands[NL80211_BAND_2GHZ];
+	if (aicwf_hw->band_5g_support) {
+		aicwf_hw->bands[NL80211_BAND_5GHZ] = aicwf_band_5ghz;
+		memcpy(aicwf_hw->channels_5ghz, aicwf_5ghz_channels,
+		       sizeof(aicwf_5ghz_channels));
+		aicwf_hw->bands[NL80211_BAND_5GHZ].channels = aicwf_hw->channels_5ghz;
+		ieee80211_set_sband_iftype_data(&aicwf_hw->bands[NL80211_BAND_5GHZ],
+						aicwf_hw->he_capa);
+		wiphy->bands[NL80211_BAND_5GHZ] = &aicwf_hw->bands[NL80211_BAND_5GHZ];
+	}
+
+	wiphy->interface_modes = BIT(NL80211_IFTYPE_STATION);
+
+	wiphy->flags |= WIPHY_FLAG_HAS_REMAIN_ON_CHANNEL;
+
+	wiphy->max_remain_on_channel_duration = aicwf_hw->mod_params->roc_dur_max;
+	wiphy->features |= NL80211_FEATURE_SK_TX_STATUS |
+			   NL80211_FEATURE_VIF_TXPOWER;
+	wiphy->features |= NL80211_FEATURE_SAE;
+
+	wiphy->reg_notifier = aicwf_reg_notifier;
+	wiphy->signal_type = CFG80211_SIGNAL_TYPE_MBM;
+	aicwf_enable_wapi(aicwf_hw);
+	wiphy->cipher_suites = aicwf_cipher_suites;
+	wiphy->n_cipher_suites = ARRAY_SIZE(aicwf_cipher_suites);
+	aicwf_hw->ext_capa[0] = WLAN_EXT_CAPA1_EXT_CHANNEL_SWITCHING;
+	aicwf_hw->ext_capa[7] = WLAN_EXT_CAPA8_OPMODE_NOTIF;
+	wiphy->extended_capabilities = aicwf_hw->ext_capa;
+	wiphy->extended_capabilities_mask = aicwf_hw->ext_capa;
+	wiphy->extended_capabilities_len = ARRAY_SIZE(aicwf_hw->ext_capa);
+
+	/* init ic rf */
+	ret = aicwf_ic_rf_init(aicwf_hw);
+	if (ret)
+		goto err_lmac_reqs;
+
+	ret = aicwf_send_get_macaddr_req(aicwf_hw, &mac_addr_cfm);
+	if (ret)
+		goto err_lmac_reqs;
+
+	if (is_valid_ether_addr(mac_addr_cfm.mac_addr)) {
+		ether_addr_copy(wiphy->perm_addr, mac_addr_cfm.mac_addr);
+		dev_dbg(aicwf_hw->dev, "using EFUSE MAC address %pM\n",
+			wiphy->perm_addr);
+	} else {
+		eth_random_addr(wiphy->perm_addr);
+		dev_warn(aicwf_hw->dev,
+			 "invalid EFUSE MAC address, using random address %pM\n",
+			 wiphy->perm_addr);
+	}
+
+	/* Reset FW */
+	ret = aicwf_send_reset(aicwf_hw);
+	if (ret)
+		goto err_lmac_reqs;
+
+	ret = aicwf_send_version_req(aicwf_hw, &aicwf_hw->version_cfm);
+	if (ret)
+		goto err_lmac_reqs;
+	aicwf_set_vers(aicwf_hw);
+
+	ret = aicwf_handle_dynparams(aicwf_hw, aicwf_hw->wiphy);
+	if (ret)
+		goto err_lmac_reqs;
+
+	/* Set parameters to firmware */
+	ret = aicwf_send_me_config_req(aicwf_hw);
+	if (ret)
+		goto err_lmac_reqs;
+
+	ret = wiphy_register(wiphy);
+	if (ret) {
+		wiphy_err(wiphy, "Could not register wiphy device\n");
+		goto err_register_wiphy;
+	}
+
+	/* Do not expose an interface until the effective limits are confirmed. */
+	wiphy_lock(wiphy);
+	ret = aicwf_send_me_chan_config_req(aicwf_hw);
+	wiphy_unlock(wiphy);
+	if (ret)
+		goto err_add_interface;
+
+	*platform_data = aicwf_hw;
+
+	rtnl_lock();
+
+	/* Add an initial station interface */
+	vif = aicwf_interface_add(aicwf_hw, "wlan%d", NET_NAME_UNKNOWN,
+				  NL80211_IFTYPE_STATION, NULL);
+
+	rtnl_unlock();
+
+	if (!vif) {
+		wiphy_err(wiphy, "Failed to instantiate a network device\n");
+		ret = -ENOMEM;
+		goto err_add_interface;
+	}
+
+	pr_debug("new interface create %s\n", vif->ndev->name);
+
+	return 0;
+
+err_add_interface:
+	aicwf_wdev_unregister(aicwf_hw);
+	wiphy_unregister(aicwf_hw->wiphy);
+err_register_wiphy:
+err_lmac_reqs:
+err_cache:
+	aicwf_sdio_quiesce(aicwf_hw->sdiodev);
+	aicwf_platform_off(aicwf_hw);
+	aicwf_cmd_mgr_deinit(aicwf_hw->cmd_mgr);
+	aicwf_defrag_deinit(aicwf_hw);
+	kmem_cache_destroy(aicwf_hw->sw_txhdr_cache);
+	aicwf_wakeup_sources_deinit(aicwf_hw);
+	aicwf_plat->sdiodev->aicwf_hw = NULL;
+	wiphy_free(wiphy);
+err_out:
+	return ret;
+}
+
+void aicwf_cfg80211_deinit(struct aicwf_hw *aicwf_hw)
+{
+	struct mm_set_stack_start_cfm set_start_cfm;
+
+	if (aicwf_hw->sdiodev->bus_if->state != BUS_DOWN_ST)
+		aicwf_send_set_stack_start_req(aicwf_hw, 0, 0, 0, 0, &set_start_cfm);
+
+	aicwf_hw->fwlog_en = 0;
+
+	aicwf_wdev_unregister(aicwf_hw);
+	wiphy_unregister(aicwf_hw->wiphy);
+	aicwf_defrag_deinit(aicwf_hw);
+	kmem_cache_destroy(aicwf_hw->sw_txhdr_cache);
+	aicwf_wakeup_sources_deinit(aicwf_hw);
+	aicwf_hw->sdiodev->aicwf_hw = NULL;
+	wiphy_free(aicwf_hw->wiphy);
+}
+
+static int __init aicwf_mod_init(void)
+{
+	return aicwf_sdio_register();
+}
+
+static void __exit aicwf_mod_exit(void)
+{
+	aicwf_sdio_exit();
+}
+
+module_init(aicwf_mod_init);
+module_exit(aicwf_mod_exit);
+
+MODULE_DESCRIPTION(RW_DRV_DESCRIPTION);
+MODULE_AUTHOR(RW_DRV_COPYRIGHT " " RW_DRV_AUTHOR);
+MODULE_LICENSE("GPL");
diff --git a/drivers/net/wireless/aic/aic8800_fdrv/aicwf_mod_params.c b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_mod_params.c
new file mode 100644
index 000000000000..0b3ff4861adc
--- /dev/null
+++ b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_mod_params.c
@@ -0,0 +1,552 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ *
+ * Copyright (C) 2020 AIC semiconductor.
+ *
+ * Set driver configuration defaults
+ *
+ */
+#include <linux/rtnetlink.h>
+
+#include "hal_desc.h"
+#include "aicwf_defs.h"
+#include "aicwf_main.h"
+#include "aicwf_tx.h"
+
+#define COMMON_PARAM(name, default) .name = default,
+#define FULLMAC_PARAM(name, default) .name = default,
+
+struct aicwf_mod_params aicwf_mod_params = {
+	/* common parameters */
+	COMMON_PARAM(ht_on, true)
+	COMMON_PARAM(vht_on, true)
+	COMMON_PARAM(he_on, true)
+	COMMON_PARAM(mcs_map, IEEE80211_VHT_MCS_SUPPORT_0_9)
+	COMMON_PARAM(he_mcs_map, IEEE80211_HE_MCS_SUPPORT_0_11)
+	COMMON_PARAM(he_ul_on, false)
+	COMMON_PARAM(ldpc_on, true)
+	COMMON_PARAM(stbc_on, true)
+	COMMON_PARAM(gf_rx_on, false)
+	COMMON_PARAM(uapsd_timeout, 300)
+	COMMON_PARAM(sgi, true)
+	COMMON_PARAM(sgi80, false)
+	COMMON_PARAM(use_2040, 1)
+	COMMON_PARAM(nss, 1)
+	COMMON_PARAM(amsdu_rx_max, 2)
+	COMMON_PARAM(bfmee, true)
+	COMMON_PARAM(murx, true)
+	COMMON_PARAM(mutx, true)
+	COMMON_PARAM(use_80, false)
+	COMMON_PARAM(roc_dur_max, 500)
+	COMMON_PARAM(listen_itv, 0)
+	COMMON_PARAM(listen_bcmc, true)
+	COMMON_PARAM(lp_clk_ppm, 20)
+	COMMON_PARAM(ps_on, true)
+	COMMON_PARAM(tx_lft, AICWF_TX_LIFETIME_MS)
+	/* By default, only enable UAPSD for Voice queue (see */
+	/* IEEE80211_DEFAULT_UAPSD_QUEUE comment) */
+	COMMON_PARAM(uapsd_queues, IEEE80211_WMM_IE_STA_QOSINFO_AC_VO)
+	COMMON_PARAM(dpsm, false)
+
+	/* FULLMAC only parameters */
+	FULLMAC_PARAM(ant_div, true)
+};
+
+static const int mcs_map_to_rate[4][3] = {
+	[PHY_CHNL_BW_20][IEEE80211_VHT_MCS_SUPPORT_0_7] = 65,
+	[PHY_CHNL_BW_20][IEEE80211_VHT_MCS_SUPPORT_0_8] = 78,
+	[PHY_CHNL_BW_20][IEEE80211_VHT_MCS_SUPPORT_0_9] = 78,
+	[PHY_CHNL_BW_40][IEEE80211_VHT_MCS_SUPPORT_0_7] = 135,
+	[PHY_CHNL_BW_40][IEEE80211_VHT_MCS_SUPPORT_0_8] = 162,
+	[PHY_CHNL_BW_40][IEEE80211_VHT_MCS_SUPPORT_0_9] = 180,
+	[PHY_CHNL_BW_80][IEEE80211_VHT_MCS_SUPPORT_0_7] = 292,
+	[PHY_CHNL_BW_80][IEEE80211_VHT_MCS_SUPPORT_0_8] = 351,
+	[PHY_CHNL_BW_80][IEEE80211_VHT_MCS_SUPPORT_0_9] = 390,
+	[PHY_CHNL_BW_160][IEEE80211_VHT_MCS_SUPPORT_0_7] = 585,
+	[PHY_CHNL_BW_160][IEEE80211_VHT_MCS_SUPPORT_0_8] = 702,
+	[PHY_CHNL_BW_160][IEEE80211_VHT_MCS_SUPPORT_0_9] = 780,
+};
+
+#define MAX_VHT_RATE(map, nss, bw) (mcs_map_to_rate[bw][map] * (nss))
+
+static void aicwf_set_vht_capa(struct aicwf_hw *aicwf_hw, struct wiphy *wiphy)
+{
+	struct ieee80211_supported_band *band_5ghz =
+		wiphy->bands[NL80211_BAND_5GHZ];
+	struct ieee80211_supported_band *band_2ghz =
+		wiphy->bands[NL80211_BAND_2GHZ];
+
+	int i;
+	int nss = aicwf_hw->mod_params->nss;
+	int mcs_map;
+	int mcs_map_max;
+	int bw_max;
+
+	if (!aicwf_hw->mod_params->vht_on)
+		return;
+
+	band_2ghz->vht_cap.vht_supported = true;
+	if (aicwf_hw->mod_params->sgi80)
+		band_2ghz->vht_cap.cap |= IEEE80211_VHT_CAP_SHORT_GI_80;
+	if (aicwf_hw->mod_params->stbc_on)
+		band_2ghz->vht_cap.cap |= IEEE80211_VHT_CAP_RXSTBC_1;
+	if (aicwf_hw->mod_params->ldpc_on)
+		band_2ghz->vht_cap.cap |= IEEE80211_VHT_CAP_RXLDPC;
+	if (aicwf_hw->mod_params->bfmee) {
+		band_2ghz->vht_cap.cap |= IEEE80211_VHT_CAP_SU_BEAMFORMEE_CAPABLE;
+		band_2ghz->vht_cap.cap |= 3 << IEEE80211_VHT_CAP_BEAMFORMEE_STS_SHIFT;
+	}
+	if (nss > 1)
+		band_2ghz->vht_cap.cap |= IEEE80211_VHT_CAP_TXSTBC;
+
+	/* Update the AMSDU max RX size (not shifted as located at offset 0 of the */
+	/* VHT cap) */
+	band_2ghz->vht_cap.cap |= aicwf_hw->mod_params->amsdu_rx_max;
+
+	if (aicwf_hw->mod_params->murx)
+		band_2ghz->vht_cap.cap |= IEEE80211_VHT_CAP_MU_BEAMFORMEE_CAPABLE;
+	if (aicwf_hw->mod_params->mutx)
+		band_2ghz->vht_cap.cap |= IEEE80211_VHT_CAP_MU_BEAMFORMER_CAPABLE;
+
+	/* Build VHT MCS maps from the configured stream count and bandwidth. */
+	/* Get max supported BW */
+	if (aicwf_hw->mod_params->use_80)
+		bw_max = PHY_CHNL_BW_80;
+	else if (aicwf_hw->mod_params->use_2040)
+		bw_max = PHY_CHNL_BW_40;
+	else
+		bw_max = PHY_CHNL_BW_20;
+
+	/* Check if MCS map should be limited to MCS0_8 due to the standard. Indeed */
+	/* in BW20, MCS9 is not supported in 1 and 2 SS */
+	if (aicwf_hw->mod_params->use_2040)
+		mcs_map_max = IEEE80211_VHT_MCS_SUPPORT_0_9;
+	else
+		mcs_map_max = IEEE80211_VHT_MCS_SUPPORT_0_8;
+
+	mcs_map = min_t(int, aicwf_hw->mod_params->mcs_map, mcs_map_max);
+
+	nss = min_t(int, nss, 16);
+
+	band_2ghz->vht_cap.vht_mcs.rx_mcs_map = cpu_to_le16(0);
+	for (i = 0; i < nss; i++) {
+		band_2ghz->vht_cap.vht_mcs.rx_mcs_map |=
+			cpu_to_le16(mcs_map << (i * 2));
+		band_2ghz->vht_cap.vht_mcs.rx_highest =
+			cpu_to_le16(MAX_VHT_RATE(mcs_map, nss, bw_max));
+		mcs_map = IEEE80211_VHT_MCS_SUPPORT_0_7;
+	}
+	for (; i < 8; i++) {
+		band_2ghz->vht_cap.vht_mcs.rx_mcs_map |=
+			cpu_to_le16(IEEE80211_VHT_MCS_NOT_SUPPORTED << (i * 2));
+	}
+
+	mcs_map = min_t(int, aicwf_hw->mod_params->mcs_map, mcs_map_max);
+	band_2ghz->vht_cap.vht_mcs.tx_mcs_map = cpu_to_le16(0);
+	for (i = 0; i < nss; i++) {
+		band_2ghz->vht_cap.vht_mcs.tx_mcs_map |=
+			cpu_to_le16(mcs_map << (i * 2));
+		band_2ghz->vht_cap.vht_mcs.tx_highest =
+			cpu_to_le16(MAX_VHT_RATE(mcs_map, nss, bw_max));
+		mcs_map = min_t(int, aicwf_hw->mod_params->mcs_map,
+				IEEE80211_VHT_MCS_SUPPORT_0_8);
+	}
+	for (; i < 8; i++) {
+		band_2ghz->vht_cap.vht_mcs.tx_mcs_map |=
+			cpu_to_le16(IEEE80211_VHT_MCS_NOT_SUPPORTED << (i * 2));
+	}
+
+	if (!aicwf_hw->mod_params->use_80)
+		band_2ghz->vht_cap.cap &= ~IEEE80211_VHT_CAP_SHORT_GI_80;
+
+	if (aicwf_hw->band_5g_support) {
+		band_5ghz->vht_cap.vht_supported = true;
+		if (aicwf_hw->mod_params->sgi80)
+			band_5ghz->vht_cap.cap |= IEEE80211_VHT_CAP_SHORT_GI_80;
+		if (aicwf_hw->mod_params->stbc_on)
+			band_5ghz->vht_cap.cap |= IEEE80211_VHT_CAP_RXSTBC_1;
+		if (aicwf_hw->mod_params->ldpc_on)
+			band_5ghz->vht_cap.cap |= IEEE80211_VHT_CAP_RXLDPC;
+		if (aicwf_hw->mod_params->bfmee) {
+			band_5ghz->vht_cap.cap |= IEEE80211_VHT_CAP_SU_BEAMFORMEE_CAPABLE;
+			band_5ghz->vht_cap.cap |= 3 << IEEE80211_VHT_CAP_BEAMFORMEE_STS_SHIFT;
+		}
+		if (nss > 1)
+			band_5ghz->vht_cap.cap |= IEEE80211_VHT_CAP_TXSTBC;
+
+		/* Update the AMSDU max RX size (not shifted as located at offset 0 of */
+		/* the VHT cap) */
+		band_5ghz->vht_cap.cap |= aicwf_hw->mod_params->amsdu_rx_max;
+
+		if (aicwf_hw->mod_params->murx)
+			band_5ghz->vht_cap.cap |= IEEE80211_VHT_CAP_MU_BEAMFORMEE_CAPABLE;
+		if (aicwf_hw->mod_params->mutx)
+			band_5ghz->vht_cap.cap |= IEEE80211_VHT_CAP_MU_BEAMFORMER_CAPABLE;
+
+		/* Build VHT MCS maps from the configured stream count and bandwidth. */
+		/* Get max supported BW */
+		if (aicwf_hw->mod_params->use_80)
+			bw_max = PHY_CHNL_BW_80;
+		else if (aicwf_hw->mod_params->use_2040)
+			bw_max = PHY_CHNL_BW_40;
+		else
+			bw_max = PHY_CHNL_BW_20;
+
+		/* Check if MCS map should be limited to MCS0_8 due to the standard. */
+		/* Indeed in BW20, MCS9 is not supported in 1 and 2 SS */
+		if (aicwf_hw->mod_params->use_2040)
+			mcs_map_max = IEEE80211_VHT_MCS_SUPPORT_0_9;
+		else
+			mcs_map_max = IEEE80211_VHT_MCS_SUPPORT_0_8;
+
+		mcs_map = min_t(int, aicwf_hw->mod_params->mcs_map, mcs_map_max);
+		band_5ghz->vht_cap.vht_mcs.rx_mcs_map = cpu_to_le16(0);
+		for (i = 0; i < nss; i++) {
+			band_5ghz->vht_cap.vht_mcs.rx_mcs_map |=
+				cpu_to_le16(mcs_map << (i * 2));
+			band_5ghz->vht_cap.vht_mcs.rx_highest =
+				cpu_to_le16(MAX_VHT_RATE(mcs_map, nss, bw_max));
+			mcs_map = IEEE80211_VHT_MCS_SUPPORT_0_7;
+		}
+		for (; i < 8; i++) {
+			band_5ghz->vht_cap.vht_mcs.rx_mcs_map |=
+				cpu_to_le16(IEEE80211_VHT_MCS_NOT_SUPPORTED << (i * 2));
+		}
+
+		mcs_map = min_t(int, aicwf_hw->mod_params->mcs_map, mcs_map_max);
+		band_5ghz->vht_cap.vht_mcs.tx_mcs_map = cpu_to_le16(0);
+		for (i = 0; i < nss; i++) {
+			band_5ghz->vht_cap.vht_mcs.tx_mcs_map |=
+				cpu_to_le16(mcs_map << (i * 2));
+			band_5ghz->vht_cap.vht_mcs.tx_highest =
+				cpu_to_le16(MAX_VHT_RATE(mcs_map, nss, bw_max));
+			mcs_map = min_t(int, aicwf_hw->mod_params->mcs_map,
+					IEEE80211_VHT_MCS_SUPPORT_0_8);
+		}
+		for (; i < 8; i++) {
+			band_5ghz->vht_cap.vht_mcs.tx_mcs_map |=
+				cpu_to_le16(IEEE80211_VHT_MCS_NOT_SUPPORTED << (i * 2));
+		}
+
+		if (!aicwf_hw->mod_params->use_80)
+			band_5ghz->vht_cap.cap &= ~IEEE80211_VHT_CAP_SHORT_GI_80;
+	}
+}
+
+static void aicwf_set_ht_capa(struct aicwf_hw *aicwf_hw, struct wiphy *wiphy)
+{
+	struct ieee80211_supported_band *band_5ghz =
+		wiphy->bands[NL80211_BAND_5GHZ];
+	struct ieee80211_supported_band *band_2ghz =
+		wiphy->bands[NL80211_BAND_2GHZ];
+	int i;
+	int nss = aicwf_hw->mod_params->nss;
+
+	if (!aicwf_hw->mod_params->ht_on) {
+		band_2ghz->ht_cap.ht_supported = false;
+		if (aicwf_hw->band_5g_support)
+			band_5ghz->ht_cap.ht_supported = false;
+		return;
+	}
+
+	if (aicwf_hw->mod_params->stbc_on)
+		band_2ghz->ht_cap.cap |= 1 << IEEE80211_HT_CAP_RX_STBC_SHIFT;
+	if (aicwf_hw->mod_params->ldpc_on)
+		band_2ghz->ht_cap.cap |= IEEE80211_HT_CAP_LDPC_CODING;
+	if (aicwf_hw->mod_params->use_2040) {
+		band_2ghz->ht_cap.mcs.rx_mask[4] = 0x1; /* MCS32 */
+		band_2ghz->ht_cap.cap |= IEEE80211_HT_CAP_SUP_WIDTH_20_40;
+		band_2ghz->ht_cap.mcs.rx_highest = cpu_to_le16(135 * nss);
+	} else {
+		band_2ghz->ht_cap.mcs.rx_highest = cpu_to_le16(65 * nss);
+	}
+	if (nss > 1)
+		band_2ghz->ht_cap.cap |= IEEE80211_HT_CAP_TX_STBC;
+
+	/* Update the AMSDU max RX size */
+	if (aicwf_hw->mod_params->amsdu_rx_max)
+		band_2ghz->ht_cap.cap |= IEEE80211_HT_CAP_MAX_AMSDU;
+
+	if (aicwf_hw->mod_params->sgi) {
+		band_2ghz->ht_cap.cap |= IEEE80211_HT_CAP_SGI_20;
+		if (aicwf_hw->mod_params->use_2040) {
+			band_2ghz->ht_cap.cap |= IEEE80211_HT_CAP_SGI_40;
+			band_2ghz->ht_cap.mcs.rx_highest = cpu_to_le16(150 * nss);
+		} else {
+			band_2ghz->ht_cap.mcs.rx_highest = cpu_to_le16(72 * nss);
+		}
+	}
+	if (aicwf_hw->mod_params->gf_rx_on)
+		band_2ghz->ht_cap.cap |= IEEE80211_HT_CAP_GRN_FLD;
+
+	nss = min_t(int, nss, IEEE80211_HT_MCS_MASK_LEN);
+
+	for (i = 0; i < nss; i++)
+		band_2ghz->ht_cap.mcs.rx_mask[i] = 0xFF;
+
+	if (aicwf_hw->band_5g_support)
+		band_5ghz->ht_cap = band_2ghz->ht_cap;
+}
+
+static void aicwf_set_he_capa(struct aicwf_hw *aicwf_hw, struct wiphy *wiphy)
+{
+	struct ieee80211_supported_band *band_5ghz =
+		wiphy->bands[NL80211_BAND_5GHZ];
+	struct ieee80211_supported_band *band_2ghz =
+		wiphy->bands[NL80211_BAND_2GHZ];
+	int i;
+	int nss = aicwf_hw->mod_params->nss;
+	struct ieee80211_sta_he_cap *he_cap;
+	int mcs_map;
+
+	if (!aicwf_hw->mod_params->he_on) {
+		band_2ghz->iftype_data = NULL;
+		band_2ghz->n_iftype_data = 0;
+
+		if (aicwf_hw->band_5g_support) {
+			band_5ghz->iftype_data = NULL;
+			band_5ghz->n_iftype_data = 0;
+		}
+		return;
+	}
+	he_cap = &aicwf_hw->he_capa[0].he_cap;
+	he_cap->has_he = true;
+	he_cap->he_cap_elem.mac_cap_info[2] |= IEEE80211_HE_MAC_CAP2_ALL_ACK;
+
+	if (aicwf_hw->mod_params->use_2040) {
+		he_cap->he_cap_elem.phy_cap_info[0] |=
+			IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_40MHZ_IN_2G;
+		he_cap->ppe_thres[0] |= 0x10;
+	}
+	if (aicwf_hw->mod_params->use_80) {
+		he_cap->ppe_thres[0] |= 0x20;
+		he_cap->ppe_thres[2] |= 0xc0;
+		he_cap->ppe_thres[3] |= 0x07;
+	}
+	he_cap->he_cap_elem.phy_cap_info[0] |=
+		IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_40MHZ_80MHZ_IN_5G;
+	if (aicwf_hw->mod_params->ldpc_on) {
+		he_cap->he_cap_elem.phy_cap_info[1] |=
+			IEEE80211_HE_PHY_CAP1_LDPC_CODING_IN_PAYLOAD;
+	} else {
+		/* If no LDPC is supported, we have to limit to MCS0_9, as LDPC is */
+		/* mandatory for MCS 10 and 11 */
+		aicwf_hw->mod_params->he_mcs_map = min_t(int, aicwf_hw->mod_params->mcs_map,
+							 IEEE80211_HE_MCS_SUPPORT_0_9);
+	}
+	he_cap->he_cap_elem.phy_cap_info[1] |=
+		IEEE80211_HE_PHY_CAP1_HE_LTF_AND_GI_FOR_HE_PPDUS_0_8US |
+		IEEE80211_HE_PHY_CAP1_MIDAMBLE_RX_TX_MAX_NSTS;
+
+	he_cap->he_cap_elem.phy_cap_info[2] |=
+		IEEE80211_HE_PHY_CAP2_MIDAMBLE_RX_TX_MAX_NSTS |
+		IEEE80211_HE_PHY_CAP2_NDP_4x_LTF_AND_3_2US |
+		IEEE80211_HE_PHY_CAP2_DOPPLER_RX;
+	if (aicwf_hw->mod_params->stbc_on)
+		he_cap->he_cap_elem.phy_cap_info[2] |=
+			IEEE80211_HE_PHY_CAP2_STBC_RX_UNDER_80MHZ;
+
+	he_cap->he_cap_elem.phy_cap_info[3] |=
+		IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_RX_16_QAM |
+		IEEE80211_HE_PHY_CAP3_DCM_MAX_RX_NSS_1 |
+		IEEE80211_HE_PHY_CAP3_RX_PARTIAL_BW_SU_IN_20MHZ_MU;
+
+	if (aicwf_hw->mod_params->bfmee) {
+		he_cap->he_cap_elem.phy_cap_info[4] |=
+			IEEE80211_HE_PHY_CAP4_SU_BEAMFORMEE;
+		he_cap->he_cap_elem.phy_cap_info[4] |=
+			IEEE80211_HE_PHY_CAP4_BEAMFORMEE_MAX_STS_UNDER_80MHZ_4;
+	}
+	he_cap->he_cap_elem.phy_cap_info[5] |=
+		IEEE80211_HE_PHY_CAP5_NG16_SU_FEEDBACK |
+		IEEE80211_HE_PHY_CAP5_NG16_MU_FEEDBACK;
+	he_cap->he_cap_elem.phy_cap_info[6] |=
+		IEEE80211_HE_PHY_CAP6_CODEBOOK_SIZE_42_SU |
+		IEEE80211_HE_PHY_CAP6_CODEBOOK_SIZE_75_MU |
+		IEEE80211_HE_PHY_CAP6_TRIG_SU_BEAMFORMING_FB |
+		IEEE80211_HE_PHY_CAP6_TRIG_MU_BEAMFORMING_PARTIAL_BW_FB |
+		IEEE80211_HE_PHY_CAP6_PPE_THRESHOLD_PRESENT |
+		IEEE80211_HE_PHY_CAP6_PARTIAL_BANDWIDTH_DL_MUMIMO;
+	he_cap->he_cap_elem.phy_cap_info[7] |=
+		IEEE80211_HE_PHY_CAP7_HE_SU_MU_PPDU_4XLTF_AND_08_US_GI;
+	he_cap->he_cap_elem.phy_cap_info[8] |=
+		IEEE80211_HE_PHY_CAP8_20MHZ_IN_40MHZ_HE_PPDU_IN_2G;
+	he_cap->he_cap_elem.phy_cap_info[9] |=
+		IEEE80211_HE_PHY_CAP9_RX_FULL_BW_SU_USING_MU_WITH_COMP_SIGB |
+		IEEE80211_HE_PHY_CAP9_RX_FULL_BW_SU_USING_MU_WITH_NON_COMP_SIGB;
+
+	mcs_map = aicwf_hw->mod_params->he_mcs_map;
+
+	memset(&he_cap->he_mcs_nss_supp, 0, sizeof(he_cap->he_mcs_nss_supp));
+
+	nss = min_t(int, nss, 16);
+
+	for (i = 0; i < nss; i++) {
+		__le16 unsup_for_ss =
+			cpu_to_le16(IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2));
+		he_cap->he_mcs_nss_supp.rx_mcs_80 |= cpu_to_le16(mcs_map << (i * 2));
+		he_cap->he_mcs_nss_supp.rx_mcs_160 |= unsup_for_ss;
+		he_cap->he_mcs_nss_supp.rx_mcs_80p80 |= unsup_for_ss;
+		mcs_map = IEEE80211_HE_MCS_SUPPORT_0_7;
+	}
+	for (; i < 8; i++) {
+		__le16 unsup_for_ss =
+			cpu_to_le16(IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2));
+		he_cap->he_mcs_nss_supp.rx_mcs_80 |= unsup_for_ss;
+		he_cap->he_mcs_nss_supp.rx_mcs_160 |= unsup_for_ss;
+		he_cap->he_mcs_nss_supp.rx_mcs_80p80 |= unsup_for_ss;
+	}
+	mcs_map = aicwf_hw->mod_params->he_mcs_map;
+	for (i = 0; i < nss; i++) {
+		__le16 unsup_for_ss =
+			cpu_to_le16(IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2));
+		he_cap->he_mcs_nss_supp.tx_mcs_80 |= cpu_to_le16(mcs_map << (i * 2));
+		he_cap->he_mcs_nss_supp.tx_mcs_160 |= unsup_for_ss;
+		he_cap->he_mcs_nss_supp.tx_mcs_80p80 |= unsup_for_ss;
+		mcs_map = min_t(int, aicwf_hw->mod_params->he_mcs_map,
+				IEEE80211_HE_MCS_SUPPORT_0_7);
+	}
+	for (; i < 8; i++) {
+		__le16 unsup_for_ss =
+			cpu_to_le16(IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2));
+		he_cap->he_mcs_nss_supp.tx_mcs_80 |= unsup_for_ss;
+		he_cap->he_mcs_nss_supp.tx_mcs_160 |= unsup_for_ss;
+		he_cap->he_mcs_nss_supp.tx_mcs_80p80 |= unsup_for_ss;
+	}
+
+	if (aicwf_hw->band_5g_support) {
+		he_cap = &aicwf_hw->he_capa[0].he_cap;
+		he_cap->has_he = true;
+		he_cap->he_cap_elem.mac_cap_info[2] |= IEEE80211_HE_MAC_CAP2_ALL_ACK;
+		if (aicwf_hw->mod_params->use_2040) {
+			he_cap->he_cap_elem.phy_cap_info[0] |=
+				IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_40MHZ_IN_2G;
+			he_cap->ppe_thres[0] |= 0x10;
+		}
+		if (aicwf_hw->mod_params->use_80) {
+			he_cap->ppe_thres[0] |= 0x20;
+			he_cap->ppe_thres[2] |= 0xc0;
+			he_cap->ppe_thres[3] |= 0x07;
+		}
+
+		he_cap->he_cap_elem.phy_cap_info[0] |=
+			IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_40MHZ_80MHZ_IN_5G;
+
+		if (aicwf_hw->mod_params->ldpc_on) {
+			he_cap->he_cap_elem.phy_cap_info[1] |=
+				IEEE80211_HE_PHY_CAP1_LDPC_CODING_IN_PAYLOAD;
+		} else {
+			/* If no LDPC is supported, we have to limit to MCS0_9, as LDPC is */
+			/* mandatory for MCS 10 and 11 */
+			aicwf_hw->mod_params->he_mcs_map = min_t(int, aicwf_hw->mod_params->mcs_map,
+								 IEEE80211_HE_MCS_SUPPORT_0_9);
+		}
+		he_cap->he_cap_elem.phy_cap_info[1] |=
+			IEEE80211_HE_PHY_CAP1_HE_LTF_AND_GI_FOR_HE_PPDUS_0_8US |
+			IEEE80211_HE_PHY_CAP1_MIDAMBLE_RX_TX_MAX_NSTS;
+		he_cap->he_cap_elem.phy_cap_info[2] |=
+			IEEE80211_HE_PHY_CAP2_MIDAMBLE_RX_TX_MAX_NSTS |
+			IEEE80211_HE_PHY_CAP2_NDP_4x_LTF_AND_3_2US |
+			IEEE80211_HE_PHY_CAP2_DOPPLER_RX;
+		if (aicwf_hw->mod_params->stbc_on)
+			he_cap->he_cap_elem.phy_cap_info[2] |=
+				IEEE80211_HE_PHY_CAP2_STBC_RX_UNDER_80MHZ;
+		he_cap->he_cap_elem.phy_cap_info[3] |=
+			IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_RX_16_QAM |
+			IEEE80211_HE_PHY_CAP3_DCM_MAX_RX_NSS_1 |
+			IEEE80211_HE_PHY_CAP3_RX_PARTIAL_BW_SU_IN_20MHZ_MU;
+		if (aicwf_hw->mod_params->bfmee) {
+			he_cap->he_cap_elem.phy_cap_info[4] |=
+				IEEE80211_HE_PHY_CAP4_SU_BEAMFORMEE;
+			he_cap->he_cap_elem.phy_cap_info[4] |=
+				IEEE80211_HE_PHY_CAP4_BEAMFORMEE_MAX_STS_UNDER_80MHZ_4;
+		}
+		he_cap->he_cap_elem.phy_cap_info[5] |=
+			IEEE80211_HE_PHY_CAP5_NG16_SU_FEEDBACK |
+			IEEE80211_HE_PHY_CAP5_NG16_MU_FEEDBACK;
+		he_cap->he_cap_elem.phy_cap_info[6] |=
+			IEEE80211_HE_PHY_CAP6_CODEBOOK_SIZE_42_SU |
+			IEEE80211_HE_PHY_CAP6_CODEBOOK_SIZE_75_MU |
+			IEEE80211_HE_PHY_CAP6_TRIG_SU_BEAMFORMING_FB |
+			IEEE80211_HE_PHY_CAP6_TRIG_MU_BEAMFORMING_PARTIAL_BW_FB |
+			IEEE80211_HE_PHY_CAP6_PPE_THRESHOLD_PRESENT |
+			IEEE80211_HE_PHY_CAP6_PARTIAL_BANDWIDTH_DL_MUMIMO;
+
+		he_cap->he_cap_elem.phy_cap_info[7] |=
+			IEEE80211_HE_PHY_CAP7_HE_SU_MU_PPDU_4XLTF_AND_08_US_GI;
+		he_cap->he_cap_elem.phy_cap_info[8] |=
+			IEEE80211_HE_PHY_CAP8_20MHZ_IN_40MHZ_HE_PPDU_IN_2G;
+		he_cap->he_cap_elem.phy_cap_info[9] |=
+			IEEE80211_HE_PHY_CAP9_RX_FULL_BW_SU_USING_MU_WITH_COMP_SIGB |
+			IEEE80211_HE_PHY_CAP9_RX_FULL_BW_SU_USING_MU_WITH_NON_COMP_SIGB;
+
+		mcs_map = aicwf_hw->mod_params->he_mcs_map;
+
+		memset(&he_cap->he_mcs_nss_supp, 0, sizeof(he_cap->he_mcs_nss_supp));
+		for (i = 0; i < nss; i++) {
+			__le16 unsup_for_ss =
+				cpu_to_le16(IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2));
+			he_cap->he_mcs_nss_supp.rx_mcs_80 |=
+				cpu_to_le16(mcs_map << (i * 2));
+			he_cap->he_mcs_nss_supp.rx_mcs_160 |= unsup_for_ss;
+			he_cap->he_mcs_nss_supp.rx_mcs_80p80 |= unsup_for_ss;
+			mcs_map = IEEE80211_HE_MCS_SUPPORT_0_7;
+		}
+		for (; i < 8; i++) {
+			__le16 unsup_for_ss =
+				cpu_to_le16(IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2));
+			he_cap->he_mcs_nss_supp.rx_mcs_80 |= unsup_for_ss;
+			he_cap->he_mcs_nss_supp.rx_mcs_160 |= unsup_for_ss;
+			he_cap->he_mcs_nss_supp.rx_mcs_80p80 |= unsup_for_ss;
+		}
+		mcs_map = aicwf_hw->mod_params->he_mcs_map;
+		for (i = 0; i < nss; i++) {
+			__le16 unsup_for_ss =
+				cpu_to_le16(IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2));
+			he_cap->he_mcs_nss_supp.tx_mcs_80 |=
+				cpu_to_le16(mcs_map << (i * 2));
+			he_cap->he_mcs_nss_supp.tx_mcs_160 |= unsup_for_ss;
+			he_cap->he_mcs_nss_supp.tx_mcs_80p80 |= unsup_for_ss;
+			mcs_map = min_t(int, aicwf_hw->mod_params->he_mcs_map,
+					IEEE80211_HE_MCS_SUPPORT_0_7);
+		}
+		for (; i < 8; i++) {
+			__le16 unsup_for_ss =
+				cpu_to_le16(IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2));
+			he_cap->he_mcs_nss_supp.tx_mcs_80 |= unsup_for_ss;
+			he_cap->he_mcs_nss_supp.tx_mcs_160 |= unsup_for_ss;
+			he_cap->he_mcs_nss_supp.tx_mcs_80p80 |= unsup_for_ss;
+		}
+	}
+}
+
+static void aicwf_set_wiphy_params(struct aicwf_hw *aicwf_hw, struct wiphy *wiphy)
+{
+	/* FULLMAC specific parameters */
+	wiphy->flags |= WIPHY_FLAG_REPORTS_OBSS;
+	wiphy->max_scan_ssids = SCAN_SSID_MAX;
+	wiphy->max_scan_ie_len = SCANU_MAX_IE_LEN;
+
+	if (aicwf_hw->mod_params->ps_on)
+		wiphy->flags |= WIPHY_FLAG_PS_ON_BY_DEFAULT;
+	else
+		wiphy->flags &= ~WIPHY_FLAG_PS_ON_BY_DEFAULT;
+}
+
+int aicwf_handle_dynparams(struct aicwf_hw *aicwf_hw, struct wiphy *wiphy)
+{
+	/* Set chip capabilities */
+	aic_chip_init_capa(aicwf_hw);
+	/* Set wiphy parameters */
+	aicwf_set_wiphy_params(aicwf_hw, wiphy);
+	/* Set VHT capabilities */
+	aicwf_set_vht_capa(aicwf_hw, wiphy);
+	/* Set HE capabilities */
+	aicwf_set_he_capa(aicwf_hw, wiphy);
+	/* Set HT capabilities */
+	aicwf_set_ht_capa(aicwf_hw, wiphy);
+	/* Set RF specific parameters (shall be done last as it might change some
+	 * capabilities previously set)
+	 */
+	return 0;
+}
diff --git a/drivers/net/wireless/aic/aic8800_fdrv/aicwf_rx.c b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_rx.c
new file mode 100644
index 000000000000..aff5f7d3718f
--- /dev/null
+++ b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_rx.c
@@ -0,0 +1,1533 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ *
+ * Copyright (C) 2020 AIC semiconductor.
+ *
+ * RX handle
+ *
+ */
+
+#include <linux/etherdevice.h>
+#include <linux/ieee80211.h>
+
+#include "aicwf_txrxif.h"
+#include "aicwf_config.h"
+#include "aicwf_defs.h"
+#include "aicwf_rx.h"
+#include "aicwf_tx.h"
+#include "aicwf_msg_tx.h"
+#include <linux/ip.h>
+#include <linux/udp.h>
+#include <net/ip.h>
+
+const u16 tx_legrates_lut_rate[AICWF_LEGACY_RATE_COUNT] = {
+	10, 20, 55, 110, 60, 90, 120, 180, 240, 360, 480, 540,
+};
+
+const struct aicwf_legrate legrates_lut[] = {
+	[0] = {.idx = 0, .rate = 10},    [1] = {.idx = 1, .rate = 20},
+	[2] = {.idx = 2, .rate = 55},    [3] = {.idx = 3, .rate = 110},
+	[4] = {.idx = -1, .rate = 0},    [5] = {.idx = -1, .rate = 0},
+	[6] = {.idx = -1, .rate = 0},    [7] = {.idx = -1, .rate = 0},
+	[8] = {.idx = 10, .rate = 480},  [9] = {.idx = 8, .rate = 240},
+	[10] = {.idx = 6, .rate = 120},  [11] = {.idx = 4, .rate = 60},
+	[12] = {.idx = 11, .rate = 540}, [13] = {.idx = 9, .rate = 360},
+	[14] = {.idx = 7, .rate = 180},  [15] = {.idx = 5, .rate = 90},
+};
+
+/**
+ * aicwf_rx_get_vif - Return pointer to the destination vif
+ *
+ * @aicwf_hw: main driver data
+ * @vif_idx: vif index present in rx descriptor
+ *
+ * Select the vif that should receive this frame. Returns NULL if the
+ * destination vif is not active or vif is not specified in the descriptor.
+ *
+ * Return: The active destination VIF, or %NULL if none was selected.
+ */
+static struct aicwf_vif *aicwf_rx_get_vif(struct aicwf_hw *aicwf_hw,
+					  int vif_idx)
+{
+	struct aicwf_vif *aicwf_vif = NULL;
+
+	if (vif_idx >= 0 && vif_idx < NX_VIRT_DEV_MAX) {
+		aicwf_vif = aicwf_hw->vif_table[vif_idx];
+
+		if (!aicwf_vif) {
+			dev_err(aicwf_hw->dev, "aicwf_hw->vif_table[%d] NULL\n",
+				vif_idx);
+			return NULL;
+		} else if (!aicwf_vif->up) {
+			dev_err(aicwf_hw->dev, "aicwf_hw->vif_table[%d] is down\n", vif_idx);
+			return NULL;
+		}
+	}
+
+	return aicwf_vif;
+}
+
+/**
+ * aicwf_rx_vector_convert - Convert a legacy RX vector into a new RX vector
+ * format
+ *
+ * @aicwf_hw: main driver data.
+ * @rx_vect1: Rx vector 1 descriptor of the received frame.
+ * @rx_vect2: Rx vector 2 descriptor of the received frame.
+ */
+static void aicwf_rx_vector_convert(struct aicwf_hw *aicwf_hw,
+				    struct rx_vector_1 *rx_vect1,
+				    struct rx_vector_2 *rx_vect2)
+{
+	struct rx_vector_1_old rx_vect1_leg;
+	struct rx_vector_2_old rx_vect2_leg;
+	u32 phy_vers = aicwf_hw->version_cfm.version_phy_2;
+
+	/* Check if we need to do the conversion. Only if old modem is used */
+	if (__MDM_MAJOR_VERSION(phy_vers) > 0) {
+		rx_vect1->rssi1 = rx_vect1->rssi_leg;
+		return;
+	}
+	/* Copy the received vector locally */
+	memcpy(&rx_vect1_leg, rx_vect1, sizeof(struct rx_vector_1_old));
+
+	/* Reset it */
+	memset(rx_vect1, 0, sizeof(struct rx_vector_1));
+
+	/* Perform the conversion */
+	rx_vect1->format_mod = rx_vect1_leg.format_mod;
+	rx_vect1->ch_bw = rx_vect1_leg.ch_bw;
+	rx_vect1->antenna_set = rx_vect1_leg.antenna_set;
+	rx_vect1->leg_length = rx_vect1_leg.leg_length;
+	rx_vect1->leg_rate = rx_vect1_leg.leg_rate;
+	rx_vect1->rssi1 = rx_vect1_leg.rssi1;
+
+	switch (rx_vect1->format_mod) {
+	case FORMATMOD_NON_HT:
+	case FORMATMOD_NON_HT_DUP_OFDM:
+		rx_vect1->leg.lsig_valid = rx_vect1_leg.lsig_valid;
+		rx_vect1->leg.chn_bw_in_non_ht = rx_vect1_leg.num_extn_ss;
+		rx_vect1->leg.dyn_bw_in_non_ht = rx_vect1_leg.dyn_bw;
+		break;
+	case FORMATMOD_HT_MF:
+	case FORMATMOD_HT_GF:
+		rx_vect1->ht.aggregation = rx_vect1_leg.aggregation;
+		rx_vect1->ht.fec = rx_vect1_leg.fec_coding;
+		rx_vect1->ht.lsig_valid = rx_vect1_leg.lsig_valid;
+		rx_vect1->ht.length = rx_vect1_leg.ht_length;
+		rx_vect1->ht.mcs = rx_vect1_leg.mcs;
+		rx_vect1->ht.num_extn_ss = rx_vect1_leg.num_extn_ss;
+		rx_vect1->ht.short_gi = rx_vect1_leg.short_gi;
+		rx_vect1->ht.smoothing = rx_vect1_leg.smoothing;
+		rx_vect1->ht.sounding = rx_vect1_leg.sounding;
+		rx_vect1->ht.stbc = rx_vect1_leg.stbc;
+		break;
+	case FORMATMOD_VHT:
+		rx_vect1->vht.beamformed = !rx_vect1_leg.smoothing;
+		rx_vect1->vht.fec = rx_vect1_leg.fec_coding;
+		rx_vect1->vht.length = rx_vect1_leg.ht_length | rx_vect1_leg._ht_length	<< 8;
+		rx_vect1->vht.mcs = rx_vect1_leg.mcs & 0x0F;
+		rx_vect1->vht.nss =
+			rx_vect1_leg.stbc ? rx_vect1_leg.n_sts / 2 : rx_vect1_leg.n_sts;
+		rx_vect1->vht.doze_not_allowed = rx_vect1_leg.doze_not_allowed;
+		rx_vect1->vht.short_gi = rx_vect1_leg.short_gi;
+		rx_vect1->vht.sounding = rx_vect1_leg.sounding;
+		rx_vect1->vht.stbc = rx_vect1_leg.stbc;
+		rx_vect1->vht.group_id = rx_vect1_leg.group_id;
+		rx_vect1->vht.partial_aid = rx_vect1_leg.partial_aid;
+		rx_vect1->vht.first_user = rx_vect1_leg.first_user;
+		break;
+	}
+
+	if (!rx_vect2)
+		return;
+
+	/* Copy the received vector 2 locally */
+	memcpy(&rx_vect2_leg, rx_vect2, sizeof(struct rx_vector_2_old));
+
+	/* Reset it */
+	memset(rx_vect2, 0, sizeof(struct rx_vector_2));
+
+	rx_vect2->rcpi1 = rx_vect2_leg.rcpi;
+	rx_vect2->rcpi2 = rx_vect2_leg.rcpi;
+	rx_vect2->rcpi3 = rx_vect2_leg.rcpi;
+	rx_vect2->rcpi4 = rx_vect2_leg.rcpi;
+
+	rx_vect2->evm1 = rx_vect2_leg.evm1;
+	rx_vect2->evm2 = rx_vect2_leg.evm2;
+	rx_vect2->evm3 = rx_vect2_leg.evm3;
+	rx_vect2->evm4 = rx_vect2_leg.evm4;
+}
+
+/**
+ * aicwf_rx_statistic - save some statistics about received frames
+ *
+ * @aicwf_hw: main driver data.
+ * @hw_rxhdr: Rx Hardware descriptor of the received frame.
+ * @sta: STA that sent the frame.
+ */
+static void aicwf_rx_statistic(struct aicwf_hw *aicwf_hw,
+			       struct hw_rxhdr *hw_rxhdr, struct aicwf_sta *sta)
+{
+	struct aicwf_stats *stats = &aicwf_hw->stats;
+	struct aicwf_rx_rate_stats *rate_stats = &sta->stats.rx_rate;
+	struct rx_vector_1 *rxvect = &hw_rxhdr->hwvect.rx_vect1;
+	int mpdu, ampdu, mpdu_prev, rate_idx;
+
+	/* save complete hwvect */
+	sta->stats.last_rx = hw_rxhdr->hwvect;
+
+	/* update ampdu rx stats */
+	mpdu = hw_rxhdr->hwvect.mpdu_cnt;
+	ampdu = hw_rxhdr->hwvect.ampdu_cnt;
+	mpdu_prev = stats->ampdus_rx_map[ampdu];
+
+	if (mpdu_prev < mpdu)
+		stats->ampdus_rx_miss += mpdu - mpdu_prev - 1;
+	else
+		stats->ampdus_rx[mpdu_prev]++;
+	stats->ampdus_rx_map[ampdu] = mpdu;
+
+	/* update rx rate statistic */
+	if (!rate_stats->size)
+		return;
+
+	if (rxvect->format_mod > FORMATMOD_NON_HT_DUP_OFDM) {
+		int mcs;
+		int bw = rxvect->ch_bw;
+		int sgi;
+		int nss;
+
+		switch (rxvect->format_mod) {
+		case FORMATMOD_HT_MF:
+		case FORMATMOD_HT_GF:
+			mcs = rxvect->ht.mcs % 8;
+			nss = rxvect->ht.mcs / 8;
+			sgi = rxvect->ht.short_gi;
+			rate_idx = N_CCK + N_OFDM + nss * 32 + mcs * 4 + bw * 2 + sgi;
+			break;
+		case FORMATMOD_VHT:
+			mcs = rxvect->vht.mcs;
+			nss = rxvect->vht.nss;
+			sgi = rxvect->vht.short_gi;
+			rate_idx =
+				N_CCK + N_OFDM + N_HT + nss * 80 + mcs * 8 + bw * 2 + sgi;
+			break;
+		case FORMATMOD_HE_SU:
+			mcs = rxvect->he.mcs;
+			nss = rxvect->he.nss;
+			sgi = rxvect->he.gi_type;
+			rate_idx = N_CCK + N_OFDM + N_HT + N_VHT + nss * 144 + mcs * 12 +
+					   bw * 3 + sgi;
+			break;
+		default:
+			mcs = rxvect->he.mcs;
+			nss = rxvect->he.nss;
+			sgi = rxvect->he.gi_type;
+			rate_idx = N_CCK + N_OFDM + N_HT + N_VHT + N_HE_SU + nss * 216 +
+					   mcs * 18 + rxvect->he.ru_size * 3 + sgi;
+			break;
+		}
+	} else {
+		int idx = legrates_lut[rxvect->leg_rate].idx;
+
+		if (idx < 4)
+			rate_idx = idx * 2 + rxvect->pre_type;
+		else
+			rate_idx = N_CCK + idx - 4;
+	}
+	if (rate_idx >= 0 && rate_idx < rate_stats->size) {
+		if (!rate_stats->table[rate_idx])
+			rate_stats->rate_cnt++;
+		rate_stats->table[rate_idx]++;
+		rate_stats->cpt++;
+	} else {
+		wiphy_err(aicwf_hw->wiphy, "RX: Invalid index conversion => %d/%d\n",
+			  rate_idx, rate_stats->size);
+	}
+}
+
+bool aicwf_rx_data_skb(struct aicwf_hw *aicwf_hw, struct aicwf_vif *aicwf_vif,
+		       struct sk_buff *skb, struct hw_rxhdr *rxhdr)
+{
+	struct sk_buff_head list;
+	struct sk_buff *rx_skb;
+	bool amsdu = rxhdr->flags_is_amsdu;
+
+	skb->dev = aicwf_vif->ndev;
+
+	__skb_queue_head_init(&list);
+
+	if (amsdu) {
+		aicwf_rxdata_process_amsdu
+			(aicwf_hw, skb, rxhdr->flags_vif_idx,
+			&list); /* rxhdr not used below since skb free! */
+	} else {
+		aicwf_hw->stats.amsdus_rx[0]++;
+		__skb_queue_head(&list, skb);
+	}
+
+	if (skb_queue_empty(&list))
+		return true;
+
+	while (!skb_queue_empty(&list)) {
+		rx_skb = __skb_dequeue(&list);
+
+		/* Update statistics */
+		aicwf_vif->net_stats.rx_packets++;
+		aicwf_vif->net_stats.rx_bytes += rx_skb->len;
+
+		rx_skb->protocol = eth_type_trans(rx_skb, aicwf_vif->ndev);
+		if (AICWF_VIF_TYPE(aicwf_vif) == NL80211_IFTYPE_STATION)
+			arpoffload_proc(rx_skb, aicwf_vif);
+		memset(rx_skb->cb, 0, sizeof(rx_skb->cb));
+
+		local_bh_disable();
+		netif_receive_skb(rx_skb);
+		local_bh_enable();
+
+		aicwf_hw->stats.last_rx = jiffies;
+	}
+
+	return true;
+}
+
+/*
+ * aicwf_rx_mgmt - Process one 802.11 management frame
+ *
+ * @aicwf_hw: main driver data
+ * @aicwf_vif: vif to upload the buffer to
+ * @skb: skb received
+ * @rxhdr: HW rx descriptor
+ *
+ * Forward the management frame to a given interface.
+ */
+static void aicwf_rx_mgmt(struct aicwf_hw *aicwf_hw, struct aicwf_vif *aicwf_vif,
+			  struct sk_buff *skb, struct hw_rxhdr *hw_rxhdr)
+{
+	struct ieee80211_mgmt *mgmt = (struct ieee80211_mgmt *)skb->data;
+	struct rx_vector_1 *rxvect = &hw_rxhdr->hwvect.rx_vect1;
+
+	if (ieee80211_is_mgmt(mgmt->frame_control) &&
+	    (skb->len <= 24 || skb->len > 768)) {
+		dev_dbg(aicwf_hw->dev, "mgmt err\n");
+		return;
+	}
+	if (ieee80211_is_beacon(mgmt->frame_control)) {
+		if (skb->len < offsetof(struct ieee80211_mgmt, u.beacon.variable))
+			return;
+		cfg80211_report_obss_beacon(aicwf_hw->wiphy, skb->data, skb->len,
+					    hw_rxhdr->phy_info.phy_prim20_freq,
+					    rxvect->rssi1);
+	} else if (skb->len >= offsetofend(struct ieee80211_mgmt, u.deauth.reason_code) &&
+		   (ieee80211_is_deauth(mgmt->frame_control) ||
+				ieee80211_is_disassoc(mgmt->frame_control)) &&
+				   (le16_to_cpu(mgmt->u.deauth.reason_code) ==
+					WLAN_REASON_CLASS2_FRAME_FROM_NONAUTH_STA ||
+					le16_to_cpu(mgmt->u.deauth.reason_code) ==
+					WLAN_REASON_CLASS3_FRAME_FROM_NONASSOC_STA)) {
+		cfg80211_rx_unprot_mlme_mgmt(aicwf_vif->ndev, skb->data, skb->len);
+	} else if ((AICWF_VIF_TYPE(aicwf_vif) == NL80211_IFTYPE_STATION) &&
+			   (ieee80211_is_action(mgmt->frame_control) &&
+				(mgmt->u.action.category == 6))) {
+		struct cfg80211_ft_event_params ft_event;
+
+		ft_event.target_ap = (uint8_t *)&mgmt->u.action + ETH_ALEN + 2;
+		ft_event.ies = (uint8_t *)&mgmt->u.action + ETH_ALEN * 2 + 2;
+		if (skb->len < ft_event.ies - (uint8_t *)mgmt)
+			return;
+		ft_event.ies_len = skb->len - (ft_event.ies - (uint8_t *)mgmt);
+		ft_event.ric_ies = NULL;
+		ft_event.ric_ies_len = 0;
+		cfg80211_ft_event(aicwf_vif->ndev, &ft_event);
+	} else {
+		cfg80211_rx_mgmt(&aicwf_vif->wdev, hw_rxhdr->phy_info.phy_prim20_freq,
+				 rxvect->rssi1, skb->data, skb->len, 0);
+	}
+}
+
+/*
+ * aicwf_rx_mgmt_any - Process one 802.11 management frame
+ *
+ * @aicwf_hw: main driver data
+ * @skb: skb received
+ * @rxhdr: HW rx descriptor
+ *
+ * Process the management frame and free the corresponding skb.
+ * If vif is not specified in the rx descriptor, the frame is uploaded
+ * on all active vifs.
+ */
+static void aicwf_rx_mgmt_any(struct aicwf_hw *aicwf_hw, struct sk_buff *skb,
+			      struct hw_rxhdr *hw_rxhdr)
+{
+	struct aicwf_vif *aicwf_vif;
+	int vif_idx = hw_rxhdr->flags_vif_idx;
+
+	if (vif_idx == AICWF_INVALID_VIF) {
+		list_for_each_entry(aicwf_vif, &aicwf_hw->vifs, list) {
+			if (!aicwf_vif->up)
+				continue;
+			aicwf_rx_mgmt(aicwf_hw, aicwf_vif, skb, hw_rxhdr);
+		}
+	} else {
+		aicwf_vif = aicwf_rx_get_vif(aicwf_hw, vif_idx);
+		if (aicwf_vif)
+			aicwf_rx_mgmt(aicwf_hw, aicwf_vif, skb, hw_rxhdr);
+	}
+
+	dev_kfree_skb(skb);
+}
+
+static void handle_dhcp_ack(u8 *option, u16 offset, struct dhcpinfo *dhcph,
+			    struct aicwf_vif *aicwf_vif)
+{
+	if (option[offset] == DHCP_OPTION_MESSAGE_TYPE &&
+	    option[offset + 2] == DHCP_ACK) {
+		struct aicwf_hw *aicwf_hw = aicwf_vif->aicwf_hw;
+
+		if (aicwf_hw)
+			dev_dbg(aicwf_hw->dev, "paired=%x, should=%x\n",
+				aicwf_vif->sta.paired_cipher_type,
+				WLAN_CIPHER_SUITE_CCMP);
+
+		if (aicwf_vif->sta.paired_cipher_type == WLAN_CIPHER_SUITE_CCMP ||
+		    aicwf_vif->sta.paired_cipher_type == WLAN_CIPHER_SUITE_AES_CMAC ||
+		    (aicwf_vif->sta.group_cipher_type == 0xff &&
+		     aicwf_vif->sta.paired_cipher_type == 0xff)) {
+			aicwf_send_arpoffload_en_req(aicwf_vif->aicwf_hw, aicwf_vif,
+						     dhcph->yiaddr, 1);
+		} else {
+			aicwf_send_arpoffload_en_req(aicwf_vif->aicwf_hw, aicwf_vif,
+						     dhcph->yiaddr, 0);
+		}
+	}
+}
+
+void arpoffload_proc(struct sk_buff *skb, struct aicwf_vif *aicwf_vif)
+{
+	struct iphdr *iphead;
+	struct udphdr *udph;
+	struct dhcpinfo *dhcph;
+	unsigned int ip_len, ip_hdr_len, udp_len, length, offset = 0;
+	u8 *option;
+
+	if (skb->protocol != htons(ETH_P_IP) ||
+	    !pskb_may_pull(skb, sizeof(*iphead)))
+		return;
+
+	iphead = (struct iphdr *)skb->data;
+	if (iphead->version != 4 || iphead->ihl < 5 ||
+	    iphead->protocol != IPPROTO_UDP || ip_is_fragment(iphead))
+		return;
+
+	ip_hdr_len = iphead->ihl * 4;
+	ip_len = ntohs(iphead->tot_len);
+	if (ip_len > skb->len || ip_len < ip_hdr_len + sizeof(*udph) ||
+	    !pskb_may_pull(skb, ip_hdr_len + sizeof(*udph)))
+		return;
+
+	udph = (struct udphdr *)(skb->data + ip_hdr_len);
+	udp_len = ntohs(udph->len);
+	if (udph->source != htons(SERVER_PORT) ||
+	    udph->dest != htons(CLIENT_PORT) ||
+	    udp_len > ip_len - ip_hdr_len ||
+	    udp_len < sizeof(*udph) + offsetof(struct dhcpinfo, options) ||
+	    !pskb_may_pull(skb, ip_hdr_len + udp_len))
+		return;
+
+	dhcph = (struct dhcpinfo *)(skb->data + ip_hdr_len + sizeof(*udph));
+	if (dhcph->cookie != htonl(DHCP_MAGIC) || dhcph->op != 2 ||
+	    memcmp(dhcph->chaddr, aicwf_vif->ndev->dev_addr, ETH_ALEN))
+		return;
+
+	length = udp_len - sizeof(*udph) - offsetof(struct dhcpinfo, options);
+	option = (u8 *)dhcph + offsetof(struct dhcpinfo, options);
+	while (offset < length) {
+		u8 code = option[offset];
+		u8 option_len;
+
+		if (code == DHCP_OPTION_END)
+			break;
+		if (!code) { /* DHCP padding is a single byte. */
+			offset++;
+			continue;
+		}
+		if (length - offset < 2)
+			break;
+		option_len = option[offset + 1];
+		if (option_len > length - offset - 2)
+			break;
+		if (code == DHCP_OPTION_MESSAGE_TYPE && option_len == 1)
+			handle_dhcp_ack(option, offset, dhcph, aicwf_vif);
+		offset += 2 + option_len;
+	}
+}
+
+void reord_rxframe_free(spinlock_t *lock, struct list_head *q,
+			struct list_head *list)
+{
+	spin_lock_bh(lock);
+	list_add(list, q);
+	spin_unlock_bh(lock);
+}
+
+struct recv_msdu *reord_rxframe_alloc(spinlock_t *lock, struct list_head *q)
+{
+	struct recv_msdu *rxframe;
+
+	spin_lock_bh(lock);
+	if (list_empty(q)) {
+		spin_unlock_bh(lock);
+		return NULL;
+	}
+	rxframe = list_entry(q->next, struct recv_msdu, rxframe_list);
+	list_del_init(q->next);
+	spin_unlock_bh(lock);
+	return rxframe;
+}
+
+struct reord_ctrl_info *reord_init_sta(struct aicwf_rx_priv *rx_priv,
+				       const u8 *mac_addr)
+{
+	u8 i = 0;
+	struct reord_ctrl *preorder_ctrl = NULL;
+	struct reord_ctrl_info *reord_info;
+	struct aicwf_bus *bus_if = rx_priv->sdiodev->bus_if;
+
+	if (bus_if->state == BUS_DOWN_ST || !rx_priv) {
+		dev_err(bus_if->dev, "bad stat!\n");
+		return NULL;
+	}
+
+	pr_debug("%pM\n", mac_addr);
+	reord_info = kmalloc_obj(*reord_info, GFP_ATOMIC);
+	if (!reord_info)
+		return NULL;
+
+	memcpy(reord_info->mac_addr, mac_addr, ETH_ALEN);
+	for (i = 0; i < 8; i++) {
+		preorder_ctrl = &reord_info->preorder_ctrl[i];
+		preorder_ctrl->enable = true;
+		preorder_ctrl->ind_sn = 0xffff;
+		preorder_ctrl->wsize_b = AICWF_REORDER_WINSIZE;
+		preorder_ctrl->rx_priv = rx_priv;
+		INIT_LIST_HEAD(&preorder_ctrl->reord_list);
+		spin_lock_init(&preorder_ctrl->reord_list_lock);
+		timer_setup(&preorder_ctrl->reord_timer, reord_timeout_handler, 0);
+		INIT_WORK(&preorder_ctrl->reord_timer_work, reord_timeout_worker);
+	}
+
+	return reord_info;
+}
+
+int reord_flush_tid(struct aicwf_rx_priv *rx_priv, struct sk_buff *skb, u8 tid)
+{
+	struct reord_ctrl_info *reord_info;
+	struct reord_ctrl *preorder_ctrl;
+	struct aicwf_vif *aicwf_vif = (struct aicwf_vif *)rx_priv->aicwf_vif;
+	struct ethhdr *eh = (struct ethhdr *)(skb->data);
+	u8 *mac;
+	u8 found = 0;
+	struct list_head *phead, *plist;
+	struct recv_msdu *prframe;
+
+	if (!aicwf_vif || skb->len < ETH_HLEN ||
+	    tid >= ARRAY_SIZE(reord_info->preorder_ctrl))
+		return -EINVAL;
+
+	if (aicwf_vif->wdev.iftype == NL80211_IFTYPE_STATION) {
+		mac = eh->h_dest;
+	} else {
+		struct aicwf_hw *aicwf_hw = aicwf_vif->aicwf_hw;
+
+		if (aicwf_hw)
+			dev_err(aicwf_hw->dev, "error mode:%d!\n", aicwf_vif->wdev.iftype);
+		return -1;
+	}
+
+	mutex_lock(&rx_priv->stas_reord_mutex);
+	list_for_each_entry(reord_info, &rx_priv->stas_reord_list, list) {
+		if (!memcmp(mac, reord_info->mac_addr, ETH_ALEN)) {
+			found = 1;
+			preorder_ctrl = &reord_info->preorder_ctrl[tid];
+			break;
+		}
+	}
+	if (!found)
+		goto out;
+
+	if (!preorder_ctrl->enable)
+		goto out;
+	spin_lock_bh(&preorder_ctrl->reord_list_lock);
+	phead = &preorder_ctrl->reord_list;
+	while (1) {
+		if (list_empty(phead))
+			break;
+		plist = phead->next;
+		prframe = list_entry(plist, struct recv_msdu, reord_pending_list);
+		list_del_init(&prframe->reord_pending_list);
+		reord_single_frame_ind(rx_priv, prframe);
+	}
+
+	pr_debug("flush:tid=%d", tid);
+	preorder_ctrl->enable = false;
+	spin_unlock_bh(&preorder_ctrl->reord_list_lock);
+	timer_delete_sync(&preorder_ctrl->reord_timer);
+	cancel_work_sync(&preorder_ctrl->reord_timer_work);
+
+out:
+	mutex_unlock(&rx_priv->stas_reord_mutex);
+	return 0;
+}
+
+void reord_deinit_sta(struct aicwf_rx_priv *rx_priv,
+		      struct reord_ctrl_info *reord_info)
+{
+	u8 i = 0;
+	struct reord_ctrl *preorder_ctrl = NULL;
+
+	if (!rx_priv) {
+		pr_err("bad rx_priv!\n");
+		return;
+	}
+
+	list_del_init(&reord_info->list);
+
+	for (i = 0; i < 8; i++) {
+		struct recv_msdu *req, *next;
+
+		preorder_ctrl = &reord_info->preorder_ctrl[i];
+		timer_shutdown_sync(&preorder_ctrl->reord_timer);
+		cancel_work_sync(&preorder_ctrl->reord_timer_work);
+		spin_lock_bh(&preorder_ctrl->reord_list_lock);
+		preorder_ctrl->enable = false;
+		list_for_each_entry_safe(req, next, &preorder_ctrl->reord_list,
+					 reord_pending_list) {
+			list_del_init(&req->reord_pending_list);
+			if (req->pkt)
+				dev_kfree_skb(req->pkt);
+			req->pkt = NULL;
+			reord_rxframe_free(&rx_priv->freeq_lock,
+					   &rx_priv->rxframes_freequeue,
+					   &req->rxframe_list);
+		}
+		spin_unlock_bh(&preorder_ctrl->reord_list_lock);
+	}
+	kfree(reord_info);
+}
+
+int reord_single_frame_ind(struct aicwf_rx_priv *rx_priv,
+			   struct recv_msdu *prframe)
+{
+	struct list_head *rxframes_freequeue = NULL;
+	struct sk_buff *skb = NULL;
+	struct aicwf_vif *aicwf_vif = (struct aicwf_vif *)rx_priv->aicwf_vif;
+	struct sk_buff_head list;
+	struct sk_buff *rx_skb;
+
+	rxframes_freequeue = &rx_priv->rxframes_freequeue;
+	skb = prframe->pkt;
+
+	if (!skb) {
+		struct aicwf_hw *aicwf_hw = aicwf_vif->aicwf_hw;
+
+		if (aicwf_hw)
+			dev_err(aicwf_hw->dev, "skb is NULL\n");
+		return -1;
+	}
+
+	if (!prframe->forward) {
+		dev_kfree_skb(skb);
+		prframe->pkt = NULL;
+		reord_rxframe_free(&rx_priv->freeq_lock, rxframes_freequeue,
+				   &prframe->rxframe_list);
+		return 0;
+	}
+
+	__skb_queue_head_init(&list);
+	if (prframe->is_amsdu) {
+		aicwf_rxdata_process_amsdu
+			(aicwf_vif->aicwf_hw, skb, aicwf_vif->vif_index,
+			 &list); /* rxhdr not used below since skb free! */
+	} else {
+		__skb_queue_head(&list, skb);
+	}
+
+	while (!skb_queue_empty(&list)) {
+		rx_skb = __skb_dequeue(&list);
+
+		aicwf_vif->net_stats.rx_packets++;
+		aicwf_vif->net_stats.rx_bytes += rx_skb->len;
+
+		rx_skb->dev = aicwf_vif->ndev;
+		rx_skb->protocol = eth_type_trans(rx_skb, aicwf_vif->ndev);
+
+		if (AICWF_VIF_TYPE(aicwf_vif) == NL80211_IFTYPE_STATION)
+			arpoffload_proc(rx_skb, aicwf_vif);
+		memset(rx_skb->cb, 0, sizeof(rx_skb->cb));
+
+		local_bh_disable();
+		netif_receive_skb(rx_skb);
+		local_bh_enable();
+	}
+
+	prframe->pkt = NULL;
+	reord_rxframe_free(&rx_priv->freeq_lock, rxframes_freequeue,
+			   &prframe->rxframe_list);
+
+	return 0;
+}
+
+bool reord_rxframes_process(struct aicwf_rx_priv *rx_priv,
+			    struct reord_ctrl *preorder_ctrl, int bforced)
+{
+	struct list_head *phead, *plist;
+	struct recv_msdu *prframe;
+	bool b_pkt_in_buf = false;
+
+	if (bforced) {
+		phead = &preorder_ctrl->reord_list;
+		if (list_empty(phead))
+			return false;
+
+		plist = phead->next;
+		prframe = list_entry(plist, struct recv_msdu, reord_pending_list);
+		preorder_ctrl->ind_sn = prframe->seq_num;
+	}
+
+	phead = &preorder_ctrl->reord_list;
+	if (list_empty(phead))
+		return b_pkt_in_buf;
+
+	list_for_each_entry(prframe, phead, reord_pending_list)	{
+		if (!SN_LESS(preorder_ctrl->ind_sn, prframe->seq_num)) {
+			if (SN_EQUAL(preorder_ctrl->ind_sn, prframe->seq_num))
+				preorder_ctrl->ind_sn = (preorder_ctrl->ind_sn + 1) & 0xFFF;
+		} else {
+			b_pkt_in_buf = true;
+			break;
+		}
+	}
+
+	return b_pkt_in_buf;
+}
+
+void reord_rxframes_ind(struct aicwf_rx_priv *rx_priv,
+			struct reord_ctrl *preorder_ctrl)
+{
+	struct list_head *phead, *plist;
+	struct recv_msdu *prframe;
+
+	phead = &preorder_ctrl->reord_list;
+	while (1) {
+		if (list_empty(phead))
+			break;
+
+		plist = phead->next;
+		prframe = list_entry(plist, struct recv_msdu, reord_pending_list);
+
+		if (!SN_LESS(preorder_ctrl->ind_sn, prframe->seq_num)) {
+			list_del_init(&prframe->reord_pending_list);
+			reord_single_frame_ind(rx_priv, prframe);
+		} else {
+			break;
+		}
+	}
+}
+
+void reord_timeout_handler(struct timer_list *t)
+{
+	struct reord_ctrl *preorder_ctrl = timer_container_of(preorder_ctrl, t, reord_timer);
+
+	if (!work_pending(&preorder_ctrl->reord_timer_work))
+		schedule_work(&preorder_ctrl->reord_timer_work);
+}
+
+void reord_timeout_worker(struct work_struct *work)
+{
+	struct reord_ctrl *preorder_ctrl =
+		container_of(work, struct reord_ctrl, reord_timer_work);
+	struct aicwf_rx_priv *rx_priv = preorder_ctrl->rx_priv;
+
+	spin_lock_bh(&preorder_ctrl->reord_list_lock);
+	if (reord_rxframes_process(rx_priv, preorder_ctrl, true) == true) {
+		mod_timer(&preorder_ctrl->reord_timer,
+			  jiffies + msecs_to_jiffies(REORDER_UPDATE_TIME));
+	}
+
+	reord_rxframes_ind(rx_priv, preorder_ctrl);
+	spin_unlock_bh(&preorder_ctrl->reord_list_lock);
+}
+
+int reord_process_unit(struct aicwf_rx_priv *rx_priv, struct sk_buff *skb,
+		       u16 seq_num, u8 tid, u8 forward, u8 is_amsdu)
+{
+	int ret = 0;
+	u8 *mac;
+	struct recv_msdu *pframe;
+	struct reord_ctrl *preorder_ctrl;
+	struct reord_ctrl_info *reord_info;
+	struct aicwf_vif *aicwf_vif = (struct aicwf_vif *)rx_priv->aicwf_vif;
+	struct ethhdr *eh = (struct ethhdr *)(skb->data);
+	u8 is_mcast;
+
+	if (!aicwf_vif || skb->len <= ETH_HLEN ||
+	    tid >= ARRAY_SIZE(reord_info->preorder_ctrl)) {
+		dev_kfree_skb(skb);
+		return -1;
+	}
+
+	is_mcast = is_multicast_ether_addr(eh->h_dest);
+
+	pframe =
+		reord_rxframe_alloc(&rx_priv->freeq_lock, &rx_priv->rxframes_freequeue);
+	if (!pframe) {
+		dev_kfree_skb(skb);
+		return -1;
+	}
+
+	INIT_LIST_HEAD(&pframe->reord_pending_list);
+	pframe->seq_num = seq_num;
+	pframe->tid = tid;
+	pframe->rx_data = skb->data;
+	pframe->pkt = skb;
+	pframe->forward = forward;
+	pframe->is_amsdu = is_amsdu;
+
+	if ((ntohs(eh->h_proto) == ETH_P_PAE) || is_mcast)
+		return reord_single_frame_ind(rx_priv, pframe);
+
+	if (aicwf_vif->wdev.iftype == NL80211_IFTYPE_STATION) {
+		mac = eh->h_dest;
+	} else {
+		ret = -1;
+		goto fail;
+	}
+
+	mutex_lock(&rx_priv->stas_reord_mutex);
+	list_for_each_entry(reord_info, &rx_priv->stas_reord_list, list) {
+		if (!memcmp(mac, reord_info->mac_addr, ETH_ALEN)) {
+			preorder_ctrl = &reord_info->preorder_ctrl[pframe->tid];
+			break;
+		}
+	}
+
+	if (&reord_info->list == &rx_priv->stas_reord_list) {
+		reord_info = reord_init_sta(rx_priv, mac);
+		if (!reord_info) {
+			mutex_unlock(&rx_priv->stas_reord_mutex);
+			ret = -1;
+			goto fail;
+		}
+		list_add_tail(&reord_info->list, &rx_priv->stas_reord_list);
+		preorder_ctrl = &reord_info->preorder_ctrl[pframe->tid];
+	}
+
+	spin_lock_bh(&preorder_ctrl->reord_list_lock);
+	if (!preorder_ctrl->enable) {
+		preorder_ctrl->enable = true;
+		preorder_ctrl->ind_sn = 0xffff;
+		preorder_ctrl->wsize_b = AICWF_REORDER_WINSIZE;
+		preorder_ctrl->rx_priv = rx_priv;
+	}
+
+	if (reord_need_check(preorder_ctrl, pframe->seq_num)) {
+		if (skb->len > 42 && pframe->rx_data[42] == 0x80) { /* RTP packet */
+			if (pframe->seq_num == preorder_ctrl->ind_sn) {
+				pr_debug("pframe->seq_num1:%d\n",
+					 pframe->seq_num);
+				reord_single_frame_ind(rx_priv, pframe); /* not need to reorder */
+			} else {
+				pr_debug("free pframe->seq_num:%d\n",
+					 pframe->seq_num);
+				if (pframe->pkt) {
+					dev_kfree_skb(pframe->pkt);
+					pframe->pkt = NULL;
+				}
+				reord_rxframe_free(&rx_priv->freeq_lock,
+						   &rx_priv->rxframes_freequeue,
+						   &pframe->rxframe_list);
+			}
+		} else {
+			reord_single_frame_ind(rx_priv, pframe); /* not need to reorder */
+		}
+		spin_unlock_bh(&preorder_ctrl->reord_list_lock);
+		goto out;
+	}
+
+	if (reord_rxframe_enqueue(preorder_ctrl, pframe)) {
+		spin_unlock_bh(&preorder_ctrl->reord_list_lock);
+		mutex_unlock(&rx_priv->stas_reord_mutex);
+		goto fail;
+	}
+
+	if (reord_rxframes_process(rx_priv, preorder_ctrl, false) == true) {
+		if (!timer_pending(&preorder_ctrl->reord_timer)) {
+			ret = mod_timer(&preorder_ctrl->reord_timer,
+					jiffies +
+					msecs_to_jiffies(REORDER_UPDATE_TIME));
+		}
+	} else {
+		if (timer_pending(&preorder_ctrl->reord_timer))
+			ret = timer_delete(&preorder_ctrl->reord_timer);
+	}
+
+	reord_rxframes_ind(rx_priv, preorder_ctrl);
+	spin_unlock_bh(&preorder_ctrl->reord_list_lock);
+
+out:
+	mutex_unlock(&rx_priv->stas_reord_mutex);
+	return 0;
+
+fail:
+	if (pframe->pkt) {
+		dev_kfree_skb(pframe->pkt);
+		pframe->pkt = NULL;
+	}
+	reord_rxframe_free(&rx_priv->freeq_lock, &rx_priv->rxframes_freequeue,
+			   &pframe->rxframe_list);
+	return ret;
+}
+
+int reord_need_check(struct reord_ctrl *preorder_ctrl, u16 seq_num)
+{
+	u8 wsize = preorder_ctrl->wsize_b;
+	u16 wend = (preorder_ctrl->ind_sn + wsize - 1) & 0xFFF;
+
+	if (preorder_ctrl->ind_sn == 0xFFFF)
+		preorder_ctrl->ind_sn = seq_num;
+
+	if (SN_LESS(seq_num, preorder_ctrl->ind_sn))
+		return -1;
+
+	if (SN_EQUAL(seq_num, preorder_ctrl->ind_sn)) {
+		preorder_ctrl->ind_sn = (preorder_ctrl->ind_sn + 1) & 0xFFF;
+	} else if (SN_LESS(wend, seq_num)) {
+		if (seq_num >= (wsize - 1))
+			preorder_ctrl->ind_sn = seq_num - (wsize - 1);
+		else
+			preorder_ctrl->ind_sn = 0xFFF - (wsize - (seq_num + 1)) + 1;
+	}
+
+	return 0;
+}
+
+int reord_rxframe_enqueue(struct reord_ctrl *preorder_ctrl,
+			  struct recv_msdu *prframe)
+{
+	struct list_head *preord_list = &preorder_ctrl->reord_list;
+	struct list_head *phead, *plist;
+	struct recv_msdu *pnextrframe;
+
+	phead = preord_list;
+	plist = phead->next;
+
+	while (phead != plist) {
+		pnextrframe = list_entry(plist, struct recv_msdu, reord_pending_list);
+		if (SN_LESS(pnextrframe->seq_num, prframe->seq_num)) {
+			plist = plist->next;
+			continue;
+		} else if (SN_EQUAL(pnextrframe->seq_num, prframe->seq_num)) {
+			return -1;
+		}
+		break;
+	}
+	list_add_tail(&prframe->reord_pending_list, plist);
+
+	return 0;
+}
+
+void remove_sec_hdr_mgmt_frame(struct hw_rxhdr *hw_rxhdr, struct sk_buff *skb)
+{
+	u8 hdr_len = 24;
+	u8 mgmt_header[24] = {0};
+
+	if (!hw_rxhdr->hwvect.ga_frame) {
+		if (((skb->data[0] & 0x0C) == 0) &&
+		    (skb->data[1] & 0x40) == 0x40) { /* protect management frame */
+			pr_debug("frame type %x\n", skb->data[0]);
+			if (hw_rxhdr->hwvect.decr_status == AICWF_RX_HD_DECR_CCMP128) {
+				memcpy(mgmt_header, skb->data, hdr_len);
+				skb_pull(skb, 8);
+				memcpy(skb->data, mgmt_header, hdr_len);
+				hw_rxhdr->hwvect.len -= 8;
+			} else {
+				pr_debug("unsupport decr_status:%d\n",
+					 hw_rxhdr->hwvect.decr_status);
+			}
+		}
+	}
+}
+
+void aicwf_defrag_init(struct aicwf_hw *aicwf_hw)
+{
+	INIT_LIST_HEAD(&aicwf_hw->defrag_list);
+	INIT_LIST_HEAD(&aicwf_hw->defrag_expired_list);
+	spin_lock_init(&aicwf_hw->defrag_lock);
+	aicwf_hw->defrag_stopping = false;
+}
+
+void defrag_timeout_cb(struct timer_list *t)
+{
+	struct defrag_ctrl_info *defrag_ctrl =
+		timer_container_of(defrag_ctrl, t, defrag_timer);
+	struct aicwf_hw *aicwf_hw = defrag_ctrl->aicwf_hw;
+
+	spin_lock_bh(&aicwf_hw->defrag_lock);
+	if (!list_empty(&defrag_ctrl->list)) {
+		dev_kfree_skb(defrag_ctrl->skb);
+		defrag_ctrl->skb = NULL;
+		/* Keep the timer reachable until another context can join it. */
+		list_move_tail(&defrag_ctrl->list, &aicwf_hw->defrag_expired_list);
+	}
+	spin_unlock_bh(&aicwf_hw->defrag_lock);
+}
+
+static void aicwf_defrag_drain(struct aicwf_hw *aicwf_hw, struct list_head *head)
+{
+	struct defrag_ctrl_info *defrag_ctrl;
+
+	spin_lock_bh(&aicwf_hw->defrag_lock);
+	while (!list_empty(head)) {
+		defrag_ctrl = list_first_entry(head, struct defrag_ctrl_info, list);
+		/* An empty node transfers ownership away from the timer callback. */
+		list_del_init(&defrag_ctrl->list);
+		spin_unlock_bh(&aicwf_hw->defrag_lock);
+
+		timer_shutdown_sync(&defrag_ctrl->defrag_timer);
+		dev_kfree_skb(defrag_ctrl->skb);
+		kfree(defrag_ctrl);
+
+		spin_lock_bh(&aicwf_hw->defrag_lock);
+	}
+	spin_unlock_bh(&aicwf_hw->defrag_lock);
+}
+
+void aicwf_defrag_deinit(struct aicwf_hw *aicwf_hw)
+{
+	/* The caller must join RX before releasing aicwf_hw. */
+	spin_lock_bh(&aicwf_hw->defrag_lock);
+	aicwf_hw->defrag_stopping = true;
+	spin_unlock_bh(&aicwf_hw->defrag_lock);
+
+	aicwf_defrag_drain(aicwf_hw, &aicwf_hw->defrag_list);
+	aicwf_defrag_drain(aicwf_hw, &aicwf_hw->defrag_expired_list);
+}
+
+void aicwf_rxdata_process_amsdu(struct aicwf_hw *aicwf_hw, struct sk_buff *skb,
+				u8 vif_idx, struct sk_buff_head *list)
+{
+	unsigned int len_alligned = 0;
+	unsigned int sublen = 0;
+	struct sk_buff *sub_skb = NULL;
+	struct aicwf_vif *aicwf_vif;
+
+	/* |amsdu sub1 | amsdu sub2 | ... */
+	len_alligned = 0;
+	sublen = 0;
+	sub_skb = NULL;
+	while (skb->len >= ETH_HLEN) {
+		sublen = (skb->data[12] << 8) | (skb->data[13]);
+		/* The existing conversion removes six LLC bytes. */
+		if (sublen < 8 || sublen > skb->len - ETH_HLEN)
+			break;
+		if (skb->len > (sublen + 14)) {
+			len_alligned = roundup(sublen + 14, 4);
+		} else if (skb->len == (sublen + 14)) {
+			len_alligned = sublen + 14;
+		} else {
+			dev_dbg(aicwf_hw->dev, "accroding to amsdu: this will not happen\n");
+			break;
+		}
+		sub_skb = __dev_alloc_skb(sublen - 6 + 12, GFP_ATOMIC);
+		if (!sub_skb)
+			break;
+		skb_put(sub_skb, sublen - 6 + 12);
+		memcpy(sub_skb->data, skb->data, MAC_ADDR_LEN);
+		memcpy(&sub_skb->data[6], &skb->data[6], MAC_ADDR_LEN);
+		memcpy(&sub_skb->data[12], &skb->data[14 + 6], sublen - 6);
+
+		aicwf_vif = aicwf_rx_get_vif(aicwf_hw, vif_idx);
+		if (!aicwf_vif) {
+			dev_dbg(aicwf_hw->dev, "frame received but no active vif %d", vif_idx);
+			dev_kfree_skb(sub_skb);
+			break;
+		}
+
+		__skb_queue_tail(list, sub_skb);
+
+		/* The final subframe need not include alignment padding. */
+		skb_pull(skb, min_t(unsigned int, len_alligned, skb->len));
+	}
+	dev_kfree_skb(skb);
+}
+
+static void find_defrag_info(struct aicwf_hw *aicwf_hw, u16 seq_num,
+			     u8 tid, u8 sta_idx,
+			     struct defrag_ctrl_info **defrag_info,
+			     struct defrag_ctrl_info **defrag_info_tmp)
+{
+	struct defrag_ctrl_info *iter;
+
+	if (!list_empty(&aicwf_hw->defrag_list)) {
+		list_for_each_entry(iter, &aicwf_hw->defrag_list, list) {
+			if (iter->sn == seq_num &&
+			    iter->tid == tid &&
+			    iter->sta_idx == sta_idx) {
+				*defrag_info_tmp = iter;
+				*defrag_info = *defrag_info_tmp;
+				break;
+			}
+		}
+	}
+}
+
+static int process_fragment_reassembly(struct defrag_ctrl_info *defrag_info,
+				       u16 frag_num, struct sk_buff *skb,
+				       u8 pull_len, struct aicwf_hw *aicwf_hw,
+				       u8 *is_frag)
+{
+	if (!defrag_info)
+		return 1;
+
+	*is_frag = 1;
+	if (defrag_info->next_fn != frag_num) {
+		dev_dbg(aicwf_hw->dev, "discard:%d:%d\n",
+			defrag_info->next_fn, frag_num);
+		dev_kfree_skb(skb);
+		spin_unlock_bh(&aicwf_hw->defrag_lock);
+		return 0;
+	}
+
+	if (pull_len < 8 || skb->len < pull_len - 8 ||
+	    skb->len - (pull_len - 8) > skb_tailroom(defrag_info->skb)) {
+		dev_kfree_skb(skb);
+		spin_unlock_bh(&aicwf_hw->defrag_lock);
+		return 0;
+	}
+
+	skb_put_data(defrag_info->skb, skb->data + pull_len - 8,
+		     skb->len - (pull_len - 8));
+
+	defrag_info->frm_len += skb->len - (pull_len - 8);
+	defrag_info->next_fn++;
+
+	dev_kfree_skb(skb);
+	spin_unlock_bh(&aicwf_hw->defrag_lock);
+
+	return 0;
+}
+
+static void find_matching_defrag_info(struct aicwf_hw *aicwf_hw,
+				      u16 seq_num, u8 tid, u8 sta_idx,
+				      struct defrag_ctrl_info **defrag_info,
+				      struct defrag_ctrl_info **defrag_info_tmp)
+{
+	struct defrag_ctrl_info *iter;
+
+	list_for_each_entry(iter, &aicwf_hw->defrag_list, list) {
+		if (iter->sn == seq_num &&
+		    iter->tid == tid &&
+		    iter->sta_idx == sta_idx) {
+			*defrag_info_tmp = iter;
+			*defrag_info = *defrag_info_tmp;
+			break;
+		}
+	}
+}
+
+static int process_defrag_reassembly(struct aicwf_hw *aicwf_hw,
+				     struct defrag_ctrl_info *defrag_info,
+				     u16 frag_num,
+				     struct sk_buff *skb,
+				     u8 pull_len,
+				     struct hw_rxhdr *hw_rxhdr,
+				     u8 *is_frag,
+				     struct aicwf_vif **aicwf_vif,
+				     struct sk_buff **skb_tmp)
+{
+	struct hw_rxhdr hw_rxhdr_copy;
+
+	if (!defrag_info) {
+		spin_unlock_bh(&aicwf_hw->defrag_lock);
+		return 1;
+	}
+
+	if (defrag_info->next_fn != frag_num) {
+		dev_dbg(aicwf_hw->dev, "discard:%d:%d\n",
+			defrag_info->next_fn, frag_num);
+		dev_kfree_skb(skb);
+		spin_unlock_bh(&aicwf_hw->defrag_lock);
+		return 0;
+	}
+
+	if (pull_len < 8 || skb->len < pull_len - 8 ||
+	    skb->len - (pull_len - 8) > skb_tailroom(defrag_info->skb)) {
+		dev_kfree_skb(skb);
+		spin_unlock_bh(&aicwf_hw->defrag_lock);
+		return 0;
+	}
+
+	skb_put_data(defrag_info->skb, skb->data + pull_len - 8,
+		     skb->len - (pull_len - 8));
+	defrag_info->frm_len += skb->len - (pull_len - 8);
+	*is_frag = 1;
+
+	*aicwf_vif = aicwf_rx_get_vif(aicwf_hw, hw_rxhdr->flags_vif_idx);
+	if (!*aicwf_vif) {
+		dev_dbg(aicwf_hw->dev, "frame received but no active vif %d",
+			hw_rxhdr->flags_vif_idx);
+		dev_kfree_skb(skb);
+		spin_unlock_bh(&aicwf_hw->defrag_lock);
+		return 0;
+	}
+
+	hw_rxhdr_copy = *hw_rxhdr;
+	dev_kfree_skb(skb);
+	*skb_tmp = defrag_info->skb;
+	defrag_info->skb = NULL;
+	list_del_init(&defrag_info->list);
+	spin_unlock_bh(&aicwf_hw->defrag_lock);
+	timer_shutdown_sync(&defrag_info->defrag_timer);
+	kfree(defrag_info);
+
+	if (!aicwf_rx_data_skb(aicwf_hw, *aicwf_vif, *skb_tmp, &hw_rxhdr_copy))
+		dev_kfree_skb(*skb_tmp);
+
+	return 0;
+}
+
+u8 aicwf_rxdataind(struct aicwf_hw *aicwf_hw, void *hostid, void *rx_priv)
+{
+	struct hw_rxhdr *hw_rxhdr;
+	struct rxdesc_tag *rxdesc = NULL;
+	struct aicwf_vif *aicwf_vif;
+	struct sk_buff *skb = hostid;
+	int msdu_offset = sizeof(struct hw_rxhdr) + 2;
+	u16 status = 0;
+	struct aicwf_rx_priv *rx_priv_tmp;
+	u8 hdr_len = 24;
+	u8 ra[MAC_ADDR_LEN] = {0};
+	u8 ta[MAC_ADDR_LEN] = {0};
+	u8 ether_type[2] = {0};
+	u8 pull_len = 0;
+	u16 seq_num = 0;
+	u8 frag_num = 0;
+	u8 tid = 0;
+	u8 is_qos = 0;
+	u8 is_frag = 0;
+	struct defrag_ctrl_info *defrag_info = NULL;
+	struct defrag_ctrl_info *defrag_info_tmp = NULL;
+	struct sk_buff *skb_tmp = NULL;
+	u8 sta_idx = 0;
+	u16 frame_ctrl;
+	u8 is_amsdu = 0;
+
+	if (skb->len < msdu_offset + 2)
+		goto drop;
+	hw_rxhdr = (struct hw_rxhdr *)skb->data;
+	if (hw_rxhdr->hwvect.len > skb->len - (msdu_offset + 2))
+		goto drop;
+
+	if (hw_rxhdr->is_monitor_vif) {
+		status = RX_STAT_MONITOR;
+		dev_dbg(aicwf_hw->dev, "monitor rx\n");
+	}
+
+	if (hw_rxhdr->flags_upload)
+		status |= RX_STAT_FORWARD;
+
+	/* Check if we need to delete the buffer */
+	if (status & RX_STAT_DELETE) {
+		/* Remove the SK buffer from the rxbuf_elems table */
+		/* Free the buffer */
+		dev_kfree_skb(skb);
+		goto end;
+	}
+
+	/* No monitor interface can be opened by this driver. */
+	if (status & RX_STAT_MONITOR)
+		dev_err(aicwf_hw->dev,
+			"received monitor frame but there is no monitor interface open\n");
+
+	/* Check if we need to update the length */
+	if (status & RX_STAT_LEN_UPDATE) {
+		if (rxdesc)
+			hw_rxhdr->hwvect.len = rxdesc->frame_len;
+
+		if (status & RX_STAT_ETH_LEN_UPDATE) {
+			/* Update Length Field inside the Ethernet Header */
+			struct ethhdr *hdr =
+				(struct ethhdr *)((u8 *)hw_rxhdr + msdu_offset);
+
+			if (rxdesc)
+				hdr->h_proto = htons(rxdesc->frame_len - sizeof(struct ethhdr));
+		}
+
+		goto end;
+	}
+
+	/* Check if it must be discarded after informing upper layer */
+	if (status & RX_STAT_SPURIOUS) {
+		struct ieee80211_hdr *hdr;
+
+		hdr = (struct ieee80211_hdr *)(skb->data + msdu_offset);
+		aicwf_vif = aicwf_rx_get_vif(aicwf_hw, hw_rxhdr->flags_vif_idx);
+		if (aicwf_vif) {
+			cfg80211_rx_spurious_frame(aicwf_vif->ndev, hdr->addr2, 0,
+						   GFP_ATOMIC);
+		}
+		goto end;
+	}
+
+	/* Check if we need to forward the buffer */
+	if (status & RX_STAT_FORWARD) {
+		aicwf_rx_vector_convert(aicwf_hw, &hw_rxhdr->hwvect.rx_vect1,
+					&hw_rxhdr->hwvect.rx_vect2);
+		skb_pull(skb, msdu_offset + 2); /* +2 since sdio align 58->60 */
+		if (skb->len < 24)
+			goto drop;
+
+#define MAC_FCTRL_MOREFRAG 0x0400
+		frame_ctrl = (skb->data[1] << 8) | skb->data[0];
+		seq_num = ((skb->data[22] & 0xf0) >> 4) | (skb->data[23] << 4);
+		frag_num = (skb->data[22] & 0x0f);
+		is_amsdu = 0;
+
+		if ((skb->data[0] & 0x0f) == 0x08) {
+			if ((skb->data[0] & 0x80) == 0x80) { /* qos data */
+				hdr_len = 26;
+				if (skb->len < hdr_len)
+					goto drop;
+				tid = skb->data[24] & 0x0F;
+				is_qos = 1;
+				if (skb->data[24] & 0x80)
+					is_amsdu = 1;
+			}
+
+			if (skb->data[1] & 0x80) /* htc */
+				hdr_len += 4;
+
+			if ((skb->data[1] & 0x3) == 0x1) { /* to ds */
+				memcpy(ra, &skb->data[16], MAC_ADDR_LEN);
+				memcpy(ta, &skb->data[10], MAC_ADDR_LEN);
+			} else if ((skb->data[1] & 0x3) == 0x2) { /* from ds */
+				memcpy(ta, &skb->data[16], MAC_ADDR_LEN);
+				memcpy(ra, &skb->data[4], MAC_ADDR_LEN);
+			}
+
+			pull_len += (hdr_len + 8);
+
+			switch (hw_rxhdr->hwvect.decr_status) {
+			case AICWF_RX_HD_DECR_CCMP128:
+				pull_len += 8; /* ccmp_header */
+				break;
+			case AICWF_RX_HD_DECR_TKIP:
+				pull_len += 8; /* tkip_header */
+				break;
+			case AICWF_RX_HD_DECR_WEP:
+				pull_len += 4; /* wep_header */
+				break;
+			case AICWF_RX_HD_DECR_WAPI:
+				pull_len += 18; /* wapi_header */
+				break;
+
+			default:
+				break;
+			}
+			if (skb->len < pull_len - 8)
+				goto drop;
+			/* Only the first non-A-MSDU fragment carries an LLC header. */
+			if (!frag_num && !is_amsdu) {
+				if (skb->len < pull_len)
+					goto drop;
+				memcpy(ether_type, skb->data + pull_len - 2, 2);
+			}
+			if (is_amsdu)
+				hw_rxhdr->flags_is_amsdu = 1;
+			else
+				hw_rxhdr->flags_is_amsdu = 0;
+
+			if (is_amsdu)
+				skb_pull(skb, pull_len - 8);
+
+			if (hw_rxhdr->flags_dst_idx != AICWF_INVALID_STA)
+				sta_idx = hw_rxhdr->flags_dst_idx;
+
+			if (!hw_rxhdr->flags_need_reord &&
+			    ((frame_ctrl & MAC_FCTRL_MOREFRAG) || frag_num)) {
+				aicwf_defrag_drain(aicwf_hw, &aicwf_hw->defrag_expired_list);
+				dev_dbg(aicwf_hw->dev, "rxfrag:%d,%d,%d,sn=%d,%d\n",
+					(frame_ctrl & MAC_FCTRL_MOREFRAG), frag_num, skb->len,
+					seq_num, pull_len);
+				if (frame_ctrl & MAC_FCTRL_MOREFRAG) {
+					spin_lock_bh(&aicwf_hw->defrag_lock);
+					if (aicwf_hw->defrag_stopping) {
+						spin_unlock_bh(&aicwf_hw->defrag_lock);
+						goto drop;
+					}
+					if (!list_empty(&aicwf_hw->defrag_list)) {
+						find_defrag_info(aicwf_hw, seq_num, tid, sta_idx,
+								 &defrag_info, &defrag_info_tmp);
+					}
+					if (process_fragment_reassembly(defrag_info, frag_num,
+									skb, pull_len,
+									aicwf_hw, &is_frag) == 0)
+						return 0;
+					if (frag_num) {
+						spin_unlock_bh(&aicwf_hw->defrag_lock);
+						goto drop;
+					}
+					defrag_info =
+						kzalloc_obj(struct defrag_ctrl_info, GFP_ATOMIC);
+					if (!defrag_info) {
+						dev_dbg(aicwf_hw->dev, "no defrag_ctrl_info\n");
+						dev_kfree_skb(skb);
+						spin_unlock_bh(&aicwf_hw->defrag_lock);
+						return 0;
+					}
+					defrag_info->skb = __dev_alloc_skb(2000, GFP_ATOMIC);
+					if (!defrag_info->skb) {
+						dev_kfree_skb(skb);
+						kfree(defrag_info);
+						spin_unlock_bh(&aicwf_hw->defrag_lock);
+						return 0;
+					}
+					is_frag = 1;
+					skb_pull(skb, pull_len);
+					skb_push(skb, 14);
+					memcpy(skb->data, ra, MAC_ADDR_LEN);
+					memcpy(&skb->data[6], ta, MAC_ADDR_LEN);
+					memcpy(&skb->data[12], ether_type, 2);
+					defrag_info->sn = seq_num;
+					defrag_info->next_fn = 1;
+					defrag_info->tid = tid;
+					defrag_info->sta_idx = sta_idx;
+
+					if (skb->len > skb_tailroom(defrag_info->skb)) {
+						dev_kfree_skb(defrag_info->skb);
+						kfree(defrag_info);
+						spin_unlock_bh(&aicwf_hw->defrag_lock);
+						goto drop;
+					}
+					skb_put_data(defrag_info->skb, skb->data, skb->len);
+					defrag_info->frm_len = skb->len;
+					defrag_info->aicwf_hw = aicwf_hw;
+					INIT_LIST_HEAD(&defrag_info->list);
+					timer_setup(&defrag_info->defrag_timer,
+						    defrag_timeout_cb, 0);
+					list_add_tail(&defrag_info->list,
+						      &aicwf_hw->defrag_list);
+					mod_timer(&defrag_info->defrag_timer,
+						  jiffies + msecs_to_jiffies(DEFRAG_MAX_WAIT));
+					spin_unlock_bh(&aicwf_hw->defrag_lock);
+					dev_kfree_skb(skb);
+					return 0;
+				}
+				spin_lock_bh(&aicwf_hw->defrag_lock);
+				if (aicwf_hw->defrag_stopping) {
+					spin_unlock_bh(&aicwf_hw->defrag_lock);
+					goto drop;
+				}
+				find_matching_defrag_info(aicwf_hw, seq_num, tid, sta_idx,
+							  &defrag_info, &defrag_info_tmp);
+				if (process_defrag_reassembly(aicwf_hw, defrag_info, frag_num,
+							      skb, pull_len, hw_rxhdr, &is_frag,
+							      &aicwf_vif, &skb_tmp) == 0)
+					return 0;
+			}
+
+			/* A continuation without a matching reassembly cannot be decoded. */
+			if (frag_num)
+				goto drop;
+
+			if (!is_frag && !is_amsdu) {
+				skb_pull(skb, pull_len);
+				skb_push(skb, 14);
+				memcpy(skb->data, ra, MAC_ADDR_LEN);
+				memcpy(&skb->data[6], ta, MAC_ADDR_LEN);
+				memcpy(&skb->data[12], ether_type, 2);
+			}
+		}
+
+		if (hw_rxhdr->flags_is_80211_mpdu) {
+			if (!hw_rxhdr->hwvect.ga_frame &&
+			    ieee80211_is_mgmt(cpu_to_le16(frame_ctrl)) &&
+			    ieee80211_has_protected(cpu_to_le16(frame_ctrl)) &&
+			    hw_rxhdr->hwvect.decr_status == AICWF_RX_HD_DECR_CCMP128 &&
+			    skb->len < 24 + 8)
+				goto drop;
+			remove_sec_hdr_mgmt_frame(hw_rxhdr, skb);
+			aicwf_rx_mgmt_any(aicwf_hw, skb, hw_rxhdr);
+		} else {
+			aicwf_vif = aicwf_rx_get_vif(aicwf_hw, hw_rxhdr->flags_vif_idx);
+
+			if (!aicwf_vif) {
+				dev_err(aicwf_hw->dev, "frame received but no active vif %d\n",
+					hw_rxhdr->flags_vif_idx);
+				dev_kfree_skb(skb);
+				goto end;
+			}
+
+			if ((hw_rxhdr->flags_sta_idx != AICWF_INVALID_STA &&
+			     hw_rxhdr->flags_sta_idx >= ARRAY_SIZE(aicwf_hw->sta_table)) ||
+			    (hw_rxhdr->flags_dst_idx != AICWF_INVALID_STA &&
+			     hw_rxhdr->flags_dst_idx >= ARRAY_SIZE(aicwf_hw->sta_table)))
+				goto drop;
+
+			if (hw_rxhdr->flags_sta_idx != AICWF_INVALID_STA) {
+				struct aicwf_sta *sta;
+
+				sta = &aicwf_hw->sta_table[hw_rxhdr->flags_sta_idx];
+				aicwf_rx_statistic(aicwf_hw, hw_rxhdr, sta);
+
+				if (sta->vlan_idx != aicwf_vif->vif_index) {
+					if (sta->vlan_idx >= ARRAY_SIZE(aicwf_hw->vif_table))
+						goto drop;
+					aicwf_vif = aicwf_hw->vif_table[sta->vlan_idx];
+					if (!aicwf_vif) {
+						dev_kfree_skb(skb);
+						goto end;
+					}
+				}
+
+				if (hw_rxhdr->flags_is_4addr && !aicwf_vif->use_4addr) {
+					cfg80211_rx_unexpected_4addr_frame
+						(aicwf_vif->ndev, sta->mac_addr, 0,
+						 GFP_ATOMIC);
+				}
+			}
+
+			skb->priority = 256 + tid;
+
+			rx_priv_tmp = rx_priv;
+			rx_priv_tmp->aicwf_vif = (void *)aicwf_vif;
+
+			if (aicwf_vif->wdev.iftype == NL80211_IFTYPE_STATION) {
+				if (is_qos && hw_rxhdr->flags_need_reord)
+					reord_process_unit((struct aicwf_rx_priv *)rx_priv, skb,
+							   seq_num, tid, 1,
+							   hw_rxhdr->flags_is_amsdu);
+				else if (is_qos && !hw_rxhdr->flags_need_reord) {
+					reord_flush_tid((struct aicwf_rx_priv *)rx_priv, skb, tid);
+					if (!aicwf_rx_data_skb(aicwf_hw, aicwf_vif,
+							       skb, hw_rxhdr) &&
+					    !hw_rxhdr->flags_is_amsdu)
+						dev_kfree_skb(skb);
+				} else {
+					if (!aicwf_rx_data_skb(aicwf_hw, aicwf_vif,
+							       skb, hw_rxhdr) &&
+					    !hw_rxhdr->flags_is_amsdu)
+						dev_kfree_skb(skb);
+				}
+			}
+		}
+	}
+
+end:
+	return 0;
+
+drop:
+	dev_kfree_skb(skb);
+	return 0;
+}
diff --git a/drivers/net/wireless/aic/aic8800_fdrv/aicwf_tx.c b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_tx.c
new file mode 100644
index 000000000000..a754a357b3b2
--- /dev/null
+++ b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_tx.c
@@ -0,0 +1,864 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ *
+ * Copyright (C) 2020 AIC semiconductor.
+ *
+ * tx handle
+ *
+ */
+
+#include <linux/etherdevice.h>
+#include <net/sock.h>
+
+#include "aicwf_txrxif.h"
+#include "aicwf_config.h"
+#include "aicwf_defs.h"
+#include "aicwf_msg_tx.h"
+#include "aicwf_tx.h"
+
+/*
+ * Power Save functions
+ */
+/**
+ * aicwf_set_traffic_status - Inform FW if traffic is available for STA in PS
+ *
+ * @aicwf_hw: Driver main data
+ * @sta: Sta in PS mode
+ * @available: whether traffic is buffered for the STA
+ * @ps_id: type of PS data requested (@LEGACY_PS_ID or @UAPSD_ID)
+ */
+void aicwf_set_traffic_status(struct aicwf_hw *aicwf_hw, struct aicwf_sta *sta,
+			      bool available, u8 ps_id)
+{
+	bool uapsd = (ps_id != LEGACY_PS_ID);
+
+	aicwf_send_me_traffic_ind(aicwf_hw, sta->sta_idx, uapsd, available);
+}
+
+/**
+ * aicwf_ps_bh_enable - Enable/disable PS mode for one STA
+ *
+ * @aicwf_hw: Driver main data
+ * @sta: Sta which enters/leaves PS mode
+ * @enable: PS mode status
+ *
+ * This function will enable/disable PS mode for one STA.
+ * When enabling PS mode:
+ *  - Stop all STA's txq for AICWF_TXQ_STOP_STA_PS reason
+ *  - Count how many buffers are already ready for this STA
+ *  - Update TIM if some packet are ready
+ *
+ * When disabling PS mode:
+ *  - Start all STA's txq for AICWF_TXQ_STOP_STA_PS reason
+ *  - For BC/MC sta, update all queued SKB to use hw_queue AC_BE
+ *  - Update TIM if some packet are ready (otherwise fw will not update TIM
+ *    in beacon for this STA)
+ *
+ * All counter/skb updates are protected from TX path by taking tx_lock
+ *
+ * NOTE: _bh_ in function name indicates that this function is called
+ * from a bottom_half tasklet.
+ */
+void aicwf_ps_bh_enable(struct aicwf_hw *aicwf_hw, struct aicwf_sta *sta,
+			bool enable)
+{
+	struct aicwf_txq *txq;
+
+	if (enable) {
+		spin_lock_bh(&aicwf_hw->tx_lock);
+		sta->ps.active = true;
+		sta->ps.sp_cnt[LEGACY_PS_ID] = 0;
+		sta->ps.sp_cnt[UAPSD_ID] = 0;
+		aicwf_txq_sta_stop(sta, AICWF_TXQ_STOP_STA_PS, aicwf_hw);
+
+		if (is_multicast_sta(sta->sta_idx)) {
+			txq = aicwf_txq_sta_get(sta, 0, aicwf_hw);
+			sta->ps.pkt_ready[LEGACY_PS_ID] = skb_queue_len(&txq->sk_list);
+			sta->ps.pkt_ready[UAPSD_ID] = 0;
+		} else {
+			int i;
+
+			sta->ps.pkt_ready[LEGACY_PS_ID] = 0;
+			sta->ps.pkt_ready[UAPSD_ID] = 0;
+
+			for (i = 0, txq = aicwf_txq_sta_get(sta,
+							    0, aicwf_hw);
+			     i < (is_multicast_sta(sta->sta_idx) ? 1 : NX_NB_TXQ_PER_STA);
+			     i++, txq++) {
+				sta->ps.pkt_ready[txq->ps_id] += skb_queue_len(&txq->sk_list);
+			}
+		}
+
+		spin_unlock_bh(&aicwf_hw->tx_lock);
+	} else {
+		spin_lock_bh(&aicwf_hw->tx_lock);
+		sta->ps.active = false;
+
+		if (is_multicast_sta(sta->sta_idx)) {
+			txq = aicwf_txq_sta_get(sta, 0, aicwf_hw);
+			txq->hwq = &aicwf_hw->hwq[AICWF_HWQ_BE];
+			txq->push_limit = 0;
+		} else {
+			int i;
+
+			for (i = 0, txq = aicwf_txq_sta_get(sta,
+							    0, aicwf_hw);
+			     i < (is_multicast_sta(sta->sta_idx) ? 1 : NX_NB_TXQ_PER_STA);
+			     i++, txq++) {
+				txq->push_limit = 0;
+			}
+		}
+
+		aicwf_txq_sta_start(sta, AICWF_TXQ_STOP_STA_PS, aicwf_hw);
+		spin_unlock_bh(&aicwf_hw->tx_lock);
+		tasklet_schedule(&aicwf_hw->task);
+	}
+}
+
+/**
+ * aicwf_ps_bh_traffic_req - Handle traffic request for STA in PS mode
+ *
+ * @aicwf_hw: Driver main data
+ * @sta: Sta which enters/leaves PS mode
+ * @pkt_req: number of pkt to push
+ * @ps_id: type of PS data requested (@LEGACY_PS_ID or @UAPSD_ID)
+ *
+ * This function will make sure that @pkt_req are pushed to fw
+ * whereas the STA is in PS mode.
+ * If request is 0, send all traffic
+ * If request is greater than available pkt, reduce request
+ * Note: request will also be reduce if txq credits are not available
+ *
+ * All counter updates are protected from TX path by taking tx_lock
+ *
+ * NOTE: _bh_ in function name indicates that this function is called
+ * from the bottom_half tasklet.
+ */
+void aicwf_ps_bh_traffic_req(struct aicwf_hw *aicwf_hw, struct aicwf_sta *sta,
+			     u16 pkt_req, u8 ps_id)
+{
+	int pkt_ready_all;
+	struct aicwf_txq *txq;
+	int schedule = 0;
+
+	if (!sta->ps.active) {
+		dev_dbg(aicwf_hw->dev, "sta %pM is not in Power Save mode", sta->mac_addr);
+		return;
+	}
+	spin_lock_bh(&aicwf_hw->tx_lock);
+
+	/*
+	 * Fw may ask to stop a service period with PS_SP_INTERRUPTED. This only
+	 * happens for p2p-go interface if NOA starts during a service period
+	 */
+	if (pkt_req == PS_SP_INTERRUPTED && ps_id == UAPSD_ID) {
+		int tid;
+
+		sta->ps.sp_cnt[ps_id] = 0;
+		for (tid = 0, txq = aicwf_txq_sta_get(sta, 0, aicwf_hw);
+		     tid < (is_multicast_sta(sta->sta_idx) ? 1 : NX_NB_TXQ_PER_STA);
+		     tid++, txq++) {
+			txq->push_limit = 0;
+		}
+
+		goto done;
+	}
+
+	pkt_ready_all = (sta->ps.pkt_ready[ps_id] - sta->ps.sp_cnt[ps_id]);
+
+	/*
+	 * Don't start SP until previous one is finished or we don't have
+	 * packet ready (which must not happen for U-APSD)
+	 */
+	if (sta->ps.sp_cnt[ps_id] || pkt_ready_all <= 0)
+		goto done;
+
+	/* Adapt request to what is available. */
+	if (pkt_req == 0 || pkt_req > pkt_ready_all)
+		pkt_req = pkt_ready_all;
+
+	/* Reset the SP counter */
+	sta->ps.sp_cnt[ps_id] = 0;
+	schedule = 1;
+
+	/* "dispatch" the request between txq */
+	if (is_multicast_sta(sta->sta_idx)) {
+		txq = aicwf_txq_sta_get(sta, 0, aicwf_hw);
+		if (pkt_req > txq->credits)
+			pkt_req = txq->credits;
+		txq->push_limit = pkt_req;
+		sta->ps.sp_cnt[ps_id] = pkt_req;
+		aicwf_txq_add_to_hw_list(txq);
+	} else {
+		int i, tid;
+
+		for (i = 0, tid = nx_tid_prio[0],
+		     txq = aicwf_txq_sta_get(sta, tid, aicwf_hw);
+		     i < NX_NB_TID_PER_STA;
+		     i++, tid = nx_tid_prio[i], txq = aicwf_txq_sta_get(sta, tid, aicwf_hw)) {
+			u16 txq_len = skb_queue_len(&txq->sk_list);
+
+			if (txq->ps_id != ps_id)
+				continue;
+
+			if (txq_len > txq->credits)
+				txq_len = txq->credits;
+
+			if (txq_len == 0)
+				continue;
+
+			if (txq_len < pkt_req) {
+				/*
+				 * Not enough pkt queued in this txq, add this
+				 * txq to hwq list and process next txq
+				 */
+				pkt_req -= txq_len;
+				txq->push_limit = txq_len;
+				sta->ps.sp_cnt[ps_id] += txq_len;
+				aicwf_txq_add_to_hw_list(txq);
+			} else {
+				/*
+				 * Enough pkt in this txq to comlete the request
+				 * add this txq to hwq list and stop processing txq
+				 */
+				txq->push_limit = pkt_req;
+				sta->ps.sp_cnt[ps_id] += pkt_req;
+				aicwf_txq_add_to_hw_list(txq);
+				break;
+			}
+		}
+	}
+
+done:
+	spin_unlock_bh(&aicwf_hw->tx_lock);
+	if (schedule)
+		tasklet_schedule(&aicwf_hw->task);
+}
+
+/*
+ * TX functions
+ */
+#define PRIO_STA_NULL 0xAA
+
+static const int aicwf_down_hwq2tid[3] = {
+	[AICWF_HWQ_BK] = 2,
+	[AICWF_HWQ_BE] = 3,
+	[AICWF_HWQ_VI] = 5,
+};
+
+static void aicwf_downgrade_ac(struct aicwf_sta *sta, struct sk_buff *skb)
+{
+	s8 ac = aicwf_tid2hwq[skb->priority];
+
+	if (WARN(ac > AICWF_HWQ_VO, "Unexepcted ac %d for skb before downgrade", ac))
+		ac = AICWF_HWQ_VO;
+
+	while (sta->acm & BIT(ac)) {
+		if (ac == AICWF_HWQ_BK) {
+			skb->priority = 1;
+			return;
+		}
+		ac--;
+		skb->priority = aicwf_down_hwq2tid[ac];
+	}
+}
+
+u16 aicwf_select_txq(struct aicwf_vif *aicwf_vif, struct sk_buff *skb)
+{
+	struct aicwf_hw *aicwf_hw = aicwf_vif->aicwf_hw;
+	struct wireless_dev *wdev = &aicwf_vif->wdev;
+	struct aicwf_sta *sta = NULL;
+	struct aicwf_txq *txq;
+	u16 netdev_queue;
+
+	switch (wdev->iftype) {
+	case NL80211_IFTYPE_STATION:
+		sta = aicwf_vif->sta.ap;
+		break;
+	default:
+		break;
+	}
+
+	if (sta && sta->qos) {
+		/* Use the data classifier to determine the 802.1d priority. */
+		skb->priority = cfg80211_classify8021d(skb, NULL) &
+				IEEE80211_QOS_CTL_TAG1D_MASK;
+		if (sta->acm)
+			aicwf_downgrade_ac(sta, skb);
+
+		txq = aicwf_txq_sta_get(sta, skb->priority, aicwf_hw);
+		netdev_queue = txq->ndev_idx;
+	} else if (sta) {
+		skb->priority = 0xFF;
+		txq = aicwf_txq_sta_get(sta, 0, aicwf_hw);
+		netdev_queue = txq->ndev_idx;
+	} else {
+		/*
+		 * Select an active fallback queue so xmit can drop packets for an
+		 * interface without an associated station.
+		 */
+		skb->priority = PRIO_STA_NULL;
+		netdev_queue = NX_BCMC_TXQ_NDEV_IDX;
+	}
+
+	WARN_ON_ONCE(netdev_queue >= NX_NB_NDEV_TXQ);
+
+	return netdev_queue;
+}
+
+/**
+ * aicwf_set_more_data_flag - Update MORE_DATA flag in tx sw desc
+ *
+ * @aicwf_hw: Driver main data
+ * @sw_txhdr: Header for pkt to be pushed
+ *
+ * If STA is in PS mode
+ *  - Set EOSP in case the packet is the last of the UAPSD service period
+ *  - Set MORE_DATA flag if more pkt are ready for this sta
+ *  - Update TIM if this is the last pkt buffered for this sta
+ *
+ * note: tx_lock already taken.
+ */
+static void aicwf_set_more_data_flag(struct aicwf_hw *aicwf_hw,
+				     struct aicwf_sw_txhdr *sw_txhdr)
+{
+	struct aicwf_sta *sta = sw_txhdr->aicwf_sta;
+	struct aicwf_txq *txq = sw_txhdr->txq;
+
+	if (unlikely(sta->ps.active)) {
+		sta->ps.pkt_ready[txq->ps_id]--;
+		sta->ps.sp_cnt[txq->ps_id]--;
+
+		if (txq->ps_id == UAPSD_ID &&
+		    !sta->ps.sp_cnt[txq->ps_id]) {
+			sw_txhdr->desc.host.flags |= TXU_CNTRL_EOSP;
+		}
+
+		if (sta->ps.pkt_ready[txq->ps_id])
+			sw_txhdr->desc.host.flags |= TXU_CNTRL_MORE_DATA;
+		else
+			aicwf_set_traffic_status(aicwf_hw, sta, false, txq->ps_id);
+	}
+}
+
+/**
+ * aicwf_get_tx_priv - Get STA and tid for one skb
+ *
+ * @aicwf_vif: vif ptr
+ * @skb: skb
+ * @tid: pointer updated with the tid to use for this skb
+ *
+ * Return: pointer on the destination STA (may be NULL)
+ *
+ * skb has already been parsed in aicwf_select_queue function
+ * simply re-read information form skb.
+ */
+static struct aicwf_sta *aicwf_get_tx_priv(struct aicwf_vif *aicwf_vif,
+					   struct sk_buff *skb, u8 *tid)
+{
+	struct aicwf_hw *aicwf_hw = aicwf_vif->aicwf_hw;
+	struct aicwf_sta *sta;
+	int sta_idx;
+
+	*tid = skb->priority;
+	if (unlikely(skb->priority == PRIO_STA_NULL))
+		return NULL;
+
+	int ndev_idx = skb_get_queue_mapping(skb);
+
+	if (ndev_idx == NX_BCMC_TXQ_NDEV_IDX)
+		sta_idx = NX_REMOTE_STA_MAX + master_vif_idx(aicwf_vif);
+	else
+		sta_idx = ndev_idx / NX_NB_TID_PER_STA;
+	sta = &aicwf_hw->sta_table[sta_idx];
+
+	return sta;
+}
+
+/**
+ *  aicwf_tx_push - Push one packet to fw
+ *
+ * @aicwf_hw: Driver main data
+ * @txhdr: tx desc of the buffer to push
+ * @flags: push flags (see @aicwf_push_flags)
+ *
+ * Push one packet to fw. Sw desc of the packet has already been updated.
+ * Only MORE_DATA flag will be set if needed.
+ */
+void aicwf_tx_push(struct aicwf_hw *aicwf_hw, struct aicwf_txhdr *txhdr, int flags)
+{
+	struct aicwf_sw_txhdr *sw_txhdr = txhdr->sw_hdr;
+	struct sk_buff *skb = sw_txhdr->skb;
+	struct aicwf_txq *txq = sw_txhdr->txq;
+	u16 hw_queue = txq->hwq->id;
+
+	lockdep_assert_held(&aicwf_hw->tx_lock);
+
+	/* RETRY flag is not always set so retest here */
+	if (txq->nb_retry) {
+		flags |= AICWF_PUSH_RETRY;
+		txq->nb_retry--;
+		if (txq->nb_retry == 0) {
+			WARN(skb != txq->last_retry_skb,
+			     "last retry buffer is not the expected one");
+			txq->last_retry_skb = NULL;
+		}
+	} else if (!(flags & AICWF_PUSH_RETRY)) {
+		txq->pkt_sent++;
+	}
+
+	/*
+	 * Wait here to update hw_queue, as for multicast STA hwq may change
+	 * between queue and push (because of PS)
+	 */
+	sw_txhdr->hw_queue = hw_queue;
+
+	sw_txhdr->desc.host.ac = hw_queue; /* use ac field for hw_txq */
+
+	if (sw_txhdr->aicwf_sta)
+		aicwf_set_more_data_flag(aicwf_hw, sw_txhdr);
+
+	txq->pkt_pushed[0]++;
+
+	if (txq->push_limit)
+		txq->push_limit--;
+
+	if (((sw_txhdr->desc.host.flags & TXU_CNTRL_MGMT) &&
+	     (*(skb->data + sw_txhdr->headroom) == 0xd0 ||
+	      *(skb->data + sw_txhdr->headroom) == 0x10 ||
+	      *(skb->data + sw_txhdr->headroom) == 0x30)) ||
+		    sw_txhdr->desc.host.ethertype == cpu_to_be16(ETH_P_PAE) ||
+		    sw_txhdr->desc.host.ethertype == cpu_to_be16(0x88b4)) {
+		sw_txhdr->need_cfm = 1;
+		sw_txhdr->desc.host.hostid =
+			(BIT(31) | aicwf_hw->sdio_env.txdesc_free_idx[0]);
+		aicwf_sdio_host_txdesc_push(&aicwf_hw->sdio_env, 0, (long)skb);
+		dev_dbg(aicwf_hw->dev, "need cfm ethertype:%8x,user_idx=%d, skb=%p\n",
+			sw_txhdr->desc.host.ethertype,
+			aicwf_hw->sdio_env.txdesc_free_idx[0], skb);
+	} else {
+		sw_txhdr->need_cfm = 0;
+		sw_txhdr->desc.host.hostid = 0;
+
+		sw_txhdr->aicwf_vif->net_stats.tx_packets++;
+		sw_txhdr->aicwf_vif->net_stats.tx_bytes += sw_txhdr->frame_len;
+		aicwf_hw->stats.last_tx = jiffies;
+	}
+	aicwf_frame_tx((void *)(aicwf_hw->sdiodev), skb);
+	aicwf_hw->stats.cfm_balance[hw_queue]++;
+}
+
+/**
+ * aicwf_tx_retry - Push an AMPDU pkt that need to be retried
+ *
+ * @aicwf_hw: Driver main data
+ * @skb: pkt to re-push
+ * @txhdr: tx desc of the pkt to re-push
+ * @sw_retry: Indicates if fw decide to retry this buffer
+ *            (i.e. it has never been transmitted over the air)
+ *
+ * Called when a packet needs to be repushed to the firmware.
+ * First update sw descriptor and then queue it in the retry list.
+ */
+static void aicwf_tx_retry(struct aicwf_hw *aicwf_hw, struct sk_buff *skb,
+			   struct aicwf_txhdr *txhdr, bool sw_retry)
+{
+	struct aicwf_sw_txhdr *sw_txhdr = txhdr->sw_hdr;
+	struct tx_cfm_tag *cfm = &txhdr->hw_hdr.cfm;
+	struct aicwf_txq *txq = sw_txhdr->txq;
+
+	if (!sw_retry) {
+		/* update sw desc */
+		sw_txhdr->desc.host.flags |= TXU_CNTRL_RETRY;
+	}
+
+	/* MORE_DATA will be re-set if needed when pkt will be repushed */
+	sw_txhdr->desc.host.flags &= ~TXU_CNTRL_MORE_DATA;
+
+	cfm->status.value = 0;
+
+	txq->credits++;
+	if (txq->credits > 0)
+		aicwf_txq_start(txq, AICWF_TXQ_STOP_FULL);
+
+	/* Queue the buffer */
+	aicwf_txq_queue_skb(skb, txq, aicwf_hw, true);
+}
+
+/*
+ * netdev_tx_t (*ndo_start_xmit)(struct sk_buff *skb,
+ *                               struct net_device *dev);
+ *	Called when a packet needs to be transmitted.
+ *	Must return NETDEV_TX_OK , NETDEV_TX_BUSY.
+ *        (can also return NETDEV_TX_LOCKED if NETIF_F_LLTX)
+ *
+ *  - Initialize the descriptor for this pkt (stored in skb before data)
+ *  - Push the pkt in the corresponding Txq
+ *  - If possible (i.e. credit available and not in PS) the pkt is pushed
+ *    to fw
+ */
+netdev_tx_t aicwf_start_xmit(struct sk_buff *skb, struct net_device *dev)
+{
+	struct aicwf_vif *aicwf_vif = netdev_priv(dev);
+	struct aicwf_hw *aicwf_hw = aicwf_vif->aicwf_hw;
+	struct aicwf_txhdr *txhdr;
+	struct aicwf_sw_txhdr *sw_txhdr;
+	struct txdesc_api *desc;
+	struct aicwf_sta *sta;
+	struct aicwf_txq *txq;
+	int headroom;
+	int max_headroom;
+	int hdr_pads;
+
+	u16 frame_len;
+	u8 tid;
+
+	struct ethhdr eth_t;
+
+	if (unlikely(READ_ONCE(aicwf_hw->regdom_failed)))
+		goto free;
+
+	sk_pacing_shift_update(skb->sk, aicwf_hw->tcp_pacing_shift);
+	max_headroom = sizeof(struct aicwf_txhdr);
+
+	/* check whether the current skb can be used */
+	if (skb_shared(skb) || (skb_headroom(skb) < max_headroom) ||
+	    (skb_cloned(skb) && (dev->priv_flags & IFF_BRIDGE_PORT))) {
+		struct sk_buff *newskb =
+			skb_copy_expand(skb, max_headroom, 0, GFP_ATOMIC);
+		if (unlikely(!newskb))
+			goto free;
+
+		dev_kfree_skb_any(skb);
+
+		skb = newskb;
+	}
+
+	memcpy(&eth_t, skb->data, sizeof(struct ethhdr));
+
+	/* Get the STA id and TID information */
+	sta = aicwf_get_tx_priv(aicwf_vif, skb, &tid);
+	if (!sta)
+		goto free;
+
+	txq = aicwf_txq_sta_get(sta, tid, aicwf_hw);
+	if (txq->idx == TXQ_INACTIVE)
+		goto free;
+
+	/* Remove the Ethernet header before reserving the driver TX header. */
+	skb_pull(skb, 14);
+	hdr_pads = AICWF_SWTXHDR_ALIGN_PADS((long)skb->data);
+	headroom = sizeof(struct aicwf_txhdr) + hdr_pads;
+
+	skb_push(skb, headroom);
+
+	txhdr = (struct aicwf_txhdr *)skb->data;
+	sw_txhdr = kmem_cache_alloc(aicwf_hw->sw_txhdr_cache, GFP_ATOMIC);
+	if (unlikely(!sw_txhdr))
+		goto free;
+	txhdr->sw_hdr = sw_txhdr;
+	desc = &sw_txhdr->desc;
+
+	frame_len = (u16)skb->len - headroom;
+
+	sw_txhdr->txq = txq;
+	sw_txhdr->frame_len = frame_len;
+	sw_txhdr->aicwf_sta = sta;
+	sw_txhdr->aicwf_vif = aicwf_vif;
+	sw_txhdr->skb = skb;
+	sw_txhdr->headroom = headroom;
+
+	/* Fill-in the descriptor */
+	memcpy(&desc->host.eth_dest_addr, eth_t.h_dest, ETH_ALEN);
+	memcpy(&desc->host.eth_src_addr, eth_t.h_source, ETH_ALEN);
+	desc->host.ethertype = eth_t.h_proto;
+	desc->host.staid = sta->sta_idx;
+	desc->host.tid = tid;
+	desc->host.vif_idx = aicwf_vif->vif_index;
+
+	if (aicwf_vif->use_4addr && sta->sta_idx < NX_REMOTE_STA_MAX)
+		desc->host.flags = TXU_CNTRL_USE_4ADDR;
+	else
+		desc->host.flags = 0;
+
+	desc->host.packet_len = frame_len;
+
+	txhdr->hw_hdr.cfm.status.value = 0;
+
+	spin_lock_bh(&aicwf_hw->tx_lock);
+	if (aicwf_txq_queue_skb(skb, txq, aicwf_hw, false))
+		aicwf_hwq_process(aicwf_hw, txq->hwq);
+	spin_unlock_bh(&aicwf_hw->tx_lock);
+
+	return NETDEV_TX_OK;
+
+free:
+	dev_kfree_skb_any(skb);
+
+	return NETDEV_TX_OK;
+}
+
+/**
+ * aicwf_start_mgmt_xmit - Transmit a management frame
+ *
+ * @vif: Vif that send the frame
+ * @sta: Destination of the frame. May be NULL if the destiantion is unknown
+ *       to the AP.
+ * @params: Mgmt frame parameters
+ * @offchan: Indicate whether the frame must be send via the offchan TXQ.
+ *           (is is redundant with params->offchan ?)
+ * @cookie: identifies the frame with upper layers
+ *
+ * Return: 0 on success, or a negative error code.
+ */
+
+int aicwf_start_mgmt_xmit(struct aicwf_vif *vif, struct aicwf_sta *sta,
+			  struct cfg80211_mgmt_tx_params *params, bool offchan,
+			  u64 cookie)
+{
+	struct aicwf_hw *aicwf_hw = vif->aicwf_hw;
+	struct aicwf_txhdr *txhdr;
+	struct aicwf_sw_txhdr *sw_txhdr;
+	struct txdesc_api *desc;
+	struct sk_buff *skb;
+	u16 frame_len, headroom;
+	u8 *data;
+	struct aicwf_txq *txq;
+	bool robust;
+	const u8 *buf = params->buf;
+	size_t len = params->len;
+	bool no_cck = params->no_cck;
+
+	if (READ_ONCE(aicwf_hw->regdom_failed))
+		return -EIO;
+
+	dev_dbg(aicwf_hw->dev, "mgmt xmit %x %x ", buf[0], buf[1]);
+
+	headroom = sizeof(struct aicwf_txhdr);
+	frame_len = len;
+
+	/* Set TID and Queues indexes */
+	if (sta) {
+		txq = aicwf_txq_sta_get(sta, 8, aicwf_hw);
+	} else {
+		if (offchan)
+			txq = &aicwf_hw->txq[NX_OFF_CHAN_TXQ_IDX];
+		else
+			txq = aicwf_txq_vif_get(vif, NX_UNK_TXQ_TYPE);
+	}
+
+	/* Ensure that TXQ is active */
+	if (txq->idx == TXQ_INACTIVE) {
+		netdev_dbg(vif->ndev, "txq inactive\n");
+		return -EBUSY;
+	}
+
+	/*
+	 * Create a SK Buff object that will contain the provided data
+	 */
+	skb = dev_alloc_skb(headroom + frame_len);
+
+	if (!skb)
+		return -ENOMEM;
+
+	/*
+	 * Move skb->data pointer in order to reserve room for aicwf_txhdr
+	 * headroom value will be equal to sizeof(struct aicwf_txhdr)
+	 */
+	skb_reserve(skb, headroom);
+
+	/*
+	 * Extend the buffer data area in order to contain the provided packet
+	 * len value (for skb) will be equal to param->len
+	 */
+	data = skb_put(skb, frame_len);
+	/* Copy the provided data */
+	memcpy(data, buf, frame_len);
+
+	robust = ieee80211_is_robust_mgmt_frame(skb);
+
+	/*
+	 * Go back to the beginning of the allocated data area
+	 * skb->data pointer will move backward
+	 */
+	skb_push(skb, headroom);
+
+	/* Fill the TX Header */
+	txhdr = (struct aicwf_txhdr *)skb->data;
+
+	txhdr->hw_hdr.cfm.status.value = 0;
+
+	/* Fill the SW TX Header */
+	sw_txhdr = kmem_cache_alloc(aicwf_hw->sw_txhdr_cache, GFP_ATOMIC);
+	if (unlikely(!sw_txhdr)) {
+		dev_kfree_skb(skb);
+		return -ENOMEM;
+	}
+	txhdr->sw_hdr = sw_txhdr;
+
+	sw_txhdr->txq = txq;
+	sw_txhdr->frame_len = frame_len;
+	sw_txhdr->cookie = cookie;
+	sw_txhdr->aicwf_sta = sta;
+	sw_txhdr->aicwf_vif = vif;
+	sw_txhdr->skb = skb;
+	sw_txhdr->headroom = headroom;
+
+	/* Fill the Descriptor to be provided to the MAC SW */
+	desc = &sw_txhdr->desc;
+
+	desc->host.ethertype = 0;
+	desc->host.staid = (sta) ? sta->sta_idx : 0xFF;
+	desc->host.vif_idx = vif->vif_index;
+	desc->host.tid = 0xFF;
+	desc->host.flags = TXU_CNTRL_MGMT;
+	if (robust)
+		desc->host.flags |= TXU_CNTRL_MGMT_ROBUST;
+
+	desc->host.packet_len = frame_len;
+
+	if (no_cck)
+		desc->host.flags |= TXU_CNTRL_MGMT_NO_CCK;
+
+	spin_lock_bh(&aicwf_hw->tx_lock);
+	if (aicwf_txq_queue_skb(skb, txq, aicwf_hw, false))
+		aicwf_hwq_process(aicwf_hw, txq->hwq);
+	spin_unlock_bh(&aicwf_hw->tx_lock);
+
+	return 0;
+}
+
+/**
+ * aicwf_txdatacfm - FW callback for TX confirmation
+ * @pthis: Main driver data
+ * @host_id: Socket buffer associated with the confirmation
+ *
+ * Context: Called with the TX lock held.
+ * Return: 0 when the confirmation was handled, or a negative error code.
+ */
+int aicwf_txdatacfm(void *pthis, void *host_id)
+{
+	struct aicwf_hw *aicwf_hw = (struct aicwf_hw *)pthis;
+	struct sk_buff *skb = host_id;
+	struct aicwf_txhdr *txhdr;
+	union aicwf_hw_txstatus aicwf_txst;
+	struct aicwf_sw_txhdr *sw_txhdr;
+	struct aicwf_hwq *hwq;
+	struct aicwf_txq *txq;
+	int headroom;
+
+	txhdr = (struct aicwf_txhdr *)skb->data;
+	sw_txhdr = txhdr->sw_hdr;
+
+	/* Read status in the TX control header */
+	aicwf_txst = txhdr->hw_hdr.cfm.status;
+
+	/* Check status in the header. If status is null, it means that the buffer
+	 * was not transmitted and we have to return immediately
+	 */
+	if (aicwf_txst.value == 0)
+		return -1;
+
+	if (aicwf_hw->sdiodev->bus_if->state == BUS_DOWN_ST) {
+		headroom = sw_txhdr->headroom;
+		kmem_cache_free(aicwf_hw->sw_txhdr_cache, sw_txhdr);
+		skb_pull(skb, headroom);
+		consume_skb(skb);
+		return 0;
+	}
+
+	txq = sw_txhdr->txq;
+	/* don't use txq->hwq as it may have changed between push and confirm */
+	hwq = &aicwf_hw->hwq[sw_txhdr->hw_queue];
+	aicwf_txq_confirm_any(aicwf_hw, txq, hwq);
+
+	/* Update txq and HW queue credits */
+	if (sw_txhdr->desc.host.flags & TXU_CNTRL_MGMT) {
+		pr_debug("done=%d retry_required=%d sw_retry_required=%d acknowledged=%d\n",
+			 aicwf_txst.tx_done, aicwf_txst.retry_required,
+			 aicwf_txst.sw_retry_required, aicwf_txst.acknowledged);
+
+		/* Confirm transmission to CFG80211 */
+		cfg80211_mgmt_tx_status(&sw_txhdr->aicwf_vif->wdev, sw_txhdr->cookie,
+					(skb->data + sw_txhdr->headroom),
+					sw_txhdr->frame_len, aicwf_txst.acknowledged,
+					GFP_ATOMIC);
+	} else if ((txq->idx != TXQ_INACTIVE) &&
+			   (aicwf_txst.retry_required || aicwf_txst.sw_retry_required)) {
+		bool sw_retry = (aicwf_txst.sw_retry_required) ? true : false;
+
+		/* Reset the status */
+		txhdr->hw_hdr.cfm.status.value = 0;
+
+		/* The confirmed packet was part of an AMPDU and not acked
+		 * correctly, so reinject it in the TX path to be retried
+		 */
+		aicwf_tx_retry(aicwf_hw, skb, txhdr, sw_retry);
+		return 0;
+	}
+
+	/* STA may have disconnect (and txq stopped) when buffers were stored
+	 * in fw. In this case do nothing when they're returned
+	 */
+	if (txq->idx != TXQ_INACTIVE) {
+		/* continue service period */
+		if (unlikely(txq->push_limit && !aicwf_txq_is_full(txq)))
+			aicwf_txq_add_to_hw_list(txq);
+	}
+
+	if (txhdr->hw_hdr.cfm.ampdu_size)
+		aicwf_hw->stats.ampdus_tx[txhdr->hw_hdr.cfm.ampdu_size - 1]++;
+
+	/* Update statistics */
+	sw_txhdr->aicwf_vif->net_stats.tx_packets++;
+	sw_txhdr->aicwf_vif->net_stats.tx_bytes += sw_txhdr->frame_len;
+
+	/* Release SKBs */
+	headroom = sw_txhdr->headroom;
+	kmem_cache_free(aicwf_hw->sw_txhdr_cache, sw_txhdr);
+	skb_pull(skb, headroom);
+	consume_skb(skb);
+
+	return 0;
+}
+
+/**
+ * aicwf_txq_credit_update - Update credit for one txq
+ *
+ * @aicwf_hw: Driver main data
+ * @sta_idx: STA idx
+ * @tid: TID
+ * @update: offset to apply in txq credits
+ *
+ * Called when fw send ME_TX_CREDITS_UPDATE_IND message.
+ * Apply @update to txq credits, and stop/start the txq if needed
+ */
+void aicwf_txq_credit_update(struct aicwf_hw *aicwf_hw, int sta_idx, u8 tid,
+			     s8 update)
+{
+	struct aicwf_sta *sta;
+	struct aicwf_txq *txq;
+
+	if (sta_idx < 0 || sta_idx >= ARRAY_SIZE(aicwf_hw->sta_table))
+		return;
+
+	spin_lock_bh(&aicwf_hw->tx_lock);
+
+	sta = &aicwf_hw->sta_table[sta_idx];
+	if (!sta->valid || sta->sta_idx != sta_idx)
+		goto out;
+	if (is_multicast_sta(sta_idx) &&
+	    sta->vif_idx >= NX_VIRT_DEV_MAX)
+		goto out;
+
+	txq = aicwf_txq_sta_get(sta, tid, aicwf_hw);
+	if (txq->idx != TXQ_INACTIVE && txq->sta == sta) {
+		if (txq->credits <= 0)
+			aicwf_txq_stop(txq, AICWF_TXQ_STOP_FULL);
+		else
+			aicwf_txq_start(txq, AICWF_TXQ_STOP_FULL);
+	}
+
+out:
+	spin_unlock_bh(&aicwf_hw->tx_lock);
+}
diff --git a/drivers/net/wireless/aic/aic8800_fdrv/aicwf_txq.c b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_txq.c
new file mode 100644
index 000000000000..bcd3640d76bb
--- /dev/null
+++ b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_txq.c
@@ -0,0 +1,797 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ *
+ * Copyright (C) 2020 AIC semiconductor.
+ *
+ * tx queue function
+ *
+ */
+
+#include "aicwf_defs.h"
+#include "aicwf_tx.h"
+
+/*
+ * Utils functions
+ */
+const int nx_tid_prio[NX_NB_TID_PER_STA] = {7, 6, 5, 4, 3, 0, 2, 1};
+
+static int aicwf_txq_sta_idx(struct aicwf_sta *sta, u8 tid)
+{
+	if (is_multicast_sta(sta->sta_idx))
+		return NX_FIRST_VIF_TXQ_IDX + sta->vif_idx;
+
+	return (sta->sta_idx * NX_NB_TXQ_PER_STA) + tid;
+}
+
+static int aicwf_txq_vif_idx(struct aicwf_vif *vif, u8 type)
+{
+	return NX_FIRST_VIF_TXQ_IDX + master_vif_idx(vif) +
+	       (type * NX_VIRT_DEV_MAX);
+}
+
+struct aicwf_txq *aicwf_txq_sta_get(struct aicwf_sta *sta, u8 tid,
+				    struct aicwf_hw *aicwf_hw)
+{
+	if (tid >= NX_NB_TXQ_PER_STA)
+		tid = 0;
+
+	return &aicwf_hw->txq[aicwf_txq_sta_idx(sta, tid)];
+}
+
+struct aicwf_txq *aicwf_txq_vif_get(struct aicwf_vif *vif, u8 type)
+{
+	if (type > NX_UNK_TXQ_TYPE)
+		type = NX_BCMC_TXQ_TYPE;
+
+	return &vif->aicwf_hw->txq[aicwf_txq_vif_idx(vif, type)];
+}
+
+/*
+ * Init/Deinit functions
+ */
+/*
+ * aicwf_txq_init - Initialize a TX queue
+ *
+ * @txq: TX queue to be initialized
+ * @idx: TX queue index
+ * @status: TX queue initial status
+ * @hwq: Associated HW queue
+ * @ndev: Net device this queue belongs to
+ *        (may be null for non netdev txq)
+ *
+ * Each queue is initialized with the credit of @NX_TXQ_INITIAL_CREDITS.
+ */
+static void aicwf_txq_init(struct aicwf_txq *txq, int idx, u8 status,
+			   struct aicwf_hwq *hwq, int tid,
+			   struct aicwf_sta *sta, struct net_device *ndev)
+{
+	int i;
+
+	txq->idx = idx;
+	txq->status = status;
+	txq->credits = NX_TXQ_INITIAL_CREDITS;
+	txq->pkt_sent = 0;
+	skb_queue_head_init(&txq->sk_list);
+	txq->last_retry_skb = NULL;
+	txq->nb_retry = 0;
+	txq->hwq = hwq;
+	txq->sta = sta;
+	for (i = 0; i < NX_USER_MAX; i++)
+		txq->pkt_pushed[i] = 0;
+	txq->push_limit = 0;
+	txq->tid = tid;
+	txq->ps_id = LEGACY_PS_ID;
+	if (idx < NX_FIRST_VIF_TXQ_IDX) {
+		int sta_idx = sta->sta_idx;
+		int tid = idx - (sta_idx * NX_NB_TXQ_PER_STA);
+
+		if (tid < NX_NB_TID_PER_STA)
+			txq->ndev_idx = NX_STA_NDEV_IDX(tid, sta_idx);
+		else
+			txq->ndev_idx = NDEV_NO_TXQ;
+	} else if (idx < NX_FIRST_UNK_TXQ_IDX) {
+		txq->ndev_idx = NX_BCMC_TXQ_NDEV_IDX;
+	} else {
+		txq->ndev_idx = NDEV_NO_TXQ;
+	}
+	txq->ndev = ndev;
+}
+
+/**
+ * aicwf_txq_flush - Flush all buffers queued for a TXQ
+ *
+ * @aicwf_hw: main driver data
+ * @txq: txq to flush
+ */
+void aicwf_txq_flush(struct aicwf_hw *aicwf_hw, struct aicwf_txq *txq)
+{
+	struct sk_buff *skb;
+
+	while ((skb = skb_dequeue(&txq->sk_list)) != NULL) {
+		struct aicwf_sw_txhdr *sw_txhdr =
+			((struct aicwf_txhdr *)skb->data)->sw_hdr;
+
+		kmem_cache_free(aicwf_hw->sw_txhdr_cache, sw_txhdr);
+
+		dev_kfree_skb_any(skb);
+	}
+}
+
+/**
+ * aicwf_txq_deinit - De-initialize a TX queue
+ *
+ * @aicwf_hw: Driver main data
+ * @txq: TX queue to be de-initialized
+ * Any buffer stuck in a queue will be freed.
+ */
+static void aicwf_txq_deinit(struct aicwf_hw *aicwf_hw, struct aicwf_txq *txq)
+{
+	if (txq->idx == TXQ_INACTIVE)
+		return;
+
+	spin_lock_bh(&aicwf_hw->tx_lock);
+	aicwf_txq_del_from_hw_list(txq);
+	txq->idx = TXQ_INACTIVE;
+	spin_unlock_bh(&aicwf_hw->tx_lock);
+
+	aicwf_txq_flush(aicwf_hw, txq);
+}
+
+/**
+ * aicwf_txq_sta_init - Initialize TX queues for a STA
+ *
+ * @aicwf_hw: Main driver data
+ * @aicwf_sta: STA for which tx queues need to be initialized
+ * @status: Initial txq status
+ *
+ * Initialize one TX queue per TID (up to eight) and one management TX
+ * queue for a unicast station, or one TX queue for a multicast station.
+ */
+void aicwf_txq_sta_init(struct aicwf_hw *aicwf_hw, struct aicwf_sta *aicwf_sta,
+			u8 status)
+{
+	struct aicwf_txq *txq;
+	int tid, idx;
+
+	struct aicwf_vif *aicwf_vif = aicwf_hw->vif_table[aicwf_sta->vif_idx];
+
+	idx = aicwf_txq_sta_idx(aicwf_sta, 0);
+
+	for (tid = 0, txq = aicwf_txq_sta_get(aicwf_sta, 0, aicwf_hw);
+	     tid < (is_multicast_sta(aicwf_sta->sta_idx) ? 1 : NX_NB_TXQ_PER_STA);
+	     tid++, txq++) {
+		aicwf_txq_init(txq, idx, status, &aicwf_hw->hwq[aicwf_tid2hwq[tid]], tid,
+			       aicwf_sta, aicwf_vif->ndev);
+		txq->ps_id =
+			aicwf_sta->uapsd_tids & BIT(tid) ? UAPSD_ID : LEGACY_PS_ID;
+		idx++;
+	}
+}
+
+/**
+ * aicwf_txq_sta_deinit - Deinitialize TX queues for a STA
+ *
+ * @aicwf_hw: Main driver data
+ * @aicwf_sta: STA for which tx queues need to be deinitialized
+ */
+void aicwf_txq_sta_deinit(struct aicwf_hw *aicwf_hw, struct aicwf_sta *aicwf_sta)
+{
+	struct aicwf_txq *txq;
+	int tid;
+
+	for (tid = 0, txq = aicwf_txq_sta_get(aicwf_sta, 0, aicwf_hw);
+	     tid < (is_multicast_sta(aicwf_sta->sta_idx) ? 1 : NX_NB_TXQ_PER_STA);
+	     tid++, txq++) {
+		aicwf_txq_deinit(aicwf_hw, txq);
+	}
+}
+
+/**
+ * aicwf_txq_unk_vif_init - Initialize TXQ for unknown STA linked to a vif
+ *
+ * @aicwf_vif: Pointer on VIF
+ */
+void aicwf_txq_unk_vif_init(struct aicwf_vif *aicwf_vif)
+{
+	struct aicwf_hw *aicwf_hw = aicwf_vif->aicwf_hw;
+	struct aicwf_txq *txq;
+	int idx;
+
+	txq = aicwf_txq_vif_get(aicwf_vif, NX_UNK_TXQ_TYPE);
+	idx = aicwf_txq_vif_idx(aicwf_vif, NX_UNK_TXQ_TYPE);
+	aicwf_txq_init(txq, idx, 0, &aicwf_hw->hwq[AICWF_HWQ_VO], TID_MGT, NULL,
+		       aicwf_vif->ndev);
+}
+
+/**
+ * aicwf_txq_unk_vif_deinit - Deinitialize the unknown-STA TX queue for a VIF
+ *
+ * @aicwf_vif: VIF that owns the queue
+ */
+void aicwf_txq_unk_vif_deinit(struct aicwf_vif *aicwf_vif)
+{
+	struct aicwf_txq *txq;
+
+	txq = aicwf_txq_vif_get(aicwf_vif, NX_UNK_TXQ_TYPE);
+	aicwf_txq_deinit(aicwf_vif->aicwf_hw, txq);
+}
+
+/**
+ * aicwf_txq_offchan_init - Initialize the off-channel TX queue
+ *
+ * @aicwf_vif: VIF that owns the queue
+ *
+ * The off-channel queue is active only for the duration of remain-on-channel.
+ */
+void aicwf_txq_offchan_init(struct aicwf_vif *aicwf_vif)
+{
+	struct aicwf_hw *aicwf_hw = aicwf_vif->aicwf_hw;
+	struct aicwf_txq *txq;
+
+	txq = &aicwf_hw->txq[NX_OFF_CHAN_TXQ_IDX];
+	aicwf_txq_init(txq, NX_OFF_CHAN_TXQ_IDX, AICWF_TXQ_STOP_CHAN,
+		       &aicwf_hw->hwq[AICWF_HWQ_VO], TID_MGT, NULL, aicwf_vif->ndev);
+}
+
+/**
+ * aicwf_txq_offchan_deinit - Deinitialize the off-channel TX queue
+ *
+ * @aicwf_vif: Interface that owns the queue
+ *
+ * Any buffer remaining in the queue is freed.
+ */
+void aicwf_txq_offchan_deinit(struct aicwf_vif *aicwf_vif)
+{
+	struct aicwf_txq *txq;
+
+	txq = &aicwf_vif->aicwf_hw->txq[NX_OFF_CHAN_TXQ_IDX];
+	aicwf_txq_deinit(aicwf_vif->aicwf_hw, txq);
+}
+
+/*
+ * Start/Stop functions
+ */
+/**
+ * aicwf_txq_add_to_hw_list - Add TX queue to a HW queue schedule list.
+ *
+ * @txq: TX queue to add
+ *
+ * Add the TX queue if not already present in the HW queue list.
+ * To be called with tx_lock hold
+ */
+void aicwf_txq_add_to_hw_list(struct aicwf_txq *txq)
+{
+	if (!(txq->status & AICWF_TXQ_IN_HWQ_LIST)) {
+		txq->status |= AICWF_TXQ_IN_HWQ_LIST;
+		list_add_tail(&txq->sched_list, &txq->hwq->list);
+		txq->hwq->need_processing = true;
+	}
+}
+
+/**
+ * aicwf_txq_del_from_hw_list - Delete TX queue from a HW queue schedule list.
+ *
+ * @txq: TX queue to delete
+ *
+ * Remove the TX queue from the HW queue list if present.
+ * To be called with tx_lock hold
+ */
+void aicwf_txq_del_from_hw_list(struct aicwf_txq *txq)
+{
+	if (txq->status & AICWF_TXQ_IN_HWQ_LIST) {
+		txq->status &= ~AICWF_TXQ_IN_HWQ_LIST;
+		list_del(&txq->sched_list);
+	}
+}
+
+/**
+ * aicwf_txq_skb_ready - Check if skb are available for the txq
+ *
+ * @txq: Pointer on txq
+ * Return: %true if buffers are ready to be pushed, otherwise %false.
+ */
+static bool aicwf_txq_skb_ready(struct aicwf_txq *txq)
+{
+	return !skb_queue_empty(&txq->sk_list);
+}
+
+/**
+ * aicwf_txq_start - Try to Start one TX queue
+ *
+ * @txq: TX queue to start
+ * @reason: reason why the TX queue is started (among AICWF_TXQ_STOP_xxx)
+ *
+ * Re-start the TX queue for one reason.
+ * If after this the txq is no longer stopped and some buffers are ready,
+ * the TX queue is also added to HW queue list.
+ * To be called with tx_lock hold
+ */
+void aicwf_txq_start(struct aicwf_txq *txq, u16 reason)
+{
+	WARN_ON_ONCE(!txq);
+	if (txq->idx != TXQ_INACTIVE && (txq->status & reason)) {
+		txq->status &= ~reason;
+		if (!aicwf_txq_is_stopped(txq) && aicwf_txq_skb_ready(txq))
+			aicwf_txq_add_to_hw_list(txq);
+	}
+}
+
+/**
+ * aicwf_txq_stop - Stop one TX queue
+ *
+ * @txq: TX queue to stop
+ * @reason: reason why the TX queue is stopped (among AICWF_TXQ_STOP_xxx)
+ *
+ * Stop the TX queue. It will remove the TX queue from HW queue list
+ * To be called with tx_lock hold
+ */
+void aicwf_txq_stop(struct aicwf_txq *txq, u16 reason)
+{
+	WARN_ON_ONCE(!txq);
+	if (txq->idx != TXQ_INACTIVE) {
+		txq->status |= reason;
+		aicwf_txq_del_from_hw_list(txq);
+	}
+}
+
+/**
+ * aicwf_txq_sta_start - Start all TX queues linked to a STA
+ *
+ * @aicwf_sta: STA whose TX queues must be re-started
+ * @reason: Stop-reason bits to clear
+ * @aicwf_hw: Driver main data
+ *
+ * Restart all the TX queues of the STA for the specified reason:
+ * - AICWF_TXQ_STOP_STA_PS: the STA is no longer in power save mode
+ * - AICWF_TXQ_STOP_VIF_PS: the VIF is in power save mode (p2p absence)
+ * - AICWF_TXQ_STOP_CHAN: the STA's VIF is now on the current active channel
+ *
+ * A queue with a ready buffer and no other stop reason is added to its hardware
+ * queue list.
+ *
+ * Context: Called with the TX lock held.
+ */
+void aicwf_txq_sta_start(struct aicwf_sta *aicwf_sta, u16 reason
+						,
+						struct aicwf_hw *aicwf_hw
+)
+{
+	struct aicwf_txq *txq;
+	int tid;
+
+	for (tid = 0, txq = aicwf_txq_sta_get(aicwf_sta, 0, aicwf_hw);
+	     tid < (is_multicast_sta(aicwf_sta->sta_idx) ? 1 : NX_NB_TXQ_PER_STA);
+	     tid++, txq++) {
+		aicwf_txq_start(txq, reason);
+	}
+}
+
+/**
+ * aicwf_txq_sta_stop - Stop all TX queues linked to a STA
+ *
+ * @aicwf_sta: STA whose TX queues must be stopped
+ * @reason: Stop-reason bits to set
+ * @aicwf_hw: Driver main data
+ *
+ * Stop all the TX queues of the STA for the specified reason:
+ * - AICWF_TXQ_STOP_STA_PS: the STA is in power save mode
+ * - AICWF_TXQ_STOP_VIF_PS: the VIF is in power save mode (p2p absence)
+ * - AICWF_TXQ_STOP_CHAN: the STA's VIF is not on the current active channel
+ *
+ * Affected queues are removed from their hardware queue lists.
+ *
+ * Context: Called with the TX lock held.
+ */
+void aicwf_txq_sta_stop(struct aicwf_sta *aicwf_sta, u16 reason
+					   ,
+					   struct aicwf_hw *aicwf_hw
+)
+{
+	struct aicwf_txq *txq;
+	int tid;
+
+	if (!aicwf_sta)
+		return;
+
+	for (tid = 0, txq = aicwf_txq_sta_get(aicwf_sta, 0, aicwf_hw);
+	     tid < (is_multicast_sta(aicwf_sta->sta_idx) ? 1 : NX_NB_TXQ_PER_STA);
+	     tid++, txq++) {
+		aicwf_txq_stop(txq, reason);
+	}
+}
+
+static void aicwf_txq_vif_apply_sta(struct aicwf_hw *aicwf_hw,
+				    struct aicwf_vif *aicwf_vif,
+				    void (*f)(struct aicwf_sta *, u16,
+					      struct aicwf_hw *),
+				    u16 reason)
+{
+	switch (AICWF_VIF_TYPE(aicwf_vif)) {
+	case NL80211_IFTYPE_STATION: {
+		if (!WARN_ON(!aicwf_vif->sta.ap))
+			f(aicwf_vif->sta.ap, reason, aicwf_hw);
+		break;
+	}
+	default:
+		break;
+	}
+}
+
+/**
+ * aicwf_txq_vif_start - Start the TX queues associated with a VIF
+ *
+ * @aicwf_vif: VIF whose queues should be started
+ * @reason: Stop-reason bits to clear
+ * @aicwf_hw: Driver main data
+ *
+ * Iterate over all STAs associated with the VIF and restart their queues for
+ * @reason. This function takes the TX lock.
+ */
+void aicwf_txq_vif_start(struct aicwf_vif *aicwf_vif, u16 reason,
+			 struct aicwf_hw *aicwf_hw)
+{
+	struct aicwf_txq *txq;
+
+	spin_lock_bh(&aicwf_hw->tx_lock);
+
+	aicwf_txq_vif_apply_sta(aicwf_hw, aicwf_vif, aicwf_txq_sta_start,
+				reason);
+
+	txq = aicwf_txq_vif_get(aicwf_vif, NX_BCMC_TXQ_TYPE);
+	aicwf_txq_start(txq, reason);
+	txq = aicwf_txq_vif_get(aicwf_vif, NX_UNK_TXQ_TYPE);
+	aicwf_txq_start(txq, reason);
+
+	spin_unlock_bh(&aicwf_hw->tx_lock);
+}
+
+/**
+ * aicwf_txq_vif_stop - Stop the TX queues associated with a VIF
+ *
+ * @aicwf_vif: VIF whose queues should be stopped
+ * @reason: Stop-reason bits to set
+ * @aicwf_hw: Driver main data
+ *
+ * Iterate over all STAs associated with the VIF and stop their queues for
+ * @reason. This function takes the TX lock.
+ */
+void aicwf_txq_vif_stop(struct aicwf_vif *aicwf_vif, u16 reason,
+			struct aicwf_hw *aicwf_hw)
+{
+	struct aicwf_txq *txq;
+
+	spin_lock_bh(&aicwf_hw->tx_lock);
+
+	aicwf_txq_vif_apply_sta(aicwf_hw, aicwf_vif, aicwf_txq_sta_stop, reason);
+
+	txq = aicwf_txq_vif_get(aicwf_vif, NX_BCMC_TXQ_TYPE);
+	aicwf_txq_stop(txq, reason);
+	txq = aicwf_txq_vif_get(aicwf_vif, NX_UNK_TXQ_TYPE);
+	aicwf_txq_stop(txq, reason);
+
+	spin_unlock_bh(&aicwf_hw->tx_lock);
+}
+
+/**
+ * aicwf_txq_offchan_start - Start the TX queue for off-channel frames
+ *
+ * @aicwf_hw: Driver main data
+ */
+void aicwf_txq_offchan_start(struct aicwf_hw *aicwf_hw)
+{
+	struct aicwf_txq *txq;
+
+	txq = &aicwf_hw->txq[NX_OFF_CHAN_TXQ_IDX];
+	spin_lock_bh(&aicwf_hw->tx_lock);
+	aicwf_txq_start(txq, AICWF_TXQ_STOP_CHAN);
+	spin_unlock_bh(&aicwf_hw->tx_lock);
+}
+
+/*
+ * TXQ queue/schedule functions
+ */
+/**
+ * aicwf_txq_queue_skb - Queue a buffer in a TX queue
+ *
+ * @skb: Buffer to queue
+ * @txq: TX Queue in which the buffer must be added
+ * @aicwf_hw: Driver main data
+ * @retry: Should it be queued in the retry list
+ *
+ * Return: Return 1 if txq has been added to hwq list, 0 otherwise
+ *
+ * Add a buffer in the buffer list of the TX queue
+ * and add this TX queue in the HW queue list if the txq is not stopped.
+ * If this is a retry packet it is added after the last retry packet or at the
+ * beginning if there is no retry packet queued.
+ *
+ * If the STA is in PS mode and this is the first packet queued for this txq
+ * update TIM.
+ *
+ * To be called with tx_lock hold
+ */
+int aicwf_txq_queue_skb(struct sk_buff *skb, struct aicwf_txq *txq,
+			struct aicwf_hw *aicwf_hw, bool retry)
+{
+	if (unlikely(txq->sta && txq->sta->ps.active)) {
+		txq->sta->ps.pkt_ready[txq->ps_id]++;
+		if (txq->sta->ps.pkt_ready[txq->ps_id] == 1)
+			aicwf_set_traffic_status(aicwf_hw, txq->sta, true, txq->ps_id);
+	}
+
+	if (!retry) {
+		/* add buffer in the sk_list */
+		skb_queue_tail(&txq->sk_list, skb);
+	} else {
+		if (txq->last_retry_skb)
+			skb_append(txq->last_retry_skb, skb, &txq->sk_list);
+		else
+			skb_queue_head(&txq->sk_list, skb);
+
+		txq->last_retry_skb = skb;
+		txq->nb_retry++;
+	}
+
+	/* Flowctrl corresponding netdev queue if needed */
+
+	/* If too many buffer are queued for this TXQ stop netdev queue */
+	if (txq->ndev_idx != NDEV_NO_TXQ &&
+	    (skb_queue_len(&txq->sk_list) > AICWF_NDEV_FLOW_CTRL_STOP)) {
+		txq->status |= AICWF_TXQ_NDEV_FLOW_CTRL;
+		netif_stop_subqueue(txq->ndev, txq->ndev_idx);
+	}
+
+	/* add it in the hwq list if not stopped and not yet present */
+	if (!aicwf_txq_is_stopped(txq)) {
+		aicwf_txq_add_to_hw_list(txq);
+		return 1;
+	}
+
+	return 0;
+}
+
+/**
+ * aicwf_txq_confirm_any - Process buffer confirmed by fw
+ *
+ * @aicwf_hw: Driver main data
+ * @txq: TX Queue
+ * @hwq: HW Queue
+ *
+ * Process a buffer returned by the fw. It doesn't check buffer status
+ * and only does systematic counter update:
+ * - hw credit
+ * - buffer pushed to fw
+ *
+ * To be called with tx_lock hold
+ */
+void aicwf_txq_confirm_any(struct aicwf_hw *aicwf_hw, struct aicwf_txq *txq,
+			   struct aicwf_hwq *hwq)
+{
+	if (txq->pkt_pushed[0])
+		txq->pkt_pushed[0]--;
+
+	hwq->need_processing = true;
+	aicwf_hw->stats.cfm_balance[hwq->id]--;
+}
+
+/*
+ * HWQ processing
+ */
+static s8 aicwf_txq_get_credits(struct aicwf_txq *txq)
+{
+	s8 cred = txq->credits;
+	/*
+	 * if destination is in PS mode, push_limit indicates the maximum
+	 * number of packet that can be pushed on this txq.
+	 */
+	if (txq->push_limit && cred > txq->push_limit)
+		cred = txq->push_limit;
+	return cred;
+}
+
+/**
+ * skb_queue_extract - Extract buffer from skb list
+ *
+ * @list: List of skb to extract from
+ * @head: List of skb to append to
+ * @nb_elt: Number of skb to extract
+ *
+ * extract the first @nb_elt of @list and append them to @head
+ * It is assume that:
+ * - @list contains more that @nb_elt
+ * - There is no need to take @list nor @head lock to modify them
+ */
+static void skb_queue_extract(struct sk_buff_head *list,
+			      struct sk_buff_head *head, int nb_elt)
+{
+	int i;
+	struct sk_buff *first, *last, *ptr;
+
+	ptr = list->next;
+	first = ptr;
+	for (i = 0; i < nb_elt; i++)
+		ptr = ptr->next;
+
+	last = ptr->prev;
+
+	/* unlink nb_elt in list */
+	list->qlen -= nb_elt;
+	list->next = ptr;
+	ptr->prev = (struct sk_buff *)list;
+
+	/* append nb_elt at end of head */
+	head->qlen += nb_elt;
+	last->next = (struct sk_buff *)head;
+	head->prev->next = first;
+	first->prev = head->prev;
+	head->prev = last;
+}
+
+/**
+ * aicwf_txq_get_skb_to_push - Get list of buffer to push for one txq
+ *
+ * @txq: TXQ to get buffers from
+ * @sk_list_push: list to update
+ *
+ *
+ * This function will returned a list of buffer to push for one txq.
+ * It takes into account TXQ credits and the power-save push limit.
+ * This allow to get a list that can be pushed without having to test for
+ * hwq/txq status after each push
+ *
+ * Return: %true if the TX queue has no ready buffer after this batch,
+ * otherwise %false.
+ */
+static bool aicwf_txq_get_skb_to_push(struct aicwf_txq *txq,
+				      struct sk_buff_head *sk_list_push)
+{
+	int nb_ready = skb_queue_len(&txq->sk_list);
+	int credits = aicwf_txq_get_credits(txq);
+	bool res = false;
+
+	__skb_queue_head_init(sk_list_push);
+
+	if (credits >= nb_ready) {
+		skb_queue_splice_init(&txq->sk_list, sk_list_push);
+		res = true;
+	} else {
+		skb_queue_extract(&txq->sk_list, sk_list_push, credits);
+
+		/*
+		 * When processing PS service period (i.e. push_limit != 0), no longer
+		 * process this txq if the buffers extracted will complete the SP for
+		 * this txq
+		 */
+		if (txq->push_limit && credits == txq->push_limit)
+			res = true;
+	}
+
+	return res;
+}
+
+/**
+ * aicwf_hwq_process - Process one HW queue list
+ *
+ * @aicwf_hw: Driver main data
+ * @hwq: HW queue to process
+ *
+ * Iterate over all TX queues linked to this hardware queue and push as many
+ * buffers as possible. A TX queue on the list has at least one buffer.
+ * - If a TX queue has no buffer, remove it and process the next queue.
+ * - If a TX queue has no credit or reaches its push limit, remove it and
+ *   process the next queue.
+ * - If the hardware queue is full, preserve fair ordering for the next call.
+ *
+ * To be called when HW queue list is modified:
+ * - when a buffer is pushed on a TX queue
+ * - when new credits are received
+ * - when a STA returns from Power Save mode or receives traffic request.
+ * - when Channel context change
+ *
+ * Context: Called with the TX lock held.
+ */
+void aicwf_hwq_process(struct aicwf_hw *aicwf_hw, struct aicwf_hwq *hwq)
+{
+	struct aicwf_txq *txq, *next;
+
+	hwq->need_processing = false;
+
+	list_for_each_entry_safe(txq, next, &hwq->list, sched_list) {
+		struct aicwf_txhdr *txhdr = NULL;
+		struct sk_buff_head sk_list_push;
+		struct sk_buff *skb;
+		bool txq_empty;
+
+		/* sanity check for debug */
+		WARN_ON_ONCE(!(txq->status & AICWF_TXQ_IN_HWQ_LIST));
+		if (txq->idx == TXQ_INACTIVE) {
+			dev_dbg(aicwf_hw->dev, "txq->idx == TXQ_INACTIVE\n");
+			aicwf_txq_del_from_hw_list(txq);
+			aicwf_txq_flush(aicwf_hw, txq);
+			continue;
+		}
+		WARN_ON_ONCE(txq->idx == TXQ_INACTIVE);
+		WARN_ON_ONCE(txq->credits <= 0);
+		WARN_ON_ONCE(!aicwf_txq_skb_ready(txq));
+
+		txq_empty =
+			aicwf_txq_get_skb_to_push(txq, &sk_list_push);
+		while ((skb = __skb_dequeue(&sk_list_push)) != NULL) {
+			txhdr = (struct aicwf_txhdr *)skb->data;
+			aicwf_tx_push(aicwf_hw, txhdr, 0);
+		}
+
+		if (txq_empty) {
+			aicwf_txq_del_from_hw_list(txq);
+			txq->pkt_sent = 0;
+		} else if (aicwf_txq_is_scheduled(txq)) {
+			/* txq not empty,
+			 * To avoid starving need to process other txq in the list
+			 * For better aggregation, need to send "as many consecutive
+			 * pkt as possible" for he same txq
+			 * ==> Add counter to trigger txq switch
+			 */
+			if (txq->pkt_sent > hwq->size) {
+				txq->pkt_sent = 0;
+				list_rotate_left(&hwq->list);
+			}
+		}
+
+		/* Unable to complete PS traffic request because of hwq credit */
+		if (txq->push_limit && txq->sta) {
+			if (txq->ps_id == LEGACY_PS_ID) {
+				/* for legacy PS abort SP and wait next ps-poll */
+				txq->sta->ps.sp_cnt[txq->ps_id] -= txq->push_limit;
+				txq->push_limit = 0;
+			}
+			/* for u-apsd need to complete the SP to send EOSP frame */
+		}
+		/* restart netdev queue if number of queued buffer is below threshold */
+		if (unlikely(txq->status & AICWF_TXQ_NDEV_FLOW_CTRL) &&
+		    skb_queue_len(&txq->sk_list) < AICWF_NDEV_FLOW_CTRL_RESTART) {
+			txq->status &= ~AICWF_TXQ_NDEV_FLOW_CTRL;
+			netif_wake_subqueue(txq->ndev, txq->ndev_idx);
+		}
+	}
+}
+
+/**
+ * aicwf_hwq_process_all - Process all HW queue list
+ *
+ * @aicwf_hw: Driver main data
+ *
+ * Loop over all HWQ, and process them if needed
+ * To be called with tx_lock hold
+ */
+void aicwf_hwq_process_all(struct aicwf_hw *aicwf_hw)
+{
+	int id;
+
+	for (id = ARRAY_SIZE(aicwf_hw->hwq) - 1; id >= 0; id--) {
+		if (aicwf_hw->hwq[id].need_processing)
+			aicwf_hwq_process(aicwf_hw, &aicwf_hw->hwq[id]);
+	}
+}
+
+static const int nx_txdesc_cnt[] = {
+	NX_TXDESC_CNT0, NX_TXDESC_CNT1, NX_TXDESC_CNT2, NX_TXDESC_CNT3,
+};
+
+/**
+ * aicwf_hwq_init - Initialize all hwq structures
+ *
+ * @aicwf_hw: Driver main data
+ *
+ */
+void aicwf_hwq_init(struct aicwf_hw *aicwf_hw)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(aicwf_hw->hwq); i++) {
+		struct aicwf_hwq *hwq = &aicwf_hw->hwq[i];
+
+		hwq->id = i;
+		hwq->size = nx_txdesc_cnt[i];
+		INIT_LIST_HEAD(&hwq->list);
+	}
+}
