Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113862;
	b=4QzearNPai9pZfRmAqk03GZsOg9/SFdie5XPorNk/rUORhSnLHA8SNC5Uksor7c8XQG1
	 3IRvw6Eah2EaHMGkUZm2HRSzoLZMnxArtyf9QEO/3nnPMSFovYQqtiji+QsewyaifySut
	 tEpSy2F2rjK/qIdPjcx40bTNZYqnoRvWEgGqf5zuo713nd8Cigy1elA+zcz6PeNjvy2dg
	 i9GpM+48sRm97mUhpRfcnCjNzgBrcPdwpin8g49S81chlWyu5SJxtWmnRGsNOKPveJQoj
	 eyvId2k95lq4jm/KMIM5tcaPOhg5Ncoon4fIYc7k6c8jncBAS1c/WqwTqTP5NG97T2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113862;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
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
	bh=Dbani7VxLWOcRF84fgFTRYjY2lUdv92lLZZRdbmIz5E=;
	b=TRdr6ahPdQZKZ41BkUmV0gq9U37nb1JeS5ZbTiuTCihXLGXDo66lRGNsTgPNZLybios6
	 uHqUuz2HqAFwEiJWwCkST8YNxx/g/gCZZTbC3n7mYB6SJ0I+XG387pPLhQVZGqvXmqPv8
	 4Hh8KcRHjVToUkZgJWsgSVWv+bPE9105/hmcL2KhobqBrn2ZlViqvj1iaKKGXebTQHAM0
	 03Beutw85iC9EssLmOYpiiUE6TR4qfq3fRBk6kR0G99wgtJMiFWiAwk9i6ATH4dkEjFIM
	 Ri0b9rKBNAscvVVyEnGjItMiNpuwTgRpvfo9cj/iR12N3UcODm0Wc7zRErOl5o03PcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xsBFKXtg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.22
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013022.outbound.protection.outlook.com [40.107.201.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566CE606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 566CE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xsBFKXtg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aHFD4Mgb5ivXy/Ypss0IId9IRfmnYQjLEuZCxgktblZ6QEhRKbIf4PwiY+IPr5cwBezEx9sT3BJHrdu6GazF8p2avyjYfomsV1nn7QRZF2tuZEnOEBPl71xcEJDhyi26xSgGQulb1aRzi4VEgCFDdOgn5IpxBD7GcJjPi+l4asK9P+nmnmpj6cX1ETQILolOf8gs4nyGOB/sBdQ0vkJjDp5eKa3WqW33ULG3oj7lwe1J+NVf/r+ZxpXh+XiIWVaDkz4tGVfmdMfSE225GJ1XkqsM/joDgIuFnjJEaff8Z1p67z4sSI1aBPhZY6HjE9u2fZ2/QRlvWydOtbw6atvg8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dbani7VxLWOcRF84fgFTRYjY2lUdv92lLZZRdbmIz5E=;
 b=TFw67CLucSO2bW6svDiqooZcim6VhjNy+5TyYrYG4AY+sNq+SJqZ0AXHKrMg4nn7TDFYyXzthom/c9pHiWj3CNqD9aXta3vyyJ0R3JelkpU2iQk9fWW2Q1WvQZwAA40JIcKXCPa/AwVfrScvnBiD6umAw3GeKD63GNgeps/p7h+WW0OIj2eHCjPlM5CH9B4QUZxNYP1BDDz2WhESlCQqoow5dj5w4pLMMp2Jbpdvg3T0uBYMuPawmZrJ53c91AVEwtKiZt0oxdv8uTUsCGPky6i2csQ3i2g4Ux54PTVzETWTb7yTE3MvnWo0qUq76CQjHmyZqhA37zkyWDrleuTCog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=oracle.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dbani7VxLWOcRF84fgFTRYjY2lUdv92lLZZRdbmIz5E=;
 b=xsBFKXtgopZIhz4kNCHzzWipubUAsrx5zHvTOmGj1r9tUYr0T2QCJR0QBYgsO+JlxROIrOoq0qoaTdJR0AF8iw0bFtcOV8IxeTChK0CH8sQlZEVN/BeQ/rkg+Asbp42lmTJsLUD3aQ/UwGZ1kbVPd8qJI553CqKaC6Q6Ttyo33I=
Received: from BL1PR13CA0015.namprd13.prod.outlook.com (2603:10b6:208:256::20)
 by SJ1PR12MB6338.namprd12.prod.outlook.com (2603:10b6:a03:455::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 08:30:55 +0000
Received: from BL4PEPF000003F3.namprd04.prod.outlook.com
 (2603:10b6:208:256::4) by BL1PR13CA0015.outlook.office365.com
 (2603:10b6:208:256::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.8 via Frontend Transport; Tue, 1
 Dec 2026 08:30:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL4PEPF000003F3.mail.protection.outlook.com (10.167.249.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:30:55 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 02:30:46 -0600
From: Shivank Garg <shivankg@amd.com>
Date: Tue, 1 Dec 2026 08:29:48 +0000
Subject: [PATCH v4 2/6] mm: introduce copy_mc_highpages() and batch copy in
 folio_mc_copy()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261201-batpagecopy-v4-2-dd82a573e573@amd.com>
References: <20261201-batpagecopy-v4-0-dd82a573e573@amd.com>
In-Reply-To: <20261201-batpagecopy-v4-0-dd82a573e573@amd.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett"
	<liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
	<rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko
	<mhocko@suse.com>, Borislav Petkov <bp@alien8.de>, Ankur Arora
	<ankur.a.arora@oracle.com>, Dave Hansen <dave.hansen@linux.intel.com>,
	"Thomas Gleixner" <tglx@kernel.org>, Bharata B Rao <bharata@amd.com>,
	"Hrushikesh Salunke" <hsalunke@amd.com>, Ingo Molnar <mingo@redhat.com>, "H .
 Peter Anvin" <hpa@zytor.com>, David Laight <david.laight.linux@gmail.com>,
	David Rientjes <rientjes@google.com>, Linus Torvalds
	<torvalds@linuxfoundation.org>, "Teja Vojjala" <tejavojjala@google.com>, Huan
 Nguyen <nhuhuan@google.com>, "Pedro Falcato" <pfalcato@suse.de>, Peter
 Zijlstra <peterz@infradead.org>, Zi Yan <ziy@nvidia.com>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, Ryan
 Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song
	<baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, Usama Arif
	<usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Ying Huang
	<ying.huang@linux.alibaba.com>
CC: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, <x86@kernel.org>,
	Shivank Garg <shivankg@amd.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113822; l=4399;
 i=shivankg@amd.com; s=20260518; h=from:subject:message-id;
 bh=wKjD60jLv3D2m1cz6dPFXigQFxu601c28cxpBhYgPNY=;
 b=M6Fe+F9lZ7g2vqM2KTAThLWPFm5IIRElWHsvPpuzCwFKucMmh2JfCQuiD/gTAxwf0VFgeu8Nj
 6ITaMlYzjsGA5pn11Hp8DAFk8uyW1594tHLDy2Mc0W5Ji/CfiCDaqrb
X-Developer-Key: i=shivankg@amd.com; a=ed25519;
 pk=2l2QGTeXuGkZTtfmx0nPQU8iFZfjYmX/ymMojitevx4=
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F3:EE_|SJ1PR12MB6338:EE_
X-MS-Office365-Filtering-Correlation-Id: 031e2868-568e-429f-bb9b-08df4f856ad8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|36860700016|82310400026|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|921020|10067099003|261026140227099003|56012099006|261102130727099003|261102123227099003|261026121527099003|261028144727099003|261021135927099003|261026135527099003|261021123027099003|261022105027099003|261021121427099003|261021130227099003|261021133027099003|261026130827099003|261022075727099003|261022115727099003|261022113327099003;
X-Microsoft-Antispam-Message-Info:
	eEiGlJMOsy/d2oG5uexjY/zn6gAYA4AHSAzQ91aLPSblWbOSzogBVvclzGwmDhWEZ4ZmVG978NsBwBrlQhJU3kAAEUCEXC1COMC+Xh8UPF71JhsO81ZgZZydK5kiMOj3MLRZDEKdC8/M9mF9OJkkBKEE77jM2m/AxDvJO1mjBYaYpEEJCMb/ON9J9UDH8OiN2xCPjH0lQO20CLyQd459gGsVlkTEq2x9NS+BhT+cZnTEsQFKTr+TaDhg2MfZO4cjAeyHxKLbfsFTQAVpvWANcV4C93MJ65jjPoGUpiN8rttYCUZJqlfVTaS4/KvaxzTcics/MyJZYaT3rRu1jMtJjQVJTa7a9Jkl5LvPwK+KDw4AC+GPBpo8acBRpIZ7hn+CoiWC0qVj1YGx2fHe/Q0SJt1JMxNRDC4ktQ9pIts3Qq01zTub6yJL5l9iLV2MuNBa94wZPlcVffUSN+rvlTAGf0TdmH9SbEqHX6ePeztB/8l4sMQoxfgHbQTurApe4NzOdl11m+WU+G0zTRYsEAvZwcfmNAfA4+ePAkCU7Jy9GdMvj+ZDmOrtnfLN8qb0CrKgTv+zh1TR1fNB7SpWierRM3fhxKAMCe2lF9vN5LlIs3/l0sBrSpg5K/fg1ede+exarztRPI58ZbenWR5UbrmNRbf561i8lp5aGGgtKVE58kNNjYUaIpVtVg9rxQ2+BMt5PYEXd0ZMQ4LepFLkztxroccjF5DCg9fPxW7dCUboBLntpF8TuTIHvlw6q3+Nc5YZ
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(921020)(10067099003)(261026140227099003)(56012099006)(261102130727099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021135927099003)(261026135527099003)(261021123027099003)(261022105027099003)(261021121427099003)(261021130227099003)(261021133027099003)(261026130827099003)(261022075727099003)(261022115727099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MIiSHhlH+RKjfj9WpElDoq9C2Pfvvog1mGMM0Tie6TNdyW6yL9M8sR/L8ZyKfqKenEG3bNqLYe7DbWqTznXYupXviXCoUTSv5QK3kAL3zPdfIm5hhLz+JGJtTJThAUTz7HTIPHoLgE1YJl/4OBqxUJOKAxe/3k7MAFGJzmuCL5yRMWb74tWQP9N+YYinxJdaFIsVNKSsyBRdKKpHJ4wzCc3sdkYbkxCObiRubtCkJodpsNbDktKZyvv1pdK8/WpDqulILMZST/lDh9YbI1SQC02eScDHEI67NXMdb15+Uz483UjRFBVrIxOGVORIOguXEsoiu5jqR1bf5Fn4ugdejC/p7QzWZjvz1S3J2NXdeUWUgTCP/ZBuHA77ciPbboVgV+DmMgJwdGQGLWL0T1wW3uF5HuNIDsTczrQcH3UMvHkDXJD18VrRMoOx9pCDdQDE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:30:55.1294
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 031e2868-568e-429f-bb9b-08df4f856ad8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6338

folio_mc_copy() copies a folio one page at a time with copy_mc_highpage(),
so a 2MB folio makes 512 separate copy_mc_to_kernel() calls. Each page
pays the startup cost of the string instruction ("REP; MOVSB" on x86
CPUs with ERMS) plus a cond_resched().

Introduce copy_mc_highpages(), the page range variant of
copy_mc_highpage(). Where copy_mc_can_batch() allows it, copy the whole
range with a single __copy_mc_pages() call, so the CPU can optimize for
the larger extent. Otherwise, fall back to copy_mc_highpage() one page at
a time, with cond_resched() before each page, as
clear_contig_highpages() does.

Switch folio_mc_copy() to copy the whole folio with copy_mc_highpages().
On a machine check, it still returns -EHWPOISON.

On an AMD EPYC Zen 6 system (single socket, NPS2; nodes 0 and 1 are
DRAM, node 2 is CXL), a single move_pages() call migrates 1GB of
anonymous memory, as 512 2MB THPs or as four 1GB hugetlb pages.
Throughput in GiB/s, mean ± stddev of 10 runs:

2MB THP:
  direction         base            patched         speedup
  DRAM0 -> DRAM1    19.57 ± 0.17    27.51 ± 0.78    1.41x
  DRAM1 -> DRAM0    19.44 ± 0.12    27.33 ± 0.27    1.41x
  DRAM0 -> CXL      18.66 ± 0.18    26.90 ± 0.51    1.44x
  CXL   -> DRAM0    15.38 ± 0.59    16.60 ± 0.24    1.08x

1GB hugetlb:
  direction         base            patched         speedup
  DRAM0 -> DRAM1    20.34 ± 0.13    53.88 ± 1.48    2.65x
  DRAM1 -> DRAM0    19.10 ± 2.65    53.78 ± 0.55    2.82x
  DRAM0 -> CXL      19.53 ± 0.08    44.10 ± 0.19    2.26x
  CXL   -> DRAM0    16.41 ± 0.07    20.89 ± 0.06    1.27x

With node 0 limited to 16GB of free memory and demotion enabled, a
single thread bound to node 0 writes 96GB of anonymous THP memory, so
~80GB has to be demoted to CXL. Median of 10 runs:

                               base        patched
  kswapd CPU time              4.25 s      3.44 s     (-19%)
  kswapd CPU per GB demoted    63.6 ms     44.1 ms    (-31%)
  demoted by direct reclaim    14.1 GB     0.46 GB
  allocstall                   7427        370

With the patch, kswapd keeps up with the writer, so the writer rarely
falls back to direct reclaim.

Signed-off-by: Shivank Garg <shivankg@amd.com>
---
 include/linux/highmem.h | 35 +++++++++++++++++++++++++++++++++++
 mm/util.c               | 14 ++------------
 2 files changed, 37 insertions(+), 12 deletions(-)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index 1bb0c1b707e3..6d5f3fa320d7 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -516,6 +516,41 @@ static inline int __copy_mc_pages(struct page *to, struct page *from,
 	return -EHWPOISON;
 }
 
+/**
+ * copy_mc_highpages() - copy a page range with machine check handling
+ * @to: first destination page
+ * @from: first source page
+ * @nr_pages: number of pages
+ *
+ * Range variant of copy_mc_highpage(). On a machine check, the poisoned
+ * source page is queued for memory_failure().
+ *
+ * Context: Process context. May sleep.
+ * Return: 0 on success, -EHWPOISON if a machine check was handled.
+ */
+static inline int copy_mc_highpages(struct page *to, struct page *from,
+		unsigned long nr_pages)
+{
+	unsigned long i;
+
+	might_sleep();
+
+	if (copy_mc_can_batch()) {
+		if (__copy_mc_pages(to, from, nr_pages))
+			return -EHWPOISON;
+		for (i = 0; i < nr_pages; i++)
+			kmsan_copy_page_meta(to + i, from + i);
+		return 0;
+	}
+
+	for (i = 0; i < nr_pages; i++) {
+		cond_resched();
+		if (copy_mc_highpage(to + i, from + i))
+			return -EHWPOISON;
+	}
+	return 0;
+}
+
 static inline void memcpy_page(struct page *dst_page, size_t dst_off,
 			       struct page *src_page, size_t src_off,
 			       size_t len)
diff --git a/mm/util.c b/mm/util.c
index 338f259b0035..d13e10716e2d 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -776,18 +776,8 @@ EXPORT_SYMBOL(folio_copy);
 
 int folio_mc_copy(struct folio *dst, struct folio *src)
 {
-	long nr = folio_nr_pages(src);
-	long i = 0;
-
-	for (;;) {
-		if (copy_mc_highpage(folio_page(dst, i), folio_page(src, i)))
-			return -EHWPOISON;
-		if (++i == nr)
-			break;
-		cond_resched();
-	}
-
-	return 0;
+	return copy_mc_highpages(folio_page(dst, 0), folio_page(src, 0),
+				 folio_nr_pages(src));
 }
 EXPORT_SYMBOL(folio_mc_copy);
 

-- 
2.53.0

