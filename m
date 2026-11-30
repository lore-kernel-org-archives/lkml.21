Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796012369;
	b=1XQFC+WPJDkuYMwwbkly+dr58/O4pzcltBrtL2BOsowW2cAoFOJFIny71SyY8GLoBxVL
	 91bSyJuzG4SfSwBH24UnJGReeHvLj+6Klmv3X/rIHuqEN0cBEhWDl5p8h+q56b6pN2Cyw
	 ZU5L3FjrYs43LBqhzE7w80qAyN97zOnaHXRWeA85hlnDT9XI25TdUJzd9iFjJXN3qC38c
	 NkW+om0MlKv8azon1KOWRd2IL2AEBMBpLvAhtYRqyFdO89pVn65prHooPnaG/p1qTd91v
	 cyRrMqiswS8EcCaFvK1iE9xevg6uGRQGGdwJhbDfsPk/SyQC9hZHHvhnqsYSZ+R/Jbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=LmaMKXovTk2TC8Cjqt2p2bH1UWAFcu2jc/CRzw5p0to=;
	b=zjyhbq89duVKxKv6N4zVLv2VWp99v08uyd8yFcIDqSlzgB+LY5f5Zwgllde6JjZ1ppav
	 y1+QJsNT7LveMVihL+1FgZvZIComUs5beF12Kvfn+QQcCvCNIsXvteFKGWzGomtfDXlMC
	 dZi61gwNCPa4A1E9yQfjOCp3ydpxyKssG9LB28R3nsy0kRvZEof9PVfVtCB8NEi8mkIM3
	 rDPoXbxgUyc2V4jn6O7ll0F3TUoV4qtMJh5dtTC758MAgtAMFfVivADpgezOKNJypkmfJ
	 M4oBvJRKdbeDtMCvVe+RnSa3KXVqosJS5QLdjRR3bSwOdf6NpesDQSMLhhqz3QI0RgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oR1THzA8;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229F9606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229F9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oR1THzA8
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4e2fcc300so86066287b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796012368; x=1796617168; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LmaMKXovTk2TC8Cjqt2p2bH1UWAFcu2jc/CRzw5p0to=;
        b=oR1THzA8EQCXm9DUjsmbrNhTNazFApgkVfcokNPHDGMi7nnq2NT3ofbObqLPRNgqWA
         Gmm+m1GqpIvXhA1+ke6diH2YYNRr08uXjHUge7QRYtgg2BJlbjuCBdxBWi+iPahJcy9L
         M81jPOaT7J9O9o9NdtE/ECS1/M7RD20b6srEU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012368; x=1796617168;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmaMKXovTk2TC8Cjqt2p2bH1UWAFcu2jc/CRzw5p0to=;
        b=ETp0A5fB+Se50U7uAcjD8vJss0N6BRlyFQUQRtQLbDIXeOduqJvoaYHfbWyp7Ud/bz
         zJDfxrMWMQ6JlZonwXyE+7JsiZVbIBqc3kGCazfdM1/E46E3LVH7aSOMGemICfwdx9+p
         Mvzz95HFmdHoi2vQosZY6vZ1y9s7G15dFC+wUQZxe6U78U0onVIepPR8x4lOSjBl69QR
         ZC9YR6MfApbqZDBn42f8TAE2/WKCqYjDB2VkCIqJdJe0mVqIAeUhIHy+zZU74Vfe+de9
         UBY4u2gZc50MthKKRkOZS2pD6vDFu6eYcstxIBCiB2ajLK43/d7CZrSqYXX89I+NPQ6y
         ixFg==
X-Forwarded-Encrypted: i=1; AL+hErHeOk7CcgJUxc3KvkqVWrD5O/jUQ0Arrrw26J5SOcMhfbVA67o4cmGWZRSU8D/1Cn4ufZlFIXrkzFJYy1Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UZ5PSoOql+OhdQUzLR15+3Fx2rivNyAJsUVphriLyAGgyuYFZ
	nkliZ9RNReD/eH5oJYHlWn4ah9tuACAfth184L/W+ujF5OXC9594tYDACtrMnt9pZJM=
X-Gm-Gg: AZFdTZfcVLUa4i3M8exwYJecFRiMVDtpNB4jJZy1qISsGm6DR3cFgYESjZ/DlosQWdq
	yHRcQQj3JLs7flkjI9djdgewSVOn2LDYVGj0U2VIU9MCSIB3YHSkRDrGQfXiJJS53mC9QAViEhq
	J6gxyex6HWeu2tP1zBUbzVxYvjA9i7tiaUIVlI1Pzqq5X+QKonyc6j7IYtGRKLWWYCkbB2Cceim
	FIqTCraxZJJmgpqZb2Lt3/Zi9yXOuUHMA/XMXQ6Kn5VAPxC9mtbQE7tKS9at0pkNPMn8ZGqCLpE
	C25534231FX0gvHMi5ZR1Tf/JRbPwfHBNw8YfRCDXkh4CYNgSbfLPM+kttEL4CqxgZV7uuTowKq
	aQ1OamjpVsrLyIPK5vr125+k2A5LKobIf3EzcpbnhV2btZX2qtxKddDt44crdsr0iLduGixSVtF
	eQwSl8YsUBf+Ix/hYCAUUwpZkkswBDwlV9L2ZDAcs4jrN6NZ660K5Z/kxy50O30hqWHnMlCqEOj
	bK6tCy1oi//64Hi29NOOk2I8oGqUBqmCgjphLzvCOuE1xl5tlE5opNacJqF6E/NC3wGiO25z2sy
	eqio89qR5yZBoOIQGNOFlV+E/YAtpYqzu9/+iDHOOmzVfYvrd6L0MaRpz5jV8JU0Z+GPNyxBDzq
	+hHx90UVwfqCMFOnZktj67uqc6xSNMAfRXh/g/fHNofcdsoB9xH4Fba/Cb6JmC3HUopK0J4/2Jz
	ZKpgi0tKlSkmcQVWhjsXxy/D2VyBLibg/9Ocz546bKRyHqzm1FZyRWB8f7+dMkoe885PYNw9cFT
	XFd1LgfidPoLLnrXB/v1YlUXkg0yk3K8eUsieSTZ1S6
X-Received: by 2002:a05:690c:c9b:b0:8b5:1085:bb81 with SMTP id 00721157ae682-8b5204981bemr120257707b3.51.1796012368234;
        Sun, 29 Nov 2026 20:19:28 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520ca0cf8sm121411237b3.29.2026.11.29.20.19.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:19:27 -0800 (PST)
Date: Sun, 29 Nov 2026 20:19:25 -0800
Message-ID: <a8ad9cbfe08caa2005a25ca50985ec6723e38fc8.1796006500.git.chris@chrisdown.name>
In-Reply-To: <cover.1796006500.git.chris@chrisdown.name>
References: <cover.1796006500.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] kho: count bootmem in zoneinfo's cma after a KHO kexec
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>,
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

On a cold boot, kho_init() releases bootmem to the buddy allocator with
init_cma_reserved_pageblock(), which adds each pageblock to
zone->cma_pages.

A KHO boot takes a different path, because bootmem isn't reserved in
memblock:

1. kho_bootmem_migratetype() makes its pageblocks MIGRATE_CMA during
   memmap init.
2. memblock_free_all() releases the free pages.
3. kho_init() bypasses bootmem initialisation.

Nothing adds bootmem to zone->cma_pages, so the cma line in
/proc/zoneinfo goes to 0 after a KHO kexec, even though the memory is
still MIGRATE_CMA and its free pages are still counted in CmaFree. For
example, with 4 GiB over two nodes and kho_bootmem=32M,512M,256M, in
pages:

                     cold boot   after KHO kexec
    Node 0, DMA32        65536                 0
    Node 1, DMA32         8192                 0
    Node 1, Normal      196608                 0

zone->cma_pages is also what the auto-movable memory onlining policy
treats as movable memory, so after a KHO kexec it counts bootmem as
kernel memory instead.

Let's count the MIGRATE_CMA pageblocks in bootmem from kho_init() on a
KHO boot. With this applied, the cma line after a KHO kexec matches the
cold boot:

                     cold boot   after KHO kexec
    Node 0, DMA32        65536             65536
    Node 1, DMA32         8192              8192
    Node 1, Normal      196608            196608

You might wonder why we don't count pageblocks as they are made
MIGRATE_CMA in pageblock_migratetype_init_range() and
__init_deferred_page(). The reason is that, with deferred struct page
init, __init_deferred_page() makes bootmem MIGRATE_CMA on a cold boot
too, where init_cma_reserved_pageblock() then counts it again.
deferred_free_pages() also runs in several padata threads at once, which
would race on the counter.

Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 37 ++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index bbc0a0ac682b..ac9f101b00b8 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1860,12 +1860,49 @@ static int __init kho_kexec_metadata_init(const void *fdt)
 	return err;
 }
 
+static int __init kho_cma_area_intersects(struct cma *cma, void *data)
+{
+	phys_addr_t start = *(phys_addr_t *)data;
+
+	return cma_intersects(cma, start,
+			      start + pageblock_nr_pages * PAGE_SIZE - 1);
+}
+
+static void __init kho_account_incoming_bootmem(void)
+{
+	for (int i = 0; i < kho_bootmem_cnt; i++) {
+		unsigned long base_pfn = PHYS_PFN(kho_bootmem[i].addr);
+		unsigned long count = kho_bootmem[i].size >> PAGE_SHIFT;
+		unsigned long pfn;
+
+		for (pfn = base_pfn; pfn < base_pfn + count;
+		     pfn += pageblock_nr_pages) {
+			struct page *page = pfn_to_page(pfn);
+			phys_addr_t start = PFN_PHYS(pfn);
+
+			if (!is_migrate_cma_page(page))
+				continue;
+			/*
+			 * A KHO boot can reserve CMA areas inside bootmem, and
+			 * those are already counted as part of their CMA area.
+			 */
+			if (cma_for_each_area(kho_cma_area_intersects, &start))
+				continue;
+
+			page_zone(page)->cma_pages += pageblock_nr_pages;
+		}
+	}
+}
+
 static __init int kho_init(void)
 {
 	struct kho_radix_tree *tree = &kho_out.radix_tree;
 	const void *fdt = kho_get_fdt();
 	int err = 0;
 
+	if (is_kho_boot())
+		kho_account_incoming_bootmem();
+
 	if (!kho_enable)
 		return 0;
 
-- 
2.56.1

