Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202782;
	b=BwhbzwQ8dKJ8z6ZNPzyXqUiik2DkSsO3yckVfwco5jGBiO5XnLQ4mNrhK5iIeYX0I2EF
	 p50ZyZ2mVzeeRqu/Yka5frSJb5uMTm9w3vFQ1lxrnlW7F8L62An8xx1fhDs5qSHkm9gIj
	 Sjbj0wTIXbxuYiI8MMUUbzWm2ikSOeeCqhtqxRLPkqiSq1ef93Z5IDcAV3XTj03NZGE6e
	 CE15bU4f2ek5u9J/CQUncmkOLHHgtZv7ndq3DddwrK/qGOwfDnZ9XDk5+izNP7NuwjLEl
	 A+tLrbQBc3CqBuKgQskpdGLnzADR1+i8TLDv9xanYdgryx9okB5mZs3gZ39aTLv1e9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C16s4ej7Fh7kpzAsYWTPdagUyQ2ddZCLomyS2sGhoIY=;
	b=IUyTUa0LDUGotl2hP1Sbm56bDam1MOC5UuQNiNdCoirLAx1sBoDSclMFwzFO6ewp3xiV
	 sMymPG6vc/3dSFJNs0GKbrFx+hQUu8l3AYEE43oCLczuUAM3sXQoqkdj28o6PkRqNUBhU
	 BKPT8CgFhFAXvmqUE39T3OGG6qLxFrB/IzHAkjyXIHDEw8Yu0kUENjacV5OOBR2uANM8B
	 BaC6LIVq1hymEeV5p5m0ODpJmK2gqvJyYSIfWFELMH/RajHcnj/X1A2q5PitkRdJ/xQHR
	 T/LI3KPvKBBif/XrhlBMh9b+sdLivZbvF4CboAn6mkACgimlmYwzBJo7AEX05hiFXrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFPiqckW;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A22C606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A22C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFPiqckW
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so6078677a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202781; x=1796807581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C16s4ej7Fh7kpzAsYWTPdagUyQ2ddZCLomyS2sGhoIY=;
        b=pFPiqckWHfS05VNavyKJlMcEOhmLRl/FFOZT02KjXqjBtCfGRIMYNCHAXWxwEIQN9H
         75Tgdt0FYB9IpM3FGUwqoF9a/g4W1ciPVuOOcPS06G5GD/i756ZV008SHIswg3wHyMpv
         NPiWMeWztGdDqgex48kuwWIN9LRedPK7QMcDe+U8Y1/B/aIs9qmi0O+P9qx5dPkgpWbW
         +XWmelgI14Nki1REDqfpWuPc5otyIVTKX6ft5nW4W/dHe/MbbHsW/49c+px7lw9Xf8Ks
         /qJ0hz85ks0yixv2cuOkUTsbwy2gMBTOWnfOPuL7r5lJwmrysO9e6zrCiOMS8tpuAWxZ
         U23Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202781; x=1796807581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C16s4ej7Fh7kpzAsYWTPdagUyQ2ddZCLomyS2sGhoIY=;
        b=0YsQiuO/T4n3kZO8myuLVSRvlrFv9WF4xPGwY3+ww/R5oho7Q30a0wvrXHxomMhoPi
         Sqiu/EGz30BR00HwLUykTuck5dHJ7qYoEjoCx+YQjoo4pkTf2IXQxnJl1hGzEY5HjNgj
         fz02Nk8PNXGgR0/WXQ1KV1D18DV9rplu4raSBJEiqoJGTs0zdF0gC010iK0ka8MlO3IH
         C9p8yDt3xPng/th33LUrC+IRK8KX7zlhls+5HYf7KHVu/N7+oTsIZZT0KWg32iiZ51AJ
         8u7X8YEd1EtoZwrfOm47heggnfQVecycuMPSfcLSTEP2tWAzk8/uJDJBpQcuyxwlj/xW
         a1zw==
X-Forwarded-Encrypted: i=1; AL+hErF0UWw5PoUqIqO/hZLnIWbuhdCSyULgikq1i3oz4gwSXdrzOClBH6guQ9ZtR3jHB4NFOeHayfOgQ66FAaI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2709rZW2hFbf0sqYUQfvvl9vf20IEaa4F5u9wVtX2RDnLnBUQ
	9jswGoinE6VH5UsCgkndb3SJC0w8wz7GzYBTLPUMzjRKoazchYV5CxWX
X-Gm-Gg: AZFdTZddlvxJT8NqUJJsROHNNYgAtuJ9LF8tfbjjaxW4R/YBpv7/qm2LEskl5hzzwPo
	bXhU7uwUbngXvr8mBbiRHy5FodALIYzrdX75cHX2NZB2xjyE/UoYE6vJeSyiaTPxq11++JMfEoG
	SW/N3W6HhE3b5irTa/XRM6BjVywJi+XI05/ouuTNM7xMQQxzjsJNJ/X2pahWXKEVadMxwvXJ7eK
	mV1gMYJrhawRoH6GFlDdHoB9RaYwCwl6Szb/HIMGmOl6XdQiOCFmNOIulkXvwosBcw8CT7be5l4
	CLK7FT6SFtOnnKR0Sg/X2WNUmCPPNcnQk7yBf5Z93NSAB3Q6iyGpT1Ge8nYslC+OA2j0jEygYE5
	gSdViubagfXalO4+3QE/Xl3xMxahmn82Dm4LWrxSWDdztE2Ro4JNuYTz+HIfFnvEiu6z/+GJpBT
	/b9pNrpNZ/3TesnKqM+2Sa3d6mMO7Ba1VhGnv/1Tnur+N2WHrfDew8WLl1D6/g1Rw+3r2BgZzLf
	IR7xtuM+RB/tCtxyD/45NznzwKA+qfI34Kr9KxZ26eo46XvxEzTSZA8//Mo3F+Z/cFUQN5eJris
	Q+7XOoZPT9d4irXIuEXTXz4aNYBduYI84scNR6dW1qY/k8mZzQZxIKWHig==
X-Received: by 2002:a17:90a:d444:b0:3b4:15e3:3a53 with SMTP id 98e67ed59e1d1-3b41cb53acbmr40857818a91.66.1796202781144;
        Wed, 02 Dec 2026 01:13:01 -0800 (PST)
Received: from mi-OptiPlex-7060.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65347467a91.16.2026.12.02.01.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:13:00 -0800 (PST)
From: Wen Jiang <jiangwenxiaomi@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org
Cc: Barry Song <baohua@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Leo Yan <leo.yan@arm.com>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wen Jiang <jiangwen6@xiaomi.com>
Subject: [RFC PATCH 1/4] mm/vmalloc: extract vmalloc_area_map_range()
Date: Wed,  2 Dec 2026 17:12:09 +0800
Message-Id: <20261202091212.363755-2-jiangwenxiaomi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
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

From: Wen Jiang <jiangwen6@xiaomi.com>

Move the mapping of a vmalloc area's pages, including the gfp scope,
the __GFP_NOFAIL retry loop and the failure warning, out of
__vmalloc_area_node() into vmalloc_area_map_range(). It maps the pages
[start, end) of the area, where start and end are indices into the page
array, with the given shift.

The warning for a failed mapping reports the size of the mapped range
instead of area->nr_pages. Both are the same at the only call site,
which maps the whole area.

__vmalloc_area_node() still maps the whole area in one go. A follow-up
change will map an area in several runs with different shifts.

No functional change.

Suggested-by: Barry Song <baohua@kernel.org>
Assisted-by: LLM
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
---
 mm/vmalloc.c | 64 +++++++++++++++++++++++++++++++---------------------
 1 file changed, 38 insertions(+), 26 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index aeb1cd4a53850..eb28dbd29c2e1 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4005,6 +4005,42 @@ vm_area_alloc_pages(gfp_t gfp, int nid,
 	return nr_allocated;
 }
 
+static int vmalloc_area_map_range(struct vm_struct *area,
+		unsigned long start, unsigned long end, unsigned int shift,
+		pgprot_t prot, gfp_t gfp)
+{
+	const gfp_t nested_gfp = (gfp & GFP_RECLAIM_MASK) | __GFP_ZERO;
+	unsigned long addr = (unsigned long)area->addr;
+	bool nofail = gfp & __GFP_NOFAIL;
+	unsigned int flags;
+	int ret;
+
+	/* __GFP_NOFAIL and "noblock" flags are mutually exclusive. */
+	if (!gfpflags_allow_blocking(gfp))
+		nofail = false;
+
+	/*
+	 * page tables allocations ignore external gfp mask, enforce it
+	 * by the scope API
+	 */
+	flags = memalloc_apply_gfp_scope(gfp);
+	do {
+		ret = __vmap_pages_range(addr + (start << PAGE_SHIFT),
+				addr + (end << PAGE_SHIFT), prot,
+				area->pages + start, shift, nested_gfp);
+		if (nofail && (ret < 0))
+			schedule_timeout_uninterruptible(1);
+	} while (nofail && (ret < 0));
+	memalloc_restore_scope(flags);
+
+	if (ret < 0)
+		warn_alloc(gfp, NULL,
+			"vmalloc error: size %lu, failed to map pages",
+			(end - start) << PAGE_SHIFT);
+
+	return ret;
+}
+
 static LLIST_HEAD(pending_vm_area_cleanup);
 static void cleanup_vm_area_work(struct work_struct *work)
 {
@@ -4078,21 +4114,13 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 				 int node)
 {
 	const gfp_t nested_gfp = (gfp_mask & GFP_RECLAIM_MASK) | __GFP_ZERO;
-	bool nofail = gfp_mask & __GFP_NOFAIL;
-	unsigned long addr = (unsigned long)area->addr;
 	unsigned long size = get_vm_area_size(area);
 	unsigned long array_size;
 	unsigned long nr_small_pages = size >> PAGE_SHIFT;
 	unsigned int page_order = page_shift - PAGE_SHIFT;
-	unsigned int flags;
-	int ret;
 
 	array_size = nr_small_pages * sizeof(struct page *);
 
-	/* __GFP_NOFAIL and "noblock" flags are mutually exclusive. */
-	if (!gfpflags_allow_blocking(gfp_mask))
-		nofail = false;
-
 	if (!(gfp_mask & (GFP_DMA | GFP_DMA32)))
 		gfp_mask |= __GFP_HIGHMEM;
 
@@ -4145,25 +4173,9 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 		goto fail;
 	}
 
-	/*
-	 * page tables allocations ignore external gfp mask, enforce it
-	 * by the scope API
-	 */
-	flags = memalloc_apply_gfp_scope(gfp_mask);
-	do {
-		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
-				page_shift, nested_gfp);
-		if (nofail && (ret < 0))
-			schedule_timeout_uninterruptible(1);
-	} while (nofail && (ret < 0));
-	memalloc_restore_scope(flags);
-
-	if (ret < 0) {
-		warn_alloc(gfp_mask, NULL,
-			"vmalloc error: size %lu, failed to map pages",
-			area->nr_pages * PAGE_SIZE);
+	if (vmalloc_area_map_range(area, 0, nr_small_pages, page_shift, prot,
+				   gfp_mask))
 		goto fail;
-	}
 
 	set_vm_area_page_order(area, page_order);
 	return area->addr;
-- 
2.34.1

