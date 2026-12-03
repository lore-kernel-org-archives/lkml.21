Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.115
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320306;
	b=wy8/QkwOJLHjjk8YwRz1VYzoa6zCDmwzFbLakLLF2whf75eU6j0bRpks8qIuw76e6gOy
	 KdvrawaGXwo17vlfI3rTQn+hmlVIjZEv2TU0wxatEL5/vuS2cocSrf3wuaSfE3xb+6dEo
	 59X/zNkNWSi7dvK9XZG0HwlStUMi3UY7dYQiTwTyx4atAvf9WvupXp8jhFT+ET29QHglI
	 mA3NJqmW0iwjCleRHS2RtjIA2i++wciwbol28yOdMSFp0PszayY5gq/J0G2yFQIpgEBPG
	 LeTEQgW2HJatJmJD+ZolEAlw4nqvY0H5YRjkRiMNxHthLsZh1JAt0p3/wu8e6ium90g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320306;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=EcnqSnCYdRKvlJr/jcVnF49Te73LtoEyHdMHpe2wnoo=;
	b=cwl/F+xV5H8MMNJ8asypedvNW5nxyCMLy+tW+gloTeE+/0FVNZWh5qwzav9Wod5rwUI6
	 0EwwFCqj83FaO6efOX8Xv1triRrgGIVGhnlnpRuUqkC3kqrDISOFC/kJg2zyOmC7v1J2i
	 XCLFYoweztl6mBylBjFTv8w4uX4VslsxMfWyVzJ1lZB2K7IAysbRX/evfqqBlPPVmxKSQ
	 CnuYGG44qBKZe7ApevhDR7JLIixK7Mo8EMA+Bk+vggi09Z7aVOaoFQMoWccF696hub8yv
	 c25Ab/KkSq4xRWTUcHd+eCPFKtcDr+LM92PW1NnuctCEPzmkFq+6IwscygVkVJcyw4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=phytec.de;
	spf=pass smtp.mailfrom=phytec.de;
	dkim=pass header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=tltnrWip;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.115
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020115.outbound.protection.outlook.com [52.101.84.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5A1606A33E;
	Thu,  3 Dec 2026 17:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB5A1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=phytec.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phytec.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=tltnrWip
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=arDGp7v3u5NVQIvnREd/ZViyql9lEGCPG+dxFs60+shvfi9+WYSxMOf1SYfs9rwuQcwbVqoVVsEqjMeuEO6n7Ob9km1KMIUVJDXh0lh3pnCsehs8+eg6njZcGkGEwEQUxxVupOHqyDln/05uPge6Ow5awxm61QOkmCyDTsvK5OzRh7GH27OhOGhT5DNCBfHBaLHLPcmHf0wSi3RVNM6KtI/KAnQxDKD8ylyIE6gNEasFc6Qs4hjMZPB5yXXPLtBt7YU3dd6IjKGGCNEXhyYucYssoXxB9ouX8lEXCyqCcIkDlcX+oSvALNjUZXKxKF0EiLDje2rH/kIMzWr45DVuVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EcnqSnCYdRKvlJr/jcVnF49Te73LtoEyHdMHpe2wnoo=;
 b=ZcMdlB2sK0XVbWZ/lDzYWAGp1UnfO/Bo9ioK8yjluO7ZL6gIFPlVpwdE9k/FgwrQuUDfTDUmH5XpcDypFR+42i30GPFsO+aKcyArAUMzRCSBVmVBm1gPIQrj6Uy0e/f9ooJdMiEZ00LL9TZsF6pYzsyRJkzAGgeOOKakgiLVd1h34dZDXfoNjZGr/crP8ErDHfckew8tq8YvPSE+f57XKEiII4jPn9a0t8bGIOmTA0zcuOBikHjH7APL1N+OEqXX+2Q6aWf2RHrAG8X87SfgPRPMAZ/OZ7JjPEPFU3u5A8pbxVc/08z88uIr2zRRTWToKvwcLZYmSwiRJNHrqrPexg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 91.26.50.189) smtp.rcpttodomain=kernel.org smtp.mailfrom=phytec.de;
 dmarc=fail (p=quarantine sp=quarantine pct=100) action=quarantine
 header.from=phytec.de; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EcnqSnCYdRKvlJr/jcVnF49Te73LtoEyHdMHpe2wnoo=;
 b=tltnrWipgkXCv0JwdGtaJ+dezBvDVOqpY4B8ZWFUiA7rHB4EJb8uEiYIppSAISUd20kMwAyVs4e9geqWWglM/GRZ/VeL85RhfQpQWuUkJZO616oHuf6AUicgeiF7EUDZgU+dlXh8VDltEV9+sL8cWNUp5AjkOmv3y+Cp0on904XzjPfbOCvMkIJbsQ4VH0l2A5MChZIGRvKvoBqfHmDRHXLMxIyS11NCMfX77SW939XQJp/dtt0ILfYAGM0MyEWITzL+O8ikoIDs132QBTdpnBPKXUzO6y6XzxCgQs2v4nrV0CsNBM+UxwpKAzvTgcXxba/rtDTkjZ/v1N2Z4QHiOA==
Received: from DUZPR01CA0214.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::19) by AM9P195MB0807.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:1f9::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:51:41 +0000
Received: from DB1PEPF000509E3.eurprd03.prod.outlook.com
 (2603:10a6:10:4b4:cafe::a6) by DUZPR01CA0214.outlook.office365.com
 (2603:10a6:10:4b4::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:51:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 DB1PEPF000509E3.mail.protection.outlook.com (10.167.242.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:51:41 +0000
Received: from llp-hahn.hahn.test (172.25.39.126) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 18:51:39 +0100
From: Benjamin Hahn <B.Hahn@phytec.de>
Date: Thu, 3 Dec 2026 18:51:23 +0100
Subject: [PATCH v4 4/6] arm64: dts: imx95-phyflex-libra-rdk: Add M.2 Key-E
 88w8987-bt overlay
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
Message-ID: <20261203-wip-bhahn-imx95_upstreaming-v4-4-c5e940fb8e1a@phytec.de>
References: <20261203-wip-bhahn-imx95_upstreaming-v4-0-c5e940fb8e1a@phytec.de>
In-Reply-To: <20261203-wip-bhahn-imx95_upstreaming-v4-0-c5e940fb8e1a@phytec.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawnguo@kernel.org>, Frank Li
	<Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>,
	Yannic Moog <y.moog@phytec.de>
CC: <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<upstream@lists.phytec.de>, Benjamin Hahn <B.Hahn@phytec.de>
X-Mailer: b4 0.16.1-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796320290; l=1867;
 i=B.Hahn@phytec.de; s=20240126; h=from:subject:message-id;
 bh=TXYBlmi/TGqQSCFg95JfphYfMb36Yv79CsXIgBFeF5k=;
 b=VTZh2g5WPFFb2V6DnvqNFykYrjPInh7crSepgMa9tchw8I9S8CdOS1JDw4tNoyZ30sPGKZvbN
 Fql5Oi+EQB9C4H/cuS/sBATF2QalYgsvxmVWWBRD2WPLJ2iB3pw+Ua4
X-Developer-Key: i=B.Hahn@phytec.de; a=ed25519;
 pk=r04clMulHz6S6js6elPBA+U+zVdDAqJyEyoNd8I3pSw=
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E3:EE_|AM9P195MB0807:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c65a640-3d2b-486a-38a2-08df51661682
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	yNNRAVXCQmQSS+eYh7x5vYh7vDCNgel/Os2PcSl57KEgItsB9rICTZG4mqd09ITpDNUp8PycrAZXiF1K2Ns/YKqybSzuPrFEZHSKYy47NIcSWUE3hfJGa0Gef/ppFiLWlMIwnSAqIor8RHa1fEZkcuGrMj2X6UqMgnV34ThEHWV5T2ea/JZH/j1OyyXY08CsjmkQc4fiUH/kSDEzun2CWYokwJXngWMMBQvkckyrl5Ij5retl8RSR3TEd+IY3w33y7BCDhlxNDXwo4Z5uZ1JkGl/xLCeqRjk7cceaK/teq5VqhNDr8oObmL1LNJUgqYRpd5s12i+bAcl9Ogv5KErGP9osFlhIC5piXRK3ksWjZ5BjLaaMBSfGXQhA+vvN8xQ2/G91M8Hve8BtoK+FAGY3Wa0ttT025O4ywRw3R/sB7Y9eKl+cf6k6eJZ0qAhazttndTSVMB7LJ17KVoH4qUysMV9vmVMe+DuPMnpf+XZ++PrO3ZsalaYMDadmchYf8k2ZIPuyg95GuFK3qdhyLclbeq19l9GStAKHBRofDwcpMyPO1+xh1XTyHvKUdgjBfpClbkidz0fvt0IIMCtCscFeX9orHrTae2xtwd9SjZopL9wRt3EMlIgh16nCWpsrAoz43zkG2J3jJaL4Ig2XMH5YIgaKCxnL9ZtANGtuVKpC36in5VJJXoDNX4kkJtK49McjfJCLtPuHhnSK/CTM9kvQw==
X-Forefront-Antispam-Report:
	CIP:91.26.50.189;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:Postix.phytec.de;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/+d9sW4PO/+wAgTQWkAODVjYNliwuaLUPUg5j8Y31ImSzlLJh+2Y6V3rW1b0/hMpq3MIHKhHvZ6OjxJk1nMBIYdPIJVQl+dNJMD4GeIiM7CSX03L0Wd85MM8iE06LeVZCqceQeNXBt8o6iZ5ZtZAEc8VwjTxzQjf8vonPFPmfxLOiLvG04LuUqBP9ta49/z+C+uAskpbs0g7vGk7jInQuPaBy48xY+E3vqBRD+cM9yE5KTfR+yr/8pFJ71gaFMleAr8qpS5W3Y0cai7K2HyDoJsWLYNkns3wPBmdPeFrmbBBuQgMMcfDDd86RzhjS71Cfg1LOxv2Hw7L29b+oct0FIupzCqQctnn+Y3uOeXc8u3GthefVlJw1MTChxcnmMC81LmmlWadpnKWWFV/uJc0gvEa+CDHWlJeEfsuFHYHSK3qajWxFixLZzQeOYMusPiu
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:51:41.5325
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c65a640-3d2b-486a-38a2-08df51661682
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29;Ip=[91.26.50.189];Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509E3.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9P195MB0807

Add overlays for M.2 Key-E WIFI/BT cards that need the nxp,88w8987-bt
compatible in devicetree (tested on IW611/IW612).

Signed-off-by: Benjamin Hahn <B.Hahn@phytec.de>
---
 arch/arm64/boot/dts/freescale/Makefile                  |  4 ++++
 .../imx95-phyflex-libra-rdk-bluetooth-88w8987.dtso      | 17 +++++++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/Makefile b/arch/arm64/boot/dts/freescale/Makefile
index 999daa0dbf1c..fe8210676c4c 100644
--- a/arch/arm64/boot/dts/freescale/Makefile
+++ b/arch/arm64/boot/dts/freescale/Makefile
@@ -1135,9 +1135,13 @@ dtb-$(CONFIG_ARCH_MXC) += imx95-libra-rdk-fpsc.dtb
 imx95-phyflex-fpsc-g-som-temperature-dtbs := \
 			  imx95-phyflex-libra-rdk.dtb \
 			  imx95-phyflex-fpsc-g-som-temperature.dtbo
+imx95-phyflex-libra-rdk-bluetooth-88w8987-dtbs := \
+			  imx95-phyflex-libra-rdk.dtb \
+			  imx95-phyflex-libra-rdk-bluetooth-88w8987.dtbo
 
 dtb-$(CONFIG_ARCH_MXC) += imx95-phyflex-libra-rdk.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx95-phyflex-fpsc-g-som-temperature.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx95-phyflex-libra-rdk-bluetooth-88w8987.dtb
 
 dtb-$(CONFIG_ARCH_MXC) += imx95-19x19-verdin-evk.dtb
 
diff --git a/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk-bluetooth-88w8987.dtso b/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk-bluetooth-88w8987.dtso
new file mode 100644
index 000000000000..74d13b45b370
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk-bluetooth-88w8987.dtso
@@ -0,0 +1,17 @@
+// SPDX-License-Identifier: (GPL-2.0-or-later OR MIT)
+/*
+ * Copyright (C) 2026 PHYTEC Messtechnik GmbH
+ */
+/dts-v1/;
+/plugin/;
+
+&lpuart8 {
+	bluetooth {
+		compatible = "nxp,88w8987-bt";
+		fw-init-baudrate = <115200>;
+	};
+};
+
+&uart1_bt_rs_mux {
+	idle-state = <1>;
+};

-- 
2.53.0

