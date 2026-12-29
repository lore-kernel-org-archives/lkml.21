Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798530223;
	b=Y4QO65mfmUR2bM7S+tHcBCJqOkqCTdsF+96qIQKWmKOdNtYV89+7rZTWKQZRMamSTj9a
	 clY4aIjeNxWqgMfMM6BXF3hYKNwL9bPv/y0pTTLZG520S1SaI6Ir4I5woI20dbptGvtbP
	 v3mzHnZvRbh1mOACcyP1JOPz4TI1KcmFCHzgw15deyNlmCBM2RxhIPopv/5As5f1/noVr
	 jq+z1SgBOP2BHfnnUU4KNYub6qXytu4SviP/vkjqx8GCwYmkfkFiu9kNS6AaYTmlU4ObE
	 SgzldGPpP8RC+X1YudHTF/NnJWhAx1TYEvNB421YJR7icupkn3FUTXG5XnAXOiDnkqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530223;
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
	bh=2YSqXzoPoMI5/e+My7gxfXEE3NAICZCuDKn60u1MVok=;
	b=euHR8J9ZJvi8km5Wh/no7VbIelZNtXIeDR1Gf3pvmL/lEIhCib84ZeIZR7sGyW0LT3S8
	 v2tG15l+Mb6lNljRVid57MiKx4ffnIm8/vStR+2vN0g0+CtroIfl1cHMUdGOk4I+KiQuL
	 DGF5OVL/w+UmZeL7US4/NE4dP0huBZubFd9bzVC6flbAFsvhB4gtkgO7ZqkUvHsv8mI1B
	 S0sLxYCo6P75p6r/iRjYcZ16uXtKcZ3R1JrI2dKUGo6qP2q1xHDGXrd9yuZEhMWgIrJ1D
	 Ge+z9ONml8Api2Obzt66dWvAr4yXnWYuz8CMhOUCixqI10YwUH2dp3VvUbrEHFzEgYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xKHdpK3w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.38
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013038.outbound.protection.outlook.com [40.93.196.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77955606A335;
	Tue, 29 Dec 2026 07:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77955606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xKHdpK3w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L1OIUqXAlEF50Nyvb7XndKc7v7SwUOzEpEcYJHG5NArsxaeyz3Wun3+obFCV38TAj2N6KehbxR5OHRtSVxU+btaVbAhLxPLZdtJ9TNim7IeyjJZ9zEe2jr1B/0zffjLD/qwe+ETU2cCsn/3g1pcHSna/a2O2PABqWs5yAOFdoNAFjZdVIR6bQd7csiMo9O4jXyfu0egM6bi8v8vndeeYb2yiFvoThmd6/O7TjZeSv5f2inqiswkYWoyrVm770/2CPng9O57mQ/0xH3RItVmePN+vt55OmlgOPUl0H/7uKwxZn6tLy5ItwB5W/G8y6bVqHE+2G5P8mk4klSmOPfkhCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2YSqXzoPoMI5/e+My7gxfXEE3NAICZCuDKn60u1MVok=;
 b=u4lpRvOmqkQFsFq+q2rlVHRYWX7yuoDGoPMlILToGGguVwuKGVy52vo3W+VMMarynX2X4XQF+2G5N5u8wK2yJl1Fv9zwmVYVPH6vvmXJD3qeFvytWTaMtFcgmXbNAer2LcKtOAfKMPrshmtgykHlRYZzgqNFYtyFguNMCcDssjWfUEB2sqjW+ul5L8z0Qoze+jDlChCV8uT1gOIu6nMVeyNHrOPN1Dbia3DvGEfZ+xMh8p1NjvLm4F3p6omTyXFo4vZMfgzCIElTF4JPKARaEBAnd6Xky8kyHpFMd7PmIE2VGsjSH1Mctp0AW4+50HM61TPYPUI7R3tpI/ejp7khwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2YSqXzoPoMI5/e+My7gxfXEE3NAICZCuDKn60u1MVok=;
 b=xKHdpK3wemH+MEEZ34dRaoXaSDoNVBRi0zCPxYpalgK0FXhRK7udrzRVP2wgBceW+nxPMH+li9+Wmbsf1FKfcRYZO95xIiN7A1jNfgwVbNLJ8cnAUKcbdZqA3eS9Yfkmtfb4ioRhXNFwL2MAm1puFx1IDrBZOCklbC01aW26+WY=
Received: from CH0PR04CA0053.namprd04.prod.outlook.com (2603:10b6:610:77::28)
 by IA1PR12MB7495.namprd12.prod.outlook.com (2603:10b6:208:419::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 07:43:35 +0000
Received: from CH7PEPF00000018.namprd21.prod.outlook.com
 (2603:10b6:610:77:cafe::55) by CH0PR04CA0053.outlook.office365.com
 (2603:10b6:610:77::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 07:43:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH7PEPF00000018.mail.protection.outlook.com (10.167.244.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Tue, 29 Dec 2026 07:43:35 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 01:43:35 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 23:43:34 -0800
Received: from xhdlc190484.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 29 Dec 2026 01:43:31 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v7 1/6] EDAC/versalnet: Fix NULL pointer dereference in mc_remove()
Date: Tue, 29 Dec 2026 13:12:42 +0530
Message-ID: <20261229074327.1526185-2-shubhrajyoti.datta@amd.com>
X-Mailer: git-send-email 2.44.4
In-Reply-To: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
References: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF00000018:EE_|IA1PR12MB7495:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e90add4-04e4-4774-e740-08df657f7204
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|82310400026|36860700016|23010399003|1800799024|5023799004|11063799006|56012099006|261009223027099003|6133799003|22082099003|18002099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|261022113327099003|261022075727099003|261021121427099003|261021123027099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	9LYe/S7nd5NLPbCmS+oc9yUusuoXB11iGX5qkCUIZH8kgQMV0+SxFcgbZQLa0D8L+h9/VM7Wl+2046O7hXDN/nMxONUz97F8K27ur12RQwkMWnA91ig7TQ5oID/yhrs8ZqLKQ+f1g7rnH4YgCPr8YtYuHiqjcpS0V+L8ocCyxFRfjruOdTMjcNJoxXirp7KCurB/qu/dR/raOLHYMXPk0sYnzSV/Ufz+mfBarwCMcrIzcGDaAUHQ39HLeHmZaHzEshp5KoWPozhcxhIE8HAadTZ6G7Pg//SQb+ZLhS+gEZsuPmyc4lJcWX5WzWbqsp5dA5To6cYgSg+LkyM9HU4NGFDhViA3HdIrz1/Pxn9n/x6SM5WDJO2rP29OCDNek7WRLZyri4dLwsfE5tdkujIWxxVLbUPfXStkFQ92fX6LLTZhQQ64hXD26eaG2HOQWwcv3HnzGGdg/O9Y0KifcMnxAFheCc3dSebm+qbF2m4NVN3/qvtUuDUb+Xu+ADckIrKLUTKSI30C8KnitaAWV1d1zSK9mmW4pRXizPfv0CMbKJSgarZ3zG5rew5BomgEoe8Yro2lAHgnD5MJe09bUs89F2YFjtN/WBnI4YmuWzpwGk6Zmo+lFMQjn50JJ0B8/Mc5N3xlSWSrLydZMyy2F1hNKA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261022113327099003)(261022075727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xYqTqtPf+D/e4l4SNYJ9NaVu0RqoD4AynXf6kpLoqAfT78T9/WfIwzgvr3gHo6jrtDjTytL01hxoQpt/ZbBgrZfkQcy4xG+e9f1KjkusTp/Kjh+H1AsN981R3r63dUZaU5jUMqfSJMLsFggykaE8h6fE0KBU8446HqDJd+UpxRf+ptcrC8atySjoOyXz0NpqXusJYug0UZWsPnmlG4NJsptyJ0YZ9f3hUfA1ScNdedixuL4CDFsBm4qhAmWzbsSvVUAPwaKzxhf6SxE7feQyGa1bDv6sEq0+VsxeoMvKFL31Dcvv114Kugj+DGavq9Or8o88zsFBM9DbVKww/KoE6yHC/WZHIGc0xAWCeOhi7G6qHrdywTYTn409mWI7f9eTeBFpH3XZB3nEhZUy+th3SRhNKNPeEMc2gpk5QNJXhPV0nk41ii7MKJEyQF0vaC/r
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:43:35.7792
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e90add4-04e4-4774-e740-08df657f7204
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000018.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7495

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

(no changes since v6)

Changes in v6:
Add reviewed by tag
Reordered from 3/7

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
2.44.4

