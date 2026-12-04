Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796421900;
	b=J54fiqDz0OiQmabue5vt0OTzX1dN3wBP3qIxqRYyq1TUOCPZMulc/KzRmDT8kW+yVV8U
	 YCgsN4/gSJhDsnciOmraA4dt9aRE6lQwExhMXlUKX8D3KOnCmXyf2O0cj6aIRqs2dWzui
	 hXuJNz0+5rNSKHo00+3ztz/J0H2y6wdfRHTuO884942H4AMKB3aYdYZFBNQCtlNQUDKpl
	 w7a6DpYQP690tLh5J6jd7Guqlfbaz/ix4TEXQEzHGAJcphXY62ViSdP7Kwz5h+hafksbR
	 jPzC9keA1uKK6pdBYJK4stRDBymS9xX5T7MhZQro791sij/GS3AsIFgSpqbyXVGgLrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421900;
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
	bh=72vCHsi0UL/27+27WA1Kw4bfHNTD3eQS5ecnXIsGAxg=;
	b=VrDQsBCwhGkLJRWr477Ka7aaNz+cObl4booee9WafU840cRw7i3mG93Znbn/vH4a7sOn
	 PXHohwifA9dinHVqxRwDe4lfBpJkl0RMLrC201SQlp6SKyvUVyh4dr23vQVoDLh5Jzk8l
	 gzPZ1B5vQxn6sasKDLJj4PJ4PqDm5iqQTwGYvZMZhWRa36K27xitlIY3SvM+GK4q2fVfd
	 d2mKR7UuCfOAxojRmJM5pGovOie7C2aceAeB3isWKAdF3rhIvJ4f7HGci/BX+uucqjy7c
	 r9+ac1B0sw9IAZsWjgiyw9/STnTBZGJDrNOkh5tAaWaCxH5Alb0GQ40gBrFbyqEwLSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jYnNwSZR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.59
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010059.outbound.protection.outlook.com [40.93.198.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF00606A686;
	Fri,  4 Dec 2026 22:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF00606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jYnNwSZR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xH4VL+jHWbATh6lf8cWSEZrPfXnW4KrhlchXXE4yCcTD3qHWGWW1+tCsmHJbUSsoH7i/AME+6FakxhRl9u4T/5AnmD4DrjC2NIrlDsOrQ7CYXEop5dFKZQ5bFg51afBSXzwDpbUMoxMA4gkHzw6yHer2ZSKM4KhhYOJZV7Jiek/wA3GV29OJgVA2HG0E3BJ4PRaBWplPbG9IpccNBzsem9cJwv1E/YJTmpHz16Z0Iuem1a1gvbxIzd8TDzkNUVH76EH5vlzDdr50x3AllXejeaqkm1UO1lXJdY03tcaY8A5cMLVkOjvI0SdiA2EAInBXBLi9qdgVDjlLzxH87lbViw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=72vCHsi0UL/27+27WA1Kw4bfHNTD3eQS5ecnXIsGAxg=;
 b=Nri44GmcSqwF6SSAtEd5dFYoaL0LllXisf9c4P9gBERfR8etMagYI5EUoPoEN2nnZPrZGjGavuWYcu/Vl33y5QhWoHg1AeFSww6AHXQ5gRUO770FY3Bkqtv1hCn37KQeT3AzpPRLKxcDe4BsprWxIruPu5XEaKv+TEBADUKkiQFXEoBab9wQjfjKXpeA/8Iv8tNTSK49HLJ+xciG/6DWJ0Nnhkv2YZpv+uoagiB8+ZAJnYQXL06iR9pgnIr75SRO0kMMYDLy4gwKvrHNC7vDRR9VcWHW2tRxyVDE4UZdrC6ksPcu6d9reix9n/fRyAfc7kkGemH6m1dx8fWogJpTyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=72vCHsi0UL/27+27WA1Kw4bfHNTD3eQS5ecnXIsGAxg=;
 b=jYnNwSZRtqJps1D7ROiURKBthWmBxT7+LaVytg9T4tbM6/ay7cHUa/NWSY73QxxWcGkgIVSufwUgRD6tab8rDTGC8USOBePeslRer5TNLNWbZSsYA9VpGGT3Awjo2/+IiTEeozwRS+a4bEWTv3Z4Vxxhi+qolHRPjmSyHkAkslI=
Received: from BL1PR13CA0238.namprd13.prod.outlook.com (2603:10b6:208:2bf::33)
 by CH3PR12MB8512.namprd12.prod.outlook.com (2603:10b6:610:158::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 22:04:51 +0000
Received: from BL4PEPF000003F3.namprd04.prod.outlook.com
 (2603:10b6:208:2bf:cafe::43) by BL1PR13CA0238.outlook.office365.com
 (2603:10b6:208:2bf::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.7 via Frontend Transport; Fri, 4
 Dec 2026 22:04:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL4PEPF000003F3.mail.protection.outlook.com (10.167.249.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 22:04:51 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 16:04:49 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Fri, 4 Dec 2026 22:04:21 +0000
Subject: [PATCH net v2 2/5] ionic: fix device info register reads racing
 the BAR unmap on PCI reset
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
Message-ID: <20261204-b4-pr60-v2-2-9e0b5408a68e@amd.com>
References: <20261204-b4-pr60-v2-0-9e0b5408a68e@amd.com>
In-Reply-To: <20261204-b4-pr60-v2-0-9e0b5408a68e@amd.com>
To: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Eric Joyner
	<eric.joyner@amd.com>, Abhijit Gangurde <abhijit.gangurde@amd.com>, "Allen
 Hubbe" <allen.hubbe@amd.com>, "Nikhil P. Rao" <nikhil.rao@amd.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F3:EE_|CH3PR12MB8512:EE_
X-MS-Office365-Filtering-Correlation-Id: 86ef7b4f-6aa2-44dd-07ad-08df52529e97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|376014|36860700016|23010399003|11063799006|6133799003|22082099003|18002099003|56012099006|261021130227099003|261022105027099003|10067099003|261026121527099003|261021123027099003|261102123227099003|261026140227099003|261022115727099003|261021121427099003|261026130827099003|261022113327099003|261021133027099003|261022075727099003|261026135527099003|261021135927099003|261028144727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	6vUeyeSSljiKM0D4hd77gPi8tr/V84tK6SW115fpt1wIbvDR6dr+8R682xj42FGnMA08Ri5AJOBiPM70l5Rx0Uuq+dqCNavAhSOCIIAQp6+icjGDpKVaprBpBwBGOFbjr70sxO7Hvt5pPoMW0/UGAzxl3D670pzg/gtWWrNrf6SPUbpp1KBzDN77ztChWhEY/LCUU4hukKj0Slx/8S8e6u9lWUSnP2Pz6o+iAXtVKegD2v/0KVOXj31N9ikg5wMRwhX5u43kp8e7VkMi/CwnNo5rw5BYsrZjPlXsZaSps/ocd2TGsueLmE/gbl2da8vulasBuHFBKEWFQCphJrPYjkTRapJOGI0DtOVuoBqPLphM3fP9rqemt1uft0pStmqTWojjOjN/iAFxuFRo2qGJcJu4IRMfe81TN80+kR1EA1WrelG9Ln1/ZqJRzk4xB/Jj4YkMjPjdUO03E4dmXYp0s7f899ROCkG4apuQ9nZsXWPpBGWlKi9yxtIQMX6zqYTr6VpcVWAwylh257byQCGUNWKY9kpEiDzW/FTXziltj0lK2ix4jAznLWKlEDKi66kdmA7Wbf7lcVs35R5QGEflNlz6toOWSIjQdNQ56jGJt+WhU37uOz6AldK8pdJKPYz5TN3si5jrpJoUPmxjxFHg0BR8oEK6bkv6kxFDAd8Ml6sxu7MbNfZAUGeHOKG3GlGhffph1kcqfg+qqx5Qb48cmw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(376014)(36860700016)(23010399003)(11063799006)(6133799003)(22082099003)(18002099003)(56012099006)(261021130227099003)(261022105027099003)(10067099003)(261026121527099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022115727099003)(261021121427099003)(261026130827099003)(261022113327099003)(261021133027099003)(261022075727099003)(261026135527099003)(261021135927099003)(261028144727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hkX8KuUl/PXWSSh4qNDi0xQYTJpK4KjbJQeWmsfkWtvkSB+7wupUlNThWkRYdcMA58ddLRMzsHtppKHdEFUvGv86SXHgEwRS6MqGtzvhMqRYxem4v6KfrD+RIijZ5tyNL9zUaddDUAfAmB5XRetOyVuOCwmruUvc9Sp9rOtp/P0LX8W/+AsrBO8lqOzaoX+ZTQQWw0C3eTYh5onIsOhgLzkK/KA6wN2Rx/GTKt4V1ulHVIvnU5/x599nzI2FbdF98APWsjq/XvkrC5z1Q7H+CmiLlNf2Tsb5iAevu+lTO+G+jsGNdJ10ttDslDVeeUz5vplqJmGTNv/J3W1xj7iLpZf7ctelGujB3wHb8qkY8hOWFWugN27bUHjPYhgK56kPmIFKyCMoyU2YqNnCwVMaVQF05+LTAhf6YEFh1qG0s5UlkzgZVSY29/irVgjVAbTp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 22:04:51.0971
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 86ef7b4f-6aa2-44dd-07ad-08df52529e97
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8512

ionic_clear_pci() clears idev.dev_info_regs and unmaps BAR0 while
lockless readers that only NULL-check it can still be running: the
firmware status and heartbeat checks and the ethtool register dump. A
PCI reset can unmap the BAR between their check and their read.

The readers run in atomic context (the watchdog timer, and
ionic_adminq_post() under adminq_lock), so protect the pointer with RCU
rather than a lock. The pointer is __iomem and sparse allows only one
address space, so the RCU accessors are open-coded.

Reproduced on an AMD Pensando NIC, on a kernel with KASAN and lockdep,
by holding ethtool -d between the dev_info_regs check and its read with
a test-only kprobe module while a PCI reset ran, flushing the local TLB
so the stale mapping faults: without this patch the read faults, with
it the reset waits for the reader.

Fixes: a79b559e99be ("ionic: add FLR recovery support")
Fixes: 219e183272b4 ("ionic: no fw read when PCI reset failed")
Reported-by: sashiko-bot@kernel.org # Running on a local machine
Reviewed-by: Brett Creeley <brett.creeley@amd.com>
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
---
 .../net/ethernet/pensando/ionic/ionic_bus_pci.c    |  3 ++-
 drivers/net/ethernet/pensando/ionic/ionic_dev.c    | 28 +++++++++++++---------
 drivers/net/ethernet/pensando/ionic/ionic_dev.h    |  1 +
 .../net/ethernet/pensando/ionic/ionic_ethtool.c    | 10 ++++++--
 4 files changed, 28 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
index 49941fc6bbc4..07bc61d6f964 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
@@ -218,12 +218,13 @@ static int ionic_sriov_configure(struct pci_dev *pdev, int num_vfs)
 static void ionic_clear_pci(struct ionic *ionic)
 {
 	if (ionic->num_bars) {
-		ionic->idev.dev_info_regs = NULL;
+		WRITE_ONCE(ionic->idev.dev_info_regs, NULL);
 		mutex_lock(&ionic->dev_cmd_lock);
 		ionic->idev.dev_cmd_regs = NULL;
 		mutex_unlock(&ionic->dev_cmd_lock);
 		ionic->idev.intr_status = NULL;
 		ionic->idev.intr_ctrl = NULL;
+		synchronize_rcu();
 
 		ionic_unmap_bars(ionic);
 		pci_release_regions(ionic->pdev);
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_dev.c b/drivers/net/ethernet/pensando/ionic/ionic_dev.c
index bd41bbcd37a0..5ec5af41141a 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_dev.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_dev.c
@@ -410,7 +410,9 @@ int ionic_dev_setup(struct ionic *ionic)
 	}
 
 	mutex_lock(&ionic->dev_cmd_lock);
-	idev->dev_info_regs = bar->vaddr + IONIC_BAR0_DEV_INFO_REGS_OFFSET;
+	/* Pairs with READ_ONCE() in the RCU readers of dev_info_regs */
+	smp_store_release(&idev->dev_info_regs,
+			  bar->vaddr + IONIC_BAR0_DEV_INFO_REGS_OFFSET);
 	idev->dev_cmd_regs = bar->vaddr + IONIC_BAR0_DEV_CMD_REGS_OFFSET;
 	mutex_unlock(&ionic->dev_cmd_lock);
 	idev->intr_status = bar->vaddr + IONIC_BAR0_INTR_STATUS_OFFSET;
@@ -477,21 +479,17 @@ void ionic_dev_teardown(struct ionic *ionic)
 /* Devcmd Interface */
 static bool __ionic_is_fw_running(struct ionic_dev *idev, u8 *status_ptr)
 {
+	union ionic_dev_info_regs __iomem *info_regs;
 	u8 fw_status;
 
-	if (!idev->dev_info_regs) {
-		if (status_ptr)
-			*status_ptr = 0xff;
-		return false;
-	}
+	rcu_read_lock();
+	info_regs = READ_ONCE(idev->dev_info_regs);
+	fw_status = info_regs ? ioread8(&info_regs->fw_status) : 0xff;
+	rcu_read_unlock();
 
-	fw_status = ioread8(&idev->dev_info_regs->fw_status);
 	if (status_ptr)
 		*status_ptr = fw_status;
 
-	/* firmware is useful only if the running bit is set and
-	 * fw_status != 0xff (bad PCI read)
-	 */
 	return (fw_status != 0xff) && (fw_status & IONIC_FW_STS_F_RUNNING);
 }
 
@@ -502,6 +500,7 @@ bool ionic_is_fw_running(struct ionic_dev *idev)
 
 int ionic_heartbeat_check(struct ionic *ionic)
 {
+	union ionic_dev_info_regs __iomem *info_regs;
 	unsigned long check_time, last_check_time;
 	struct ionic_dev *idev = &ionic->idev;
 	struct ionic_lif *lif = ionic->lif;
@@ -598,7 +597,14 @@ int ionic_heartbeat_check(struct ionic *ionic)
 	if (time_before(check_time, last_check_time + DEVCMD_TIMEOUT * 2 * HZ))
 		return 0;
 
-	fw_hb = ioread32(&idev->dev_info_regs->fw_heartbeat);
+	rcu_read_lock();
+	info_regs = READ_ONCE(idev->dev_info_regs);
+	if (!info_regs) {
+		rcu_read_unlock();
+		return -ENXIO;
+	}
+	fw_hb = ioread32(&info_regs->fw_heartbeat);
+	rcu_read_unlock();
 	fw_hb_ready = fw_hb != idev->last_fw_hb;
 
 	/* early FW version had no heartbeat, so fake it */
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_dev.h b/drivers/net/ethernet/pensando/ionic/ionic_dev.h
index 4b3e244e6bbb..6e2366663b48 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_dev.h
+++ b/drivers/net/ethernet/pensando/ionic/ionic_dev.h
@@ -154,6 +154,7 @@ struct ionic_devinfo {
 };
 
 struct ionic_dev {
+	/* RCU: cleared before BAR0 unmap */
 	union ionic_dev_info_regs __iomem *dev_info_regs;
 	union ionic_dev_cmd_regs __iomem *dev_cmd_regs;
 	struct ionic_hwstamp_regs __iomem *hwstamp_regs;
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
index d899e44c3902..1360a3dfb7c6 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
@@ -91,6 +91,7 @@ static int ionic_get_regs_len(struct net_device *netdev)
 static void ionic_get_regs(struct net_device *netdev, struct ethtool_regs *regs,
 			   void *p)
 {
+	union ionic_dev_info_regs __iomem *info_regs;
 	struct ionic_lif *lif = netdev_priv(netdev);
 	struct ionic_dev *idev;
 	unsigned int offset;
@@ -99,12 +100,17 @@ static void ionic_get_regs(struct net_device *netdev, struct ethtool_regs *regs,
 	regs->version = IONIC_DEV_CMD_REG_VERSION;
 
 	idev = &lif->ionic->idev;
-	if (!idev->dev_info_regs)
+	rcu_read_lock();
+	info_regs = READ_ONCE(idev->dev_info_regs);
+	if (!info_regs) {
+		rcu_read_unlock();
 		return;
+	}
 
 	offset = 0;
 	size = IONIC_DEV_INFO_REG_COUNT * sizeof(u32);
-	memcpy_fromio(p + offset, lif->ionic->idev.dev_info_regs->words, size);
+	memcpy_fromio(p + offset, info_regs->words, size);
+	rcu_read_unlock();
 
 	offset += size;
 	size = IONIC_DEV_CMD_REG_COUNT * sizeof(u32);

-- 
2.43.0

