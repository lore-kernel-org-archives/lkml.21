Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739225;
	b=hTkhLK+2Em0g59e+qRbHQyg66dsYYPhfSnPC79aJRbiLugm7IX4bOxBuZvq+3KfUq5Fh
	 ObaiqSEVRbyPi3gOE/z16qGscD+Fe+DPXR1yHusD5SI9DQvRIqn5W0PDLebsz8LQ//k3d
	 4f65NRf7AWV8kA0+UJfr5wq2IK2pZjuP0DRzfqt1HLM9Nk8594cRW98EnUU60aGqqsLJn
	 55Qh/DE0S2IJp++j1FwFfXS2UbPfpnACE2uscqDh8eViueSu24636OBxkcV0i/m2ibw/g
	 4CcIZ7rZYPheouTW95TZdny6ztsCwW554uVbXQ3lM/3Q1EAzKJIX6S9orBCLwxghvFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739225;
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
	bh=Tp6aNA+99gIovrTYIbvbggc0NMQ1k2zHjaAq2GcyNHQ=;
	b=Z3n9wxf0E11MRmzIrR5ifRO2hTa/F6bLPX2dLhRQBeZifsX2hvGoM6c+TzPIqNIfCVGe
	 hEQbWKOaw+HxV3xECvVGUEDSCH0mmlLs5D3xz8UGnHbPctLiciAmMDQ5A5ANx+Z5FTcCK
	 INJC0iOuTUBOapm/uRKSGLgNRzmV88e8MYBgPgS1p/FDwM3WMN4ObZ1qAyFIzvrH0r2yd
	 8A0F9wLmzsTeAUtaWoW3uXhP5+Pfc+XNerP88MkyzNrBWCa5mYlJyKKlytj/v/68xY4mE
	 aokS6JWuanKdvv0QNbSaAa37vDnLR7k9OwBPN5/s2aBTJiogkaLktc9nSPl5KThTgUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=MNFhaRhJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.2
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013002.outbound.protection.outlook.com [52.101.72.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6A0606A697;
	Tue,  8 Dec 2026 14:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B6A0606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=MNFhaRhJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nQwavxEmPNfxCwEoA9SC3//TJx7+V66+hUuAI39AhaQBfSH0XbAiZhvOC/8pxXJbfh9v94dACpp+CfU6J4N/jCVg5WgwwrxWi5yngr3dcXwYCShGZMkOb1HNqq3SpoRGkzXrlxOIeyaLZmDuSD/dgCJJP8pmuqqOuTMmOWjJSP+sMyb+YBv1IyftVbs0mQqocw4hR/vD7ug4Dny/rVIcZZ9MQjH1y+CqrCnwuoZdDFC3JOx0lYeiQaTAWZQL49jdL8gvdSXt49c6HzYSb2p7O+bT1U4VGKKAQJUgpu3bbJgIgJWNk0fvDAXIyMxi52grzuUiAplwegO8AyzukS+2+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tp6aNA+99gIovrTYIbvbggc0NMQ1k2zHjaAq2GcyNHQ=;
 b=Td58Mcz0a0Or1zfV6hPGY+lMDZ8e73ZCiL23g0WERuDSOdFfFMyzFBfJjvzP1U8UzTzzF23eJBNSgGPEQFK8xeGaIscxMTh+Aav5lJ/FqCv+Zy1h9o3W1ZpzOWVzFGHTDVnLLPT7TlRl2IBap23eU711umRJeQ9RpuH3E88xwU/Dag8ASot1KZsDmf1v5UmasvWPQYZydjXmLV3iR1h5wFcIdG3eG5F0WqImynv3DV+nCHX81o2gXFfnVCGruYoKAJangLwu/yTduxKeKtTX868jwVuJ21W5NKJtCwZmiDCucIWlxBLitVTz3puT+SxDou/eniIO0HMLxZZuQHcFEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tp6aNA+99gIovrTYIbvbggc0NMQ1k2zHjaAq2GcyNHQ=;
 b=MNFhaRhJAPrFt/9pLC0WH4n4S1/4yxJbgH5W3LBLZUyJkCTCeEz4nDhdAAH3UZhYqcDebPnKOv+OydFZB7LmmLE0+mEdR6bdi8JVG1TclnP1B8Zc2ue+ZiqOdRcGSzWZt4ErSMNM2sl03sUrskRtO1tNzxBDiEc61o2PhTOm048WOjAzGj2h6B5AYBl3dCbauRwh9Cg5XPxUT9ffOOoGRhw7F8djSVM69Oik/kgcZyRrXNLtxLsmzwLSyjYYnEZtPAnvEeHQuUwbgx72nvGh/IXxue/mQTQueyOkU5/9dmv7xuWjareaONnkptTqoQQb16sFZDZLGiJUlGeC7g2Piw==
Received: from PAZP264CA0169.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:236::21)
 by DU0PR10MB5386.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:328::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:13:34 +0000
Received: from MI3PEPF00008488.eurprd02.prod.outlook.com
 (2603:10a6:102:236:cafe::15) by PAZP264CA0169.outlook.office365.com
 (2603:10a6:102:236::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 14:13:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008488.mail.protection.outlook.com (10.167.240.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 14:13:34 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:14:54 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:13:31 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 8 Dec 2026 15:13:24 +0100
Subject: [PATCH v7 06/10] arm64: dts: st: add TAMP backup register in
 stm32mp211.dtsi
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
Content-Transfer-Encoding: 8bit
Message-ID: <20261208-upstream_nvram_reworked-v7-6-d525bdd0b66b@foss.st.com>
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
	Patrice Chotard <patrice.chotard@foss.st.com>,
	=?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clement.legoffic@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008488:EE_|DU0PR10MB5386:EE_
X-MS-Office365-Filtering-Correlation-Id: 95de59d8-3e18-4394-571a-08df553571d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|36860700016|82310400026|23010399003|10067099003|56012099006|261009223027099003|261022075727099003|261102123227099003|261021121427099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	QdQKLzZ1haHVCLw7Ir49ao2XOsISFUXWGJaES1fR6q3bXnxCmCH8yOo8JrEXDNRN1bKMejOxE+pNpaaVEvWfRB8J79x4MUu42XU5xu4irGFZ+O/9eMk2UTEwIRLvqbrMpECW2V98kqLEdmkLQgdlJ8TEGs3x/zzGlkAxmyq0Yf2Bv978MChLv7qWBsQIjvG5fX6cCSw2AE44dNq7SmkQVrOSaK6XFs44MCGxMth5FyrDnUmGymhMLLK3m02kFx/VqvLyPq2IWMz2GHCqYamCBJ7T2df6IqXrDRZF5VKK/PEVTcEViCxn6gsg7oMkUBNxeSzg6tpK2P/AVhuuQWDQbEh/YKMnOfLehi7sjeJMrIJ9SFYCbEZ9yqw4ZGz7qTG33s70zxKUW8vVmNZObK7R+KPcyGHNA4TpNvcr/+tvBVJWcg2gnPgCgSkBJ0vX4wf/gkLP9FG9U6yEt74TllDVViOPWCsYlHHE74C4CZmP3LaZfE/MapuYNCXjiJQv+HBbMwb2NTPeHAVksvX+n87NRL+TuP57UM4HGqY8BI8JL/IMjGFDs1X9VwipZWW4OU2p8vN5roGiZ60bjU5UHqQSlcSt+DvIBHXdX3ZMwML6LGVMxumRkP6nMsgRpkrXvGuQq2C7jCC1x9v5SYAcczyyU1dCF9Ri6TUxKvji41e6xbyZfWy6wyi2b0RgK2D7I7QRjTt3ImD0aTbDlNdXMMK3Kg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(36860700016)(82310400026)(23010399003)(10067099003)(56012099006)(261009223027099003)(261022075727099003)(261102123227099003)(261021121427099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rUFJzON5a/Di8KZ1IxGJfDC0Z+G6zxk5XpWGZYShvFux7Dw121JkAE19vIxpCZAai0gltYszlmn56XNcfvhjSuNAGo18aYUtpA6NSgGMZnZHGVL0Zzl+cE/kNZlkfcejKgdYxGLISbocEAB1USplAMI405vxug+Wglnl1SDXhnBmcIJ3UeiXClYqMoXc6ZAKqs5O5G+k+Kzh7a0KEWsK0RVP5IfOA4Jsy+s3TXrfy5y60aEodhnNlznXKlzlcvRTz4BSrfQWEhioOoAFX6Pk7Ehk8GeD99uGKNVIezN5amCjuNCIs5kvm5U0gNApY/gRglXJyE+Dn3A5YqG8IT6Xa4kiTxuR+q8u4RiqNmHHLScadfMq4l9pSwRx8bLkj3B8SacJ55GZXK2ljdKIrBD4gUwL0PKHtzAMljbG2RnoNgFsTrtmOSavsf+qI80oZa83
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:13:34.0935
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 95de59d8-3e18-4394-571a-08df553571d6
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008488.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5386

TAMP backup registers allow information sharing between different
software components/execution levels.
They are described individually as nvmem cells.

Signed-off-by: Clément Le Goffic <clement.legoffic@foss.st.com>
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 arch/arm64/boot/dts/st/stm32mp211.dtsi | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp211.dtsi b/arch/arm64/boot/dts/st/stm32mp211.dtsi
index 4bfd58b26b51..f9fe99dc90a3 100644
--- a/arch/arm64/boot/dts/st/stm32mp211.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp211.dtsi
@@ -133,6 +133,37 @@ syscfg: syscon@44230000 {
 			reg = <0x44230000 0x0 0x10000>;
 		};
 
+		tamp: tamp@46010000 {
+			compatible = "st,stm32-tamp", "syscon", "simple-mfd";
+			#address-cells = <1>;
+			#size-cells = <2>;
+			reg = <0x46010000 0x0 0x400>;
+			ranges;
+
+			nvram: nvram@46010100 {
+				compatible = "st,stm32mp25-tamp-nvram";
+				reg = <0x46010100 0x0 0x200>;
+
+				nvmem-layout {
+					compatible = "fixed-layout";
+					#address-cells = <1>;
+					#size-cells = <1>;
+
+					boot_mode: tamp-bkp@180 {
+						reg = <0x180 0x4>;
+					};
+
+					rsc_tbl_addr: tamp-bkp@184 {
+						reg = <0x184 0x4>;
+					};
+
+					rsc_tbl_size: tamp-bkp@188 {
+						reg = <0x188 0x4>;
+					};
+				};
+			};
+		};
+
 		intc: interrupt-controller@4ac10000 {
 			compatible = "arm,gic-400";
 			reg = <0x4ac10000 0x0 0x1000>,

-- 
2.43.0

