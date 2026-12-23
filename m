Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024218;
	b=WN8SzgEttrV+NGM7sti//5vKLqQZCiD+hDcDawJv8MIIaDmLMcjGbuGoekoM5sI1dYVc
	 1Fn5Fjs4trv7dfYRWFppR5hSUcODrcZsmTkogZH19ya02UHK753Mt7p50eqtkPAoymlPk
	 QwMx/8NGgnH21SrbtuScy1QaPOEhIVZOljh7FpV9efM9vwAdSGbSdKTtoOlX8NH9F3YsE
	 JcVHxiqOGEdcb8Byni+OGB1jLzvaYTuyIv5ewiTRrbALaILuOdxGrLU9zvlyiexNQz/BU
	 1ysSrZt/Ci67s48ZDBpWuyDWRTLVNBcu2MmXrc2bD2FizSXyrD0qdgSliHVLiOZAHhw==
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
	bh=sjYrbz+dk/+N0WqvxLkbwahlsNBg2Bawh4GDJld1f1k=;
	b=Qt9IXS7ly3f7kgCvF/ghmYZsFiKrpxVELD/UgiPCFxVODcsnJ4wSKnfqV6D1nUTs4Xt2
	 sI3qW1xeEgVQOZOb7Z0Q/whEa3gTpOead0UXdyYdt286V/rCfrHaLfq3YN8iCDqI+CNMV
	 M0I0CTYgJeu3qsoOTW74VKDgnWd3b0RRQfXuLjBQ9F7VHoVlQo8iIb/273m+MSGZDs/17
	 STk8C3Rnrd0xF6A2B78as5XNjzc16xV/y4wJc+5EzrPvALZHNXL0Tf90Kq6cPGCK7lbw7
	 a8gipy/xly+0au2JX4piYiwcYDizohplMTAxnWizpKRw1O0iNOxobzOntgjgL3TgPvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1HDk4bPS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.19
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010019.outbound.protection.outlook.com [52.101.46.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9651606A31A;
	Wed, 23 Dec 2026 11:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9651606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1HDk4bPS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eFy3OBwJpYoA2v8Y9udPyh7LU4h0VIghTNplm5SwO4FxyAd2RO4G1NdkwKmDGX+p2F64/JweAQcINqu7DGvM2bWQqTxyJf0LS+0aWssMLFjP8S48D01w39a8VmWBlhh8114E7C3ovTiJrFmkrR3z/4HB3yPo5iEoaM4E8iSZ1bYvd+HqvzAyOZIXqtd2RgUD7x9OCh0SOyHtdGMPZW0MSDHlgLv+y4J0leI7kPgcNMFVHam5Rrzs4/paZPmYAe8URDRNAaUrKV5U7s2H9iTN0sW/uHKF81GfOFMOjhKAo4N4ZC8fHy6NQNNy4Sp6B8OvOSA9+YROhLMqfiYehVqsqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sjYrbz+dk/+N0WqvxLkbwahlsNBg2Bawh4GDJld1f1k=;
 b=C8+nyB5CqnEfYhybVx8cOL5K3LjstVoI/gp5DcEAAbH71IIqzj4lxhaBu0VxrtSb4/81ExiNWJIlw6Oeb69pMDvfi9UZ5+UbuQbnuIK4iOi+NpCDW2SrbwhhizsBJKXqDwmeMJBGeTw3t9aHwz0rc3CoIFujqqIx4jqHaTuus3bvHtBQRxPl2iUhzoNkgBZs7KIHv8Q/iyjo3GINsWFeZiXIYz6L/sXQmttkeskxuycOeeBlQUPKOh8THHEMFsaVCcf2iJPmnWpD+yLmBaNDZ3PlGF0rz6FM9fHzaAEQ6N6Fcn6JpGeGhhbwFzMPB/6ttT6qvfranorNQhZpZ/kpPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sjYrbz+dk/+N0WqvxLkbwahlsNBg2Bawh4GDJld1f1k=;
 b=1HDk4bPSJemn5MXVUmGibIn8sKO7R0CdODwPeMd4SKoZXicipGGpf43iDwpziHMkWEHcW2raGK14pexjjTSyxj2/yNhTJPlBDJOek1LnZysAEqOKdhYPyUNI2aNBhBv2WzFmLumqa9LvSj4rZNFe55nSy4tMRKBkJTWtExzU1aE=
Received: from CH01EPF000C6C30.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::b5a) by CY8PR12MB7611.namprd12.prod.outlook.com
 (2603:10b6:930:9b::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 11:10:13 +0000
Received: from DS8PEPF000000E0.namprd05.prod.outlook.com
 (2603:10b6:f:fc00::2db) by CH01EPF000C6C30.outlook.office365.com
 (2603:10b6:61f:fc00::b5a) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 11:10:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS8PEPF000000E0.mail.protection.outlook.com (10.167.23.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 11:10:13 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 05:10:12 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Wed, 23 Dec 2026 11:09:26 +0000
Subject: [PATCH net v4 2/4] ionic: fix device info register reads racing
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
Message-ID: <20261223-b4-pr60-v4-2-63aac19e6326@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E0:EE_|CY8PR12MB7611:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a687a87-05e3-4766-5fed-08df60e55148
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|82310400026|36860700016|376014|18002099003|22082099003|10067099003|261028144727099003|261021130227099003|261022105027099003|261026130827099003|261022115727099003|261026135527099003|261021135927099003|261021133027099003|261009223027099003|261022113327099003|261026121527099003|261021123027099003|261022075727099003|261026140227099003|261021121427099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	bZRKw5o1RNYNnXSAxG0gOlP1ZMIRpqHZdalvr1w47b8KVXhsNk+tmh0v4fq3jS14CoxQjA2rfRkZqsfOlyCqacBiUY08Zrai1Oa3PwOl3cnGVpBB4G7aVllbU7R/1kE2wtuYqqOx9McdgouylVF5VQtJ/vH5lhTxE/Xj/6Jzy1GAuI2tFvYSlrs4vTAlDPWMIXBUopKgr3YAGuJGqSNJTqTpPSF2YOM23Ivmznj+F1Z5ZqBH05/mLSosz2MlmLh8S8Sv/P9wi02r0FwX7PZGnpf/xPCs9rEuey2z/Gljxw61xK9Hg8sldNrlmI3INGpz2GyiN1tUQ9O0YupnlLz4V/P4b3kUVrt4OFhSbqFhMdZcjcbZwW47cNXg3Nz8SM4aRx7JZLT0tdA8wiR1VE/3A1g90eovgukiNfouce5n5DzNN0v87G99+nNqGfj2B5lLrFHHzQZhyhhb3UDBJqO/pUxihlZ8PSPqE30Vt989ZCYyoHh/IliXIjUBXFqw7k3VzqdIdxAbCdcz0WKN8J/fGM0syFYIiYCRCyVUdNqVZOc0cWyWQ4KVk0+iVZEZLPGkj+laHySXDrUj5VfDp6crnAh+K+2TM0xSPnjtUtWKzW0NwSOgctyRmwYKuTcCkIAu2itbaCnDtdE67PiswhG+JKGs/RHSahzMaJXBjcOKBhPeh3Z0K1Zr5XXtSV5metFcx+UubFdKeDDL0ztiudcsuA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(82310400026)(36860700016)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261021130227099003)(261022105027099003)(261026130827099003)(261022115727099003)(261026135527099003)(261021135927099003)(261021133027099003)(261009223027099003)(261022113327099003)(261026121527099003)(261021123027099003)(261022075727099003)(261026140227099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9YrDcL/jTHRAfwwociab3shbGGRGL8H7JIX2+WGVbPZ4w3UUDiYgsRrNVzikcb8naMtLh9ZFIwIqM9Pg0Y0ooQqHIYcOKhQZ/y101ESx+9yim/haRECsuj9cd9glgI6OV/6ebV6xS0us6jNyHdkFJ4IJODxkh1BBbo2DVZcP1ZcJR6W7VXmkJYIyZrnMVuNNHTvTfk54SBi9TfJs6diwmDyCdr/jhdifD5/C1jci2HOwwxTLPkFwrSEqsG7uq04AWdO70GBb3UUt28ii7Q663LnhilOoa0hlWEZ3oswE+ENGYROghtYP78YCIkHTOtRjumJWgn7AUZDY2Gc6D2FbN5fRqOEcZG5MHrScllZxMvQKRrqTwI6I3bdN9oXe/ofJtcGNe3H/Hhyr5hAAPuN7vJ4lzvhF6tmKHiFZFj78FcaIYOp7h6QAYTPblk7XW2GO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 11:10:13.6968
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a687a87-05e3-4766-5fed-08df60e55148
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7611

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
index 5a73db2da64d..4a313e902fa0 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
@@ -220,12 +220,13 @@ static int ionic_sriov_configure(struct pci_dev *pdev, int num_vfs)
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
index 90543c61c75e..2f0012bfcb30 100644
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
@@ -600,7 +599,14 @@ int ionic_heartbeat_check(struct ionic *ionic)
 			READ_ONCE(ionic->cmd_timeout) * 2 * HZ))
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
index fc0bdacf04cf..644b5752f457 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_dev.h
+++ b/drivers/net/ethernet/pensando/ionic/ionic_dev.h
@@ -162,6 +162,7 @@ struct ionic_devinfo {
 };
 
 struct ionic_dev {
+	/* RCU: cleared before BAR0 unmap */
 	union ionic_dev_info_regs __iomem *dev_info_regs;
 	union ionic_dev_cmd_regs __iomem *dev_cmd_regs;
 	struct ionic_hwstamp_regs __iomem *hwstamp_regs;
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
index 0cbe2f437a61..2e14343df52b 100644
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

