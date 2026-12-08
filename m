Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753541;
	b=jJw8JjURuni8XSXtq8O+mnv1Si88h3fcrKH1QlTIdi50fbbm/h/t9ixI0u1DDKGUkcDa
	 ATVKq3HDl6EiLQIChzidg/jRiqQV4WZy6Ju0YWNBtBbsxo/lI8bVYCp6S1+LXf6h51wgP
	 LwkgxR7WgV2w1D7MpbDA8UKQBQ1KckYT/3pUOG6AvBIsbO64PLj8ZCq+Q60v0Yts3IBwv
	 KxEh0yjn42fO6aP22W/BpLNVqbkuAe3m7pnzBuHNz24pCxJ3KmH2zbOT4m+XnaoD3Uju7
	 AmeTqubxGOf2/ccU68BjK9Yzww0fd/FYm9NvtxKc0e1QywBhQIbrYtLCAyikmk8Xq2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753541;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=bmDshwDZtYt50JkCHqxIgc1CFTkoZxXx+sv2pjumRKM=;
	b=LFdpPOHiyz+EkJCBWwTRO/tPVThO5cyvYV+jtddOnyLEuOx9pNEv4t4LWIXX/GtKwOlC
	 dycbtINXkPlfAZYKIl01Cvxu1gBfx35x25Eiq9tht6VDejamv9pKBu/sW8qdtRpviKpDZ
	 IClRe3eCCTSNx0BiuIHY+Pp99MdXxaJrxG91SUNNJsbMy3pbd36hXJNy9r/514pSkvr0R
	 MzCD5OYGuCSULbuP5M/+I5XDmzZSXoSa4Ymb6qe6aKnQsqet+LQ8NkNmAUq8mQ/DRqDNi
	 ikqXwCB+BKJOLR+a1q7j5hIgNbsM3DbTHRCUHpdmMYfloanDhDxQCHi2wm3hVm14vnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3G2ObIp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA82606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3G2ObIp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3C321F0092B;
	Tue,  8 Dec 2026 18:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753541;
	bh=bmDshwDZtYt50JkCHqxIgc1CFTkoZxXx+sv2pjumRKM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=g3G2ObIphW2qK8FgRUwwYFaQpO1/eWYDzlZDwLtWNCOyyCqqySHiZJB87KDxTWi5E
	 +n+PVkG1kCpaABg2sdoUEiMYeERBvVyXUAAjnCl4GW0Yjy/qpZewgnhz68UPn1i+V7
	 hEC4fgFdZpoVR3hd4EDgPpPXbTLl5o7/4hmYI8UvtHu5sYbpap35eTMUMLM4TudWR9
	 x8r56hrwgGuQ3IVjndm10nq2VW0rjZ0BTc87CcHRZXHSzyyIsSaB+8IyuZXrA9ZhAx
	 VUomM+AgMdA+q43fo9AYyWE1ofwvOsZ4US59jU4iOZaoNjbR1i3FAvMzoiSekYdp4S
	 4/cdn49zlvB9Q==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Tue, 08 Dec 2026 19:12:01 +0100
Subject: [PATCH 1/4] mm, page_alloc: use ac.highest_zoneidx in bulk alloc
 watermark check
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
Message-Id: <20261208-page_alloc-sashiko-fixes-v1-1-ee7f3bb197d4@kernel.org>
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

The watermark check in alloc_pages_bulk_noprof() uses preferred zone
idx, which might be different from the requested zone idx. Sashiko
claimed this defeats the lowmem_reserve protection. That claim is wrong
because we don't actually iterate over nodes, and for the node we check
the preferred and highest idx will yield the same lowmem_reserve value,
as there are no populated zones between them.

It was the non-bulk page allocation which had this problem and which
was fixed by 3334a45eb9e2 ("mm/page_alloc: use ac->high_zoneidx for
classzone_idx").

Change it thus only for consistency, a bit simpler code and to prevent
future issues in case we decide to visit all nodes one day.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-d5d47ae9-75c8-4360-b07f-3f3b3e0d53bc
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/page_alloc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index a5480f49c69c..aa905f8e4889 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5251,8 +5251,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 		cond_accept_memory(zone, 0, alloc_flags);
 retry_this_zone:
 		mark = wmark_pages(zone, alloc_flags & ALLOC_WMARK_MASK) + nr_pages - nr_populated;
-		if (zone_watermark_fast(zone, 0,  mark,
-				zonelist_zone_idx(ac.preferred_zoneref),
+		if (zone_watermark_fast(zone, 0,  mark, ac.highest_zoneidx,
 				alloc_flags, gfp)) {
 			break;
 		}

-- 
2.56.1

