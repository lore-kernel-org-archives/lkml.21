Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796171939;
	b=aMixcEVzciTg0uwTNKAFFRJ+75KLclZNSP9uNnTyweYys4VmlyFJ9wqZ9LbwtdPRCBrw
	 nW8mtIG+7FzCNB6AlW1WUDMQgGbRnLIEj0aRy2rjSGs5iVNU61pn4f3q5bSvNLb2+U7d2
	 8z2W25dMqkoU2pTO/ScTKtL8wX/11xKqRu47UzvS4fm8ZB3vxpBpvNyn+f+BjMmSsMe+/
	 c0cWuSsZT0E4OHnzpskL0CTuzpknFXZKPWf+MPhfFOt/GAVLnUBlND49wWWvQriVGgMAf
	 XQWpJ8VusaHng2U5uC4HG99ECaSrfAZxwkwfixbdjRinwtAI5HwB68tLWTKGDJvI2hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171939;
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
	bh=ZSjw/rIOQ6InMii4xE9hQtfGjXtb6pX+CFNSBRv4950=;
	b=VDB51rD7+D9F5I6VpvYCzm3zjvj1XdGrfNaV6dItxxboBij2WZVCdPYMMVPESV6dpSec
	 w9KUauTcJlOLPi9xxkRzS7RwCIJZw5IIUY+XdSdzuXn2qCaW8e1KF76wUI8eYUQmsW3t/
	 Ih2WTO6yzMhbpd6SldBmtvpsnq5DZzbWgOCsIUfkO/aayKazezbq1kj0dLSJ0fCNIuc8l
	 ApC+7UVYkLr6NwfTU2uvX3vLk0YuYEhJAUwYfFpluoT6Ci98ux8rNYx13T79NN6oVqPZA
	 5Vkxt7AbBjoMCE/ZhnI0h7KBrutjbsDLqxROEQF4lTj/WklEzVNv5mEv/SmS9Z6pSrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="m7/CKiph";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.57
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012057.outbound.protection.outlook.com [52.101.43.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC46606A320;
	Wed,  2 Dec 2026 00:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC46606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=m7/CKiph
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qPfKrsNoErNFnkVM+7ucVFiXX4bppRDdM18lK1tTXkbSaQmaZY2AwloVaSWGKQg/8039W4HS2TYAqla0nxaEj/QpL4W04fmvYB1VUuI3Ehw4JnN9k3tLTx41Q3idZC8lKP18tueUyaBTrrKN4WF6ioqr54PVsH6H4mZZd1RX61E4iiUf8Kz6gUuSG1Vtc/uX3m/3DWk6SSp88a3piGwJXcJRC26B4oQ+vSNNnhaDLJlVW1fHutR1VoakZqvxBnk2k3Uakh4LY8Q2a1jb+DOSNkbK4yQydDLcOADwRV4IgpAd1paz7DttC+JAyqB0IQyUHNJDL/oFC5pqRuejH+RbeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZSjw/rIOQ6InMii4xE9hQtfGjXtb6pX+CFNSBRv4950=;
 b=UzQ9fcc8FLJUlxjw8ZCUww2B4zMKr7wClagf6e0SP7TVZnOwlkwXmpiNWXbcapWaUBcbcRXDNEMmKcHzZxd51dtJ0cE8vlSfdci/pulWi/B6Sczr0XV85CChOiWZAYFsRiAvRJoSeSmAxJBNiUAKdBAnQg47Ud/xOvLoDa1i+nu89CX6TI02Pnndax3mOUVowB6L6PwiCtLuxZ+45/YG5vefIO4gserZ7SCH1Mos9EVlQ3IrEGrHHEKp6B7l81AUSuCStIe/DdOG5+9jrd5SlQs3GV5I73LBoSaq98ibhrvH7w01sYzQGG4sok/TK+hi1KD7g3/frrY/ul0oDAAIHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZSjw/rIOQ6InMii4xE9hQtfGjXtb6pX+CFNSBRv4950=;
 b=m7/CKiphBwPhNjoJT3mcj0AvdrL6Wq5yVsRq+cr3fzxPgjG+G//MbYyt2CrhTWNroNYELg6cYm91qAThtxEDqXngKs08+zZ9ZvdW+yNeKzCAwggx4kAcElhW70HE2Dt4ezZ60ia194E8g9e/ZuA7WogyxJW7GxOsm23O7wRCIWo=
Received: from PH0PR07CA0011.namprd07.prod.outlook.com (2603:10b6:510:5::16)
 by SJ1PR12MB6313.namprd12.prod.outlook.com (2603:10b6:a03:458::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 00:38:55 +0000
Received: from CY6PEPF0000004D.namprd03.prod.outlook.com
 (2603:10b6:510:5:cafe::9) by PH0PR07CA0011.outlook.office365.com
 (2603:10b6:510:5::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 00:38:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY6PEPF0000004D.mail.protection.outlook.com (10.167.247.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 2 Dec 2026 00:38:54 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 18:38:52 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Wed, 2 Dec 2026 00:38:23 +0000
Subject: [PATCH net 2/4] ionic: fix device info register reads racing the
 BAR unmap on PCI reset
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
Message-ID: <20261202-b4-pr60-v1-2-b1f6706e065b@amd.com>
References: <20261202-b4-pr60-v1-0-b1f6706e065b@amd.com>
In-Reply-To: <20261202-b4-pr60-v1-0-b1f6706e065b@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004D:EE_|SJ1PR12MB6313:EE_
X-MS-Office365-Filtering-Correlation-Id: 99995336-73cd-4877-d917-08df500ca4df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026130827099003|261026135527099003|261026140227099003|261026121527099003|261028144727099003|261022115727099003|261022105027099003|261022113327099003|261022075727099003|261021130227099003|261021121427099003|261021123027099003|261021135927099003|261021133027099003;
X-Microsoft-Antispam-Message-Info:
	/ybfW29fhcGNd0KDMU6E/11SPz4xclCVMWHhdxAsPkiOxSS4+ysNn64nim3DWffq64tWIM84SKKpGe7KSYEDAdU/N7N2ahBdDsWHIrh/Aubc1zRAGDr6KVoWX+L6ZYpc8scshCphW0mvTXBnzhsgtcqu5rjp5cK7GnNn0EQqzVYgz3vcnY/9vJ/vva+/yRfP5ZR740jjEj6gbfFBDd8jwH2UFejpiBIx+lAsqn/K4lXfZdJjLw+15tV2ylxEgoWRWYxJ9GBC5F8wnQJbcHbUd4X3RSUq9eyeycZ9qeXP+tCVhbs4kcx+cfKDRwIxmbnwWl/HsEa+u+UHkE+icm5YfsrLg6Kki1GwUqssDQ1XijjvQAwEI2aIVCog7ozS1/E5dQ4m01aCwKazkSBMG4l0nl56zkCjovLgfxEtFT167MLMjciUBMd+2VdcZNun1MUQKalMiNECTBaizqh1XwYYWJHDdiKAqqgQRNOrYuuOh7xZyOxRfqRIaO8bVYdgFHOAxLQ/7cNZInF7B0Lt2n+oaUit2061HyxqLFFkikocFOvEBasotxoPfeRqyFuKSBaqZLRvNKIQ+2sCtU/OSJR5doZfImDQgXJTa7cthsZhR1lyDuiB4/nolkBKYmkjCoTrBqbWKrpFjWmlto7Kvivu3ko/EAmyp8t+J9yGcVHH+6oK97YYmh97gK9MOqrcaXxmo0eMU7R75Vc1Rl4I3ZiEEw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026130827099003)(261026135527099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022115727099003)(261022105027099003)(261022113327099003)(261022075727099003)(261021130227099003)(261021121427099003)(261021123027099003)(261021135927099003)(261021133027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ys1HkbMR+8FkE7Qgd/6A10EcMRO28YjhjxnCdsQZxK2k/muFQNUzq6MgAeU1rIG2bk+Y7ko0ncSlnrrcZXkP9WVWqC+RtNauT27ops269TaWyVbgGfbNHwQ/sfF54TxImTlc9dExTiiEsnMBPFPLvrkF8bF87AKkn+IdQy4zLNLL5of1/eun8AWbx3Ipdd0cGwJok/BKYwayTuYbYHBFk4BWo5d3+Jg4EytIceC9h4TH69rYUsFCR/Qxh8qGzRyFLhzMFA2Xv/8qY5Ufa4P7dJXYcmp94XcjhV9+3z4Tgv5UxQWbGJkUt5TVmA4eParQLZZrpaEKqlDvzUoDx0SAAYqrsoVHnPzl1Ebv9RvqCSft8KkxIRG5nO5EHL4skP/YZJ6zXypX4/0qKxxYLCi4+EhsezJAQg+ozyM6BzygGHkZPqu1tWLM66k7Ie7wbr4/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 00:38:54.4973
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 99995336-73cd-4877-d917-08df500ca4df
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF0000004D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6313

ionic_clear_pci() clears idev.dev_info_regs and unmaps BAR0 while
lockless readers that only NULL-check it can still be running: the
firmware status and heartbeat checks and the ethtool register dump. A
PCI reset can unmap the BAR between their check and their read.

The readers run in atomic context (the watchdog timer, and
ionic_adminq_post() under adminq_lock), so protect the pointer with RCU
rather than a lock. The pointer is __iomem and sparse allows only one
address space, so the RCU accessors are open-coded.

Reproduced on an AMD Pensando NIC under KASAN by holding ethtool -d
between the dev_info_regs check and its read with a test-only kprobe
module while a PCI reset ran, flushing the local TLB so the stale
mapping faults: without this patch the read faults, with it the reset
waits for the reader.

Fixes: a79b559e99be ("ionic: add FLR recovery support")
Fixes: 219e183272b4 ("ionic: no fw read when PCI reset failed")
Reported-by: sashiko-bot@kernel.org # Running on a local machine
Reviewed-by: Brett Creeley <brett.creeley@amd.com>
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
---
 .../net/ethernet/pensando/ionic/ionic_bus_pci.c    |  3 ++-
 drivers/net/ethernet/pensando/ionic/ionic_dev.c    | 28 +++++++++++++---------
 .../net/ethernet/pensando/ionic/ionic_ethtool.c    | 10 ++++++--
 3 files changed, 27 insertions(+), 14 deletions(-)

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

