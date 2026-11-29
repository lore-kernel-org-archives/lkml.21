Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795928514;
	b=S7MgocXrpohNg+MPtgg5DIUUtrYXw1P+ytTgmVWtF6S5ysyyUD3h3Q6whH38s6l/z2Vm
	 m6vZAIkMKB/616j98k8I0YJtj31R9OUIfJcDoE3kH2b8bHVtetIsDVVoUd3soy3qc79hj
	 R+LuyriS6D6DorlrW++SKtgbuob17VbVy0xieN/0vGP4mxR1I42x9LGdj4OVbGHpP+dHC
	 8cWh33y5mqNfTDcE30nAEBqHAsHO9BxlaDxKdg+zjYOy7mrkUR0v6kxm9+USmrGZkn5F3
	 07ISAgSqdDP/f16bA23RCWbZYq6df3x0ZGNGO/maB2wpI7ckPDND4RgOSNtPR4qzxJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795928514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=z9Ys2AJzkV9jdJvTkCF9uONLsemers68zWPXzBvS7nA=;
	b=r43nPC9F1RrX4Pk295ePE9KrgtKQbfTFY2oMCdBx7MMigLexgSoX+sG6315a1Fq4JWt5
	 MS47LAuUyx/k7r8x3B7TH3Y4J/FmoQFXk0fROkMqmP04jyTEoFFLb1SsFmiGeOTzvIKII
	 H1C6+jXf/87GfKMfY/v+dJsTEt4WihoWKbAhta5M5YWEO4Uep3ZUwWiOL90kCx42ivGog
	 9nyAikT9Jv3K4HIbJ562gPo10tQDlUiI5/5fylbfE6DpoUEoHZzjERj1SLunXeZ/260y+
	 t+YV1cg8/Vy7VjdToYsxFF+Zq/ZXVghKZWFegfpv/ATjTNILM/V5mMCI5KDzttNjGaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tgK2sIJ1;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61ED606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E61ED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tgK2sIJ1
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-679a2b5fe87so8445964d50.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795928513; x=1796533313; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z9Ys2AJzkV9jdJvTkCF9uONLsemers68zWPXzBvS7nA=;
        b=tgK2sIJ1FlZo73e17ThdRAhqp97gNt+RhN8efSxXuMRROBemjr7zEjC24mapFZu9Hx
         9Qhl3LjV0oeGxwWrcptr0y6hlkd+2G/VIosVr6qapv7MF+ExsU2fWrbDJSRPI2Rfu9kB
         +75DAP/v2AvbnOkL/GSEmmd38rAm8bs0QUTJ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795928513; x=1796533313;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z9Ys2AJzkV9jdJvTkCF9uONLsemers68zWPXzBvS7nA=;
        b=JA/GVRkiy0S7/69JtTciBwle72J3EnJbtE1WuqNrlUYfDmIjgSuDx5+IwI5qIo5ElW
         3fbJvQ73I50jp1yMFmaCja2I383NY/X1SiVHYiBeYVyGwP71IBpdGmn1etyYLfOglRqb
         bWO/OGBk/qCSY7XHmmZv+08LGJK9uGbNnyFYpIGsWctyHc3YXSQJDkKJ8PPECNXWNPao
         I6oP8WuwaqxF67wqTDWop2mhgvIUxiAgnLS4ifjRBOiroAQON93c9jzhrmdLBJa9UwOz
         1tWc+bzLyvnNIqwF5gbwZGPLyXz0odDEA6vFr10MZnZnpTnB3c4ah1fpNjpAazOzTwQi
         s/ag==
X-Forwarded-Encrypted: i=1; AL+hErFKGKMKmsCa+q+pOVt/sao0ahiM4/r5ZwYL07zD0iOzuuhVMFqSG41nhJjgQsihk/nLT2I0qXRTT1DbAw4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MzPNB1xQMQyzRXItpi+YCYB6ZL+jK7MEApafmoogyR5r2VFKy
	+FVCS0K0amuiisDvUf4N/9gq9Pq1fZeg26jEwj3TovWXfykQECJvZkxTQQQHGvjY9Fc=
X-Gm-Gg: AZFdTZc6LJ8PvY5B8Bn7jXtjcLJ12EgeXPPD6ZIHIeEfrlhNCMiIrxnss/MfW4Ripz4
	hMHikifWDP7MB1mgTcvWE9XFbW1gq42tyHJC6Sv7vnZEf4mQHjlohsrJeILFmqYEuRmvaF1YqV0
	DydB9rhRv1mCbia5eXNS3JK5EHX6Xak1ClcLDmWgy4jU8axa+TxiJL1IKkYU1ExU4QX7MzaDH/u
	QAtvn0gFrMcEBLIAAeVItNY4jM97Tq3ZV8df6myVoUoSn1K3ijuadOEqTFcYpQy+ET2XnP9Rr7H
	TzxNHJPVZeUzjeKmJiWJeFzo01pdn+ABi/0GaQwlOxZSS2SKFZrOh8E1Bn8C01DxRfGJRHt08mD
	BdICRG6McGHRLmVtUeqryiu6jjpTNssj5KxqWMLeRXD+UOf1SxMSu+SqqPtufuaN1UUOAiD2rtI
	m9A+modrRyCUvqZPF2vO/476AOZM3MSH0owv78giBUy5IcveXM7FgDm2CmgNyJB8z4kx14ellrK
	90QiCAILzTVBiHZL63KH/Ao7BxgpXg40LoWxDXpEmL6IrObS6kvlmexC3cvE6AWiwyXItU+iGkz
	rrM4pJrAmRluW/ZWrnAcHT7nPP3HMvgsV9jl2lIoi6GOQrPaWdmbLbIzlI3i6r3IQrfNXtuO9d1
	wtT1/MoMltoqdYJ2M/eR24tZSDnPMdWSSfYvzfPLVM1rx8r9N4Asif/qXm1d6XNM0A0P92RRNJ9
	dS2iaGNU+dBxOXmDKfJaYvMujg5ufyUA8G6yQXmxMObHGd1nqKXnvZmqWJvemb2FtiG/wukYHZ2
	YjBXLjL7RcyoJACEmY0nuQ=
X-Received: by 2002:a05:690e:419a:b0:67d:c1a6:1d25 with SMTP id 956f58d0204a3-67df44dad7amr7734979d50.116.1795928512995;
        Sat, 28 Nov 2026 21:01:52 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm113989937b3.37.2026.11.28.21.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:01:51 -0800 (PST)
Date: Sat, 28 Nov 2026 21:01:48 -0800
Message-ID: <435620830fafd0b7458b583485967cdbbb848d3f.1795928397.git.chris@chrisdown.name>
In-Reply-To: <cover.1795928397.git.chris@chrisdown.name>
References: <cover.1795928397.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] kho: count bootmem in zoneinfo's cma after a KHO kexec
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>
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
3. kho_init() returns before it gets to the bootmem loop.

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
KHO boot.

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
 kernel/liveupdate/kexec_handover.c | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 38e65d210cb9..7cc87338df24 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1860,12 +1860,45 @@ static int __init kho_kexec_metadata_init(const void *fdt)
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

