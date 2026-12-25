Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798181639;
	b=nu5RaN4EiIardvWt3JhkJUj2BMwEWwKtSofn+17pzVAWvVOoKVSZeJml4jw3RnXxgzA/
	 WrwML36bDSzk7K7oerjfPJkfmBxwotYr4JYqvgGJduJ35sF3zhHrQ75G8SzoekWFy2c7w
	 H3PRR4MReIpPDOZOJRHaaSqp0K4vyuRGp55YUh3EFrFxiMXbfnCwVIdxdt6vZ6HWN2EuE
	 STOyjqmAYXc+anVT0o2SZj+/+byDiPzUia00N+MJ5WN2csQPQt2+8jBAEIxIFdzDmffcl
	 Im2aTbq80D8Rjvkgha3kg8SxboQn86IwioLirwqBBtUjlxrESfhCAG6knsFjxikDucQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181639;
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
	bh=dIWD/s9E9O5HrE1+gEtSVcU+/vgT5Zk7UknlwJ4b6ro=;
	b=5feBo1jcslc5rva2sRd4KDSC2bLAsBoRILiPjQlYBV4Pe8D6aJ+ZF4s3ouGQPrfnr8nX
	 MPF0qm5cDjysr9XVNQERMF0FXEoF/tTgACPcfXukt/RI5OZYpS1eqdDMpQCNQVZFN/0Pp
	 6mlrsu8tzdiyClde7VsqNNLNvtv0IJH90ZykKJwEtnFGtMuhS5nrogQbtPwgEO3hG2Q2t
	 sjPnutW0NkqWVPDtKyM55EPdJQ1s1Dwea1QOd8EKHCor/ObKAZUmMVoCeba8sOxGqbKgi
	 mdes+afWIu/BQRaj1wTJ9Hlc346gAcmEgHL1i8Lm7UtvIhsDNzenhNh3O+ruJslc5WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="xyXvDC/y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.69
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012069.outbound.protection.outlook.com [52.101.43.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA96606A333;
	Fri, 25 Dec 2026 06:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA96606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xyXvDC/y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yTrVXRXTgVOg+LHyE6gnoWM2LXEjf9JhfJDf2TXdRTWofERMGClJAcbtO0zPLP6Uqyj6hzM5syX+m6D5lMw9OxTR+wahkYOA4F40+w1qz0tZVDBZ01ATfWzhHi4rpbfl+noEYo+GIPTFHO0gzFxB4NHHGB1kIh3apZixzzqtS8BzxgBEQQwTWevYb8kFDxI3YmZsHURSebNPC9kcE4+rzDvPya0jm9FeezpqTUEcugwqceL2/4im5HrEZxKoeYDf633FuDm/f49k38sgiHTZ9Z6vpLtADxL9+S6VUkPffHBig9nDCUVscCK2ews3QpqLv4F4MfGJSP3XLzgbaC/deg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dIWD/s9E9O5HrE1+gEtSVcU+/vgT5Zk7UknlwJ4b6ro=;
 b=zO90xKHko3nG6G/my0SYbQgQSR4Q/MxlZoaAX4tg/FM8EooyYt2AzRi62cxrwlL9pNgdqHo8FdipZdMmg6voMG9rIYe0DrdulUm204m6Lu3HfTkdI6G1uf9hu4JkDyzDuud0ZK530beYUns9u61fFqTK4K9jhIttVSlPAoIczN7q6dkGD4iGTq8DOpBgFGsMJVZ8GFEXedq12E804aN4rfZGynt23NB4oidQ0X3JOkcfJJE7AiSTry2hemT6zJoan1jnWEYlqJYbBIRuM6rkf0+KQvV4pOQI65vDPxiOZNt5SN+3qqDVHmElbDseayK+wbun+bf0ULKv0YOUQLLMlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dIWD/s9E9O5HrE1+gEtSVcU+/vgT5Zk7UknlwJ4b6ro=;
 b=xyXvDC/y7zOZh+H7e8CKWMnd+nPr5SNvqinWE8Ocm9YVDmaGmqny73l+KO6yj0yV9SMRwXeKlZ9XIm41LpA6JJH4GJnqcWFyXzW7spoT+ZvwYuiCnim3SN1QFmXNnsplCPqQJT6xflSCZ8s4B6V37IuvJRNorZTSMGiuzRJ5uhc=
Received: from SJ0PR13CA0078.namprd13.prod.outlook.com (2603:10b6:a03:2c4::23)
 by DS7PR12MB8204.namprd12.prod.outlook.com (2603:10b6:8:e1::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12; Fri, 25 Dec 2026 06:53:54 +0000
Received: from MW1PEPF0001888F.namprd03.prod.outlook.com
 (2603:10b6:a03:2c4:cafe::ac) by SJ0PR13CA0078.outlook.office365.com
 (2603:10b6:a03:2c4::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Fri, 25
 Dec 2026 06:53:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW1PEPF0001888F.mail.protection.outlook.com (10.167.249.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 06:53:54 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 00:53:53 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 24 Dec
 2026 22:53:52 -0800
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 25 Dec 2026 00:53:49 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>
Subject: [PATCH v6 1/7] EDAC/versalnet: Fix NULL pointer dereference in mc_remove()
Date: Fri, 25 Dec 2026 12:23:33 +0530
Message-ID: <20261225065339.317471-2-shubhrajyoti.datta@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225065339.317471-1-shubhrajyoti.datta@amd.com>
References: <20261225065339.317471-1-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF0001888F:EE_|DS7PR12MB8204:EE_
X-MS-Office365-Filtering-Correlation-Id: 168168f8-4967-4bcc-9626-08df6253d73f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|261223233116899003|82310400026|18002099003|22082099003|10067099003|261026121527099003|261022113327099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	q9f5ar084P9ZxwA/MBLUuIVcCcnHvLlHK7ZFIyfaMjVOJhvOr5EiQ1jb93xnIBsyiSpAfDQqHDPVopZWZRCIUxZz3zwWv6g4HjLh6devVhtOoMKjJF1pK5XP875K/gE6pb2y3vMCS4YQMofyTKuANTRBe9+MjJglBYVRkX2t/RrEVFJ7Rcy90+qx0ZlTTMLpaV+YEBbSX5owF/+SZHP/h/M0ykOE9IGcgv8ySWxQrd6FswXFTsV1eJuf8V+Ft3DaDIMdPD4963cTers+07xakVfrjnGylXCWlOO1XjZYmWyphrEbLesnlZcvtbX8F0tFgFfmRiKV3NIZjaUcmrJSNQd/+1gLUEySjiVfEw/5Q8uQhx5B0DcJNuPVZJ77csYTlI+X1JDlgLZFmqNJ67GkjHdyj1DRP5a2g6OfqqWZyC8uajkEf1Bm8aVHB4IoSnJ7n5cVCBJlOROgrAmJSAOCBCFypG/Sz0fJ44zd1qV1zZ81XxR9u34QPO1eH7DVqgI4gmHlk+Ced6lFD7zGyMznTN6sZbEoTdO3frZvy9R/etq888tBtReo6sjgy5Hb/ukaQq1KyOASphZ2mfI18FeWEb1RnB9utgkdYHndkg7rfYakWFdHxA0YJsBn5qyyDM+xWX6olrYLj0DDsm4qIaVrqQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(261223233116899003)(82310400026)(18002099003)(22082099003)(10067099003)(261026121527099003)(261022113327099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(5023799004)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7nYUUDcYFe8gRYJ2dK8MD5tElJ61YUWKzVnRnhSEz/2mCcGmLkDXmKzNBrTPOGgMbbBDIKw0e7i9Pb7RW78hF0RdmFJB6ZZqXaB4nvbAIYuSpfJKj96ESVMniBAR0LMYv1AxS3CJNPOReaC4kMgbmxON64bPsELoUUzTWqP5SIsAmMuvD6GKlbYUlDrXzl/shIPvOZkNok52JSdYdIaUX2NWGVopNzBjvns/qOT5aXGQjSSff8UFQCMC5yA5lbdvqdRqKxChXJMc82ps841Yx8DrQPuHsHJrgM+fz8P5v1QYhDk7ZArjGPXYm8JWlG8Qs8ok2ZuKiVWdPSQpMY2pJ80yHh5exDz7+2TODllRtn7l73Dycl0saD2u5nfyJIIZldoWmNbgXWWal66JpFdVBN5qAoPdWLNBnDvApfRLE4zIkUylbUqkbRifnNlNCuJA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 06:53:54.1601
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 168168f8-4967-4bcc-9626-08df6253d73f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF0001888F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8204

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
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

Changes in v6:
Add reviewed by tag
Reordered from 3/7 to keep the fixes early
Sashiko warns about the 
"Would CE and UE reports from an enabled controller with a higher index
be silently dropped?"
This is a false as Vivado ensures the contiguous enabled controllers

Changes in v5:
Exit the loop at the first occurrence of the disabled controller
Rename the variable dt to dtype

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
index f9bcb3f978ec..9b1e1b38c032 100644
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
@@ -646,7 +648,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 		p = &mc_priv->stat;
 		memset(p, 0, sizeof(struct ecc_status));
 		p->error_type = MC5_ERR_TYPE_CE;
-		for (i = 0 ; i < NUM_CONTROLLERS; i++) {
+		for (i = 0 ; i < mc_priv->num_ctrl; i++) {
 			if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONTROLLER], mc_priv)) {
 				adec_data = mc_priv->adec + ADEC_NUM * i;
 				handle_error(mc_priv, &mc_priv->stat, i, adec_data);
@@ -657,7 +659,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 		p = &mc_priv->stat;
 		memset(p, 0, sizeof(struct ecc_status));
 		p->error_type = MC5_ERR_TYPE_UE;
-		for (i = 0 ; i < NUM_CONTROLLERS; i++) {
+		for (i = 0 ; i < mc_priv->num_ctrl; i++) {
 			if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONTROLLER], mc_priv)) {
 				adec_data = mc_priv->adec + ADEC_NUM * i;
 				handle_error(mc_priv, &mc_priv->stat, i, adec_data);
@@ -775,38 +777,46 @@ static void remove_one_mc(struct mc_priv *priv, int i)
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
@@ -847,7 +857,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	}
 
 	priv->mci[i] = mci;
-	priv->dwidth = dt;
+	priv->dwidth = dtype;
 
 	platform_set_drvdata(pdev, priv);
 
@@ -867,7 +877,7 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
 {
 	int rc, i;
 
-	for (i = 0; i < NUM_CONTROLLERS; i++) {
+	for (i = 0; i < priv->num_ctrl; i++) {
 		rc = init_one_mc(priv, pdev, i);
 		if (rc) {
 			while (i--)
@@ -881,15 +891,16 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
 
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
@@ -928,6 +939,19 @@ static int mc_probe(struct platform_device *pdev)
 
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

