Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739227;
	b=UFRTPgf5fH2Xdg6W9JOBM5tWuQ6xBBmXunpIM/Tu4WtHpfQyN9JM7tdXkk14/e4l5PK9
	 ebc1caaa3cl0CFOrMuOXcsIZiHcGgug3tDQCi2+v592Qg5HjZNOgVQ5Ye/aP5pvO0ie0b
	 ejZVbjHEyiO67kkk3Ys104FFTPrKixTGCGa+mQtMBm43vPH0iJSzAjJGF/NJWaZr/t68m
	 KL1/nnh64Mv9Tq5RaJYtbKA2j0DXPVY5F9Fla2aaRR7x66NQe1CNWBauO2nZ3GA5cBCoC
	 9cXFbPKoVvIMdCiGw5SB7+c+Or3SefjtimM9r2LXDJdnzdIneE34KeWMsI0I6AMpAcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739227;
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
	bh=RvfpobJLqPxP8+OSP0sL8/VtaHPGJQNFwDAQtUC+4uw=;
	b=lszQqSwKH4W4WWC6WNZYB4bW5GMwfUuz8VHxG8mZhJTKH1KFPTLWFRqcjXwwnnoeYqoJ
	 qYzJYnv4g4crrMbRXIZFxStxAJ4gu2Vpq6YexCBNmOjWmE07EfqVT/ZN8Yh/9QYRmeSeK
	 9EzHqS/Gagb+pZLs7omiT5ACie4VVUzyfiMoA21ou60UnmnGGL9RMHf+hUR89naiuON8E
	 qERBsQT5DkIkTx7iYdY1oSSN0b9j6thMNqWqv+WEDV9tH0ze5WkWZGZWoNplBSJUZoKUa
	 9GoG+yuxbLUtQLWvTuSTAfeFeXp4V3xYCVoVp5+Ge6DGZHVlsW3EDKWJ9uliYFiAcIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=emwdKtPE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.41
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011041.outbound.protection.outlook.com [52.101.65.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51289606A68F;
	Tue,  8 Dec 2026 14:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51289606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=emwdKtPE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=INXypmAxdTPt9kZ1lbzbJglEHbF7/BbnwCnWKP336xjqyL+jYTHrAWpDkFhxauWqYUvjAIm0n3NqPIh8GP2VI1TvM8Eo0zOM/szrmV0QRA0iVrZ19o55PlMw9c47PCmbED+24C1JpzJob7qdimsC+Kg0UaPXJZrGvrE5X1sVGteZSqfL1RKQqlkSXnABdIWFrllxbRbNnWyvq02N73sIOb3pmcyJGjY8i9v6gwUxLSFUu9YP17PT4lB5scKtoTdya6q1r3raNuIvEEM9LFhhl/TOpL13OXwrFxfAQ2zXJmtaqEWYrftfKEFzekBla7KO+/KTSKdmd4bYUp+BjYJmbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RvfpobJLqPxP8+OSP0sL8/VtaHPGJQNFwDAQtUC+4uw=;
 b=hK3j0Fto2Rs1qEAzMlIwX1H5eKSvRdD3vtHJrjsYSXJLjR2MPgQheZlz+evvJ74cGQt2D4I5sXlBzDCHDIuQ//stMAzaSMtC+QKdMP174f/wJcrxGrI++bb6ooVaPvx4yh/kJzeevc45oaUIa9z2k4HWMs/SrYKirLo35UNurbtKU6WNeceMaWOX3BBi/8p2Nyryf51MwvX8apTfAchjZZyRpSvm6p90hsYzgBxUt2x0tM18Tv+PrjY6eYqsg+X5rsuGpVsxgc+gukubRuMBd+vneoMKbqsADg747bjkkAO9z+wy/bBMOg0TV75Spgb3wfqNx1lY5sICUy8X4cMQYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RvfpobJLqPxP8+OSP0sL8/VtaHPGJQNFwDAQtUC+4uw=;
 b=emwdKtPEVD64D3CLVcPVRT4A8axRTwvJ7wSSNbnoduoBBJy2cvl1YMNJJWOm45D0rIcJxvLVhlxGp+fpsMwaoCrSZ4U59R1kH5ECYWWMZ7D6Xle11Sgz/ui3aRJ9gU/d7PldjIsZ4oRhND9vRutpH5BXe5mZA+qk0oFbnPUzCMmbg6B/ZSXlYnDiheiqAuZnwbEceSg1hso3ZZn6176N6ocITt/AhqgnR8kkbg9WTLQBt69ZpLQCnBK3zoBCkm7LrclZPsUh/azckp3N2O38pRJyg/+A91EzTVCj8HPgWkaO/WY+HyEOaC6TXBAmIS3DxJ6JAx1wEYpOsq4OZCJXkw==
Received: from PAZP264CA0173.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:236::16)
 by AS8PR10MB6651.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:563::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:13:33 +0000
Received: from MI3PEPF00008488.eurprd02.prod.outlook.com
 (2603:10a6:102:236:cafe::7c) by PAZP264CA0173.outlook.office365.com
 (2603:10a6:102:236::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 14:13:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008488.mail.protection.outlook.com (10.167.240.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 14:13:33 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:14:53 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:13:29 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 8 Dec 2026 15:13:22 +0100
Subject: [PATCH v7 04/10] ARM: dts: stm32: add TAMP backup register in
 stm32mp131.dtsi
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
Message-ID: <20261208-upstream_nvram_reworked-v7-4-d525bdd0b66b@foss.st.com>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
In-Reply-To: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Roullier <christophe.roullier@foss.st.com>, Srinivas Kandagatla
	<srini@kernel.org>, Russell King <linux@armlinux.org.uk>
CC: Simeon Marijon <simeon.marijon@foss.st.com>,
	<linux-stm32@st-md-mailman.stormreply.com>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008488:EE_|AS8PR10MB6651:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f9a187c-9c8e-43b1-27d5-08df55357191
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	rGFQiE3PNwKRTp0vO89antgUdvaYOuQ7+4Mtpm9cnfFJyKJqeciD2rMg02WCkMnQz1puqYfnvWVupkC1uQh/8Pt9C4rHK2iZQ6Q7ob7oxOFMaZ6Pw8d6hPecGmYK6w8IEjGu92b7kNnbVyroaV7QYYAmJV3w0yHU7J+QL2XMdtY0zB7mDZGhCzDdpb9WlRfCdQMA6lcDb+ds280IzRvavW0UYiX9I2i822QNxyOoWlv0LG3Rr6TLE16DvbWttfdBuLmFN5VQsJhfuZJbAtNySoaGmNksguvPkoUBVQBsSqZDn0XIRQoVh0DKmIgQFhE8wZ/hEMb7bB4Tf19YOE5wUeIQ+aFArtY9vYPNadhdzIS3C1lcA1LltIg81NpFaSaJxuR8HO2T9mOTVNn/QQyZy3imD7Ur7h8ZAGCEdigF+rCDYV+O0XsWnYC3irzqtHDqXoP9AMOHH4KLkv4wXgSwDVoQU1toFJmXIV0nyyFoSkeWpLhFg1LrNhSU3nuO8CeZT7mHtMnMs5T5vX3lxRbGyMkWHITl3DJtxnIOdFbA0A0T+QYMzPGC37YTTa/J3nThxLgbsjDHjNqRiDt3YN4kEwR+rX2ybacG+IlzpUEujy6BC8La9mIYPqpv2OG0TW6CP9E4P1/3Gucmgz/RLDqC4PYKoyhHRW/MPto73OZ1mOsjqdAKyFxujOTWHg0eGcKarzBvA6DZMHIfMP0bXPpiWQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	M+1DTs4C8N+FyurOVwuPzMK1/rbJIO4aQP9gbhkdcSfVdVZgxfCm6M85JH5c98Zq5hQfH8gykvy+bcwU7r4C3nFIim48o2GL9fZcSZ89NmIsJvDqbGn+lOOGWm/pVIF1JyjipOVj3r1ykjT5K3ZeYdy3Uo5HxPZH6wItLjQbtBkN+F6PJtzBDAgUN72w6j6hY6Mzr1wfkmh4rpfVKfPP72Tu7pbFLC9wM9Ykg55cWAB+7gtO9LDj8alkh8bb9nzqbrvWd7pFihzzDPM8y4LD0UbH+mBXrr3v7wyZdY9geGZqSCHRBFHzITUYhsGlLyw/UZCtw6H0PYsDEliRTOh3fl3UkT6L0f0TIhnaoz4Xz4xa2pZ4hKVSjhoAARghVJVz3LmqtwXUq8PrgCbSlSEDxGSTJo5Qt5+6OIAUeVGZkgeZjRafDLEzitlLhAyDQwqm
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:13:33.6417
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f9a187c-9c8e-43b1-27d5-08df55357191
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008488.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6651

From: Simeon Marijon <simeon.marijon@foss.st.com>

TAMP backup registers allow information sharing between different
software components/execution levels.
They are described individually as nvmem cells.

Signed-off-by: Simeon Marijon <simeon.marijon@foss.st.com>
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 arch/arm/boot/dts/st/stm32mp131.dtsi | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm/boot/dts/st/stm32mp131.dtsi b/arch/arm/boot/dts/st/stm32mp131.dtsi
index ae45c2023afe..e1e943e9d5a6 100644
--- a/arch/arm/boot/dts/st/stm32mp131.dtsi
+++ b/arch/arm/boot/dts/st/stm32mp131.dtsi
@@ -1942,5 +1942,39 @@ gpioi: gpio@5000a000 {
 				gpio-ranges = <&pinctrl 0 128 8>;
 			};
 		};
+
+		tamp: tamp@5c00a000 {
+			compatible = "st,stm32-tamp", "syscon", "simple-mfd";
+			#address-cells = <1>;
+			#size-cells = <1>;
+			reg = <0x5c00a000 0x400>;
+			ranges;
+
+			nvram: nvram@5c00a100 {
+				compatible = "st,stm32mp15-tamp-nvram";
+				reg = <0x5c00a100 0x80>;
+
+				nvmem-layout {
+					compatible = "fixed-layout";
+					#address-cells = <1>;
+					#size-cells = <1>;
+
+					saes_secret_key: tamp-bkp@0 {
+						/* see saes secret key feature */
+						reg = <0x0 0x20>;
+					};
+
+					boot_mode: tamp-bkp@78 {
+						/* see boot mode selection feature */
+						reg = <0x78 0x4>;
+					};
+
+					boot_counter: tamp-bkp@7c {
+						/* see boot counter feature */
+						reg = <0x7c 0x4>;
+					};
+				};
+			};
+		};
 	};
 };

-- 
2.43.0

