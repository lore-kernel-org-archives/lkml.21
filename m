Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766242;
	b=pc+kxnRigXXk8j9cqHeVdwa4VYS+DvKB0tulnDjDdwrHlkTY58W6eYsXQdFazPra8G5Z
	 6IlsovOCDeL4ipUAOCpmCk1gNuIg/Ae2xpRVQqvkWOAnaSiP/QQhIEhCf0eHKiLS590Cy
	 4ScLFnW5WnDt0OTd+BhLXttuVOf6NZb9bLLslOEveF6STP90J9UxCINw3TXXU0lyB6rwF
	 VJRf3sQFDvMzQerqC1OwIf1JMP+3qWSjE823rHN8f9eT8NHx05k1eP000usUNU3VsUd0b
	 qps71FC2CXZffZ0znVjDtSqyFz/BML7q3LUho+cFPV98PcyLtBUVd+dmDT5pEAC/x6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766242;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=OvwRJTR80gLb/jr4Lf+iHlRtDfZr73gTKNvsF+Z8BFU=;
	b=tEXWr6ec8VSgEfNk3iYUmkYhGRrJvBUL29PXwj4E/kHChgo0iqJbsR8ZldrVGa0n1JaW
	 qetUihHypWQq8UdbC9k3vLNK8EaZMjYNWDH1YCPgfGFTvdcU0pjBM2zVYtpE2+bTfK6U5
	 61GOZaDnBIfh5ayjh708prEg0giBZOFmLADwPDIkunOC3isTU5r7tZ0iWBf3+5eSnr8N/
	 9qdqZ0guUoVobH7gKde2Z17vhmyqKPX1N7mDyevLGWWAoj8U1PWY1snBfaHQNa/4UIfI3
	 Ax63+LZOSboEITjZ9tgJGez1/Yt4lBbCZjf4cZrykrJLPeW7WsagXw7DzqAyH4riDBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cN6L6pBB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A3A606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cN6L6pBB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4DF81F00A06;
	Tue,  8 Dec 2026 21:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766242;
	bh=OvwRJTR80gLb/jr4Lf+iHlRtDfZr73gTKNvsF+Z8BFU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cN6L6pBByQk0KNAqpFUBOzHQQj/g0emKMaOKBCqX8fki77VbUzDj1a9cXU0o+cW09
	 jWa51+7CQi8kJu/bkLhliWSYSClUM9LXVAUNlQqTby27k4iYC1XNPZWOr7Xd1Nmt0H
	 KAOq2KOh0l7pZaMsKZSZUyC/fHasF9HxXy2uQOqootFrByfo0C6e3sgzJAWdpJLvzb
	 5TvQ+p7Roy+78+75Q8qaCrM74TlJyJeymaUKPmNwe/WDZIPf43nIAjHw5FhnO5y730
	 pkNqKMV9MXp87SnW4rS7H3ZHm70xrhsk1tUd6JPB/dhf9S0d6w08uIJPlAUsBHAfsR
	 nsOrEKgjrBdAg==
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfauth.ams.internal (Postfix) with ESMTP id 47B1D198004A;
	Tue,  8 Dec 2026 16:43:55 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Tue, 08 Dec 2026 16:43:58 -0500
X-ME-Sender: <xms:GnoYa5hh8JlBy5V5ROK8KG6YDLG2VV9jpW2s9xyD_vv3rPimMe_DLw>
    <xme:GnoYawFh_Jp0rjVYKOa_xO3NL7TYCCNByfaxrSz6hvqUjAAX4SwNY0qXyyC8adUn8
    8ZIqikAPoIhosPDBbChWWXUSIsGo5TSg4HXiT6Wbks_EuHYptxy-Hl5gQ>
X-ME-Received: <xmr:GnoYa3M5XYBvxldayz1OYFqgd3TSrP8GO8QhpH5VV44F_B2RhHTAoQmmA1s>
X-ME-Proxy-Cause: dmFkZTE9SCD45s1J/A1ovFZQ/6KExZi2+/ELhzLA+OuzXh8GGhaRZ89xm51wi08kJ3QAg+
    XAe+uxeZPwybirzpeCw9TgTPOYHaqvCVzUxfyv3soMSi+/P0Qk0w48C7ASK//nrRpyFEmu
    jk1WrA/sZqM6tHzW3aBs2mZGRU/w3FJ7BQ3lNBH0iM7j5U1oAU2sQT6meNvVTDpFEdacLz
    jVqy46kp7ckTQn+zWbNaD/wPhoRGJIpCrHGZ8rTCp4cdH1bPXvDNL4UwPMUmj2P8xbIwVY
    FCDGZbYanqP/qM4n/qmKiLkfHV7+i2owHJGQZ6PXDiN3eFgy3v8X5W6JVUBuTdRPrxkKHx
    f93ONsBjy0TFVmeDks3IswZOLrfOn+1QXWY8rwJCbEn6fT/wVxXSU8ng0+tJhCR/nnbRlF
    P36YgFOieXSiW51Ozys0zFqg9pFi2J6791yAtq3YduANAd8ccMKGWoI3xWcKUFWjzkjo9x
    xXf796D5SLifJYaNZ+WcSZ4R0K3/Ghh0xoR6l9QQrMCg19voa7gFj3yX/NJTetWxyrKAEe
    gTYFWSSqgxHA4bWOP9QBlrOAujYvwatHMaUkkQ1M+J59BvR4Gzxg9ADo8UI7D3lJijTqU5
    nSjeu6cuAKrRSD54IvJv7U8oMuwt0+vm7CB583JG/zKtccdCPJNuoFSqzZDA
X-ME-Proxy: <xmx:GnoYazM8KMX86Zy3eisl50heYdfpPrY2qR2DkU3L89BO6838GwPHfA>
    <xmx:GnoYazXRTWxa1Y83PqIrN0LVDu5JnosbmyR9RJaaz3UNaXJh_LDGVQ>
    <xmx:GnoYa-uzF60DHXzTdEPDzCmXbuEnj3THWXI9hTS4XafOzSwdw4XDdw>
    <xmx:GnoYa81OocnAkzK4Lb9H5xveJUXLZopBYZxTESa3hmM33NpqilQcUQ>
    <xmx:GnoYay46mUDmaHiS3GDAG9AIKqAsGCyGIsVJ0ielY8jGmHscQ5LqGCMn>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 16:43:53 -0500 (EST)
Date: Tue, 8 Dec 2026 13:43:52 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Rik van Riel <riel@surriel.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, Dev Jain <dev.jain@arm.com>, 
	Qi Wu <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Mel Gorman <mgorman@techsingularity.net>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, Dmitry Ilvokhin <d@ilvokhin.com>
Subject: Re: [PATCH 0/4] mm: page_alloc: compaction_capture() fixes
Message-ID: <axh5MrOuj5xRJfvX@shutemov.name>
References: <20261207182441.2810512-1-kas@kernel.org>
 <23dbfa903f133a435079f09f213644486dd7678c.camel@surriel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="i4yqahi43e5jjpgz"
Content-Disposition: inline
In-Reply-To: <23dbfa903f133a435079f09f213644486dd7678c.camel@surriel.com>


--i4yqahi43e5jjpgz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 08, 2026 at 12:21:11AM -0500, Rik van Riel wrote:
> On Mon, 2026-12-07 at 10:24 -0800, Kiryl Shutsemau (Meta) wrote:
> > 
> > Rik, patch 4 also covers what your RFC 5/5 [2] does: a non-movable
> > request taking a whole movable block.
> > 
> There's some fun stuff in that area.
> 
> Running a web server benchmark with defrag_mode=1, I
> see an average 25 unmovable/reclaimable allocations
> in movable page blocks, every second!
> 
> I know a lot of those are freed pretty quickly, but
> over time this just ends up spreading unmovable and
> reclaimable memory all over the place.

I tried to reproduce it.

On a 16G VM with memory filled and fragmented, and tmpfs create/unlink
churn on top, I see the same. Most of them are requests that cannot direct
reclaim: defrag_mode drops ALLOC_NOFRAGMENT for them right away since
4c0ed883e051 ("mm/page_alloc: fix defrag_mode for non-reclaimable
allocations"). Here that is GFP_NOWAIT mmu_gather batch pages on munmap,
GFP_NOWAIT maple tree nodes and GFP_ATOMIC ext4 extent status entries. The
rest fall back after reclaim and compaction fail.

4c0ed883e051 was about GFP_ATOMIC, but its check also lets GFP_NOWAIT
fall back, and GFP_NOWAIT callers have their own fallback: the maple
tree drops the lock and retries with GFP_KERNEL, mmu_gather flushes
early.

Limiting the drop to __GFP_HIGH (diff below) cut the fallbacks by about
90% in my runs where compaction could still make blocks. What is left is
GFP_ATOMIC, and GFP_KERNEL requests after reclaim fails.

Do you know which gfp flags your fallbacks carry? If it is mostly
GFP_ATOMIC networking, this will not help much.

For the ones that fall back after reclaim and compaction fail, the
question is why compaction could not free a block.

Johannes and I discussed a defrag_mode=2 that never drops ALLOC_NOFRAGMENT
below pageblock_order: a request that cannot reclaim fails, the rest
reclaim, compact and then OOM. That makes the problem easier to pin down:
instead of a fallback you get an OOM right where it happens, and the
report shows the caller, the gfp flags and the free lists.

I hacked it up, the patch is attached. It does take these fallbacks to
zero in my runs.

The __GFP_HIGH change:

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5002,6 +5002,7 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
 		 */
 		if (defrag_mode && (alloc_flags & ALLOC_NOFRAGMENT) &&
 		    !(gfp_mask & __GFP_NORETRY) &&
+		    (gfp_mask & __GFP_HIGH) &&
 		    (gfp_mask & __GFP_KSWAPD_RECLAIM)) {
 			alloc_flags &= ~ALLOC_NOFRAGMENT;
 			goto retry;

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

--i4yqahi43e5jjpgz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment;
	filename=0001-mm-page_alloc-add-defrag_mode-2.patch

From 03fc9664a2a78dd4acf28864f2f9f62472d1f4eb Mon Sep 17 00:00:00 2001
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Date: Tue, 8 Dec 2026 13:33:40 -0800
Subject: [PATCH] mm: page_alloc: add defrag_mode=2

defrag_mode=1 still lets a request below pageblock_order take a page
from another migratetype's pageblock:

- a request that cannot direct reclaim, unless it is __GFP_NORETRY or
  does not wake kswapd;
- one that can reclaim, once its reclaim and compaction retries run out
  without making a block of its own type;
- what never carries ALLOC_NOFRAGMENT: alloc_pages_bulk(),
  alloc_pages_nolock(), the reserve attempts of PF_MEMALLOC tasks and
  OOM victims, the last attempt before the OOM killer and the
  __GFP_NOFAIL retries.

Each of them leaves a mixed block behind, and nothing reports it.
Finding the callers, and why compaction could not make a block for them,
takes tracing.

Add defrag_mode=2, which keeps ALLOC_NOFRAGMENT below pageblock_order on
all of them. A request that would have fallen back fails instead, or
goes on to the OOM killer like any other request that reclaim cannot
satisfy. The OOM report then shows the caller, its gfp flags and the
free lists. Claiming a whole free block of another migratetype is still
allowed.

Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
 Documentation/admin-guide/sysctl/vm.rst |  8 ++++++++
 mm/page_alloc.c                         | 18 +++++++++++++++---
 2 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 3cb0138e850c..c315cb20516b 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -156,6 +156,14 @@ defrag_mode
 
 When set to 1, the page allocator tries harder to avoid fragmentation
 and maintain the ability to produce huge pages / higher-order pages.
+An allocation still falls back to another migratetype's pageblock when
+reclaim and compaction cannot make a block of its own type, or when it
+cannot reclaim at all.
+
+When set to 2, an allocation never takes a page from another migratetype's
+pageblock below pageblock size.  If reclaim and compaction cannot make a
+block of its own type, it invokes the OOM killer; an allocation that cannot
+reclaim fails.
 
 It is recommended to enable this right after boot, as fragmentation,
 once it occurred, can be long-lasting or even permanent.
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index cd2c80343778..8cca7700c0bc 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5000,7 +5000,7 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
 		 * Not for __GFP_NORETRY: those have a cheap lower order
 		 * fallback, so failing beats fragmenting.
 		 */
-		if (defrag_mode && (alloc_flags & ALLOC_NOFRAGMENT) &&
+		if (defrag_mode == 1 && (alloc_flags & ALLOC_NOFRAGMENT) &&
 		    !(gfp_mask & __GFP_NORETRY) &&
 		    (gfp_mask & __GFP_KSWAPD_RECLAIM)) {
 			alloc_flags &= ~ALLOC_NOFRAGMENT;
@@ -5111,7 +5111,7 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
 		goto retry;
 
 	/* Reclaim/compaction failed to prevent the fallback */
-	if (defrag_mode && (alloc_flags & ALLOC_NOFRAGMENT)) {
+	if (defrag_mode == 1 && (alloc_flags & ALLOC_NOFRAGMENT)) {
 		alloc_flags &= ~ALLOC_NOFRAGMENT;
 		/* Retries went into making blocks, start the fallback afresh */
 		if (order_defrag_promoted(order, ac)) {
@@ -5296,6 +5296,9 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 	if (unlikely(nr_pages - nr_populated == 0))
 		goto out;
 
+	if (defrag_mode == 2)
+		alloc_flags |= ALLOC_NOFRAGMENT;
+
 	/* Bulk allocator does not support memcg accounting. */
 	if (memcg_kmem_online() && (gfp & __GFP_ACCOUNT))
 		goto failed;
@@ -5522,6 +5525,15 @@ struct page *__alloc_frozen_pages_noprof(gfp_t gfp, unsigned int order,
 	if (!alloc_order_allowed(gfp, order, alloc_flags))
 		return NULL;
 
+	/*
+	 * With defrag_mode=2 no allocation takes another migratetype's page
+	 * below pageblock_order, not even from the reserves or before OOM.
+	 */
+	if (defrag_mode == 2) {
+		ac.alloc_flags |= ALLOC_NOFRAGMENT;
+		fastpath_alloc_flags |= ALLOC_NOFRAGMENT;
+	}
+
 	if (alloc_flags & ALLOC_NOLOCK) {
 		/* Certain other flags could be supported later if needed. */
 		VM_WARN_ON_ONCE(gfp & ~(__GFP_ACCOUNT | gfp_nolock));
@@ -7087,7 +7099,7 @@ static const struct ctl_table page_alloc_sysctl_table[] = {
 		.mode		= 0644,
 		.proc_handler	= proc_dointvec_minmax,
 		.extra1		= SYSCTL_ZERO,
-		.extra2		= SYSCTL_ONE,
+		.extra2		= SYSCTL_TWO,
 	},
 	{
 		.procname	= "percpu_pagelist_high_fraction",

base-commit: ec6c8a0ab68ef39ba62c8965c25571f34380797a
-- 
2.54.0


--i4yqahi43e5jjpgz--
