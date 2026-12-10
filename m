Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882066;
	b=dAEIiS5lxe4YG7a9oLgnmzW6m1HwMby/lDgS+G/YSQJtQ/fyuwO7+c8EqwqsRd+RxnvF
	 Cv5fu/5nJFBF68o1+XvOrsVJ7iiAR6DIsef+afW9G/A/a+3uQ0z26dxsQQLQ5xuJhAVg7
	 a/hvbchq1V/zwC+/lS3lMz1RbHAzuAFQ1W4FPSYRBkurSQtKWh6wpVQftLqyoxCs7ROFg
	 7JMThOML8h7BhJ0SwfV5PdlsS7Auud0r0FW/FpKLZTfgzH9qxFgVpl+kHdw3eiEW8sbm5
	 3f5vRK+fyiPor7VFEXzbHIYVxS7W7yRwEyb/ONk6W6usUFCdnNHMIhoEud+ph/Vthrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PTpWEkcF68c+x/kZjGTgsBU4Ye2sEXOog/EzT0r5WP8=;
	b=lo6/JcvQ3CMwsWOhjjYWFUOgYMMZa5zYSlaesXN+YAk9rndAH2TohtmZ80uCsxeWyayp
	 hje0y4RGgdfOEITWsVOuzik988jxPxlEZ5JqAltRTZoRtMS6hxLXV0uWXlVOMNyURlGMh
	 dDuzpmB0wbmP0NyEkFvOuRoOfQBIqgMzWC6oP1gS1tXzrEPrU5Dx4eQ7m+uTF/Ua6DMQO
	 4dVwd1CASwTAZc01JsPMX7w7Msm2bFwWX9kz8yJ3Kx28Dy8GCmmQyc7cs8SA+tvKaNJ16
	 H8jNaOOCd6ToDxjdkpM9yW8Wfxg0cIQPI+DmJ4EeJa6ljVmsciCqNv1QWFNpCuqZgyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PAwdp3zB;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1A2606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE1A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PAwdp3zB
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1496231c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796882065; x=1797486865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PTpWEkcF68c+x/kZjGTgsBU4Ye2sEXOog/EzT0r5WP8=;
        b=PAwdp3zBIlfPHMYicP98xsLLzrjxs4ozxujrQO5VRZGqFtcrVQ/auQEnyDBsuEw667
         v12R5u4Rd1kiVJOWhx/Niq1KOCG1cCY543CrH9YHvKTXhLhJsNgg1Ls+DZR6pBz8eGyr
         i0jzU+WN+xRTnTsbLFdSQLdT3m1a5WDKNugINi/WHNXoh4DPu19157+JmZN08AuLZaFq
         uzjK6fm3v3lHNBfeZNDQUktyekQeA/TsXP7BSRei7mihwXz7NDQoT0ON/h6sT61RXu/k
         dbKZhP1jKWVztI05PTpWCV7F67Z82PgOPDQ94nXU/HIwh+F0oErzSoT7IR0u5NS2PvOM
         n/6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882065; x=1797486865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PTpWEkcF68c+x/kZjGTgsBU4Ye2sEXOog/EzT0r5WP8=;
        b=cn+3zwE0z8dwsmqM6XVTc+3Au/9oSVHeGjH29qzGvdYMtgs2+R4g3Rc5MPQU2HbM61
         50pHyocQhAF9bdjIWZM5gxSKw2pjH5uGBbN8bSq4GAeDRmPhbzAc9l8hQz48ZnERGNUU
         g8KUQb68iR/9eruQwU0ynbS6RQCgdk8eIKnckWCA15QyXjaIDiEqGsuR07VwvhtR8aOr
         yJZrmUeoHqhGg2g1YxYHj1pirOGmafSzlcv9+joJ58iFi2pEwnKrYY1I+lvgOISVuZZT
         l8f06QUkCut9hOrvuHblqmeIQjyw65RO896yAVRuDjlNeUbtl8fwcAQ2d2tNnTpUwd8/
         BA3Q==
X-Forwarded-Encrypted: i=1; AL+hErFNuiJ0Duzg4yiagV5V03/pFW2Qxsb6rcRXQ6S8mqERQ0I/vlq0j58ft1if+6MNfYRtnDwfO4N5RjHqrcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXsS2pebu+q80SBnd111LaWYThCOycbHIvE219nV1SFC5WcSrO
	tZp4CsefbQM9kFMJybDIEKUGKh6l1ckShnl186d1Bn/m+SYCk9YB3CViCh9D/jOs2qQ=
X-Gm-Gg: AZFdTZdxu6rXK6V2NnqE05GJCGrJuElq425v93mATwsqmx9RQpuhHhth1pWJDyjfqmz
	kYz73OsVo5wEy6KWk1ODlR8fJBfjW2hYBWrzY/Vy4+O7SouAE9zWUFY/O8aKEJ4GHFNfs3D7oFX
	ycjciylbqECxhaFDzxDiEatwimX5McF2V3tl/o5VPCOEqdvCuJbGOgVeJnquZSyqNLeJYtMYWwD
	KUeQ2HNKovI40e7xeFNVWkm9lpHEfUjrqR3oj6eXgHRYY47HBPX1K7v14qSQoDPTXYF3krF8rUG
	rsVuKSjVPioD4DC3PQULbCY429z1ndbcUMh3i3tKcfsE5OUXGJ5DKKCaPLZ5oixEG6xU+58+DHp
	LGPFStdKPepcho4fURnRNEWgyjtw1v30ZJcLV+gF1vRWaRfnnV+J0o5ZvAdfe9ZKYjnRU/NxTVD
	WYimGynJB0QXIiMIByMlIEfx6j/emmPBg866Ql4iMx+VCsjEnjF8I1jNabxEqqf3vq2frigEr0u
	b6FyqKJCyW83xj5QDlz8MxVFYH2Gt41VlQQWlbLaViFsF5djvnGid2EankfszerP0IYSLxT1z2/
	X+cxNG7EIbdHGLAL5cz4XdjDm8D1HL3/qE+8wqEYbYlvLOsmMqxYxAYFrNt2n68N2enc2eLpHp0
	sKF4MK93ghsYofQ==
X-Received: by 2002:a05:7300:2a9a:b0:382:f0d4:1e77 with SMTP id 5a478bee46e88-389bc3a3717mr4421957eec.36.1796882064883;
        Wed, 09 Dec 2026 21:54:24 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm13965136eec.23.2026.12.09.21.54.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:54:24 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] mm/sparse-vmemmap: honor page-table allocation orders
Date: Thu, 10 Dec 2026 13:54:07 +0800
Message-ID: <20261210055409.21985-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210055409.21985-1-songmuchun@bytedance.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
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

The early sparse-vmemmap page-table path allocates one base page at
every level. Architectures whose intermediate tables occupy a
higher-order allocation cannot use this path even when they provide
initialization hooks.

Pass the required order to vmemmap_pgtable_alloc(), use it for the
allocation size and alignment, and initialize P4D tables like the lower
levels. Runtime allocation continues to use the standard page-table
allocators once slab is available.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/sparse-vmemmap.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 7c41b751cc03..310951f4ff3e 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -317,12 +317,11 @@ static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
 	return 0;
 }
 
-static __ref void *vmemmap_pgtable_alloc(int node)
+static __ref void *vmemmap_pgtable_alloc(unsigned int order, int node)
 {
-	void *pgtable = memblock_alloc_try_nid(PAGE_SIZE, PAGE_SIZE,
-					       __pa(MAX_DMA_ADDRESS),
-					       MEMBLOCK_ALLOC_NOLEAKTRACE,
-					       node);
+	phys_addr_t size = PAGE_SIZE << order;
+	void *pgtable = memblock_alloc_try_nid(size, size, __pa(MAX_DMA_ADDRESS),
+					       MEMBLOCK_ALLOC_NOLEAKTRACE, node);
 	if (!pgtable)
 		panic("Failed to allocate page table for vmemmap\n");
 
@@ -335,7 +334,7 @@ static __meminit pte_t *vmemmap_pmd_populate(pmd_t *pmd, unsigned long addr, int
 		return pte_alloc_kernel(pmd, addr);
 
 	if (pmd_none(*pmd)) {
-		pte_t *pte = vmemmap_pgtable_alloc(node);
+		pte_t *pte = vmemmap_pgtable_alloc(0, node);
 
 		kernel_pte_init(pte);
 		pmd_populate_kernel(&init_mm, pmd, pte);
@@ -354,7 +353,7 @@ static __meminit pmd_t *vmemmap_pud_populate(pud_t *pud, unsigned long addr, int
 			if (!pmd)
 				return NULL;
 		} else {
-			pmd = vmemmap_pgtable_alloc(node);
+			pmd = vmemmap_pgtable_alloc(PMD_TABLE_ORDER, node);
 			pmd_init(pmd);
 		}
 
@@ -375,7 +374,7 @@ static __meminit pud_t *vmemmap_p4d_populate(p4d_t *p4d, unsigned long addr, int
 			if (!pud)
 				return NULL;
 		} else {
-			pud = vmemmap_pgtable_alloc(node);
+			pud = vmemmap_pgtable_alloc(PUD_TABLE_ORDER, node);
 			pud_init(pud);
 		}
 
@@ -396,7 +395,8 @@ static __meminit p4d_t *vmemmap_pgd_populate(pgd_t *pgd, unsigned long addr, int
 			if (!p4d)
 				return NULL;
 		} else {
-			p4d = vmemmap_pgtable_alloc(node);
+			p4d = vmemmap_pgtable_alloc(P4D_TABLE_ORDER, node);
+			p4d_init(p4d);
 		}
 
 		smp_wmb(); /* See comment in pmd_install(). */
-- 
2.54.0

