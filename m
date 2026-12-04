Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796361985;
	b=fxgdMkjrrbsCx3NIIrYoZuRBJKJ+xp1MQfY/XVGnrI7EHuC8IthfEiABfWnrXLXSrECy
	 ODNeEMSVd4D1K9YwuBAy5lh+4L/6mYglFpl510NYRF54nhq0Vd5IVjtDlUi4ieER4s4dx
	 mMQabh+COWIkjqEB2Qy6oSrVXIx1SCvNwRzhwapI+j03Jzm3KI1JDNyBcfDXG+aL5QuCu
	 zj0BeJUHv0nQIxgCKfY0OQ2YP4FPW1UahPjx8Jm63icUSX/KTr0kmuyT5fAB0YcIwUOsU
	 8zo0Jo4b6woZ/OeJtfZKSKhB2ABRJJUfhoCMxFxIUV7AYkWjWmU9IXwQGQxT1cN3Kdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361985;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	bh=V59oPbcNJ5M6n5fIT3jjIEyLJbFKC6POZ8FTO3rZjP8=;
	b=NonvDEHXRh03tOKh8gGIuJOrPMSC3rMHVQIv7HDfk3RZlbm+or5KuCcaYR2A0LdSJoHu
	 mxEH/727StNq3gBurIgBG6A6zMe9vFCFedzf6+TPOO3qsxEnZ3XTdECvSmeib9fblVOCK
	 Y+F0L4FGJZYDjSfDrzfJkZCmw0sv45MhhY0Szlc2AgINQjz0v51T9udqoqgXdubyuC3g7
	 /5m/+90R5hQcI8viyZKo+Bhe0jSNARG2zHZjB/CIUo3GUeUEfOxno+BGRQ0SBXwaWX94D
	 JptbbTIVQxOXD1ObzWyKP8yJiombxZad4LUoAIO3x/Cu+8uwlw+axyQd3WCLIqs5RUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rgbGVrfN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.39
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011039.outbound.protection.outlook.com [52.101.52.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4042E606A322;
	Fri,  4 Dec 2026 05:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4042E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rgbGVrfN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UyNK9JVhRIjwC2DSEr0ZbuWA0SPtfTmXHDjfrlfbg3F/IcCrUyxR4rjjOwiprwUjCOGNFlOaQqDkOOOSGVEYuptJDM4+mvz/UKkSONMGDu73PlFxdAEVFyizlMqG+CEoTqi8RXNhoj+GrzNtZSfRBE7sB3eG6WCfQfvU0stjpmrN/9susV5HcC6hRykxlz3i1/DM1LoB6ScwtwT+7GSYN1vKeTERKjS7B9jWd4gCIVH8m0fX9Zn4I3fOc6iBX9slyScA8+d8Ddp0BR7oUp1i/Y9cw9e1VWsBFk2wDI0APUU4t0AKCmaI3tr29mQwrcEDL6JGsCKzgTMsQgvT8nxtbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V59oPbcNJ5M6n5fIT3jjIEyLJbFKC6POZ8FTO3rZjP8=;
 b=cwkBXRfF+oioGFLOlyP1ppFfF+hgZRdizoX8kFzwmdWX5NVdYn1Rjiyl86hinklFmsGqtsdmJoKmTRKBhP4VfEx+2b7dMLs77HnWql+T8f1qLl8WdIlaoaiPCTvTGgE3ZlnvVaROQ9D0EhdCFkrzGolhvaU1m0qyYOyaCgbYbnuvrdhSRMbcEQW3fMqEvXiUn7ms/LawCHVPy8OYFsbBnxil+CDGL4aMK00kdW6ERdUD1D/ga0srz/B+53fenHDDx94ruS0AsSJelPqEmM2/xUmnkYO+XB1/yPOoipG4gnF0GzH8dgbEDZ+HWBoui4odobjynN3ciuhbxUJ1CQIExw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V59oPbcNJ5M6n5fIT3jjIEyLJbFKC6POZ8FTO3rZjP8=;
 b=rgbGVrfN+b4au5GCwwoITo9NzvEcs2XX6j4J3tO0LIJjmjlNseQFg623bOEoqf874sSBt5o9VSTgvwTaVzgCT+Hy4c/D6vLZsO4V0nWE9zuTjhKsSDg3QbLCcJeKkFDWSMQ8T/7Y985++/mzQhc8CLqvEfGyUzVg6py5RYS0y40=
Received: from MW4PR04CA0379.namprd04.prod.outlook.com (2603:10b6:303:81::24)
 by PH7PR12MB7284.namprd12.prod.outlook.com (2603:10b6:510:20b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 05:26:20 +0000
Received: from BY1PEPF0002696A.namprd05.prod.outlook.com
 (2603:10b6:303:81:cafe::ab) by MW4PR04CA0379.outlook.office365.com
 (2603:10b6:303:81::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 05:26:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BY1PEPF0002696A.mail.protection.outlook.com (10.167.244.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 05:26:19 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 23:26:17 -0600
Received: from xhdakumarma40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 23:26:15 -0600
From: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
To: Michal Simek <michal.simek@amd.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, <amitrkcian2002@gmail.com>,
	Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
Subject: [PATCH] arm64: versal-net: Remove cdns,is-dma property
Date: Fri, 4 Dec 2026 10:56:05 +0530
Message-ID: <20261204052605.1707151-1-amit.kumar-mahapatra@amd.com>
X-Mailer: git-send-email 2.44.4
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002696A:EE_|PH7PR12MB7284:EE_
X-MS-Office365-Filtering-Correlation-Id: 088bb5a8-f1c0-44fc-24b0-08df51c72050
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|10067099003|261021121427099003|261021123027099003|261026121527099003|261028144727099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261009223027099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	dlNM6okyZkuUccUAKIUX4YLP4t4iAx/DL5sicxnVZSIG+WJZdO2NZx/TzoFbFXPcO74XCZsTGSmdHnNqpisgtvVyqD+VQfQcZiTTc8GN8S9VOy3C1mL+qwk0XzPzjn3+RoTs1g7V6nxkD96trkZHXHcPhBXkI5QheJxEuZsuCHOMzjg6QspkmDk8872mDU0DJneEa496qbCAFjZdAk69uUi5xbvcDrhMcvjFiO9adMBn2S/grMFkhm+TNczhi+FZBZHM7+rCxwz6fba51puSWfufs4uWNZVk+VenIOcqzcsvo+I2da5o3W+58OK0ZQZQE3W2tVVC73hPWUYdewLf9UdrlU32olR/eOmMVSeQKz4l5693nsge57tVQDgmpxIlce/cNMrfMkHBNEY/rULpsrpyVnS1lf3acRKYlDJ/2lEzkFf1YVdKwBGmiRziasAZbJcJp+uh7aYX6JzR7Yi3HoAHX/Yj1Xbh/Kth3aYbHvhk6qPHuxsENczKmXQN3kPBEc+UHj/5K+83hzkPLkfZiOXzuhOY9CNjbTUxrzP/QhsGK+/0XYfmyL1/RJ3yf7mf+oyG0dme7mL2CqFpW94ZYHxqAJcTqjTR9Pz5BDnl9OnWW2yMQ3f+X/HfUqEsMJ8rFWyx+IA/AVGrwPwPxYm8wYwBgB4Vfgk3NwqB/4Kl0RSV1WD04s5VI0QNIi3DVOTYV6ZC76vdF2PMfJnG1C2svA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261028144727099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261009223027099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	oeIjhojwuTfSu6OnDPstyttRlLLGjvpvGOyEBDiCltNgP3cvir/GdcoPlU/6zQmzGl6Fbpvfz4T1woqAJ/38KxezjqmRBcccYD/a9jRyWsKMKPwiAZo4OmC1ggM5yFO3WCmmaFv3emdd4t8FAEBTksR4nxjik00BwF+mtX0J/+cbh5RZhcdUdX0Z6Dhnk4z9vJwqmaP+XBg3MuWaDmYD33WmBD0Dvu2NVur77Sbt8R8rDBNg2Hl81/VFh7Hnq7mJnWAH4KuwXCvBlct/jwLDikE79tBVEzyLuu2h808Wa2cq3+p05UNtivQKVhj/RUjSPQm/hfcxyJmklXcc7oWF0TVfuaGm7628RvXhLFkZTNB8QZab/ivc0F4T6QR/exLYqJ9iU5wDFgnKzocQpkmxBsTV+LEd6ItNUVc+mrNj2yj1TpJq6ewO04R+1N8K8x/7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 05:26:19.1311
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 088bb5a8-f1c0-44fc-24b0-08df51c72050
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002696A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7284

cdns,is-dma is not documented in the Cadence QSPI binding. dt-validate
cannot determine its type, and a board that enables the OSPI controller
fails dtbs_check with "'cdns,is-dma' was unexpected".

The property was only ever read by U-Boot, and U-Boot commit
55e097ec88af ("spi: cadence: Remove cdns,is-dma DT property") replaced it
with a check of the compatible string. No Linux driver reads it. Remove
it.

Fixes: 99adc5299f7a ("arm64: versal-net: Add description for b2197-00 revA board")
Signed-off-by: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
---
 arch/arm64/boot/dts/xilinx/versal-net.dtsi | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/xilinx/versal-net.dtsi b/arch/arm64/boot/dts/xilinx/versal-net.dtsi
index 21bb917bcba1..1a6b415bb72b 100644
--- a/arch/arm64/boot/dts/xilinx/versal-net.dtsi
+++ b/arch/arm64/boot/dts/xilinx/versal-net.dtsi
@@ -946,7 +946,6 @@
 			interrupts = <0 182 4>;
 			cdns,fifo-depth = <256>;
 			cdns,fifo-width = <4>;
-			cdns,is-dma = <1>; /* u-boot specific */
 			cdns,trigger-address = <0xc0000000>;
 		};
 
-- 
2.44.4

