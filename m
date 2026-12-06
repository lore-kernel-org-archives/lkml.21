Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796573589;
	b=rg3qkX54lzSuA8kVHzGlDfS9jztdJqppeG53mOfVQADEHzo4M9hO+w1OfymvJoQ/njI7
	 T0+q8WMTSdnr1dxAJWXbhqE08q7WY5fnFjCvMI8CxQM453tOzOdlzJZo/d6UFedk0bAfY
	 cPYMI6rdQm4XXkK81O4HlYt67cITQTAFrmlFnFnEgbQLDiOqCI9DmdXBAoKQMBGrgeaXs
	 GitfBewOImKkd6PsRH73d6H5iV99jvbWlTbso7Z64fptsaLxwlA5RBPM1XXHf/TsY8Bza
	 DndYhPrKkVtfgtZXVZs4oaa+shgNImHENI4tJp77f4a5LLS7T0/seMsE/FH8fHUuWiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573589;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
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
	bh=U7//HzQZ2uV8IshgjxjN4OdxKuNJrdmz0TrKYzh/B9s=;
	b=C8w4MkHmUYUejftQUafgXOaVoZ/Dxd9aj1FQnDi4bgG7XOpNSQgFalv2i7nEJkVHWlnf
	 j2zG7Io9cuez/eAd4xfYC1WWeVVZ3DwDev0UPEWjPxTEkN0XrkowEOP90b8dJg7v711mR
	 54SwurOsp0tHzG3jlmz4pgy4IvyWormFiZDYGRFDQ6K65pNTr38ANV4OF9oTzYp4zb0dB
	 p2/kafLSm4pOyZX3/UCIEMprSdW6bTsN0NVQt9zruyG2RVbeKv1lh/SxXOPJWNIKFo4bm
	 MtU7huRPD4/Oqs2XRm6CyhuZHQj9y3FSbuP3Ro0Bc1v+3SeyIi//XgMxDcSRuRfdSng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ClpjHuHl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.3
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010003.outbound.protection.outlook.com [52.101.56.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91071606A33D
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91071606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ClpjHuHl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=so8BgWoOZ/oj1H7jymVnMLNGs7giYE2oWBEQuLeK5zFwNK/xKaAAadIXuJdWfNgSbcVbTPDWm2Arr8RhbzytHnCP54aAJQzORisi4AKdI2zp2qEDEFE5XxNeZOZ58OGPvkpfetWrHSK9bsoOr/8PhwGtTwR+FNjPwzQYTKbCXVvfxcG/ZCYFaQpmKzb6kwBhvk6WZgTbG3dw629bmlSWZvw1oyH/o0tNdYg7dn17OoewLQh4508UdW2W09X5keC6WSqKt/p7r7O882agW0AgNnG90rLUnxRz4EFxzoPBRqSx5KG7LZ03CqwXyPM332UGEanektvg0AeBTIX6aRkQYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U7//HzQZ2uV8IshgjxjN4OdxKuNJrdmz0TrKYzh/B9s=;
 b=w+mOFIdZFLGWLB9bGkSqrI+UXjRL3zwh/VhK/2M81lI5oNlwzwFdexO4n/QjAC9/8ip/AMz/50rGCVnZDKsTutE+4bWnA2ykNLAhNZQZX57frbgIiziOOtHnTGpNUPqQtKqeDWmPuluocfJ78oL/Vwiz+wFImvgYUtMit4ooquMaaXcFFrG/OPqC+Fui7VXVrHPsBKDjo/HPb8BAbdsGVqWuPau8NGm/6V4p6r3aIURZhJpg14SALTyNA+HuNMykgTVxLEHyqzwyaoPrYprvfeAHAg8uQJFzhAlJx9bSWocVy0DZ1JlmPX9tGQSU6Gk6+To222Z3w1UquXw6iVcTWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U7//HzQZ2uV8IshgjxjN4OdxKuNJrdmz0TrKYzh/B9s=;
 b=ClpjHuHlcotyEPJdC5TloOLHO/jCGBBlpF2wN7+zw97WTzD6V7GZNbVY9kpr/G1gvlMz/lViVb3qSgIhPpYhmM2//sX6TUSHw15vwMqCfhmJPoNHGhigR/BeNTp5zURQyuRZMw4swwfpp9H6nTiN4CEG6FDQJhU6pSo33teTRhQ=
Received: from BN0PR08CA0021.namprd08.prod.outlook.com (2603:10b6:408:142::16)
 by IA0PPF1D04084C7.namprd12.prod.outlook.com (2603:10b6:20f:fc04::bca) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 6 Dec
 2026 16:13:03 +0000
Received: from BN3PEPF00022BC0.namprd04.prod.outlook.com
 (2603:10b6:408:142:cafe::8e) by BN0PR08CA0021.outlook.office365.com
 (2603:10b6:408:142::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 16:13:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BC0.mail.protection.outlook.com (10.167.248.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 16:13:03 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 10:13:02 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 10:13:01 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 6 Dec 2026 10:13:00 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<michal.simek@amd.com>, <git@amd.com>, Shubham Patil
	<shubhamsanjay.patil@amd.com>
Subject: [PATCH v5 0/2] i3c: master: amd: Add IBI and hot-join support
Date: Sun, 6 Dec 2026 21:42:49 +0530
Message-ID: <20261206161251.3043714-1-shubhamsanjay.patil@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC0:EE_|IA0PPF1D04084C7:EE_
X-MS-Office365-Filtering-Correlation-Id: e3ad0a51-dba2-4cc0-f656-08df53b3ce29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|376014|1800799024|11063799006|5023799004|6133799003|18002099003|3023799007|13003099007|10067099003|56012099006|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009221227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	M4pdTOodYvk0eabeDcqcQVoGUjhxWRBVzTtjGBuOTnzs46RCokpmpUEigj6g+d3aCW2Y75Rb77PNSyseyO2qxPT7iw6zVUNdBHQYc1dq4wKi9d9ULnziKUnGEkertFMwWawFsCO1a17rV53jNiRzihM+yrPRZUpfIxLjw5hQnyh8vvR0Dd4NELNZ1jw0Uz0MyrxhH5+MCM/YCfB7mhlRTtmiaxpBqG+5O9aVct0PS4LloERCAC2nX+yUEkwkSwsVXIEaWTFPffd63kVlmObZC1sgaq5/sStTfKXyVsVPZIM9D89gWNuJeWezSVk1BvTQEbnm2j0JAV7BSF5N+8Z8yV7qJiMBwDqQFagWpQE/woTe2f/n+yNkE9QR/sPjN6o0bp/5jfvG1rhBWHoCjrIckDBxUUhBDZ++K4WXAAVsfqBlY46XbmjHwGrQhLtf+yJNnwhsNz5NXVrcJB60fzCHOgnHQAy1Zwae2QnwaZoDM6aLhAd7/Y3mdamA40hyEzAfZf9/BpjLSLdDhQtlfZTDwEMP/cRmorLg2aPPg3PSMxB+prOaoaE4IiGh9TwTvoSQoV8Qm8jLLyJvbCNtZcbI1h0Yntrp9CCsQGikzL10D/R1A8y/AqPTpwTWpRaNrD08cUz2oEOuay7X3HqFUdfclTKWLt5jHR4+2Moad9WFpTs=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(1800799024)(11063799006)(5023799004)(6133799003)(18002099003)(3023799007)(13003099007)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009221227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PFYBO7ONfv2oR1jmcrfJFdfbelDe4CgYRLWme6OJTCN1sGQ+fPF9Cfmg1GeeMvBz75Yyu5WjT+OHWrOXqqdS5UM2nta5Z8aFjuat67VdqNOrBlZafN9LKG3cFb4fKrX3pP/sspyTy+4L3YX86GT+NlnEmyHwp7/XSgDdS6aKxTP1rbhz34yflOsSIPkFmDtpUhnUfwHbHCWuBok3ZORWbrCwXyorepNDqt2Yr+6WnsJRJqAS7fhSrE4WHJhunhHDvZvM64nv9VXghdefL1BzNg7zNy604hQF/BS8ntOVfYaxOeqJEGGV1+QFlfpTf+Ak8nLGlrI9+DLn9eeFsXL3iqFFXqRERNSkLsWpg7sG2TgI2F8eSkmAE7DnSoIZA4K1Bzxhmn+7ogbW0qRTbOg2j6O5Tzb/xEMn9Cmrry/s+ZdDtiC3me91XYH9Eb9KWfm9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 16:13:03.2584
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e3ad0a51-dba2-4cc0-f656-08df53b3ce29
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF1D04084C7

This series adds In-Band Interrupt (IBI) and Hot-Join support to the
AMD AXI I3C master controller.

The controller interrupt remains optional. IBI and Hot-Join callbacks
are registered only when an IRQ is available, preserving polling
operation for existing configurations without interrupts.

Patch 1 adds IBI reception, per-device slot management and recovery.
Patch 2 adds Hot-Join support through i3c_master_queue_hotjoin().
Hot-Join acknowledgment is disabled by default and can be enabled
through the I3C core's sysfs interface.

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

 drivers/i3c/master/amd-i3c-master.c | 640 +++++++++++++++++++++++++++-
 1 file changed, 620 insertions(+), 20 deletions(-)


base-commit: 1b9e6e5a451a0d3b74b6cad85920b77bcf32e221
-- 
2.34.1

