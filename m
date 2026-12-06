Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592912;
	b=qhuoR89pCZXXsNaIrVDwutmTLdYYytPfiOv50RlgucfTPstXLrNVcCigM1ZOofpYVfCk
	 VpOK5OuF+mKIB2384/4LudKIeNAIUNe+zgemkgN0ZYF+v23/4nF/+c+RwSXD0OSCeMr9G
	 0Vbx++UAPzt7J7A8VSFgRuez5JB6Jtb4KM5Tf9toUIXiHV6W0bz7ud2c9U6L09fciEoji
	 oPoa8wLTGNqaJS9MD/c+NcQaRsmT9Pi1fN35W1LHrEgXYm7fLhrRrhOjFu6BbcD/mdztk
	 QJ7czBftE/F2a+vrm2JJBhxVSuZ0ykoxHlMpYpFvbce8/Zf0pWVX1JEIZBvtp0Bn3cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=jp+Zo0H9ZBTiW7rBi4EgU02rrLoXHxq1KK954WqNkFw=;
	b=CRDkJJgMW2oXGQY2oGy3rWxGyxTwjL1ZHtweoVl2Wf6oORYTjKqnNuF3C6qB0i/03uj3
	 +6I2iAbeoGg/VoK+WOU+d69ym3Sv862Sm0noNmrJCUQPGmw//HeDp2+bJC/fyngqVuxPV
	 lyL8ch7kwWX5CM5jEZyZg10GRHZNj0EV0ySd798f8rBoT27phuOWeZClwZXdCvXLSLpCI
	 1lhEOQeM9WGHywLg5wZPmqm+K3TKsW+EdLw99odpSDkNftj4o5nhiQpUhVSsBGuDxY+yB
	 WRXdE3y1jmBDKQ7nZGHKXNX7TO6DYCN0bhR0lIiFy5Vo+pGZJslV8C+IqsMIqwKrRBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="cCPFZ/On";
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF23606A32F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF23606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cCPFZ/On
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db6d4054eso2462574d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796592911; x=1797197711; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jp+Zo0H9ZBTiW7rBi4EgU02rrLoXHxq1KK954WqNkFw=;
        b=cCPFZ/Onc4tCowtz6R2Zwza7cxEF0gccCTMTwsQIZ6x8jWF1QdvCK5LdmVX6ENk/Yb
         l0LaqP/VE+Q4KaqC+mKoi/paxNLNZimL9rgqu07S+x4M10uFQ+4DEel0PYGkajGyCoAo
         37OXCCBtpB8MKzKEe+34Dn4Fq7TI2azxwgr6U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592911; x=1797197711;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jp+Zo0H9ZBTiW7rBi4EgU02rrLoXHxq1KK954WqNkFw=;
        b=XUdNKip+V2OoD7O2tAgbHXcAK35RIjH9vOtwk9w4eEa4X4zEBbWOFUCRv/tFBmZqcQ
         kS8hu2GlIttvsjyUR+C5CxzL1bA0huTIb+zrVwgq6HBV4ik3qN/v2c4xNG2v+jDyLG50
         IqvWgoZopwHPy57nyB5W19O6ngzqLyuvZt9GwrMQtb3gKUapflgrFEAkgrcV75lZkOlF
         cO/Z57+d0nM3cZdEdNgBTanQu/MfXsZzZjidagutCaLuO7shuLIqbx36kk0VVFkGy8+0
         3eeJ0s86TQjCqq/hi9KZSGMj2bWNDxZ+9zmorFOOmjFy0ycN94t6ZGRWZwvFxJrPUBaQ
         qMzQ==
X-Forwarded-Encrypted: i=1; AL+hErH6GTmdwlW5Bixaz26qYRP8gWiMWatMrniqBRLa+8D8ClqAUvHFyREsYgOmuP0K2LAbo5oVKKifx5HBSl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnFex4b47DqjLEvs0IWn4hEKZpvlVNSvPf5HIOuKTZa7Od7dym
	XV5F4gHS4kOrEPqG4AhkuSdbYbCdLK5Xy66VH1gX/AHRJzdW8Cbhir+Wr1rhX3tyPDM=
X-Gm-Gg: AZFdTZf1VO158GFe2iwz7tTEM7S13DIENBh5Va54nWizuyTEDAPZUUkhDNijXJvAwan
	ejGk2/jgSxObIgSFx0ZrfthhveTUgIOzFYQhQxaQNgrp0YzTs6m7Jrz2qnUBQb+mJGyXTMmX+O3
	r/UYCKjwzzSQAfC5HgxNYvsTNgnGloPRcKCBriBplrfV5PDU4ju+HQuPIR6RdstL3IREtfMjiwh
	UCN801ZaRBEJ5/FMBaObXbAao1t0WJLoLs8WepSgZZVEvgCvB3uUUfcP9iFbpBLtWNlEqrnGDo8
	6GAMcmd+lHhyQVG0WNrt5QdmLOoLvVEQ2wfDO++olbDefoZuvxBW6baYjlIHTXV+GTksQ0x6yzV
	FMlOC1zJJkxvO7QC5aCW2RAaBROYRjvJHtG9JIA9agbxiHJ81Rr9ReIcs3etMEzKMb79q5slnjm
	t7EyGz52kE+4fus7xLYFXh4Q15N6R0yg2jS7Y2Ft4ppy4+HcAO9VpBLqVCdM87kXSKRk/glNnga
	dZN2ysOounZPVVX5lV8aRy9wilWjD80HLBG79n7T77x+aM5JKXoxL2+MlwCIvVl1hAtBFwiZn88
	tUtwyfQF/A924a9PkJ+UREq3dsCvVafoXW+3P5xvVbpVya3h+p77Mi9G0JvxTHx6vRQgHl6Rb1+
	iAHrRfxvMGrdlLZITuDqzFPA0VQBeXhwme1+U/LafkccZH6Es2pt18fa2QHgnCVfZljqz0Nh30y
	mfUMp1pfhKO5E6M4Lj6y9jGFsfBkGDkvKcMdS9b/Virwdl9qUYXmrth18Tc5bOHhvMay57Hu6WE
	AD85VXg2YaW4zND0DXz9lA=
X-Received: by 2002:a05:690e:13cd:b0:67c:1fc:2a49 with SMTP id 956f58d0204a3-67f6ec7e617mr3760918d50.54.1796592911335;
        Sun, 06 Dec 2026 13:35:11 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c087d4bsm3656289d50.4.2026.12.06.13.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:35:10 -0800 (PST)
Date: Sun, 06 Dec 2026 13:35:09 -0800
Message-ID: <34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
In-Reply-To: <cover.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH 2/3] memblock: add memblock_phys_alloc_hugetlb()
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    Muchun Song <muchun.song@linux.dev>,
    Oscar Salvador <osalvador@suse.de>,
    Frank van der Linden <fvdl@google.com>,
    Tarun Sahu <tarunsahu@google.com>,
    Samiullah Khawaja <skhawaja@google.com>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Changyuan Lyu <changyuanl@google.com>,
    kernel-team@meta.com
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

memblock_alloc_hugetlb() allocates boot memory for HugeTLB pages.
Importantly it is excluded when sizing bootmem.

hugetlb_cma areas need the same treatment, but CMA can't use
memblock_alloc_hugetlb() for it. CMA needs an alignment that isn't the
size, a minimum and a maximum address (for example 4G and the limit),
and a physical address rather than a virtual one. So let's move the
allocation into memblock_phys_alloc_hugetlb(), which takes those and
returns a physical address, and make memblock_alloc_hugetlb() a wrapper
around it.

When a candidate overlaps bootmem, the retry now steps to the next
aligned candidate, which is @align away, instead of past the whole
candidate. With @align smaller than @size, stepping by @size would skip
candidates that start inside the range just rejected, and some of those
may not overlap bootmem. memblock_alloc_hugetlb() passes @align equal to
@size, so its retry is the same as before. The number of retries now
grows with the overlap divided by @align. Each retry is a memblock
search at boot, so the extra cost is boot time.

There is no intended change in behaviour for memblock_alloc_hugetlb().
We are going to use memblock_phys_alloc_hugetlb() in the next commit.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/memblock.h |  4 +++
 mm/memblock.c            | 73 +++++++++++++++++++++++++++++-----------
 2 files changed, 58 insertions(+), 19 deletions(-)

diff --git a/include/linux/memblock.h b/include/linux/memblock.h
index 40e6e0aa2f8d..32257bbdf2d8 100644
--- a/include/linux/memblock.h
+++ b/include/linux/memblock.h
@@ -418,6 +418,10 @@ void *memblock_alloc_try_nid_raw(phys_addr_t size, phys_addr_t align,
 void *memblock_alloc_try_nid(phys_addr_t size, phys_addr_t align,
 			     phys_addr_t min_addr, phys_addr_t max_addr,
 			     int nid);
+phys_addr_t memblock_phys_alloc_hugetlb(phys_addr_t size, phys_addr_t align,
+					phys_addr_t min_addr,
+					phys_addr_t max_addr, int nid,
+					bool exact_nid);
 void *memblock_alloc_hugetlb(phys_addr_t size, int nid, bool exact_nid);
 
 static __always_inline void *memblock_alloc(phys_addr_t size, phys_addr_t align)
diff --git a/mm/memblock.c b/mm/memblock.c
index d81f2074e16e..06636d2a0483 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -1745,32 +1745,41 @@ void * __init memblock_alloc_try_nid_raw(
 }
 
 /**
- * memblock_alloc_hugetlb - allocate boot memory for HugeTLB pages
+ * memblock_phys_alloc_hugetlb - allocate boot memory for HugeTLB
  * @size:      size of the memory to be allocated in bytes
+ * @align:     alignment of the memory
+ * @min_addr:  the lower bound of the memory region to allocate (phys address)
+ * @max_addr:  the upper bound of the memory region to allocate (phys address),
+ *             or %MEMBLOCK_ALLOC_ACCESSIBLE to allocate only from memory
+ *             limited by memblock.current_limit value
  * @nid:       nid of the free memory to find, %NUMA_NO_NODE for any node
  * @exact_nid: only allocate from the specified nid. If %false, the specified
  *             nid is tried first, and then all nodes are tried as fallback.
  *
- * HugeTLB pages are always aligned by their size, so the alignment matches
- * @size. Since the memory is for userspace, mirrored memory is not used. The
- * memory is not zeroed. Does not panic if request cannot be satisfied.
+ * Since the memory is for userspace, mirrored memory is not used. HugeTLB pages
+ * can be preserved with KHO, so KHO bootmem is not used either. The memory is
+ * not zeroed. Does not panic if request cannot be satisfied.
  *
  * Return:
- * Virtual address of allocated memory block on success, %NULL on failure.
+ * Physical address of allocated memory block on success, %0 on failure.
  */
-void * __init memblock_alloc_hugetlb(phys_addr_t size, int nid, bool exact_nid)
+phys_addr_t __init memblock_phys_alloc_hugetlb(phys_addr_t size,
+					       phys_addr_t align,
+					       phys_addr_t min_addr,
+					       phys_addr_t max_addr, int nid,
+					       bool exact_nid)
 {
 	enum memblock_flags flags = choose_memblock_flags();
-	phys_addr_t addr, start = 0, end = MEMBLOCK_ALLOC_ACCESSIBLE;
+	phys_addr_t addr, start = min_addr, end = max_addr;
 
-	memblock_dbg("%s: %llu bytes, nid=%d, exact_nid=%d %pS\n", __func__,
-		     (u64)size, nid, exact_nid, (void *)_RET_IP_);
+	memblock_dbg("%s: %llu bytes align=0x%llx nid=%d exact_nid=%d from=%pa max_addr=%pa %pS\n",
+		     __func__, (u64)size, (u64)align, nid, exact_nid, &min_addr,
+		     &max_addr, (void *)_RET_IP_);
 
 	/* Don't waste mirrored memory on HugeTLB pages. */
 	flags &= ~MEMBLOCK_MIRROR;
 retry:
-	/* HugeTLB pages are always aligned by their size. */
-	addr = memblock_find_in_range_node(size, size, start, end, nid, flags);
+	addr = memblock_find_in_range_node(size, align, start, end, nid, flags);
 	if (addr)
 		goto found;
 
@@ -1782,37 +1791,63 @@ retry:
 		 * update start or end. Now that the search is opening to all
 		 * nodes, reset them.
 		 */
-		start = 0;
-		end = MEMBLOCK_ALLOC_ACCESSIBLE;
+		start = min_addr;
+		end = max_addr;
 
 		goto retry;
 	}
 
 	/* Found nothing... :-( */
-	return NULL;
+	return 0;
 
 found:
 	/*
 	 * HugeTLB pages can be preserved with KHO and no preserved memory can
-	 * be in bootmem. So retry if found address overlaps with bootmem.
+	 * be in bootmem. So retry if found address overlaps with bootmem. The
+	 * next candidate is @align away from this one.
 	 *
 	 * Bootmem areas are normally not very large, so this shouldn't take too
 	 * many retries.
 	 */
 	if (kho_bootmem_overlap(addr, size)) {
 		if (memblock_bottom_up())
-			start = addr + size;
+			start = addr + align;
 		else
-			end = addr;
+			end = addr + size - align;
 
 		goto retry;
 	}
 
 	if (__memblock_reserve(addr, size, nid, MEMBLOCK_RSRV_KERN | MEMBLOCK_RSRV_HUGETLB))
-		return NULL;
+		return 0;
 
 	memblock_prep_allocation(addr, size, true);
-	return phys_to_virt(addr);
+	return addr;
+}
+
+/**
+ * memblock_alloc_hugetlb - allocate boot memory for HugeTLB pages
+ * @size:      size of the memory to be allocated in bytes
+ * @nid:       nid of the free memory to find, %NUMA_NO_NODE for any node
+ * @exact_nid: only allocate from the specified nid. If %false, the specified
+ *             nid is tried first, and then all nodes are tried as fallback.
+ *
+ * HugeTLB pages are always aligned by their size, so the alignment matches
+ * @size. Since the memory is for userspace, mirrored memory is not used. The
+ * memory is not zeroed. Does not panic if request cannot be satisfied.
+ *
+ * Return:
+ * Virtual address of allocated memory block on success, %NULL on failure.
+ */
+void * __init memblock_alloc_hugetlb(phys_addr_t size, int nid, bool exact_nid)
+{
+	phys_addr_t addr;
+
+	addr = memblock_phys_alloc_hugetlb(size, size, 0,
+					   MEMBLOCK_ALLOC_ACCESSIBLE, nid,
+					   exact_nid);
+
+	return addr ? phys_to_virt(addr) : NULL;
 }
 
 /**
-- 
2.56.1

