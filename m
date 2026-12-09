Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837141;
	b=fK6Hh3gvYIQ6puKtTqiJ7hNHPtWrCV/1vHKy/E/tPbByL+Yl16V4/sWwt1CZQCrS85TC
	 Fi26apjcMa8Bi0mAN3FeeVpCsziXSHdLci/Iubs/2pR3tMgLU0hsdv8SjXos9EdH/jBCF
	 UBcNO5N1mpHwbD77tma7E3xCpxXJTD9H4HjyX6EMMMKcV8w/nCGR2bppoHSt24NAKOBwz
	 oMftFEe6vTcLBwQPYF+w9U4sAkKyteUYlKhHK76Vh4DqLNDlrnNi1M8gsItKvRy4ahcfq
	 GLwZy0ZkvwNVzXs4RiIwl+W8T8MNqkzl3edjkJeIMgBNdeU8hkcKZOytfirWULiMH3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=kjYaUJ3b7yyUSdzItqFOB5w+VfFNOZn6bwPbeUmnKeI=;
	b=A4XHOM47ZNZ/TXTBDEf10xjyEQAYhq3ECVDea4x5c9m3Gk7qHobPtlx790qylE/XsQV7
	 1GzUorSmLtKWg8kkd1BXY2G0JHPrJYeICC/m/lvkQlch8ATOovHROzOO6oFgyfgpwVIv7
	 YNPl2L6Q2eeGXQSCzvDKY1V9hteqsCAM7oAiOUu67crrqTeIUSn1qLvdYVzJBcZqBgyfV
	 Hz0qTMZ5b2SLsQtNTY12jYKjJh2rsrRJNguEzwYngDtFPrQwz1z00alMnvSdMTeL6+Ytr
	 otDJKDcNTY1w5JGT69R64xpgjh1zuJ+QM5VErlatp5BZqF+OxJf8fTfN8wJ8UM+Sjeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fAz0BCIz;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 422D8606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 422D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fAz0BCIz
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b6fc6923f7so16217987b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796837140; x=1797441940; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kjYaUJ3b7yyUSdzItqFOB5w+VfFNOZn6bwPbeUmnKeI=;
        b=fAz0BCIzjQ92EajiL52xabD0YdCpvxII6dRMvWDTdNNxae7ov3KuCOB5EX7LqXyKFP
         G10z7kzAZ1fIM7ltfRtIGuNgUhHjRHbu/bIauXVBEm592tdWua1vW31RdH9XBcdlo21o
         x4uwisVOxVDCdoMhlTmN7uMUCq9YWoIdPv/kQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837140; x=1797441940;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kjYaUJ3b7yyUSdzItqFOB5w+VfFNOZn6bwPbeUmnKeI=;
        b=AECPp2Vj0evANSVQT+qPsDNZJAvU2E6qruzgKen6ik1tfQujMDRwV1NgXNEEDePG/H
         gGj/hZ3OEtVb+1bf65nljBQ9X81/7UFnaKh21p5z0LNcFjZVu5YL7MmSqClimjOEvj6X
         PjPJxY2bNWR8lYeBEFk6XGCznXfWC+pTKKILLHdW7Fu7yu7KVd9ATLbdAncASm5Buq0G
         luaouc/6L4MVTfAciWhwGsomwuhJI4nH/YJGXpyhkbky1X8UbFk2QOXmq4LxYrfZYU9t
         aTS/6Hi5qUKXFctyqWNlJ8pcNpr9cZQM3uOFqIX6eC+moSxHPxM9V/pLyhkVr1T79H+p
         G5iQ==
X-Forwarded-Encrypted: i=1; AL+hErG3s3w2AwkL3fy4X28ech3dswW2KRyWldpzdjlO479odLhENaTrNSuNK4uOovD7XQMcVNshbXN/zCOC8qo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NbRgpnnV+KdLZw0S/4xYZxqNAUdeSwTOXRlK4x13ACHxvRj62
	hJqTCW8IQiHXuVaU3TpYSE2T40i6sstsSpGYuoirF5IDAnHcQJYodssjESjWzZPApVw=
X-Gm-Gg: AZFdTZfRNb3+dAlKieLK8w0FvasEa1CDKoS1y6kwpgen0YN8ZbEA4MkPTiajpWqgToz
	DJA26900BN/ybQBaTpQ3OALxecR1ee7amSD9qcnd2LMNhVcs5QiZj78XKEHIzwnvlbYnWntE68T
	jsHGzen9AXoju58YFpf7j57pASvFnlIAHU2pEPaMsujbBIER4KudF3eRDFxPWCp9QWuIDKFrvFs
	eFBJCjAol9O9yK8oYtrmBkR5F/6YBDPvEC/Z74HOyY8sKy3VsmQtLncGYTYdej6PGdzcII0M6P5
	sTZUgmYiK6GfOnQ62IphfHgyTF3gws+Ne7aaXH6n7Sr5bvCAx/tnDzESHTqgn0VNoh4QuRtHdwz
	d1GJUVah9UeZ5vGa+rKLCaEKdZoVFcDPRlAjjB/BdLr+Y6TkljOskYO7DM/V/PDs4TsFClC0XoR
	50T8dffpYsd+LTRJ19m8m+CS4i/Te1v8MiBovQrdCpST4ea+zIg2S5C4Z+xkyO0Vyw5L0NRzuxp
	nTWvciRztH10sZ9ckg/SWx9X14U8CcX5PuLHLcTIoAaLtusqKeAyIbt+ix8Tuv898qjn7Yhd9Tr
	RWo+CcCleEAJb5EkTiSmbUoyFYOTqakR2BGPNB2pGvKdbOTbn5qe+r/QpmnnnUU37zhFWKmx7P2
	rb4C7AIb0eiu1B9frVnWPuzZ11wHe6+901BJ1BWWO0dn2wvYRhAP484USHbYzTYLwBhCMVTikug
	WlEmo4otkzYJlkosvVjCQns8m3L1Be3ukEA7QEX3OVGe5dK2nZWqLfboTWZLYUsIQj1ulnFaAJf
	HjiFCh0DIacc8icwsKzm1hLFIXe1XA1cSN9FS/e
X-Received: by 2002:a05:690c:4392:b0:8b4:bc98:aa51 with SMTP id 00721157ae682-8b735b46cd6mr12703667b3.45.1796837140105;
        Wed, 09 Dec 2026 09:25:40 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ed8b1sm12582297b3.38.2026.12.09.09.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:25:39 -0800 (PST)
Date: Wed, 09 Dec 2026 12:25:37 -0500
Message-ID: <90c77ebc66d42ed2f9a1a4991409db84bf27f838.1796837105.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2] mm: page_alloc: support __GFP_ACCOUNT in the bulk
 allocator
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>,
    Vlastimil Babka <vbabka@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Brendan Jackman <brendan.jackman@linux.dev>,
    Zi Yan <ziy@nvidia.com>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    axboe@kernel.dk,
    urezki@gmail.com,
    willy@infradead.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

I ran into this while looking at adding charging for copy_splice_read().
io_uring regions and the vfio migration drivers (mlx5 and virtio)
already pass __GFP_ACCOUNT to alloc_pages_bulk(), so there's some demand
for this beyond splice, it seems.

Let's allocate the batch as usual and charge it afterwards with one
obj_cgroup_charge().

The batch charge reclaims if it has to (and may try once more after
draining the stocks), but it doesn't call the OOM killer or force the
charge. When it fails, the pages are charged one at a time with the
caller's gfp instead, as they are now. Those that still can't be charged
are freed.

So that is to say a cgroup that is at its limit with nothing to reclaim
sees the same OOM and throttling semantics as before.

A couple of things worth noting:

1. Since the pages are allocated before they are charged, an accounted
   request gets at most 2M of pages per call. That bounds what a caller
   can hold before its cgroup is charged for it. It also keeps callers
   that were held to one page per call from now dilly dallying under the
   pcp lock.
2. The pages to charge have to be next to each other in the array.

Here are numbers with gcc 16.2.1 on an i9-14900HX in a four level deep
cgroup. The splice rows have a test patch that makes copy_splice_read()
pass __GFP_ACCOUNT and top up a short batch one page at a time:

                                           before  after  not charged
    16 pages allocated and freed, ns/page     139     46           37
    splice through a 64K pipe, MiB/s        22408  27895        29520
    same in the root cgroup, MiB/s          24921  29589        29613

Signed-off-by: Chris Down <chris@chrisdown.name>
---
v2:

- Cap accounted requests at 2M instead of 512 pages (Sashiko)
- Fix what the changelog says about the batch charge retrying (Sashiko)
- Rebase onto v2 of the memcg series and measure again

v1 at https://lore.kernel.org/r/6343f6e1254d75be39b27e612af5845b4a951ad5.1796704193.git.chris@chrisdown.name

This is based on mm-new with v2 of "memcg: speed up
memcg_kmem_charge_page() and friends" [0] applied, and the numbers above
were measured on it. That series charges kmem pages through the objcg
stock and lets the stock hold whole pages.

[0]: https://lore.kernel.org/r/cover.1796765403.git.chris@chrisdown.name

 include/linux/memcontrol.h |  9 +++++++++
 mm/memcontrol.c            | 41 ++++++++++++++++++++++++++++++++++++++
 mm/page_alloc.c            | 28 ++++++++++++++++++++++----
 3 files changed, 74 insertions(+), 4 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index c0833d853da1..d818fbdb7776 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1800,6 +1800,8 @@ static inline int shrinker_id(struct shrinker *shrinker)
 bool mem_cgroup_kmem_disabled(void);
 int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order);
 void __memcg_kmem_uncharge_page(struct page *page, int order);
+unsigned int __memcg_kmem_charge_bulk(struct page **pages,
+				      unsigned int nr_pages, gfp_t gfp);
 
 /*
  * The returned objcg pointer is safe to use without additional
@@ -1899,6 +1901,13 @@ static inline void __memcg_kmem_uncharge_page(struct page *page, int order)
 {
 }
 
+static inline unsigned int __memcg_kmem_charge_bulk(struct page **pages,
+						    unsigned int nr_pages,
+						    gfp_t gfp)
+{
+	return nr_pages;
+}
+
 static inline struct obj_cgroup *get_obj_cgroup_from_folio(const struct folio *folio)
 {
 	return NULL;
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 5b6e9138c2e6..e37e317c5995 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3385,6 +3385,47 @@ void __memcg_kmem_uncharge_page(struct page *page, int order)
 	obj_cgroup_put(objcg);
 }
 
+/**
+ * __memcg_kmem_charge_bulk: charge an array of order-0 kmem pages
+ * @pages: pages to charge
+ * @nr_pages: number of pages in @pages
+ * @gfp: reclaim mode
+ *
+ * Returns the number of pages that were charged, counted from the start of
+ * @pages. The caller has to free the rest.
+ */
+unsigned int __memcg_kmem_charge_bulk(struct page **pages,
+				      unsigned int nr_pages, gfp_t gfp)
+{
+	gfp_t batch_gfp = (gfp & ~(__GFP_NOFAIL | __GFP_HIGH)) | __GFP_NORETRY;
+	struct obj_cgroup *objcg;
+	unsigned int i;
+
+	objcg = current_obj_cgroup();
+	if (!objcg || obj_cgroup_is_root(objcg))
+		return nr_pages;
+
+	/* The objcg stock takes the number of bytes as an unsigned int */
+	if (nr_pages <= UINT_MAX >> PAGE_SHIFT &&
+	    !obj_cgroup_charge(objcg, batch_gfp, nr_pages << PAGE_SHIFT)) {
+		obj_cgroup_get_many(objcg, nr_pages);
+		for (i = 0; i < nr_pages; i++)
+			page_set_objcg(pages[i], objcg);
+		return nr_pages;
+	}
+
+	/*
+	 * Mimic the way retries, OOM kills, forced charges, etc work for single
+	 * pages
+	 */
+	for (i = 0; i < nr_pages; i++) {
+		if (__memcg_kmem_charge_page(pages[i], gfp, 0))
+			break;
+	}
+
+	return i;
+}
+
 static struct obj_stock_pcp *trylock_stock(void)
 {
 	if (local_trylock(&obj_stock.lock))
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6..1009dc4c502b 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5187,6 +5187,12 @@ static inline bool prepare_alloc_pages(gfp_t gfp_mask, unsigned int order,
 	return true;
 }
 
+/*
+ * A __GFP_ACCOUNT batch is allocated under the pcp lock and only charged once
+ * it is complete, so it can't be arbitrarily large.
+ */
+#define BULK_ACCOUNT_MAX_PAGES	(SZ_2M >> PAGE_SHIFT)
+
 /*
  * __alloc_pages_bulk - Allocate a number of order-0 pages to an array
  * @gfp: GFP flags for the allocation
@@ -5222,6 +5228,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 	unsigned int alloc_flags = ALLOC_WMARK_LOW;
 	unsigned int zonelist_iter_cookie;
 	int nr_populated = 0, nr_account = 0;
+	bool charge;
 
 	/*
 	 * Skip populated array elements to determine if any pages need
@@ -5238,10 +5245,6 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 	if (unlikely(nr_pages - nr_populated == 0))
 		goto out;
 
-	/* Bulk allocator does not support memcg accounting. */
-	if (memcg_kmem_online() && (gfp & __GFP_ACCOUNT))
-		goto failed;
-
 	/* Use the single page allocator for one page. */
 	if (nr_pages - nr_populated == 1)
 		goto failed;
@@ -5261,6 +5264,10 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
 	gfp &= gfp_allowed_mask;
 	gfp = current_gfp_context(gfp);
+	charge = memcg_kmem_online() && (gfp & __GFP_ACCOUNT);
+	if (charge)
+		nr_pages = nr_populated + min(nr_pages - nr_populated,
+					      BULK_ACCOUNT_MAX_PAGES);
 	zonelist_iter_cookie = zonelist_iter_sample();
 	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &alloc_flags))
 		goto out;
@@ -5326,6 +5333,9 @@ retry_this_zone:
 
 		/* Skip existing pages */
 		if (page_array[nr_populated]) {
+			/* The pages to charge have to be next to each other */
+			if (charge && nr_account)
+				break;
 			nr_populated++;
 			continue;
 		}
@@ -5354,6 +5364,16 @@ retry_this_zone:
 	__count_zid_vm_events(PGALLOC, zone_idx(zone), nr_account);
 	zone_statistics(preferred_zone, zone, nr_account);
 
+	if (charge) {
+		struct page **batch = page_array + nr_populated - nr_account;
+		int nr_charged = __memcg_kmem_charge_bulk(batch, nr_account, gfp);
+
+		while (nr_account-- > nr_charged) {
+			__free_page(page_array[--nr_populated]);
+			page_array[nr_populated] = NULL;
+		}
+	}
+
 out:
 	return nr_populated;
 

base-commit: 5de611897f30f5c33d3bc62b67a5c51c225917b4
prerequisite-patch-id: 213e8c8c84b6de5e90657657d822dff57955777c
prerequisite-patch-id: 1a0f825ce22d567d33d0ec09ede4d81455038425
prerequisite-patch-id: b79457852cd4d83ad0370eed3afdf388ec528387
prerequisite-patch-id: 8c6cc69c3aa5b9829abe2580a53c899af6690acb
-- 
2.56.1

