Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796991013;
	b=2gjX5NYuomXMvTGYa59ENUH1ffmM3pUfae3EGnpNdSQHp2cWfRYqSHT3cTaPOGEa8NY3
	 to8lfC2HhNzR7qt3lLSBl+nCdxqX1RCOIS0+PtzDZY9TuyyjwJ8nx73v/LXKFYaQ6KNtl
	 txFUoIbWbFaK0y+lVgxxwLVn3iRGfZG52sTPMvf254mK6V8ZKrFmFWoj5/JdOXV7VEMeP
	 AzJOSsTNZN2esfxm4LryqMh0/dtUeA6BdB+f2ANr0Ps7JaspFCLkF3hToAfQKf5xcKW6F
	 YpIDmTjG7ZyN5ezKEj6/tHu+Sa267Knn9r6IUo1jQAjHd32w3VXx6tWSci8/zY9CXPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991013;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=q+RfuW+6LZRDkUZmBpxy+sqTGQ9cIBmgHg0oEZ0irtg=;
	b=bJywBryrPt3ywPxUViqFRrxDYNj2uVnHUU65QR0dCYi3ufLJLk9m3pSe7Dy9zKbswV14
	 Ak6YKGgvB/wHX9gPlC9DW5YehdxsReKzRHuGGtReeO7qpJQnX2hUm17J0AUl6eIoFBbjI
	 heYnWHq3GILWzZAFsUulUCFspIR25ydA8PoWvOGRpIQHyGDjbLFhIuqMJXrL63UVPjNHf
	 mcbQ99wC3Q6etYxbXINJ6g0tubuE8FJp0Ol40ooq7JBde1xJ4JC8DjhIbuuAJrAR124+q
	 /CfijP/5PiUsMyJitb3TziBA6zdMR+hSAakXn4W5KnaBesin3BlRbobVJ7HmXJVAd2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PFoD37KY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.68
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012068.outbound.protection.outlook.com [40.93.195.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51003606A68F;
	Fri, 11 Dec 2026 12:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51003606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PFoD37KY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=adfRUsyCj05AQtnSRKR78WsHd7B9RAo7FsUDSV4sX3xm/RD8BVu7fLbi4bNWVB/zBZh4Bly3qcmgnUpFiuca6oGW053ilSjIIAhQFi0JKx8dm5ABKk7UoPBCcnm7HQAv3pjw5Nl/se3vXffCOf5uEk9aZRIqPfBigPP4/15lVFv21fPIjGyUct0KrCkp/+Zn9Ec/FjST7ZpxWFdqJK9g9cV/SJf5N2S4eI8hq80Sm4oIRlxPeu1hTjRm41MpUjSVyIJOW2Jl/VeV/GUSkYj8shbgp2B5Nma78NdUTYtedZPagRO6Id5p91xUmynEvwxODYU1HLxnos7qibDeW2V+Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q+RfuW+6LZRDkUZmBpxy+sqTGQ9cIBmgHg0oEZ0irtg=;
 b=ptfuZw7atKetFVzLnB3EWbO1VAmTxnooP3Pv8JrjG4ETICw4QOQ7Slhp7JdbqnJibqOz8dnefSSmothCFVGJgsX9hBQtMaoHfbTG+wr9SZG8VkNIPgGufVvFRecLReTPKEX/LEw2ISK+0pULY7oFsfEolbWiUTv3i3FsaP+9I+Ih+oDedWt9YOnzGGSCmUr2HNRdg0eWtBBJfRXwqLxVzo49aJEjQhBbsckrkv9rAJZZAB8mTDLSlmmwHLvK3Eh6jYmHUUVUvhW8FrWLLnC/+45XAxKqEnJOpENRhkGzCT+AO5FzYAj5Rs3B01UB6IVA5bwG9xfZNxEfXG/4/bIWTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q+RfuW+6LZRDkUZmBpxy+sqTGQ9cIBmgHg0oEZ0irtg=;
 b=PFoD37KY18tWIzeRN46FDHXdxThuZGS3pBhvlPPmmp4x6EvNqUvSNEoQ7wUnIWW/ZfWiUlLbCCw2I2D00JwUVCn1jpd0fKKuSWunPvGpcuH96n8YYY0vPsk/H9G2Ci5++ttwfyyPVqAkCsnODLoEecygu84GY+S5ux23Bwc1Xr4=
Received: from BL0PR01CA0003.prod.exchangelabs.com (2603:10b6:208:71::22) by
 CH2PR12MB4215.namprd12.prod.outlook.com (2603:10b6:610:ab::24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Fri, 11 Dec 2026 12:10:06 +0000
Received: from MN7PEPF0000014F.namprd04.prod.outlook.com
 (2603:10b6:208:71:cafe::f) by BL0PR01CA0003.outlook.office365.com
 (2603:10b6:208:71::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 12:10:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MN7PEPF0000014F.mail.protection.outlook.com (10.167.254.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 12:10:06 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 06:09:50 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 06:09:49 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 06:09:47 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<michal.simek@amd.com>, Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Borislav Petkov
	<bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>
Subject: [PATCH v5 3/7] EDAC/versalnet: Fix NULL pointer dereference in mc_remove()
Date: Fri, 11 Dec 2026 17:38:09 +0530
Message-ID: <20261211120936.1762656-4-shubhrajyoti.datta@amd.com>
X-Mailer: git-send-email 2.44.4
In-Reply-To: <20261211120936.1762656-1-shubhrajyoti.datta@amd.com>
References: <20261211120936.1762656-1-shubhrajyoti.datta@amd.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014F:EE_|CH2PR12MB4215:EE_
X-MS-Office365-Filtering-Correlation-Id: b2ab9ea9-d69a-43f6-4a2c-08df577fb190
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|11063799006|5023799004|6133799003|261009223027099003|13003099007|18002099003|22082099003|261026121527099003|261021121427099003|261022075727099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|10067099003|261022113327099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	TLIrD/c590I3yjN92V5filk4PIADTKzIAgvJwTQ54ZD7/ZRUMpBtlLV+BP5iAdCLP299Uai0vD0PCPkCH2vhg7EL0JjPu1LXC9i4dN24cCNcwobfKGJaL0QyH56+IjXg3/p13r+C1LjkRpdAZG3k+nuXkF/UMNnkWc+jQ1xoCQv5LI/dQ1ktemf72qXLV+ZF3JTcax7pJaYGwMgSC3ypXtFbUQAz88jQooMkqj5xiBulskA4xv27hGR9o6g5uezQwulibdZuG4RG6C2Wlx4feWpflsKWxtgUR772iBpgxMNeXmbPJWQnWs0fU+WFgOP8sEcNrUTwQfJZMsnlXi2yVY21+VzTCaIiJC4YDhm8ChoO/mCXvlr2DUcrrvw3H5fv1OVi/UkyY79Xwum0gK1LEpLUc41+shmivhG0w1WitmhD8tP9ihNby2soj/uelEC/BLiAF6/o/8VoUbrbLlLI4lQsE6ruhMAoN8wGNyJPOl7N3uBggd3CLuOb7xOABFGQj5rKQuCYn4+503d5aWbWCJkCSzhY7MoLtf68iqI3hV5bNfn2sbhJHxkzZMMJt7XQgzNnWyJAosn2Hd3fYGarFWjYKZBWVsse/s3R28mLcpgIr2NzBqUyqZDrgXx2yMVVKjKveIj7iBkqGd2DsDwaVg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(5023799004)(6133799003)(261009223027099003)(13003099007)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261022075727099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(261022113327099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	y5qGAHp+2lS+9QInR9kPgP35dKyals1wz9EpERxl3sUCKCrVbTpkNMxMYeUrC+AjZNfvSeK55l0f8SnnL09/yeJZPR5r4r+vc1ukrtT/pxKPFI7Yb8CKfHg4dD4pufYKb+/z83Isoss7rL7znXQUExmWzhZaf0MOXI1hn7yc0pvyv5Bjh26EX9YXbrWz1Y1cw05vFphrp5bgj4TWDt0OZSxX8To8pAfv3caNDOYPyxTxHq18nSjrCQaM0onuRQA8LCu9qeiu6G82B4tRHWFEM1zBGCGwHhmsuysgqfZoRdxxn9nIRBpeHRU47A4s+Mjpn1c/inzYrse3HQJp7Ghr2uIbvaNzFonr6qOHg3Y1WxBF1cuUikCgnNV4h+6WHbJhAf6BK3TfsO3ZjGbkWz5yTRcJPP8OSkP2ux/bpEiy2K6Xv8Tx8jusDYuPKz9PbHIZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:10:06.0947
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b2ab9ea9-d69a-43f6-4a2c-08df577fb190
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN7PEPF0000014F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4215

The number of enabled DDR controllers varies per platform, and the driver
registers EDAC instances only for those that are present. Teardown assumes
all of them were registered, so unbinding the driver on a platform with
fewer controllers dereferences a NULL pointer.
Detect the number of enabled controllers during probe and use that count
consistently for registration, teardown and error reporting.
Enabled controllers are contiguous, and probe fails with -ENODEV when the
platform reports none.
Also remove a comment about finding and registering the first enabled
device as it does not describe the current code.

Fixes the below crash

Call trace:
  mc_remove+0x34/0xa0
  platform_remove+0x28/0x68
  device_remove+0x48/0x7c
  device_release_driver_internal+0x1c8/0x220
  device_driver_detach+0x18/0x3c
  unbind_store+0xb0/0xbc
  drv_attr_store+0x24/0x38
  sysfs_kf_write+0x44/0x54
  kernfs_fop_write_iter+0x11c/0x1e4
  vfs_write+0x188/0x2c4
  ksys_write+0x68/0x104
  __arm64_sys_write+0x18/0x24
  invoke_syscall.constprop.0+0x4c/0x114
  el0_svc_common.constprop.0+0x38/0xd8
  do_el0_svc+0x1c/0x28
  el0_svc+0x24/0x60
  el0t_64_sync_handler+0x120/0x12c
  el0t_64_sync+0x174/0x178

Cc: stable@vger.kernel.org
Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

Changes in v5:
Exit the loop at the first occurance of the disabled controller
Rename the variable dt to dtype
Sashiko warns about the 
"Would CE and UE reports from an enabled controller with a higher index
be silently dropped?"
This is a false as Vivado ensures the contiguous enabled controllers

Changes in v4:
Remove a comment as we are not registering only one controller
Update the commit message
Reorder to 2/7 from 6/7 as it is a standalone fix.

Changes in v3:
Update the commit message
update the numctrl check
implement get_dtype

Changes in v2:
Adding the device tree parameter was suggested in the review in v1
https://lore.kernel.org/all/34ffba5a-8e9a-49b9-9e36-c31d0e4369f8@amd.com/

 drivers/edac/versalnet_edac.c | 70 +++++++++++++++++++++++------------
 1 file changed, 47 insertions(+), 23 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 73feb7b061aa..19a7163e6eba 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -138,6 +138,7 @@ struct ecc_status {
  * struct mc_priv - DDR memory controller private instance data.
  * @message:		Buffer for framing the event specific info.
  * @stat:		ECC status information.
+ * @num_ctrl:		Number of DDR memory controllers.
  * @error_id:		The error id.
  * @error_level:	The error level.
  * @dwidth:		Width of data bus excluding ECC bits.
@@ -151,6 +152,7 @@ struct ecc_status {
 struct mc_priv {
 	char message[256];
 	struct ecc_status stat;
+	u32 num_ctrl;
 	u32 error_id;
 	u32 error_level;
 	u32 dwidth;
@@ -435,7 +437,7 @@ static void handle_error(struct mc_priv  *priv, struct ecc_status *stat,
 	phys_addr_t pfn;
 	int err;
 
-	if (WARN_ON_ONCE(ctl_num >= NUM_CONTROLLERS))
+	if (WARN_ON_ONCE(ctl_num >= priv->num_ctrl))
 		return;
 
 	mci = priv->mci[ctl_num];
@@ -665,7 +667,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 		p = &mc_priv->stat;
 		memset(p, 0, sizeof(struct ecc_status));
 		p->error_type = MC5_ERR_TYPE_CE;
-		for (i = 0 ; i < NUM_CONTROLLERS; i++) {
+		for (i = 0 ; i < mc_priv->num_ctrl; i++) {
 			if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONTROLLER], mc_priv)) {
 				adec_data = mc_priv->adec + ADEC_NUM * i;
 				handle_error(mc_priv, &mc_priv->stat, i, adec_data);
@@ -676,7 +678,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 		p = &mc_priv->stat;
 		memset(p, 0, sizeof(struct ecc_status));
 		p->error_type = MC5_ERR_TYPE_UE;
-		for (i = 0 ; i < NUM_CONTROLLERS; i++) {
+		for (i = 0 ; i < mc_priv->num_ctrl; i++) {
 			if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONTROLLER], mc_priv)) {
 				adec_data = mc_priv->adec + ADEC_NUM * i;
 				handle_error(mc_priv, &mc_priv->stat, i, adec_data);
@@ -794,38 +796,46 @@ static void remove_one_mc(struct mc_priv *priv, int i)
 	device_unregister(dev);
 }
 
-static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)
+static enum dev_type get_dtype(struct mc_priv *priv, int i)
 {
-	u32 num_chans, rank, dwidth, config;
-	struct edac_mc_layer layers[2];
-	struct mem_ctl_info *mci;
-	struct device *dev;
-	enum dev_type dt;
-	int rc;
+	enum dev_type dtype;
+	u32 dwidth, config;
 
 	config = priv->adec[CONF + i * ADEC_NUM];
-	num_chans = FIELD_GET(MC5_NUM_CHANS_MASK, config);
-	rank = 1 << FIELD_GET(MC5_RANK_MASK, config);
 	dwidth = FIELD_GET(MC5_BUS_WIDTH_MASK, config);
 
 	switch (dwidth) {
 	case XDDR5_BUS_WIDTH_16:
-		dt = DEV_X16;
+		dtype = DEV_X16;
 		break;
 	case XDDR5_BUS_WIDTH_32:
-		dt = DEV_X32;
+		dtype = DEV_X32;
 		break;
 	case XDDR5_BUS_WIDTH_64:
-		dt = DEV_X64;
+		dtype = DEV_X64;
 		break;
 	default:
-		dt = DEV_UNKNOWN;
+		dtype = DEV_UNKNOWN;
 	}
 
-	if (dt == DEV_UNKNOWN)
-		return 0;
+	return dtype;
+}
+
+static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)
+{
+	struct edac_mc_layer layers[2];
+	u32 num_chans, rank, config;
+	struct mem_ctl_info *mci;
+	enum dev_type dtype;
+	struct device *dev;
+	int rc;
+
+	config = priv->adec[CONF + i * ADEC_NUM];
+	num_chans = FIELD_GET(MC5_NUM_CHANS_MASK, config);
+	rank = 1 << FIELD_GET(MC5_RANK_MASK, config);
+
+	dtype = get_dtype(priv, i);
 
-	/* Find the first enabled device and register that one. */
 	layers[0].type = EDAC_MC_LAYER_CHIP_SELECT;
 	layers[0].size = rank;
 	layers[0].is_virt_csrow = true;
@@ -866,7 +876,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	}
 
 	priv->mci[i] = mci;
-	priv->dwidth = dt;
+	priv->dwidth = dtype;
 
 	platform_set_drvdata(pdev, priv);
 
@@ -886,7 +896,7 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
 {
 	int rc, i;
 
-	for (i = 0; i < NUM_CONTROLLERS; i++) {
+	for (i = 0; i < priv->num_ctrl; i++) {
 		rc = init_one_mc(priv, pdev, i);
 		if (rc) {
 			while (i--)
@@ -900,15 +910,16 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
 
 static void remove_versalnet(struct mc_priv *priv)
 {
-	for (int i = 0; i < NUM_CONTROLLERS; i++)
+	for (int i = 0; i < priv->num_ctrl; i++)
 		remove_one_mc(priv, i);
 }
 
 static int mc_probe(struct platform_device *pdev)
 {
 	struct mc_priv *priv;
+	enum dev_type dtype;
 	struct rproc *rp;
-	int rc;
+	int rc, i;
 
 	struct device_node *r5_core_node __free(device_node) =
 		of_parse_phandle(pdev->dev.of_node, "amd,rproc", 0);
@@ -947,6 +958,19 @@ static int mc_probe(struct platform_device *pdev)
 
 	priv->mcdi->r5_rproc = rp;
 
+	for (i = 0; i < NUM_CONTROLLERS; i++) {
+		dtype = get_dtype(priv, i);
+		if (dtype == DEV_UNKNOWN)
+			break;
+		priv->num_ctrl++;
+	}
+
+	if (!priv->num_ctrl) {
+		dev_err(&pdev->dev, "No DDR controllers enabled\n");
+		rc = -ENODEV;
+		goto err_init;
+	}
+
 	rc = init_versalnet(priv, pdev);
 	if (rc)
 		goto err_init;
-- 
2.43.0

