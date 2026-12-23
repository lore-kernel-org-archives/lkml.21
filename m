Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024219;
	b=eSTT3UR09LiJfu0Vs1b7egUs2MgYsegL+SB5Gs+20tsyTfmhql9xgoMFyerwGcsw3uDi
	 Sn3Jy8wC6uz2LaVN1M0qrgxa1RbfhSLBBD47K9XHZxeqoLirS87YStpoPjFEJrJ6bKM1J
	 P0Ii80cz+EYbdqVmAKbSOI3TM2pdWH4hTbYkTpI6EyflOvL8y/bC87OO9kTcz5zP90cNT
	 9JBDCMunPEr8w232yE9CAXjl1twrbAge9Yxl2mYI10aQPYuuM6MpqN3lt8uHk7GjzJGKb
	 c5cYgZ2g+L0V2AREp2Hn8M02hcvtZ+kSP7QJk54SUKbQhZYZ1C3m6wbGgKHkmo593zQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024219;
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
	bh=TbesBG4lewk1MWqfu1gCulGTLEbnrW9W1OdRQcAe3to=;
	b=1cNmXVReFe/T0s6TgLB9lb/Nq41tikP5XwmSL4Vl2tY5nJGG5WkYWEfGQQSOmD/kYW9k
	 lDPek8bFjLnw0RU1ekn3CeMH6Zetbzy9fxegLjswv3GNkQtjk1+TZOdIQ42yRWjwo8qNI
	 0Prl4Zsl8YMBAqPIvbXtpAly+ySfTojocLluoeGb6CUizOOncidpijcTbbRRF4xLgAA3c
	 QitUcOxgNes74fmGqYQ2s1IZNgDpsx+RpzXGjP39jNJXUsIiiCixY2tv8u7EMRtqX+2Jd
	 aGPLhHuWuAdicTauxECn3WH/qRrK31AJ0xnLl15s/ginK0Da0tmA29epFOjixm5VZVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Qd/AwCnC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.28
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010028.outbound.protection.outlook.com [52.101.85.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86358606A68E;
	Wed, 23 Dec 2026 11:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86358606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Qd/AwCnC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R4P/QwCheclUUOywFm2O5mZYUmKi0Bv2fz1M2QfOhczarr6yNikiF+Y4YbNmD1okBf94qOo1DUzlIWWb6GixD//gz/bgc3FcRPaSZDWXh9sR43k+Yc4knkI7HWCA4qOdRWKAFfhn3x5MoVQvgchsgMIedgjaI8VO/z5wYf/zOduROVvuJp4DZ2qhmDZIKp7k1TJNirYNifGwFYfyht6pnw9fCd5e/nYdAggIKa5VXvLsvjIgRlG1ByHbKx/0frSE8v8cvdmFZpwrVwgWtL6hOsC+00IfZx3MfHqrP+53vZW7fZUJ0X2dnBzMGj3fKPPZO27M2pL2LFbwKsf8EcdtiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TbesBG4lewk1MWqfu1gCulGTLEbnrW9W1OdRQcAe3to=;
 b=id7xX6IX61p2y2chwxEdy8EJN9HWF4Efn5ckCcHMPZOiBq5OB+rLSB4j9yze8HlsEFwSPsSxIhbN8nM3GxtLJO049MTAzrAXxvcI7JFBXGhQZSLV/zxuCfPu5BoB3Hk91LcqnNjrhmOOkGJXPjiJe9+eCe4eMZWvUIPnee5wv67GN0hMxUjbKljtesToTj32mbftk5jQj9fWGcZs+3Yv1WGxcZOVOlPa6MehrV4sutBP9hmEjsyFcGFjR3PdHh9G5691KeK6n6csv6Oqk7l3wjr7Zfk4smXvzlNgQ/38u35srWmI4HJIyv33VlnBHAqmVNVD2d1AYdtsCp/P3BF4nQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TbesBG4lewk1MWqfu1gCulGTLEbnrW9W1OdRQcAe3to=;
 b=Qd/AwCnC5V+PVTQn7ki7cXy6jydoHujMRiauFu+GPxdAxlq2VwVbe+9H8gPdeVhIEFrLsYbN1vQNtC8WcwQIA8arxt5H4jQg7v1iLxUJzGkPhDNlZ904+Je80IdevYJmMKN6Du6LFgZSdQr04mdVBJSS7rMomGOUPE/fXytDXAo=
Received: from CH01EPF000C6C24.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::b55) by BL1PR12MB5706.namprd12.prod.outlook.com
 (2603:10b6:208:385::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 11:10:14 +0000
Received: from DS8PEPF000000E0.namprd05.prod.outlook.com
 (2603:10b6:f:fc00::2db) by CH01EPF000C6C24.outlook.office365.com
 (2603:10b6:61f:fc00::b55) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 11:10:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS8PEPF000000E0.mail.protection.outlook.com (10.167.23.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 11:10:14 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 05:10:13 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Wed, 23 Dec 2026 11:09:27 +0000
Subject: [PATCH net v4 3/4] ionic: fix PHC reads racing the BAR unmap on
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
Message-ID: <20261223-b4-pr60-v4-3-63aac19e6326@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E0:EE_|BL1PR12MB5706:EE_
X-MS-Office365-Filtering-Correlation-Id: 11023f7e-1e21-489a-7baf-08df60e551d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|1800799024|23010399003|82310400026|11063799006|56012099006|18002099003|22082099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261021123027099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	OrLirIedGkSU6ujloniFUseJ9g64UJSMHsxw6RrJG59LIu610dqU2BgI+2mc0vn7T1CWfB+JI9iXJf8bks1QiybkPlYv4jaG+Icfnuxpmxb9MfoZwS4g7wNJmBFk0zk/mN6NxTa35ViPE5+NcsWfW1jlvNSQgPqf5jG0cPoFUGwtAjqA0CyPIKsU7lPJnzQrnCDwvnu38arlLzpUsAYvyK/b0TQpM2xzKQn1KrFFn/iL5MEM26V6OMUmmr9LaeqAVsOamV6BwbCLduHkNuowBlg8Pq1fnYb+xF3AShYOOvmLSMGHBo1oJ2uXBKKNfgS3VRsyh7KhNgTVxGi5YIFZBP4arT8mH7tD9XDfmlWc0b/x+hZmLfzH6YhnLEzfGMZ7CWiCbkEAobDlg4cU8KHRCaaGILhzAvPi5AKO6negjzcaFgaAUIz5kABg13szuRRUSpq/TfFJsO5DbfGB+WAfBLqPFcsXp218X4KH7ldURLf89ztdDka3sD+zmVw6KSqVUxVKkf+LXvFobtq1fMhEyM0oS9HbRW6iiAFQVaYmfFIh1nnlE7q7/p+VMQWFBaB6bmS7w63/+ZLttDbw9gaOte8+9hPNDhmk3Cd4X584iTDnulV7/DPZpeBOXbor3LyocbYh/YM7i1j2eQDed78e7qXcPxDAYGybwRPr5vBJOPs4j2UaVae3I14B0NMzOT+x58PkiJFQAMJ4baIyxaqCLQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(1800799024)(23010399003)(82310400026)(11063799006)(56012099006)(18002099003)(22082099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	O1ugoPLgbFa6qO6WdETzCyLTLGHIk/0vaoYorf52CXCYie7WGeFCus5vKi1osHtkqfStW7duQk1cjY+7iGOFT5vqak0MA9nDTwSeRVbJEMsPXuW8SfV6fhyVKM2mDKU+QXVh8qPKwBcU29vD2hkta70eA3bji2NNmfW6k0K8Vb0ekQOey/X7WZubQ3sRgYwKkmLj/ECyOAlKxC0NXRPc+dBX42EIjC1+S0uQlt4Rwr0kz8Y016PaPamNTDwk4ZCd+IuR9CaCdW+XjsOLyXXemUhiZg1cHCIhC88vJam2TAW7yxyd4qkgsQOB8G5FBbFo3qLCFD9fhvMUXp2ZGdXSnANv1gZOgnKEfqdFO5z7hLogLIAN6wI2i1cEEBMiesQOZMBShGJQbuluTMkR59FeyzgT7iCEF9QUiROESEfkOvQ1yNe4xRkm2DODdP8u+WWf
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 11:10:14.5875
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 11023f7e-1e21-489a-7baf-08df60e551d0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5706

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
index 4a313e902fa0..cdf9cdf9bd42 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c
@@ -457,6 +457,19 @@ static void ionic_remove(struct pci_dev *pdev)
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
@@ -465,6 +478,7 @@ static void ionic_reset_prepare(struct pci_dev *pdev)
 	dev_dbg(ionic->dev, "%s: device stopping\n", __func__);
 
 	set_bit(IONIC_LIF_F_FW_RESET, lif->state);
+	ionic_phc_set_regs(lif, NULL);
 
 	timer_delete_sync(&ionic->watchdog_timer);
 	cancel_work_sync(&lif->deferred.work);
@@ -493,6 +507,8 @@ static void ionic_reset_done(struct pci_dev *pdev)
 	if (err)
 		goto err_out;
 
+	ionic_phc_set_regs(lif, &ionic->idev.dev_info_regs->hwstamp);
+
 	ionic_debugfs_add_sizes(ionic);
 	ionic_debugfs_add_lif(ionic->lif);
 
diff --git a/drivers/net/ethernet/pensando/ionic/ionic_dev.c b/drivers/net/ethernet/pensando/ionic/ionic_dev.c
index 2f0012bfcb30..577934c194c0 100644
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
index 95bcfcded562..2c42ae4e46f6 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_lif.h
+++ b/drivers/net/ethernet/pensando/ionic/ionic_lif.h
@@ -254,7 +254,7 @@ struct ionic_lif {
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

