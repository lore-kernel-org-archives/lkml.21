Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796991005;
	b=MttIwEQAw6Zw4y7PIvtdF2FrF/IM9GEWHXt5eGj+MaISiuZKdgYFuAw9mHvumFRXk2Fm
	 C/ZXaa7IqtyPXD+aMvFfWknADuxrfN+w1X5KlB+RlsRuXxFE72EtpxQqj1IIOODT/bhDQ
	 a+aFnz2ZxDxjcJ11P8rADtWK45P90BfrN6hRusvvmmJaTYgAHLDlZo2/NDmclIuN/H0s0
	 dQAe+nbAIsxrp5PCzw5zU4LMCHorMLPuwp8+EnzNTDwLbf95ERQtHqi4gWW3rMTcfYD61
	 0RdJySzTiR9c5rkcfWhL3nTcJbEFCa2icIdkLzTLz6CYGVHKpqboeo4ikQGtQdcXwOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991005;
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
	bh=rZFBTOTtv69rU4l7UsTrBf22D/ueiwc3iwYMwnWAv4Y=;
	b=kVtUfsKJvW2KtGjVlv5tKbmcVlJkaQ0VGHzB5hwtdbOUrtPbT6I2blaFnHWFGUlwRN/3
	 yalCpUC0tYynVhvcQh3HR/Eyg3CKWUW6Lfni4/qkWZNBuzGP/CzQVoPPRhv5XBlx043lO
	 V+54cpw3GRy1dPmg3+2f3AAC1aUrf7NgJogvqBK3lrrd1DaPohFPN5Er8zbZ/gH3pWyTC
	 5mviiRAtYXd3Wuz2esmvz824/o2G19dJ4Ly6vvWGgVk73bUg1HCIiKjCrNVnCDHNEvlmQ
	 tWrVXnqx7h9t5ENSjor82W7hmK60/VCExwvO0apDDXFGpcQ6Tqi0Y2LLlkr5XufjMzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kMTbQJfK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.28
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013028.outbound.protection.outlook.com [40.93.201.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157F2606A31A;
	Fri, 11 Dec 2026 12:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 157F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kMTbQJfK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HtdC+H1qoAlHOQoFEaANmerNmpr64F3C1xYTStLbUgH2YD8oH4cA2NXD1F7uYevcpxz5qIqALBfs8BewKs4lV+sLTpJysYMoXhPPg5jlRs14B36vMjNt7JqutANni6D6pzxoa0swaNJPuPrf9ZKk/aiRbZwZ43V9VCH/pqoif8Yw4WvY5lG9xJCxErWe/WBLZgP7ahKVoMwbaaNC8OVXaQvB8laYvwo3b8ZrpnwKhT/WEo8jn31kABh3wOVk7dYOUjxlGvU0BxgOLx3ZtkwaOmEwKw5CLbrWLCLHGSpL0lzHQ6Mdz4ElWAiCWUlSXKCPHFv8KKVRNU6wH7UcfA6sJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rZFBTOTtv69rU4l7UsTrBf22D/ueiwc3iwYMwnWAv4Y=;
 b=sXp7cPjBzpgHu73e/6aQudyWfbKmSaT5Bnerw4TynXSvT0XSKAkx87ecEpglgdd2nFvvMPMpKs9msizRaaBbpA4+R0o8PfK6l2NK1GGQhfzX6oa4rgmzCRRgiIHsWw6JR8l6DcpIHsCVytJdG3nx7GlZJLnfgEjhZgd2ixiW/t4pu1t5nV0WuNU3PEtA3AkHHtQUrMFuM29ODYGzcFeat4BbnVp1gVgCgi7dbgfl4C4nt1rbOgdLvue8QxOVBS6cvGIWmAzbZk+q6Xj492vY0v6qI0iUKIWCh21swqJWaY6I3G1hpCFLgl0OzTMB/WEJB91T7OmcmuQfcYAgFXNhVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rZFBTOTtv69rU4l7UsTrBf22D/ueiwc3iwYMwnWAv4Y=;
 b=kMTbQJfKw/wOb+/hJDQD0EkNqq1AH1bfbN8GTm0rG7blZck9REUIwYzCcDSpRh247eVbRLty3HYaBPuurNX8M57ENIIAJHoe9zLrCTKSWmYDXYokU46hq9IAvGH9d9jvEC3hxhCjLOP3HXw/M7xK8fyfiQpMFSZG93qe0ZRK2p8=
Received: from BL0PR01CA0036.prod.exchangelabs.com (2603:10b6:208:71::23) by
 LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:09:58 +0000
Received: from MN7PEPF0000014F.namprd04.prod.outlook.com
 (2603:10b6:208:71:cafe::3b) by BL0PR01CA0036.outlook.office365.com
 (2603:10b6:208:71::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 12:09:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MN7PEPF0000014F.mail.protection.outlook.com (10.167.254.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 12:09:58 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 06:09:44 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 06:09:43 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 06:09:40 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<michal.simek@amd.com>, Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Borislav Petkov
	<bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>
Subject: [PATCH v5 1/7] EDAC/versalnet: Guard against NULL drvdata in rpmsg_cb()
Date: Fri, 11 Dec 2026 17:38:07 +0530
Message-ID: <20261211120936.1762656-2-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014F:EE_|LV8PR12MB9358:EE_
X-MS-Office365-Filtering-Correlation-Id: 2341b801-d0ea-4bac-11d2-08df577fad2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261022113327099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	v4lYDh/xgsf5WW0QK9WDv//CnGKKThQE2nH3gMyIS2qzD6hh2evvdfsQ4lgqhNAO4TzZpFcHXnVL9mcLtKRgqYowsdWFEACxqHgFkP4Ht680R+EoDkJXoUE739V2sLkKKZR16PIfO2kDHAQt1jjG1h2CUYK/im6aGBgzz/hZbzL+KiCrN9q8EgIDIMvQ0u4JrtkVhvZ4wvnHftLIveLGTdW8QKnEcvzt9d4LDoFNGxInd490JntkHvQLmiKQutBJz7HzdbxEfet3q4PpRMliSHZGFcVs+ZN/KselXuUzxV0HhLuqTIwBhshsJUD43kWOlrwoe0dW80cfAPgHDVmFEo5pSe2HAMDLnUYyyhyumBJfPb+6vaRyN/prmK//dFBiAkaEzVz0o5KPteO/bB9k21q9GpZuZaaM0dp3Eh3CwLKMqIkA4/v4BGtaVmDhHtefYN3EmMiROX2On1ZzMQ0saNrfGAA4ijwa+K1rS8werRlkKNIL0c0mDUx3D79e69jp2ftigz7cDeUPZV7FsmRM5hQQc6XHaShcj9pFwhldjLqB4Q+pdfBzt3RDLSAR207/3reLc8AUyufq6RSjOL3VsA8XVUaRT/7NFjiDg8/ZGs46gEJC2cht3xN59sEPPFqaJBpxKVXqeIbGCigg31wqfutoaJccqzfBuWmhJjjvjFzzlXwjEaf1MccMmqjiDihyal7KKxWgy2ZRSdjx1Bm40g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261022113327099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UMXi1aK6V1C2lzMg/OyEpuFzrbMutkJkMTKfUONdaGQz03yoDIG+VUtaabdwxOFu1xyjOITB4Ujkld52N9FdHBwJI7ukc80YUwc+YNeN4Z4IRXOigFnOZZcunnO/pwhpP9ATbpw5LPGeqHvdmM88ts+sdINLG2xRUyv0eNVVLQ/IT8dUKbRHXRbQYU12uPxu0tbOwqKee8wM/8zgWGCt6FECd1y/qAj0gsxiO/In5bTiwgwzVcyVfcSudnXma9Y6XSCO3ic9koYvyv5pccRCq9RnH6quIMCoG51hO6k6gdj2NBFigvI9w7wv8gVKXjLPZSEaYg91sUqu8V41Mrq+5162JCusPlRN6MNRQXJmTSeC3DYNhbTP6TK7iu8d3bGTUlynk0vUJskSJTidQjv7+4V/BwfG8+mO/Di3EzGoWdWOgsk1a3vNheoQ4R+f+3MU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:09:58.7498
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2341b801-d0ea-4bac-11d2-08df577fad2e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN7PEPF0000014F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9358

The rpmsg core creates its own endpoint bound to rpmsg_cb() in
rpmsg_dev_probe(), before rpmsg_probe() runs and attaches mc_priv via
dev_set_drvdata(). A message dispatched to that endpoint in that
window would dereference a NULL mc_priv and crash.

The same race exists on the teardown side: rpmsg_dev_remove() calls
rpmsg_remove() first, which clears drvdata back to NULL, and only
destroys the core's default endpoint afterwards. A message arriving
in that window reaches rpmsg_cb() with drvdata already NULL.

Check for a NULL mc_priv in rpmsg_cb() and drop the message instead
of crashing, in either window.

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

(no changes since v4)

Changes in v4:
Reordered to 1/7 from 4/7

Changes in v3:
Add reviewed by tag

Changes in v2:
Patch addition for the rpmsg drvdata race

 drivers/edac/versalnet_edac.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 729cf66c5c79..6965c7bdc919 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -597,6 +597,12 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 	const char *err_str;
 	u32 *adec_data;
 
+	if (!mc_priv) {
+		dev_warn_ratelimited(&rpdev->dev,
+				     "Dropping rpmsg message, driver not ready or being removed\n");
+		return 0;
+	}
+
 	if (*(u8 *)data == MCDI_RESPONSE) {
 		cdx_mcdi_process_cmd(mc_priv->mcdi, (struct cdx_dword *)data, len);
 		return 0;
-- 
2.43.0

