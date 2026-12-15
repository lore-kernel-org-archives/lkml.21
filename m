Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330733;
	b=lf9k0hEjPxJCfQS6WK4lHk7VSsRA/w8GePpFdAnB2EL+LGptTgRq4poMhjS8gVn/QeuL
	 w1LPb7dTpfjV4J1XQJG5HCBScCpV8Ue1NZXQII65v4E6cNi7ojBAJFq4Joo0YQUTO6RaC
	 TVtzEXSWXV3SUh4y35+XjsftG/15YuCSVbz6Nd2SmAi5rDgGy92arFYmZkVCHabshyhlO
	 7VT+boY/8POKKby0bw6wo04fuVgph2SPFLQ8InqoGItywJE05LDhBatEQFgL3SCpgDy/Z
	 1PmjIAq2Pb2gtHKc+UZlVys87XIofW9xR8AveJhyK55irolHZflXIm3x6xW3VyNkZrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330733;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=hYvHiEQlLhLINlumoQ4joQHYG4CoKDHJT05yRM/CdSA=;
	b=eVw+OQKmpKRqBUsKcprAfgX/XpS6+R1NU2oeNxQBM8ow2yQIjILAOgCK4Fn1Ilje0GvN
	 s3qR9xq77kzweytegVkss+FOaP2YNB7KjeopFeRdff7X1Jca+xHidHOMGAzSGSYc1C+7W
	 akTFXh+Yb/mODfHhKOl0/6ybSeD12o6XIZdNKH+8PVZEBbNhg5/hlwIJ95l8VPRE8yS5p
	 cNMiq45BaDRF8nharObEA7JuAvGhltjQTdPU7LjYpIwRQTRAouoE62qqSPOw4lIaCeeIC
	 hcCw6riVzWQFZMwvkFotlALptPUI8b5qS+wAafzBJkuPOcPm9WAIquEnqtYDxY0N06w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nb3Di3VV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.0
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010000.outbound.protection.outlook.com [52.101.46.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52748606A31D;
	Tue, 15 Dec 2026 10:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52748606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nb3Di3VV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ntghoCmltd4eWBGHC5A7/6tglsJJYQDoZMMb190qvb1nDmvI3V72swgVHv7jNIXkgp21OT/AV6pFYQ8TT6gOTJCd0G+AfxkEt/7WNmKmbDpU9H+MYyPiNYmm4GMH+VDzUTMAKqWTPICR2S06UtgmPyU5tlrWl3uBlOCbk1E6j2Kn00+CnoEYD1cwNw2yDtInVxb+46QHW4Zx2hiry0XJzKFAGt740TFWpT2nV2c1KQuvRcU8z6TWMj3WZO8+3BkVYPhtCBZGoB3Mk2rufktghdVejhRvoPl+yqZ97Zxy0u3pr1q8cBaKOr1C1FopKqKahHiKZWQy5RpD7LeaaKQk/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hYvHiEQlLhLINlumoQ4joQHYG4CoKDHJT05yRM/CdSA=;
 b=Ib4u7eLcCEWL93VOllf40gijBLnBBPa9N4X6ldQ9CNRl735oHjMEuQQd2sqqX1elfuI1nsZrswyG1a6GDIFvpyZoKcMoJ5iKCqIJxI9d+fJ6gJLnXuVhWoJsU0ql2zLxFqAIoO09saD3l4l3TwVXy/Oi00YIIv8JdhxboS2YTMxbGYADugKQlmYBDKfopG8yobcgduIU/ozRuqwsnhBQOHMKTb8qqaysEqgplTY/BWzvFZS5/eGWPVMwU9PiplTFmMFqz+VWAXkUCqdxvy8gRkHrkxEpW+G75bJsCFZ5c1+OX89s30X+0rCDGUceVKl6pMQpStSFTNIICIhzyJWTxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hYvHiEQlLhLINlumoQ4joQHYG4CoKDHJT05yRM/CdSA=;
 b=nb3Di3VVU/X6BxBvymwoOMR8JDtmvUoQ3l7WnJXuTLy2op0rYaF1cGWQ0L2iP54kOmlfvdxbT9Hx2yWcuYSbKlC+t6U5F9+CKGkoDWdcSzfDWLGlXSfiNRCGCIzZJqH6b61z7C43C106f0LaQLiRqO9J1bIalUQ60E56KSszYXw=
Received: from CH5P223CA0001.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:1f3::27)
 by SA1PR12MB6799.namprd12.prod.outlook.com (2603:10b6:806:25b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 10:32:08 +0000
Received: from DM3PEPF000265C6.namprd03.prod.outlook.com
 (2603:10b6:610:1f3:cafe::95) by CH5P223CA0001.outlook.office365.com
 (2603:10b6:610:1f3::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 10:32:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265C6.mail.protection.outlook.com (10.167.23.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 10:32:07 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 04:31:51 -0600
Received: from xhdvineethc40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 04:31:48 -0600
From: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>
To: =?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
CC: Conor Dooley <conor.dooley@microchip.com>, Russell King
	<linux@armlinux.org.uk>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, <vineeth.karumanchi@amd.com>
Subject: [PATCH net-next 2/3] net: macb: Disable copying received pause frames to memory
Date: Tue, 15 Dec 2026 16:01:14 +0530
Message-ID: <20261215103115.3694808-3-tarun.maddipatlavenkatasaikrishna@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
References: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C6:EE_|SA1PR12MB6799:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a196a29-3b14-4bf2-777e-08df5a96ab18
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261009221227099003|261009223027099003|11063799006|261021123027099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	b9nU6tgPkDumdXwzpOVBZwQdblEjDL6lD5fDONHuA1Qu4sfqgHFF+JvkG2plEscu4qjezHc4bevyigxp+J0em50pTZtoVCJjThi4/nQhytA6g3H+kP4H2bDMS1gqCGPRdhezw1rTk4+bsovGmPeS3zPWAadrgIstCw66SOk3RCJT+ZfbJyBF9a7XOxFYCE8Fi/Cn52aZalmuB00SBzgBl9DoCVKNQjZYCom2661X5k96DhUP22aBdFeCTQ7c0uNFyBV9t73/0ZN8AGHaAcZshGOjFrz1rzz5ndB7GD7Kr8DbFggwndPJpx6PNYhQ3P60d2vBS6KloTZrfgW2XVRqEVRIabaCHK5rqWfGYopKMmN7xq201tny0/N0O3vd7/6n8x2QNK/Ru3ZlHW/ZDu+fjOpTPqsUK25eILyqc5bgSvK9KMwi7PUGwrc+883yr+w5+8Mi4+u6vaIQIonOZ6nvukgvxtMWVwbQfqv8mbAz7eRGZ2z5kJ19Wz85AHoz6pOghjeocIwJU0vloP4ULyVxHT1UFofmwz4FHWx4C6o0NQCigQK4sjKDVEp2KxDXjYDuleZRRwf1RDA3vBv0YdbuBcBoGUH4h8ydXejxRSc3SJAEHmUmSGtKUc+c7KVan4xCjp/RIZpkaYtLGym+FD0A2/sHBmEDDd/ZJXGA1TOptC5S55xkVibZ8h8Zk0Kb64u2RGFKMM0w8mYchg1H2IY3Bg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009221227099003)(261009223027099003)(11063799006)(261021123027099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	M6ONRts8fnA8TTnJeWkTdrEF10SiwkDJ0+h7YksP2up2GfPWKWoEdWSeaJRlTumIN6oR22AxtMZcKK67AsT1k6Vyj90PN2yWi2n4NE5UeW8J/T3sCa5ZSVZpjLiWaZ0IrB4EU4FOIPfG7JgNHbN4yEpphnaIX5d0CxHOaygmnces3uJoTHO56S0quLmPkbaUW8TinyTX6ksyoNwV1xc8lbvvO+YKWjCgkpxpcD8/FuhcZOOL2R7+Nuz8mKKuxaeg0CVWvMm7osDklCxs51YOAsXuKwMse81WC3T/7YVssf8Yn+TPFcBJ4KZZ5NaTUeOHstCxyA86B7GJ8oEER2uyCfrevpNvICZfGXnFMUDfNed84sG3WBObBOhjJZIU4p2EMmwF7/AUHRw9lpouyF2p+6XKtjbZtpE3m+fSCC0QsYKC1agkKWIL8YIPy5CuDv7W
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:32:07.1545
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a196a29-3b14-4bf2-777e-08df5a96ab18
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6799

Received pause frames are handled by the GEM hardware flow-control
engine and are not required by the Linux network stack in
normal operation.

Set the GEM_DCPF (Disable Copy of Pause Frames) bit so that valid pause
frames are not copied into system memory and processed through the
normal receive path. Pause frame processing and pause frame statistics
remain handled by the hardware. The GEM interface in promiscuous mode
would no longer deliver MAC PAUSE frames to the host, and tcpdump will
lose sight of the frames.

Signed-off-by: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>
---
 drivers/net/ethernet/cadence/macb.h      | 2 ++
 drivers/net/ethernet/cadence/macb_main.c | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/cadence/macb.h b/drivers/net/ethernet/cadence/macb.h
index b7b4b6a38298..30ad6c7a8548 100644
--- a/drivers/net/ethernet/cadence/macb.h
+++ b/drivers/net/ethernet/cadence/macb.h
@@ -321,6 +321,8 @@
 #define GEM_CLK_SIZE		3
 #define GEM_DBW_OFFSET		21 /* Data bus width */
 #define GEM_DBW_SIZE		2
+#define GEM_DCPF_OFFSET		23 /* Disable copy of pause frames */
+#define GEM_DCPF_SIZE		1
 #define GEM_RXCOEN_OFFSET	24
 #define GEM_RXCOEN_SIZE		1
 #define GEM_SGMIIEN_OFFSET	27
diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index d6615cda4117..f89ce9633fb4 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -990,6 +990,8 @@ static void macb_mac_link_up(struct phylink_config *config,
 
 			if (speed == SPEED_1000)
 				ctrl |= GEM_BIT(GBE);
+
+			ctrl |= GEM_BIT(DCPF);
 		}
 
 		if (rx_pause)
-- 
2.44.4

