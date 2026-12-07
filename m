Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796622239;
	b=w4KWhhfZ5sCS51NlC/k7SGpZJnUezNm9feMo+qGn9R5ZYrSO+11iZIp1SaHlYPgIiSjM
	 9znSUmbQ4K2F2rExu1kaCcCQwZHIEyEBnoSPEXfh+twAm3UKEcPpeZ1PK8NIHDJpc8SwB
	 MoqW9TGyQJiY0Ku3L1sdZSu2ytQgevFSDKSQ6i9JmVoLzH1EmfD2TO80Drzjb4ZqR5A3Y
	 rzEQS/tMIX2NAugCp9aMNg99oRGarXgfIU98zsreJZyb6SDF/8+4z7C4jdg6v4NdwfxoU
	 F+zFVJUtGGIi+a1CgIrFTgJYXd3IavUplUULo6xfZoFcfaPGGAiBglixk4ZRaUunY4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622239;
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
	bh=52MDmUxZIN1kWEvPXMuoQJpI3sXgRT+cFKQcJHwmtCY=;
	b=OQt02fW0623YJFtD8zXhWxLW0taV+GIbOt5fN+WXMv20AGyFGrW0rLtSx6BuiE+EAMF1
	 JeUk9UBj2/VaTEEd1q+HYEBHebQfgHBRRat9ykWZOokLXBxnP5dTsxmSccVJYm3WbqYFo
	 +1MCtz7bpk6NVmiG/jEhumCHJooyT+7cTlBTAQcuYiUuvWlS6jxuBtNBFzGAjcuvi86Iy
	 xtNG1psiAa1mKaFXzlMw/LtaMIqp+7saxAAsBkkSCKb16pPGi281OZmsDCL0xplAN0g3J
	 sUc2miXxZKe1fg2P2jUOO6uxiTqTjeUkoeXm4PLEAdjFDmIpjKK7z9mE72fDm/nMHZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JA6TQm6E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.47
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010047.outbound.protection.outlook.com [52.101.46.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6EE606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D6EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JA6TQm6E
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y2iX3pf4LeIFij3daJFwd6lN0uO/hhb9FoB1umwmRkBB/7GXr4yvgWCY8rJO1gUQYIyT9mIW7YjjLH+Xd/DLObyG33OVsjRa5R5btVU2Sxfi7mAkYHxzCYTLyOTS95Yqc5CzI1Syej9bBJ7wFf2cHHPW687itNDXSdAaca3xlzy11/pjaWh4uhhYO2Ug3pAV+MKh653EbfG2Yx6x9mON4kEouWNYvQJd4PeWQL/stBFDcjIdBof5uE7XfP1o2oO5WSDV6co2GCgceeNa0YUcPARULOZmqSgkIImS3a6SzifcYy0MTE3ohNvqziLqx92ttaHlWgBY3iUmTQAg8L1hcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=52MDmUxZIN1kWEvPXMuoQJpI3sXgRT+cFKQcJHwmtCY=;
 b=ro9uWg7bmeqIUaYp+LeFJ8HfXFLPoW7TiCUHi+Yu89WYUNLLBG9EuZyoYJGwmp7LdEO6rgh2VGiA2zRQLaf587/TvnyYITwv1JSDtAkmRV0n2UitKuZaWi0zH8zFSbcvEhbGInY48uYQnelznB843IcUAtvD4JwuSXLnU4TX1t3vtz+IlJ6ATly0gaSLBeKJUg3tj3OuXGFs9UhGrie7JcJlDVVdWrrcn6aneBuSSjaQHlf/Pn9GnBDQmW1Qz+VXFWqyEjOyi9N0K4JZDeDzVdGa66Oy2dnbsm27/6zQ3SKcqDp1Xvaa2FEhy9zbW9W2/RzFE86A/T2FgFFX58MzNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=52MDmUxZIN1kWEvPXMuoQJpI3sXgRT+cFKQcJHwmtCY=;
 b=JA6TQm6EfzQwLrXlzCG9Nhq0HsRPRd0bHsopsnEfLthw7zdFnRMsmJX81v3Bv8zOMKi2uH4EOCIbOOSSr4cE/hDSGJAOJjGkse0QOz9+t4GC0xUG7ihmz0TczRFbF4+cfoEqkVvOx+ia9QUN2J2UxlGCwX7hwrU7ahK7rEjS17o=
Received: from MW4PR03CA0111.namprd03.prod.outlook.com (2603:10b6:303:b7::26)
 by IA1PR12MB7639.namprd12.prod.outlook.com (2603:10b6:208:425::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:43:54 +0000
Received: from MWH0EPF000A6730.namprd04.prod.outlook.com
 (2603:10b6:303:b7:cafe::a5) by MW4PR03CA0111.outlook.office365.com
 (2603:10b6:303:b7::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 05:43:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000A6730.mail.protection.outlook.com (10.167.249.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 05:43:54 +0000
Received: from BLR-L-BHARARAO.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 23:43:49 -0600
From: Bharata B Rao <bharata@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>
CC: <jic23@kernel.org>, <gourry@gourry.net>, <rientjes@google.com>,
	<weixugc@google.com>, <ying.huang@linux.alibaba.com>, <dave@stgolabs.net>,
	<yiannis@zptcorp.com>, <kinseyho@google.com>, <joshua.hahnjy@gmail.com>,
	<yuanchu@google.com>, <linyongting@bytedance.com>, Bharata B Rao
	<bharata@amd.com>
Subject: [RFC PATCH v0 1/4] mm: migrate: Allow misplaced migration without VMA
Date: Mon, 7 Dec 2026 11:13:15 +0530
Message-ID: <20261207054318.416224-2-bharata@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000A6730:EE_|IA1PR12MB7639:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d75a9d8-6483-4e35-e937-08df54251462
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|23010399003|376014|1800799024|36860700016|11063799006|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	8wJ4zcZ9lKJMTruZBzB2uRiRRJFoZ0O0OyGss8/WEK3Ireq15D6L+4EHLtjPGX58MhlBfyr8XqisP1vjeHXpMqCP/yijFfxXKwo+98YxAnFcjndOkuuyS16OPPjh+bXsGhA8Mk6DfKc7s7DfVyhipyqEKVtsK9iwcjJKUmrenNTagyxFjXXQOxzBgWqXtD5fO95NWoFOl9rd81R+2f3qrYiTAmz5T9d+n2yDIdNAVTeoaBharxwKdQh8YJ2ZbDo3EKDNdVRI/yfQV2yLFWXSR/JWLKCvL1G/EfO8UYnlcx/G/xqlkopiaHxKzxVYKkFpYogKsjVpzKzfM7w0z9CQgM39hyOFfKlQYqoU9j0h7jSzQ0eQCvUChIhvrJ7kLY6Fx/dTXvZvKuKX/U5Rl2xhgLsH6HevxYBOYn/RbQHbGcclbsQV5XFHRSuxM1tB8ho5FMUgIRe3owkbRTVP9nQSnVmen/n+JoEGQgZzZo1AR5wf7q80J9trO76G47Aw8e2Baiat5oL4yCC7BIcVC/da2BdLGyKaUWQZMNkjPlYdU++MIRKx44b1s9sszYpkOes2LRIO6NwIfd7pLSJl3LTnSt3jcthM8gnFXaMkZ//8fnTzB/uE5ok/Mwocbu48atrZd4z/v/OwAt4K8v9dRYViWFhBYBvJZinje+fLWsT9RZmZFpZsdEoFmMdpN1Y+ff9D0F78CO5fdTPqMkbrGaGqyQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ReFiuamqu7JWaP6dq5s/L8ZhpAeWtQTduGMaHdF51rNFrJG2qtA9FhObNndEnkREIEK+iISfjDu1gpDRE4nkYbX6HpZsLeP8t+89v8leVd35l/yvvg5RMS9Xg57n4RDAr/u8ctx1QA+AdtjaqUhEAV0bCOpE4o0ls/P0Pu/CvI0rm1J44csTlfOVZccyHI5eXdHYKyeloETJ5QRFPuZFWMacOZQHjqqOYINzicod1VgJLyTpaCtnBhOJ8TFFa5ZsP6b3tKlVUcv8+I5nhWvrjtkIxfxwwB1TFZdB+POATEalvRo/7IH9cHtJnYpbbOXjgplhM0kYEmpBLnzEb7TVvtgKi+BqChP/6xlIrPTjtHhvNz7alKpcI2wO3Y3d2Wslgh5XaLav+q4CJ1G9FgxZGLZ5o5m6WWFbcnCLJCnjpvidVSRAcTOXslX6NYnkviW5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:43:54.1093
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d75a9d8-6483-4e35-e937-08df54251462
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000A6730.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7639

migrate_misplaced_folio_prepare() is currently reached only
from the NUMA hint-fault paths (do_huge_pmd_numa_page(),
do_numa_page()), which call it with a VMA available and
the PTL held. A later patch in this series adds hot-page promotion
driven by a kernel thread (kmigrated), which will need to isolate
misplaced folios from kernel-thread context, where there is no
VMA and the PTL is not held.

Prepare for that by allowing migrate_misplaced_folio_prepare() to
be called with a NULL VMA. Two things change for that path:

- The "don't migrate shared executable file folios (likely shared
  libraries)" filter is VM_EXEC-based and needs the VMA, so it is
  skipped when the VMA is NULL. This is intentional as the filter
  guards against the node-to-node locality based NUMA Balancing of
  shared library pages. NULL-VMA callers only perform one-way
  promotion from a lower memory tier to the top tier which benefits
  all sharers and cannot ping-pong between tiers.

- The PTL held by fault-path callers keeps the folio stable while
  it is examined and isolated. A NULL-VMA caller is not in the
  fault path and does not hold the PTL, so it must instead pin the
  folio with its own reference across the call; the kmigrated kernel
  thread added later will do so with folio_try_get(), releasing the
  reference only after the folio has been isolated.

This patch only adds the NULL-VMA capability; the first caller that
uses it is introduced later in the series. No functional change for
existing fault-path callers.

Signed-off-by: Bharata B Rao <bharata@amd.com>
---
 mm/migrate.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index 65869b8acec5..72624f81cc7a 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2705,7 +2705,14 @@ static struct folio *alloc_misplaced_dst_folio(struct folio *src,
 
 /*
  * Prepare for calling migrate_misplaced_folio() by isolating the folio if
- * permitted. Must be called with the PTL still held.
+ * permitted. Must be called with the PTL still held if called with a non-NULL
+ * vma.
+ *
+ * When called with a NULL vma (e.g., kernel thread initiated promotion to
+ * a top tier node), the caller does not hold the PTL and must hold its own
+ * reference on the folio across the call. Shared executable folios are
+ * allowed to be migrated in this case, as one-way promotion can't
+ * ping-pong between nodes.
  */
 int migrate_misplaced_folio_prepare(struct folio *folio,
 		struct vm_area_struct *vma, int node)
@@ -2722,7 +2729,7 @@ int migrate_misplaced_folio_prepare(struct folio *folio,
 		 * See folio_maybe_mapped_shared() on possible imprecision
 		 * when we cannot easily detect if a folio is shared.
 		 */
-		if ((vma->vm_flags & VM_EXEC) && folio_maybe_mapped_shared(folio))
+		if (vma && (vma->vm_flags & VM_EXEC) && folio_maybe_mapped_shared(folio))
 			return -EACCES;
 
 		/*
-- 
2.34.1

