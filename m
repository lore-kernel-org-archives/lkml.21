Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796734007;
	b=Dk92Z/30YYytxbuTywTpoI4ThDPHCgK1PQkci1YhBjtG7KSMTsZpkWCc4o3qy294SVWT
	 3KFrA2H46UbDxOnFQU4668GLsQSTuWGqZdNifsimwaFVd1SjJzreClejt7Uca0nULiF5J
	 woDO0/PDWhRRjJf7Vkqn7TgmH9dBM6ZpAvNSURLNBusV4J+Guxk/Owsx+gDbdcl+8ebnd
	 0tQcQ33XdoQHC8VK7yvWpfUXekpEtUB/fVAMixrk71No+3NhlDitpkGIzVXPgQIP2qFS+
	 wkvWqS14lnCHKji3DXOocjWm3MTredCn1iS1GbRTW9eXWEyZSdw/04LdbuSRgPSVBow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734007;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=iwRnak8q0E+iPEkb09TSBlgzq58fID/5b3IwBp588C4=;
	b=0UOTR/+p+3I9MSclhfaXql28TrIvWVknI//oqDLvVCvvos540zjCz8T/qx64BvgdRsgw
	 f8M4podZkR5cVBP1VIpU7HevvuPZoBiEjTtO23O0wVkzI+8SIn8S2+HE89hTJWghZ2Vj+
	 Ege7wvUuCtrZsI2p74jrbDyF/Dwd6n4V8LQgRSVdUz5LAOvi+8Q64UIlXu5SNVs4FgHkJ
	 xbRA+dfHi5f7c7hI2RezLOzHVC6oSP8BRsz+Fa4mQpeHmzM7lToGr3NJSqVsu2UgIoNdI
	 XVinwdrd53qpUHm5jkUN7Wzs2vu3c29RJP1mLp++TSAbv1BBtFX4UOqEcdgkhxS13Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0IEeNhuA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.31
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012031.outbound.protection.outlook.com [40.107.200.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEA7606A692;
	Tue,  8 Dec 2026 12:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DEA7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0IEeNhuA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YytAJEaC86jUj6bhCAkssIgVeDWnAVBx/mE6Epq1IUdyKj2klXm4FYII3dCJsFfyNA/EqQUAIqciZeqnhe8rj1/xrZThZaLgjRB+fHTJRze14zUYiPwXrIAJ2LFWLWbjwVsiJl9jV44/HQ9/gaxzATtg+tqmFstjzbUQwl5AlsA5Dm8hAk/f34YVYXo1XkNgeZMNxsbYzmzAko7Bx0RPrSPQ7ytIjw5UY1bvlJH7urGGIMucKqt88SRQVsIHrTwlU6L9BgV36I9vvLPsXe2OymVQEia8gE2tmfcDDQYvmWPLZzYfopamjYZ2pPeLRufCeDPntCrsQnpkI6Cgr2IAMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iwRnak8q0E+iPEkb09TSBlgzq58fID/5b3IwBp588C4=;
 b=o13Mf1VJnRalpRgBLQfRZyqfk9B8K3yVAZ+nLL+vofnV3KN46RLkLKuEA2BvANsk4czrzQV3IF+3Zp8AtpD20wjs/XXSXaGGNNr9wf/H+rxbWtx1GBpgHxwFsxaesFg3cQSsUIxuBg/yr3cKj++5NVtnnQlnGq2Duewz1MH7AmN/jjOaaK7l2kRfFxNxEHkTveTDP7xEDw9+RGN4R4UguKvA5yQccHwH97Osv8OpQIMWthzT+PsmU9IhFM34bb9Omp/0g0BgHqJkarqLbELuykTGDjBnZF2L7yoahi2wWJJT+ehuLpPXf3T3kHujxnIZ/DW6HBBh19BhwVtDYBK70g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iwRnak8q0E+iPEkb09TSBlgzq58fID/5b3IwBp588C4=;
 b=0IEeNhuAwsJeD11UrQDd1IcPg4GNp7EJvbQ2z5oTmLw2Jn+cJmsH4V/ZIBEPMQgQAia6pLqtL3o2CqGb5clWwsqiOgTjwyIxyC7fpMZSgZNigixroJpb4x2yhrjNQORiFDVvli/1SEqVAfV7WroWw8y7jYtt4C/1ADpkFCss1Pk=
Received: from CH0PR03CA0280.namprd03.prod.outlook.com (2603:10b6:610:e6::15)
 by BL1PR12MB5707.namprd12.prod.outlook.com (2603:10b6:208:386::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 12:46:35 +0000
Received: from DS8PEPF000000E3.namprd05.prod.outlook.com
 (2603:10b6:610:e6:cafe::9f) by CH0PR03CA0280.outlook.office365.com
 (2603:10b6:610:e6::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 12:46:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS8PEPF000000E3.mail.protection.outlook.com (10.167.23.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 12:46:34 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 06:46:33 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 06:46:31 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <shubhrajyoti.datta@gmail.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <haydenrinn@microsoft.com>, Shubhrajyoti Datta
	<shubhrajyoti.datta@amd.com>
Subject: [PATCH v4 2/7] EDAC/versalnet: Fix NULL pointer dereference in mc_remove()
Date: Tue, 8 Dec 2026 18:15:15 +0530
Message-ID: <20261208124624.460000-3-shubhrajyoti.datta@amd.com>
X-Mailer: git-send-email 2.44.4
In-Reply-To: <20261208124624.460000-1-shubhrajyoti.datta@amd.com>
References: <20261208124624.460000-1-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E3:EE_|BL1PR12MB5707:EE_
X-MS-Office365-Filtering-Correlation-Id: 6af43ac8-9575-4f8f-dc93-08df55294ad8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|5023799004|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022075727099003|261021123027099003|261022113327099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rmKUL9CIz7OwYizscwHN3vFoY241nETRNC4ZJ/TYGtgb8h8LxDbHaLaU0o3HE2pPAU7JnFPeWVZ3KiuvOYrIYVKTn5qD0R7cHxjbhLd5glxBUvbuwo5SwbekbOjClf/AZM0Dgp7MW+2/t4n/aVpyIzghK40qFkosmBgoVTbAdYLCZT0Ot+PvcfEfKEYq0ZFqHLrTPNeb4scub15z/QDVIuY6sg62l433FSvO592pG/PUDkUwo8qL1AGJuQp6x/Au1zqizGBJ1tFIY7iLPOrv88j9tHYAwgqsfzAXQ6yHgdNapz6UjohjEXSMkZ8xM0FnFSHTHGVFcJd4PSi+UznV3Rv2I68U8SbFYSedx3TgZkZq9dPHa3UYu02T2o7cuZ1TH6FOTRexR9iVvwDK7GYRHoSj494sEAoUmKiDFoORR1C/0doSYE9/s+z53z+7Gvjq3B1F3I8OVz+8htTDV+aYzYTWp5UDE9Iymg9seeNXiEawD5XI5ca4DLcWOQVZEdBEJp1+xZDdlgBKGQXkb5BAfmBW7h2xFPo3h03Wi3t/0VcwZg/1CklDXGj2a6OM4zYD9k3kjXuUOrP+JkJhLk1vdyHloVXAkpiD1BYmrTUVZlZD7HF2SWUrPzUfqbqIQcAnGtnZwyB6grr/oU+nyqAhFQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(5023799004)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022113327099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rmbivrvvBvZs2oXQVp1rQ8lNsHkmmDuseyV23KDHRVWUkuLiWds4B6gdjn2V+DWXwkzir5HdWKP4Ng4dw/7/xTLJqA43GAYfbXeXlNiheWuNAYjZIDt7HIxt90acPlYPFoFBykgQv05faLcp7sPlEfCho05Tyygc/R0CjOLcpph9l/Nb3Z/xOoV7Mfn6yEY2F0AkVuCMzdVj169EYLlLFr98B6MPr7kJheP/ke77QtRpx0BL0Ml1t1VBuevzn3qAXa4DU+VdUBJoOGKfxYY8ulRZt4LEhX2Y/t/6ij2ciWkGdX5MLHxJNRYXbS1AWGiM8b/D5TuMo2KahL4Kd08eHoPTWZVx/a9U7/9VNWKljVOdksPw4mqSdpK5pPNX07LKHC9qXCPDB6riTcsvnPUdXnzEmjPcLInz12e9KC1wiHUTp8AZ6DWElJsbWFfbszbf
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:46:34.6843
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6af43ac8-9575-4f8f-dc93-08df55294ad8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5707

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

Changes in v4:
Remove a comment as we are not registering only one controller
Update the commit message
Reorder to 2/7 from 6/7 as it is a standalone fix.
Sashiko warns about the 
"Would CE and UE reports from an enabled controller with a higher index
be silently dropped?"
This is a false as Vivado ensures the contiguous enabled controllers

Changes in v3:
Update the commit message
update the numctrl check
implement get_dtype

Changes in v2:
Adding the device tree parameter was suggested in the review in v1
https://lore.kernel.org/all/34ffba5a-8e9a-49b9-9e36-c31d0e4369f8@amd.com/

 drivers/edac/versalnet_edac.c | 67 +++++++++++++++++++++++------------
 1 file changed, 45 insertions(+), 22 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 6965c7bdc919..6ead249025b3 100644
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
@@ -652,7 +654,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 		p = &mc_priv->stat;
 		memset(p, 0, sizeof(struct ecc_status));
 		p->error_type = MC5_ERR_TYPE_CE;
-		for (i = 0 ; i < NUM_CONTROLLERS; i++) {
+		for (i = 0 ; i < mc_priv->num_ctrl; i++) {
 			if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONTROLLER], mc_priv)) {
 				adec_data = mc_priv->adec + ADEC_NUM * i;
 				handle_error(mc_priv, &mc_priv->stat, i, adec_data);
@@ -663,7 +665,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 		p = &mc_priv->stat;
 		memset(p, 0, sizeof(struct ecc_status));
 		p->error_type = MC5_ERR_TYPE_UE;
-		for (i = 0 ; i < NUM_CONTROLLERS; i++) {
+		for (i = 0 ; i < mc_priv->num_ctrl; i++) {
 			if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONTROLLER], mc_priv)) {
 				adec_data = mc_priv->adec + ADEC_NUM * i;
 				handle_error(mc_priv, &mc_priv->stat, i, adec_data);
@@ -781,38 +783,46 @@ static void remove_one_mc(struct mc_priv *priv, int i)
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
+	u32 dwidth, config;
+	enum dev_type dtype;
 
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
+	struct device *dev;
+	enum dev_type dt;
+	int rc;
+
+	config = priv->adec[CONF + i * ADEC_NUM];
+	num_chans = FIELD_GET(MC5_NUM_CHANS_MASK, config);
+	rank = 1 << FIELD_GET(MC5_RANK_MASK, config);
+
+	dt = get_dtype(priv, i);
 
-	/* Find the first enabled device and register that one. */
 	layers[0].type = EDAC_MC_LAYER_CHIP_SELECT;
 	layers[0].size = rank;
 	layers[0].is_virt_csrow = true;
@@ -873,7 +883,7 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
 {
 	int rc, i;
 
-	for (i = 0; i < NUM_CONTROLLERS; i++) {
+	for (i = 0; i < priv->num_ctrl; i++) {
 		rc = init_one_mc(priv, pdev, i);
 		if (rc) {
 			while (i--)
@@ -887,7 +897,7 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
 
 static void remove_versalnet(struct mc_priv *priv)
 {
-	for (int i = 0; i < NUM_CONTROLLERS; i++)
+	for (int i = 0; i < priv->num_ctrl; i++)
 		remove_one_mc(priv, i);
 }
 
@@ -895,7 +905,8 @@ static int mc_probe(struct platform_device *pdev)
 {
 	struct mc_priv *priv;
 	struct rproc *rp;
-	int rc;
+	enum dev_type dt;
+	int rc, i;
 
 	struct device_node *r5_core_node __free(device_node) =
 		of_parse_phandle(pdev->dev.of_node, "amd,rproc", 0);
@@ -934,6 +945,18 @@ static int mc_probe(struct platform_device *pdev)
 
 	priv->mcdi->r5_rproc = rp;
 
+	for (i = 0; i < NUM_CONTROLLERS; i++) {
+		dt = get_dtype(priv, i);
+		if (dt != DEV_UNKNOWN)
+			priv->num_ctrl++;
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

