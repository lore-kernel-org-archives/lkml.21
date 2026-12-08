Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739221;
	b=syNO9XR+AgHdK7zNWp+yXn4lvsv3Cs+ooitgzzYboNm9m4/LYvWWfcjfy1iH8VYoe255
	 mn+3gtA/1rmA24qqPGco7mN4B8sY5BaEIBRc2eMLoLKJxsO6HF0RJzyj0WEriqWnnzIsl
	 FThpUMT5nkYbrcRtqSgZCvO6uMSZ7XKEBexdQLpEbAYAE8NGoIBCL3XDEbWwFAt7UApdE
	 Fv6uHqcoOwFHy19m0pqejpWG9tEdYB804wuTVH2xgKcd6NCBpq0+6ZlMvrLFK6TKIp1Mu
	 6ZscGaSO2fuHQOs1dFtAk2oEsLCUIIjDXyOgsomGNskQFx6PTYva9fxt2cMTAPgzKSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739221;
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
	bh=peFTPYaki5hbZwY8m1EKGJ0s5OlvPFjEOnjM/I72Ah8=;
	b=BtdDtiwt2B1pw79IDmM08N+lEtBVX5ciGUr0J3sztkuA666pE+mJPNefd3smcZBehIzt
	 xrhKaZHAdIjqN8xaA/jOQHkqo1snZdoDLXfj/CPfiGvdGuFj7jBboJsa+MIYL+qZlCqgO
	 qWtDe7+d69xiksFvGBcpiqZ4dnAYMaGhDcHPUzvYYUd9dgMzG6hi59YPU9rPLkBvMsnKC
	 1YjP+ELzFclkLaoyNT12ctlcQ2OOUqyZjlzZscfRZ72NEozPOvMk9ZIEQUqwNZAQDv4YA
	 JjZCtUnnp0TVMRVTR5yq2ppebX0lUECW2CR3nyfRIcV6nNCP512nBHah38FjhFw/Qnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=GKiedq8m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.29
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013029.outbound.protection.outlook.com [52.101.83.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D176606A6B6;
	Tue,  8 Dec 2026 14:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D176606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=GKiedq8m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TNGMNMpnlWin/e0Ey/4Q0stdkwvrALlv5RSRF9MQKt1L08C6Q0VBusW0VT3FAzlnNwWQHYa4m6HCICtv7kABLc6ecYgqQhWBxLuwSmtgkerbGZkZTV5IWXf4M8PXay+vGA927ucQsK4VHJ6btKDyApT8zWtOkjm1QMyClL861SUrfjJOkR5NQy7YKgLDJFKIVFFDO4tJRkAqwbrsA/TwweoBvcv1l27AryoUaejiAIZli6fUpYoBCHMFqqfSDx8kYgv4Vi2l+hGSIhZbC7mneXiyKRPOl45OMtkctACZRwGh5sS5khu+fHMRQ0sG/AayATn/8KMx2Sujmzcp2HvmvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=peFTPYaki5hbZwY8m1EKGJ0s5OlvPFjEOnjM/I72Ah8=;
 b=WhMCA2gI9vwNKLhYR/mFPdbh8w+MpgVRts1TMHAHqApfi8Vx6Jny1+WCytTKD7Qqvh7dBFoStW2Ppv25gjlxrwhvpVaPzMz2CCtI+Vt0n2WAIqOtkd/l6iOOwzY3aWxeDZQMN2LbOA556regxbFmofFTED1ll1oBUyXkIJzcCE/D2DRgbnGUrUP9mSSOx3Zcm1vdWPsXIOttv17QSlay4wh86Tmrnt/Q2JKETt2Na/jNSumTMe38vw1SXr+Zho4sWEhuNrOaVvI/EMT3oTU3ab/FS4u0r7IfNPC4q8b/BhGkVY/5auVLFEf5Wukm2HHYi550WJaLUnBFfCvWW0I9ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=peFTPYaki5hbZwY8m1EKGJ0s5OlvPFjEOnjM/I72Ah8=;
 b=GKiedq8m95iakZs+zxKKc0laGoG6mFkcpHXwKmnGf6i2KF3v94l6KaE19Gx2l2mnIYC5amRSZxpkJaNHY2x/kazWpmriryiyVWGhheMkd2U4weaBo7bq6SxNWaew72T5tV7b9dLCKjNjeqm76hs25BSBrHIdgPNKzz2FgsVfkGgWjaLvL0E6hvy4yfC1miTQ8oFWhCW10UvU0vkUCo0qvaUW+r6AY9VKbSROQ4qQshzbrjXmNsaks/EEFQQYy7ff6qCKJojcgurux8X7JRJRDFRbFUXkIkqRpV7rDZlo+uvNdLST6Erf4youQuZnChTipzl01C+G2RpyLY82fuJyVw==
Received: from AS9PR06CA0333.eurprd06.prod.outlook.com (2603:10a6:20b:466::12)
 by DU6PR10MB275479.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:505::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:13:31 +0000
Received: from AMS1EPF0000009E.eurprd02.prod.outlook.com
 (2603:10a6:20b:466:cafe::a3) by AS9PR06CA0333.outlook.office365.com
 (2603:10a6:20b:466::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 14:13:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS1EPF0000009E.mail.protection.outlook.com (10.167.242.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 14:13:31 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:14:40 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:13:30 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 8 Dec 2026 15:13:23 +0100
Subject: [PATCH v7 05/10] ARM: dts: stm32: add TAMP backup register in
 stm32mp151.dtsi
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
Message-ID: <20261208-upstream_nvram_reworked-v7-5-d525bdd0b66b@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AMS1EPF0000009E:EE_|DU6PR10MB275479:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e7dea79-436f-4418-615b-08df5535701a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|376014|7416014|1800799024|82310400026|18002099003|22082099003|10067099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261022115727099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	91KWtqjPaC4zk7C+48lNPxGuX+sQtoYeZRui2g+EqpUl32WYdQLGHlQiSreVrCSe3In2TcaQsxexPaei2XBVXLhiSdXkb5NLRrxsLbipbLy0P/ezQkK111/zhipAzq4Fo9vf0L9wapRwFsr+V+sV+7C5xzNesaIS2fk9uwszo2+1uLDRqF28KignisllNQdY8GYjM4uJ7QvQVzI+C1G9cff/kqQlBqR+orkynkf2KhqevwIE1qC8XQi5PVgHy1N20hDUkUAJ9cYFu822CV4rVBHgiowuwnVjx//wpXGl4RPAYN/p8um9hIKm1Gy/6LFIcJALgmtPLoUAUrmfQ3larMpI/A3svCKheM4g+vkY99q2gCPxHmUkOF+VBiU0CR+2I3dV+FK29X/iLiLJmT7tqcQUSnVjkDEl138QqA1KcCIKja1WhgkhndO2UDEUJtudUKkC/aaOTV3jh+ee2xUIYbRKMdsafqfkmMJoGLFK9QHVYwePDu3vb+GylDI8xnzGKd/kIF3Rxd/GS/Qz1s26UYELw7elEI8GfWOw1uzU3gT7qI4rRCH0Uj94kR3TvR7psmOzQz+YPQrQVYsLw009ppL4G+LjVTVl938ExusyFouyuXSw5U0rKbeBtLkxJAbDLI54Os2V9zVYWCF7yDnnmy+22e6BkXDXU8g0qe29Ef6y4fLtE2t/meC+xPTTFlreD51PDsISRlELN7moBCMXNQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(376014)(7416014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261022115727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	91a7/Okt+ERN+Sd6k3E5suNWGTrmJsaOfCRg7D8kOPZCZL+5j331oLe06Zsl7TK+gnz/83Yx/11QAlSoD8RSUb3p34wir04zl+6rRIqzA+/eHnaYsbGwLSS8ykbM5Y1x0joBr7NvHVQ7pfi12twN68w/TsobCp/7J9qDDhG0nXEtYkCrQiFtGt2afp541pVHcfjfGvp8VxxifA3jGFJ/Gq2xdpG7rkodLVhA5NtKLPXUQOg48tkgdXbMP4bDmDJgCI5qHkzmKjgtiO3k6zRRagrbn028SJe1btGsYuL8CLSUwtRuNgj9FJyJMg5cVQPSTD5TCdGLtFuGtarlQsxEQgCVSsy0y8+XuHsA3YKKFRQoZPy03QRIWVllYiBUhWE6A+tWp3tDWNcGNHQpQ5X8qlQ828XxRoh24LmMhifukrFR5tuZElfGXyeugrSEbBMD
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:13:31.1462
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e7dea79-436f-4418-615b-08df5535701a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF0000009E.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU6PR10MB275479

From: Simeon Marijon <simeon.marijon@foss.st.com>

TAMP backup registers allow information sharing between different
software components/execution levels.
They are described individually as nvmem cells.

Signed-off-by: Simeon Marijon <simeon.marijon@foss.st.com>
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 arch/arm/boot/dts/st/stm32mp151.dtsi | 83 ++++++++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)

diff --git a/arch/arm/boot/dts/st/stm32mp151.dtsi b/arch/arm/boot/dts/st/stm32mp151.dtsi
index ae3188373238..ac7ed857cbf5 100644
--- a/arch/arm/boot/dts/st/stm32mp151.dtsi
+++ b/arch/arm/boot/dts/st/stm32mp151.dtsi
@@ -2060,7 +2060,90 @@ i2c6: i2c@5c009000 {
 
 		tamp: tamp@5c00a000 {
 			compatible = "st,stm32-tamp", "syscon", "simple-mfd";
+			#address-cells = <1>;
+			#size-cells = <1>;
 			reg = <0x5c00a000 0x400>;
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
+					wakeup_sec: tamp-bkp@0 {
+						reg = <0x0 0x4>;
+					};
+
+					m4_security_perimeter_exti1: tamp-bkp@4 {
+						/* see cortex-m4 wake up feature */
+						reg = <0x4 0x4>;
+					};
+
+					m4_security_perimeter_exti2: tamp-bkp@8 {
+						/* see cortex-m4 wake up feature */
+						reg = <0x8 0x4>;
+					};
+
+					m4_security_perimeter_exti3: tamp-bkp@c {
+						/* see cortex-m4 wake up feature */
+						reg = <0xc 0x4>;
+					};
+
+					magic_number: tamp-bkp@10 {
+						/* see ddr and cpu wake up management feature */
+						reg = <0x10 0x4>;
+					};
+
+					branch_address: tamp-bkp@14 {
+						/* see ddr and cpu wake up management feature */
+						reg = <0x14 0x4>;
+					};
+
+					fwu_info: tamp-bkp@28 {
+						/* see firmware update info feature */
+						reg = <0x28 0x4>;
+					};
+
+					copro_rsc_tbl_address: tamp-bkp@44 {
+						/* see cortex-m4 management feature */
+						reg = <0x44 0x4>;
+					};
+
+					cortex_m_state: tamp-bkp@48 {
+						/* see cortex-m4 management feature */
+						reg = <0x48 0x4>;
+					};
+
+					boot_mode: tamp-bkp@50 {
+						/* see boot mode selection feature */
+						reg = <0x50 0x4>;
+					};
+
+					boot_counter: tamp-bkp@54 {
+						/* see boot counter feature */
+						reg = <0x54 0x4>;
+					};
+
+					m4_wakeup_area_start: tamp-bkp@58 {
+						/* see cortex-m4 wake up feature */
+						reg = <0x58 0x4>;
+					};
+
+					m4_wakeup_area_length: tamp-bkp@5c {
+						/* see cortex-m4 wake up feature */
+						reg = <0x5c 0x4>;
+					};
+
+					m4_wakeup_area_hash: tamp-bkp@60 {
+						/* SHA-256 value see Cortex-M4 wake up feature */
+						reg = <0x60 0x20>;
+					};
+				};
+			};
 		};
 
 		/*

-- 
2.43.0

