Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113857;
	b=RyVxrgHzdefTiIt/WUYv+lMnkEzasvZ3NoQNYaPL+pH1DKWZN1jmQr/i5HrfDngRy8AR
	 WmzL3V71NlA+oWLbjhUKJKkA/h7oRHTPr0jXh3/+Wt4Qj6Et9P8ky3kam1t8zc6+d+ySr
	 wkTQDaIIX0GkMRY+bp5jJUrZ62xRwYMxcwPwIjLV9TFspriA5jS3QAgCab8VPn0mALBhI
	 V2IQiUfbJIOocq37TKcASjO/xzcUH0OWAO/E9NvaX9f7JQgRz7ekBVM8YC+foBTKfZE/1
	 CH4vFMCZP82T0a24Fyx39IUoKBX9mXJT7CXGZwYj97f1IWz5qDRf0fI4nva7x7/2D7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113857;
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
	bh=rHqD+Y6PgcLQCCEaAw1vRNnCHUqfXDdOMiJ+j63Km58=;
	b=A0mqcAIkSslabZS53Hleg9ka+j4bipllu8vy259QjxuIOX3g8rUK6ni787cwPzi9Y6Yv
	 icTQCqTjPufaxHlvy/5OeOkVas8S6OZun7/DYZuP5AG8G61WWZT3scTecwqMag5mae+m2
	 CF2+sCqMIdQUgYakrv6OXLoZlNKwkAFLtDTXRzKAN3H6ebskETtBqwiaARhrCh8XPq6X/
	 ZI+A+kUq1NaIG2uksJkmx7459vlFQ0DuuAyDu7cEGxxtyshnAFhtqlioJjSvS0QZ0Pmp1
	 FmKZ1xrpOHeoJcodb6xy4YFHsZnOTFKWY6LrfGP3IiTUS7aVMeXwPxa9DqbAmGkT1yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U1LvbQnZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.20
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012020.outbound.protection.outlook.com [52.101.48.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C5D606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22C5D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U1LvbQnZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SZgEpDLTqm2ndXYbny6N84wqnYBytzqlf91nJoHBJRjqBoTgF6YRj6T0jmQ3OqKT52spl/2Qn8bDvRYT7IXpz2rFHNamscwDNT7CrbwEBDwk9AjEew6DXeOIrPTO/wUjgMV5lERYb+j6JFhX62sUCDS1cVu/L0kPjt9Kv5FsbGaRH0RIFXdrP1HOSiHUHvZsxKJP9lR4hn3CKi8wEj3kae2KYRKnoj//uBEpEIk7lWSMm6OipSETSJkA/VVQF1bf81A4VMJfLtlmSTpAIejhu08TIGVNT1w1mSRSuahB4B/GbbnMXQIObbhguOKpIHHroXLzkc04xdGqazsOTSsCsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rHqD+Y6PgcLQCCEaAw1vRNnCHUqfXDdOMiJ+j63Km58=;
 b=c839lRt1nSMgUKzrv0nweaf2MfqqSCgTS71/Yq9VVtI7kpPx8LkG1EXRQF/1iypX4YZ4jktJw9/mtLpiitk9tNt1hxtbsCtcArqrkWvMJNI/jigN0QSAQiIWE5afG58AGXrTCw75YClLXhnHXxkz9jRuZ67e6kM40UZXTXWplT0bq7mxiqooK25fY90oNUFWe8atVaPCKk3TIPU57NugBFEXA37B+4R9RQku7IKdZ+Ub5+SrcKXh812qNMmuYIWgH4gBr1/F4LSBHF0tc+FFpSn9dHuvizpcIRHwg5aHhqhSOVLhrwaCa0pfvNbIY56UxEZcTpIFvCyZ9nCdW88yeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=oracle.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rHqD+Y6PgcLQCCEaAw1vRNnCHUqfXDdOMiJ+j63Km58=;
 b=U1LvbQnZDkad/0m5xNt21mSpKvJRLDYUHO4yZOcdLqY+cJQasPMqpQBAkUSxGCCwkMdbBqtNcXjfUm/Bx9u2mDXDBQkx5AmeK+1GTYPJJvxBIODC44cSdBWe0BXoVNXVng2KhGKxe44IDw7JVNxKOjGy6ytnWeHjjbpdmtweJDE=
Received: from MN2PR13CA0005.namprd13.prod.outlook.com (2603:10b6:208:160::38)
 by PH7PR12MB7794.namprd12.prod.outlook.com (2603:10b6:510:276::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 08:30:46 +0000
Received: from BL4PEPF000003EE.namprd04.prod.outlook.com
 (2603:10b6:208:160:cafe::92) by MN2PR13CA0005.outlook.office365.com
 (2603:10b6:208:160::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 08:30:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL4PEPF000003EE.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:30:46 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 02:30:37 -0600
From: Shivank Garg <shivankg@amd.com>
Date: Tue, 1 Dec 2026 08:29:47 +0000
Subject: [PATCH v4 1/6] mm/highmem: introduce copy_mc_can_batch() and
 __copy_mc_pages()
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
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-batpagecopy-v4-1-dd82a573e573@amd.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113822; l=2516;
 i=shivankg@amd.com; s=20260518; h=from:subject:message-id;
 bh=JdFt4zgeZY/YfzcS4Q4YqQjjFtPpswBvf70fTp9Yxb4=;
 b=Z4BZxDubWj4f0XfS8Ou1WRSd5vkN4NcVSalzCCtzCF7Tpikl04niH2khgkv7wgYEYxYoTNnYW
 OyN8rhidLnBCH2iHnVG9NpdVOrppmNeLY+/IUU2WCQrwzC5U+RVEIAE
X-Developer-Key: i=shivankg@amd.com; a=ed25519;
 pk=2l2QGTeXuGkZTtfmx0nPQU8iFZfjYmX/ymMojitevx4=
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003EE:EE_|PH7PR12MB7794:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d0569cf-e780-4305-63bb-08df4f85657f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|7416014|921020|10067099003|56012099006|261028144727099003|261026135527099003|261021121427099003|261026130827099003|261021130227099003|261021133027099003|261022113327099003|261022115727099003|261022075727099003|261022105027099003|261021123027099003|261026140227099003|261102123227099003|261026121527099003|261021135927099003|261009223027099003|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	n5CMXSZ9zE9ltvfm56rC9cySbrVDDUhnbUTXup+r5W/HDUA0BCS+cil3EpZfntO2M0pRIOzSyh/e/BM6ScWELJM7XoOlh5xRD2GCDPzvaKoNpWVEMLo088AAVYKqpciwLyWex6h690+vyfll6192eZOuR22w4ZexHVxb0I39mpPBgzd8szYFxpWlTaM5yerUp1vBRbvnrapMpQlyxRYFibP+BMaLGqbDvAEH5fPNT7cJnkCH2Do2UXpMtiAZaDih717h4hoQ0ICWQJ/Mu00WabrTXxiTeQDlDa66qJh4WgNysQsLs7Z7H0+5252nTEAV4UGUs49gPKVAyWW8XuITQkPAahn9pJX4lRlmIQAsPWayjGnLS6K9iV6Xk3opEukANqAzkoKkIfUs19CphtXbWxM6e/pKPsuxXJaSFVVZAzUfdgJokP9x0T6d1RzKI7OCWAbO0dOOKydxxbEd6d+ZOs8e6FMLw5vfT3zhONgBUilfzKBsRdl70o2vrXHxC1281499Y+fn/4cDxGILlRr6kD2nmi6GYLRJD4CX8kO1AScgUleZF1sCkDUrGoh1oeGlwiEAkS7Frfm+qdpBZfP8QKdqQrPHNjpLYkI+wA6H8/BCrZaFnr6STv6QBQksHFI/MN45FDHzGBRsOpL6jyl+7FHIES+X2vRJgaFC8tm2iw0xMily/HDfIGOJlSCAbWynANUJwh9Y9nqFaI9vHFoThFrK862albUBWqk2yxT01HoixURwSyqiPKQi9tbs1viO
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(7416014)(921020)(10067099003)(56012099006)(261028144727099003)(261026135527099003)(261021121427099003)(261026130827099003)(261021130227099003)(261021133027099003)(261022113327099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021135927099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yCtTCvEnwRSyiv7mCNpEBl2MP6NsGqUCgjy4kLIfYAZThdFltdQ3nXo+qayFWeVxfPyv0zxCknUnviHsKq2d1eDFsyaNAU2Gsp7UMbkp8VLhsmj2zBi6vMEMQyI4dYUpzAYepROA0vihjBBgrizdbrOmvBGrMJuNwSzvaq/6vNGE9WhDYnFRhpMO280GVzt0ybMK9TkJHDzdaD6vsvW+TEukuFb99Ht6yMFAsOfAD+/ZnFErDCeNvavXx3Ez6Jne8u0vZTfgkTotfurijdDnXhARaLu/qDpQKHKwe5LNtYBmE4EG9WXL778viwgHXLKZxvK7m8tY2e6slViKBd2x2+KAZLjKiU/hw+YGtqAhsV7c1aFW2putwpZOcg6bZ38547rsurq68x701cPNwMYkHgVMSnpd2gD9W6RejQY7xftbzt+9jHvp+yxc8hkFznsx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:30:46.1534
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d0569cf-e780-4305-63bb-08df4f85657f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003EE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7794

Copying a page range with machine check handling one page at a time, as
folio_mc_copy() does with copy_mc_highpage(), makes one
copy_mc_to_kernel() call per page. Each call pays the startup cost of the
string instruction ("REP; MOVSB" on x86 CPUs with ERMS).

Add copy_mc_can_batch(), which tells whether a page range can be copied
with a single copy_mc_to_kernel() call, and __copy_mc_pages(), which
does that copy. On a machine check, __copy_mc_pages() queues the
poisoned source page for memory_failure(), as copy_mc_highpage() does,
and returns -EHWPOISON.

copy_mc_to_kernel() cannot reschedule, so batching requires
CONFIG_PREEMPTION, and the pages must be in the linear map, so it also
requires !CONFIG_HIGHMEM. Since commit 7dadeaa6e851 ("sched: Further
restrict the preemption modes"), x86 and powerpc, the only architectures
that select ARCH_HAS_COPY_MC, only offer the full, lazy and RT
preemption models, also with PREEMPT_DYNAMIC, so they can always batch.

The following patches use them for the page range copies
copy_mc_highpages() and copy_mc_user_highpages().

Signed-off-by: Shivank Garg <shivankg@amd.com>
---
 include/linux/highmem.h | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index c3240f70471d..1bb0c1b707e3 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -490,6 +490,32 @@ static inline int copy_mc_highpage(struct page *to, struct page *from)
 }
 #endif
 
+/*
+ * Return true if a page range can be copied with one copy_mc_to_kernel() call.
+ * That call does not reschedule, so the kernel must be preemptible, and the
+ * pages must be in the linear map.
+ */
+static inline bool copy_mc_can_batch(void)
+{
+	return IS_ENABLED(CONFIG_ARCH_HAS_COPY_MC) &&
+	       IS_ENABLED(CONFIG_PREEMPTION) && !IS_ENABLED(CONFIG_HIGHMEM);
+}
+
+/* Only valid if copy_mc_can_batch() returns true. */
+static inline int __copy_mc_pages(struct page *to, struct page *from,
+				  unsigned long nr_pages)
+{
+	unsigned long len = nr_pages << PAGE_SHIFT;
+	unsigned long ret;
+
+	ret = copy_mc_to_kernel(page_address(to), page_address(from), len);
+	if (!ret)
+		return 0;
+
+	memory_failure_queue(page_to_pfn(from) + ((len - ret) >> PAGE_SHIFT), 0);
+	return -EHWPOISON;
+}
+
 static inline void memcpy_page(struct page *dst_page, size_t dst_off,
 			       struct page *src_page, size_t src_off,
 			       size_t len)

-- 
2.53.0

