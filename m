Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747746;
	b=alCsfJpuoqIX+hE7SsYUwjxXad9tE9CVumC3de0TzAnjlzZ58KDDLsJZy+Lx55aBb/Nd
	 Gh7sMEx6p0R28vQsBpsTrne5elAYXcfv7gWfdI3zUwA1IfzYxrp0Dm4jrOz+XQZBcXT3T
	 A+IZN3p2csKhlECVnmv43yBygF7xjqOFA2HPFuwz6ZZJBU8/Jm1gOa/d73otYp0Es0Gd4
	 wmZ9XFUAcHH67xFNjGWuNS5f/OY7fT16o5L+7UPgotk8dIE6wRSiIcLTdxpXSy+4tenx6
	 xuk+PWX+X/C44dB6drhcziXqdFTQI7+cctbMo/GbqkMKy9V2j9ihg1OJnRqlzUeuNQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747746;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=sjzAx/MWfhtmOfjoLp+8pTXpW4NNkN6Yox176oySovQ=;
	b=ouMHTtfOKUxTqscVOXmwGGR4HasWkOHv+sjnt4FvLwymRE4WAMLA3Tj1efAEOLiUjobS
	 Iyj4cl8wowmhAHC3GdzmprupQ+uueaZoJ/QxY7nfpGD5sFUhr7lau7arEYgWYfp74uWf2
	 Y3b73JAUe3NU69RydIu1ntsMPzgi8R507CGgOI8PVnee2mBo0tRQHv7MAJfzBjgzmPlR/
	 Uj+TYF/RCS5vDQp8AETP+VXSBc161entCfSnnT6WGzx+4Rg/SjkZUXSZB4z4E8dQDmLZA
	 VAKhzgqZvI1JKYaRe5EgMOZq89lgjJjAaGaChNfJAQuhAn27JlWJLxubWCgdgPIIhJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsUESlkS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF2D7606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsUESlkS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B3C91F0092B;
	Tue,  8 Dec 2026 16:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747745;
	bh=sjzAx/MWfhtmOfjoLp+8pTXpW4NNkN6Yox176oySovQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LsUESlkS7P9/kL78c2RZUolunvTHM3cPROrJ0f/Db5IpHwbzjGLzmN6VGspQpbUOq
	 bkasmXf7v5aHbRc/w/Mjp6vSt1F/AU9UId2rF1hQ29vT27g5WEq/szOZRqVuatpqC3
	 2w8iHywxv3btxQaPjyclXMGfAkejUnjC5GT91r7KqJZfffqTYmEynSU8/QYEdglM49
	 Ae3iW25O3jQJCfn4vOxgE+duMnb6rQD0zeFb5gavjaylWX9EuHdde7RqGw+mjbF3Z4
	 /V729987jx8X7lXVNm423l4HAA5vnd1fUpTHrDFzzBsDxz8qsAQYT4NU7gwXU3I+Yr
	 o1C+ozHwD7Waw==
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfauth.ams.internal (Postfix) with ESMTP id DC473198003A;
	Tue,  8 Dec 2026 11:35:39 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 08 Dec 2026 11:35:42 -0500
X-ME-Sender: <xms:2zEYa6s9IU81R7tI4_GiOMJJdSqrthBGkp9pjdXynIMTmagXhYyLxw>
    <xme:2zEYa60CctBKKMFWpSdakljTUGaV8aPHBOnZd3Gb6JaLHqQop1eWiODEq06fSiVQu
    GA_4q5zNumTdFeHfoXNG-2JkpaDggixryZril9qCghI25UlCEh9Dzft>
X-ME-Received: <xmr:2zEYa_KXH9mZpGAKmZfO96doGKs8h0VKfX7VjaEKrfNxMOgaF4SrsOuU6XI>
X-ME-Proxy-Cause: dmFkZTGn14oXAA7kN6P26oGVZeXtV02CWCTW0A8s3A0Uks/AJ6hIAx4vpJZHSOmAbfOrzv
    iX89cfb6PCFqW3fgnkoOO0oH1IcalmDE+QkTbJtL8ls5uRJ6XMWFxmKfUhhIikSwTAfEvO
    qa4PyF1YotgzFC3hkZI4uA51Y3UiwhaGD9O0laVwDzbcoEK6SzbpyD5eUtGtHtC4+DdmEZ
    Mo1jJDIoUMK1C7nVupl/t7M3VmxcHom2rQIH7byikIbMAmwMUpKbM/tJPB1JVC96YARJW+
    9ibB6NB2OjGN8QCK6Ai12YAKDWlhdtK9cgccAWqjeBRV7aSl+E/jq7fGPG6GrnMHzbDGNJ
    6oKDxUnUtqh9ZG3xO2QK4/5gm6El22AoRPTa5Yi5RQT+5byuDqF9FEOiGsvYknefLoXEz9
    B1V8HEb4yrfTKPsCev4MMTFAUJ4jcGxM5zHnYQyDfZtpdewwycRIj5am8CLL+tkQhNoA12
    6AOvqmPgPY2/ePVZfZhQ1LMRRrGCsZN+1E3gONoiTaPeTec8CXfQ0fTYOtJRgGKwzGdgpY
    2ZkyyatgG3nF9TKZMoi7jS4cF57NCAmx90z4+v5eTbXO+v6hWADvRkjhd8ohHAHg16d0Oi
    NgyuF7AF8GOTFMIq9P2Ou1u137/ACGshvBgTRGJXuNB6asDBQWc340Devrfw
X-ME-Proxy: <xmx:2zEYa89lejcNQhxlU3h6joxp8hghX2qOUVRUy733fQluoczYfAzRlQ>
    <xmx:2zEYa2g-EvkzW1XZmhLHoC8qr01C6Ny-24ngMcYLohP9l6c-Wbj0wg>
    <xmx:2zEYazwsG8eJBMqzXyRdfLItjZsO-YnuDrTKHEe2DRfKtK3_ug5QGg>
    <xmx:2zEYa9qHwcfFxiNSocDB2ts58XH-Kni5UlvJw5fvKFpiFo-yBXxW4A>
    <xmx:2zEYa34O0QnXN7seiWJpMOqEK22zufH5Ho0bj3_mBHzXFe2IMDuGP23w>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 11:35:38 -0500 (EST)
Date: Tue, 8 Dec 2026 08:35:37 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Zi Yan <ziy@nvidia.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Dev Jain <dev.jain@arm.com>, Rik van Riel <riel@surriel.com>, 
	Qi Wu <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Mel Gorman <mgorman@techsingularity.net>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Subject: Re: [PATCH 2/4] mm: page_alloc: make compaction_capture() honour
 ALLOC_NOFRAGMENT
Message-ID: <axgwtyQINYREl4M1@shutemov.name>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-3-kas@kernel.org>
 <561A9649-888E-4DF9-956D-817010DD0FC8@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <561A9649-888E-4DF9-956D-817010DD0FC8@nvidia.com>

On Mon, Dec 07, 2026 at 04:49:41PM -0500, Zi Yan wrote:
> > diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> > index 0d637b993df0..0bc2c81fe8f8 100644
> > --- a/mm/page_alloc.c
> > +++ b/mm/page_alloc.c
> > @@ -739,6 +739,15 @@ compaction_capture(struct capture_control *capc, struct page *page,
> >  	if (migratetype == MIGRATE_HIGHATOMIC)
> >  		return false;
> >
> > +	/*
> > +	 * Under ALLOC_NOFRAGMENT the freelists give a request below
> > +	 * pageblock_order only its own migratetype, or a whole block to
> > +	 * claim. Do not hand out what they would refuse.
> > +	 */
> > +	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
> > +	    order < pageblock_order && migratetype != capc->migratetype)
> > +		return false;
> 
> (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order is used
> in multiple places across page_alloc.c and compaction.c. Does it make
> sense to add a helper? No strong opinion about it.

I tried, but I struggle to find a sensible name for it.

own_migratetype_only() is the best I have so far. Other options I
considered: fallback_too_small() and whole_block_only().

Any better ideas?

Something like this:

diff --git a/mm/compaction.c b/mm/compaction.c
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -2378,8 +2378,7 @@ static enum compact_result __compact_finished(struct compact_control *cc)
 			return COMPACT_SUCCESS;
 #endif
 		/* An ALLOC_NOFRAGMENT request may only claim a whole block */
-		if ((cc->alloc_flags & ALLOC_NOFRAGMENT) &&
-		    order < pageblock_order)
+		if (own_migratetype_only(cc->alloc_flags, order))
 			continue;
 
 		/*
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -755,8 +755,8 @@ compaction_capture(struct capture_control *capc, struct page *page,
 	 * pageblock_order only its own migratetype, or a whole block to
 	 * claim. Do not hand out what they would refuse.
 	 */
-	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
-	    order < pageblock_order && migratetype != capc->migratetype)
+	if (migratetype != capc->migratetype &&
+	    own_migratetype_only(capc->alloc_flags, order))
 		return false;
 
 	/*
@@ -2413,7 +2413,7 @@ __rmqueue_claim(struct zone *zone, int order, int start_migratetype,
 	 * i.e. orders < pageblock_order. If there are no local zones free,
 	 * the zonelists will be reiterated without ALLOC_NOFRAGMENT.
 	 */
-	if (order < pageblock_order && alloc_flags & ALLOC_NOFRAGMENT)
+	if (own_migratetype_only(alloc_flags, order))
 		min_order = pageblock_order;
 
 	/*
@@ -3692,8 +3692,8 @@ bool __zone_watermark_ok_mt(struct zone *z, unsigned int order,
 			continue;
 
 		for (mt = 0; mt < MIGRATE_PCPTYPES; mt++) {
-			if ((alloc_flags & ALLOC_NOFRAGMENT) &&
-			    mt != migratetype && o < pageblock_order)
+			if (mt != migratetype &&
+			    own_migratetype_only(alloc_flags, o))
 				continue;
 			if (!free_area_empty(area, mt))
 				return true;
@@ -3724,8 +3724,7 @@ bool __zone_watermark_ok(struct zone *z, unsigned int order, unsigned long mark,
 			 long free_pages)
 {
 	/* Serving an ALLOC_NOFRAGMENT request needs __zone_watermark_ok_mt() */
-	VM_WARN_ON_ONCE(order && order < pageblock_order &&
-			(alloc_flags & ALLOC_NOFRAGMENT));
+	VM_WARN_ON_ONCE(order && own_migratetype_only(alloc_flags, order));
 	return __zone_watermark_ok_mt(z, order, mark, highest_zoneidx,
 				      alloc_flags & ~ALLOC_NOFRAGMENT,
 				      free_pages, MIGRATE_MOVABLE);
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -64,6 +64,17 @@
 /* Flags that mean GFP_ATOMIC */
 #define ALLOC_MASK_ATOMIC (ALLOC_NON_BLOCK|ALLOC_MIN_RESERVE)
 
+/*
+ * Under ALLOC_NOFRAGMENT, a free page below pageblock_order may serve only a
+ * request of its own migratetype.  Taking it for another would mix types in
+ * its block; another migratetype's page can be taken only as a whole block.
+ */
+static inline bool own_migratetype_only(unsigned int alloc_flags,
+					unsigned int order)
+{
+	return (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order;
+}
+
 /*
  * Structure for holding the mostly immutable allocation parameters passed
  * between functions involved in allocations, including the alloc_pages*
-- 
  Kiryl Shutsemau / Kirill A. Shutemov
