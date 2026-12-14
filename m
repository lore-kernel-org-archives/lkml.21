Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797277818;
	b=fHz+p4hbNt7phGoptz18A1mk+ZC4kT5eZJyr+k4a58xfnV+Y8xdbyuQR/BytbJ3ME8/L
	 X5BTE6FizA1CSxywNpja1zZ7eGIRHp26pxFJjnniePaPpwOuQ+3aCQUzmmlGVE8l92Myr
	 Db37+LoPY4GtVJ0jIRdhCj2L7O8bjWisQ7eUtGNgOHbXABn3J3IVsIy9V6lCGahiHViNG
	 U2A8rhJJOPCmapSUViizGbwZLezTOtsAyrSulncpHNy/0gjABqBIBhMsgkZbTfFGZeipP
	 2db677Wrs/w1JoD5NAlviRfTHb7omVkuREb0C48+SCmZxM3AZ9rnp3qsA3RgeQJZ+WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277818;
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
	bh=NpF0IOH4ugW+jb4VFBcsAAEP5ZCdbEmrCER7YK+G248=;
	b=2OBelVnUfHk0NBkpagzdh/N/rvI1xElrGTMHn/FeMnJU+xW7ZbD+liHqaHC+yD7bH7kk
	 RqN8l6p5HIJmGPboKGHNpNwXEdHfpDzKIPo9aEs4wMW4Y527yBXXOiqg9lIoQdTLrCD3I
	 X449TTdBm9F4bbKGbNu/cW5LfobT3yMvdLwO5wC2iA/YpXv3WzbYVxg5WdSnZie+BcnWd
	 gBd6JJyy/Ca7HESaFIqaIYKPkilevw/96NFsFtBOP6VQT4qNgcTOUtqxVBLhG+Ua/iUTs
	 s5KnnTz93HVwR+e5+iuUw+j0YqNeROL14N3QzZXFSdPZxMivtx3BIWB19m/9aTuqpjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Jf/bnTuI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.0
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010000.outbound.protection.outlook.com [52.101.56.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4B1606A337;
	Mon, 14 Dec 2026 19:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A4B1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Jf/bnTuI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HOSWfxygaCR8eJ/ZK08WVAWFMIOgO83FxEhc9AjR9GWSktJw1GavlnihRx7kvKQomAAqkN9CawWUN7vZbEpUebfdcxKuVWmyjzl6RSri3u9FV2Jn2xxzM4zrdx3Pb0BY8n3XjNUG7+Qp2bN40hrslMQzmsgeDOVW1w494qYVRWAuI3p+a8DE9nlgwfDTgTcS/eySeBs9ApODfYu/TnCFDGsKi38FSgg50A1OkuvFeZYDDsJPOR5lJMA+SGS1V8vHdSD3mYjkSMfxr5y+QLEVorzTROF2FSVtSGYhUrDOgZMs8TrrdnBFq8U9imuHtJB8VicQUVGMMs4Y3sseK2dIFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NpF0IOH4ugW+jb4VFBcsAAEP5ZCdbEmrCER7YK+G248=;
 b=HGH6+b9uoEubnES4+Ell5klox3UG+cgeJE6jOOTMH+pvMf3YpBXO6P2Q3KuNK656BWHpnZ1vm7wAvaYccdk57WhQ3flolOtYDs4QVLa1khHBNTTOHtLShuvFBHmXDH/Psfcp0ea0XWBGyDC2kbh8BAvYSyiu5ZgmqoBWVJEAUV47TRk9qAgsylgMwKj1Wk3zLq4HshBHVPL4Lhmt2LkENj33s2lUtnTCHURaze0V3VITfEaw9ab5HoABDNMQNF20m/RRvgBirwWp3VArFS1Uc0s/73cDjswClppGsBCHw5+MJFM/imKKe+4dZyf6360b8VJqOAWAD6WKQvzisg87iQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=davemloft.net smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NpF0IOH4ugW+jb4VFBcsAAEP5ZCdbEmrCER7YK+G248=;
 b=Jf/bnTuIGHvFBUI91rUYDVlu5HRwOLsgZqfQczS5kjSS4mu1O3YKCyk3rfaXkJBzY+F37rdS6S2Z5v56xKVSAwjxxbpoCswxuQlyNp0cqjmKHKz2RSbH/s/dHA7RKlRyp4cRAMLLTdqLIEWsVrMR01iCDyutUm35TKwkNFGGuTM=
Received: from BN0PR08CA0025.namprd08.prod.outlook.com (2603:10b6:408:142::10)
 by SA0PR12MB7090.namprd12.prod.outlook.com (2603:10b6:806:2d5::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 19:50:10 +0000
Received: from MN1PEPF000793FF.namprd05.prod.outlook.com
 (2603:10b6:408:142:cafe::12) by BN0PR08CA0025.outlook.office365.com
 (2603:10b6:408:142::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 19:50:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MN1PEPF000793FF.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 19:50:10 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 13:50:07 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Mon, 14 Dec 2026 19:49:28 +0000
Subject: [PATCH net v3 1/4] ionic: fix devcmds racing the BAR unmap on PCI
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
Message-ID: <20261214-b4-pr60-v3-1-2dacf1c4d348@amd.com>
References: <20261214-b4-pr60-v3-0-2dacf1c4d348@amd.com>
In-Reply-To: <20261214-b4-pr60-v3-0-2dacf1c4d348@amd.com>
To: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Eric Joyner
	<eric.joyner@amd.com>, Abhijit Gangurde <abhijit.gangurde@amd.com>, "Allen
 Hubbe" <allen.hubbe@amd.com>, "Nikhil P. Rao" <nikhil.rao@amd.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FF:EE_|SA0PR12MB7090:EE_
X-MS-Office365-Filtering-Correlation-Id: 1256736d-826e-4f44-0737-08df5a1b767e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261022115727099003|261021130227099003|261021123027099003|261021133027099003|261021121427099003|261021135927099003|261022113327099003|261026130827099003|261026121527099003|261026135527099003|261026140227099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	cJCZO6fO0grRs0Jq0Avf2dXYKLE8MJWEVezPIVw6yy3CtjznJe4U2icnagrV/Xc3Jzz2eAC/1S02Fv49hXX05Kdatil7LQLwG6+oNrig1Tmpn0/1qHpyekmU7VOd9pBEHun+sXYBYdrOy6cp/1/ODAyQpRfVj+tLg/suxq+8OTd4is+4OjHaDplNv62FtMtPUfLE7dgmam23p8css42EIDeXYGec+Mvewvhk413A/jporUDImmDdDzm5+BaIKLLFPytUUipn8Hm7m98ednMRJJhGDtyYIsIzZRTFq1onkIqXaYdnnY/EttyEeREIMuBlS55f+/aubM9lwlsMznklb+BXZC4s5mQCd+qg/G6kL8+giD/klgx9St3hCqzoYJMpW+OJ0EWDWT+M5nquY7jYX6NGbmqK4YmF/Ha1+8oEC0GkZ7EmZ/WYie9oLr5pcl5EU6QXTvK77IVuWdxgWDWBLuVmH9C/5BbVEyq0EoNTNz31Y3+pG7gWowsLq7MBxTNHs8pH9XNA2E8VJyuabE8u1jxEokGX0DHAvPV7cPfh+PH/iIST57uxKYPPTydhrNA+r6+2wVPwo8UX/lWzqlQe0q0lOidddceOigrfdiOguAyXy+YvTdVfmTUQfldQfVnI/zcyrM3OKZ/ZzgUH+6vUzRr4hjUtwq0EV4nK9mmgnBU=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261022115727099003)(261021130227099003)(261021123027099003)(261021133027099003)(261021121427099003)(261021135927099003)(261022113327099003)(261026130827099003)(261026121527099003)(261026135527099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rSJohqLKknXc5IhKIIFAJ6WLTr+NSUBpHAVSSkTnWUZUzYI5muf5UEyQE+GYeoJb/6VbeuXdHXQgQf1KlPYlrXr+SP9Tirt018ATZKQtOgNOOkDtAr6h5CL4s5VwLbXDroQ50umv4XGds9tDfd4XUl0CLKXS9IiwAmR/tab1PXgHRNZRRwC4h4MePzCDMIFJOBswFXK6xPulyjijDeVGlg0g5f1rQmwNL5upUWxxYW4/pw44FYHsUCtiaOjkBh14NUNNAvCcUesJbK7HzG5cbxGfS7nxwGP4WSofsoMnbBxpEKbSn177f2wULxXSEKbdUF5vG+0jirwnYD3PquqJvUvU7RhweUQdSzseKFWzokneQ9Z9wlbtJre8Nbf2IXreMclodYrt3gbm+Xr0oweT/3ZRqNNJjDH1eFZRhsG+TYzO3OK8/ExYn/BHIeYJEQKD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:50:10.8032
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1256736d-826e-4f44-0737-08df5a1b767e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN1PEPF000793FF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB7090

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
index 85198e6a806e6..712718de028bd 100644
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
index ddc2f9770df45..49941fc6bbc41 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
@@ -219,7 +219,9 @@ static void ionic_clear_pci(struct ionic *ionic)
 {
 	if (ionic->num_bars) {
 		ionic->idev.dev_info_regs = NULL;
+		mutex_lock(&ionic->dev_cmd_lock);
 		ionic->idev.dev_cmd_regs = NULL;
+		mutex_unlock(&ionic->dev_cmd_lock);
 		ionic->idev.intr_status = NULL;
 		ionic->idev.intr_ctrl = NULL;
 
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_dev.c b/drivers/net/ethernet/pensando/ionic/ionic_dev.c
index 648d9d24be856..bd41bbcd37a02 100644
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
 
@@ -811,8 +813,10 @@ void ionic_vf_start(struct ionic *ionic)
 	if (!(ionic->ident.dev.capabilities & cpu_to_le64(IONIC_DEV_CAP_VF_CTRL)))
 		return;
 
+	mutex_lock(&ionic->dev_cmd_lock);
 	ionic_dev_cmd_go(&ionic->idev, &cmd);
 	ionic_dev_cmd_wait(ionic, DEVCMD_TIMEOUT);
+	mutex_unlock(&ionic->dev_cmd_lock);
 }
 
 /* LIF commands */
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
index 24fd34b4cfccc..d899e44c39027 100644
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
index 3c209c1a23373..f946c49bc5f6e 100644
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

