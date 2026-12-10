Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873078;
	b=WitjqOR8//mMZo46HD0RJeDIoCbJNF2mEn+PoMWL59QEdC90CpoFSqLcVZycjYnzoigd
	 X/HqtQs3vT63Kb0cnbu/tF3Z/nGeaSFspuDll07LbMEjGO3rNPcgwnJlHqCw6d9LO1Gma
	 BL3eDuo+S8665BEIOFdNVBYfw2t/Hp6MjUMQwUuZ86f7hHHrNg+MSMhoAEKl4EDCkgNUB
	 Xegn5SMvVV0LmCY3koLjyzLLZJk1tbPkU3TgtIrO1PCC/5Fck9A5+OteXwxDw1i3GVNIX
	 VU+gdwoLWmqMDMccb8QF6PcgQyWJ+lwE13UPzgPR7Nzfxwl0zhglFtVUpSL519FWZ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6v7ak8IyVruM1wV7qRiTXMr0eOffp0Zrw4lmLT+Ry8k=;
	b=pLCtqs7W/bRbe9q7p8Yb9wxP0r4zFL09O9/t+ZKqBpTpGPz/vM6koGww7+OyNBVy7cXF
	 RWHyep3TvpaE76LKoP30Kaxvo7iS6wcagDNyXFcdzgj9elq0Pcg7SDbOUWjLk52ipN16h
	 8E9W0THzKDxO/ZDq1XCQQKsLr7DrPPZmivFG+dkTM59vYs3yIOBEXtSLcRpEz8w61wFRZ
	 KcTiHC8wphXcv9g8z/wU/GH2zwsnR1TGICRuSjT1lB2GExO5XPy7I0DwQBxV0cxx7wc49
	 Q+N4aK0JGKKEmK4Q+M7tk0cSWVTiD1d7PCcsOHMwQN3aSzvooqBznMTAyG4xpuMyosA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ahXsZDjM;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32414606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32414606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ahXsZDjM
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so189401a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873078; x=1797477878; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6v7ak8IyVruM1wV7qRiTXMr0eOffp0Zrw4lmLT+Ry8k=;
        b=ahXsZDjMypl3+XmwwyclO10/Ftdq2EBZP/3OevX85XAWtMC+92nRVZOb8sOE4cniDT
         Y1WCzkU/OoXoQEaLiuzpOZj3WjNpTLzyUEdr2U5/PG00dJZhNUkRtzeE3V+dp8Ufld13
         v3LG0Z5EobEl4GDEjtEibZKqNFjdK4ALp/ShvC91QLUynSKVhsE10R/gezW3BPjEDnY5
         DiLTn51BT+JYSYtptEE7LdfB7NlJVoI9vmTsYTjDS8mwdIIduItBfMsGz9Husoks8tcm
         a+A02rayMdxPYQAs89OKnFCdXsm5ghRuNK17AIqR3D4KQnloa8EIdfcWaenY0h33IAiI
         yw+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873078; x=1797477878;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6v7ak8IyVruM1wV7qRiTXMr0eOffp0Zrw4lmLT+Ry8k=;
        b=xv4bmFD77YwpnzQs7tqsK/rbmGP4Xt+WL5Y2NeY6pL9P5a2PyCL0RLjslcXbGVBWLI
         pnhp5/ROx9TV0V/Vs1FAGMSGwDbFjYKMSAUovcY3QkjrbXDNUqHtFkxnH/TnMgbMPuCe
         HfhYhuNnQm2HQ/QRlZ8DHkEwfMyudrZwyJXL5vkRrdlGLcrTnKuN/VMcCwMnnf0OcWUy
         mKKApB+HRdqjzn0787dNt9ccBaz1vrF5VPc0xsUJNWVLnJR7jgNbBUYQTAN9PgjhGSZE
         wglq96FC5Q8Jcds40T5Xl/kok7TXMSsGSydoIK1VhxreI3Ewoc7oL/2nSywVjmZBLm6S
         v8lw==
X-Forwarded-Encrypted: i=1; AL+hErE8KdmCHyFbVPDJkCsrReOIwKO7dJ5s85QiuZnjs6o/yU0RZ+0MXgqxlMAtlQD/W4BAudgOvf2+z664IiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzhBUoAZOHLe2cAFKlMN9l24F/02HQHaKTvqADzTfVn70w1mx9
	FkiMJX4e7xvtzAz7GooxjzDqe0DoRAeJhU2xPmjQxXcY/SP/TULDxXQu9BneZH5yk9vKVB+rZ1s
	tde5T0RWgzUIu2nw3wAXMAA==
X-Received: from pjui1.prod.google.com ([2002:a17:90a:cf81:b0:3b7:d30f:9cb])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:c2c5:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b86f32e18emr4802854a91.35.1796873077483;
 Wed, 09 Dec 2026 19:24:37 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:10 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-3-jthoughton@google.com>
Subject: [PATCH v5 02/18] hugetlb_vmemmap: Always flush TLB if needed upon PTE remapping
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

vmemmap_remap_range() can potentially leave the vmemmap in a partially
remapped state. In this case, flush the TLB for the PTEs that were
actually remapped, even when VMEMMAP_DEFER_TLB_FLUSH is set, so callers
do not have to flush on error paths where nothing may have been remapped.

A follow-up patch will more completely deal with partially-optimized
folios.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/hugetlb_vmemmap.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 336b1405cd6a..15c87c001f40 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -163,13 +163,13 @@ static int vmemmap_remap_range(unsigned long start, unsigned long end,
 
 	ret = walk_kernel_page_table_range_lockless(start, end, &vmemmap_remap_ops,
 						    NULL, walk);
-	if (ret)
-		return ret;
 
-	if (walk->remap_pte && !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
-		flush_tlb_kernel_range(start, end);
+	if (walk->remap_pte && walk->nr_walked &&
+	    (ret || !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH)))
+		flush_tlb_kernel_range(start,
+				       start + walk->nr_walked * PAGE_SIZE);
 
-	return 0;
+	return ret;
 }
 
 static void free_vmemmap_page_list(struct list_head *list)
-- 
2.56.1.987.g2ec0ab4260-goog

