Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797508115;
	b=TU6ZRWXHDgIw+r1nWhDs8XIUrr72it9expOSU3S6YGY0IX9jH3EcmE4OKL/NwHllHZ7m
	 FiphUN436zn2qDeD1J58+Y5849gqNid9K2Khs5wpIOBe2HtvrmksVF/nXgNJHluWfuhRG
	 LLz2bZEiNL8W012Mn07ZsCi/9CNDymUGgGTNje5/a9E0M6+7BT53QDORyOInR506aruf+
	 DTeKd8GwwlIm2HPtfkMhEoTXHwzRiFVNzbmnr4YXZIX2IijrTyXOjHrl8MLMVsF8m2n09
	 CIpDadbg8DK6ZJJtWghivmufQJYtbbsdvev0RGNfjveElPTOxEaq6nB0oUyZ68FB/DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508115;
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
	bh=VkYQULVRPzF5b7/3O1lI1HUzxhLjHe4sZ21bUPgRId8=;
	b=z/0302TBI2BoyO+ZuOQgkrm8Plq6j1bpABqJciFAlvt9A47eaWbR+6F2lFRr5F4fwEeA
	 pzTT+ZkwvN3UO61WMK27A3WCoxufQ6VquxKgI7VwkOPSzh3e80HCfC0wbZ68LWqH8Xczd
	 aAsL5FoxE8iNdVG6twMT0PoyJe1VfOopAdlU+pbwPEBVBwvvqedMvRbdGnCdza+O3dOLC
	 SyIng15brWwk9iwM8tdWWx6s6jLXnevea/aNIeNrZZdOenegXz1P66wcY4IBRhK04qvv5
	 Ndj93w9FzKJMXeeB3+Mgme37bI2NKtcKil1toij23FWnVYHzVv3h4kPNPGYFMuY4nmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lspwGCl4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.29
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013029.outbound.protection.outlook.com [40.93.201.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC617606A6AD
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC617606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lspwGCl4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kDf2gqGsSoWgYos6Q1rHQ91k3wRawda+yhu6nG6WDpkfL4bQ2J6w1WmAZf5KxhufTv06wit0Pc6YRmZHDU37zBmYcOkfHCHNOEhMc8XOsi71TzWZqAXhVQK9/hHO9N9/KV6croNMUdJ3Jo661XMbmixc7dveilmpTtB2ca0rwgstaTZWbF8fjEpHPnJTtSsuSleI/Nk2hb6GxTB6nQIpj549+C1MCeQCtQFbsJwsuoEJv7FnwxhqZrKXJaO406DWCmYSm5QGPxH+QtAloY+JIO1dRpDo8lz30uGESek8nBBSE8rpkvyuFgQSkrQVm4NZLGRS8sD2ZGZzSciKonuqzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VkYQULVRPzF5b7/3O1lI1HUzxhLjHe4sZ21bUPgRId8=;
 b=swOjc7l2Syeb87M8JfPCj8JbbSZp9UEjVSG452CoWt5V3XyKS42zWkWJX4CUL3bAvcdcHPLQZbbDrCRJZe31dXOe/UCGVMvC7otfNVM6JyRuq4fMVxvxuTvWIjCjtgubuchTl2SNYWpgj6Rfe1/VCIY4wyHSrap5p0FwsAl61ESON1D3+bgG/AxUkgxrbmPOv9Cls2Uk4NS0Kb/D5Y0Oa9IXLvc5tBUHsGuQAGlwavViuinMYhPxj7qsm6K/QUn+EiEDbmyElGCmVACn0RbQB4UJPFkI/zUHHgF/LZl8JlhrINhKZmlykFaSP+AocEPQ4ute5U3sTbd5vNoLrYging==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VkYQULVRPzF5b7/3O1lI1HUzxhLjHe4sZ21bUPgRId8=;
 b=lspwGCl4OictPCQl7xGp6R1N3nY4Djhsp5nWIioz0lfkHKr7plcC8oyF2FQY+gdzxAQhbxn5lz9td9d1ncehPb42mO3Q/Q8KP9jlo1uOG/GleSUDuqsW22SYcooqudZE7tXk6XI1sLyBjIMZ0D9EkZReTP9oTUi+0ejGNjn6o7M=
Received: from IA0P222CA0017.NAMP222.PROD.OUTLOOK.COM (2603:10b6:208:416::28)
 by CHXPR12MB999246.namprd12.prod.outlook.com (2603:10b6:610:2fc::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:48:30 +0000
Received: from BN2PEPF0000A88F.namprd04.prod.outlook.com
 (2603:10b6:208:416:cafe::1b) by IA0P222CA0017.outlook.office365.com
 (2603:10b6:208:416::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:48:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN2PEPF0000A88F.mail.protection.outlook.com (10.167.248.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:48:29 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:48:28 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 05:48:26 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<michal.simek@amd.com>, <git@amd.com>, Shubham Patil
	<shubhamsanjay.patil@amd.com>
Subject: [PATCH v6 0/2] i3c: master: amd: Add IBI and hot-join support
Date: Thu, 17 Dec 2026 17:18:16 +0530
Message-ID: <20261217114818.3323126-1-shubhamsanjay.patil@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A88F:EE_|CHXPR12MB999246:EE_
X-MS-Office365-Filtering-Correlation-Id: 51cee452-45b8-4221-0196-08df5c33ab47
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|18002099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261009223027099003|261009221227099003|6133799003|56012099006|5023799004|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	CU9GdU4wG4/ZNkrQrNKQwJscmruCowCbp0sRun5deT1/xHW+L5bbP3UEVxbAm3yR6Q5LXjYG/3LVstzwWGUAIBWG3fx+zx3pNBPc4OA6cJ0OzAlbC8hkmD4lmEFrv13oOvWOCbkNhkpJAB4FYUUHkdQVJMfndGhsHZkywXNStik3n5ppuXJh9iMnF/Esih5NFVyr3k251t6qbSOn3Sg5tXVQQ4OmrYTJnlhGubVT7b+hJKmEHojqqfa+JHwk9N35dX8LjpPqBF3bIrVDelSSGwmtsyVcfr9v952K6xoMZ/HmA0oAKnCABrWPRnOmyDKKuBca2pnPUO+U7RXpZdnBp5R2e2u7jOjyN2btS36cFSxu83yjkC2fFYH1yEFm1//+9yH2enCeHRF+qN209VSs+h1qM1KtFjlHmo1gF76Rop1vrvfEd2Sk942k6GGbGQ3mje88Ea59GfByFqdx7+KLkvYq3/n8ZID45OsXwK68bC37YS9gPZAAAMBn4N5sV1iQ71tNSyj6P+vyS0IY+x5HdkPHpX0vSJpOLvxDHKnorftV0r8NiLQRJoz/5bmy/AxVE6UP17KFd/Xgr9yzwxP8X2sMVkR97kZehFNd86nJjWry74RpQ+zstA1/L54oI3Nk84Hnh6X11aHeLfBNqJFFkw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261009223027099003)(261009221227099003)(6133799003)(56012099006)(5023799004)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gu4cGr9gwmj5rp1LCyZxFx+jJB5wBTCkcBQkCW1RVz9uJe1m+4E/OhddZWPPtPDpcXgkKN5QOkSNDL3P/nB5bqgL+KkvlhuWjG/MEqJD1fqakXdx4P6al9nm6T2jcfSfYEGIvWycgN1xQ9zVw791Q97imLc7HK0Ssa3vMKNwltuAZkPQvi6pDRCD+Yp3783iqZ50MqfghB2/FqgVn3MwY/zwhydgk/5V1Nty2q3US4MmWTtwjgUW514gjG0rmxvlSOoazHpdR3+QYZFTjiF8Ai2SrbbVVkxiU7q6hc1hzlou7p3GaGGaAOjA5Hgknq5RbSYwyd3ZHEpw661DJWYOxrCihcheHJOEJpuIyyjn/u5dQHwXKlH23Z4yvs8r5+tG9zCeFXgaceRkYDG06vcyKU9iwgbqKVfOrV/McODo3KxuqAwVZl9Li+llskQXUI3O
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:48:29.6111
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 51cee452-45b8-4221-0196-08df5c33ab47
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A88F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHXPR12MB999246

This series adds In-Band Interrupt (IBI) and Hot-Join support to the AMD
AXI I3C master controller.

The controller interrupt remains optional. IBI and Hot-Join callbacks are
registered only when an IRQ is available, preserving polling operation for
existing configurations without interrupts.

Patch 1 adds IBI reception, per-device slot management and recovery.
Patch 2 adds Hot-Join support through i3c_master_queue_hotjoin().
Hot-Join acknowledgment is disabled by default and can be enabled through
the I3C core's sysfs interface.

Changes in v6:
- Addressed sashiko review comments [1].
[1]:
 https://sashiko.dev/#/patchset/20261206161251.3043714-1-shubhamsanjay.patil@amd.com?part=1

Link to v5:
https://lore.kernel.org/linux-i3c/20261206161251.3043714-1-shubhamsanjay.patil@amd.com/

Changes in v5:
- Drop the capability-property binding patch; keep interrupts optional.
- Register IBI and Hot-Join callbacks only when an IRQ is available.
- Handle IBI completion on the falling edge and recover from errors.
- Fix IBI enable accounting, early-termination handling and FIFO draining.

Link to v4:
https://lore.kernel.org/all/20260909071340.3649271-1-shubhamsanjay.patil@amd.com/

Changes in v4:
- Patch 1: Restore v2 DT. Keep xlnx,in-band-interrupt-capable and
  xlnx,hot-join-capable in the AMD binding; do not move them into
  i3c.yaml.
- Added Acked-by: Conor Dooley tag.
- Patch 2: Probe "xlnx,in-band-interrupt-capable" again.
- Patch 3: Probe "xlnx,hot-join-capable" again.

Link to v3:
https://lore.kernel.org/all/20260908094257.3196120-1-shubhamsanjay.patil@amd.com/

Changes in v3:
- Patch 1: Move in-band-interrupt-capable and hot-join-capable into
  i3c.yaml and drop the xlnx, prefix. Keep the HJ-depends-on-IBI and
  IBI-requires-interrupts constraints in the AMD binding.
- Patch 2: In xi3c_xfer_resp_available(), read IBI_TARGET_ADDR before
  popping RESP_STATUS_FIFO so a raced IBI is not paired with the next
  address. Call i3c_dev_set_master_data() before publishing the IBI.
- Patch 3: Probe the generic hot-join-capable property.

Link to v2:
https://lore.kernel.org/all/20260824044835.2924141-1-shubhamsanjay.patil@amd.com/

Changes in v2:
- Patch 1: Renamed the properties to "xlnx,in-band-interrupt-capable"
  and "xlnx,hot-join-capable" and expanded their descriptions; expressed
  the interrupt requirement with dependencies: instead of an
  allOf/if-then clause.
- Patch 2: Do not lose an IBI raced with a transfer - the IBI ACK is now
  held off for the duration of a transfer so the target retries, and one
  accepted just before that is delivered through the normal IBI path
  instead of being drained, which could also consume the transfer's read
  data. disable_ibi() returns early on DISEC failure instead of
  disarming and desyncing ibi.enabled_count from the core. Added
  synchronize_irq() before disable_ibi() returns and before free_ibi()
  frees the pool. Reworded commit message accordingly.
- Patch 3: Use the core's i3c_master_queue_hotjoin() instead of a
  private work item, and only queue when the design is hot-join capable;
  the core owns the work and cancels it on unregister. Reworded commit
  message accordingly.

Link to v1:
https://lore.kernel.org/all/20260814115155.3974988-1-shubhamsanjay.patil@amd.com/

Shubham Patil (2):
  i3c: master: amd: Add support for in-band interrupts
  i3c: master: amd: Add hot-join support

 drivers/i3c/master/amd-i3c-master.c | 714 ++++++++++++++++++++++++++--
 1 file changed, 680 insertions(+), 34 deletions(-)

-- 
2.34.1

