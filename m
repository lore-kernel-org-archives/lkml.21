Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797277820;
	b=1E/2aZPSje8OEeRH7NATmTOXlNBu/eA3KchWNVqAJJcTy/Ci0EpMlYkGnDQClvULs35P
	 C32IKnFEn71B2fVV3iAd9uDkZcKZfQfYGTVgKbrx9lQvR23DR9H80dZeBQZAx3m+QCboa
	 juaIJWo2Ga40J6lRw34rTpz4KiyVr2JHfKchkUj8sXWMIp9ljQ9lzot6qgPriWbNgwZ52
	 FDrBCoi4+UuYhHE/c9e4+xFz07wzb8L8i26MTRjrRoSF0Eic4g6hB0byNCzWh05XnZZ+a
	 SaHtJ7h61YVmLBms3G98glUZKSHose/bLpgCaefVo8LjlWbM8KKnmiAF9yGVGocOwTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277820;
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
	bh=aa2xv1xcOEbSxbM/FfL8ysHE1oN9+KCceVx/lr7NbqY=;
	b=4Movu73J0GBFr5cPrdhOfC/P2qsAHr6VhKdYCcnzkz3XB9J6Djw2CipPOITo74mBY7fA
	 Pg0mIRaHSiD3wQy6NmAmwQBS0YFGXA2+Wq+MPn4cPfu3MfQvdFQAsOhubex0BqzPGCYF1
	 3oNTWDZA/xQ/pesmgYJAANDinXW/GGVYf0KR2NMUFb8wf0tAGoUiAeWZT/+5hnIV3/6cQ
	 bm0pySw+NqomPxux9hX40aY4hsZ8pS9qXZbchJfzuRL9axx9KQkacCqiKofBwioST70wy
	 rr+LvTtvwORA92Qe4++aP9eqSCZFmXqA3Asi4OCZkykXh0MOv/bbGkJQa8jOuEOOK+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rgt67OWB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.25
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010025.outbound.protection.outlook.com [52.101.46.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E081A606A685;
	Mon, 14 Dec 2026 19:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E081A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rgt67OWB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ksMGqCcVwMrXvsMhxXA8QYbflyY2C4ItpHCUFNmhm34AMElewbBKu6UTenAEoMycFBdz5ua+n2VqJKvR1bv4Vt/Sd/0WwTbXNf3/4ZjpMKiYY7Nb+vwXe6wNgpVE+zCcvR2EZr3KgqnoOBYa/B8/ddIo5tDZEXRFDmZykZCQ/jIGgw/5n/76TDAV/KfdXe2vSTWmnPdSje4439pWuANKJzCLeqe2Fl692Y2ILQMjXsLjKrswHWDNNPoWDeKDnlebY1vixvtAafeVIUof31o1F2LElkCaHq00FEBC7UfvoOk9kaVjoISke0Nbk/OH4+aYtBB7XsHCB6f6S5Rr5DgPQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aa2xv1xcOEbSxbM/FfL8ysHE1oN9+KCceVx/lr7NbqY=;
 b=KB256bBqTqUL6+nv6qUnAyUWfEjmTtvKfSPqxIFBcyzh5Kmcf6jUQscw1mopqxdiIOtTU4gXdSBoCR+giRLrmgudhsXSkkKuYZlGQ8SAh7A5s8mnR61kvQf7wSVSUD0+B343PdkYe6JX3d9yA7m96+7nCjJuTHKmkXlAcgcvUPlRSJi9CgeWiRMPPkgnjnkvzNqefq6ozKrO70eBKMPtKKPVG5d0MB0ohcXFyapFz1hpS2hVsn8SIRr5ch1Q5sWofxLIO+Ay+Ebwc1xyVy20KMEQbVuwi4s763WXAfI3FSzr8lTtowUf1N1OtoRp54NKzHtNP1U3IUhPUYjN8uYhHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=davemloft.net smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aa2xv1xcOEbSxbM/FfL8ysHE1oN9+KCceVx/lr7NbqY=;
 b=rgt67OWBh0K+RmxRHycDXtbuSOqhnMOWv6Qj5VgTYGhtRIxJUE1D2lEULJLXdbHmMay2hFR5fCsVmpDl6R0F7uxOgjuaNv+ia25M1hh0qtWrd7HxdXuW+q8DgXWysy9t2jgS0gKNdXvvkxnN+i0Dw+IEfCYE2IWOr3HuDmOygW0=
Received: from BN0PR08CA0027.namprd08.prod.outlook.com (2603:10b6:408:142::25)
 by MW4PR12MB7383.namprd12.prod.outlook.com (2603:10b6:303:219::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 19:50:15 +0000
Received: from MN1PEPF000793FF.namprd05.prod.outlook.com
 (2603:10b6:408:142:cafe::11) by BN0PR08CA0027.outlook.office365.com
 (2603:10b6:408:142::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 19:50:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MN1PEPF000793FF.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 19:50:14 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 13:50:09 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Mon, 14 Dec 2026 19:49:30 +0000
Subject: [PATCH net v3 3/4] ionic: fix PHC reads racing the BAR unmap on
 PCI reset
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
Message-ID: <20261214-b4-pr60-v3-3-2dacf1c4d348@amd.com>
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
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FF:EE_|MW4PR12MB7383:EE_
X-MS-Office365-Filtering-Correlation-Id: 34b6df3f-1cf3-44cb-7c05-08df5a1b78f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	CnwMwBbQEdPkevqdtqIKXUrTBKpGsNOq97yEQbXuQSvBEoOYi+7pPj24FdytPdR+bew2p5p9iH6Ej3ciUdnxM7awcLdfOoEODy9HWnabjXPhPMcWaftHDf53av2OPHeEDRUcuGVNQycZP6lqYeQySVrt4nIMEnTtZpMr5d9F/FPgWDofheyAap0l7tcXecPrvReIWo3J7FGp47KEwBEtid7YbR5eZWirXw8TSETZLQKUI2DDmuAFgbvYMcs8EeOS5VTPrd5I7oiUXMQkKgXFYKZT7u8IS+Qj1CCMi5a9tXO+uVO55gmDsLGRvmkBnsX6ECnNaonK9++HkupXUulX1wgJbZAqcReK93myLRMjyCKXY1jOon/8llbTzYFzICYSGFzypChOweoTO0r6YdnJorg1ZTZpyZB5M0lPyYtzmE7Pv4fZtVoCa8xcpwZH6RXWm5lE6cbPyyr8t38N19jcKdeGA6WGsOyDZIPt2akJbsgkloJw2q0YAthUwM7wB0tXAmfNnQJjAAjX1WRpDhUOEXFnifpWG7TFewiC3FQa77qm0N3Bb1paqB6Lp9+n3CenTGICF2SRocu4Wu76+w+c7pYwh01XasvECLWtoF7o405YwGeHG1eDDOeXSoOMs2SUlN7FEioNymnVRyk0OwPywMGUhcluS6gEtmNugK025eRGWfTatWZQhTidb7565rK1qNGb91WWhuZXlNiFwdwaig==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	r6mF9jT/YdwQSPOn89AqJCp+APXEaYsqWhQV1kGxOyP6ZfBRbJjlXuvQ2r+q6s1VQCra1+MttFwtj4jPLIwXQCg9/4Jc13u1yFt6z+ZQEutmrtqyrRuIjh1r9FgaeirbkyDpduob2+m7eYF/zksYcFm0GRCt67RVxcLPKt82E0hg7WGKN+k0fqJlTd/zsIt052rGQySaYp3Ju22S6nHgeurbh2KNSZ2bwQ/VBcmxrdfafTHUVw42vU6lfWQfTCAFKAlS1aU3GC3HPTc35XxAKwoO8FfwcU+bn1mfxQRfdsW/IKJqcGwx7rFQbd3hOlwrH59ZU5fpp3pBJY4PtT3E4uHYCrHcHB9OM2sDjpQgqo+O+e9VaDVHwC7F5/B59qhcjy71RoUOvF/tqA8+DdIbLY/XvY61R3Iua4mAkIW6VYYGAyuc8vbxtfpmohTwQqIR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:50:14.9365
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34b6df3f-1cf3-44cb-7c05-08df5a1b78f4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN1PEPF000793FF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7383

ionic_dev_setup() points idev.hwstamp_regs into the BAR0 mapping, but a
PCI reset unmaps BAR0 with the pointer still set. The PHC stays
registered across the reset, and its operations test FW_RESET without a
lock before reading the counter, so one that passed the test just before
the reset reads the unmapped BAR.

Make phc->lock protect the pointer. The timecounter reads the counter
through a callback that cannot report a failure, so each operation has
to check the pointer before it starts the update, and the pointer must
not change until the update ends. ionic_dev_setup() no longer sets the
pointer, since it also runs during reset done, outside phc->lock.

Reproduced on an AMD Pensando NIC, on a kernel with KASAN and lockdep,
by holding phc_ctl get after the FW_RESET test in ionic_phc_gettimex64()
with a test-only kprobe module while a PCI reset ran, flushing the local
TLB so the stale mapping faults: without this patch the counter read
faults, with it the read finds hwstamp_regs cleared.

Fixes: a79b559e99be ("ionic: add FLR recovery support")
Reported-by: sashiko-bot@kernel.org # Running on a local machine
Reviewed-by: Brett Creeley <brett.creeley@amd.com>
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
---
 drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c | 16 ++++++++++++++++
 drivers/net/ethernet/pensando/ionic/ionic_dev.c     |  2 --
 drivers/net/ethernet/pensando/ionic/ionic_lif.h     |  2 +-
 drivers/net/ethernet/pensando/ionic/ionic_phc.c     | 20 +++++++++++++++++---
 4 files changed, 34 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
index 07bc61d6f964..1c283280ce83 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
@@ -444,6 +444,19 @@ static void ionic_remove(struct pci_dev *pdev)
 	ionic_devlink_free(ionic);
 }
 
+static void ionic_phc_set_regs(struct ionic_lif *lif,
+			       struct ionic_hwstamp_regs __iomem *regs)
+{
+	unsigned long irqflags;
+
+	if (!lif->phc)
+		return;
+
+	spin_lock_irqsave(&lif->phc->lock, irqflags);
+	lif->ionic->idev.hwstamp_regs = regs;
+	spin_unlock_irqrestore(&lif->phc->lock, irqflags);
+}
+
 static void ionic_reset_prepare(struct pci_dev *pdev)
 {
 	struct ionic *ionic = pci_get_drvdata(pdev);
@@ -452,6 +465,7 @@ static void ionic_reset_prepare(struct pci_dev *pdev)
 	dev_dbg(ionic->dev, "%s: device stopping\n", __func__);
 
 	set_bit(IONIC_LIF_F_FW_RESET, lif->state);
+	ionic_phc_set_regs(lif, NULL);
 
 	timer_delete_sync(&ionic->watchdog_timer);
 	cancel_work_sync(&lif->deferred.work);
@@ -480,6 +494,8 @@ static void ionic_reset_done(struct pci_dev *pdev)
 	if (err)
 		goto err_out;
 
+	ionic_phc_set_regs(lif, &ionic->idev.dev_info_regs->hwstamp);
+
 	ionic_debugfs_add_sizes(ionic);
 	ionic_debugfs_add_lif(ionic->lif);
 
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_dev.c b/drivers/net/ethernet/pensando/ionic/ionic_dev.c
index 5ec5af41141a..ce6944f24734 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_dev.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_dev.c
@@ -418,8 +418,6 @@ int ionic_dev_setup(struct ionic *ionic)
 	idev->intr_status = bar->vaddr + IONIC_BAR0_INTR_STATUS_OFFSET;
 	idev->intr_ctrl = bar->vaddr + IONIC_BAR0_INTR_CTRL_OFFSET;
 
-	idev->hwstamp_regs = &idev->dev_info_regs->hwstamp;
-
 	sig = ioread32(&idev->dev_info_regs->signature);
 	if (sig != IONIC_DEV_INFO_SIGNATURE) {
 		dev_err(dev, "Incompatible firmware signature %x", sig);
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_lif.h b/drivers/net/ethernet/pensando/ionic/ionic_lif.h
index e790f6b9441e..5def4ae13863 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_lif.h
+++ b/drivers/net/ethernet/pensando/ionic/ionic_lif.h
@@ -248,7 +248,7 @@ struct ionic_lif {
 };
 
 struct ionic_phc {
-	spinlock_t lock; /* lock for state_page, cc and tc */
+	spinlock_t lock; /* lock for state_page, cc, tc and idev.hwstamp_regs */
 	struct cyclecounter cc;
 	struct timecounter tc;
 
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_phc.c b/drivers/net/ethernet/pensando/ionic/ionic_phc.c
index 388150cbf7e4..2631bc3e9580 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_phc.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_phc.c
@@ -377,6 +377,10 @@ static int ionic_phc_adjfine(struct ptp_clock_info *info, long scaled_ppm)
 	adj += phc->init_cc_mult;
 
 	spin_lock_irqsave(&phc->lock, irqflags);
+	if (!phc->lif->ionic->idev.hwstamp_regs) {
+		spin_unlock_irqrestore(&phc->lock, irqflags);
+		return -EBUSY;
+	}
 
 	/* update the point-in-time basis to now, before adjusting the rate */
 	timecounter_read(&phc->tc);
@@ -437,6 +441,10 @@ static int ionic_phc_settime64(struct ptp_clock_info *info,
 	ns = timespec64_to_ns(ts);
 
 	spin_lock_irqsave(&phc->lock, irqflags);
+	if (!phc->lif->ionic->idev.hwstamp_regs) {
+		spin_unlock_irqrestore(&phc->lock, irqflags);
+		return -EBUSY;
+	}
 
 	timecounter_init(&phc->tc, &phc->cc, ns);
 
@@ -466,6 +474,10 @@ static int ionic_phc_gettimex64(struct ptp_clock_info *info,
 		return -EBUSY;
 
 	spin_lock_irqsave(&phc->lock, irqflags);
+	if (!ionic->idev.hwstamp_regs) {
+		spin_unlock_irqrestore(&phc->lock, irqflags);
+		return -EBUSY;
+	}
 
 	tick = ionic_hwstamp_read(ionic, sts);
 
@@ -495,6 +507,10 @@ static long ionic_phc_aux_work(struct ptp_clock_info *info)
 		return phc->aux_work_delay;
 
 	spin_lock_irqsave(&phc->lock, irqflags);
+	if (!phc->lif->ionic->idev.hwstamp_regs) {
+		spin_unlock_irqrestore(&phc->lock, irqflags);
+		return phc->aux_work_delay;
+	}
 
 	/* update point-in-time basis to now */
 	timecounter_read(&phc->tc);
@@ -576,9 +592,6 @@ void ionic_lif_alloc_phc(struct ionic_lif *lif)
 	u64 features;
 	u32 shift;
 
-	if (!ionic->idev.hwstamp_regs)
-		return;
-
 	features = le64_to_cpu(ionic->ident.lif.eth.config.features);
 	if (!(features & (IONIC_ETH_HW_TIMESTAMP | IONIC_ETH_HW_RDMA_TIMESTAMP)))
 		return;
@@ -672,6 +685,7 @@ void ionic_lif_alloc_phc(struct ionic_lif *lif)
 	/* frequency adjustments are relative to the initial multiplier */
 	phc->init_cc_mult = phc->cc.mult;
 
+	ionic->idev.hwstamp_regs = &ionic->idev.dev_info_regs->hwstamp;
 	timecounter_init(&phc->tc, &phc->cc, ktime_get_real_ns());
 
 	/* Update cycle_last at 1/4 the wrap period, or IONIC_PHC_UPDATE_NS */

-- 
2.43.0

