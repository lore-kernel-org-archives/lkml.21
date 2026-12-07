Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796622236;
	b=maw2u3PUVok7OScbKD1eRLd7FMk0CDppKYF4AWtVLaaS5R0B9fkRTzVJCZA+FDtLSt2Q
	 3Nc4lL7inTKXHiyA11IRt4OEUaMkmFTbuSA3QQJi4yaxE5gUkArrHPB0SBXI35MdkVXaD
	 lnllX3TZvbVn/LWOaB3V2zhrDuxjmwVKuuDjh2zIRwAEmmlGjhmms0tHZz9Vwx/OgZfHt
	 FyaAbYYVIeI8vTVcOZ9lWKCHD1JDx4d+rNRotccldWp4gOSRehjFopIIGnUH2ow5eh0ym
	 JuSp9jOJpGl81fXCrLhyxdjWrvTLwhBZXKDXbUH47etSKr8TDLj5CnsYu/O0/cxoaBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622236;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=qyjVl73i4OD0aHIW/xmyZ5Ee+GcL3NSq4mY8p1lmHDc=;
	b=FkhyJ9IX3jYqf7l+hbtJV2tkS0ummYfJZ4JXufHJxRxWmy/OMoGWaVGy3H6WxoEoDDyZ
	 JX5HNhe2lPfkDTp6mJ7G/N/ojLoy3pTCG0NucOtFvwJrNeiM//SqvvCUyan+MXe6JylSF
	 FzRCGJBmLQIn1+BHDPYnrxHLlFKVWybIKnBcHteoa+W54Z7cR/N9KN/6UpMkqGS9QcXnb
	 KkDXeaYov87BvyRQnNKgfD+Z9P1Sg0+mGGctf+U0eKBsrvuzX/yJVUewLI7yQs6ScItT2
	 DmdaUhoiXjMLt8s4X0heUm2bvIAe2Nxxo9w/nrjsuzuixBsARSjE13ERPa17RrZnbDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ma5huo3E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.35
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011035.outbound.protection.outlook.com [40.93.194.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB74E606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB74E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ma5huo3E
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wFfZm8rVLHeNmX5WefKP90oXWrPXpDoknMenh87ar+oK2qOmTpfwL7UFCSt/tHAtf9TftWlTfJKtlipmjVsgq3iKj0cbGghY6/MdpBTnj4o4tyswQ91n6qi8NESOJXqxye7xhnIxIGIg6KhxJXEtZdjAiTyvVrD8W9kV2SevOUigSibxKdl/h7AqieppbWBzgexPqmuxxeR+vRbqGNDSh44rexc/JA7MCAf4DzoouhWFSK1agQKPqG4RljFr8+94dMAUNQm7J4xNSmjZWTfjdGApgiW+0dnk9N+OkW3ruP0LW287asdCNQvXy9kTqbkkqgqK2Sl4m76VxfjBsNA+1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qyjVl73i4OD0aHIW/xmyZ5Ee+GcL3NSq4mY8p1lmHDc=;
 b=G8rGxd5teBb/OKMTWq80wvyuTlycXUuppgYJ/ndLsIF/9JUQWi9PB827FC2I+4cD0RSpeVISgaILa2GcwtOjRJP9QWdvUlvLUZc18mEn+DUsD4ahJor0IYJegmEq9cCBuMV+Iq8HZa8MQJ1dDVZu4xR7LODIOA2wfB4OZA5oO4+axxWmS4CIZJ123dAZtGfCQuwdCyzzg9+FMlwwGpBypv/yzzqhhflRvq1LkL/DRWcx+uFYToFj2mJRQhqY4n279YkInkSrlDavt687nphftp2OUt7dzu5wMzFsjGybIrhu6wckUyTLWJ1j9BrBlrbq/rS4ZLezDbKUng24cUfvOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qyjVl73i4OD0aHIW/xmyZ5Ee+GcL3NSq4mY8p1lmHDc=;
 b=Ma5huo3En2+vmaWfO78wRVHHWxGqx5EVoNxaqBQ4diSXusMnZ6beC6SQ+Yka6vswaUUuuWq30plGV9crHYFi7TlIRf04uV+Jm7JmyGlrC6OH+mqkzre/LxQGwFoveSX2Pd9yX6euL9qgoB9NhIknbx8OfsjMbZ7oO79hxkV8UWY=
Received: from MW4PR03CA0119.namprd03.prod.outlook.com (2603:10b6:303:b7::34)
 by IA0PR12MB7506.namprd12.prod.outlook.com (2603:10b6:208:442::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:43:51 +0000
Received: from MWH0EPF000A6730.namprd04.prod.outlook.com
 (2603:10b6:303:b7:cafe::72) by MW4PR03CA0119.outlook.office365.com
 (2603:10b6:303:b7::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 05:43:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000A6730.mail.protection.outlook.com (10.167.249.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 05:43:49 +0000
Received: from BLR-L-BHARARAO.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 23:43:44 -0600
From: Bharata B Rao <bharata@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>
CC: <jic23@kernel.org>, <gourry@gourry.net>, <rientjes@google.com>,
	<weixugc@google.com>, <ying.huang@linux.alibaba.com>, <dave@stgolabs.net>,
	<yiannis@zptcorp.com>, <kinseyho@google.com>, <joshua.hahnjy@gmail.com>,
	<yuanchu@google.com>, <linyongting@bytedance.com>, Bharata B Rao
	<bharata@amd.com>
Subject: [RFC PATCH v0 0/4] pghot: Async batched hot page promotion
Date: Mon, 7 Dec 2026 11:13:14 +0530
Message-ID: <20261207054318.416224-1-bharata@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000A6730:EE_|IA0PR12MB7506:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ed30221-f7a9-4278-d1ae-08df542511d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|23010399003|376014|1800799024|36860700016|5023799004|11063799006|261009223027099003|261021123027099003|261021121427099003|18002099003|261102123227099003|56012099006|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dtlWGmAHusfxXIP90s5boygd+y6tENf/v7I3ciRYbKRj4Q+GhmclN38+NeNLynYVmMBWExethpnEueYLPT4RxmoudYOBwqU4T8s1mA4VBu4a+OFDd+u7GMnbjyvyArykOPIc7T3EVBoMUZJRcIcmqKy2zQg2Epwefk8od/q6gMNzS7gWTSmf2grZpPWGRM0HkoqcAFQKT5Ua57uQ21RqtlfQZ4ITgdZLUlIh6nG8ipQ8S5IilcOa0XnfUrz2ix1i0vtNiVhEKCjxFA6x9U2Lcrc3gpKI1ewWRyzTuD5aMrKPARAANZFWGAUjRN0XxPvweNmSVjqM2sxvPN+d8dxlLRzWCSpj2tADG/n/3soeMmGdOJdE5TJuMLU93nRceGW/xzuu6WMGZZsxaIwiMzBhEachAW8pIq0g1z7ViT0VmFCrzk/Cq0Wxjt0UYOxxltRuowu5CTVnjAA7XpKI/MdVZmc1UyzUIUEs78b4/Aj1U7EFsze+8HhoawrbYlQ1SO+7O/dWUXjVRzKowkBgNlx8q5FfmLWEAR8aAc/KxdQnbxkNXr326kpPl7x35KFyYcJOCUGhmrAPc+69poTnwSNE2Tqxu3p4UjUI0GtV/uyFK3P1CmRc21GLYQ4tfPhFlpOXIk832dnfBZzUsy7RqJvudd2ICkX2HRNvZ07TsPGB8MHv0dmYuel5AcKDDKITRlfnPYB46uXYGnsYinswnl3c+w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(23010399003)(376014)(1800799024)(36860700016)(5023799004)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(261102123227099003)(56012099006)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	p99T36rjitsrodYpdZU7gO2ZPPScWi7PMxWHnq5ULuSL6ql06L0LV2N9ZahuE7w+JrvMTZsLukfiLBHen12P8Khn/4pvwSC+zBsbQnZdHCb94nCccMV5NTRK41Y3hwE8kqgBxCi3+GcmOBQoXs/KKK2aLmgfQe4CXK7hk1Y9DtEH6GfraMTEa/Fv/GcIqxdJRZHpoEL7cks5mFCsbp8/TgMw71jXURymO9QbsiIHIWt0ScCmtgXRZ+KjayFhHqpXiBQJFb26CCbGBFojnPJ16nz5hqVuVErYbXsoSwSe4UKdNduMbAOU43qrxxEavMuXTLdiJA0tVfFqDamw+q6kj1nH3nqraw6Jtcy96b3miay76L+53m9I3ojVobrBkzoXtuRr0lqUXl4gC4jv5QPAIEwXzW066+y70VbcTwGc5ly5hMW5VHIUFAlR5ZOCRf5I
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:43:49.8031
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ed30221-f7a9-4278-d1ae-08df542511d1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000A6730.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7506

pghot was a subsystem for hot page tracking and promotion. It
collected memory access information from multiple sources, classified
hot pages resident in lower-tier memory, and promoted them in batches
to faster tiers via a per-lower-tier-node kernel thread (kmigrated).
It also moved the hot page promotion engine from the scheduler code
and made it available as generic promotion engine for all sources.

During the pghot talk in LPC 2026, it was suggested to reduce the
scope of pghot to just asynchronous hot page promotion to start with
and get that merged first. Accordingly this patchset just retains the
mechanism to record the migration requests per-PFN, which the
kmigrated kernel thread later refers to, for performing batched async
promotions.

No changes are done to the NUMA hintfaults based hot page promotion
mode (kernel.numa_balancing=2) except for handing over the migration
step from NUMA hintfault handler to per-lower-tier-node kernel thread.
Some behavioural changes to tiering mode are described in patch 4/4.

kmigrated needs to know which pages need to be migrated and this
information is stored in per-PFN migration records. Each record of 4
bytes stores the target NID and migrate-ready bit. The records are
maintained within a per-section map hanging off the existing
mem_section data structure. The map is RCU-protected and also carries
a section-level "hot" flag used to gate scanning by kmigrated. At 4
bytes per PFN, migration records result in 1GB memory overhead for
1TB of lower-tier memory. Additionally the one hot bit for sub-section
size of 512 pages would need 64KB for 1TB memory.

The tiering mode of NUMA hintfault handler calls this pghot API to
request async promotion:

/**
 * pghot_request_promotion() - Request pghot to asynchronously
 * promote a page from lower tier node to a top tier node.
 *
 * @pfn: PFN of the page
 * @nid: Target NID to where the page needs to be migrated
 */
int pghot_request_promotion(unsigned long pfn, int nid)

This API stores the target NID in the per-PFN migration record and
marks it migrate-ready. The kmigrated thread picks it up during its
PFN scan and promotes the page.

Test results summary
====================
All runs are on an AMD EPYC system with two DRAM nodes and one CXL
node, comparing NUMAB2 on the base kernel (sync, migration in the
hint fault) against async-mig (kmigrated, default batch of 64).
Detailed results for each benchmark follow as separate replies.

- memcached (8 worker threads, 100K GET/s fixed, 69 GiB promoted):
  While promotion is in progress, client p99.9 stays at 79-85us with
  async compared to up to 198us with sync (4K). With THP, it stays at
  90-104us compared to ~170us. This is at par or below the no-tiering
  baseline. Async also reduces the total promotion work, from 59.3s spent
  in faults to 17.3s in faults plus 22.6s in kmigrated.

- Redis (single-threaded, 100K GET/s fixed, 77 GiB promoted):
  With async, during promotion, the client p99.9 drops from 170-359us
  to 58-64us for 4K and from ~285us to ~61us for THP. This is close
  to the no-tiering baseline.

- Pointer-chase microbenchmark (32 threads, 2M promotions):
  Time spent in page faults drops from 21.8s to 1.9s (mean fault latency
  10.4us -> 0.9us) and kernel CPU spent on promotion from 23.3s to
  6.8s, with no change in completion time. Batch size 64 costs about
  40% less kmigrated CPU than batch size 1.

Compile test summary
====================
The series was compile-tested across the relevant Kconfig combinations on
x86_64 (gcc and clang, W=1) and cross-compiled on arm64 (4K, 16K and 64K
page sizes). Combinations of NUMA_BALANCING, NUMA_MIGRATION, MEMORY_HOTPLUG,
MEMORY_HOTREMOVE, MEMCG, TRANSPARENT_HUGEPAGE, FREEZER, DEBUG_FS and
PREEMPT (full and RT) were verified, including each of these disabled in
turn from an everything-enabled baseline. Builds with DEBUG_VM, lockdep and
PROVE_RCU, KASAN and KCSAN were also done. Since PGHOT is a hidden symbol
selected by NUMA_BALANCING, an existing config with NUMA_BALANCING=y
resolves, via olddefconfig, to PGHOT=y (with SPARSEMEM=y) and builds
cleanly, while NUMA_BALANCING=n leaves PGHOT off. PGHOT cannot be enabled
on its own. Kconfig resolution was also checked on riscv, powerpc, s390 and
i386, including FLATMEM requests. allnoconfig, tinyconfig, allyesconfig and
allmodconfig were also built, as were 120 x86_64 randconfigs with
NUMA_BALANCING forced on. No build error or warning was seen in any file
touched by the series; the few randconfig failures were in unrelated drivers.

base-commit: 4405c18c95d2d0f99f6c581ef0ee8591a1aa6ccd

Bharata B Rao (3):
  mm: migrate: Allow misplaced migration without VMA
  mm: Asynchronous hot page promotion - pghot
  mm: Switch NUMA tiering balancing to use async promotion

Gregory Price (1):
  mm: migrate: Add promote_misplaced_memcg_folios()

 Documentation/admin-guide/mm/index.rst |   1 +
 Documentation/admin-guide/mm/pghot.rst |  44 ++
 include/linux/migrate.h                |   1 +
 include/linux/mmzone.h                 |  14 +
 include/linux/pghot.h                  |  91 +++
 init/Kconfig                           |   1 +
 mm/Kconfig                             |  11 +
 mm/Makefile                            |   1 +
 mm/huge_memory.c                       |  23 +
 mm/memory.c                            |  23 +
 mm/migrate.c                           |  72 ++-
 mm/mm_init.c                           |  10 +
 mm/pghot.c                             | 837 +++++++++++++++++++++++++
 13 files changed, 1127 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/admin-guide/mm/pghot.rst
 create mode 100644 include/linux/pghot.h
 create mode 100644 mm/pghot.c

-- 
2.34.1

