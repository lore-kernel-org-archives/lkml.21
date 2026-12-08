Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753546;
	b=pKPeN/8oAJXwx4fBtjicf4fB4ML59w5ODlUj2kQvj6qGsJYMgl4RoHg/KMpBToI8OGmk
	 tbI7llV280giw0P0UZ9snSltTebnMCaAqti5IfoVj55Jf6Y5HCAfGWXW4Ik/LR3sR89IG
	 WRc1k8u8BMitQXrcpfRtzeaFEXd+9KpVWb9/KjV4pUCHqYgiQz5Ghdmllu4Zdz+AOZPJK
	 dzJHeJYvg84wBmnbml/5ycM4tAN5sY2WCwGVbnu8GQxa5MwsHZCKZh9jNn3wmminB8JZZ
	 WhS6rLfiTmk8YpPt1hZLR3vMuHWoY98VZdsxoZq+4mrtVGFOpXClxPzpLRVFDY0rUxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753546;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=vIYjSQHUNRfkgPhsC4guc1HpBBRviedMEXU9VuYuftc=;
	b=Ly7rMKASZOSdiH/SRnPr+yMb9ZWm/lqTibAThoQCuW+BzYw7aaAfRKYVCTUtaxJuLsJ/
	 8F4B1fP4b++WuRDmatelt++liPlAVNaFeB81IIvukUOyETxcrlrYqaeXvqNe/ILv8p4bj
	 jxrgROkZcUSQ21UWZEjgCHSvUCjlU0NWl6Pao9syLWW9u2HVKklE68ftn0bgUHbjTW8xH
	 bwMFMKH8EEBhwI2vnseS+mRzc1o4wYGYCBOnzoVgk1ppKp615BFePzuYBbd72Z2Rrk8I7
	 I5zGq4avSzNi6Lftgq20u6SgP8JPtvTEOA9I0nZhM7Nc3Qhmoda+NOUuy7J6F9uzwbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnNGMBFT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16229606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnNGMBFT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02B151F0092B;
	Tue,  8 Dec 2026 18:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753545;
	bh=vIYjSQHUNRfkgPhsC4guc1HpBBRviedMEXU9VuYuftc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lnNGMBFTDng2gzMO00qqAVriDiyJ0z8dFTznMUQnyU1nHrjbhZnfnxcqRSsLOLQvu
	 HYK5eOjN3ZURHavFt/FAuQY4zH2xpxrhRMe1xE1qSsraFgNHlh43ahugOGMw/+fzYt
	 UlwWfQ48ncGvEjQV4B8Fi5JZGQdft7/XN6ei2YjD0/FgVltPgiRCjVuK+RwBNb1HsA
	 yQlbipKIuaEdGi+pqAHCb7J9u4jt8EsiE5HmVwQQ+HCKSzMj/ADOVHJn4qpHsnC26u
	 p7xnR7fmpd8ZgQ19lCOkvjKEas88sjtZpknbJeXWIDJpT7R6TnnqdDrHvxTz4f/lxw
	 FY6X2VOoFg+GQ==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Tue, 08 Dec 2026 19:12:02 +0100
Subject: [PATCH 2/4] mm, page_alloc: honour defrag_mode in the bulk
 allocation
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
Message-Id: <20261208-page_alloc-sashiko-fixes-v1-2-ee7f3bb197d4@kernel.org>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
To: Alexander Lobakin <alobakin@pm.me>, 
 Mel Gorman <mgorman@techsingularity.net>, 
 "David Hildenbrand (Red Hat)" <david@kernel.org>, 
 David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Usama Arif <usamaarif642@gmail.com>
Cc: "Harry Yoo (Meta)" <harry@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0

Sashiko reports that alloc_pages_bulk_noprof() does not ever set
ALLOC_NOFRAGMENT despite the comment saying that it can be set.
The biggest impact of this omission is for the defrag_mode, but it can
also lead to unintended ZONE_NORMAL fragmentation where the regular
allocation would fall back to ZONE_DMA32 instead.

Thus add an alloc_flags_nofragment() call as in the non-bulk allocation.
The downside might be worse performance of bulk allocations once
pcplists are exhausted, but that's the intended tradeoff of
fragmentation protection, especially with defrag_mode.

As a side-effect, ALLOC_KSWAPD will also be added, which may result in
try_to_claim_block() setting ZONE_BOOSTED_WATERMARK. It's not wrong to
do that.

Fixes: 387ba26fb1cb ("mm/page_alloc: add a bulk page allocator")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-fefe4798-e704-4f54-a5f3-bfa0da952689
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/page_alloc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa905f8e4889..79c236636ca7 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5227,12 +5227,14 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 		goto failed;
 #endif
 
-	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
 	gfp &= gfp_allowed_mask;
 	gfp = current_gfp_context(gfp);
 	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &alloc_flags))
 		goto out;
 
+	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
+	alloc_flags |= alloc_flags_nofragment(zonelist_zone(ac.preferred_zoneref), gfp);
+
 	/* Find an allowed local zone that meets the low watermark. */
 	z = ac.preferred_zoneref;
 	for_next_zone_zonelist_nodemask(zone, z, ac.highest_zoneidx, ac.nodemask) {

-- 
2.56.1

