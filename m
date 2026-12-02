Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796171940;
	b=R8gvH36AuHFitAtaDhYuhQ5p+2yVMqzJZlT4KYj0T781oNN9lOBHDPFZtWDSySJFqjTZ
	 NV/oJTCvLE5O56gq5hEFNdZAcLYfxx11GuWgG5YeAGq0crm7fsAH8LY1D98fC9m3vjp9g
	 yi+S0qHCkTnYZnZdP4yEw8Gil1u2dUuViKD60u9VsNgATJemAguAYuRTKiqut+i4Sb6lH
	 rcCKNIRT8fytX3/oYpu6whiBH7ebHa5qKy3acINgg6Hl4CX+YQcBcD5cNqduV76IVPCGV
	 Gb4tBoodkNjoQPlx2S0PQNdgduMtev8Aes3vqS1JBCjQjyzfri09IDHTDhvBonOr3mQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171940;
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
	bh=n7dQho/s+DpHbf3pBS6DBEMOpVBDmvc6+qNMUNFu0uk=;
	b=R1OYBnvd0UQ7jJmT5oFK+Ht+t4tjX1LOdJQENj7mpAq0YY6C+Ei0J4HIinKQOF0PdDMn
	 NaJk45PvFVZBpafCcEYCWZ6O5zAZtHzVqRTfZChKLVrrJp70UPOzZk/yJM/3yrz64UQTx
	 7QeHPSYWH5Y+wZhPrRB3qvErEmjO9wRh/tMTZDC/WhvEBDQNbGn6QsHoDYPFgLj6Teuhz
	 LLoxKYsNPfStPiIiwKJcFKDjSV1zn6K0eA4XCzH6LtHjKlWgbfyOKit9SQjtOXs8ef81A
	 fd3d15GrqQTANkOLCIhtGPwSHQCp1wi9pVFX2yjQ6yym4nodQyDiWt1NJcvKQsrhT0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vvBlbuIt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.48
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013048.outbound.protection.outlook.com [40.107.201.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85AE606A33C;
	Wed,  2 Dec 2026 00:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C85AE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vvBlbuIt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s32FMlhaZOt30/0tzD9WHmKaTve6ZvCoOTxJM+VC2E7KyNPzyF5g0luf47UD14fpTUU4IyH7HWxxLtSkctNKvkGaC51hjVS95gbIrIFwXuBwUqqrxsghtipNZ6D/cVfLKi0+4N9RHuCvNI1H8VE7IKMlNRYoZ4x/N3PWjhdznAoBJbQCE1+HJohwoPPtv5sKg0ChFM9pmXCRYQrh6A39xpPPTtLzCddond19ZyiHsQjMpjTQOAapLuQNY2qbg0FtOOFkUVJtTm2dNgxsMSEDE487ULzCak9NdWS2p2mqAl69zEEuUq0K3HvMk7SDxBKRm06Wcx5bDYBcmTvHdA/r6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n7dQho/s+DpHbf3pBS6DBEMOpVBDmvc6+qNMUNFu0uk=;
 b=g0oWRMpBv3qp5emOct8HhIrnkL+xpNgpBurf+Ka9RM0OTatvKTBa6hZZc05fN2zQX+KkA8PkiHXra25qSqduLIvqlxRUMhDaX4cTZ7KRawBlXer3jGkB5QPaRc82mGWSG/aNclMROSH09sZ8R1Ttkv6s6vgt5rtIFhrK7Y3plpCRLsp0IfpdpZPQn7pJvUqoWaFmY0z2rp13gJuN6fcBwU5eJ24aO2JRXUhYUPn/MQ7afpMl7ANov2f7eVYmBfN2zxLvrVFjHg2zpCzGPKTXgQqDSjJPqw/52csss096QHn1LqheiL/4h9AFYOeMDa76qPzMEj0sfu3n8Po5RRFsNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n7dQho/s+DpHbf3pBS6DBEMOpVBDmvc6+qNMUNFu0uk=;
 b=vvBlbuItn8sD7HhyejZV1yqBhscnHMAcTtXNx/kZnwvIwvOiPgGhFqKadsUa+MksCfjJd37+rl8aUw5Zvfp6Pk26MbCZZWYRm4ziilKVWzQ8pj41fJbD5/j2HtFKpL60OwOfeV4Un8pV+RMDURO00CrQznbHcui2IAtwXuL8zBs=
Received: from PH0PR07CA0015.namprd07.prod.outlook.com (2603:10b6:510:5::20)
 by DS7PR12MB5744.namprd12.prod.outlook.com (2603:10b6:8:73::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 00:38:55 +0000
Received: from CY6PEPF0000004D.namprd03.prod.outlook.com
 (2603:10b6:510:5:cafe::6f) by PH0PR07CA0015.outlook.office365.com
 (2603:10b6:510:5::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 00:38:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY6PEPF0000004D.mail.protection.outlook.com (10.167.247.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 2 Dec 2026 00:38:55 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 18:38:53 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Wed, 2 Dec 2026 00:38:24 +0000
Subject: [PATCH net 3/4] ionic: fix PHC reads racing the BAR unmap on PCI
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
Message-ID: <20261202-b4-pr60-v1-3-b1f6706e065b@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004D:EE_|DS7PR12MB5744:EE_
X-MS-Office365-Filtering-Correlation-Id: 94fd7030-e597-4262-7919-08df500ca56b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|11063799006|18002099003|261009223027099003|22082099003|10067099003|56012099006|261021135927099003|261021123027099003|261026121527099003|261021121427099003|261028144727099003|261102123227099003|261026140227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	X/7VNNEka1hWOwB/LHGQWMvqOOvZyDNG0lIiwxhkvYIgepJf47xxr9aOW2T6acVCnW6UeWjXt5QZyL7wB5O4dTqEm+HzXqlZyAqo7iK/qUfmhuLKbbk7foR+eEP4us3SwCQiX89G1LKwegDuJW7CiYpMhqFuzwYm78DkqyA/e90DCD7TOZ/TErQ6IO9NeQ5+qC1dC7C+6litET2ZS+g+Lb0RYQC1v+0aVHqRX/Kh/rLGgA0BmScRXEwctPviqGc1fwuxAaZEEJ62Xica75XDOWutM9fGaSeZaMQZQT7UlpM3d2PpuJu5oPcFdgtOiaHGSpnjIeiVxSSKLVT7CGB0BnNAZA7quuUFkhjMjQmE8Xb3cx/LK83UvDTIv4DbvEH32szwZr7ydBQSWChJLlh9X+SHuQf2JHs+TrQdlZB1gqvCcZRp8uZS8t4YRBkTjzfSit8B3q/W/Zq+bbgYAVU6YRgvo6nevVLdclGEgIL7E0JxD6z98Yl9LdciSC+2tVPrNS23b9H2gs6Wuj1wR7sZ65TwSm4uWSTol/ztBNXVa10oiGz2W/zWB57pCXenOgyrUuAdv4WasyNdCaxiiSFQnTPKkm8nkxL09sQAzfA3b9Qk7SmUpQJ9seBS51qMRAn/bWbbEiRGLPPRBITFIM6dHxelM5gcSkDUjlt31cC9MZpERlngWAzTuT+5L+DB2oLLQBlfA+DI2Uf9xkEinvUZCg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261021135927099003)(261021123027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	SE+OSr070pn3zll75rrpsphwlWHtE/L+Gx4BhGr1vILOs0BoS35zE3hTJic5oGANovkTll5F9qWmpq5ILpF8Jjkj1g+xbBqVWVWTvNEkroAd3mLP8vw18/fKACuEIM/bLrazwKHaEic3OAMHsYQcqHroMe+0e7hRP0FyU2z8bTJrCqIgO/Im8C7iZbMRIfLqydDW743gwE4oTtkFBr+ZRo+81whG9z9ENQcdj8QJxBRjfwE/zn95dEzV3ismTBgDabtO5T4NoH1CuRwovM1louDJz5ZooR9z2bnl9Hzz2jVjsFrxA+mwpUr6nnnufN/q2oACdcZTqQZVu7S6SWAbU7P7SlqDZJFTWhUg/WQiqa8dy+ziossVamie97bFe9jxX8xqky/xUz8IJaFkDSImN6wYFeoU79KqigeIr1Nmh7S+bmHXwYHhvyzXY9JWU2ft
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 00:38:55.4229
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 94fd7030-e597-4262-7919-08df500ca56b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF0000004D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5744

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

Reproduced on an AMD Pensando NIC under KASAN by holding phc_ctl get
after the FW_RESET test in ionic_phc_gettimex64() with a test-only
kprobe module while a PCI reset ran, flushing the local TLB so the stale
mapping faults: without this patch the counter read faults, with it the
read finds hwstamp_regs cleared.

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

