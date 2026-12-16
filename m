Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.116
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797400134;
	b=tDVb/EZXeBcqVd2yb0orLCSOY5g+pg+OOj33qEIs8PhYz1BDxWdPoxqGEjcLNc7XepwS
	 jwGQ8wtJPN/7lORB216F4qTgQmsYJTmWrj2aaGXE2s3SbknDNyxKffJ1yr4FWdZUINkhX
	 gFlta6x6qp30pPe1AZUQIjpCKXvVRh/lMynlp7xflpeL3IG+P2RH1rTwAfjq107WXNKj+
	 kDXVHgnaQhbItVKv5LXTWcNJJxyXB0Sw6sNL7q7w7wDoSWJY4EoNHvmWymKsQB+80KDok
	 FoOe3NuP7n14aj5Bf/KeuEwLfEwJNXJkcLVSduuW0FZjW6Osd3MSkaVT1mdWpam2EDg==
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
	bh=tUyTXfel3+9kKzDMY0WitsPeTOlSM54q+8NwXwswt94=;
	b=Mj9/kN7S/WrSag4Xot/W+snqVYl8+2et6wvvFwAWdHAbhUKwMoxLLAyBff+vNLR7a4DX
	 naUpelTxbOyvNf7/2Jn/2GY5PkQGgivLwW5voWYA+P7YDOx3HAnfr96n/0sRnmzwEaILT
	 qTsze6er22di07ZSeiUPplKdpcybiKUvZNKrcYPcUfOw6WPc6Hpb8wW2O1JlfNHAmaEgj
	 yVqOIyGBvpbv1HelitrAu6/NT1GavDXyitL/e2PLzg2hSWA22brIHWvZt8HZlJ0vHvecE
	 tflbtN9uy5bFkqAfJXmk0Ds4VLyxpL67z7MH9xt34OrMTm3lWcpfOrH6BioldojCNfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.116
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2116.outbound.protection.partner.outlook.cn [139.219.17.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5662D606A33B;
	Wed, 16 Dec 2026 05:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5662D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Rg/g36nVQ/op6cBKatlhbkwBfogQ+04gQ+RPPaGd0ZVvd8pjoIlja3PT85k1HPh4WrpQDzyxI75ctgXcLAg10Sgz/d5TctP64susT+N955zwVJ0jGojKwIbttPcH8f8iEMixGs50vRls6EAsJUudlaKOWXwqH++lkwJZL6Dy2T/jQhhOOVzfujrNAIdWBqCT+o6Hbb9PJYFHZTJTTdfGqbIj9r3DWSZe1tlUJvajCkI8wpwxw2ZWjZyzAFV8tt6ysFqqYRA1Y9lbfscO/jitEqBI6IH7cd4Pt94+9psr01rzBRLFek7M3p796fLrnz8jO+1Fv6XvHkLcBrtTx/n8xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tUyTXfel3+9kKzDMY0WitsPeTOlSM54q+8NwXwswt94=;
 b=kuYfmS9L+3oEvcM+hYaOF+m60HeM9Y0rIpUNnok0gy6CdBn/Uwa2wS8tX7UeBmh7cL6vaQPI7W3Bq18hAQQhDIVPL1t3C23TAxO8nsg0dgoto2zEHWVmWDEsn1TRBKcxetnoKloCDzEHyh9xQJ+ePymqvKBH/3mwdC82i9S3OowwiFSHNYwlF1ai//1aNiQEew1ZinmTy/3V0XBll04Xyxr98hMadEys8xS2pKpwjB7Bb1OxKbAYm5Ftkw1eMEDosgvGf4kj1dyKEQtzRHC5Hpn0/NeBylCrdNGXiKEv+Kcz0MTfAZ32jhux+IopA42Bq6Nr0W7cobQ+VOm2N7/vYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) by BJSPR01MB0708.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1e::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 05:48:40 +0000
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 ([fe80::c362:8d6f:de71:524d]) by
 BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn ([fe80::c362:8d6f:de71:524d%7])
 with mapi id 15.21.0688.018; Wed, 16 Dec 2026 05:48:40 +0000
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
Subject: [PATCH v3 3/3] ipmi: Add StarFive KCS BMC driver
Date: Wed, 16 Dec 2026 13:48:29 +0800
Message-ID: <20261216054829.2287291-4-mason.huo@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 00a88784-ba0b-4c20-95b6-08df5b383c00
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|52116014|376014|366016|18002099003|22082099003|10067099003|261026121527099003|38350700014|261009223027099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261022075727099003|261102123227099003|261021135927099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	kfmyfzx+EmuxHgTNXxO8H647Vx5kMy1kttxPheK6si6GH6Qv4zQ9pLR4fi8tXn5uJ9OhmDf7AdAQTPA9CQNPXLwOwAVOdsl01Ep0lmsLlom1K7dXUziAaVTrUfS5bQ0ktVHozotlxjPxY3dgsYOKuyqkPZ0qXL8bkyCVBXgEmgU8N49Phu6gpV7y/3rRLq2pB5Udf+ZBRQF9LWkh+yNcbiigm1wqcki1VbSQkYIy/ZpcPZBqb4uQk7ik9moA4wMGAdf7or5aVoeyiKaSp6/jFasLXB9qksDwVMhUOKlDQwpBi/3bM3NCxZMFKenVR12TCSY/Y1w45wpGbivFYSHK3QCBOdjCkQGdKYKy76Xmcf2TQLtap8FlsCzWtgglF5XtCqWk0gptJ+cukeMUD4J08qSy8528jqJ4qSWzIfL31HsrocB6uSDBAqdZvEDgAJfumL3pJio+LxkzwtykN7i8WUOWr8eHdLjBte3EHU66CkM99q/aRDTQ8WPP91xlviwG7c5nYu6w3UxyIPYEvOHxbK4dd8A9iH7HHEMzBgMFl7qzxXrgBEeFQoG9rK8bLGBH
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(52116014)(376014)(366016)(18002099003)(22082099003)(10067099003)(261026121527099003)(38350700014)(261009223027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261022075727099003)(261102123227099003)(261021135927099003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DYhd+60W77MkO10RlLlWKqjReR5yud4pO0TvaVP3XUwbcLhC2T1dUxYIysxd?=
 =?us-ascii?Q?Fq3TtBXl9aONSan2U1uv4/WG3Z0xtf5U6+YgAljhFQs6KqPlBO8ieIB3Rm0x?=
 =?us-ascii?Q?6cGTJdaGNg5ADGPMLeeKA7RpI+0xjJyvAUoV1UfCa/W+M5Z0bjgi9pfvQBRi?=
 =?us-ascii?Q?IqrihZHU73W9O1RLDTTMvuYqGL9oXdnMZuSzkSuIMExa1NRhlEBNK0SK07f7?=
 =?us-ascii?Q?h+X5t2snO8rki9N9iMoBYi+gNfIkiaJ8JhD9WnSKRU8Dqf+1r8J4vD4OETeR?=
 =?us-ascii?Q?H574NEXbDmVx0sHCHx4HZzv+8rsyyiYORj9CzL7zEAVmZDOBVG9srCi++rrs?=
 =?us-ascii?Q?8iKCOg6nzmeIEN7uNfWd+IM39eNKxvrUsC3pG/ZQq7Df+gRbJI/uu4bXK8Tp?=
 =?us-ascii?Q?NlvsuLTaljJ3jXgjMosTmskApDbldHTijIf33QWZIX4m3IelY2CzC96YuwS1?=
 =?us-ascii?Q?ptUUl9ImPf2BbZD8Mnq13hycYmMZWf+FpX0g9Ek9zy0+Onjbov+CbqMRIdgD?=
 =?us-ascii?Q?iLn+gqi2MJ/AJ4CX4lkc1ktd6BgiLBdbH0i95/bBg+u2P7Fy3YcBdoXywmVt?=
 =?us-ascii?Q?lvVb3TNzk5C16oxIDqvfZN+Q4AFdQPfqNX0hzjWjrMDwMs79IXe7A40xZNmE?=
 =?us-ascii?Q?Nh98VQDCnJ293yLewgDD7H7Uvm9kFA0wMdTjiTL3CORj0bM+YQgD3qrROj9c?=
 =?us-ascii?Q?Pec0AngA//P55HPjHmeqZOMd2r77Io3JKyV6K7Qdu0/G8RO8SJGi++1Q+Hm2?=
 =?us-ascii?Q?pkA54UbP7L0xnn9cuW7lGBUKngYWGg7EYrkrIRIObI/flu7TFA4qLlIKW8XG?=
 =?us-ascii?Q?QRVIgyr1Z+jpGFyxGiwNy63ELF8Wiv+FqRXE7VkTDzxyIyW7D2sGeIusHF+F?=
 =?us-ascii?Q?COAAAhXm56OSNa0e2RVbBMejWdroH+hc7p/ata+TTDsJoAxo1YBnEHwjOBD3?=
 =?us-ascii?Q?TOvdkRHK4ZgXPi6e6gzBovCdsHzO9Se/kha1dZAk7eR1VOHY0mbpqZFQUUXN?=
 =?us-ascii?Q?IdsO4CDhT8t73zhMdrSfCZ28A5bKSMwPQJt3hprtJ7rffa1Fs/oJBNOAgD7p?=
 =?us-ascii?Q?eTtgAfkOO4oaKI+Qv6iLb23IJvvYmxoULS3FVns3MHIzXJ3osIQ0ESQqVbrr?=
 =?us-ascii?Q?aI7AJuH42qfkb6SyanMgR2DSJdNHc5492nDLAeKj299Naz7w6oYUhjr4c01R?=
 =?us-ascii?Q?pnFmKHnvGM1CB19RU6oHOPm54NZS0DlTppo13EYwm9zvgvEHlKj0QD8eHrGH?=
 =?us-ascii?Q?7VCthNEkAaJm4M2RKw8p8VVjBCON12Lu+76IrHley1dL+D4715inQ+1hVnqL?=
 =?us-ascii?Q?o/+sZ6uC+tBCojdtU0ue9QHJnt8KkcT6QLnB1462hu2rCgXZT3m8YsmAd2hP?=
 =?us-ascii?Q?4e8yLln60sPWGzXuV9HdoinFTJ5OeYvdRHR7ZnDDA6OFrm8rUfC+T17c+Tcd?=
 =?us-ascii?Q?tF4g02VXpQ+F0Iw4yM1aR8hvmBCggmwbLqtuMQubdlY6lrGV7g9I7Hq0Uzk7?=
 =?us-ascii?Q?8TtpV06akrhrtig+0urQO+vPf82CR5WrraIudDpZd33ZSIaOS60QqvSNo4Pt?=
 =?us-ascii?Q?aIZmuUsW57E0F10nZfjy4mSdA+vT9+8b7z8jiYj/166jP5sXd9y7oaRc1N0C?=
 =?us-ascii?Q?0BUU+5CrCDDrNOsiqPOqABoToiSKVv6SD6E8qcjL1qohJhfY0VX/FW18Tcxg?=
 =?us-ascii?Q?8etkuhR8DLRlStQm+FtOmRMCiPda8Os44F9uI3jkuxD4uj8Xc1Ero33cyO2Y?=
 =?us-ascii?Q?URI2ZSbt2nHjz9Crr6l4+uO7tWZdCRg=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00a88784-ba0b-4c20-95b6-08df5b383c00
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 05:48:39.4091
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZNVy54tNgh19H23JZX5XE2LAfRdKPsZiUYAyDeKJ1TxIw6vr+Fgf2cksV8xGG2ydhByQmX24H/86ZtdaVO/TJ8hqDPOE2DK5mD68j4gpf9o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0708

This driver exposes the Keyboard Controller Style (KCS) interface on
StarFive SoCs as a character device. Such SOCs are commonly used
as a BaseBoard Management Controller (BMC) on a server board, and KCS
interface is commonly used to perform the in-band IPMI communication
between the server and its BMC.

Signed-off-by: Mason Huo <mason.huo@starfivetech.com>
---
 MAINTAINERS                          |   5 +
 drivers/char/ipmi/Kconfig            |  16 ++
 drivers/char/ipmi/Makefile           |   1 +
 drivers/char/ipmi/kcs_bmc_starfive.c | 281 +++++++++++++++++++++++++++
 4 files changed, 303 insertions(+)
 create mode 100644 drivers/char/ipmi/kcs_bmc_starfive.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 53ee9b601dcb..b1e02a7fa6e5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26815,6 +26815,11 @@ S:	Supported
 F:	Documentation/devicetree/bindings/interrupt-controller/starfive,jhb100-intc.yaml
 F:	drivers/irqchip/irq-starfive-jhb100-intc.c
 
+STARFIVE JHB100 KCS-BMC DRIVER
+M:	Mason Huo <mason.huo@starfivetech.com>
+S:	Supported
+F:	drivers/char/ipmi/kcs_bmc_starfive.c
+
 STARFIVE JHB100 PINCTRL DRIVERS
 M:	Changhuang Liang <changhuang.liang@starfivetech.com>
 M:	Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
diff --git a/drivers/char/ipmi/Kconfig b/drivers/char/ipmi/Kconfig
index 538a7d3c65bf..118f901a4e28 100644
--- a/drivers/char/ipmi/Kconfig
+++ b/drivers/char/ipmi/Kconfig
@@ -149,6 +149,22 @@ config NPCM7XX_KCS_IPMI_BMC
 	  This support is also available as a module.  If so, the module
 	  will be called kcs_bmc_npcm7xx.
 
+config STARFIVE_KCS_IPMI_BMC
+	depends on MFD_STARFIVE_JHB100_SIO || COMPILE_TEST
+	depends on HAS_IOMEM
+	select IPMI_KCS_BMC
+	select REGMAP_MMIO
+	tristate "StarFive KCS IPMI BMC driver"
+	help
+	  Provides a driver for the KCS (Keyboard Controller Style) IPMI
+	  interface found on StarFive SoCs.
+
+	  The driver implements the BMC side of the KCS controller, it
+	  provides the access of KCS IO space for BMC side.
+
+	  This support is also available as a module.  If so, the module
+	  will be called kcs_bmc_starfive.
+
 config IPMI_KCS_BMC_CDEV_IPMI
 	depends on IPMI_KCS_BMC
 	tristate "IPMI character device interface for BMC KCS devices"
diff --git a/drivers/char/ipmi/Makefile b/drivers/char/ipmi/Makefile
index 4ea450a82242..800d570dd4dc 100644
--- a/drivers/char/ipmi/Makefile
+++ b/drivers/char/ipmi/Makefile
@@ -27,5 +27,6 @@ obj-$(CONFIG_IPMI_KCS_BMC_CDEV_IPMI) += kcs_bmc_cdev_ipmi.o
 obj-$(CONFIG_ASPEED_BT_IPMI_BMC) += bt-bmc.o
 obj-$(CONFIG_ASPEED_KCS_IPMI_BMC) += kcs_bmc_aspeed.o
 obj-$(CONFIG_NPCM7XX_KCS_IPMI_BMC) += kcs_bmc_npcm7xx.o
+obj-$(CONFIG_STARFIVE_KCS_IPMI_BMC) += kcs_bmc_starfive.o
 obj-$(CONFIG_IPMB_DEVICE_INTERFACE) += ipmb_dev_int.o
 obj-$(CONFIG_SSIF_IPMI_BMC) += ssif_bmc.o
diff --git a/drivers/char/ipmi/kcs_bmc_starfive.c b/drivers/char/ipmi/kcs_bmc_starfive.c
new file mode 100644
index 000000000000..51ddf474a382
--- /dev/null
+++ b/drivers/char/ipmi/kcs_bmc_starfive.c
@@ -0,0 +1,281 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ */
+
+#include <linux/bits.h>
+#include <linux/errno.h>
+#include <linux/err.h>
+#include <linux/interrupt.h>
+#include <linux/mfd/core.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/spinlock.h>
+#include <linux/sprintf.h>
+
+#include "kcs_bmc_device.h"
+
+#define DEVICE_NAME		"starfive-kcs-bmc"
+
+/* Register offsets in the register window of a channel */
+#define KCS_DO			0x0
+#define KCS_DI			0x4
+#define KCS_STS			0x8
+
+#define KCS_INT			0xc
+#define   KCS_INT_IBF_EN	BIT(0)
+#define   KCS_INT_IBF_STS	BIT(1)
+
+struct starfive_kcs_bmc {
+	struct kcs_bmc_device kcs_bmc;
+	struct regmap *map;
+	/* Protects ie_en and serialises every write to KCS_INT */
+	spinlock_t ie_lock;
+	/* Shadow of the KCS_INT enable bits, restored after eSPI bus reset */
+	u32 ie_en;
+};
+
+static inline struct starfive_kcs_bmc *
+to_starfive_kcs_bmc(struct kcs_bmc_device *kcs_bmc)
+{
+	return container_of(kcs_bmc, struct starfive_kcs_bmc, kcs_bmc);
+}
+
+static u8 starfive_kcs_inb(struct kcs_bmc_device *kcs_bmc, u32 reg)
+{
+	struct starfive_kcs_bmc *priv = to_starfive_kcs_bmc(kcs_bmc);
+	u32 val = 0;
+	int rc;
+
+	rc = regmap_read(priv->map, reg, &val);
+	WARN(rc != 0, "regmap_read() failed: %d\n", rc);
+
+	return rc == 0 ? (u8)val : 0;
+}
+
+static void starfive_kcs_outb(struct kcs_bmc_device *kcs_bmc, u32 reg, u8 data)
+{
+	struct starfive_kcs_bmc *priv = to_starfive_kcs_bmc(kcs_bmc);
+	int rc;
+
+	rc = regmap_write(priv->map, reg, data);
+	WARN(rc != 0, "regmap_write() failed: %d\n", rc);
+}
+
+static void starfive_kcs_updateb(struct kcs_bmc_device *kcs_bmc,
+				 u32 reg, u8 mask, u8 data)
+{
+	struct starfive_kcs_bmc *priv = to_starfive_kcs_bmc(kcs_bmc);
+	int rc;
+
+	rc = regmap_update_bits(priv->map, reg, mask, data);
+	WARN(rc != 0, "regmap_update_bits() failed: %d\n", rc);
+}
+
+/*
+ * Write the shadow of the enable bits to KCS_INT. KCS_INT_IBF_STS is a
+ * read-only mirror of the IBF flag in KCS_STS, which the hardware clears
+ * once KCS_DI has been read, so only the enable bits are ever written.
+ */
+static void starfive_kcs_write_ie(struct starfive_kcs_bmc *priv)
+{
+	int rc;
+
+	lockdep_assert_held(&priv->ie_lock);
+
+	rc = regmap_write(priv->map, KCS_INT, priv->ie_en);
+	WARN(rc != 0, "regmap_write() failed: %d\n", rc);
+}
+
+static void starfive_kcs_irq_mask_update(struct kcs_bmc_device *kcs_bmc,
+					 u8 mask, u8 state)
+{
+	struct starfive_kcs_bmc *priv = to_starfive_kcs_bmc(kcs_bmc);
+	unsigned long flags;
+
+	/* The hardware has no OBE interrupt */
+	if (!(mask & KCS_BMC_EVENT_TYPE_IBF))
+		return;
+
+	spin_lock_irqsave(&priv->ie_lock, flags);
+	if (state & KCS_BMC_EVENT_TYPE_IBF)
+		priv->ie_en |= KCS_INT_IBF_EN;
+	else
+		priv->ie_en &= ~KCS_INT_IBF_EN;
+	starfive_kcs_write_ie(priv);
+	spin_unlock_irqrestore(&priv->ie_lock, flags);
+}
+
+static void starfive_kcs_hw_init(struct starfive_kcs_bmc *priv)
+{
+	unsigned long flags;
+
+	/* Restore the enables, e.g. after an eSPI bus reset */
+	spin_lock_irqsave(&priv->ie_lock, flags);
+	starfive_kcs_write_ie(priv);
+	spin_unlock_irqrestore(&priv->ie_lock, flags);
+}
+
+static irqreturn_t starfive_kcs_irq(int irq, void *arg)
+{
+	/* The interrupt deasserts once the client has read IDR */
+	return kcs_bmc_handle_event(arg);
+}
+
+/*
+ * "espi" is a dedicated interrupt line which carries a single event: the
+ * host has de-asserted the eSPI bus reset of the SIO block this channel
+ * belongs to. The line is requested with IRQF_SHARED only because every
+ * function of that SIO block (KCS, BT, mailbox, ...) listens to the same
+ * event and has to reprogram its own registers when it fires. It is not
+ * shared with unrelated interrupt sources and there is no per-function
+ * status bit to test, so each occurrence is relevant to all handlers and is
+ * claimed unconditionally. Rewriting KCS_INT from the shadow is idempotent.
+ */
+static irqreturn_t starfive_espi_rst_deassert_irq(int irq, void *arg)
+{
+	struct kcs_bmc_device *kcs_bmc = arg;
+	struct starfive_kcs_bmc *priv = to_starfive_kcs_bmc(kcs_bmc);
+
+	starfive_kcs_hw_init(priv);
+
+	return IRQ_HANDLED;
+}
+
+/*
+ * The cells of the SIO driver have no interrupt resources. The interrupts are
+ * those of the SIO block: "kcs<n>" for channel <n> of the block, which is the
+ * id of the cell, and "espi".
+ */
+static int starfive_kcs_config_irq(struct kcs_bmc_device *kcs_bmc,
+				   struct platform_device *pdev)
+{
+	struct platform_device *sio = to_platform_device(pdev->dev.parent);
+	const struct mfd_cell *cell = mfd_get_cell(pdev);
+	struct device *dev = &pdev->dev;
+	char name[16];
+	int rc, irq;
+
+	if (!cell)
+		return -ENODEV;
+
+	snprintf(name, sizeof(name), "kcs%d", cell->id);
+	irq = platform_get_irq_byname(sio, name);
+	if (irq < 0)
+		return irq;
+
+	rc = devm_request_irq(dev, irq, starfive_kcs_irq, 0,
+			      dev_name(dev), kcs_bmc);
+	if (rc < 0)
+		return dev_err_probe(dev, rc,
+				     "Unable to request kcs IRQ %d\n", irq);
+
+	irq = platform_get_irq_byname(sio, "espi");
+	if (irq < 0)
+		return irq;
+
+	rc = devm_request_irq(dev, irq, starfive_espi_rst_deassert_irq,
+			      IRQF_SHARED | IRQF_TRIGGER_RISING,
+			      dev_name(dev), kcs_bmc);
+	if (rc < 0)
+		return dev_err_probe(dev, rc,
+				     "Unable to request espi reset IRQ %d\n", irq);
+
+	return 0;
+}
+
+static const struct regmap_config starfive_kcs_regmap_config = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = KCS_INT,
+};
+
+static const struct kcs_bmc_device_ops starfive_kcs_ops = {
+	.irq_mask_update = starfive_kcs_irq_mask_update,
+	.io_inputb = starfive_kcs_inb,
+	.io_outputb = starfive_kcs_outb,
+	.io_updateb = starfive_kcs_updateb,
+};
+
+static int starfive_kcs_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct starfive_kcs_bmc *priv;
+	struct kcs_bmc_device *kcs_bmc;
+	void __iomem *base;
+	int rc;
+
+	if (pdev->id < 0)
+		return dev_err_probe(dev, -EINVAL, "Unable to determine the channel\n");
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	spin_lock_init(&priv->ie_lock);
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	priv->map = devm_regmap_init_mmio(dev, base, &starfive_kcs_regmap_config);
+	if (IS_ERR(priv->map))
+		return dev_err_probe(dev, PTR_ERR(priv->map),
+				     "Couldn't create regmap\n");
+
+	kcs_bmc = &priv->kcs_bmc;
+	kcs_bmc->dev = dev;
+	kcs_bmc->channel = pdev->id;
+	kcs_bmc->ioreg.idr = KCS_DI;
+	kcs_bmc->ioreg.odr = KCS_DO;
+	kcs_bmc->ioreg.str = KCS_STS;
+	kcs_bmc->ops = &starfive_kcs_ops;
+
+	platform_set_drvdata(pdev, priv);
+
+	starfive_kcs_hw_init(priv);
+	rc = starfive_kcs_config_irq(kcs_bmc, pdev);
+	if (rc)
+		return rc;
+
+	rc = kcs_bmc_add_device(kcs_bmc);
+	if (rc)
+		return dev_err_probe(dev, rc, "Failed to register channel %u\n",
+				     kcs_bmc->channel);
+
+	dev_dbg(dev, "Channel=%u idr=0x%x odr=0x%x str=0x%x\n",
+		kcs_bmc->channel, kcs_bmc->ioreg.idr, kcs_bmc->ioreg.odr,
+		kcs_bmc->ioreg.str);
+
+	return 0;
+}
+
+static void starfive_kcs_remove(struct platform_device *pdev)
+{
+	struct starfive_kcs_bmc *priv = platform_get_drvdata(pdev);
+	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
+
+	kcs_bmc_remove_device(kcs_bmc);
+
+	starfive_kcs_irq_mask_update(kcs_bmc,
+				     (KCS_BMC_EVENT_TYPE_IBF |
+				      KCS_BMC_EVENT_TYPE_OBE),
+				     0);
+}
+
+static struct platform_driver starfive_kcs_bmc_driver = {
+	.driver = {
+		.name		= DEVICE_NAME,
+		.suppress_bind_attrs = true,
+	},
+	.probe	= starfive_kcs_probe,
+	.remove	= starfive_kcs_remove,
+};
+module_platform_driver(starfive_kcs_bmc_driver);
+
+MODULE_ALIAS("platform:" DEVICE_NAME);
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Mason Huo <mason.huo@starfivetech.com>");
+MODULE_DESCRIPTION("StarFive device interface to the KCS BMC device");
-- 
2.50.1

