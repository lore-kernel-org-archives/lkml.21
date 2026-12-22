Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797900880;
	b=0eePcCcr8DbrmJFB6ER7mHUjko0NVSy7j0OH4D4Yo/1CHW5DR2UvECKKtfOPb3k/KPhE
	 yiC1Dyj2bAWUZ3v2G0df/mR8IM/wrlIOZyP4OkQer6mUHZDgi52xYrvCnqMwTeuoYxdns
	 m1uePnlv3ZRzgBJO04jI8Y6T2zVPqwY9pt81oOJ0NrJNBOQlYd79Z1jULXM9Z7g1Bie3Y
	 sh630vkEXCCjpBWXWOkExtFxdpRpykMalfdA4YdIIGu4tzXhLFaVh4nfCbTe+7chAUcM7
	 BGoe9LuZyLkzq4VFPP1bovCMk/wh0KV8yzIrnD5VxSMJPZ8hgQrkEhgF/hivT5Po8Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900880;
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
	bh=UXPAwUYET7HXdfm9DdWa0qO920dOenSd+76FV6qY0f4=;
	b=YG94u+edmQCN89ZSR35bU4mzR6SqS6xZt/b9LDOsY3kce13LBbDCfi8knYfVhCGRamkn
	 wPWy9L0xgL1e+nDeiiFeBjhVuKvRT3yKF5ClUghYasANmTDhI80XfNbUCSbw0+zO9bPQF
	 uR+QgsxqnZnVfKEuJveOEIluLqIKSk15wjcZn5DTOcGEBImvyCx+wwEjS87xfpZJzGNTl
	 AUmSW/UlwA/PLRytN2/YdNq8OGXtwUapEmRw37PWfah6YoAvhm1raZXCVIWAtQzq22fnv
	 K8CaR2SfKvrOC43Lh38q6qdtv1CbgMZymIPu3AL3TNmreTAyIev+rKKHsLqtX2CxKQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nK94ckGh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.12
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011012.outbound.protection.outlook.com [40.93.194.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6452606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6452606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nK94ckGh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PwoorGOQXGHVZWxnHXZBMTtX7rYafeACm6VtWSf3Mffym5Wdh8vuur4+qmRHaJ/JvxeQDSZdbJqTxgP/ZPtmfp1J248AGglt2tBgD99J1iZqV6D+vmD2kH8HZWWLueT/cZQAZlB1MpURutdwfGQoma6dX0uyC4kb26I5HCDBhtutKowXWcxKVu5VwU/oVbOZXZEuF1txtDTrYM2O6cYKtAl/mZwnZPIN7o3fZ272VZbHArEULYh2D3SHieOyxKLYCn1+DJ+wBsE/bxrA1lbbbIO58v1noh/1UW+Yjt9oS3S0rD4OwqymxNizq1btgDhlR7Cm8wFPjqQClREo4MVb6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UXPAwUYET7HXdfm9DdWa0qO920dOenSd+76FV6qY0f4=;
 b=ZhAyrrvJFfrXRoDvvOuoaYN8Bx9YT7cf5+Zcy/g/vuK9yXsNio0GQ2CVY3z8gU+Cq3L/mSuIwNSGSC0P59G6ls39irUl2tJ8U6mlvkVq3HL217+PPOaoE9+6qsUm2hQv2VmxvaQWVL0DcxzWzwXVc2NJHkUpq+CWBHXVnGeAqgEmuhAD/jzbb4oGaoUo8mxIIu9W9PT8hISAZKgULZXiBRLIJghjbJ5WPcMF95rRXA4ag2BZtCj8L9yi/6Kx4DnuGCvgF/Sk0sx519yTHP1TW4+VoutlV03ISgQucCI4o9pxBU4EYs0AMVI07djm3TP8yZNfv6DUU0msTPYygvmXKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=quicinc.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UXPAwUYET7HXdfm9DdWa0qO920dOenSd+76FV6qY0f4=;
 b=nK94ckGhd2qYFJ34vRmEFf8KItCo8vKJQGsv2Dk0M/lGx2b2/DY/fRKFr3t3a0ZApDhDT8viiAiASZfpgKEViirVCD4HZJ6wYDBiaCEmSCTu9GRm+kWZjpqpoeq8Ka5NzcUOCMgS8xcb+Qv+F+kIPA0MmufeqS6ux/EhEohO56M=
Received: from BN9PR03CA0545.namprd03.prod.outlook.com (2603:10b6:408:138::10)
 by DS0PR12MB503760.namprd12.prod.outlook.com (2603:10b6:8:4ec::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 00:54:35 +0000
Received: from BN6PEPF00000076.namprd03.prod.outlook.com
 (2603:10b6:408:138:cafe::14) by BN9PR03CA0545.outlook.office365.com
 (2603:10b6:408:138::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 22 Dec 2026 00:54:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN6PEPF00000076.mail.protection.outlook.com (10.167.248.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 00:54:35 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 18:54:32 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 16:54:32 -0800
Received: from xsjdavidzha51.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 21 Dec 2026 18:54:31 -0600
From: David Zhang <yidong.zhang@amd.com>
To: <quic_jhugo@quicinc.com>, <karol.wachowski@linux.intel.com>,
	<max.zhen@amd.com>, <lizhi.hou@amd.com>, <ogabbay@kernel.org>,
	<dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
CC: Nishad Saraf <nishad.saraf@amd.com>, <sonal.santan@amd.com>,
	<mario.limonciello@amd.com>, <soham.donwalkar@amd.com>, David Zhang
	<yidong.zhang@amd.com>
Subject: [PATCH v2] accel/amdxdna: Use correct dpm_clk_tbl layout on AIE4
Date: Mon, 21 Dec 2026 16:54:21 -0800
Message-ID: <20261222005430.83754-1-yidong.zhang@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <yidong.zhang@amd.com>
References: <yidong.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN6PEPF00000076:EE_|DS0PR12MB503760:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f495f29-1c09-41d1-b055-08df5fc625cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	DwffYCwVHUGApnPqWMuFcZp7/H6Ly+rXDjUL0Ol6pGvtKZ9IETqHAMo2TOGr1R6czHOPR6ndhiXzxWnlRn1gZzjX3yrvgPPHQXhsMhpjz72Hp6Oke7h+X4mTDuah5uZ+6Fs7eg00XkNfIggPTXu9n4PhpC3koujE0YhvAfIaxXISd4uKeVJllZRqm5U7FtkH0m25lBG/IKVW5nkVPzP556V4aHiT2nw+4OZZTyyMXuNBUfrxNT9uVFTIL0zopg910b15jCzxCS4OzEbC5KgRBhgjPxlL/2Z3NJ0CGIL+KbDJBtG5EYOLYta1o1RzxtTjX9v0TWNc5Ek70i68BAm0KCikydqDauBev70Gdql8h+L0+ZjFfTxufNospa8V1YohK0kZFSyyPX2XUZuX6MYST85oFond11GOCldy0nnIyWpsx1z6HUJqrHYq81bq1yqQg9G1JxNFmWe8oRXKbaIAIhf7sgZq6pjUmAIjbffnIi5EQaT/duHpRoT3ZcvEmQ0pZag+ck5RYAzlE0GlLsPSV9sZyqdOlX1wtxC6wuUGJRYFbutCuLA9I7rBH0NT/BFS8WRppUbJ1RxdQ4WTJJyNDWU78TpSMznHCIZLjt+licFlKRdcf5+AS+9WsWdmow20AXTStVefVS4QijUVH0wpEZVnbSW6NzQChnhGaefa8LP64aX12ZNBrncnNd1MqWSfuXd8Lf07xzGW2K25o6JVKg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	s4zc8KEiX6t3AYY6t/eby/QJ/zkeLmJZp1Y0aG5AmU3xdbNs/qBji9kyx2ok1FKs3+z0HKAD+VwDIptDWDHoCukjKd68spG6fk1m5aG1HexQgrS6k+AGob8CqjeEvjD6jFOm/UV6BrWgbAtMu8frTn4VuZ7THsWFsJTGkcoEEvJrTnPX1yKR8ySb/VY28YRjsc+daLqqjd3CX966YwzvfAN5TVzdB2vF+XVaOCnJYrs7cunv24nOImGUHrDQ/cyECxT9dqurxv+uRHLKEq7DcKOR7kD451HCE5qE8GCGhayUdJxc6dUmcS1t4k9ndVYgTKWLY3PuSHr43zrRj4IfiXp+ykHkGf+SjCcc6L/u7WWtn+gUVyKzwTvTnRC/jvitFB66c4vkpTjnwSQEjyn0hPKwf65qBqYhpV3s2am9aO9kCF1nKynbVO0pTJgtxXai
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 00:54:35.1999
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f495f29-1c09-41d1-b055-08df5fc625cf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN6PEPF00000076.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB503760

From: Nishad Saraf <nishad.saraf@amd.com>

Use dpm_clk_tbl[] on AIE4 as on AIE2:

          .hclk        .npuclk
  AIE2    AIE clock    MP-NPU clock
  AIE4    AIE clock    MP-NPU clock

Fixes: 0cd98e7c8fa0 ("accel/amdxdna: Add clock, DPM frequency, and resource info queries for AIE4")
Signed-off-by: Nishad Saraf <nishad.saraf@amd.com>
Signed-off-by: David Zhang <yidong.zhang@amd.com>
---
v2:
- Drop the clock name rename in aie4_query_clock_metadata(); keep the
  userspace-visible names consistent with AIE2 and the UAPI doc.

 drivers/accel/amdxdna/aie4_message.c |  4 ++--
 drivers/accel/amdxdna/aie4_pci.c     |  2 +-
 drivers/accel/amdxdna/npu3_regs.c    | 18 +++++++++---------
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/accel/amdxdna/aie4_message.c b/drivers/accel/amdxdna/aie4_message.c
index cb3135789398..1cecd8a7b6f3 100644
--- a/drivers/accel/amdxdna/aie4_message.c
+++ b/drivers/accel/amdxdna/aie4_message.c
@@ -213,10 +213,10 @@ int aie4_init_dpm_freq_table(struct amdxdna_dev_hdl *ndev)
 
 	memset(ndev->dpm_clk_tbl, 0, sizeof(ndev->dpm_clk_tbl));
 	for (i = 0; i < aie_levels; i++)
-		ndev->dpm_clk_tbl[i].npuclk = resp.aieclk_table.values[i];
+		ndev->dpm_clk_tbl[i].hclk = resp.aieclk_table.values[i];
 
 	for (i = 0; i < npu_levels; i++)
-		ndev->dpm_clk_tbl[i].hclk = resp.npuhclk_table.values[i];
+		ndev->dpm_clk_tbl[i].npuclk = resp.npuhclk_table.values[i];
 
 	ndev->max_aieclk_level = aie_levels - 1;
 	ndev->max_npuhclk_level = npu_levels - 1;
diff --git a/drivers/accel/amdxdna/aie4_pci.c b/drivers/accel/amdxdna/aie4_pci.c
index 3222cc8b9255..571d2ba5f0f5 100644
--- a/drivers/accel/amdxdna/aie4_pci.c
+++ b/drivers/accel/amdxdna/aie4_pci.c
@@ -914,7 +914,7 @@ static int aie4_query_resource_info(struct amdxdna_client *client,
 	ndev = xdna->dev_handle;
 
 	aie_update_counters(ndev);
-	res_info.npu_clk_max = ndev->dpm_clk_tbl[ndev->max_npuhclk_level].hclk;
+	res_info.npu_clk_max = ndev->dpm_clk_tbl[ndev->max_aieclk_level].hclk;
 	res_info.npu_tops_max = ndev->aie.max_tops;
 	res_info.npu_tops_curr = ndev->aie.curr_tops;
 	/* Context accounting is populated in later patches in the series. */
diff --git a/drivers/accel/amdxdna/npu3_regs.c b/drivers/accel/amdxdna/npu3_regs.c
index 4d38aeaea6d0..0cae94b25db8 100644
--- a/drivers/accel/amdxdna/npu3_regs.c
+++ b/drivers/accel/amdxdna/npu3_regs.c
@@ -51,9 +51,9 @@ static const struct amdxdna_fw_feature_tbl npu3_cert_feature_table[] = {
 
 static const struct dpm_clk_freq npu3_dpm_clk_table[] = {
 	{  400,  400 },
-	{  960,  576 },
-	{ 1108,  576 },
-	{ 1200,  847 },
+	{  576,  960 },
+	{  576, 1108 },
+	{  847, 1200 },
 	{ 1200, 1200 },
 	{ 1200, 1200 },
 	{ 1200, 1200 },
@@ -75,9 +75,9 @@ static int npu3_set_dpm(struct aie_device *aie, u32 dpm_level)
 	aie_lvl = min(dpm_level, ndev->max_aieclk_level);
 	npu_lvl = min(dpm_level, ndev->max_npuhclk_level);
 
-	aie->npuclk_freq = ndev->dpm_clk_tbl[aie_lvl].npuclk;
-	aie->hclk_freq = ndev->dpm_clk_tbl[npu_lvl].hclk;
-	aie->max_tops = NPU3_DPM_TOPS(ndev, ndev->dpm_clk_tbl[ndev->max_npuhclk_level].hclk);
+	aie->npuclk_freq = ndev->dpm_clk_tbl[npu_lvl].npuclk;
+	aie->hclk_freq = ndev->dpm_clk_tbl[aie_lvl].hclk;
+	aie->max_tops = NPU3_DPM_TOPS(ndev, ndev->dpm_clk_tbl[ndev->max_aieclk_level].hclk);
 	aie->curr_tops = NPU3_DPM_TOPS(ndev, aie->hclk_freq);
 
 	XDNA_DBG(aie->xdna, "MP-NPU clock %d, H clock %d\n",
@@ -107,10 +107,10 @@ static int npu3_update_counters(struct aie_device *aie)
 		return -EINVAL;
 	}
 
-	aie->npuclk_freq = ndev->dpm_clk_tbl[aieclk_level].npuclk;
-	aie->hclk_freq = ndev->dpm_clk_tbl[npuhclk_level].hclk;
+	aie->npuclk_freq = ndev->dpm_clk_tbl[npuhclk_level].npuclk;
+	aie->hclk_freq = ndev->dpm_clk_tbl[aieclk_level].hclk;
 	aie->max_tops = NPU3_DPM_TOPS(ndev,
-				      ndev->dpm_clk_tbl[ndev->max_npuhclk_level].hclk);
+				      ndev->dpm_clk_tbl[ndev->max_aieclk_level].hclk);
 	aie->curr_tops = NPU3_DPM_TOPS(ndev, aie->hclk_freq);
 
 	return 0;
-- 
2.53.0

