Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797468437;
	b=UMD6BaeE7l8ixB4iO8qF2RxSMH/fqilIS9CF2nZF6K8rsILSBKBjKYvf9sGXfejtl/QF
	 Vjwt/9RGp7ahXNCoghie5FF1065h33Bdtd006UzN7nMJBRU0ndYzNeRnFpLukKP/NORrF
	 wHFKvXGVlvj9HUZYuaCEGiHqivnPXZh72e1vBzmfYyhrNXawPtoiiEJvUfSecKqmW574e
	 Zj1qWf4f2Kf2pNBheESKQgz9jVv1G9NThiRwBDocVrrVsxLVbEIJQtUAicukOI2r32ele
	 4D6V6rjaNQmP4r/Y2i7XQ11sAe1r6yP1oO0ZFgsCjmmGOEzxyQCL6YG3RwZ2n82B8HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468437;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=p+VDB5Wx5hPUj4Ph9UfDvdwRvo5Ph+lj0I1SEDNc+WA=;
	b=pO/gMC9gg602y6yLmMiR2sKUhRnvbzFiRCLuYwCUGStxJBKN76JrQ0ABT7DM2GFCYakS
	 p8MB03DNGWtz6gyMhqY7E+AtyBLI9UZsbxHCV8Pev7fMvHzkEow1VaTi8hkz3DbjcgS65
	 a6r4Ghv+opO2X/Ie7U0HQMiquSSd1nD8uIEOuOW8THeds70pIPet+fCzFe0sNtZh3CV/i
	 kxD8JolD/6KT8UcXLrHrNjBiM1Rni1nald1GJuEtCpm0BMxeAnc8xU9c8Gwj0Xv0vQz0N
	 ZEmsvyh0JgWDHxzhCZqQUnXwV6nX7/nZZRAMcGm4SJlAOlsBg5l71l34J8LBZpA/VCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.138
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2138.outbound.protection.partner.outlook.cn [139.219.17.138])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85700606A33A;
	Thu, 17 Dec 2026 00:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85700606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ktbA4sGVbRM1NDJypr6OThYe2BKlbcmsRo00deMVm9l7OS8CVzv4Qver8VD6edyD5b1J0BJ1Ca11p2xSDs3wztdbGPRWayZbTIWD0XyyDRNKwfMiQH1JIVJPeiIF0wON4CqS4yUXLZ2YqR9rpUD8XNXDcRkOqhEDJMF2egcLFlDn6Gzds5yVT/fzqQ8HzlcBQZ8XCwCc/dhxOFt9UWUt2HnDe4y4/EYFazyUSNJUSAvBiVA5oOCr96lRU1wvDBddGw630xLz1BXtyklSQhPpuzWQ+mY+KL9ggD7rvbPzU805VNkfCRUgKwdSvbqdFVTXZ3dvw5XfrxwtkJUgQ5jkQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p+VDB5Wx5hPUj4Ph9UfDvdwRvo5Ph+lj0I1SEDNc+WA=;
 b=E8OU93zICbQ5aQbawOCND4Kd07DqbwHHcIMOyEycxG6kmOvzY1gSaZDSS2xQM7CzCvopKUqGEyiJmEvL0nSZrAozA35hKrHAWqNnJq3OMNoXBysfVtDTqhTLYwgpuEhZzQ5q9Y1Xhnm2CegCcp/mJSWKTKXonkCAkr2neuCcmvzsKnvTIbTRrDK7MP+qZOl5sqP9GSRf4+6cOma01DDfJOAmQbiegacUTvlVwUGUnuK1HnMpr6j8K9H7o35pwEkJgHt11ikio0VUFEU/vCVY2kYvey9bfpULuQfO8t6lDZJNBJopn5LQYZo02z1QW5w4AhKU4ZvwT69ddi+F6/xj1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) by BJSPR01MB0548.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:10::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 00:47:04 +0000
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 ([fe80::c362:8d6f:de71:524d]) by
 BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn ([fe80::c362:8d6f:de71:524d%7])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 00:47:04 +0000
From: Mason Huo <mason.huo@starfivetech.com>
To: Lee Jones <lee@kernel.org>,
	Corey Minyard <corey@minyard.net>
Cc: mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	Mason Huo <mason.huo@starfivetech.com>
Subject: [PATCH v1 2/2] ipmi: add an StarFive BT BMC driver
Date: Thu, 17 Dec 2026 08:46:51 +0800
Message-ID: <20261217004651.3318830-3-mason.huo@starfivetech.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217004651.3318830-1-mason.huo@starfivetech.com>
References: <20261217004651.3318830-1-mason.huo@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0017.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:5::18) To BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJSPR01MB0577:EE_|BJSPR01MB0548:EE_
X-MS-Office365-Filtering-Correlation-Id: 73ea7bec-6949-4720-b590-08df5bd744d5
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|23010399003|366016|1800799024|18002099003|22082099003|38350700014|10067099003|261022075727099003|261021135927099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|6133799003|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	yn/O9RJSQuj26V7dIDoBnDaZm31G+iflxTNAdC8nL6VIwt2DeI1k8u8plsSQ1p8veLH04dANfEbMxuB1CBkmASkt8KSQDrcaNUs9dpXvolocPksyAYD6LV36ifuHmsBfx2/hmy7NBt1DD+PyNxvbtTOU9H2SZ05ry695H5NEyBnmREJ1hPymdL1vKYJunfR5dvUCM8FyjWnxEWE24bDoly7UpuS+X1/T6Lt+XKjyvsgQrX+f739zWJXTx7YjRHJi6gr6p+Ln4O1jPNe6F+v+Qo3yvK6r3HBw8ePJDQagY56dcZyP1S2T9nFlJqxWOyDCxoabMhgWqgGyaGg7HwWWB/D+RS08jDKtX8DtlYLyy6Xd4uIbMOkr2IinvIAir8lm3n7koGsCvbDg7gKmwiNs/zx5M8NSuOsSfuRPL4sLEZA2S46ulDrznkrvmxo7EnvYe/fKC51mWZIoOFn1U1KNbzUR4DHZ1afCTZD77wFfYmNkdTyzCV6tAq9QcSRb0C1xUm5BY0IqzQI9ncbiJqxTvhnNiOOZirQdUsvtbAoBWDpHtrCQcCo9VNtS1rqtsPc2
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(23010399003)(366016)(1800799024)(18002099003)(22082099003)(38350700014)(10067099003)(261022075727099003)(261021135927099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(6133799003)(5023799004)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1f6rXZmVXdMZaMQp6g9FFXyRHtQKDx9E5vdu677GtLl2iPaoGBlAT7wYXQkR?=
 =?us-ascii?Q?HJRZ8ZJrZGuOjPkZdTYwgaaIvPqjnCmD6/6JJzmAOV6Q9cn1O7GZVIykitRb?=
 =?us-ascii?Q?GHK+LOPeK+mOvekP1zaxoXx/FLT8pq6V9RV50rMMc4/ZoLrhYbEK10Cl3BgN?=
 =?us-ascii?Q?Y01Xb6efHD9ImF70QyYg2G0J3/pqKnI7dGos4fPBv1Z4WmsD638ZSi+b+kMe?=
 =?us-ascii?Q?5te4X2TIXFfYjkQVnEBXwY7s+k+Yc+X14d3bU+X+Ncqi6wc7nenFHu978fBy?=
 =?us-ascii?Q?70BxzSs441gwiHviBdCt1mg3WhNfD6M22b9lhXr82U8QR8yS9DAMauoCCj3a?=
 =?us-ascii?Q?0TAErk8Mat1nyR419o0WO5QVIB2M4zEqBiFDl/COyw9WGo3zwrLyflHol44e?=
 =?us-ascii?Q?+fZ+THnPWRDT1dqmtgm4pAex6MDnHAbFNdYdwlBNdDrEQ1sql86dHXNgv27T?=
 =?us-ascii?Q?53zLAgAKJfyd98SGaCITeAtfKOHDiO9zZSok+iaGopTPW881VzLEQ4zitR5P?=
 =?us-ascii?Q?eybYl0e7HcbRpmKMCXXiFpQ20uPWSfdkZ2xKigh8+vMe6xLSRHrXnrZRMMWR?=
 =?us-ascii?Q?jbvyD3kGy1PwrYeHe8o7kRtaK+x5yei1AEfZN+n1OPVQIE/NW0xLDH5Aj0eK?=
 =?us-ascii?Q?ayGDjzRVxvBRm1nN/Ut2bcVzGeksfAOq4x07GTEW2Sue77BvNz37hU+uazru?=
 =?us-ascii?Q?h4i+2Mgd9g2dp4WqQNJ9oZXDPeqdnpJ7+AtkmcY4NDC9g2bAYdKKm2eSKxgv?=
 =?us-ascii?Q?rwTVJgpgteks0jwMAfo6LBZA13GIcJJ45uhgaz/s4UKYt3pDr5WHunGIBbQb?=
 =?us-ascii?Q?OnwWL2BJl+0Gn395Mhsv4bN6Rvma4pRvyyLoWPCxvf96/iy/vkAwrmJM6/a9?=
 =?us-ascii?Q?nfX1Y3FrdcURPh3Laemv0N13/HPcbUmiOdyCahWVXYq8RkVh4t0oG2IUxWk9?=
 =?us-ascii?Q?NQienzSJjfXX8zZJL4UcNuxomjgxDA9/3lJ1WG/P7bqjE/NdSeMk9eMDUX6n?=
 =?us-ascii?Q?GSExSBKcXHw6D5Zu7nGhcoiWZU22Qdsb3jjXfEkYkJo8lqHJl9mLKp8zt9Eq?=
 =?us-ascii?Q?0DXn2hHv9nHgU8OKTuqTLvQUzFsJOn547sRQ9LxJ0bTFU5je/Xdxm+iINiSw?=
 =?us-ascii?Q?z0vZNQg0aTnR/re2XqerZqr2GLeYSHT438dmyuxgKWOY5k++/OOvWFjEcqI4?=
 =?us-ascii?Q?VEry6U+2N5Uq+YOFNokAKs0vSs38792VaOowwpVb8XxyapulcL28zIJKXC/t?=
 =?us-ascii?Q?WxxTVAEtlD6xSwiTdGj3N1PxMxd3eTwo4FmPxNLAAzhsT5dF4fBmJV9ZIrqz?=
 =?us-ascii?Q?et70Q0Epuz0vfh9SasI/xBqb+U0C5Vz2prG37npp2DrwW3HN7/Ln/t7CHmqn?=
 =?us-ascii?Q?wgoIH9FETJmf5sfGOWXpQZEI0/wmU2U1GirmpGKC/gp9JqQMEoDxAUcWe9Bx?=
 =?us-ascii?Q?5pqkvp+VB9LIfA2II7Efgk7TbIAUCAw7l6zWQAnePiVpoxRXOb4SsltJJJij?=
 =?us-ascii?Q?hY9aA0ZChxuxBpqRiGcxpqE0549WVx4PK8EZXSYJuh53WuxONKbexzipchAs?=
 =?us-ascii?Q?m2k07ZjDg/Vw/HTl+rI6AaZVBLlt0KyGRSWpdcQTEw7FCWF7YlBKSBgo1REn?=
 =?us-ascii?Q?11Vo5P7xS/+3fGvCmJipM3+gHwZOv89Z1K+ZK/9t0rG1qznPMmbX0zmNXQ72?=
 =?us-ascii?Q?m0sLppiCEa+9uyhbBqMGQW/pRxB/tE61f3AqOeFcNBqQ5bLSLECm87JJ7YGM?=
 =?us-ascii?Q?+8UwJVjmXXSIrdBqVdbxsxn05j9jySo=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73ea7bec-6949-4720-b590-08df5bd744d5
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 00:47:04.1986
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 68vq2F373pEbVnwxHq+U4ZFfg4rEHANFQ0NB8xbKB7dyd5Dw8CEeVoaF4Qmo7QjbAfcSYALz+SIQDmEInk4Erf7zxNSSXCcdVv8szdzbVCQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0548

The BT (Block Transfer) interface is used to perform in-band IPMI
communication between a host and its BMC. Entire messages are buffered
before sending a notification to the other end, host or BMC, that
there is data to be read. Usually, the host emits requests and the BMC
responses but the specification provides a mean for the BMC to send
SMS Attention (BMC-to-Host attention or System Management Software
attention) messages.

On the StarFive JHB100 SoC the BT channels are functions of the SuperIO
(SIO) blocks. The driver binds to the BT cells registered by the SIO MFD
driver: the platform device id of a cell is the system wide channel
number, which names the misc device, and the interrupts, "bt<n>" and
"espi", are looked up in the SIO node.

Signed-off-by: Mason Huo <mason.huo@starfivetech.com>
---
 MAINTAINERS                         |   5 +
 drivers/char/ipmi/Kconfig           |  13 +
 drivers/char/ipmi/Makefile          |   1 +
 drivers/char/ipmi/bt_bmc_starfive.c | 568 ++++++++++++++++++++++++++++
 4 files changed, 587 insertions(+)
 create mode 100644 drivers/char/ipmi/bt_bmc_starfive.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 53ee9b601dcb..9f2b76d14a97 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26795,6 +26795,11 @@ F:	Documentation/devicetree/bindings/phy/starfive,jh7110-usb-phy.yaml
 F:	drivers/phy/starfive/phy-jh7110-pcie.c
 F:	drivers/phy/starfive/phy-jh7110-usb.c
 
+STARFIVE JHB100 BT-BMC DRIVER
+M:	Mason Huo <mason.huo@starfivetech.com>
+S:	Supported
+F:	drivers/char/ipmi/bt_bmc_starfive.c
+
 STARFIVE JHB100 CLOCK DRIVERS
 M:	Changhuang Liang <changhuang.liang@starfivetech.com>
 S:	Supported
diff --git a/drivers/char/ipmi/Kconfig b/drivers/char/ipmi/Kconfig
index 538a7d3c65bf..519aa3d7ce9c 100644
--- a/drivers/char/ipmi/Kconfig
+++ b/drivers/char/ipmi/Kconfig
@@ -186,6 +186,19 @@ config ASPEED_BT_IPMI_BMC
 	  found on Aspeed SOCs (AST2400 and AST2500). The driver
 	  implements the BMC side of the BT interface.
 
+config STARFIVE_BT_IPMI_BMC
+	depends on MFD_STARFIVE_JHB100_SIO || COMPILE_TEST
+	depends on HAS_IOMEM
+	tristate "StarFive BT IPMI BMC driver"
+	help
+	  Provides a driver for the BT (Block Transfer) IPMI interface
+	  found on StarFive SoCs. The driver implements the BMC side of
+	  the BT interface. The BT channels are functions of the SuperIO
+	  blocks of the SoC, whose driver instantiates them.
+
+	  This support is also available as a module.  If so, the module
+	  will be called bt_bmc_starfive.
+
 config SSIF_IPMI_BMC
 	tristate "SSIF IPMI BMC driver"
 	depends on I2C && I2C_SLAVE
diff --git a/drivers/char/ipmi/Makefile b/drivers/char/ipmi/Makefile
index 4ea450a82242..d1dedae1cb65 100644
--- a/drivers/char/ipmi/Makefile
+++ b/drivers/char/ipmi/Makefile
@@ -26,6 +26,7 @@ obj-$(CONFIG_IPMI_KCS_BMC_SERIO) += kcs_bmc_serio.o
 obj-$(CONFIG_IPMI_KCS_BMC_CDEV_IPMI) += kcs_bmc_cdev_ipmi.o
 obj-$(CONFIG_ASPEED_BT_IPMI_BMC) += bt-bmc.o
 obj-$(CONFIG_ASPEED_KCS_IPMI_BMC) += kcs_bmc_aspeed.o
+obj-$(CONFIG_STARFIVE_BT_IPMI_BMC) += bt_bmc_starfive.o
 obj-$(CONFIG_NPCM7XX_KCS_IPMI_BMC) += kcs_bmc_npcm7xx.o
 obj-$(CONFIG_IPMB_DEVICE_INTERFACE) += ipmb_dev_int.o
 obj-$(CONFIG_SSIF_IPMI_BMC) += ssif_bmc.o
diff --git a/drivers/char/ipmi/bt_bmc_starfive.c b/drivers/char/ipmi/bt_bmc_starfive.c
new file mode 100644
index 000000000000..5814f633a034
--- /dev/null
+++ b/drivers/char/ipmi/bt_bmc_starfive.c
@@ -0,0 +1,568 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2024 StarFive Technology Co., Ltd.
+ */
+
+#include <linux/atomic.h>
+#include <linux/bt-bmc.h>
+#include <linux/errno.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/mfd/core.h>
+#include <linux/miscdevice.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/poll.h>
+#include <linux/sched.h>
+#include <linux/spinlock.h>
+#include <linux/sprintf.h>
+#include <linux/timer.h>
+
+/* Prefix of the misc device name exposed to userspace, e.g. ipmi-bt-host0 */
+#define DEVICE_NAME	"ipmi-bt-host"
+#define DRIVER_NAME	"starfive-bt-bmc"
+
+#define BT_CTRL				0x0
+#define   BT_CTRL_B_BUSY		BIT(7)
+#define   BT_CTRL_H_BUSY		BIT(6)
+#define   BT_CTRL_OEM0			BIT(5)
+#define   BT_CTRL_SMS_ATN		BIT(4)
+#define   BT_CTRL_B2H_ATN		BIT(3)
+#define   BT_CTRL_H2B_ATN		BIT(2)
+#define   BT_CTRL_CLR_RD_PTR		BIT(1)
+#define   BT_CTRL_CLR_WR_PTR		BIT(0)
+#define BT_BMC2HOST			0x04
+#define BT_IRQ_BMC			0x08
+#define   BT_IRQ_BMC_HWRST_EN		BIT(0)
+#define   BT_IRQ_BMC_ATN_EN		BIT(1)
+#define   BT_IRQ_BMC_ALL_EN		GENMASK(1, 0)
+#define   BT_IRQ_BMC_HWRST_STS		BIT(3)
+#define   BT_IRQ_BMC_ATN_STS		BIT(4)
+#define   BT_IRQ_BMC_ALL_STS		GENMASK(4, 3)
+
+#define BT_LOCAL_INT_STATUS		0x07
+
+#define BT_BMC_BUFFER_SIZE		256
+#define BT_BMC_POLL_INTERVAL		500
+
+struct starfive_bt_bmc {
+	struct device		*dev;
+	struct miscdevice	miscdev;
+	void __iomem		*base;
+	int			irq;
+	wait_queue_head_t	queue;
+	struct timer_list	poll_timer;
+	/* Serialises read() and write() against each other. */
+	struct mutex		mutex;
+	/*
+	 * Serialises accesses to BT_IRQ_BMC, which holds both the enable
+	 * bits and the write-1-to-clear status bits.
+	 */
+	spinlock_t		irq_lock;
+	atomic_t		open_count;
+};
+
+static u8 bt_inb(struct starfive_bt_bmc *bt, int reg)
+{
+	return readb(bt->base + reg);
+}
+
+static void bt_outb(struct starfive_bt_bmc *bt, u8 data, int reg)
+{
+	writeb(data, bt->base + reg);
+}
+
+static void clr_rd_ptr(struct starfive_bt_bmc *bt)
+{
+	bt_outb(bt, BT_CTRL_CLR_RD_PTR, BT_CTRL);
+}
+
+static void clr_wr_ptr(struct starfive_bt_bmc *bt)
+{
+	bt_outb(bt, BT_CTRL_CLR_WR_PTR, BT_CTRL);
+}
+
+static void clr_h2b_atn(struct starfive_bt_bmc *bt)
+{
+	bt_outb(bt, BT_CTRL_H2B_ATN, BT_CTRL);
+}
+
+static void set_b_busy(struct starfive_bt_bmc *bt)
+{
+	if (!(bt_inb(bt, BT_CTRL) & BT_CTRL_B_BUSY))
+		bt_outb(bt, BT_CTRL_B_BUSY, BT_CTRL);
+}
+
+static void clr_b_busy(struct starfive_bt_bmc *bt)
+{
+	if (bt_inb(bt, BT_CTRL) & BT_CTRL_B_BUSY)
+		bt_outb(bt, BT_CTRL_B_BUSY, BT_CTRL);
+}
+
+static void set_b2h_atn(struct starfive_bt_bmc *bt)
+{
+	bt_outb(bt, BT_CTRL_B2H_ATN, BT_CTRL);
+}
+
+static u8 bt_read(struct starfive_bt_bmc *bt)
+{
+	return bt_inb(bt, BT_BMC2HOST);
+}
+
+static ssize_t bt_readn(struct starfive_bt_bmc *bt, u8 *buf, size_t n)
+{
+	size_t i;
+
+	for (i = 0; i < n; i++)
+		buf[i] = bt_read(bt);
+
+	return n;
+}
+
+static void bt_write(struct starfive_bt_bmc *bt, u8 c)
+{
+	bt_outb(bt, c, BT_BMC2HOST);
+}
+
+static ssize_t bt_writen(struct starfive_bt_bmc *bt, const u8 *buf, size_t n)
+{
+	size_t i;
+
+	for (i = 0; i < n; i++)
+		bt_write(bt, buf[i]);
+
+	return n;
+}
+
+static void set_sms_atn(struct starfive_bt_bmc *bt)
+{
+	bt_outb(bt, BT_CTRL_SMS_ATN, BT_CTRL);
+}
+
+static struct starfive_bt_bmc *file_starfive_bt_bmc(struct file *file)
+{
+	return container_of(file->private_data, struct starfive_bt_bmc, miscdev);
+}
+
+static int starfive_bt_bmc_open(struct inode *inode, struct file *file)
+{
+	struct starfive_bt_bmc *bt = file_starfive_bt_bmc(file);
+
+	if (atomic_inc_return(&bt->open_count) == 1) {
+		clr_b_busy(bt);
+		return stream_open(inode, file);
+	}
+
+	atomic_dec(&bt->open_count);
+	return -EBUSY;
+}
+
+/*
+ * The BT (Block Transfer) interface means that entire messages are
+ * buffered by the host before a notification is sent to the BMC that
+ * there is data to be read. The first byte is the length and the
+ * message data follows. The read operation just tries to capture the
+ * whole before returning it to userspace.
+ *
+ * BT Message format :
+ *
+ *    Byte 1  Byte 2     Byte 3  Byte 4  Byte 5:N
+ *    Length  NetFn/LUN  Seq     Cmd     Data
+ *
+ */
+static ssize_t starfive_bt_bmc_read(struct file *file, char __user *buf,
+				    size_t count, loff_t *ppos)
+{
+	struct starfive_bt_bmc *bt = file_starfive_bt_bmc(file);
+	u8 kbuffer[BT_BMC_BUFFER_SIZE];
+	ssize_t ret;
+	u8 len;
+
+	/* Room for at least the length byte and one byte of message data */
+	if (count < 2)
+		return -EINVAL;
+
+	if (wait_event_interruptible(bt->queue,
+				     bt_inb(bt, BT_CTRL) & BT_CTRL_H2B_ATN))
+		return -ERESTARTSYS;
+
+	mutex_lock(&bt->mutex);
+
+	if (unlikely(!(bt_inb(bt, BT_CTRL) & BT_CTRL_H2B_ATN))) {
+		ret = -EIO;
+		goto out_unlock;
+	}
+
+	set_b_busy(bt);
+	clr_rd_ptr(bt);
+
+	/*
+	 * The BT frames start with the message length, which does not
+	 * include the length byte. We pass the length back to userspace
+	 * as well.
+	 */
+	len = bt_read(bt);
+
+	/*
+	 * Leave H2B_ATN set if the frame does not fit, so that the request
+	 * is not lost and can be read again with a large enough buffer.
+	 */
+	if (len + 1 > count) {
+		clr_b_busy(bt);
+		ret = -EMSGSIZE;
+		goto out_unlock;
+	}
+
+	clr_h2b_atn(bt);
+
+	kbuffer[0] = len;
+	bt_readn(bt, kbuffer + 1, len);
+
+	ret = len + 1;
+	if (copy_to_user(buf, kbuffer, ret))
+		ret = -EFAULT;
+
+	clr_b_busy(bt);
+
+out_unlock:
+	mutex_unlock(&bt->mutex);
+	return ret;
+}
+
+/*
+ * BT Message response format :
+ *
+ *    Byte 1  Byte 2     Byte 3  Byte 4  Byte 5  Byte 6:N
+ *    Length  NetFn/LUN  Seq     Cmd     Code    Data
+ */
+static ssize_t starfive_bt_bmc_write(struct file *file, const char __user *buf,
+				     size_t count, loff_t *ppos)
+{
+	struct starfive_bt_bmc *bt = file_starfive_bt_bmc(file);
+	u8 kbuffer[BT_BMC_BUFFER_SIZE];
+	ssize_t ret;
+
+	/* Check if the message size is valid. */
+	if (count < 5 || count > sizeof(kbuffer))
+		return -EINVAL;
+
+	/*
+	 * Fetch the whole response before touching the hardware, so that a
+	 * fault never leaves a partial frame in the buffer.
+	 */
+	if (copy_from_user(kbuffer, buf, count))
+		return -EFAULT;
+
+	/*
+	 * There's no interrupt for the host clearing H_BUSY or B2H_ATN, the
+	 * poll timer wakes us up to check them again.
+	 */
+	if (wait_event_interruptible(bt->queue,
+				     !(bt_inb(bt, BT_CTRL) &
+				       (BT_CTRL_H_BUSY | BT_CTRL_B2H_ATN))))
+		return -ERESTARTSYS;
+
+	mutex_lock(&bt->mutex);
+
+	if (unlikely(bt_inb(bt, BT_CTRL) &
+		     (BT_CTRL_H_BUSY | BT_CTRL_B2H_ATN))) {
+		ret = -EIO;
+		goto out_unlock;
+	}
+
+	clr_wr_ptr(bt);
+	bt_writen(bt, kbuffer, count);
+	set_b2h_atn(bt);
+
+	ret = count;
+
+out_unlock:
+	mutex_unlock(&bt->mutex);
+	return ret;
+}
+
+static long starfive_bt_bmc_ioctl(struct file *file, unsigned int cmd,
+				  unsigned long param)
+{
+	struct starfive_bt_bmc *bt = file_starfive_bt_bmc(file);
+
+	switch (cmd) {
+	case BT_BMC_IOCTL_SMS_ATN:
+		set_sms_atn(bt);
+		return 0;
+	}
+
+	return -EINVAL;
+}
+
+static int starfive_bt_bmc_release(struct inode *inode, struct file *file)
+{
+	struct starfive_bt_bmc *bt = file_starfive_bt_bmc(file);
+
+	atomic_dec(&bt->open_count);
+	set_b_busy(bt);
+
+	return 0;
+}
+
+static __poll_t starfive_bt_bmc_poll(struct file *file, poll_table *wait)
+{
+	struct starfive_bt_bmc *bt = file_starfive_bt_bmc(file);
+	__poll_t mask = 0;
+	u8 ctrl;
+
+	poll_wait(file, &bt->queue, wait);
+
+	ctrl = bt_inb(bt, BT_CTRL);
+
+	if (ctrl & BT_CTRL_H2B_ATN)
+		mask |= EPOLLIN;
+
+	if (!(ctrl & (BT_CTRL_H_BUSY | BT_CTRL_B2H_ATN)))
+		mask |= EPOLLOUT;
+
+	return mask;
+}
+
+static const struct file_operations starfive_bt_bmc_fops = {
+	.owner		= THIS_MODULE,
+	.open		= starfive_bt_bmc_open,
+	.read		= starfive_bt_bmc_read,
+	.write		= starfive_bt_bmc_write,
+	.release	= starfive_bt_bmc_release,
+	.poll		= starfive_bt_bmc_poll,
+	.unlocked_ioctl	= starfive_bt_bmc_ioctl,
+};
+
+/*
+ * The BT interrupt only reports new requests from the host. Nothing tells
+ * the BMC that the host has taken a response, i.e. that H_BUSY and B2H_ATN
+ * are clear again, so the writers have to be woken up periodically no matter
+ * whether the BT interrupt is used.
+ */
+static void poll_timer(struct timer_list *t)
+{
+	struct starfive_bt_bmc *bt = timer_container_of(bt, t, poll_timer);
+
+	wake_up(&bt->queue);
+	mod_timer(&bt->poll_timer,
+		  jiffies + msecs_to_jiffies(BT_BMC_POLL_INTERVAL));
+}
+
+static irqreturn_t starfive_bt_bmc_irq(int irq, void *arg)
+{
+	struct starfive_bt_bmc *bt = arg;
+	u8 reg;
+
+	/*
+	 * The write-back of the status bits also rewrites the enable bits,
+	 * don't let it undo a concurrent update of them.
+	 */
+	spin_lock(&bt->irq_lock);
+	reg = readb(bt->base + BT_IRQ_BMC);
+	if (!(reg & BT_IRQ_BMC_ALL_STS)) {
+		spin_unlock(&bt->irq_lock);
+		return IRQ_NONE;
+	}
+
+	/* The status bits are write-1-to-clear. */
+	writeb(reg, bt->base + BT_IRQ_BMC);
+	spin_unlock(&bt->irq_lock);
+
+	dev_dbg(bt->dev, "irq status %x\n", reg);
+
+	if (reg & BT_IRQ_BMC_ATN_STS)
+		wake_up(&bt->queue);
+
+	if (reg & BT_IRQ_BMC_HWRST_STS)
+		dev_dbg(bt->dev, "HW reset IRQ detected.\n");
+
+	return IRQ_HANDLED;
+}
+
+/*
+ * The BT interrupt enable bits are lost on an eSPI bus reset, so they are
+ * set both at probe time and from the eSPI bus reset handler.
+ */
+static void starfive_bt_set_local_irq(struct starfive_bt_bmc *bt, bool enable)
+{
+	unsigned long flags;
+	u8 reg;
+
+	spin_lock_irqsave(&bt->irq_lock, flags);
+	reg = readb(bt->base + BT_IRQ_BMC);
+	if (enable)
+		reg |= BT_IRQ_BMC_ALL_EN;
+	else
+		reg &= ~BT_IRQ_BMC_ALL_EN;
+	/*
+	 * The status bits are write-1-to-clear, writing back a pending one
+	 * would acknowledge the event before the IRQ handler has seen it.
+	 */
+	reg &= ~BT_IRQ_BMC_ALL_STS;
+	writeb(reg, bt->base + BT_IRQ_BMC);
+	spin_unlock_irqrestore(&bt->irq_lock, flags);
+}
+
+/*
+ * "espi" is a dedicated interrupt line which carries a single event: the
+ * host has de-asserted the eSPI bus reset of the SIO block this channel
+ * belongs to. It is shared by all functions of that SIO block, which all
+ * have to reprogram their registers when it fires, and there is no status
+ * bit to test, so the event is claimed unconditionally.
+ */
+static irqreturn_t starfive_espi_rst_deassert_irq(int irq, void *arg)
+{
+	struct starfive_bt_bmc *bt = arg;
+
+	if (bt->irq >= 0)
+		starfive_bt_set_local_irq(bt, true);
+
+	if (atomic_read(&bt->open_count) == 1)
+		clr_b_busy(bt);
+
+	return IRQ_HANDLED;
+}
+
+/*
+ * The cells of the SIO driver have no interrupt resources. The interrupts are
+ * those of the SIO block: "bt<n>" for channel <n> of the block, which is the
+ * id of the cell, and "espi". Without the BT interrupt the driver falls back
+ * to polling.
+ */
+static int starfive_bt_bmc_config_irq(struct starfive_bt_bmc *bt,
+				      struct platform_device *pdev)
+{
+	struct platform_device *sio = to_platform_device(pdev->dev.parent);
+	const struct mfd_cell *cell = mfd_get_cell(pdev);
+	struct device *dev = &pdev->dev;
+	int rc, rst_irq;
+	char name[16];
+
+	if (!cell)
+		return -ENODEV;
+
+	rst_irq = platform_get_irq_byname(sio, "espi");
+	if (rst_irq < 0)
+		return rst_irq;
+
+	snprintf(name, sizeof(name), "bt%d", cell->id);
+	bt->irq = platform_get_irq_byname_optional(sio, name);
+	if (bt->irq >= 0) {
+		rc = devm_request_irq(dev, bt->irq, starfive_bt_bmc_irq,
+				      IRQF_SHARED, dev_name(dev), bt);
+		if (rc < 0) {
+			dev_warn(dev, "Unable to request IRQ %d\n", bt->irq);
+			bt->irq = rc;
+		} else {
+			starfive_bt_set_local_irq(bt, true);
+		}
+	}
+
+	/*
+	 * The eSPI reset handler looks at bt->irq and rewrites BT_IRQ_BMC, so
+	 * it must only be installed once the BT interrupt setup is final.
+	 */
+	rc = devm_request_irq(dev, rst_irq, starfive_espi_rst_deassert_irq,
+			      IRQF_SHARED | IRQF_TRIGGER_RISING,
+			      dev_name(dev), bt);
+	if (rc < 0) {
+		if (bt->irq >= 0)
+			starfive_bt_set_local_irq(bt, false);
+		return dev_err_probe(dev, rc,
+				     "Unable to request espi reset IRQ %d\n",
+				     rst_irq);
+	}
+
+	return 0;
+}
+
+static int starfive_bt_bmc_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct starfive_bt_bmc *bt;
+	int rc;
+
+	/*
+	 * The SIO driver numbers the BT channels of all SIO blocks
+	 * consecutively, the platform device id is the channel number.
+	 */
+	if (pdev->id < 0)
+		return dev_err_probe(dev, -EINVAL, "Unable to determine the channel\n");
+
+	bt = devm_kzalloc(dev, sizeof(*bt), GFP_KERNEL);
+	if (!bt)
+		return -ENOMEM;
+
+	dev_set_drvdata(&pdev->dev, bt);
+	bt->dev = dev;
+
+	bt->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(bt->base))
+		return PTR_ERR(bt->base);
+
+	mutex_init(&bt->mutex);
+	spin_lock_init(&bt->irq_lock);
+	init_waitqueue_head(&bt->queue);
+
+	atomic_set(&bt->open_count, 0);
+
+	bt->miscdev.minor	= MISC_DYNAMIC_MINOR;
+	bt->miscdev.name	= devm_kasprintf(dev, GFP_KERNEL, "%s%d",
+						 DEVICE_NAME, pdev->id);
+	if (!bt->miscdev.name)
+		return -ENOMEM;
+	bt->miscdev.fops	= &starfive_bt_bmc_fops;
+	bt->miscdev.parent = dev;
+	rc = misc_register(&bt->miscdev);
+	if (rc) {
+		dev_err(dev, "Unable to register misc device\n");
+		return rc;
+	}
+
+	rc = starfive_bt_bmc_config_irq(bt, pdev);
+	if (rc)
+		goto rel_miscdev;
+
+	if (bt->irq >= 0)
+		dev_dbg(dev, "Using IRQ %d\n", bt->irq);
+	else
+		dev_dbg(dev, "No IRQ, using polling\n");
+
+	timer_setup(&bt->poll_timer, poll_timer, 0);
+	bt->poll_timer.expires = jiffies + msecs_to_jiffies(10);
+	add_timer(&bt->poll_timer);
+
+	clr_b_busy(bt);
+
+	return 0;
+
+rel_miscdev:
+	misc_deregister(&bt->miscdev);
+
+	return rc;
+}
+
+static void starfive_bt_bmc_remove(struct platform_device *pdev)
+{
+	struct starfive_bt_bmc *bt = dev_get_drvdata(&pdev->dev);
+
+	timer_shutdown_sync(&bt->poll_timer);
+	misc_deregister(&bt->miscdev);
+}
+
+static struct platform_driver starfive_bt_bmc_driver = {
+	.driver = {
+		.name		= DRIVER_NAME,
+		.suppress_bind_attrs = true,
+	},
+	.probe = starfive_bt_bmc_probe,
+	.remove = starfive_bt_bmc_remove,
+};
+
+module_platform_driver(starfive_bt_bmc_driver);
+
+MODULE_ALIAS("platform:" DRIVER_NAME);
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Mason Huo <mason.huo@starfivetech.com>");
+MODULE_DESCRIPTION("StarFive device interface to the IPMI BT device");
-- 
2.43.0

