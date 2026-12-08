Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796722620;
	b=n6LNcqHmb/uXFH8prUdnaQwGfKdvoZ0jiGTHiEJsHsxG408tHZfn6tbTUEQE8gm/Xo+R
	 lG0iBvaRupXv7DUuAFG7+CCa9h0SLb1iR9p4wMR78nkSOB+iAG4rImUX2r9k9vYdYeO7M
	 ipaKmD+fFv/9VnKfE9tT8qVEkn98ZcIU6cReuOjfv+2pdAYaB5zkXmU0SDANDhg9xWh97
	 no9ZOL8wK6MpIbGU33IpUjcmOH6swYfsDQA7NjlpZfSLDs0nISUnyCkjM7q55BFqOzdq1
	 K5eF+IfU8FKHaomAWvRgUOvoxsjs2XmDJUCmnsTLZGo5W1/kkho+XFmHmEwzUd/W0Pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722620;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	bh=kXerR+mvQybI6DlsXc3j56V06ywqBbBjEM+muwO+g+o=;
	b=bQ/G05/Zpalf42biVSd9E21ZZMWq+QMfrmFG943kbGUKjcjDCCLGi4j4YcQlgS/2iYI4
	 kihOgKK8ab/VGK6MXpsoeTUw3y51xy5Ajg2r6VDLmGJKbGVCxBDT3bYlL7LnlqYV3/CHH
	 G0fes+bx4jn4sJF7dD92PSZhy4GEMjWdva33O7TrYPmRVOReyG9tjJ9wfN5ith19cjPZD
	 +W9v1bi3fB/YuNbuje8nuak00ECe3oOUFKUDshhdH1FEKgm4prdhWu7lomirpIDjGEOIN
	 ftZck4TUulr8tM0tGauITnK/vet0nTZR+tLfVkHY/wUkpn+ucoA6ZoQxf1LO11Oqj5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TFkcZcDT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.34
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010034.outbound.protection.outlook.com [52.101.61.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A86606A33A;
	Tue,  8 Dec 2026 09:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A86606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TFkcZcDT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yoTliS0KqZXK9wzndnXX/dn9myK9J0FbngN54j+ugH38F93sASPBddFpOEnT7MXeZ/w1xfXINEOK80SWlbdAOkaasJm3e9oszmVv1pPZDIbEtrLs/gUR2YYZbbDsTX0FgcVNryiXWafom17gma7k0oir0x7qBrmsT2PEeWEkfpsPcKUWBO7/Sr94b1mYGZY3j6baUDR7HwfDNmqxgs5i4DEYMM23j+DH8Z1yIXKNWw203UfI0UqFsyujUsvv7ngAlKEGAziaWHQvfswA5PoRWV3aqWS1KfpNa0dTP6CMbAwIp++vhn8SbPLkqlHnsAUsCPRBx3D4MjZMoUvIp79mNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kXerR+mvQybI6DlsXc3j56V06ywqBbBjEM+muwO+g+o=;
 b=jhL5W7dGMqJt9iNVrWcFt9kzINi2PKKAc5w5Njx3f1rVSZEcSE9+9nBoYp63mk9491gUGyMuCJpQ5Z4C2ADwlyUeNEb20lt+kpCI2TOeBzdWoED73jGp3HCrLx7l/Cy5SDEO8LYJQBotH9X1BjAuwIpEBcRgD++kaThbMiq46n9j33e6LKwtDK/5Sxo5w42foc61rd5XxMpU78/JJ6Ad/SJFUys76G2odYkFaXXGFg2CJrXtQvxl7b4qpn0glZM4fL8FN0+zZZZY2fjJZ87eUb/6PqUqAMmmrMtjTKugXdlEaCeAREWjRL18kdA67d+/jASjOInTiyj9C/cxldTSKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kXerR+mvQybI6DlsXc3j56V06ywqBbBjEM+muwO+g+o=;
 b=TFkcZcDTllgB1lTpgNk36Mq9qMgZvfcJC956WEE5pvoxAuPNZ5335buONnhI4fyE5yxBedgUEZFOKk/CW0uOYMG2roqXOfAzi/QvQWCoW2cVy0gz7CxxIN+aETrcmSjygbOJvQWrHllBoHUpUG3bOIcrDOJ3f/G9eEN/niNPxKM=
Received: from PH8P221CA0065.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:349::13)
 by LV2PR12MB5968.namprd12.prod.outlook.com (2603:10b6:408:14f::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:36:54 +0000
Received: from PH2PEPF00048913.namprd05.prod.outlook.com
 (2603:10b6:510:349:cafe::4) by PH8P221CA0065.outlook.office365.com
 (2603:10b6:510:349::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 09:36:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH2PEPF00048913.mail.protection.outlook.com (10.167.243.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 09:36:52 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 03:36:49 -0600
Received: from xhdvineethc40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 03:36:46 -0600
From: Vineeth Karumanchi <vineeth.karumanchi@amd.com>
To: <theo.lebrun@bootlin.com>, <conor.dooley@microchip.com>,
	<andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <vineeth.karumanchi@amd.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <git@amd.com>
Subject: [PATCH net-next v3 0/3] net: macb: Add TSN MQPRIO and CBS traffic-class offload
Date: Tue, 8 Dec 2026 15:06:31 +0530
Message-ID: <20261208093646.2652922-1-vineeth.karumanchi@amd.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048913:EE_|LV2PR12MB5968:EE_
X-MS-Office365-Filtering-Correlation-Id: e701c734-b9cc-40d0-32a7-08df550eca97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|13003099007|18002099003|260925021911599003|260925021311599003|10067099003|261028144727099003|260925022911599003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	oe0Go2INhL1G+hF/MdhD6jV5AITHpDOmhPVu2Vqz+o3j4MfjObcQFkdxy09IVbl40ijlm3br45Z55GQ2Nesj3jWpW1X0RS1uSFzJHYPmJSm2qTkgCVZ6opZaqHy/OsSOBeS6scb9+0HSv4sC5qmuORlOaBWrp+7KFa5tQefFooeot1uHGvn3rXjrsWcKnuOASunIEYLinV3kr5DDd4YYfFc2SXkKNVhdWo84gOX2wS2vXdE97xiO1ekMgRrd8aNVKDCD3nNZR3no2dCkus/opKgmbHVgg7KXPSOG5oEK6MIhnK2oJHE7XLrXPB/GgqVUqgvxWdZ8wfvSmNa1dHwbfR9smolYrHuL+sRY1/lNfDyT/yoXQqfJlK5RpYiQtPaGaVTl2miXIcZtKU58Hag2HszCy0MCg08kgQQEOPyQ53QbbV11hEbHfhhDh65/0pVlPI/Sr87dZW2wqglGNC+JN+pMHzWA7Tlw1q9T5SS+O0lITKBdJ1vWmKeEx5eKLhTovhU6mnUpNhEiSRwNd0tOmEt4L3BmdJeSiV1R/OFsM1PwPqvBM23J2364H3KYP3+JrnJxYOG1O6bmkvPOCX/2JrETP7Zyfs06p4GAwU2/8h6TcfmRQlL32W6A2W/kz5/NcdfZc0L6nSH5OqJsgOK8i8mzJ4C/3Jpd4YGiS3yqJzg=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(13003099007)(18002099003)(260925021911599003)(260925021311599003)(10067099003)(261028144727099003)(260925022911599003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yGzeItSVbYgUAR53s4lif7AR1f2/qpn2L6yTr1URZH+xDbuRIJ8khMs5SHKBCq3L+ArgOdq7ag556+OZPRbULW1OkEBjKIP7C3LdDuG8GJt43TL3pWAXQtXBCjqFt/lMqxdBNRiuosZ9OgmGI7E3V8lEpmAn8ABIidMIU27FH5EpGT8W5ufFHmElIACZnAa/kdhMFBYOps9QVwUz77enC5E9vzyxA8rwdOFf7hnnLu007XypEz/VOTNEtIQnU7BuayNvfT31wVpNoVrAnHFcor/ptbMX6F2X9KxMu2lJi8qDQPBwGjZPDz+Ul9RBa8RsVOCCsFlGjmUx+E43qryL6FUq5BTfvAwMAe2vFUpYwfg2xFCVprWJsowERes114zCM8H+eqh0p4gmyHGjTNERZOqyaliLXCLi0JU+udHiOKqM0d92oBtiG1hnsSwRKXRr
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:36:52.5972
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e701c734-b9cc-40d0-32a7-08df550eca97
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH2PEPF00048913.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5968

This series adds TSN traffic-class hardware offload support to the
Cadence macb/GEM driver, building on the existing TAPRIO/Qbv
infrastructure.

GEM IP versions that implement Qbv (e.g. Versal GEM) also support
additional TSN clauses. The series first generalises the existing Qbv
capability flag into a traffic-class offload flag and centralises the
common ndo_setup_tc() preconditions, then adds two new offloads:

 - MQPRIO: traffic-class to hardware-queue mapping, delegating queue
   count and overlap validation to the mqprio core. Only the TC to
   queue mapping is offloaded; unsupported options (preemption,
   min/max-rate shaping, non-DCB mode) are rejected before changing
   TC state. Mappings with descending queue offsets are also rejected
   since MACB assigns higher hardware priority to higher queue indices.

 - CBS (Credit-Based Shaper, IEEE 802.1Qav): per-queue idleslope
   programming on the two highest-priority queues (Queue A and Queue B),
   with the idleslope register value derived from the current link speed
   (full 32-bit range for high-speed GEM, port-rate factor for standard
   GEM). The implementation follows the TAPRIO/ENST cached-config
   pattern: the config is stored in struct macb_cbs and re-applied on
   every link-up. The cached config is dropped with a warning if the
   link speed changes, keeping CBS disabled until reconfigured. Locking
   uses bp->mac_cfg_lock (mutex) for setup and bp->lock (spinlock) for
   register access.

This series depends on Théo Lebrun's patch series [1]:
  - "net: macb: cache ENST config across link down/up"
  - "net: macb: implement ethtool_ops.get|set_channels()"
  - "net: macb: distribute evenly Tx SRAM segments"

Changes in v3:
- Squash the "Move TC capability and PM checks" patch (v2 2/4) into
  patch 1; the series is now 3 patches instead of 4.
- Extend patch 1 commit message to explain why runtime TSN detection
  is unreliable (DCFG1 layout differs across GEM revisions).
- MQPRIO (patch 2): add macb_mqprio_check_supported() to reject
  unsupported options with extack before changing TC state; add
  macb_is_tc_to_queue_priority_ordered() to enforce the MACB
  priority ordering constraint.
- CBS (patch 3): complete redesign — replace macb_cbs_add()/
  macb_cbs_destroy() with a cached-config design (struct macb_cbs,
  macb_apply_cbs_config(), macb_cbs_queue()); use configured_num_queues
  from Théo's set_channels() patches; serialize under bp->mac_cfg_lock;
  cache and restore CBS on link-up; track qdisc_mask separately from
  queue_mask; block macb_set_channels() while a CBS qdisc is installed.
- v2: https://lore.kernel.org/netdev/20260909142056.1433875-1-vineeth.karumanchi@amd.com/

Changes in v2:
- CBS: macb_cbs_get_queue_params() now returns the idleslope register
  offset instead of a bool flag, and the idleslope is programmed via
  bp->macb_reg_writel(), dropping the per-queue if/else (patch 4).
- CBS: zero-initialize kset and expand the idleslope conversion
  comment (patch 4).
- Rebased on net-next, which renamed the struct net_device pointer to
  "netdev" (was "dev"/"ndev"); no functional change in patches 1-3.
- v1: https://lore.kernel.org/netdev/20260807095012.640223-1-vineeth.karumanchi@amd.com/

---
[1] https://lore.kernel.org/netdev/20261127-macb-set-channels-v9-0-0b3addec7886@bootlin.com/

Vineeth Karumanchi (3):
  net: macb: Rename MACB_CAPS_QBV to MACB_CAPS_TC
  net: macb: Add MQPRIO qdisc hardware offload support
  net: macb: Add TSN CBS TC offload support

 drivers/net/ethernet/cadence/macb.h      |  40 +++-
 drivers/net/ethernet/cadence/macb_main.c | 329 +++++++++++++++++++++++++++++--
 2 files changed, 356 insertions(+), 13 deletions(-)

base-commit: 0154ba32e7a29400c74453da44c6528159483d27
--
2.43.0
