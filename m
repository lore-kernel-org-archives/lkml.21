Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797184409;
	b=Ayjl/RP8fFItshkUWQ3IEa4IWGFGdyuPw2WBSKqq2jjxF1UnqGmAFF9A9w0gNxW6DwX9
	 U6CL2KYJU1sGQQE9zG8U7axl5jSsdUk9hIsNOwAx7GgFjE1st9ibSEgiA5ObWK3FMEoag
	 yxWJwPOI0EX6/rjNOefjAeJp6gN9FT6jF+RHrPQKQzcoL9gtN+KrxG7OypLlMp7qW/uV3
	 yrj4HpRMUnpvWWqzp1B7VkXxQnP/lrvU9HM5/cvZVvHj0+qtYzuUBk9a+rIiegquGoXQr
	 2Vh9QTEKesWqpMp3j6KpuflUaKSqQYrLjXB2RZ+NWE24evGPZL9ExP5pMGVRedqYp2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184409;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=9Qy3FJhx4hIEgd0qkNbNagU5wK5yvTUM7XnxdJiPrF8=;
	b=MU1X1CBeGt4CW8kGteovCmW3Vix9lBFV2QO9riqTCFShviOdg//jaNkb5W9yu/JPTuzE
	 bmkM/LLhJPv3AhpB25K80aZUf0176ZCBrcIR+oQ62SNUl8NCCC5tRGqiu9r9uLiH0Erhh
	 E7Y71H5Tbq0NAVPo7vthy9oByR5xYGokY/ua5Uc9jNBtmkq6JW2GsMrsXOFwr20hXZJKm
	 Xre3+h5J1sVponLCtENhOY4daD6LrrSwPLNVWq6w7lin5p1ZB8s4V44SnFGKBuBVqE6HS
	 EDswYthDZVuuE3mCi0YoZBjPqMScWKN0aKRaStdB+VlOOBPsOQGinnESxfvyGGiIyVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="XqF5/r53";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.10
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013010.outbound.protection.outlook.com [40.93.196.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8FE606A31D;
	Sun, 13 Dec 2026 17:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC8FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XqF5/r53
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VrTYxCUE/d+ijmrmoZbJ3UhjcR/eZSj3hnEdX4iNsg6/gCHw6Vxfm9M3ir/W2UZb1/r+5Jlkf7lwvuOlxjzps8tUPn3gtGvhn8Qau1EXcBLrI+NbaWQ82D7zAZqIsd0DNyHCyME6tAyKSWqmnpXhHKIwiB0ReL/bdzb19s2QPTzMDtvu/Ky/7B8xwFRXIGbwj8OZ/NQVwiKrDYF5CzTs3+036LDOI7CdTR6QJYlIPdUIi1JFA1ZPqmDEPmn1H9ZI2OJI47E31q8uY0Qnrh/NUwcYcLkt+def3GpwtDCAZVCIKEJPh1RXWPKxjfAnKhuvehkJCNYOA1q3LQ/+zbMAMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9Qy3FJhx4hIEgd0qkNbNagU5wK5yvTUM7XnxdJiPrF8=;
 b=PQ+x6hzvK/v94z5R0dfS3RWx7KJwafN6rl8pQeDpNtTzs8ybz64g7JtX3lsh/b5WVqt8/8RbTuzu0HtxGAGC3Mzf6kwIkqcV78tjhevMjwyFR6azH0GSlHkO52UjzOD7ebv85MgeDj5cYC5b1OAk95cGCg3xIVPZl7WPGgTLEc4Z7w908NnEsLH21rA8RsZOw4DPNg5ehocASHEUsvLCj9P/Um6sNRNIn8ougKm0yG65aBCW+5d+Bn5Ar+XsQknUSLJskIWiPMx2EstKk8rRUqR3Uz+HdLlvTbhLiT9baRnZ7qaB5WeDnrLEOPQCd5La53vvwPojfExtIx035JQu9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=codeconstruct.com.au
 smtp.mailfrom=nvidia.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nvidia.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9Qy3FJhx4hIEgd0qkNbNagU5wK5yvTUM7XnxdJiPrF8=;
 b=XqF5/r53BlMGiPZEtGiNjSGXQ/zXfgcroAfxDJ/q+zNvjuFSdQhY+YCX+4E6zkpMBcO4vMvQ5T90TBg2DB5CyB/zSejO+3pnbi6rZAlrZ6kjOwtlXXbPsOml+ko6KKiZgpCj9bpMZFuqEDakIAZxiK4NT6EXcrpm9l2L8L8pCnYB4xp0ULCaJQEiMYCfgBxOT3Nhp8oEbM14pmgsmTOs025DRQo4ZAeZe+3Q7gTHiLW0MnbvqEmx/lJQ62SnFaxH7Ot/ddMjGTp0AHs1G/WkE/Y5SqmJJvQof5xSWkNg7HeYZa9MzuF1qILkN66sFM63cyZEXazaS5L4c2hPWQ4SpQ==
Received: from BLAPR03CA0020.namprd03.prod.outlook.com (2603:10b6:208:32b::25)
 by DS7PR12MB6311.namprd12.prod.outlook.com (2603:10b6:8:94::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 17:53:20 +0000
Received: from BN2PEPF0000A892.namprd04.prod.outlook.com
 (2603:10b6:208:32b:cafe::28) by BLAPR03CA0020.outlook.office365.com
 (2603:10b6:208:32b::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 17:53:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN2PEPF0000A892.mail.protection.outlook.com (10.167.248.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 17:53:19 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 09:53:07 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 09:53:05 -0800
From: Jacky Huang <jackyhuang@nvidia.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>, Joel Stanley
	<joel@jms.id.au>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andrew Lunn
	<andrew@lunn.ch>
CC: Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>,
	<devicetree@vger.kernel.org>, <linux-aspeed@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<openbmc@lists.ozlabs.org>, <jackyhuang@nvidia.com>
Subject: [PATCH v6 0/2] ARM: dts: aspeed: Add NVIDIA VR-NVL BMC support
Date: Mon, 14 Dec 2026 02:52:22 +0900
Message-ID: <20261213175224.479259-1-jackyhuang@nvidia.com>
X-Mailer: git-send-email 2.43.0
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
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A892:EE_|DS7PR12MB6311:EE_
X-MS-Office365-Filtering-Correlation-Id: 544cbad4-02eb-4081-e7fe-08df5941f934
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|56012099006|11063799006|13003099007|18002099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|261022105027099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 P/un9+1/E3zDyXRf+MCiLW31vYbWGVVfgZPWKeu8MGdYDBYayXE4tTXQOnmYjNSMbTk5lHWrXXnVssxjhDBcDzKDtOKlt+E3Xoq17ZLRziYpFCjAuWEvCvauAIp6jItsyPyF28wrcvvxSD/3lx20o5jOCe94IKimTTi8dvOqNZrWmcYsHOB/nokK6Kg5g9c4wtmlC2q0jKfC2fwFVwR9pUlwZ/8tjWjIRoa3kif5AVqKnLpJ7EGLK3RMxy6HeWsvjvm+hcrRmaY9F2OM2syJtxqxCai/oTjNR/RWY/kE0yjf5X5BxhrHS+KR++hrLaLUQ/GUMjIQkAXQXxVGsCTb/x6SJHBLgdp2fkTCFfKfjdpsQM8B4D2AXJb59AinUA1LqCBoNUNvUXGhyW2k5u15cTxndqvwtf5AkhzwGQaM9M6XuaZPQlb9MWtILbH/+knHrVpR+Q/IKOksP/qKr2DlpQwQDJjdLOKlhpQpqnpQqCpYjkVk1QQkwFKEZuDJ/HSK84ZpduVZvx1Jmc/TlaH1KnNizJFR0331FW3F1IpE4njkQIzPWcXPLhkd2HPJX06Y5rkWuxLs8FjAldZOqLRGhS42o/G/uFQCf22RC7cD+yhmuqwxCDEaQAstX3kmuBDd/yvqI4xoGpZqJudtvQ34g3rnK43HfGsGfGwaDBRlQbyFBDH4e6BMN9vIlAXr7RgvF+o0Srnh1wC8nEhba3qAVA==
X-Forefront-Antispam-Report:
 CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(13003099007)(18002099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 uK1K/1Kkt1D1QT4Z4UsxP4D/cWWxqcsmOQ3IaxCWroVlMPMTCMGtC6CP2hAbutn4RSObRjuCT5GNrKCAlixNvV9WUihe9XSeLvWkxNKEBRRUMbRaqbRFtBBrqdTTvuf4WpaFAYdtlfPIvr1dIEAFybvUjpmBmc90H1yhmNpdkMjCmuurXQ+XtHjZLkNKOihJXZ33kc2O0i41BKyqGCO1EWIrR0Pw/C8+E8W5kLRXxcF0dOQge+L5cgtCdUi7Ai3k3WYJc51/XApuk0eoddiIa9pWgcPjLGLmGAz2i9JSh4V/0k8Lm0kO/GheWEwuEUZ+UrOwJIOuw854AeLFN5+3BeW76v/EsdRFpycP4teHDKpWxWebnHL0fU1DhkXsNinb3iXzN7QRMqDNB+erYLkux5tR2ePw7CLf4QLz6uoT6/ZksYt1b5Z+jDV3TjwFz2Ep
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 17:53:19.6971
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 544cbad4-02eb-4081-e7fe-08df5941f934
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A892.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6311

NVIDIA Vera Rubin NVL72 is a rack-scale platform for AI training and
inference. Its compute trays combine Vera CPUs and Rubin GPUs within
a rack-wide NVLink fabric. This series adds the board compatible and
device tree for the ASPEED AST2600 BMC that manages each compute tray.

Changes in v6:
- Replace deprecated LED labels with function properties.
- Drop the unused 16 MiB framebuffer CMA pool.
- Remove the redundant status property from flash@0.

Changes in v5:
- Use the standard OpenBMC 64 MiB flash layout.
- Add USB compatible strings, I2C buses and SMA GPIO expanders.
- Add the NCT3018Y RTC.
- Update GPIO line names and array length.

Changes in v4:
- Update property and node ordering, spacing and line wrapping.

Changes in v3:
- Reword the &mac0 comment per Andrew Lunn's feedback.

Changes in v2:
- Correct the compatible of the PDB I/O expander at 0x75 from
  nxp,pca9555 to nxp,pca9539 to match the actual part.
- Pick up Acked-by from Krzysztof Kozlowski on the binding.
- Pick up Reviewed-by from Andrew Lunn on the &mac0 and &mdio0 nodes.

v5: https://lore.kernel.org/all/20261213160505.441064-1-jackyhuang@nvidia.com/
v4: https://lore.kernel.org/all/20260728085640.1001890-1-jackyhuang@nvidia.com/
v3: https://lore.kernel.org/all/20260710054849.3178747-1-jackyhuang@nvidia.com/
v2: https://lore.kernel.org/all/20260706101526.2556226-1-jackyhuang@nvidia.com/
v1: https://lore.kernel.org/all/20260702165524.2168091-1-jackyhuang@nvidia.com/

Jacky Huang (2):
  dt-bindings: arm: aspeed: Add NVIDIA VR-NVL BMC
  ARM: dts: aspeed: Add NVIDIA VR-NVL BMC

 .../bindings/arm/aspeed/aspeed.yaml           |    1 +
 arch/arm/boot/dts/aspeed/Makefile             |    1 +
 .../aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts   | 1647 +++++++++++++++++
 3 files changed, 1649 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts


base-commit: 5b5aef54019395591f2dd98b2fd60c947b8840b1
-- 
2.43.0

