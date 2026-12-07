Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796622256;
	b=xpDE+LWZxLrz2oZB2SNAXUMp1nVzmtr5RROqfv0E22IfVN7oQUpe841c0BrvLMLGdXIy
	 8KbjG+dQKJI2pa9PSgcdZXPs+cPr3B73+FURqKVn03qtRbqMz0RqRDYtp9boVXo9w26nx
	 gxgQrMy6FHcEPmfq4398sz5tWEmqnhKjaGwnabyJRLkUHc+qKiD2kDy13qx5NZosg3sle
	 m9OLElkMfQsregQR1VtX8qPbdzU2ZtUldfHJlocCpdBWnbxVnehsanT5tViFLCLNg7b3g
	 iDrLZaN3z66q9+WCQRybEKmZV2V+LfkDNqGU7EUuKcr2cdBDgzgBML69g2z2AIfRCyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622256;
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
	bh=Yz/qrNn0w/699GQx+LBdk2G64JSgN2DnlF6ohoMXgE0=;
	b=gkzXUDZLuXnB5QdjVdP1YaZhfQUQnNkvCFj3Jx/NGxDRCDikDwxDfsQzkdRuNTeQUVYg
	 o1iNZvbpqnPK6hHyraRWOTZc1lDyAI4uYQIAHP04TWvfi5TAcGuFtER47v4DipZ2gwZFV
	 iDIwfFM3oQ7xYPEYIIRo3LTxIxtMhh83fKODnnCsMlQ6AMpga8xDnAeuZ20LwJlYUsKWU
	 aX90+1jlNyLVFfnDirI3KnWwOZ7hS6PSt4y6yy9vIS9rxq49smQDaCI3d48io7rqtVu9O
	 7o2OMbuhA1s0HqqPDK+w9RTUqHHJMjfQFdLD/+3N5mTIMtjlN0xFS5QlOiODP3FtoAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=23RuCtU+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.7
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012007.outbound.protection.outlook.com [52.101.53.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D66606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D66606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=23RuCtU+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SXJisJBisFbRsIaPtXrxPi2XHZokCzK2aiwsjrp1vZ8D0x7cJb2M9RdIgXwNfv7NKSSxOgbMdjHwG9mDHoW0XdLcrFBsNXc28aGL8VA9q5P4zEr6TKDNvunC3XP+TbU3+GdpMa2uHVdOS0oJ/LopS+9D6n4b+b9qg2hcNwbOr9WE6bLosgKiWFCa9vFcnX/CGO84JsM9oLOFwe9+Q/X4zXSFLBeZ5Cntnm4M2ICj3YEJox/rxsVviYdtR9r1CzfNTGv3hrWgxM0eWPX3sh1xug5Eu8wIyzqVF48aFLpj9fCsIBfTe6pQEZRrWAupnmKowp5VBK6/+giTfplCGbbq0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yz/qrNn0w/699GQx+LBdk2G64JSgN2DnlF6ohoMXgE0=;
 b=jkYx3FvcP/QYpqgVwX5zjJT0DL2O5C1c4iYTx9SbWIMnLpjL7rPw3R7sgWfe4K3vAcl56ca/9EKoRjE1o6T2Jfwog+vC2sxd/vRYaBdge4TJAXQlyzfSnIIWMBZoP8/6qb9k3pNNUkSyhQVc0NWDBHJzBXIVB1arlV+IZIg2sR2WQvC/dSrTbs4qqjv+4wQWc0bxKjn3apQlqnEHKX7wAIWVACDyWr7H+jTMn4TjMcHt2NHvnRCNeVM5724LGS9mxW1zPfWxUoysZlv9Ei8laz/1iRCnKKYWQg/KPq39t/S09xqllSAUMMXZl8Xp4vafp/qB8BWliVcUH4i1J+cYHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yz/qrNn0w/699GQx+LBdk2G64JSgN2DnlF6ohoMXgE0=;
 b=23RuCtU+28Rw8eRrlDS/Bt1BRX1sdDilWnR6HoMNMP8hFz2CECfgr/bDufc5jkoxI3hgcY42W/Fmzzy7RzJd5TfWuK/FwbQMkW5VjtUTHtJO93WxkUELlA4v468O/O1/6fUGTAg5gruQsicP7rirApwdxQqiUv+JZxRPl8ORX3U=
Received: from PH8P221CA0048.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:346::29)
 by PH7PR12MB6489.namprd12.prod.outlook.com (2603:10b6:510:1f7::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:44:07 +0000
Received: from MWH0EPF000A672F.namprd04.prod.outlook.com
 (2603:10b6:510:346:cafe::b) by PH8P221CA0048.outlook.office365.com
 (2603:10b6:510:346::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 05:44:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000A672F.mail.protection.outlook.com (10.167.249.21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 05:44:07 +0000
Received: from BLR-L-BHARARAO.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 23:44:02 -0600
From: Bharata B Rao <bharata@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>
CC: <jic23@kernel.org>, <gourry@gourry.net>, <rientjes@google.com>,
	<weixugc@google.com>, <ying.huang@linux.alibaba.com>, <dave@stgolabs.net>,
	<yiannis@zptcorp.com>, <kinseyho@google.com>, <joshua.hahnjy@gmail.com>,
	<yuanchu@google.com>, <linyongting@bytedance.com>, Bharata B Rao
	<bharata@amd.com>
Subject: [RFC PATCH v0 4/4] mm: Switch NUMA tiering balancing to use async promotion
Date: Mon, 7 Dec 2026 11:13:18 +0530
Message-ID: <20261207054318.416224-5-bharata@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207054318.416224-1-bharata@amd.com>
References: <20261207054318.416224-1-bharata@amd.com>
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000A672F:EE_|PH7PR12MB6489:EE_
X-MS-Office365-Filtering-Correlation-Id: 34563007-810c-4688-ed83-08df54251c11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|7416014|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	8VREUxoGCVinaYfCzm8Z6g+qPj0ak0b2z4TMe3j95IGQKGtIT739akHe8Hm78mIbegQIMvdY30lHoSVgkR7EkLuI0Nz6XxfTA30IEOQXXLLnHeO57JOvVWoRd99bOHl4KwNCVenWgG0GIapGX1IA6aZDRFxMYnfaC7zm3hQVumzI1v//wvmyADtkqyHaAAWFYseinFSCYIju7pjKuTILcYV5rrG6SYWkUnIxsD9yd4QCmlmgDhFov2lCnjzY3Mi19cyyp3LQD8clR5EwbhZ16n5lha38bZx+qcfHvzyoMQf0Y8E2OEAXehh1ZQRnExiBJf7+SiFFctMb6eZW6VNEd+5MmDpr86T7iTgcvBjeXuNaO0Rk6wj8MYbW+/fIXC49puzkr/vOM60cEMy0LLar0rZJd7zo9FJHOX/m0lD/IXkRXHfGJsQ4YfU7IZ3o7niMgou6UxlYdz3SV3tJxnqRvAADjCmsBrJxxd7dAqDtlvPBk/HAex8qEzlrv5/D0Vl9/jJj3k0FEU6iOxBuDubUnNZ9IjiLMqf2BioOdy6yyU0sczWJ70IG7hd+Zji+f/6Cfk3s66/Ok8J1Pm5bKdMEtgey3gHjhNhD3WircBcNRJ5s9Cf9IPQFwSZ1VMAe1Go+dHevuLw7IVHqgPuY0yaGwENw95JZtW953jR7TZ+C5q7jV7D1+HLsQNgnK76qyzSYMCTg9BVt+EMuZZ493sJPUA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	uHRb9c2y4HWLlyQicsh1tTNHB2aEQH5nStQfSSi2YteZBNNupdZfgm9f7mDTBLkss6TNzR3kN5vqHug1KEQ343lFyIeQ+AMCpVPC8gIz+xFk605yb+JSDuuUb2eCDz38klSGJZuKG9yNvH3mr8YTzivX6I9dF+CFhAtNcCMQ+FdmEfAFg6A+kETtEFhu3mW2JsbBRrLiNP3uaMdZuzbDn2XDXbqL5D0QRc8ttYaOt2l9BIy9cUgsi+F3JzHGayMPBhvWLdYiXsUNkhe9PUazaKngoL7oKeaWAhCg4GVq1ZIhld0HCE9fAY3os/mW7cSPNMqf3XOlgyoIQf0Ba6Fxz/vLHwyp57kA/ZxZMlrC6mrAgVoQ4dyyaF2C5miI6Mg+6iuS1YCRO2nIq/a8tb3jv7/m9s7yj1da4tsKQ86OcAjB/Sq1NNv15U8ZTDvSHY1D
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:44:07.0565
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34563007-810c-4688-ed83-08df54251c11
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000A672F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6489

In NUMA Balancing tiering mode, promotion of hot pages occurs
synchronously in the NUMA hintfault handler. This can result
in latency for the application which can be avoided if migration
is moved out of process context into an asynchronous kernel thread.

Achieve that by reporting the promotable PFN to pghot whose kmigrated
thread will do the promotion asynchronously.

Using pghot's async promotion has the effect of allowing promotion
of shared exec folios which wasn't the case earlier. This is
intentional.

The hint fault handler no longer migrates the folio, so it can't set
TNF_MIGRATED. When pghot accepts a promotion request, task_numa_fault()
is called with the top-tier target nid and without TNF_MIGRATED. Before
this change, a fault was counted against the target node only if the
folio was migrated right then. Rejected requests still count against
the source node, which tiering mode ignores, as failed migrations did
before.

This keeps the per-task fault statistics and the scan period controller
running. The cost is that faults on candidates kmigrated later fails to
promote are also counted against the target node. The per-task
numa_pages_migrated count in /proc/<pid>/sched no longer includes
tiering promotions.

Signed-off-by: Bharata B Rao <bharata@amd.com>
---
 mm/huge_memory.c | 23 +++++++++++++++++++++++
 mm/memory.c      | 23 +++++++++++++++++++++++
 2 files changed, 46 insertions(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 75e8641bf9ff..e7d141ba051f 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -42,6 +42,7 @@
 #include <linux/pgalloc_tag.h>
 #include <linux/pagewalk.h>
 #include <linux/cleanup.h>
+#include <linux/pghot.h>
 
 #include <asm/tlb.h>
 #include "internal.h"
@@ -2355,6 +2356,8 @@ vm_fault_t do_huge_pmd_numa_page(struct vm_fault *vmf)
 	pmd_t pmd, old_pmd;
 	bool writable = false;
 	int flags = 0;
+	bool promote = false;
+	unsigned long pfn;
 
 	vmf->ptl = pmd_lock(vma->vm_mm, vmf->pmd);
 	old_pmd = pmdp_get(vmf->pmd);
@@ -2385,6 +2388,13 @@ vm_fault_t do_huge_pmd_numa_page(struct vm_fault *vmf)
 					&last_cpupid);
 	if (target_nid == NUMA_NO_NODE)
 		goto out_map;
+
+	if (folio_use_access_time(folio)) {
+		pfn = folio_pfn(folio);
+		promote = true;
+		goto out_map;
+	}
+
 	if (migrate_misplaced_folio_prepare(folio, vma, target_nid)) {
 		flags |= TNF_MIGRATE_FAIL;
 		goto out_map;
@@ -2416,6 +2426,19 @@ vm_fault_t do_huge_pmd_numa_page(struct vm_fault *vmf)
 	update_mmu_cache_pmd(vma, vmf->address, vmf->pmd);
 	spin_unlock(vmf->ptl);
 
+	/*
+	 * Account the fault on the top-tier target only if pghot accepted the
+	 * request. Otherwise nid stays on the lower-tier source node, which
+	 * task_numa_fault() ignores in tiering mode.
+	 */
+	if (promote && !pghot_request_promotion(pfn, target_nid))
+		nid = target_nid;
+
+	/*
+	 * Even when the hint fault is handed off to pghot for promotion, keep
+	 * feeding NUMA Balancing per-task fault statistics so the scan-period
+	 * controller keeps running.
+	 */
 	if (nid != NUMA_NO_NODE)
 		task_numa_fault(last_cpupid, nid, HPAGE_PMD_NR, flags);
 	return 0;
diff --git a/mm/memory.c b/mm/memory.c
index 7f019afc35ca..2f0cdf5d4ecc 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -78,6 +78,7 @@
 #include <linux/sched/sysctl.h>
 #include <linux/pgalloc.h>
 #include <linux/uaccess.h>
+#include <linux/pghot.h>
 
 #include <trace/events/kmem.h>
 
@@ -6427,6 +6428,8 @@ static vm_fault_t do_numa_page(struct vm_fault *vmf)
 	int target_nid;
 	pte_t pte, old_pte;
 	int flags = 0, nr_pages;
+	bool promote = false;
+	unsigned long pfn;
 
 	/*
 	 * The pte cannot be used safely until we verify, while holding the page
@@ -6463,6 +6466,13 @@ static vm_fault_t do_numa_page(struct vm_fault *vmf)
 					writable, &last_cpupid);
 	if (target_nid == NUMA_NO_NODE)
 		goto out_map;
+
+	if (folio_use_access_time(folio)) {
+		pfn = folio_pfn(folio);
+		promote = true;
+		goto out_map;
+	}
+
 	if (migrate_misplaced_folio_prepare(folio, vma, target_nid)) {
 		flags |= TNF_MIGRATE_FAIL;
 		goto out_map;
@@ -6502,6 +6512,19 @@ static vm_fault_t do_numa_page(struct vm_fault *vmf)
 					    writable);
 	pte_unmap_unlock(vmf->pte, vmf->ptl);
 
+	/*
+	 * Account the fault on the top-tier target only if pghot accepted the
+	 * request. Otherwise nid stays on the lower-tier source node, which
+	 * task_numa_fault() ignores in tiering mode.
+	 */
+	if (promote && !pghot_request_promotion(pfn, target_nid))
+		nid = target_nid;
+
+	/*
+	 * Even when the hint fault is handed off to pghot for promotion, keep
+	 * feeding NUMA Balancing per-task fault statistics so the scan-period
+	 * controller keeps running.
+	 */
 	if (nid != NUMA_NO_NODE)
 		task_numa_fault(last_cpupid, nid, nr_pages, flags);
 	return 0;
-- 
2.34.1

