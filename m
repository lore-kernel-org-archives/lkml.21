Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402341;
	b=cy4DIGCBn92gi4XarEMZaVBeH4dIdJlEl7DT8ro62nGLi6yXbBMx+LrWRXiW/tDEswP6
	 9rM9SvrxqiUXywC0BMf+d0wcm7uIjtyjeV1VcWboLWcXD+fsh5c5/5a/O+/DqI3ACtC1V
	 SrJP18B03q998zQwIsPV85cZMIgeRGE1fgHqX/ec/dpFkh2/9A295OBl4f0fhfA2yhzJD
	 pgucH2UvpOHB7pGy2OfU7Hje1m/1qalZDhwN/xfXEDGxxi+s/H9LR9yd/HoSVoUyKyjMD
	 nwJ9pvDUYYyPPiVOFL7Uzf+y/Peo9AmOhRBVq2gtQi/i3PCEqMIvT4TePRAikRLpcjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402341;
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
	bh=aPxQ7xqGeJDwsykvq+XKFkJ/KPvzr5uABqZoB+pYtNg=;
	b=Fu47oC69pKjsXfTLx8T3T8CKr6HCuqfPxkCZaVTH9wBOzV14VndH+AfMMw9tRwCVNihc
	 fEVRdlXVbnHlRNfbEB9oeHcy0U8vSHaERJCh+RIkOQR1b7nfbm5IKTIIbbHVod3Ffm1FG
	 qVLSFGTmaSk8E4E65TUIRb2TlkcjNYOvx1ljtBSowp6idv+r0rqyak5OsfxVc4bhXRRz2
	 lfBQg8QWV8BCkN3sluawsYqF3uarl8/kY5lLPnCorbWDDDEGKPpJTfKz1vJTgJnDONe4/
	 C7Z6a761ogwoFwOgSzwUnsrzeKHdyVbXG8Y6apbjQikBGbFGuerbUEgW4o4RB7OfpGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gT2c4LTi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.22
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013022.outbound.protection.outlook.com [52.101.83.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF6F606A6AD;
	Fri,  4 Dec 2026 16:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF6F606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gT2c4LTi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KT0PN7/LJ38U7x6kIbsDjCI+2UgwV10gJxFXn/OJIn+dWNHUwn2DmC21o9imLe3uLU18YZ3PangthfQV93gk8wDMkTpSi8ffiKtdk5y64JvMwFYGLJ6KEn/SmJyrEhTbZ7W7eCmcPv4OUMfd5tmFGFANmve1p2PtmB6xnS4ABdvc3mjr01rSquybJT2LT0Mm0Tn/qaLg0X2mU48G7NZoo7U9bDwHYzMphAvQAtggUACgsD129Mt5ryBSDG13yUvPkZGRNG02h9JwCklUzEMFoL9Lsr3xsQGnYKGMsfc9acKLniJ4z19Z3o/5pjsK75aargTpliNY0Ri52DOvUZRniw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aPxQ7xqGeJDwsykvq+XKFkJ/KPvzr5uABqZoB+pYtNg=;
 b=ohK4wWuU7nFS0ce69FP6m6Ph4sL+kaFeH/hDVKuaQbjLQsVnqUGrPnV7h5jRsT59yvPrGGQDCyIiivypB14pHuWdE3SsaYjiiwwNGoHmbCV+DaCyvmVfG6Ae2NLf0mUTx55ji80HLa+A/xDZUd3OKMu7lwPQ65SM7FnfTLnX2X3/dIpEfVhnJJ1hPJ67PToKL6tycbKh+NAIZUABnziHb5CkNxNdDsmf2CfltlllRjZzS1t9zh9waWDfaZuXVGc2481bekrrsm+yZ0nTxoNSfrc/KqGahJ/8/9wYjykFyP7iszwL9aWwrgacptkCcIG+bzbnQ8NV9N3fcJrVZYJ22Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aPxQ7xqGeJDwsykvq+XKFkJ/KPvzr5uABqZoB+pYtNg=;
 b=gT2c4LTi1gF920KImkDTn+82x1CN6rLCI8OE+3yaXR0Buod89NcmW9LViOAIV2R+DI2YviNOaQOzzcWV/hUEw86EgAimWOTjIID8qTJs000C4eMutDLRzB9Z1B6x5rmaskAr13kJKHf0xsw5dZKClfuuVcvw5QdJAKWiqSwNaD/mVHgvbH1RWh/b9nJATLPxaZ6vswCEIBoO1hw1F35DEZeVAZj0rZ+uFrBOpU64lYFkao10u2WJgiHJZuHJjYMOkEVTF+ITGto17YHj0wERmhv9nkOjxnqQTpek1KV8X1QawUQanZb0gvsC6V1MdSfUfuFrRmynbqS7BhFQoF/XnQ==
Received: from DU6P191CA0035.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:53f::11)
 by GV2PR10MB7464.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:e2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 16:38:51 +0000
Received: from DB1PEPF000509F1.eurprd03.prod.outlook.com
 (2603:10a6:10:53f:cafe::26) by DU6P191CA0035.outlook.office365.com
 (2603:10a6:10:53f::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 16:38:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F1.mail.protection.outlook.com (10.167.242.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 16:38:51 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 17:40:10 +0100
Received: from localhost (10.252.10.163) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 17:38:49 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Fri, 4 Dec 2026 17:38:30 +0100
Subject: [PATCH v8 3/5] arm64: dts: st: add bootph properties for STM32MP21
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
Message-ID: <20261204-upstream_uboot_properties-v8-3-d6d1e68661cc@foss.st.com>
References: <20261204-upstream_uboot_properties-v8-0-d6d1e68661cc@foss.st.com>
In-Reply-To: <20261204-upstream_uboot_properties-v8-0-d6d1e68661cc@foss.st.com>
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
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F1:EE_|GV2PR10MB7464:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e15ce74-491e-46d9-a759-08df522513eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|23010399003|376014|7416014|36860700016|22082099003|18002099003|3023799007|261009223027099003|56012099006|11063799006|10067099003|261021121427099003|261102123227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	+vQkk86MzAmDOWTGfMSO+JmiqTaKKgFZ8ZzPTHZV3OiVK087/Qh1fdqeH7JF/APEhnch//YCkuDuFwZuDY0AnRsgkl4JvSs6DETUFJ7Y6HTTrGFoM1UizLE7+BwTSjF05K4Ys/VxpXMJ51CUVeVZc57yCavYcxicadIaLh+lcS2kpHQJD7ASSREoW7zCa3DqKF0G4wnJ7XGC9V2S42teB9SfyA5mnFTw1APllrcVw66nOUvO4/AEQBptSRd5rFMAQvGxiBAu4ZbJ7Iz2H80Fjc2fWzvGNjuabEVnKOAOzY3SL4/gDwFPKRiNntva6KzSAHS54sN1Ln8/EaLI2yl0jLTO1MvwI5uHyW9VWpt/rgJRv044BbJmiFlpGhh/FKeOf09GCQXn5Xnh0ELUPRMF9IwI3w/AlXLLKFK9vk6dFPplds9lYspwi9oHTAt9NFs4wk9ciJVGPSOHbHzvY3lGIEvSnIFjYlfkkPnSqpkm7D34lYkkpcW/1eOJ+ESW873LinlTmOktUWZwI9Ns1itAFNUkfktBIKQ91MyY0LlrVnH82ZoI+TsQ31ufFqDwjR1GtWwuKbXDF6wFekdlNmIgwaLyx2oBt0ArL1VXNHYxUSK3Db7Fmjpdc57y8mYi2pSLRy2pgnxLXg3OKE3O6IMAOj6UUoKZuiSHZt0zUZOylR9bxUwOVmVPiKf4Edp0N7Xw7br51TIdTimzMjuIHGQ89w==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(23010399003)(376014)(7416014)(36860700016)(22082099003)(18002099003)(3023799007)(261009223027099003)(56012099006)(11063799006)(10067099003)(261021121427099003)(261102123227099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9uEzv+24hgUmJuUj/CGN0k278AbHKnXPmmUHvrkVwDrOkeFKsHeZaKH1WgnFabKekcyBp+6Uyf/q6Zaytxe5EXfVFTK2TOwjr2ja8V8vqpKCgXXFV3Kx6aVoGrXhcxxJmiEgtQIbOMb7SOGV8zE4/xuVI4wp0pWc0t7M/q6QVRy+f7aVm8pXDuEbKus3ubJLbMBqej3FNwkOs4ZhKIr7RWYGIKuitye5xeiBIVxN/dgHc1wP00wo8fYTo6c+EyupGfYcsYaZXFHBXPNJlHoj5GXCoJzsT4ZF0AgZpkvfAwFeyD99mXj7DvPbvcyOh/4qs1nnF3akmDEmEwe53Ua6ZYOddZ5Mjf1q4emsCmc3Af5JLR1Kzi+uwQJJOwY9X7vlSkraF12qGGpY3dXGUZowv9csjw5h0AerhnWh/9ARNCaJ1kmlfTQsNemdsLl/hlqH
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:38:51.0150
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e15ce74-491e-46d9-a759-08df522513eb
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F1.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB7464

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
 arch/arm64/boot/dts/st/stm32mp215f-dk.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp215f-dk.dts b/arch/arm64/boot/dts/st/stm32mp215f-dk.dts
index a1285abc80ca..8bcd68cecebb 100644
--- a/arch/arm64/boot/dts/st/stm32mp215f-dk.dts
+++ b/arch/arm64/boot/dts/st/stm32mp215f-dk.dts
@@ -48,6 +48,11 @@ &bsec {
 	bootph-all;
 };
 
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

