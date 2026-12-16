Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.116
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797400134;
	b=ZcTD7Q/1bca5rGh+P1DO9E0FAFwurStDmPldb1oXJIgZ9UAtlUlu7ONS4K46181rmKGO
	 ZuQOx+pokvNV9gWcb5YcdeRF2xVJZWZ406zfZwHoDIr7Anr/RJq07lq51DXSzYS5fXBy6
	 YJoip7N3kEu7DNLRwscehwIEnsZfNJEVzMx8K3PC+A0tKYpIpZQvsZAnbaCCjxOKCwBCU
	 Zgzr8ocvlHlulA+dmgZI8V0ppeQongPQUag2ZLsaS5dlRr/8F1V+rx6szkqT0lpPMJLM7
	 ZSXWgR88y2ySBs2YhnTytruiYlZKPfNxZGSyj23lYPKNncw9nxfo3DUvhinDLK1Q5vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400134;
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
	bh=OWwdtDwIcdgDAs6AVkVZDgs/ASru/dEiStOR8QH3htw=;
	b=jaQuZINf1kBIeNXsLvoG6PsrQCNZ1NpyynyR93y3NAAbhfq4v+M2tMAg98HYcg4DISP+
	 /YzR7tWhBa7yiEQFg+th+KpI6HeOhYyBD1x55/Zz9VcdaagBkG9zLNp4CiCFv3yMSoAbf
	 5wDlH+wmygaCqvjqgJ6fGXo+8E9TDxX8IkSxoihQLJxQU1qffvP2V9fLnWdiOfnqKUaZ/
	 1vL4yvwFWwLyirlFu18sWfzFm46RQXEFcsq3l8IMSL6CuER5WNi69LV4roG6ejV+b9szJ
	 8iinkBOriLWf1D6Ey9mtHxPqHxh5rOU3KRPYbHcyR/izsa/FpUx0x7MlPVJZ0Taofjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.116
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2116.outbound.protection.partner.outlook.cn [139.219.17.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFB6606A339;
	Wed, 16 Dec 2026 05:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CFB6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=IFVWJtaGLd8WftLH3BrjD8YQQtH4AmXzlUhONxFptFx3HTVYTXP48ViRTTsR77GjmCVDswu0O7S/CkjoqmYWivfS+UkyzaCd+edn1OdWVWWXcOKnbwH+PogyRWXwnlqiHV/6VT5i0SzJAZvtI5EPqcfduWbKyDDZ8xjCHbQ/2TrH4xnExOrR+80OE7u07VRHWrxGVNRTb/rcOxaWjtlruCZu2e41p60NzDzf0weNrPkT0Mr0ArcVvlLNFIFW/f639G24IOCOWoor9sXy/A+HQFahFZPBP++0w+Mxk7n6lCXj7Du6R+/0HSvGngkmtFLPr4evNK980OAibjOMLj+N/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OWwdtDwIcdgDAs6AVkVZDgs/ASru/dEiStOR8QH3htw=;
 b=jRF4xkWSpxo5sJZ37/PeyKTwf5XlQ9SIqC5Leq3TmPWAhU53efylxJrV4F2F89y29+dXGKpQ4ld1RXesqAjm2ff7y8E63fG/mqfLIvwll1DT8EQ5bERSr9wJRWcnvUpQ/+68XgYc33eyPuSBf+lhVobIC1ZJQJilj5IOfWBYI92s/n9Gt0NAKK5LXMusgNa/Sq7FBdqJ642VCPqGBdrJyXJcU6vw1e0gUhfxsCxwcSwdTlGd4TjR9L5X+5nU/N9jHIJh09wPjVVIcSeRbXbj/jSe5TMzuAB0cdzPp+iXggUOY1St0kWc41OZhw+9JoSXWfj2nS5J7FrZ2tNi3jOZ1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) by BJSPR01MB0708.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1e::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 05:48:39 +0000
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 ([fe80::c362:8d6f:de71:524d]) by
 BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn ([fe80::c362:8d6f:de71:524d%7])
 with mapi id 15.21.0688.018; Wed, 16 Dec 2026 05:48:39 +0000
From: Mason Huo <mason.huo@starfivetech.com>
To: Lee Jones <lee@kernel.org>,
	Corey Minyard <corey@minyard.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	Mason Huo <mason.huo@starfivetech.com>
Subject: [PATCH v3 2/3] mfd: Add StarFive JHB100 SuperIO driver
Date: Wed, 16 Dec 2026 13:48:28 +0800
Message-ID: <20261216054829.2287291-3-mason.huo@starfivetech.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216054829.2287291-1-mason.huo@starfivetech.com>
References: <20261216054829.2287291-1-mason.huo@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0011.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::20) To BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0577:EE_|BJSPR01MB0708:EE_
X-MS-Office365-Filtering-Correlation-Id: 618f1f86-95a3-4380-9c23-08df5b383b86
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|52116014|376014|366016|18002099003|22082099003|10067099003|261026121527099003|38350700014|261009223027099003|260925021911599003|260925021311599003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261022075727099003|261102123227099003|260925022911599003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	X15hRDOg4a824n2HWy3/Cno1QIE1LN51eaPZh+uhy/ZaxJEaN7jwKWu0M8+PUUrrLqsSnTWX5+ubJe7igV2UG1izg8qCm6zcQI5cpMVyYaLV6DgTZkklnTv5US4Hvu9nZlxmgTgCWud2q4ANg6EtpmoPl9ok9dHBid7WquucAALIZJtOUwR2ZD34eopCBcUc+2aKIVcyl+T4PiUkvNcuFqBOWQT0wJGJVZf9L9ggiQjSi9I6w3rIfPvOjnedljVMd1UXmnthcE9EyxkbFVCQo++xXqZy2AmxSxJBbhrFwKwk9VvvRGWhQ3ngFIZRIxOsZaVkGR52vhOzqr797TjUMcL545j6szeWLUdI00GG8330bEQRJm2XlXi22iDZWNaSzsj4rn087GTuJy1CIpbuwuShox/PdjZIzhXb4L8zoGf3ISCMME9tqg4TZtdpkAmsFhBkCl0jWMLXIa90i5ekGb4h08yz62/RRbArZwmRGdax8XPxXwLoedRRLdyyz9urAYPHbVxFkGsdVZ7oM9WAuZYr1cZBYiCb1lb7vgMQcP5EjxqFJXVS/bmE7JCgMD4p
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(52116014)(376014)(366016)(18002099003)(22082099003)(10067099003)(261026121527099003)(38350700014)(261009223027099003)(260925021911599003)(260925021311599003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261022075727099003)(261102123227099003)(260925022911599003)(6133799003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rpxec+Lcn2RYzLQz+XQ97J0ZV54HnTZ8pQVkKc0x0uQEW9x/uGEk3csLH+EK?=
 =?us-ascii?Q?FJJYso+Km9HoiaY8+XEsBvQdFPpRxKYH7G4CQgyb58P1mfElO83IUK+a1lCJ?=
 =?us-ascii?Q?jXs6W6l7vrx0DgSfUKtMmGsgK+ozqK8vtG2FJQvL9pGGI5nEw27AYMCCosvP?=
 =?us-ascii?Q?G/o0GHkQP5WPq9BrLugtq+B/at82yHGSCdI3CC+MYP30oJBDQP+tlfgZBHQy?=
 =?us-ascii?Q?u+gb0MEYoGqcbszz3YiuGpYXWs57Otyy9feOBmWHj7PvPsa812sqqz2MRgpN?=
 =?us-ascii?Q?yp3NwRUOyeG1xmy+Aqf+t4GyN8WPHHDXdQEX2XUZEYC6v/TFlXTdZ+wocBrr?=
 =?us-ascii?Q?grkTwe/EKCEFfHKs5YTai3KY5NcbRBBI3Egz/HxN/9ZoMW+w47wwsDmf3+HU?=
 =?us-ascii?Q?6Q/Cl/X+jFttboIGqapx8ihwoIPPgr1AnKmbwBzhh77Y2sAMKjgJP2MpM9mF?=
 =?us-ascii?Q?BEZS4hTu79QYsEDgtZ0x0+9VVqou+Mz1+4MlHVJpissPVbXZ74i2qkvD0W4X?=
 =?us-ascii?Q?uBxQFm/UM+gvMRhq4062sv5tRmv4dbMcQBwX9pyQAItNRd7d+u+GieqyiwAf?=
 =?us-ascii?Q?gRnNSY8IFRdbaEJ2EkHHL+vPa9pPcV1Is549Ntk1YDQO8HhQzMB1psp6pkkL?=
 =?us-ascii?Q?z0k6sF1Sw7tGprqEwtKDm39f696eE1ryZBXvNcTCeENR+s3NL8HNO0y/kzkG?=
 =?us-ascii?Q?+UYIESz+mBojzLjf1NmtgFuh7/roClmEORo5TvyiylfjdyhE2d41AjjJ8lsf?=
 =?us-ascii?Q?BDg5GcA1aqMF8kpNvOjfCpI6wn+rEDQwtxLF+kRHaXPG00J/7YeKHBdblIWT?=
 =?us-ascii?Q?iIHwC0lp8mNqCBczlgRMZS24QmJIsMx1/wiLwnMqmYz4CwUZtaeNFVNnvPFo?=
 =?us-ascii?Q?0HqeaW66C6eRTCxHxniO+88U52oJ5CFVKwK3ATVNtnImNA+BbWA232YSwSLl?=
 =?us-ascii?Q?WTGYgZTKRKVXfP2En6MJbR3rPNsFnz2jw2NiJmmfoXexEwBM/oJVWitnAuTT?=
 =?us-ascii?Q?lKIHf/4stYFdBoGcx0n9uEL4M9EKiG4SwQMPLwRNDyorgkwvwxF27Ub2eoAK?=
 =?us-ascii?Q?S35KR/yYWzorvwNfqypT/9B4RjcfpUFjChxI/1FKIuYGNr53ZbEopRwacWqm?=
 =?us-ascii?Q?ZRUpMG5XXgZZ51qBQLJRjjtIsRwJDM/B5UlRKvJJM7QJizAquMTNuOHKOsMm?=
 =?us-ascii?Q?nbEYLlV11MBNkNVyPDdXLCtA/iCOP9vEq4piA/5ThMmzwiqMYEWuk7uv3mFs?=
 =?us-ascii?Q?NksL+UpU0tUfSpFHfdXN5HwavrOyRq3n4Q0ZmErchxcrQdg2O3BoWuT9qjik?=
 =?us-ascii?Q?74Uxc8v+0enziV+qUAkB+pjE+XOsI8Wl3HJBndXl9fhfYvtjeFwvRPUh6Bqv?=
 =?us-ascii?Q?IFkonpU/rCNVyAAdtgxgWXR4V7gpGoZWYwaCPjyNYHb3Vmty04f5bagEvfHp?=
 =?us-ascii?Q?ZaOHbBqtvaz0QAJFH6N/FfgTGBDS2Blt5mSeQX3h8oDIT68WeduMIffB9gQO?=
 =?us-ascii?Q?H05GtduMUfuqdEQeL402hBbKQIFGaZIPTrQALC6aCkr7PLIfXr2yVHgBb9Ml?=
 =?us-ascii?Q?G262vphRZ3oePbRZPGSIwmrd9ib4b3QfXdajR0mzqW6DVJeJ6Bx21KqFm7vl?=
 =?us-ascii?Q?lMmvHKKU1dSKZ7p4LxIoWNXo6iBXaO1bDHVZzYfCFbFJ4/IPfUj8d7ge5ect?=
 =?us-ascii?Q?zehWFp2TNALmKXY2jJKptOBJ7lfJVf3m2jpXcuCgxDCNO5J0uiNPKBJyGd5S?=
 =?us-ascii?Q?uZdYbHsJOUiWuEt61Dh0kXiXJ30xLgw=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 618f1f86-95a3-4380-9c23-08df5b383b86
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 05:48:38.6017
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xr5q4gA9+14R2PWP8Q9TJAQzm0bWzhcy2HOhgNysbWj1+ca3KX7kvw7+ubPRlzZAKuPhfl1ILK9TFAxwXo0u1VDmK2tbj9VUP26vBC6YEL8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0708

Add a driver for the SuperIO (SIO) blocks of the StarFive JHB100 BMC SoC.
It registers the functions of a block as MFD cells, for now the four
IPMI KCS channels.

Every instance of a function occupies a 0x100 byte register window of
the block. Each cell gets its window as a memory resource, which its
driver maps. The cells carry no interrupt resources, the driver of a
function looks up its interrupts in the SIO node by name. The functions
are described by a table, so adding the remaining ones only takes their
cells and an entry each.

The instances of a function in all SIO blocks are numbered
consecutively, so the platform device id of a KCS cell is its channel
number. The index of an SIO block follows from its address.

Signed-off-by: Mason Huo <mason.huo@starfivetech.com>
---
 MAINTAINERS                       |   6 ++
 drivers/mfd/Kconfig               |  13 +++
 drivers/mfd/Makefile              |   1 +
 drivers/mfd/starfive-jhb100-sio.c | 166 ++++++++++++++++++++++++++++++
 4 files changed, 186 insertions(+)
 create mode 100644 drivers/mfd/starfive-jhb100-sio.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 67ed5e45b61d..53ee9b601dcb 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26834,6 +26834,12 @@ M:	Changhuang Liang <changhuang.liang@starfivetech.com>
 S:	Maintained
 F:	drivers/soc/starfive/socinfo/jhb100-socinfo.c
 
+STARFIVE JHB100 SUPERIO DRIVER
+M:	Mason Huo <mason.huo@starfivetech.com>
+S:	Supported
+F:	Documentation/devicetree/bindings/mfd/starfive,jhb100-sio.yaml
+F:	drivers/mfd/starfive-jhb100-sio.c
+
 STATIC BRANCH/CALL
 M:	Peter Zijlstra <peterz@infradead.org>
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 0a2778052519..3ffa1c2ed81e 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -1633,6 +1633,19 @@ config STMPE_SPI
 	  This is used to enable SPI interface of STMPE
 endmenu
 
+config MFD_STARFIVE_JHB100_SIO
+	tristate "StarFive JHB100 SuperIO"
+	depends on ARCH_STARFIVE || COMPILE_TEST
+	select MFD_CORE
+	help
+	  Support for the SuperIO (SIO) blocks of the StarFive JHB100 BMC SoC.
+	  The host accesses them over the eSPI bus. This driver registers the
+	  functions of each block, e.g. the IPMI KCS channels, which are
+	  handled by their own drivers.
+
+	  This support is also available as a module. If so, the module
+	  will be called starfive-jhb100-sio.
+
 config MFD_SUN6I_PRCM
 	bool "Allwinner A31/A23/A33 PRCM controller"
 	depends on ARCH_SUNXI || COMPILE_TEST
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index 72d3944b0ad8..d4a680fe0e51 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -267,6 +267,7 @@ obj-$(CONFIG_MFD_ALTERA_A10SR)	+= altera-a10sr.o
 obj-$(CONFIG_MFD_ALTERA_SYSMGR) += altera-sysmgr.o
 obj-$(CONFIG_MFD_STPMIC1)	+= stpmic1.o
 obj-$(CONFIG_MFD_SUN4I_GPADC)	+= sun4i-gpadc.o
+obj-$(CONFIG_MFD_STARFIVE_JHB100_SIO)	+= starfive-jhb100-sio.o
 
 obj-$(CONFIG_MFD_STM32_LPTIMER)	+= stm32-lptimer.o
 obj-$(CONFIG_MFD_STM32_TIMERS) 	+= stm32-timers.o
diff --git a/drivers/mfd/starfive-jhb100-sio.c b/drivers/mfd/starfive-jhb100-sio.c
new file mode 100644
index 000000000000..8c8be4a773ae
--- /dev/null
+++ b/drivers/mfd/starfive-jhb100-sio.c
@@ -0,0 +1,166 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * StarFive JHB100 SuperIO (SIO) driver
+ *
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ */
+
+#include <linux/array_size.h>
+#include <linux/err.h>
+#include <linux/ioport.h>
+#include <linux/mfd/core.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+
+#define JHB100_SIO_SIZE		0x1000
+
+/* Every instance of a function occupies a register window of this size */
+#define JHB100_SIO_FUNC_SIZE	0x100
+
+/*
+ * The cells only carry the register window of their instance. The interrupts
+ * are those of the SIO node, the driver of a function looks them up there by
+ * name: its own one, followed by the id of the cell if the block has more than
+ * one instance of the function, and "espi", the eSPI bus reset interrupt, which
+ * all functions of the block share.
+ */
+static const struct resource jhb100_sio_kcs0_resources[] = {
+	DEFINE_RES_MEM(0x200, JHB100_SIO_FUNC_SIZE),
+};
+
+static const struct resource jhb100_sio_kcs1_resources[] = {
+	DEFINE_RES_MEM(0x300, JHB100_SIO_FUNC_SIZE),
+};
+
+static const struct resource jhb100_sio_kcs2_resources[] = {
+	DEFINE_RES_MEM(0x400, JHB100_SIO_FUNC_SIZE),
+};
+
+static const struct resource jhb100_sio_kcs3_resources[] = {
+	DEFINE_RES_MEM(0x500, JHB100_SIO_FUNC_SIZE),
+};
+
+static const struct mfd_cell jhb100_sio_kcs_cells[] = {
+	MFD_CELL_BASIC("starfive-kcs-bmc", jhb100_sio_kcs0_resources, NULL, 0, 0),
+	MFD_CELL_BASIC("starfive-kcs-bmc", jhb100_sio_kcs1_resources, NULL, 0, 1),
+	MFD_CELL_BASIC("starfive-kcs-bmc", jhb100_sio_kcs2_resources, NULL, 0, 2),
+	MFD_CELL_BASIC("starfive-kcs-bmc", jhb100_sio_kcs3_resources, NULL, 0, 3),
+};
+
+/**
+ * struct jhb100_sio_func - a function of the SIO block
+ * @cells: MFD cells of the instances of the function in an SIO block
+ * @num_cells: number of entries in @cells
+ *
+ * The instances of a function in all SIO blocks are numbered consecutively,
+ * so the platform device id of a cell is the system wide instance number,
+ * e.g. the KCS channel number.
+ */
+struct jhb100_sio_func {
+	const struct mfd_cell *cells;
+	unsigned int num_cells;
+};
+
+/* Only the KCS channels are supported so far */
+static const struct jhb100_sio_func jhb100_sio_funcs[] = {
+	{ jhb100_sio_kcs_cells, ARRAY_SIZE(jhb100_sio_kcs_cells) },
+};
+
+/**
+ * struct jhb100_sio_soc_data - SoC specific description of the SIO blocks
+ * @bases: base addresses of the SIO blocks of the SoC
+ * @num_bases: number of entries in @bases
+ */
+struct jhb100_sio_soc_data {
+	const resource_size_t *bases;
+	unsigned int num_bases;
+};
+
+/*
+ * The index of an SIO block is not described in the devicetree, it follows
+ * from the address of the block.
+ */
+static int jhb100_sio_get_index(struct device *dev, resource_size_t start,
+				unsigned int *index)
+{
+	const struct jhb100_sio_soc_data *data;
+	unsigned int i;
+
+	data = device_get_match_data(dev);
+	if (!data)
+		return -ENODEV;
+
+	for (i = 0; i < data->num_bases; i++) {
+		if (data->bases[i] == start) {
+			*index = i;
+			return 0;
+		}
+	}
+
+	return -EINVAL;
+}
+
+static int jhb100_sio_probe(struct platform_device *pdev)
+{
+	const struct jhb100_sio_func *func;
+	struct device *dev = &pdev->dev;
+	unsigned int index, i;
+	struct resource *mem;
+	int rc;
+
+	/*
+	 * The registers are not mapped here, the driver of each function maps
+	 * the register window of its instance.
+	 */
+	mem = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!mem || resource_size(mem) < JHB100_SIO_SIZE)
+		return dev_err_probe(dev, -EINVAL, "Invalid register window\n");
+
+	rc = jhb100_sio_get_index(dev, mem->start, &index);
+	if (rc)
+		return dev_err_probe(dev, rc, "Unknown SIO block %pR\n", mem);
+
+	for (i = 0; i < ARRAY_SIZE(jhb100_sio_funcs); i++) {
+		func = &jhb100_sio_funcs[i];
+
+		rc = devm_mfd_add_devices(dev, index * func->num_cells,
+					  func->cells, func->num_cells, mem, 0,
+					  NULL);
+		if (rc)
+			return dev_err_probe(dev, rc, "Failed to add %s devices\n",
+					     func->cells->name);
+	}
+
+	return 0;
+}
+
+static const resource_size_t jhb100_sio_bases[] = {
+	0x10582000,
+	0x10d82000,
+};
+
+static const struct jhb100_sio_soc_data jhb100_sio_soc_data = {
+	.bases = jhb100_sio_bases,
+	.num_bases = ARRAY_SIZE(jhb100_sio_bases),
+};
+
+static const struct of_device_id jhb100_sio_match[] = {
+	{ .compatible = "starfive,jhb100-sio", .data = &jhb100_sio_soc_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, jhb100_sio_match);
+
+static struct platform_driver jhb100_sio_driver = {
+	.driver = {
+		.name = "starfive-jhb100-sio",
+		.of_match_table = jhb100_sio_match,
+		.suppress_bind_attrs = true,
+	},
+	.probe = jhb100_sio_probe,
+};
+module_platform_driver(jhb100_sio_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Mason Huo <mason.huo@starfivetech.com>");
+MODULE_DESCRIPTION("StarFive JHB100 SuperIO driver");
-- 
2.50.1

