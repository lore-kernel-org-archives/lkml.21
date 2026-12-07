Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611937;
	b=MemA8IawlrzAZJmPIcrHb9XBV1FFj2WaKjL2OVEJIwyfihHlx1LYLuKKLIuELzkC745Z
	 0a2sNSeFXpkwZ5Qbvk4L1LIM1YpZDBbKv81J93BAMaGPxtBeVE6l9HDbVz+yNXbS6Kpf0
	 3Dctjzg80M75lqLQhQaa5GOUEpCglfUQE6/h5QHmti9cuFpc2//ZKlPJ+urBUY0fnNJRx
	 zB6wJD9Tc5Zo9R1hMxwgkaritnrqrG1pdZDlyYkvnL8kLxiESl9g9G79Glk724sMcGo8C
	 4Wyl8MRjCxOIePn89spuLgxF1zU0Iu0mhcQAB61org1Zed2FdMYpi6/FhAMtySvxBVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611937;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=7dcwnJj2vA9bhQKn9/gRxbwaSZ3/ZpAApP3j+tALvFU=;
	b=ynqaaIevZh96DyGhB9UXcGz0H4tr1uJfkWODchH3Bu9DS5iQ+3yr3sisSr696SmXFacR
	 h91gjKkyGM6XPMqAh9fEd1orRunWGOvGvP2p5FcgofLR56pI9GdrbNv80aN0iM+l4QuTe
	 fbtaBMtn+Irx5kXJdjAj9KRlnW3SERk3Fftzfj4SEvRzAoxO5l80ivB/63UYe+/5yhUsH
	 x/KFIgSaKFIH+NEHJVCK3OolXhw1UmstgY0PNzc+1oAMAXC6yj/tNwi/Z+sQd4x3bcpc/
	 Z3u2uzP6fe371ineRbibAB7L0NwbwVLQA5L+SVSy7MZxjN/VMrqd/UP8arFwLFpWV2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mucse.com;
	spf=pass smtp.mailfrom=mucse.com;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1119D606A31F;
	Mon,  7 Dec 2026 02:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1119D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mucse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mucse.com
X-QQ-mid: zesmtpsz3t1796611865t10d2f24e
X-QQ-Originating-IP: 3cVZOWxfe4hqiqRLSngnL6DI9Uiekpj/wsSy9XToSh8=
Received: from nic-Precision-5820-Tower.tail7b ( [203.174.112.180])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 07 Dec 2026 10:51:02 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7039743827607313796
EX-QQ-RecipientCnt: 12
From: Dong Yibo <dong100@mucse.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	u.kleine-koenig@baylibre.com
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dong100@mucse.com,
	yaojun@mucse.com,
	Andrew Lunn <andrew@lunn.ch>
Subject: [PATCH net-next v4 1/5] net: rnpgbe: Add basic ethtool support
Date: Mon,  7 Dec 2026 10:51:00 +0800
Message-ID: <589383052D677C02+20261207025100.2204691-1-dong100@mucse.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <25EA837B857E65F1+20261207024924.2204574-1-dong100@mucse.com>
References: <25EA837B857E65F1+20261207024924.2204574-1-dong100@mucse.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:mucse.com:qybglogicsvrgz:qybglogicsvrgz3a-1
X-QQ-XMAILINFO: MCXpTX1kEWEBDLlB2yN3hyvoEDnHNdXC15GE69UvBXpvFMlb5dRE290E
	SG72IS7BD+NCATfXVOAVlG+9tAusrfYjF+lK1S1+qWZqDbxux+31vYMhAb3FTC76xTp5qj6
	roL63qAOudfKd+05xLRZptn+UKLIlnScssJpQZ5daWOt2yDNCA2QN0RfKT9qVvS0DrArdwq
	GnGZWpxhuPm1iP+4csgRwAjTnJOTdOnsELXoabB9Cb0T+PLGFmsd/DXywvSdylgPzW+1GJQ
	sOJQuvZf/I8kpbzDV5RIZnaisBQ9a1yo+3Obm81ZlQ1nqRgQzar8DIlcZwmh9PD2BsxlfbS
	XtjU7DGv8BkTglh1qqqJ01WuA+ArnY7r2euxeq9ARXBneskpiyN9i1cIlfBPnCqzjNfNWV6
	9OyBzU6daYAl68jwSMV3wkCtBLzGiHYz9gkExgnQJttc9eeaoeM6j8h6wF2V3wAXaPXEjPC
	y0evsrrPgrqhLKo6K2YBvzZZ8mt+jdj9FTua8tle7h+DahujuzuQr0Zov6MeoBAvh3/w42P
	7hSOGysJFXj2vmuctLZfzgGpn+9mOupIA0QprI86Jn/h+/04g3WrSFJA3jkldrdqs7b2ggM
	2Heksbgk1gEJaaG/9W/ZWmYwVVz/UlTXBl7q+/uhy58+frphI1UV1gvYfbo6EpEbL7inpdu
	8o/vRrbgwzpT7NWyGwjYq4GAIyIl//RWlVV7PrOib3kvcOSunWbih2iVp0bQEOYrH1y0zMO
	+sFDqI4lp9508fgyHsoZjIfBeFHQF441KCksSKDDuhKasXxvgIHIDKqF7FWCgvPs5elym1X
	dO/o8jQ2SjdqYGSScun827NwbKjvvgWdVuCzQfqrPADN9Gsc+2HFBO/FFYW/mPQna1CZ22n
	ZdRK/kSSc2xlj5Nk8oxHW1d1tS4r1zgANWjnE/fvtCqeGWZM6A3O5Kx2H4K75UZMdPPETXt
	LpWshBOMWAJrk9eFAVioMs3voy+3GtZ38pDGvFeeDCqjgePOsXbwr27IRGPaQTinB6m3hMp
	5MpLKymhHB5vRscddUXW8oQiZ3w6qI929br7az/0RsuRSlRjVDFZF5PS1+/g8dU7TMzjvj6
	A==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

Add get_drvinfo and get_link callbacks to report the driver name,
PCI bus address, firmware version and carrier state through ethtool.

Signed-off-by: Dong Yibo <dong100@mucse.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/ethernet/mucse/rnpgbe/Makefile    |  1 +
 drivers/net/ethernet/mucse/rnpgbe/rnpgbe.h    |  3 +++
 .../ethernet/mucse/rnpgbe/rnpgbe_ethtool.c    | 25 +++++++++++++++++++
 .../net/ethernet/mucse/rnpgbe/rnpgbe_main.c   |  1 +
 .../net/ethernet/mucse/rnpgbe/rnpgbe_mbx_fw.c |  4 ++-
 5 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c

diff --git a/drivers/net/ethernet/mucse/rnpgbe/Makefile b/drivers/net/ethernet/mucse/rnpgbe/Makefile
index 17574cad392a..4d768324a82c 100644
--- a/drivers/net/ethernet/mucse/rnpgbe/Makefile
+++ b/drivers/net/ethernet/mucse/rnpgbe/Makefile
@@ -9,4 +9,5 @@ rnpgbe-objs := rnpgbe_main.o\
 	       rnpgbe_chip.o\
 	       rnpgbe_mbx.o\
 	       rnpgbe_mbx_fw.o\
+	       rnpgbe_ethtool.o\
 	       rnpgbe_lib.o
diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe.h b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe.h
index 4e9776b28bfb..2fe76c95da7c 100644
--- a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe.h
+++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe.h
@@ -46,6 +46,7 @@ struct mucse_hw {
 	struct mucse_mbx_info mbx;
 	int port;
 	int speed;
+	u32 fw_version;
 	bool link;
 	u16 cycles_per_us;
 	u8 pfvfnum;
@@ -257,6 +258,8 @@ int rnpgbe_set_rx_mode(struct net_device *netdev,
 		       struct netdev_hw_addr_list *mc);
 void rnpgbe_set_link(struct mucse_hw *hw, bool linkup);
 
+extern const struct ethtool_ops rnpgbe_ethtool_ops;
+
 /* Device IDs */
 #define PCI_VENDOR_ID_MUCSE               0x8848
 #define RNPGBE_DEVICE_ID_N500_QUAD_PORT   0x8308
diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c
new file mode 100644
index 000000000000..506233f62698
--- /dev/null
+++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c
@@ -0,0 +1,25 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright(c) 2022 - 2026 Mucse Corporation. */
+
+#include <linux/ethtool.h>
+#include <linux/pci.h>
+
+#include "rnpgbe.h"
+
+static void rnpgbe_get_drvinfo(struct net_device *netdev,
+			       struct ethtool_drvinfo *info)
+{
+	struct mucse *mucse = netdev_priv(netdev);
+	u32 version = mucse->hw.fw_version;
+
+	strscpy(info->driver, KBUILD_MODNAME);
+	strscpy(info->bus_info, pci_name(mucse->pdev));
+	snprintf(info->fw_version, sizeof(info->fw_version), "%u.%u.%u.%u",
+		 version >> 24, (version >> 16) & 0xff,
+		 (version >> 8) & 0xff, version & 0xff);
+}
+
+const struct ethtool_ops rnpgbe_ethtool_ops = {
+	.get_drvinfo = rnpgbe_get_drvinfo,
+	.get_link = ethtool_op_get_link,
+};
diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_main.c b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_main.c
index 708a7297233e..46981ef2542a 100644
--- a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_main.c
+++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_main.c
@@ -250,6 +250,7 @@ static int rnpgbe_add_adapter(struct pci_dev *pdev,
 	}
 
 	netdev->netdev_ops = &rnpgbe_netdev_ops;
+	netdev->ethtool_ops = &rnpgbe_ethtool_ops;
 	netdev->priv_flags |= IFF_UNICAST_FLT;
 	rnpgbe_sw_init(mucse);
 	err = rnpgbe_reset_hw(hw);
diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_mbx_fw.c b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_mbx_fw.c
index c6ce9dbee3d0..4a1893792751 100644
--- a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_mbx_fw.c
+++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_mbx_fw.c
@@ -72,9 +72,11 @@ static int mucse_mbx_get_info(struct mucse_hw *hw)
 	int err;
 
 	err = mucse_fw_send_cmd_wait_resp(hw, &req, &reply);
-	if (!err)
+	if (!err) {
 		hw->pfvfnum = FIELD_GET(GENMASK_U16(7, 0),
 					le16_to_cpu(reply.r.hw_info.pfnum));
+		hw->fw_version = le32_to_cpu(reply.r.hw_info.fw_version);
+	}
 
 	return err;
 }
-- 
2.50.1

