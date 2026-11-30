Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059617;
	b=uVwzv/0PQjUkqN/+jyym1+i0AYP7ZEOQlKtGcoDft0NTGamW/gIKdw4SzW/rcAysJS6F
	 pJE6rnaholV2t2cvErwik1sSwe6EFyacpsMJrzlZTyrmQR5K4Ott7cdsd5/iPxWQyllJw
	 ROe9FbgAgoyvp+AyFplFBQE9wNnLPneq55z3JT+eagsb+Pvgb0m3wlxbvUMZHJSyPGBjA
	 kZYly2QP5pQzLbvZ565ReGeeTW3bmu4xy7LHmJzRzQBgtS/h4jAMC+HkvKDgqk7xc0FtZ
	 bAMkBOMQpNqhSds/1mjP6m8HNtuuUniktTLlPvRBJCVajcMcVs6dzcfc90Jq0IUmb4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059617;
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
	bh=doQwhD8OYmWJJq+vAfEhzsGKI8gNdbMYTSYNuQ+XL5w=;
	b=bLxzk5cpvySnEeBlBWWgYPYs0zQXkYHELrPSJdUsbW3uZo3GAi0tQC6FexyQyXNiym3V
	 AWfMgbSCE2H5V3tYsCIz6j2WGyOC/bcbP4zgtO9I1Oop4EZrfB6JlCtdWG8r1nMn6nP88
	 7QgVUFYUR3Af4At34Y+qilXzDMBbTIL9YJuUV46a/ub9c5nIfDoRgC+FsV2InqVHq7gRY
	 kXdJJYIBZur/Cw4KbTc1mflMSww35IojwKSmOeMwBvDGwTcmsxXd48KL0KFntvhzO/+bK
	 yYdZeNDn0l9oVAiGcHzsxJlH3zcVUUj5d0Ajl2PS2HbgY9cx3Bi9DnVFqwMSo8BM79Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=efb7E+RQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.31
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012031.outbound.protection.outlook.com [40.93.195.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9E8606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB9E8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=efb7E+RQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yw1G4b0flmvAZxATJaLrvVd6xrhlpLHnheF59oYs9FSbPkvQdQSz/ZJ0njp7HX8Xy2Fa8EZ4/B23+cVjRfgPUkAPRE1iLQW1QHHc0mdpc+k07zDeIcOzic/a0yLZjzGhMkXyqz7naXwtqaI4b4VMKg4tCAdfycpCHGqNwGUnfnaABoKkJe9hx3ukBPXOTA21Ncrl788pp2Ihq/E0ASFlimeVMVzEf+9sTz8YTvS/u8JVhsR75zcxuOTdImAcIV29EltfieqpH/+lNdA5NaROGjdPDS7shnXdWN5VzyDPqw6nt0IVbQWnHuRCNpGuQpLH9hG9YbalaeDFnErFqpg/0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=doQwhD8OYmWJJq+vAfEhzsGKI8gNdbMYTSYNuQ+XL5w=;
 b=GPzZpzsSrQCB84IMDSFD2yn9cACXW7kHAvSHri9KS4qo/Pg5YtR+bV2KO/CUapTVL29dFTc4dhyhow2NejtVgM7BIgjY4QBv1dDbfFf8HjmqTyprMTMivdmrGMy5NSBytc1fTkd/AIUqvDJoz3Q3TGB+Nk/3DH/xXlEpYOzWVPjVhbs0Pbrh4QnyJzn8emWQYBwgAuWWq1KdDqHp9FXjirf4UtkvOzCzGxYhRH7AXiF92mhfpmIj/qSwWgQ0bbItwCNMlpsFCBIURaqtT2V+V0cAtpsVOX6buCICzfr6OeV5wtqsvCbGJ//GG+/PY3bpuRQYetZRME/58mmysIwbTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux-foundation.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=doQwhD8OYmWJJq+vAfEhzsGKI8gNdbMYTSYNuQ+XL5w=;
 b=efb7E+RQo5w5jxnCLV37uV/6F6vKNAAI6+IgJ/bPuCDV/mSaP9IK4kMZgsLsQvU21Ju8uxXpIABw6615Eu9Y/oaM7GkYY447Bv5BbmeO9YSZGPoYk8Q7n217j6MkcVtRsANERAbpSlPAxk184y8vbW7XrJ8QegYvaNNef1DLRTw=
Received: from DS7PR03CA0246.namprd03.prod.outlook.com (2603:10b6:5:3b3::11)
 by SA1PR12MB8986.namprd12.prod.outlook.com (2603:10b6:806:375::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:26:50 +0000
Received: from DS8PEPF000000DD.namprd05.prod.outlook.com
 (2603:10b6:5:3b3:cafe::72) by DS7PR03CA0246.outlook.office365.com
 (2603:10b6:5:3b3::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 17:26:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS8PEPF000000DD.mail.protection.outlook.com (10.167.23.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 17:26:50 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:26:47 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:26:47 -0600
Received: from pankaj-M75q.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 11:26:46 -0600
From: Pankaj Gupta <pankaj.gupta@amd.com>
To: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka
	<vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>
CC: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, Tom Lendacky <thomas.lendacky@amd.com>, "Farrah
 Chen" <farrah.chen@intel.com>, <linux-mm@kvack.org>,
	<linux-kernel@vger.kernel.org>, <pankaj.gupta.linux@gmail.com>, Pankaj Gupta
	<pankaj.gupta@amd.com>
Subject: [PATCH 1/2] mm/page_alloc: rename cond_accept_memory() to accept_memory_to_wmark()
Date: Mon, 30 Nov 2026 11:26:40 -0600
Message-ID: <20261130172641.237214-2-pankaj.gupta@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130172641.237214-1-pankaj.gupta@amd.com>
References: <20261130172641.237214-1-pankaj.gupta@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DD:EE_|SA1PR12MB8986:EE_
X-MS-Office365-Filtering-Correlation-Id: 21c639dc-2f79-493a-1197-08df4f071e6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102130727099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	1Exwj6X5q8v3FOg4IfH4KeYrCUUIsy3/vMFmpn5dFeXrGO5n/63MfjGnnukhtXdj3dsfvk4o+Er3RPpLTHg4McgMUdJJ54rwkf1d2V5dPhP0sWCMCbeCVwjlNPUInGo4uOiBznPhyBw3BfjsXl/BU+g+VMiACchqeavKlo67bbfm/hiPZlOx4nvhZbLF7i7rC1VmUh0X5R9nw4zsjtd0E0uxQFFdtG+5Py6TZGtKvfI+fj/fgHd8r7uGTZhgEJda09TIn/9+MVXZCV+6Tdzxgcru/BCFHvuvSbbU7iZDY8+tQyr+A5AbVRVOSjbDrZFZ3ftFEaDNhXGf0vSA+xTUo7D0JMhN8PKncNLDHqbEWR+JwbGpSzA9h/aCQSdCM4RjGl2GgviLtfHSs6BPeg4y0erhE5vhuEuT+kNS8xfk+ID/YkHoRcuA0uyDuR7q8gLxFSyoy8OmVQ4G3/Vc9hRyw9ySTmCQ6pOfronZUAeSrE3+Ua03XTQb9vdpsEqszxWp1A1yqCUqt3XfZX+U9apCVSDKJNVlwgzpd0h54zmK8PTLWu2exm7wbOtIf3IcFMprh4UAhyuj6qGSyobtas6WCAn2p5/XgYZXgbCm+9+XZraZ16McFDVaiSWIm+0K3oj+0DSn6rTKchzd+aH4vB0XnOFGViPgaZ0LOOKDM+j3M6uw39EW5Pu9igIh9M+fbW4GGXs3WH879LZ6Deo3Ombirw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102130727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2C9in+3HeUswEamk2QMwMRckqyK89o0ePWokAk5+pqcjftXS8lCcTJ8XCASxOp/QzHihcnmnRCWqpYLE3RNGvwfSHG/lxzgvlwS1Kfs+lllMKQwQYpYc82NqzFOfPCxVh0SxDskXYpNF5e/qUwxeWjRC6jPIj4529mdCMLbgpFlRvn2+biS9F7wow5oR+2ZqK2nDXTVW/IoZmEWdr3t1Sau+pQ6pxjC329dBC2IAppo18PJBFHXD27xmxo15XdE8X0Oj33cDZ9hXSZq+Z2RECekULa3YBtZiK/UDa370GtgcPuCdosZsSCgHGYhJCbdKH12qgvuyxMhLOmftQ8vWGprDTW2lM39LCzFDt4q07GO6PG1IWjy+iLoA00GW1clDlyeiyKyS4IaDGShAizc0k0e1unJaqJuwvbwn66rCq4Lyu6Ke6xqWaYkO58Nwr8ZS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:26:50.2846
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21c639dc-2f79-493a-1197-08df4f071e6b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8986

cond_accept_memory() accepts memory until the zone is back at its promo
watermark. Rename it to accept_memory_to_wmark() to say what it does.

No functional change.

Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
---
 mm/page_alloc.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913..adba323ba894 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -299,8 +299,8 @@ EXPORT_SYMBOL(nr_online_nodes);
 static unsigned long alloc_stall_warn_jiffies = INITIAL_JIFFIES;
 
 static bool page_contains_unaccepted(struct page *page, unsigned int order);
-static bool cond_accept_memory(struct zone *zone, unsigned int order,
-			       int alloc_flags);
+static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
+				   int alloc_flags);
 static bool __free_unaccepted(struct page *page);
 
 int page_group_by_mobility_disabled __read_mostly;
@@ -3902,7 +3902,7 @@ get_page_from_freelist(gfp_t gfp_mask, unsigned int order, int alloc_flags,
 			continue;
 		}
 
-		cond_accept_memory(zone, order, alloc_flags);
+		accept_memory_to_wmark(zone, order, alloc_flags);
 
 		/*
 		 * Detect whether the number of free pages is below high
@@ -3927,7 +3927,7 @@ get_page_from_freelist(gfp_t gfp_mask, unsigned int order, int alloc_flags,
 		if (!zone_watermark_fast(zone, order, mark,
 				       ac->highest_zoneidx, alloc_flags,
 				       gfp_mask)) {
-			if (cond_accept_memory(zone, order, alloc_flags))
+			if (accept_memory_to_wmark(zone, order, alloc_flags))
 				goto try_this_zone;
 
 			/*
@@ -3964,7 +3964,7 @@ get_page_from_freelist(gfp_t gfp_mask, unsigned int order, int alloc_flags,
 
 			return page;
 		} else {
-			if (cond_accept_memory(zone, order, alloc_flags))
+			if (accept_memory_to_wmark(zone, order, alloc_flags))
 				goto try_this_zone;
 
 			/* Try again if zone has deferred pages */
@@ -5286,7 +5286,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 			goto failed;
 		}
 
-		cond_accept_memory(zone, 0, alloc_flags);
+		accept_memory_to_wmark(zone, 0, alloc_flags);
 retry_this_zone:
 		mark = wmark_pages(zone, alloc_flags & ALLOC_WMARK_MASK) + nr_pages - nr_populated;
 		if (zone_watermark_fast(zone, 0,  mark,
@@ -5295,7 +5295,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 			break;
 		}
 
-		if (cond_accept_memory(zone, 0, alloc_flags))
+		if (accept_memory_to_wmark(zone, 0, alloc_flags))
 			goto retry_this_zone;
 
 		/* Try again if zone has deferred pages */
@@ -8037,8 +8037,8 @@ static bool try_to_accept_memory_one(struct zone *zone)
 	return true;
 }
 
-static bool cond_accept_memory(struct zone *zone, unsigned int order,
-			       int alloc_flags)
+static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
+				   int alloc_flags)
 {
 	long to_accept, wmark;
 	bool ret = false;
@@ -8101,8 +8101,8 @@ static bool page_contains_unaccepted(struct page *page, unsigned int order)
 	return false;
 }
 
-static bool cond_accept_memory(struct zone *zone, unsigned int order,
-			       int alloc_flags)
+static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
+				   int alloc_flags)
 {
 	return false;
 }
-- 
2.34.1

