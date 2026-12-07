Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651603;
	b=1nSR8B0/U1jvtq8ocmeZfQqWBfDJnTdjcNbbOgBvbOLDAs9jdl/W4nm3coSLMy6Pvktx
	 YfK6R75w+d3rHNbGT0MpaS/tjtbXPyAXercHFI/c5b3l4lKwOAL7dOC3LQT2klwtmNDQA
	 GSJdelBRqMNgK7b/H90979JTBXhj56D+cbYWYcFn405T3BHJQHFdvJpYc42/5XmadUPnr
	 NPaws7yqkniYUg6Jf4jX7Ch45FN7SpP2ISDfrPvY0K1wrIaiWcigQzyolu/5yb8h1Rmuv
	 /dwc3ehyR1tdwA3TtYI6/f1p4lQ8VALHxs4kSO/XAsK+xpXrI8IJ/TZNZ5TF0ECXkxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651603;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=53EiPy1qvLfNZ8Opt8bswzRfUquGYSJeOCpddE5rpRc=;
	b=jTcFAVuNHswMR6VrVeUSo1a0T8UvGpRAuEMKrYIqyKFnYdPXw6KGulQjlL2r/pW8KMR4
	 qnM5/VtaYox5JHLUYhaXa2h7PiqyE88q44CSVdtxynljf2xD0OtlhOVyay6rF1DNd/8w+
	 H+gaSBDAdOZopq7BRX4HlgBnbPemIOgIotoHgykms7LLXB+SBgr4cshkg+FpZF7+9IKGS
	 BvaanQi6NIsb0CnXo8JqF0IojwOj7H7ZYEptQgClYLCAD1n3Ho+QH2CpGF47MFgghmMlm
	 FfAAvqrAf91unDmXroNBt00wre9Gk0ZJCHeSDL+ZKxFCZqZQhnFJVUP2OJWKELjCFEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fLf75vYq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.60
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013060.outbound.protection.outlook.com [40.107.159.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03CF606A6A4;
	Mon,  7 Dec 2026 13:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03CF606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fLf75vYq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a9vzlRLn+6nQN10gitZrvwqQfZsNTxzoS01AAmHz4OphJbsDIUadtwwPBL907ZANKzbZkm0eyBFfQU8e/vNCjsNXfo9hp02VEXGMlgkw16iEXiSQ4SyRbF0VdzVlk8V/vWOckJkIXQasZwsfCAKEnM33WTW10vz33T8Vw+cZs/H7V4AFBCjDzaIKGYWRjfAac0LH8bALNd/fva7MbvLYJy8seej6GVelUVM9F2DTtf3aFN/WcmE0A8g927DpIK7uHn0jqzyCgh41u1NHifwXkQNQhAlMfnB5rn/CDE+nHx5nh6i+vPyKFhik13xzxKkFOCnYsvjPb+vEQOepk8LY2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=53EiPy1qvLfNZ8Opt8bswzRfUquGYSJeOCpddE5rpRc=;
 b=eLH8K6q8nMU+yjGm2Jlzz51RUOShZiaWyo0gWAEkPeESn4cRJ+FS60HnvUIWnu8qLZ5e26KhPRZCEoI5tp3osHfH4ejKZN7kDKi05zgG4ZQ5cxYNgr+5ODYBRhVEtHLybt47Tq1xmt72pqdJ8EB31WfBbF9oA0q0te7NJgBtukBb8N2LluCZf0HLqXZ9odEC6QcrDzTm/8cgWkX557thlmqx7SiXMhaxx+uQWa1VmzpPybbXcHktE1QOwdCQOZOL1Qm8kjQlmgnhiKSDhBBKThqCszLoPIHmmM13R7RKW85AyDKN3bpycbwJ3Wf1pFsUiGbvpK24zynDy8/2iCApXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=53EiPy1qvLfNZ8Opt8bswzRfUquGYSJeOCpddE5rpRc=;
 b=fLf75vYqoLzwUkrrXN2Tktvb+qvIC1vbF57OsYBzfcI2q/FcFsgFGKK4KFqOWbiHeiqwKaxFcm2m/PBnGOFWEy5TlM5UvlKRG6Aqlxueo3OHqO5eHoAhu2cloinBDRakQhTDkLXatk9Hk/DNcCQKx6KGAs0DYErr09uoGwvO6++NH+KU8RkH7FyoZ2WkxcvdIrL9TFXvJYGHuTlqTYDkNQfSPQSxhpFtC2fU6JCV++zF1CKtINXXXX/R2RPtjKiFEmpX2c5N4lkw8Ekfmz55hM45g4h+W7cpDAHaqAf4u1Q5vpIL+yJo2ZoQUn7OxPlSs6CITNKPbSi8hI/GbAXuVQ==
Received: from AS9PR04CA0142.eurprd04.prod.outlook.com (2603:10a6:20b:48a::16)
 by GV4PR10MB844900.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:415::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 13:53:14 +0000
Received: from CPH1EPF0000052C.eurprd05.prod.outlook.com
 (2603:10a6:20b:48a:cafe::40) by AS9PR04CA0142.outlook.office365.com
 (2603:10a6:20b:48a::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:53:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF0000052C.mail.protection.outlook.com (10.167.241.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 13:53:14 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:54:33 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:53:10 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Mon, 7 Dec 2026 14:53:03 +0100
Subject: [PATCH v9 3/5] arm64: dts: st: add bootph properties for STM32MP21
 boards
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
Message-ID: <20261207-upstream_uboot_properties-v9-3-f5fc541a9629@foss.st.com>
References: <20261207-upstream_uboot_properties-v9-0-f5fc541a9629@foss.st.com>
In-Reply-To: <20261207-upstream_uboot_properties-v9-0-f5fc541a9629@foss.st.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Patrick Delaunay <patrick.delaunay@foss.st.com>, Christoph Niedermaier
	<cniedermaier@dh-electronics.com>, Marek Vasut <marex@denx.de>, Marek Vasut
	<marex@nabladev.com>
CC: <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<kernel@dh-electronics.com>, Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052C:EE_|GV4PR10MB844900:EE_
X-MS-Office365-Filtering-Correlation-Id: adaaf62c-5e5f-4d9a-c35a-08df54697044
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|23010399003|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|18002099003|22082099003|3023799007|56012099006|261102123227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1cpIvUqTbsqREYD0Ex5/7X3aobnm4MzZEWOhrzRhbJjGyo94DK+qRy0PhSNrABImjp7ptxJLVQgHsstX45wwHLqWlKFbnkhMZP4OuhvAyuyVZWQG6YKzJemY/MoOtN3PuCOK/vi8UYr/nQA6uCBipFIRWICrJpn1VS2kuCut5bd2JHbZxoi3QOH8cLQtC3Y2Nzxa2lViAJOhJNykQlQ3eN4O6n6bhSB580OTn3z+F+Ngx7xzSon7z5JGQxAW5r6hShuQWPIlIr9y6IaPycZTjd+dv0sVS+Ks0icr1Is9+Z5UjtmqMaq0o/dtJ8luBsJy+Tm2pvPrYZIC2gwtUQ8le+cBtYWw5OlRcBPtNPbR9XOGfY+0+tLf0IWBQ6P0BPOd5NrKVlw6JPeAUxj83FnzPKwJggxhldmITQm/0YfU1Vy7uvUqxNxtlJoEesQcQ+zzxdlv3l6RWUSxffiOTGGJwvnHYmD7jPOnJoJYpY1gF0VuwpfayqwDWRyFFrmLe3hkmGsJzLMeBbr1c7GCVFXs0lKsrPrZZLMtCC756JOvH7Scw0cjoQWV5bv8VxLRHDNt8jZW8gTX2h+4vXDLgs7zbyCtQmQwwNxSgxDnr3BxWw45fS9eN0r7ojfZLs+IITWizUHr+AlaSRu3suNFNUP4X4VuS/xRWNwKAcXvaYIYIGbHIeaqCzGK+CPn8nu4RrOyrJLdSmkb0EHhOr2pO7UJ9g==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(3023799007)(56012099006)(261102123227099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2XdLD5H0CghOe9xrapUULOyFIlVbP0kN9g57Y5akUKwfrSl3BodNGvyZ21xbFZKhWW3kaOaZpfWH2UWW0Au39b9a0frNi1Of4RkAoVCGLfZu1r7orI5HxBP9ar2tsD3kwCZble9p4unQw5HO9VTIrIQ1/4SpicvG+qz5PUVVN2riwlVj5QQoHHXPaJsLTyQUsiVz1Cad+OFBY4ZSSuDYkzF70Gyjw2gz5k3Mki7ElsbNaXbRKI6Xkd3pdqzTjLlqyekWTWeB9yZSU3u71RRRVfkS3lw2GyBR0n7mnTf4qZnwXcrbGzvziUaOh/sdfVLaSmcOEN+AQIu9RybGsnQtrOStl8DcTuIAxDD96lx5huqG7pKucxLOXdxlTNMfKhGL64N0aTlkHq49CzfAMbHNlJ54sDVK+i1591oEqPsmj285Hro8ZfP0ehe0+ktHZ6By
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:53:14.0897
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: adaaf62c-5e5f-4d9a-c35a-08df54697044
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000052C.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR10MB844900

The bootph-all flag was introduced in dt-schema
(dtschema/schemas/bootph.yaml) to define node usage across
different boot phases.

Mirror the bootph-* phase flags that U-Boot currently sets in its
arch/arm/dts/*-u-boot.dtsi overlays for these boards. This describes
the nodes needed by early boot stages (timer, gpio, syscfg, clock,
uart, ...) in the upstream device tree, so U-Boot no longer needs to
add them in its overlays.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 arch/arm64/boot/dts/st/stm32mp215f-dk.dts | 35 +++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp215f-dk.dts b/arch/arm64/boot/dts/st/stm32mp215f-dk.dts
index a1285abc80ca..1563edd3f434 100644
--- a/arch/arm64/boot/dts/st/stm32mp215f-dk.dts
+++ b/arch/arm64/boot/dts/st/stm32mp215f-dk.dts
@@ -37,6 +37,24 @@ fw@80000000 {
 			no-map;
 		};
 	};
+
+	firmware {
+		optee {
+			bootph-all;
+		};
+
+		scmi {
+			bootph-all;
+		};
+	};
+
+	psci {
+		bootph-all;
+	};
+
+	soc@0 {
+		bootph-all;
+	};
 };
 
 &arm_wdt {
@@ -48,6 +66,23 @@ &bsec {
 	bootph-all;
 };
 
+&rcc {
+	bootph-all;
+};
+
+&rifsc {
+	bootph-all;
+};
+
+&scmi_clk {
+	bootph-all;
+};
+
+&syscfg {
+	bootph-all;
+};
+
 &usart2 {
+	bootph-all;
 	status = "okay";
 };

-- 
2.43.0

