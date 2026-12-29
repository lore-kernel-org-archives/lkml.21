Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519594;
	b=hO2s9ZUwPV8HClQTLexM7RT7Dl1wpWajihMvS7KOxb1Jty7Kr1BFrqqD3bLZerPt+25e
	 LlglnRO/16HkBmbuBavo9DaZ+hZyl2kMonhXPKzSiai0xY4P/WPBGfbOv4lZeNKESeld4
	 80sfetdKzHe9xvLxQljjY253xnoY+o3LMcPbxEDzfy0CVSPS2onnSZIWxO8UVfsoPAAH3
	 Yo8pHo/8xjSnX1rSRT8BzXMG27W2jJYbBZObAaqFFVYLOzzb6BG16VLeTmwW+szTYQq5w
	 YTd7/9q/QUrVQmItpjfXJGwPCosLSl+AlmTvkI4nTFw5ygqEZQTVX9WB3iIdcZYTpGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519594;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rheu3HsRELciHmGMhgOfkIbcstXK8T43HUWlpeMNoGA=;
	b=YXjvDoAs025nvE4kt1MCp8SdzUzJnz4e/7FjCEqGIpNKJG+XdP2Gb4K3jfqQTuqEdx8h
	 ygTLIHz2sMAH+l3wYtmSKwk75oYxACJcz3C5J1qJOfZ1JTjJm7d5xmcdRDjKahvyn+1YI
	 voAp9ncqqCfu0Ds7OzAQ58EDTRiG3gOPn1gkrU2KM10b1A8TsXmsfzT8xinWPFWD/YRzp
	 M3wRBxOASo4iG29TADZO5RSrecp24+aUmuraYyflDNQJhtA82+I6/XtAdg05lWb9a+Iw1
	 S+qyKJ/eWaO7KK4xDXbUoF7y3BeRCi0MzZw9JXWNFutYr4jw9D7SyY3r0jKc+MTlxjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=siXyvnSW;
	arc=none smtp.remote-ip=162.62.58.69
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com [162.62.58.69])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3940606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3940606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=siXyvnSW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798519588; bh=rheu3HsRELciHmGMhgOfkIbcstXK8T43HUWlpeMNoGA=;
	h=From:To:Cc:Subject:Date;
	b=siXyvnSWuOvxB+do96Rpn2tmIPjZVdi0cBNMIQSNAadlof2Na5l5gotPMvanvfUY/
	 BDOguL8CeJJc2V7hxoEYA5bAXDzTTkc5x1bwzfsX1AdTfZpXyrUvBzytt92CDB1oAX
	 s8qhYN/jsTOb4Z22mvOVFHxC/7CMShkvv8fSgCmA=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id B98BE00B; Tue, 29 Dec 2026 12:46:24 +0800
X-QQ-mid: xmsmtpt1798519584tqmla0bqv
Message-ID: <tencent_0DE92254B80801C307A0A1B7149CB6BAC70A@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GayIsjfduyOoGwJX78C9pSP7p1OE+MvgqHtl8oMukqWhM43fNBr
	 pZhl36XRBeAyq/F08nY/7j7R1L2YZN4CI6iqZGGX+PIA0KPvRKrgaQkdmw+W5E4vmvzsBcmHQ6Tm
	 3j7qbBpSMjx+iF3urHWaIcr2ZljpbFyWbaqnHImvigVBgn17hGCnBTqoa+812df8PW9yuPhoRzhJ
	 AzQEKrnJAO2UxtWHKwfqFxLui+wAzq9SKr5ITmEb4qENPLVkiYtRfdrQNcLNTFr07xYrrB4Vj5rJ
	 LR0fj+a5EQzToHDXwAgjmOAulvMPbkJEb8hppYz5ishfXgr5Vb6GhmL9G/tA7/nRCREDJbmasYzq
	 peSo/Nl5SRQ4cC4jYlGL9qG4M7gpnE0u0BjM8F6LRmvO1vLaDxlUrN48NOK+sOcP4DQwNbRQPSvr
	 N5EeJ5Ak84/ChIwupnD7MKVDx95LNCl7WXhON292376i6tbDyq3iWAVt+f7kLaXX9rTq6pACbtVN
	 LGTnN3vHpg1pt7fkRmnjm53DflafnBNFVWMoBSupLnj4xEyAVwu5iDRzXTEM+/YSTpH+J0UMbpJK
	 RuonVvtShmI3vizs+CGQ1HN7RDiGny9vEZpn62uEtx1LRV2znxHb3pkoAObGCWSFfXEkwke5/xoO
	 2e7RAyqUtaMPx/jfZ6ar8Y6YSGEb8Ai0XzSGqzygMfYcrfZoww6FmKapbCynSnyo3YJdEJyvJjMU
	 32ZngO6pQvjROON9grxaxg+kh1B8zpo0LQm0qSYCGcs1VXOWOMURHQnbIkxm5SHabhewsJwvFY6p
	 iz1ih82LlyrHh3hyDLKvbyFOCPpDTafLzmNRBlWtK67Lqr0zCF2wGr98lxlyBiYe3wFM/lMyjp/y
	 b4VNx7XO9MhlV2tn0tbpqTsb0849hDqBPIsoB2i+bbhVZlKkem5IskV21uThdBvd1i6GBCihIj7T
	 /LnGkrQwbRxj70+7YcXM6fmUm1oEprg2vWbLA0MXgCbEs44wYR11JrJSPHE52dBaOL2x95yKG2Py
	 pn1GiOCM1rYUqlrVE/k9C+wkChHbG+nhbjcK/La8JYlzNwIPzozUnk7IAGocK3EO0/oQYuuiboYN
	 l4X8m+0BYJigy/QOy+r0DuX+xcMsoJVTk7Nrx5n3rj4vuKjfQ=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-USESPAMBG: true
From: Jingyi Sun <1045704958@qq.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam.howlett@oracle.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH] mm/vmstat: use div64_ul() for unsigned long divisors
Date: Tue, 29 Dec 2026 12:46:16 +0800
X-OQ-MSGID: <20261229044616.23963-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In struct contig_page_info, free_pages and free_blocks_total are
unsigned long, yet __fragmentation_index(), extfrag_for_order(), and
unusable_free_index() pass them as the 32-bit u32 divisor argument of
div_u64().

On 64-bit systems with large memory zones (>= 2^32 pages, i.e. >= 16 TiB
with 4 KiB pages), truncating free_pages or free_blocks_total to u32
produces wrong fragmentation indices and can bypass the preceding
non-zero guard when the count is a multiple of 2^32, triggering a
divide-by-zero exception (including on the live compaction paths via
fragmentation_index() and extfrag_for_order()).

Use div64_ul() instead, which compiles to native 64-bit division on
64-bit architectures and expands directly to div_u64() with zero extra
overhead on 32-bit architectures. Also widen the multiplier in
extfrag_for_order() to 100ULL to match unusable_free_index() and avoid
potential 32-bit intermediate multiplication overflow before division.

Discovered by a deterministic static analysis scan for 64-bit divisors
passed to div_u64(), validated by code inspection, and compile-tested on
x86_64, arm64, and 32-bit ARM. Not dynamically triggered on a >= 16 TiB
host.

Fixes: d7a5752c0c19 ("mm: export unusable free space index via debugfs")
Fixes: f1a5ab121057 ("mm: export fragmentation index via debugfs")
Fixes: facdaa917c4d ("mm: proactive compaction")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 mm/vmstat.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/mm/vmstat.c b/mm/vmstat.c
index c6beac6..532c189 100644
--- a/mm/vmstat.c
+++ b/mm/vmstat.c
@@ -1131,7 +1131,9 @@ static int __fragmentation_index(unsigned int order, struct contig_page_info *in
 	 * 0 => allocation would fail due to lack of memory
 	 * 1 => allocation would fail due to fragmentation
 	 */
-	return 1000 - div_u64( (1000+(div_u64(info->free_pages * 1000ULL, requested))), info->free_blocks_total);
+	return 1000 - div64_ul(1000 + div_u64(info->free_pages * 1000ULL,
+					      requested),
+			       info->free_blocks_total);
 }
 
 /*
@@ -1147,8 +1149,8 @@ unsigned int extfrag_for_order(struct zone *zone, unsigned int order)
 	if (info.free_pages == 0)
 		return 0;
 
-	return div_u64((info.free_pages -
-			(info.free_blocks_suitable << order)) * 100,
+	return div64_ul((info.free_pages -
+			 (info.free_blocks_suitable << order)) * 100ULL,
 			info.free_pages);
 }
 
@@ -2342,7 +2344,9 @@ static int unusable_free_index(unsigned int order,
 	 * 0 => no fragmentation
 	 * 1 => high fragmentation
 	 */
-	return div_u64((info->free_pages - (info->free_blocks_suitable << order)) * 1000ULL, info->free_pages);
+	return div64_ul((info->free_pages -
+			 (info->free_blocks_suitable << order)) * 1000ULL,
+			info->free_pages);
 
 }
 
-- 
2.43.0

