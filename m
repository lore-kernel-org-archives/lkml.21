Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796421896;
	b=APXiWd2tRX0mAipE/TBWbV7hSPr2Ggh35QiObomL20O7t0w49RXXYEZ/ohzYZTO7Z8mN
	 IpH9fUg7wdpZY0QrZhOB+E3Mngjc7h3yUyqVJ5UUoPJl6+0lMlUviv7XxO6hq2vEkOICG
	 Fxe3ZFlH3Dtovdcn/8S37ISnEkODzl1C2Rm5vgPXVn2a/sRdtKC/cW6TusBy9Xs/rMfCk
	 S3J83QLkyZ00zTNt0WJNmIEGTPOjhAEJNTOAbZT8XW3MqOuvnkhqy0J7iXORfv9dS+7Jp
	 lHksFeKDB80vC3sTKxsfIhFcwm5h4Kt8MIVRPZaK/IdfUGpTb04FGz/qw8vq0qLXZQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421896;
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
	bh=a59YGFvzDYyUitVHHIhZNmMmeWmjoouKULtMv6uMAyM=;
	b=J02177x2P3DiVDpfyL/3MIoraMSy4gaGPw30gacONtdvGajZGCTgSZYjH4jdR4qWkTfB
	 3/orEZ3P4Nddy2QGh7AAq1qVVCLvdPyr6KLAvYLSnNqQV1BLJB1tLhnnoCEURLiuod5PB
	 /dMBDL07b7N7TDF2yPG8FQIAMqq0LsbEdiFdvLfmhJJjAtCTgWpBPdoWr+p9tepqrb/vi
	 tQKaDlNpmfC1mzXQIBoyHuuW5nPkEjxvnL5CDFPQ+vqGTL0gY2w7xek4yumWgfF5B341U
	 lya6tZHGCNK6YCrjjuTzFiniGl5Br2/eM/MVBM3NX1hN2++qXRRRbILJuoQsXJr3U9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4JW1COTx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.4
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010004.outbound.protection.outlook.com [52.101.46.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B4D606A322;
	Fri,  4 Dec 2026 22:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B4D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4JW1COTx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NwQud7SZv/L35DCUk6qWEluwigkLBIr6a6hdwSIdUQrZZRBCWkbg2xWSCiKK7USoCT/6+L1ED46mmDgJSsyyuNAEHJ2wg0Q5fpcynou5Zz0ryeByLlpsz8Uyznc1HlYWOhsaijlGYZbBwZY9opof+amuj7jL60XAsM9YwQ+LrEgiGrfaoBlyRTEXGM7hovOggGpRi2b9/Cf3bh+mQBdcivBSw7cAjd0ychPmDwM0V7Jm0ZG86Z4C+7DqlDZ6W4TaJMHLMbiWLXOBZfIgCht5fnbPuHOn20+kt1XXUXZVAS38X+U08VIGe4mlOuWgcjqlgr/d9Icm3l1bZhbtRbMa6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a59YGFvzDYyUitVHHIhZNmMmeWmjoouKULtMv6uMAyM=;
 b=fyr0Yc5moojcjsOk1bc2zewm9myfd2Ff9hMzkhHcR/Eipq7HdSuyT5O8O1osSnveEUlwsExRspToMtn8yl8oLYiSvcxQrlrAogV1ubl4AoOPtY4HaxJMT1gko/oSCREazJ7z/9X41MzG6agmG8JK6lQZ17IehNMc8QpgqBJnwdwXKLmF/+bixgfbhXwK09o/y85AZKyWFQ9Ou9gZIEuiXG//u7X53cgY7xQ3XwraoXSdkNct890i11KDrPm7mfquQpudOZHJlU2Sr7q3V2lKFSrlZ6AKqGv+uF1iicy4rTWZ6aMounpoMQaUvbDqHNkRsINqeFjYbNNseEQ/3KvP1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a59YGFvzDYyUitVHHIhZNmMmeWmjoouKULtMv6uMAyM=;
 b=4JW1COTxu25SaOagpYp3LcO4fhXD2BCHUEJMywlpDl1f8yp0ufyuEXtmj7hQrUOEz8LIx9hjGweuLjmygQ/FmzCiaN8RcjBurafwu4b84+Ht77WWLxfARRWUjEs3ZZW2WjkzFSAoFaSWp+YxLkn5tPVVcGvjp1BW3buD1rvR5tM=
Received: from BL1PR13CA0228.namprd13.prod.outlook.com (2603:10b6:208:2bf::23)
 by CYYPR12MB8922.namprd12.prod.outlook.com (2603:10b6:930:b8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 22:04:50 +0000
Received: from BL4PEPF000003F3.namprd04.prod.outlook.com
 (2603:10b6:208:2bf:cafe::7a) by BL1PR13CA0228.outlook.office365.com
 (2603:10b6:208:2bf::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.7 via Frontend Transport; Fri, 4
 Dec 2026 22:04:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL4PEPF000003F3.mail.protection.outlook.com (10.167.249.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 22:04:50 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 16:04:48 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Fri, 4 Dec 2026 22:04:20 +0000
Subject: [PATCH net v2 1/5] ionic: fix devcmds racing the BAR unmap on PCI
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
Message-ID: <20261204-b4-pr60-v2-1-9e0b5408a68e@amd.com>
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
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F3:EE_|CYYPR12MB8922:EE_
X-MS-Office365-Filtering-Correlation-Id: 478c7ca9-e59f-49ea-5aac-08df52529df1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261022115727099003|261021121427099003|261026140227099003|261102123227099003|261028144727099003|261021133027099003|261026130827099003|261022113327099003|261021130227099003|261022075727099003|261026135527099003|261021123027099003|261022105027099003|261021135927099003|261026121527099003|261009223027099003|11063799006|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	/wbKATqX/oJgmM6KahrLRCp4d2pU4c8hGLmQ7W2zXpsrtpy9xQyPYgZvUMelf4vfN6tVAp9w7Hc2WjzufqkDWBbUUm/MsxHhm93arCW1HsYSUKfr3Zs6hUTs8rfMSVnEwANUsxR9gyLJ3HLOqJudwutOAvis7XA5nrs83jtJ5lak8E7/UCD6I56YJwHw4Eu+tWPdSFJU917g8SnXYGUw/2qhYHGI5vztpu45F0ScPsajtv6zxtINeh1UXPGGdq47Y0JHxvP6O49pCNiibVezCHVeR3VcGxDCf2s+1sZYwWb2zqIJPF+fz+a3XNTSqLm73YhdOrdwgiKdLb1MGRIGy/q1fdcgdNC2Wnlauae7HLq8AyzewqbITQf2YdMzzwx9O2FjN3rVHlR2aq6a09hikdpXpLcAPjeRDz1GXbAbY+yK79xLiJvgss6Ss5J9JxK93hka63Lacp3ayyX2f3owy3dLCo8Fl61LO0plQvkJuCsSEvh0JO/6JQrRaYBzte8e6wAcjhM5PRL/T7TnURdP9/88egGgVNtco9+WLKcHgaJREaFpY0rPZiwAEGXekwRDl9lQ2liSsrB80JKeg2I9lIuXw6hK5IBnaW8Ld9Y5JQFg6fDPv3603g/+e4EvmIQ33LzES7ccpFnSDkpvE/2lNUFMajcM4II8AfTNnaRg4cE=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022115727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021133027099003)(261026130827099003)(261022113327099003)(261021130227099003)(261022075727099003)(261026135527099003)(261021123027099003)(261022105027099003)(261021135927099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	DHd/JGSq+w+JrefjRfNKM6XErl5mlIIIy6mMQAidNc2kk0PQ1EqagOrkW2rkHW4RqQC4eB1/euY6AMTyU3Q9Xrz9D4EM36EyEXHYXJ8We4K/54/kBBzqHnHkSfKzxL9bf4cr3lhs5GgGE7lBdePMye/CY69COvgxsO7DeKuUNPzOOnDWhy9YWpBkPLv6e1Koq/46TUbr/eLPW5mNKgyRB9WdIDMb0+TIjsbhCx1mkRUEwojy0xI677yjG3/2GgyoWv6N1v4M1NJSFstacn8aZ4/xfs6gcLSXa1k/vlbuNHDmeYgB9FSymnsz8ds1ztYsQ8LOuQISAvLyqgkGdhemFPtrXTGOzmxhhXGjGE4mNJqTl/bl9Sahz4XWunQrdSVSoltygvEzSm7cNha1iwB/RTUxT+RLjWc4DCFozmHaCY7nYIB2+2G25SiPhFys+qQ/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 22:04:50.0092
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 478c7ca9-e59f-49ea-5aac-08df52529df1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8922

ionic_clear_pci() clears idev.dev_cmd_regs and unmaps BAR0 without
dev_cmd_lock, so a devcmd from ethtool or devlink that has just tested
the pointer can access the registers after the unmap.

Make dev_cmd_lock protect dev_cmd_regs. ionic_dev_setup() publishes
dev_info_regs inside the same lock, so a devcmd never finds the
firmware running without its command registers. The identify and port
setup devcmds are left unchanged: they run only from probe and
recovery, which do not race a reset.

Reproduced on an AMD Pensando NIC, on a kernel with KASAN and lockdep,
by holding ethtool -d between the dev_cmd_regs check and its read with
a test-only kprobe module while a PCI reset ran, flushing the local TLB
so the stale mapping faults: without this patch the read faults, with
it the reset waits for the reader.

Fixes: a79b559e99be ("ionic: add FLR recovery support")
Fixes: 7662fad348ac ("ionic: check cmd_regs before copying in or out")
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

