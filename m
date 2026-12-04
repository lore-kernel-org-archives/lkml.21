Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401794;
	b=Ph1+u0ZFercddmIJz+S/JNPEyJR/eH+MS3vbZY/52TX1gBjwKa4cpPtXcL7pO4sL5Sf7
	 UDoJJjFH8AdGBFbv2ycbf+5pGGoGR2njkVgdYc9P+makynOqUPIeaKMFnj9yGNwU+V891
	 F8pGLafgg7bE2kwI68+IvqDcoGk9Uw+BVlO42f0wXCstR3KDGjytg+zUaT/xWNjWjQv5f
	 6LO6wH/bo/LXLRUZwf7Ly2CV4vrRXCWNwVgK+jDzQVryZbpan9GmPEMMok3e7oGmvlBUo
	 YY77sysJG2Xwq/1pkwKFXz0xc/Fwp8K7FG5zZZuMW7e5R6LYehoJVcyClOp18RfJefw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401794;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=1eSsFZLjpiG3jVocT1mrr1GN30X0ZLkLlYMoyGcbwKE=;
	b=UDVtCIEJNBCv/awJFxZRMv2x1kmqWskHRX6yS6bqhBJQfV9eSsDpHi5bMmmP1wfs3WOK
	 dY0X7A52QefN8y0XpvgGxwPPMSV9mVmrd5GGSe/TV97+joLBqeoqYurmcpsUddKVYTgy+
	 CgkqT8qufdSwPBYNjCoRAETQw+/J4qegei/gZXBX4O3StRWMs4V04BzLioKiv8hbl37lk
	 aABKAFSr7x/bK1dcTF9CbLNbTKY87gnfHe9eoLQpVtIlKgMPrdduxuizU2eJU3INKW9EL
	 kK6NJmwaVJ5mD1dxFyZdho3LAQ/lZMjcC9CL+9+uPCY++9q6iC1JYT0Xb5GNWWuuMWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AuiOJxXT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.4
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010004.outbound.protection.outlook.com [52.101.61.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E982606A337;
	Fri,  4 Dec 2026 16:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E982606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AuiOJxXT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BE9Am7js8Qi9+Udr1e3vFcT9mG7Ksc/TLKJjGGL3WfBlFdA2GF+ZK5vUGjiXTyaSygyBSGKuH66d880935BZaLi5W3TXpWLix4qWx0Jb3ILWdN2LIIcJO3lSh5TB2XFYGtpBZ9Ud39XCYV7HEDqVtRmWPSqD+BFW10fJ2Q056HeiGiPJUTObTf9U6z9yZ4ciDoQzTPkRR9uUCq6in7PUKzM1nH1uA3pc1oMf+mG5FtsrEyVsyAmKGHROTC9FUxWt668HipUf3kgA4ne5R9vSVYZe57Du1pbfJ2f/JX7ifjmIQ7urnzW3Fuo1P6KBF9w8nFI+JW4GvSZVSyNKy5B4Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1eSsFZLjpiG3jVocT1mrr1GN30X0ZLkLlYMoyGcbwKE=;
 b=lPe3yxmwV6SWODYHSzo65wP9+PArJfOQHERejuZ0uLh7WMZtB/JciNR6Id8U6umk17BioXcBEmYp8qat2Xw/uZVoUKIAKTT0eeNk2FFGZUd6yGAXD+UXeeoMd0UuFHfc0VTfFyLGu/8zK3LgSpU4dWPE8YmFDzUmBnwU4uRYlEvpCDOr6OGrsR4KYRLMwV2qufIzOQlcFsfzqDH+AO/rTsBJvCtA6S88AnhNAJgvaEpaWHNpiJJJz3IxDWdO6fEltMA4ryfAPMx+lGqVDF1i66kS4rc1rtmWE+KuNSnKkgJm+cwWvkUBPRKU7OpAO6c3DS68Y229sW9y6EWgxBO+DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1eSsFZLjpiG3jVocT1mrr1GN30X0ZLkLlYMoyGcbwKE=;
 b=AuiOJxXTqoshTnqNNQbSxjYy9KFSy6ueoABstAdU9VAySKaJJhlab3oGP9pxUDuMk4MoIIV3IZgo98dOzBBzdMPKeuZqkmFIgIibcHU4mKFUl8/jr8ixEWFGJ+UNvm892tX6MvhFX63eJo9I+g3dZe9bfdyL5MGKWFb5nYw5R00=
Received: from CH2PR20CA0014.namprd20.prod.outlook.com (2603:10b6:610:58::24)
 by DM4PR12MB5721.namprd12.prod.outlook.com (2603:10b6:8:5c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 16:29:49 +0000
Received: from CH01EPF000BE949.namprd02.prod.outlook.com
 (2603:10b6:610:58:cafe::64) by CH2PR20CA0014.outlook.office365.com
 (2603:10b6:610:58::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 16:29:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE949.mail.protection.outlook.com (10.167.244.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 16:29:49 +0000
Received: from quartz-7b1chost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 10:29:46 -0600
From: Yazen Ghannam <yazen.ghannam@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <tony.luck@intel.com>, <x86@kernel.org>,
	Yazen Ghannam <yazen.ghannam@amd.com>
Subject: [PATCH 3/4] EDAC/amd64: Add support for Family 1Ah Models 58h-5Fh and C8h-CFh
Date: Fri, 4 Dec 2026 10:29:32 -0600
Message-ID: <20261204162933.372518-4-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204162933.372518-1-yazen.ghannam@amd.com>
References: <20261204162933.372518-1-yazen.ghannam@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE949:EE_|DM4PR12MB5721:EE_
X-MS-Office365-Filtering-Correlation-Id: 10c00890-5ac6-4c13-fbca-08df5223d10c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261021123027099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	7ryIFWX/gsL9yDFwbnCWDEoxtS5Edvk9xTgSOwQlYvUbfK+Tetlft7wVWhRRjtkirmmX4yVBBlcPHkLEWV4cJsqHJ95OXMvaeysm/Us8H1NIVqkVaVfNKL10MuIBgPmZ/e9Sok7/eW8j8mcJ6F+6hjmlw3viUfdlMZxcJMc53tv2QZPX05lJaORVDyDdlaabJkS4ZPzTp3OmSdQJJRXjaNGF5GAzD7+RktLDwora+xDusUi321CQoPNptNDm5YkHStAfkOlKkA3M8CPn06ttjpRAlZ4JiQ96qecUvCVojK6g0VfyydvygwlcKNZ93Oom3N0iAsUqWyFPuduUXNgRBIgOK6vkZg1WUGGCOsHGJ65CMKuaZKISBtbvdV6WVfPmLSG2pYYe5tn0GbS/L7tdBukcp6rfYhN3HrRfKAs1ByQPrulAjIe7jmYRuuJWCT+z5pmSirK/B4dK6/MTeMEzzFH9NoH6Q4T/vNnWG74m4RL4Je7jEewd+/QQuAQGFh8lEBcEnB4CSJEwim0+KJUJU3K5kwF5jGlW9EWNXNNbUNFWtNTqZzAk3RkIMzSi1N+L/zWgiVUG9cfxNfZ2bbl48GUF63Pe1hojpGqJBGOIdIi7HrtpIM4IIgrYHGC7eSG5YnDfasGKDOXtRAEJA3ISl5nJl8P6kGewRK5JxU7LWR0+S9uFTxXdzPlyj5I06UwZupqd16WrbuvqZaxkUE6+ag==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6dQ69IURqNrQXrqD/dcGf1RParLaxDie0revaeGWxvSH8YoeHwEH5Qs+JjT1JeH9mKpUxngTJIMYScR/h8Wk5cUxNxH33UDVTJETtuVDJxa7jc5VMbAcfz1ZFy0s3NLwMN1jykdeql40a2f7Tao6PkpPpp47zuQPgNkxpRidPzer/5y/rssBKIdUsZRbASRSHWgU+gnxMBGngZnQP5cI+mXQBLYspN7v7fT9BptGs4BYHIOGgO4w1ZFVABjikyWkBg7+JMcjHc7JD/FZbpYqd279xSyQAfcD3fyOdDNnB6j07Vcn6i4kcLAhpMmPEAZEl/oSi3TWQ25Jj4Zw8bTKm5dCcg1rX/+7URYwh8Nx2T+Hpgo2o9w0IRx35sdv6Svh4vzWRRsb7/RPNRGp59jJczdJsPS1ysO7HmwjT8R5oZFn5QeN0DP6bDMfa+zKDrrx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:29:49.3980
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 10c00890-5ac6-4c13-fbca-08df5223d10c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE949.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5721

These models have 12 UMCs per node, split between two SMN ranges.

Rework how the SMN address and channel numbers are derived.

Signed-off-by: Yazen Ghannam <yazen.ghannam@amd.com>
---
 drivers/edac/amd64_edac.c | 45 ++++++++++++++++++++++++++++-----------
 drivers/edac/amd64_edac.h | 16 ++++++++++++--
 2 files changed, 47 insertions(+), 14 deletions(-)

diff --git a/drivers/edac/amd64_edac.c b/drivers/edac/amd64_edac.c
index 2c11ca2d0696..348fd42e38ca 100644
--- a/drivers/edac/amd64_edac.c
+++ b/drivers/edac/amd64_edac.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 #include <linux/ras.h>
 #include <linux/string_choices.h>
+#include <linux/wordpart.h>
 #include "amd64_edac.h"
 #include <asm/amd/nb.h>
 #include <asm/amd/node.h>
@@ -1453,8 +1454,8 @@ static void umc_read_base_mask(struct amd64_pvt *pvt)
 	u32 tmp;
 
 	for_each_umc(umc) {
-		umc_base_reg = get_umc_base(umc) + UMCCH_BASE_ADDR;
-		umc_base_reg_sec = get_umc_base(umc) + UMCCH_BASE_ADDR_SEC;
+		umc_base_reg     = get_umc_base(pvt, umc) + UMCCH_BASE_ADDR;
+		umc_base_reg_sec = get_umc_base(pvt, umc) + UMCCH_BASE_ADDR_SEC;
 
 		for_each_chip_select(cs, umc, pvt) {
 			base = &pvt->csels[umc].csbases[cs];
@@ -1476,8 +1477,8 @@ static void umc_read_base_mask(struct amd64_pvt *pvt)
 			}
 		}
 
-		umc_mask_reg = get_umc_base(umc) + UMCCH_ADDR_MASK;
-		umc_mask_reg_sec = get_umc_base(umc) + get_umc_reg(pvt, UMCCH_ADDR_MASK_SEC);
+		umc_mask_reg     = get_umc_base(pvt, umc) + UMCCH_ADDR_MASK;
+		umc_mask_reg_sec = get_umc_base(pvt, umc) + get_umc_reg(pvt, UMCCH_ADDR_MASK_SEC);
 
 		for_each_chip_select_mask(cs, umc, pvt) {
 			mask = &pvt->csels[umc].csmasks[cs];
@@ -2791,16 +2792,31 @@ static inline void decode_bus_error(int node_id, struct mce *m)
  * instance_id. The instance_id of a bank is held in the lower 32 bits of its
  * IPID.
  *
- * Currently, we can derive the channel number by looking at the 6th nibble in
- * the instance_id. For example, instance_id=0xYXXXXX where Y is the channel
- * number.
+ * The instance_id is the SMN address of the bank's MCA_CTL register, at
+ * offset 0xF00 from the channel's UMC base.
  *
  * For DRAM ECC errors, the Chip Select number is given in bits [1:0] of
  * the MCA_SYND[ErrorInformation] field.
  */
-static void umc_get_err_info(struct mce *m, struct err_info *err)
+static void umc_get_err_info(struct amd64_pvt *pvt, struct mce *m, struct err_info *err)
 {
-	err->channel = (m->ipid & GENMASK(31, 0)) >> 20;
+	u32 base = lower_32_bits(m->ipid) & ~GENMASK(15, 0);
+	u8 i;
+
+	err->channel = -1;
+
+	for_each_umc(i) {
+		if (get_umc_base(pvt, i) == base) {
+			err->channel = i;
+			break;
+		}
+	}
+
+	if (err->channel < 0) {
+		edac_dbg(1, "No UMC matches InstanceId 0x%x\n",
+			 lower_32_bits(m->ipid));
+	}
+
 	err->csrow = m->synd & 0x3;
 }
 
@@ -2840,7 +2856,7 @@ static void decode_umc_error(int node_id, struct mce *m)
 			err.err_code = ERR_CHANNEL;
 	}
 
-	pvt->ops->get_err_info(m, &err);
+	pvt->ops->get_err_info(pvt, m, &err);
 
 	a_err.addr = m->addr;
 	a_err.ipid = m->ipid;
@@ -2922,7 +2938,7 @@ static void umc_read_mc_regs(struct amd64_pvt *pvt)
 	/* Read registers from each UMC */
 	for_each_umc(i) {
 
-		umc_base = get_umc_base(i);
+		umc_base = get_umc_base(pvt, i);
 		umc = &pvt->umc[i];
 
 		if (!amd_smn_read(nid, umc_base + get_umc_reg(pvt, UMCCH_DIMM_CFG), &tmp))
@@ -3513,7 +3529,7 @@ static int umc_hw_info_get(struct amd64_pvt *pvt)
  * UMC1 CH[3:0] = 0x0025[3:0]000
  * UMC1 CH[7:4] = 0x0035[3:0]000
  */
-static void gpu_get_err_info(struct mce *m, struct err_info *err)
+static void gpu_get_err_info(struct amd64_pvt *pvt, struct mce *m, struct err_info *err)
 {
 	u8 ch = (m->ipid & GENMASK(31, 0)) >> 20;
 	u8 phy = ((m->ipid >> 12) & 0xf);
@@ -3899,6 +3915,11 @@ static int per_family_init(struct amd64_pvt *pvt)
 		case 0xc0 ... 0xc7:
 			pvt->max_mcs			= 16;
 			break;
+		case 0x58 ... 0x5f:
+		case 0xc8 ... 0xcf:
+			pvt->max_mcs			= 12;
+			pvt->umc_chs_per_range		= 6;
+			break;
 		case 0x90 ... 0x9f:
 		case 0xa0 ... 0xaf:
 			pvt->max_mcs			= 8;
diff --git a/drivers/edac/amd64_edac.h b/drivers/edac/amd64_edac.h
index f0be0fced65b..fec9b5d89226 100644
--- a/drivers/edac/amd64_edac.h
+++ b/drivers/edac/amd64_edac.h
@@ -17,6 +17,7 @@
 #include <linux/mmzone.h>
 #include <linux/edac.h>
 #include <linux/bitfield.h>
+#include <linux/sizes.h>
 #include <asm/cpu_device_id.h>
 #include <asm/msr.h>
 #include "edac_module.h"
@@ -275,6 +276,8 @@
 #define UMC_CFG_DDR_TYPE_DDR5		0x1
 #define UMC_CFG_DDR_TYPE_LPDDR5		0x6
 
+#define UMC_SPLIT_RANGE_BASE		0x38F00000
+
 /* Error injection control structure */
 struct error_injection {
 	u32	 section;
@@ -384,6 +387,8 @@ struct amd64_pvt {
 	/* Maximum number of memory controllers per die/node. */
 	u8 max_mcs;
 
+	u8 umc_chs_per_range;
+
 	struct amd64_family_flags flags;
 	/* place to store error injection parameters prior to issue */
 	struct error_injection injection;
@@ -420,8 +425,15 @@ struct err_info {
 	u32 offset;
 };
 
-static inline u32 get_umc_base(u8 channel)
+static inline u32 get_umc_base(struct amd64_pvt *pvt, u8 channel)
 {
+	u8 chs = pvt->umc_chs_per_range;
+
+	if (chs) {
+		return UMC_SPLIT_RANGE_BASE + (channel / chs) * SZ_32M +
+					      (channel % chs) * SZ_64K;
+	}
+
 	/* chY: 0xY50000 */
 	return 0x50000 + (channel << 20);
 }
@@ -473,7 +485,7 @@ struct low_ops {
 	bool (*ecc_enabled)(struct amd64_pvt *pvt);
 	void (*setup_mci_misc_attrs)(struct mem_ctl_info *mci);
 	void (*dump_misc_regs)(struct amd64_pvt *pvt);
-	void (*get_err_info)(struct mce *m, struct err_info *err);
+	void (*get_err_info)(struct amd64_pvt *pvt, struct mce *m, struct err_info *err);
 };
 
 int __amd64_read_pci_cfg_dword(struct pci_dev *pdev, int offset,
-- 
2.55.0

