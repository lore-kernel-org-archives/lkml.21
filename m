Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764254;
	b=H6q/TZxhbtY2WBmJDD2qj4tOz0ARyMqWgRHgpOBvvJnf//mm878Z6be7fqYXi2n+tCiX
	 PWIgrBGK7NkoF/TAFWS56/G7EmDJHnRRbjIBy+OM2wIHBKkrQYdEJNIKpnTNzLgX83+Gu
	 2AarMSfqUXjcFUWVdLOCxgXRdkvKBp1DSqQsGYMZcpj2PDM8Es+9HTJ94+tu8G0r7KjX0
	 /te8xv3CJ8MVcNL3xcKlh0JsIBz590Mi3V18uqrd4OpjlnNAVdZVRbIupVXOEeatz5VoO
	 OtA3m4FyPKeC5F/8iEDBwXAcbmcldz8KRiJyAMXvEQld8wLOf1UUuzqTllRA/uz10og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=FbG5Nj0t4gETPREFja67b5GZBx5hfjFZwb5XmutvOqQ=;
	b=F5emSiksU+N38cd6siLAGVNa9wydPbGU6ZgIdxgA2ejVzfkdHpHZeZCM0SV9plEgUxHB
	 W/EIdw5/R45nOFNplmJiztJS1Qp6gY5valx9HXUp9hN8lQ3FNY5Q5+GUt003TrAiWH7ez
	 Z2EQnP510Ao6yQj6ZRKCElZFe3MbvK44LJsRgX3ZQ5NpGuU5t5G9YB9B/eY6qIqAnITIM
	 /JODmZQjBUF8lcN/HvgAc4GanYQ5kxG2imuUX68EBHf2PFm4QIItvVbrKCf/nayWvzkaR
	 y0sFTFS/ATxBMtCjpWi+G9LIHfB9f/lOdCxBKDYfrU1bMB4nq/z5+eqn+7HUKM+e+Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pIjiF7o9;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB9E606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CB9E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pIjiF7o9
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4f4095a7aso3413497b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764253; x=1797369053; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FbG5Nj0t4gETPREFja67b5GZBx5hfjFZwb5XmutvOqQ=;
        b=pIjiF7o9xiWtMLqv8DiZFdeISNLunLm0obIT9SpcR9rLvQzngdrLtcJ5DzCbLhFAcF
         p9IhD3RJ7Pjn00zy3ONfgKHMo1O2ORTUruxqIFbwRPADIiZS7/m+oqosbRYT7T6SXlLH
         z+XHijHsY7kESuhbjAZ3kJ+iu8kFS8CC6s+iM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764253; x=1797369053;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FbG5Nj0t4gETPREFja67b5GZBx5hfjFZwb5XmutvOqQ=;
        b=zOVurJQnR8m3YawRdc0ey+M672IoJScrFgbz6JqNKTIwIqEFY5StopIS5xAgFqbkPg
         GO/+QKphu6WmL8+DLAQCSjcS2AemZ1ZLOqhH/dtg+htrAPsKfAUPNoRI81jemwIbWSNB
         XG5gu8QBXc4i/iU0allVz9rrtftfD+i3twjDPZN9pNon3rwrCnintOacPUI3frPJasz6
         i2epzNQv5vk9MZaaH9pVKhGbbqj97DrBJgW6Qq9sp6DqTJsKjIWYyi04s/6oXsaUienY
         UAM48orD8oLY4dphPnvdCgTdJ0526KAWeDIpPAilStRdZVEvnWkQG+0h359xt2WbP5W2
         orIg==
X-Forwarded-Encrypted: i=1; AL+hErEf0tMDSki7Pm1mfwacxf4xNQw7h0znyB0jX9eKNKpNeMz+Mb2GxOZcSHU3I0jLxAAFrag1OMONrY1tjZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uECvRElDdcohwsVSVx9sDv0xXjIzwyL0Uxe5sqidrjiEMoUaC+V
	8VSfAPBRGTslo5RUu83xPkqt8EcLebNwT3yFEQRNBhMyN+RUmgqY+MGPwnbDDf6ntek=
X-Gm-Gg: AZFdTZditDEw7YTVSgXmtOi74/LIyRqdrJJxJ/Rd/oP3/BVG4bEvTVfIzEFXvuO2JFU
	5ALu8hZn5x318ZwxHvs/74EgRX2qx7MHZkYKBtHco7KuS/IkqmZKuluSC9pW/CXQY4VIR79V9uU
	8QNYDTD7Q7T8Zv2LvjivnXv6vWIv6F4r9m9xqO0L/K7OPWk6J9EkdyxhAFrw4NunoIHInZ6u2xM
	VnStpArDm4d48RGfSLpxXWcIHCm0XKFOW3bFFpIy47I5KEDK756FbF7ze6hc8EXl4sbtdHKE4/q
	yasA2Ev12/reH1GZsgwQM+QdiKB2Iwnn2WNnsSEGSOYjvqW4hWDjZoD8xnXra9nHi/ce7R2rRZ+
	K+7dlXIbdM5A2ZgOzkgXReJ1IxOS+w/0VV7kXDL7gBQQOQFIjnDWSVo0V2k8bwbH2U905n0VbQs
	oT6xFiLYcpF2IHV3toGYa8PYQ07GQV4DQ9u9+6lPD8u/z4Ix5PV0ILXCUU5e640X/8Y++aITWEp
	wJMHmXe6WE6UIjxMWdC4jMDNFWh+E7IUq951WU01wrXyJs2Tve6ZfMFI6cTHD2NfUYHEdWPCHic
	2jO7TjAk1SQpYBCh1VOHiwl+tE6jIu+NtJfxaFLDOg4XFehLp4fQLiQ2wJBDnAB2ZaIDW7LjOz5
	s1UmyxPW2JY3MtisO+aqCHSWsjkF+UhwYSD5YQvhb36LvejVlHl5Inhcp50VZKHON9w1eqG7ZZK
	dHfSkeppG7PTJfIrIwCgKLF6y0LdR2coIow03soBlT2ctsXyK/llFayYQu5qnBFHMQDSmO+BjPS
	yOR7/WWDNs1m73VcCw74kFcgy8ajQG8mci6D+sI+w==
X-Received: by 2002:a05:690c:12:b0:8b4:d621:8849 with SMTP id 00721157ae682-8b7359e56cbmr3263937b3.15.1796764253309;
        Tue, 08 Dec 2026 13:10:53 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364ea303sm1426767b3.4.2026.12.08.13.10.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:52 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:50 -0500
Message-ID: <3e9cb7667b68535a6cdf6c7dad733537a7fa6277.1796764025.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764025.git.chris@chrisdown.name>
References: <cover.1796764025.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH v2 2/3] memblock: add memblock_phys_alloc_hugetlb()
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
@size, so its retry is the same as before.

Getting past a bootmem area now takes up to (@size + the area's size) /
@align retries. For hugetlb_cma, @align is the gigantic page size, which
is at least 1 GiB on the architectures that support KHO, so that is
about one retry for each GiB of the area and of the bootmem it overlaps.
Each retry is a memblock search at boot, so the extra cost is boot time.

There is no intended change in behaviour for memblock_alloc_hugetlb().
We are going to use memblock_phys_alloc_hugetlb() in the next commit.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/memblock.h |  4 +++
 mm/memblock.c            | 70 +++++++++++++++++++++++++++++-----------
 2 files changed, 56 insertions(+), 18 deletions(-)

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
index d81f2074e16e..9a04627d1db5 100644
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
 
@@ -1782,14 +1791,14 @@ retry:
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
@@ -1801,18 +1810,43 @@ found:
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

