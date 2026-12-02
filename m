Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796171940;
	b=qCNGVVn0xbkH7GH4jXr8lhCp7ex5lxSC1u9mfoUmJgCkExtE52G1oE5N7BA9/S5CMLRk
	 e8lqDJQ+lLeOWooSxwYWVvRcZOPIz51xoxiMR5cej+Ob92POj3W6WZK+DwJBli8IRUv/e
	 juJiJCbDVVUsV8yoNYpd32sZ2nA5SiCiBD+MptaTBP/FlMDMUp/llhophT/xkXOZ2FYUr
	 Phla04D6GO6UHxAdLQheJdh4LPHzlzcazk8AJLxppqzmAawbW8kO1E/c9yk2xR6O9p2Nf
	 xMzJ7Nz2JS8wF+Zh8flEDeB6PS3KgCRdg2mxdjHbYQwXNt1xKPNYiYtGme24oxUfVLg==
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
	bh=tG1UhMW/DRZugTEq0XVz3frAZbg3d51ZBJmgw4AOI1k=;
	b=USx0wmuQH/CRBrotq0+U41vFcCsSeyBhJhLzVu7DBMrMAsPMaIwvRYAP1jWX7+3tachK
	 zPFgDRwlaV4VtZRjdcE2GcpTnSGrk6BTzmFX6qKEWAoYhvhrvSB8PjUSP25QbuSExttaz
	 tyZRFu0NNNoy7AGkMc6JBT2azcioahGXPKTZrdUWgPxJWboJoVFjm5JntMgvY2qklk4R6
	 1U7n4OLPTA1KI3YoeSvM5UW2VYsCCsgZggz7v5KWtq6E0iJIV2Lp+a2pUcdgVFhy9z+tq
	 uG7QwAEkxt+vYCj0HqhaJm34imjfHy7IXq/Ilqf/dFRdg7voZiW4lXhYd+yx6LJnY0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=z7ZeXHEA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.6
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010006.outbound.protection.outlook.com [52.101.56.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736B3606A330;
	Wed,  2 Dec 2026 00:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736B3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=z7ZeXHEA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=di1qNTW+Ee8WKBQQQAf8yVgxlfibyriEQAgo9+/Ldy1wMu/fCRb4eAlDw9Zbe1W120xaSx6/nmx/p5OPAs6RigCUiTp1ZHJTbj6wqsYo67p72P/mN6dZMXa0tk7G3ZDb6ua+jFOXjIBEDLx5DGJQwUsXGPGPl6+Kf94xowq4HL5wduUrzmg1VH35iC8XUdKQo3fGyURt0Pb1d7YHk5AxIIwjtL9eMhFpQf3m2sFSN2sSPeN/fePqZiJwW3TUn9WPOSkQRe8dlB6QijTR1S1Nv0TFCTnxGwKD1ZUS9OeBFIg2bH9HcTzs5TuOSh3ML3HKaM2cARPd0wfNzA+Xn7HNNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tG1UhMW/DRZugTEq0XVz3frAZbg3d51ZBJmgw4AOI1k=;
 b=pBGqDd6uQkQIvQBpnKL5vjfseAqpYXSP6Ur7TFKpIlV1jbzTGxBCpP4sj7bNsZtl6WS2Ei8Ntg7zU86argf9FE+jPY1HGiXIsy3cUhayiGR3VWug0puRWiYgtmG1l6CgpGWjlSItGzDBY8dgtdFYJdvInlHiXgYjRtGY7Qzen7UuF2IFggxTFnz7/vrSkN2ff7Gi9M6/iAXEGrFNxmPnurnfTI5aLu3YnD5sjC/Rox7a+E9Mx3tvcBjZou3jqbm3z6zZUd/mTLkV+twFpzyygBS4sFrTnVGK52fV+zjIGj0gSDAh+aQZRDpvgCN8SaqbxH7FTVWA2SQCrtHb3F1/qA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tG1UhMW/DRZugTEq0XVz3frAZbg3d51ZBJmgw4AOI1k=;
 b=z7ZeXHEA5Q5aDmfnoe/WExHPz+dCnix06v4BeBPaBBV3u/8Qj/R1k2ikY7x/l/ph7crUBPUvT3/2e6S60A9OXtpY1dMOYks9pD+mUGC8Rw802GG2nEui6jANO2T441PcWjYonFVXQL/1BbbYbjY/SEiNQY1scLdHm0jTGP/tbD0=
Received: from PH0PR07CA0009.namprd07.prod.outlook.com (2603:10b6:510:5::14)
 by DS7PR12MB6070.namprd12.prod.outlook.com (2603:10b6:8:9e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 00:38:54 +0000
Received: from CY6PEPF0000004D.namprd03.prod.outlook.com
 (2603:10b6:510:5:cafe::1f) by PH0PR07CA0009.outlook.office365.com
 (2603:10b6:510:5::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 00:38:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY6PEPF0000004D.mail.protection.outlook.com (10.167.247.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 2 Dec 2026 00:38:53 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 18:38:51 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Wed, 2 Dec 2026 00:38:22 +0000
Subject: [PATCH net 1/4] ionic: fix devcmds racing the BAR unmap on PCI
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
Message-ID: <20261202-b4-pr60-v1-1-b1f6706e065b@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004D:EE_|DS7PR12MB6070:EE_
X-MS-Office365-Filtering-Correlation-Id: 81d6d99b-7dbf-40f7-9ddd-08df500ca466
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|3023799007|13003099007|261021123027099003|261026135527099003|10067099003|261028144727099003|56012099006|261026121527099003|261026130827099003|261026140227099003|261022113327099003|261022105027099003|261102123227099003|261021121427099003|261022075727099003|261021135927099003|261021130227099003|261021133027099003|261022115727099003;
X-Microsoft-Antispam-Message-Info:
	vmAJa3lnfxGnTQw02fXTavTUSk4NyNHjmfoKnOXnH/D5izwHb0O/ryg7Mg7D9qJ7mj2YWs0kpmkPi5F+U8vp471VrA1JS+Fffatlm90ajU9hd91qSUMjHCVm1JghDOj2Uk+GJbmyMixvGFTEH4VMfmF3VpKb3/Sq7HkB9AjnEVDcSQ4gHv5Phcgzr2s57vIkRJ9ZmHTpOwB51w0vE+cnw355IyV3PoYNSaGhKoavXYUPxU4D34gZgS6yNKDaYcQeHGGbjAt15xxX/CJPdztEEJuymlu3J+OTR2Yb1Va7AbvpmqG1LtdQyctZBDKxQAtqMLOq9sND4RtW9d0l9urq1/3bFL0AG3yJ4bYS1XtFas/hdwc3WMtEpWvmPPQSzkfxf7HDtnF6uWhw9fUaLTZ5pnQ/xbXQ8wPYABAp7i6O7JxFQiB2JRbf9ryWtBpMQd/lktgUSLKRWxxChqd9wWsEZQwV+tZjVZGrLN0eIgTwGrW/UY+H2rglHSWmTFFsPnVeX/+xQ1m/JjgMJ9tysxr95SIAPxOZ6iG8gJw/FZeJZLgt+jr/LRZk5tAxF5/TENrkcRs1sBbBoWxZ705RsdXE+k0ht9we6F85ROhhEUySls+V42MVbcuTMBI7kue6QSvumeqLed+B3ddMqBxbyl2OtOt4nItIbZCdnsXcZXDaQYM=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(13003099007)(261021123027099003)(261026135527099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261026130827099003)(261026140227099003)(261022113327099003)(261022105027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261021135927099003)(261021130227099003)(261021133027099003)(261022115727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4CMUd2keOfZ6v9B69I6c7x3p5RXa3F696xqARCEa0wyxtDyNrN5y7qLRdLIKcS9sVl1M0X+/uZHdy4ho3xWuFveEb6OXUhuHmyjtxm0v3u8Iwm/FDRu1EYWXIajkSW5N3b/FPhfXIWVmLlpnTv4exMDT8hS5cuPZf2rOlZGwsb/OKy3uZJjyrsf41Fpq2cQAYIUc/qrYM4Wd2eRAxOqL5GRglTt8WPh03YszI4EpqeLFJRiAsV2fU0/0jUjWnZ0TSJhcloDFvoHhdx1gsMI/qEfHJBr7HzsWhDvAdHPKDYAl331SRT/05tKk/hjS8E+4IHGPZHrootTIvo+h9iDLoiX39sFKY46t2Gtz8VBQJIGg9BEuXCu2jVwyyuj4RnCkV+u4MwNtQX5MPx7jXueyWlseRFBY5u5s/p3qIsAb007AgY6v45K0KBo8TBEwHH8c
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 00:38:53.7041
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 81d6d99b-7dbf-40f7-9ddd-08df500ca466
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF0000004D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6070

ionic_clear_pci() clears idev.dev_cmd_regs and unmaps BAR0 without
dev_cmd_lock, so a devcmd from ethtool or devlink that has just tested
the pointer can access the registers after the unmap.

Make dev_cmd_lock protect dev_cmd_regs. ionic_dev_setup() publishes
dev_info_regs inside the same lock, so a devcmd never finds the
firmware running without its command registers. The identify and port
setup devcmds are left unchanged: they run only from probe and
recovery, which do not race a reset.

Reproduced on an AMD Pensando NIC under KASAN by holding ethtool -d
between the dev_cmd_regs check and its read with a test-only kprobe
module while a PCI reset ran, flushing the local TLB so the stale
mapping faults: without this patch the read faults, with it the reset
waits for the reader.

Fixes: a79b559e99be ("ionic: add FLR recovery support")
Fixes: 7662fad348ac ("ionic: check cmd_regs before copying in or out")
Reported-by: Sashiko AI review <netdev-bot+sashiko@kernel.org>
Closes: https://lore.kernel.org/netdev/179539559673.3135.12079878343644861835@kernel.org/
Reviewed-by: Brett Creeley <brett.creeley@amd.com>
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
---
 drivers/net/ethernet/pensando/ionic/ionic_bus_pci.c | 2 ++
 drivers/net/ethernet/pensando/ionic/ionic_dev.c     | 4 ++++
 drivers/net/ethernet/pensando/ionic/ionic_ethtool.c | 5 ++++-
 drivers/net/ethernet/pensando/ionic/ionic_fw.c      | 6 ++++++
 4 files changed, 16 insertions(+), 1 deletion(-)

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

