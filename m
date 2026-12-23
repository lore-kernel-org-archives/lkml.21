Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024218;
	b=WN57Ik35qie4qpLLV0hF+TVrFssrXrXiCxTt23sS3EzqnjiisZrOBj5p8SRM74jvzlS/
	 HdJ5+iTontuOIkyRDA9kIChlXYxq+dIYW92sdtfWYqjVfIcCK0NHvftEfxtFpJKbP/aHT
	 8V+CSFDYqL9OMzhe+pBwFmuPTX3ghGRVg3QiHhF2pKVyJGaJFJGXGg5js9FfuQXm7KW7+
	 t7g2s7vtfB/WrNLfOIqF/V0HVcJ4Bz+U9YsLrmpOc1eCl0mpnMcgb9bbdWEiJNDtcxw5Y
	 7xgtq+OUDTpFWdfWby1bULjYYXOT7Xf6Yfrgawk0jIGf1GNFD+uFIaLS+NZ7lg1BPQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024218;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=aGpEAQPP1tSeDHMdMi2qZIKVsFxpLFeadM+TviVW2uc=;
	b=jY/AMITQNi2Phhssfn9IhOVJ3i8ZBp4ErIOJ47Q5yEeL7rlV5qd98G08alecmRKvWBMq
	 VA3IsNrqaQZjBGPv8kA7Nn+COgyo3nYPU/Zqxfk8SNtAb73cKf9a7ZhhzyTqk12yquH4Y
	 47b5yDJHdvlfy/04X8XFObaYz/gsEmIHSsV6fM7yB7MmKFrRRDHF6w8WKhwLcliVbCZvT
	 Yp/FW3odcuUPBWkFdL+SLPPzmZMld78Q9fcCLktG9Dkcqe63Mz+GMzb4p/+14vCmIUA74
	 ICxy4/rJcEWwXf0mj931zsXoPPQBqZGbQR+d0EoQLQ+He7gNhDZILTXIS6F1s6fywIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ne2Kk5qp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.71
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011071.outbound.protection.outlook.com [52.101.52.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB96606A339;
	Wed, 23 Dec 2026 11:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB96606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ne2Kk5qp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iV1RlPyAhNsbQ+Rd8z2vWFyOwx8uN96EOMFItWcDMHf8RE4Go2Yuup4ZiiWiObj3x7j0mqJrseR1vtBCwqDPU1XaZYOBsXaRJcNpjFPDA0jKG12AHYWfQakKXb12Po4B4QbOKKcvGUOO0yOWKDPoBHY9nkaFb109QPh21y7+3ZD/DMeUk6dGRC8Ve65OklpGZsNr+AdNNXMQS4Ys+uA2YQk8m6OL6nwpboFuTzvH2K2h+uRq/KaYj4JawdqMuDjVQkUWDL3Nu7A0eik+8osDzU3PSaMkXU5JJVhmG1P5/vZAevsPMljHh8Ikaujk+x2ck4KTnYHtQGxaOmHSmWRQDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aGpEAQPP1tSeDHMdMi2qZIKVsFxpLFeadM+TviVW2uc=;
 b=t/fvcES76ow1kjYhyp6Q+dGQohbUu+aG17YqEU7zleZ4Y67IUloH7UnWzNnaV3I+RcoUuaLWtajmerd4jVLWbvgg3nSHPXfoCkJ7J04HXoGwguusOD8tPvflLqNfpnVKoTSo/Z61kNxJ3NjAEWZAUXMww0EwnMHNAN40Eg2xZV0IiytFNMLGOKnqWlCEpD4bVtAWsiBgMrslgqmFwwBLHFgBIz+KQP7A9a+HnpV1zlF+I/LrDG1+QxljA9JJTws9M9uzRON+9amQuIltVJI4X9uxck9g7MO1OieAL6+dTG7yGhkqoO4npQOaK5Uv6TL9chPoPRyQYAMZgPzeV1zBVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aGpEAQPP1tSeDHMdMi2qZIKVsFxpLFeadM+TviVW2uc=;
 b=ne2Kk5qp0tLt2VfOI+RIQEOpFSAGaFeNLal7/I2QXHAGCHzwFVN2SQhjuWziQUwTht+rYfnSro4XpMDc9vF/ZtzV7NOJyKu7wMGAxJj6V/ZVbI6VQwRRgzrfn6l62fOJC16l5SHgAoIItKDNoDH4rdLf/jiwn1U/96EvjDfoJKA=
Received: from DSSP220CA0002.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:3d3::14) by
 CH3PR12MB8725.namprd12.prod.outlook.com (2603:10b6:610:170::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 11:10:12 +0000
Received: from DS8PEPF000000E2.namprd05.prod.outlook.com
 (2603:10b6:8:3d3:cafe::60) by DSSP220CA0002.outlook.office365.com
 (2603:10b6:8:3d3::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 11:10:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS8PEPF000000E2.mail.protection.outlook.com (10.167.23.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 11:10:12 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 05:10:11 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Wed, 23 Dec 2026 11:09:25 +0000
Subject: [PATCH net v4 1/4] ionic: fix devcmds racing the BAR unmap on PCI
 reset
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
Message-ID: <20261223-b4-pr60-v4-1-63aac19e6326@amd.com>
References: <20261223-b4-pr60-v4-0-63aac19e6326@amd.com>
In-Reply-To: <20261223-b4-pr60-v4-0-63aac19e6326@amd.com>
To: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Eric Joyner
	<eric.joyner@amd.com>, Abhijit Gangurde <abhijit.gangurde@amd.com>, "Allen
 Hubbe" <allen.hubbe@amd.com>, Breno Leitao <leitao@debian.org>, "Nikhil P.
 Rao" <nikhil.rao@amd.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E2:EE_|CH3PR12MB8725:EE_
X-MS-Office365-Filtering-Correlation-Id: 02f5d554-a069-414d-c483-08df60e550ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|22082099003|18002099003|261026135527099003|261102123227099003|10067099003|261021133027099003|261021121427099003|261021130227099003|261022115727099003|261009223027099003|261026140227099003|261021135927099003|261028144727099003|261021123027099003|261022075727099003|261022105027099003|261026130827099003|261022113327099003|261026121527099003|6133799003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	GrqAhbadJT3sVDUU05EjPojfG7tiQKJ8OJqMA37EIP9jV/C6dJdCTOzTfyY4UMgH9D/Q9w61OsH69dZPRwGojcLSIMXepvL255eZnG59YhMJMMdXdlogFcNvFM1hq6QsIRdTFj7kHHtW4uu48XGlb+HcocSKTUvg7rgojdn3n7UZEbk4kHrGRgcMqCSAjqVyucEr08+Yuz7Mc9A33wgM1qF6hkNFpGgZ2fqqSSvpxkBO9AkflbLCPEw2JJHOE/Otts8tM599daOu/2SeCAE6GK5vVZxsqbNuhmMYxP4k8zUkMb5+rH+kX7PD5ySr8OQVkFaTCEI+EU5uIAQ1t5ZgbpBbpe+L7sukmP4xtJiM17AQmiuiJs23Vo5NHJxTeurC4ijQFxHdDp6WSFnGQYSSsvZuC3tJ1GmIIXKmQpnIjT/Wcp5M5xK0qvn6Y37b/ThNqPbQM8ngyXZzbxIOElC/hpPZ+fXjCDMx9/+m2z+Dx0usHH4QclCsE/9rAe3zLRTeazRh+PHGA3pMmNeOz9l45ea2TuBuCeSo3Cm3gH/sqBCyCuSrycXbxOexe5a/V6jgWP4bdD4wh3BrPR1eoZ0ZhOe3TeMl6OXgJVuJiq/cdygZanbhvF0xNOFp7tbO8S+T5nDCgZnftGPs1ckxhGYk+RdMvBQIhFWxlqmGPfWpZXk=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(22082099003)(18002099003)(261026135527099003)(261102123227099003)(10067099003)(261021133027099003)(261021121427099003)(261021130227099003)(261022115727099003)(261009223027099003)(261026140227099003)(261021135927099003)(261028144727099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026130827099003)(261022113327099003)(261026121527099003)(6133799003)(11063799006)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gY52JcwwXAioZbi/sdYxR5U1K2gPmu4m2gbN1qDZ5butUTtFM/dIRu1K0Hd6SgZvB8uPCqweyLvJLvoS1lV8Or0zpHd6um1A/MPjmy4a9oYcEZWucvVjB8Rl/H0paatQoK6mig6DGlYjll87NH7n1vj3CV8rcOW6DrNBdLEyC/PFUyNlXpcxt2Xc4f3YgBBrlE5WAAVO9wAun9Da6HfxgJhQjkYzISG+G8xM/Sn9hDKyYme3IhWAxeS9GxoRg+Mf3Rlh2O3kb4YdjNscrlMMqIl1LD9o2TaOcqV4R41VmpBzBPNj+5FO/1H+YHmteHTOapbmhWc5EJC9Ybt3/dxZMSYSgd0QszZ2aCdMhdVy0yjRLTI4hzFgAx8ToCom1IAX1wM0Frt7O76CecivxBCIUHyhiT26n5Y+Wbnx3BfNHpPw4sCZLY96LLzZ0fT91txv
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 11:10:12.6538
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02f5d554-a069-414d-c483-08df60e550ac
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E2.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8725

ionic_clear_pci() clears idev.dev_cmd_regs and unmaps BAR0 without
dev_cmd_lock, so a devcmd from ethtool or devlink that has just tested
the pointer can access the registers after the unmap.

Make dev_cmd_lock protect dev_cmd_regs. ionic_dev_setup() publishes
dev_info_regs inside the same lock, so a devcmd never finds the
firmware running without its command registers. ionic_vf_start() took
no lock at all, so its devcmd could also interleave with any other; it
now takes the lock as well. The identify and port setup devcmds are left
unchanged: they run from probe, from recovery and from the link check,
and a reset destroys the workqueue that runs the link check before it
unmaps BAR0.

Reproduced on an AMD Pensando NIC, on a kernel with KASAN and lockdep,
by holding ethtool -d between the dev_cmd_regs check and its read with
a test-only kprobe module while a PCI reset ran, flushing the local TLB
so the stale mapping faults: without this patch the read faults, with
it the reset waits for the reader.

Fixes: a79b559e99be ("ionic: add FLR recovery support")
Fixes: 7662fad348ac ("ionic: check cmd_regs before copying in or out")
Fixes: f43a96d91df1 ("ionic: new ionic device identity level and VF start control")
Reported-by: Sashiko AI review <netdev-bot+sashiko@kernel.org>
Closes: https://lore.kernel.org/netdev/179539559673.3135.12079878343644861835@kernel.org/
Reviewed-by: Brett Creeley <brett.creeley@amd.com>
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
---
 drivers/net/ethernet/pensando/ionic/ionic.h         | 3 ++-
 drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c | 2 ++
 drivers/net/ethernet/pensando/ionic/ionic_dev.c     | 4 ++++
 drivers/net/ethernet/pensando/ionic/ionic_ethtool.c | 5 ++++-
 drivers/net/ethernet/pensando/ionic/ionic_fw.c      | 6 ++++++
 5 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic.h b/drivers/net/ethernet/pensando/ionic/ionic.h
index 1a50783171af..5971efdac84e 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic.h
+++ b/drivers/net/ethernet/pensando/ionic/ionic.h
@@ -42,7 +42,8 @@ struct ionic {
 	struct device *dev;
 	struct devlink_port dl_port;
 	struct ionic_dev idev;
-	struct mutex dev_cmd_lock;	/* lock for dev_cmd operations */
+	/* lock for dev_cmd operations and idev.dev_cmd_regs */
+	struct mutex dev_cmd_lock;
 	struct dentry *dentry;
 	struct ionic_dev_bar bars[IONIC_BARS_MAX];
 	unsigned int num_bars;
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
index 6177a68bb658..5a73db2da64d 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
@@ -221,7 +221,9 @@ static void ionic_clear_pci(struct ionic *ionic)
 {
 	if (ionic->num_bars) {
 		ionic->idev.dev_info_regs = NULL;
+		mutex_lock(&ionic->dev_cmd_lock);
 		ionic->idev.dev_cmd_regs = NULL;
+		mutex_unlock(&ionic->dev_cmd_lock);
 		ionic->idev.intr_status = NULL;
 		ionic->idev.intr_ctrl = NULL;
 
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_dev.c b/drivers/net/ethernet/pensando/ionic/ionic_dev.c
index 8e8f7d8d174e..90543c61c75e 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_dev.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_dev.c
@@ -409,8 +409,10 @@ int ionic_dev_setup(struct ionic *ionic)
 		return -EFAULT;
 	}
 
+	mutex_lock(&ionic->dev_cmd_lock);
 	idev->dev_info_regs = bar->vaddr + IONIC_BAR0_DEV_INFO_REGS_OFFSET;
 	idev->dev_cmd_regs = bar->vaddr + IONIC_BAR0_DEV_CMD_REGS_OFFSET;
+	mutex_unlock(&ionic->dev_cmd_lock);
 	idev->intr_status = bar->vaddr + IONIC_BAR0_INTR_STATUS_OFFSET;
 	idev->intr_ctrl = bar->vaddr + IONIC_BAR0_INTR_CTRL_OFFSET;
 
@@ -869,8 +871,10 @@ void ionic_vf_start(struct ionic *ionic)
 	if (!(ionic->ident.dev.capabilities & cpu_to_le64(IONIC_DEV_CAP_VF_CTRL)))
 		return;
 
+	mutex_lock(&ionic->dev_cmd_lock);
 	ionic_dev_cmd_go(&ionic->idev, &cmd);
 	ionic_dev_cmd_wait(ionic, ionic->cmd_timeout);
+	mutex_unlock(&ionic->dev_cmd_lock);
 }
 
 /* LIF commands */
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
index 8f316d1ed9f2..0cbe2f437a61 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
@@ -108,7 +108,10 @@ static void ionic_get_regs(struct net_device *netdev, struct ethtool_regs *regs,
 
 	offset += size;
 	size = IONIC_DEV_CMD_REG_COUNT * sizeof(u32);
-	memcpy_fromio(p + offset, idev->dev_cmd_regs->words, size);
+	mutex_lock(&lif->ionic->dev_cmd_lock);
+	if (idev->dev_cmd_regs)
+		memcpy_fromio(p + offset, idev->dev_cmd_regs->words, size);
+	mutex_unlock(&lif->ionic->dev_cmd_lock);
 }
 
 static void ionic_get_link_ext_stats(struct net_device *netdev,
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_fw.c b/drivers/net/ethernet/pensando/ionic/ionic_fw.c
index ceb975147508..b687ff396460 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_fw.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_fw.c
@@ -131,6 +131,12 @@ int ionic_firmware_update(struct ionic_lif *lif, const struct firmware *fw,
 
 		copy_sz = min_t(unsigned int, buf_sz, fw->size - offset);
 		mutex_lock(&ionic->dev_cmd_lock);
+		if (!idev->dev_cmd_regs) {
+			mutex_unlock(&ionic->dev_cmd_lock);
+			err = -ENXIO;
+			NL_SET_ERR_MSG_MOD(extack, "Device reset during flash");
+			goto err_out;
+		}
 		memcpy_toio(&idev->dev_cmd_regs->data, fw->data + offset, copy_sz);
 		ionic_dev_cmd_firmware_download(idev,
 						offsetof(union ionic_dev_cmd_regs, data),

-- 
2.43.0

