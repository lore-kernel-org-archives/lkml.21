Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113873;
	b=UC1xBlQCGtpmVWRraFqJnmEe9gGljXP3OWvOPEumFPCTYVTrdB2gMB+DQJCg1/PWzYYY
	 VLEn3W/BFMu57HNowY99DqId/6FRss/GWu1JjxX5ta5dae2ApYE3y5pIMMfTGwJ8g8oOA
	 cGmARVnfyVvZZpzPch+mME42ztSGytRJKYiWFjRtizXSEFdKPLZmlyy4SxF/h90iC+gId
	 Tur8jCxLDnHgCvC0hVQbWum6h1bphPWozqQLYGhv/C/NukymLsmqpGBMbENccKqHe3S1m
	 s37kBABi9QHwWHnU+aZyySvETXvCY9n7ja+CBNt+0RMRLCmIQwxwE2lyDQFmCe7798w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113873;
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
	bh=XQYKqdoPrOA2scclbkFEDMptJfZ7HHy0ynDeqdj6dOk=;
	b=f2UAQ/EymiruaMn/nOrvXrWlXYWLezxP3T9tk6YehTIr+xp44ivxD6RpnZC6i88zDkBz
	 2Rgib0b0I3B2RL/bOK9mXvf5IWZjWaSVmZKsc7LZFf9o0uQ3AihNymWP+JTEndZqYitAg
	 JadHuK9hi4jtgwsPObrWONBqv/9G1GC5hQQbEFGB8nD6gOz1GMVXzm4wa26taNG/85grB
	 tIiXHpKZWlRu0/fjl/y9wonhpY+V+PqrKXMUM1gpgOmMzSXaLVoyMhLKVSRslvcfXfc9x
	 U7Q6PC5b+L1bTSgY2Nn6h7JIV0HFqMb7e239CU52rRKBvZdQyK48iAHa6S6N+g1wLCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y7kq7uVC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.15
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011015.outbound.protection.outlook.com [52.101.57.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D8B606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5D8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y7kq7uVC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YuxJHw85iuw18eFHPXtN33Gv6XU+78uqapPi++utaLXizWEomNxdGVd8gjKgI4chts0+L7W8LTzXQWklnGEaMZqRF9gCaEAlb12UhsbObrPSwcUz0bsSXpU17T1cKUAHdXMd/goqTabvfIuupVnPaw4crHiGdsqpjiJqPF/xzoxg35Zut/cBSvGm5+IZ5PsHr18Jp3jw0C8mhxH4/BfeGJp9uM4xAHiV/rHdzUTnIoZzAm3/U+X+Nwf07ch6zN8tmz1Qf7KEZYeL+RSiqmQaZ6MMnYV434CKm8v53CIw5VBhAoqy07kt+cfiRwJJWHZS6d+eZ30IE8Xmpm1vPjhuDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XQYKqdoPrOA2scclbkFEDMptJfZ7HHy0ynDeqdj6dOk=;
 b=mzVU3OZBXdvcPaNgzFDiRrhRhy3FN638sRmcLhXd5il42k1uEbugE1XPa9fFSmmEOodfDCIGFA/EwwlPpdg2Rz2pfw5pENE2rsWOIY//ZdXK4Ig6aTTZdxsioLd+IvOXTM+f1BcJOR2YKRdl7WtrojUIRijON45bsP/EENm6atmrjusDaz+0olEeOtaXhGcxGU+YIkPQxl8kP0LhTB1kn/k4HzG+NSMBfezoDpf7zwubSgXsprr6vc9uRj3qKtv+XRFeDhN3BJRH56VHaMgHnpq7/qMDja/4l4rs0DXkn+dUgGk+5Flq2sXAn72Hs5X42MQa0AUNHG3BaeG1UnkaMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=oracle.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XQYKqdoPrOA2scclbkFEDMptJfZ7HHy0ynDeqdj6dOk=;
 b=y7kq7uVC7C+WTwx+0Pb3XQvzOFZtg/xeE+iRne3CWw6on+p3p7cQYkGvzEB3LEaCiWTBITT6wVMR9uebrcHp3BWpXtowXup6lmXvHOsrRHwL2MhwNl5QERyRyF2m+246mJMUxBZyl9dGZVsFefg/xtcLxWPw6kYm4y6ssmuS0a4=
Received: from MN2PR04CA0003.namprd04.prod.outlook.com (2603:10b6:208:d4::30)
 by DM4PR12MB6328.namprd12.prod.outlook.com (2603:10b6:8:a0::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 08:31:06 +0000
Received: from BL4PEPF000003F5.namprd04.prod.outlook.com
 (2603:10b6:208:d4:cafe::94) by MN2PR04CA0003.outlook.office365.com
 (2603:10b6:208:d4::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 08:31:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL4PEPF000003F5.mail.protection.outlook.com (10.167.249.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:31:06 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 02:30:55 -0600
From: Shivank Garg <shivankg@amd.com>
Date: Tue, 1 Dec 2026 08:29:49 +0000
Subject: [PATCH v4 3/6] mm/khugepaged: copy each folio with
 copy_mc_highpages() in collapse_file()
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
Message-ID: <20261201-batpagecopy-v4-3-dd82a573e573@amd.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113822; l=2271;
 i=shivankg@amd.com; s=20260518; h=from:subject:message-id;
 bh=NCgjJ05VWzuIUapqof5vcQgkrHvuIHPIpHDU/SOuP6Y=;
 b=44q03sZ3XUPmla8YIT40UKliWFTdqcVidqucOvCR7R4TE/T/sC/Ecv8BJWtmAQWHIKS7204Am
 RfKGyJHc1HUCmV9rkzelCwWxXWqhGk93j4O2Xd73foia42WrW0pCcTj
X-Developer-Key: i=shivankg@amd.com; a=ed25519;
 pk=2l2QGTeXuGkZTtfmx0nPQU8iFZfjYmX/ymMojitevx4=
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F5:EE_|DM4PR12MB6328:EE_
X-MS-Office365-Filtering-Correlation-Id: afc49022-9695-4cad-f346-08df4f857185
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|7416014|11063799006|18002099003|921020|22082099003|56012099006|10067099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	5jlmboTUA09tt+tcdN2nbRjpg7021Jvug5CmNRjcxgvQjsQbWnzqyQpkFnbuvlbaWu8F2nIfdAoCRVmpagBhMjO45hd3e2Q+3rBfWS0ZqO5mZjt3H/Ss6U2a30QCNQzJmy106iRadkRatx0cHi3sv8ZWugBZNQEhIkvnlJ4Tlf1HK3iTY8zkBlarospE52WKsjv0dC00pdaSjBxHYVNo8AcgMheZN8TsSjOcWArAIneYh2+5esTK3/+YevmVp52lYbcg2hjLIQ0S6qimeGZEAwn4wh7Gbv3EvRCUaLe4ODcRyPEu4Hcbdkdo7+p37sG3n83vW0GGztakO8WK1giQq370qCh4SORywF6BGVBt1d6h5sPjeGKzWCG6KnsKKYCaIZLP25kwozzYq9BGTKvq8BpPYaQa6y9+m4BcNa/0QD6Y6w6wcVje1bvHvNX+TvUQuPoP/ZbUTNhgrqn9u/aoAkGsUnpSBeyo6VAA2iUxTRig+xExm/vq3u/PAb+TvFDjb/GwAzTbquEX+U3oxc9sAv9KsznP4sk25a9+Np9dixDpBqYLufaqdwHFXr6FASQZaIj1b3gjOwOKpvBcXpyPW97q3WnWZwbpPfdSlf3Dzt3VTQ0zeakQOJbFw4TrAjjIzPwRw7MNVkkv110965Pf+yBO68gnt3CwxO9DP2qr5DwSnHK6cIRW0HnTbdzMGGv1s0qAniFZPAVThR3EEO492VC2qywL7aL26VUBx/ubAJkUIWQocpRaBQppazm/Csss
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(7416014)(11063799006)(18002099003)(921020)(22082099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	j/BU8rCHC538zTR5xR+QcU2es0JvdhQgmJj6A+RtFHiQ6ibNVpf1HTkvYGBi0X4dUAdnjQu/jrsVAaFuSTxwzj0UwXXZE0/OqMblrmljrFbilhV1SaQBrdX8t6+tT0Zi2C7GsL8yzisvQ1cYO99DKH8QCcpUP/QY+csKiy2ciLAgnRapM1MoUM8SYWBvktEpQfrQ5yZlhOEvkcduD2VOqfoz2PfrFg9MbPc9Ijl3XntgcPUIb2YV+owmiB4igD3mJSKNm+dQCUykWJPoM5Wx4BUhrrm7cOLKgGwE93mXI4BmDDbxaZ45HmnqaTZG3mjEgcEnHn/mYhrP+TQf+20FTU3BAvm75T/5ER/lzgTYAAXlMgOVXAqMPUUnIDZddoZpHUHwbDZsBFXSlUOBGDU0acoH13vse3woh4Xpq4zKdc68Vaypx9g/hz4dB4mnkuO+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:31:06.3419
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: afc49022-9695-4cad-f346-08df4f857185
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6328

collapse_file() copies the old folios into the new folio one page at a
time with copy_mc_highpage(). Replace it to copy each old folio with a
single copy_mc_highpages() call instead.

Where copy_mc_to_kernel() is available, the folio is copied with one
copy_mc_to_kernel() call, as folio_mc_copy() does. Elsewhere, it is
still copied one page at a time, now with cond_resched() before each
page.

On a machine check, copy_mc_highpages() queues the poisoned source page
for memory_failure() and returns -EHWPOISON, as copy_mc_highpage() did,
so collapse_file() still rolls back with SCAN_COPY_MC.

On an AMD EPYC Zen 6 system, a single thread bound to one CPU runs
MADV_COLLAPSE on a 1GB tmpfs file (huge=within_size) whose page cache is
made of folios of one size.

Time per 2MB collapse (in microseconds, mean ± stddev):

  folio size  base           patched
  4KB         234.0 ± 2.7    237.0 ± 2.3    (noise)
  64KB         95.2 ± 1.8     89.0 ± 0.8    (-6%)
  256KB        69.1 ± 1.6     62.7 ± 0.5    (-9%)
  1MB          68.2 ± 1.5     60.6 ± 0.3    (-11%)

Signed-off-by: Shivank Garg <shivankg@amd.com>
---
 mm/khugepaged.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 93d4a6f159e8..06663bb9dbe6 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2530,7 +2530,7 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 	index = start;
 	dst = folio_page(new_folio, 0);
 	list_for_each_entry(folio, &pagelist, lru) {
-		int i, nr_pages = folio_nr_pages(folio);
+		int nr_pages = folio_nr_pages(folio);
 
 		while (index < folio->index) {
 			clear_highpage(dst);
@@ -2538,14 +2538,12 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 			dst++;
 		}
 
-		for (i = 0; i < nr_pages; i++) {
-			if (copy_mc_highpage(dst, folio_page(folio, i)) > 0) {
-				result = SCAN_COPY_MC;
-				goto rollback;
-			}
-			index++;
-			dst++;
+		if (copy_mc_highpages(dst, folio_page(folio, 0), nr_pages)) {
+			result = SCAN_COPY_MC;
+			goto rollback;
 		}
+		index += nr_pages;
+		dst += nr_pages;
 	}
 	while (index < end) {
 		clear_highpage(dst);

-- 
2.53.0

