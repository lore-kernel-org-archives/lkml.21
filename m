Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872463;
	b=tWf5VNVI6XSpybU06u0pNMLBMx3oL+FSiw1qjoS1xpe8Ebt6Bxlb+xw2zHKo6PB7e5vu
	 fQl5ZHcC+kzRs27Lx6BqDzHT7SJfA8trOK1sDb/V+NTtcaYn56i+UW0Hb1ju2ciihPQ55
	 2SK5/aVk8iiBXK2csvTKXV6kAO7OinxbWd8RnhoZlv15L03S29aaUS/Wx4S97pR8KUoXo
	 5ArinKxBuMfXuqsbap9PcVRE9WjCpQtbjVZMrg1U1tk8q7nhUsDRhiJnnqaDMMTRdOoVk
	 zgXQlsHnJwM/e0N2ABjyyzuRj81nrVCG+lhrdyE3rV94YutOBLPGgZDerAUzf6tvXVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EdJb19rj9AU7Y5AJC0JHtHYBuu+ujETPSo/+Np++qaI=;
	b=aXdj32xma8s/6W/FbRtGmP6yW6FBlTbBWVVifl155UshObsL5VYHE22lWRVpdAqysXAa
	 9+uJy6rzd7R37APHrYcd2BH0ovor2OXqyKobY6+oSpsO49kPFBqlBstSJUXOM/t3FSXBI
	 Cxe6Lz7hd8Fbk8RUcdrDftx8TsUeIxa4ziktof6cCQGpfRIe8xx5+dr0nV2eNbGXBpqCP
	 4mFqS+emoJ7jKHPJ5TfKELlbSyfsBLSyrlKMczLjXm+M97R5eTc581IFpp4G/6Bi+/nE7
	 Lfm61WKNzRWmqI4+05fd4JU+g+mSBtxH6pTFcv+TJxSEADdTCHVZ3iwhm5YAc26Iyyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=outJgVtj;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6B1606A697
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F6B1606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=outJgVtj
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55d2f5f1e26so1916121cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872461; x=1797477261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EdJb19rj9AU7Y5AJC0JHtHYBuu+ujETPSo/+Np++qaI=;
        b=outJgVtjkKBiN4PudDRsbmA9LBHxQA1Vuvhgl2ruiajAwTRD96rBsA2WtZNVFwoo1G
         WLI14vVXa9FoYFtalX8QmsjPUSw6d9o8ZSWg7UQccXT6mI/6qQyRCOmgaBmkc4k2rpuH
         /jYt498h4+Wm2REu7xDkZCRYCJHAvoPxP60Ga4V31chnik+ZN6f26w/NQ8b6WUHXXRgE
         zn0mMc8IC0nd6s00q84c9MQwK1sHesNr2kDwrrvGaFMhJNFJlfOWZfyE8RHpOvqnVVcS
         jEAkBZccTXl2t+aqiWngzs4VWXz+GnVyjq8jc0swaxRlCGiO/KKnegK9kW0D91CYZy9Z
         Md9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872461; x=1797477261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EdJb19rj9AU7Y5AJC0JHtHYBuu+ujETPSo/+Np++qaI=;
        b=cpkLSRp6Y+IOtRotUw9vvyedUQOYACsu2Ez0HYNrt6O2NRPrmLKzUxBq0m2CQODl80
         0GUIPI0CWX13DSuSFizfoBFCg8DGRMEVsPzy5+QdvuPGxZtpYh2M15sQxRKxjz9Cd7n1
         AWJWHP8SLHPtuxabefup72Fq8BeeG9Q0w+Y512vgCNFNUBEw5LOfBxGJ7IbCh/fchNvY
         eZbPEa+iTu4J7fC99vcrdeR8t8IrMECe1wGevgUSRfnbzsfsxEMPVagTfvFpOHeVKJtJ
         KQJMUyG6xmKbcvt8YB5o/AgClMNlhPU91NmYaZMhmwYENC2UGwMJz8rnN1PwYwSIfDrR
         rxzQ==
X-Gm-Message-State: APuU4Z/Jvsm9PkIAZ2QT46q8EdnefMrAWOVbGtuNwJ6wzaYiapjhLw0k
	ipkCD9Cx1RJtFpzVGFml19km0DisaKQiaRw0jGbgvkBYQOuJu16Lyy+txOqp1KCCYZE=
X-Gm-Gg: AZFdTZcwPhsYDe6vUY2I6+VDFqqc7ZY4egF36Yw2wnsCpeJrEa6mADfdU6ZQcE3svgQ
	Ji9gHz4HSCk+KMjvx/hzLM4q/l0dnPgBaLe0FiLouLeD5zR+0Erf8TFAJxUOsdAkbspbk4Vu74Y
	QoOPkmqaej3R5tYp/j99J2asGp04Ss1sJrEVmkfvQKEPTojY6N1CF4Ty6cwgxfyJVBzyo/mgN4k
	PQKoakaa9zeGT90A8d3HIc5Fp+ZGgbv+E3mvI6nKqwU/zX128bGVMJcD21OCse2xklvjP62azRm
	9vnu7U1OFW6rq+q3I/ur0xNzIBJgZ0kh4KldN64dAJF7sbb3WIaNT/d6Tl/PKgE4kb27kkeBApA
	pLlG0QSHF8cNvSmSBdTpG0ky3R/M1JkJ1n7/4gTsSOPa1doiwW8TT9jKxaxUuuvktjKu8VTxv/g
	My1/HuEsnCt5ByKO2Zuk/4N+TZTMlOSTRATsQ9bA2DkirOgnUSvaKTZ73BtLt2n3NhRKt1yqw5S
	Z+RRIgngLOChkaR0LGTPlYvmZfPsAS3QA6aNH/MJvb1sP9/YvRxruMhNoyJID02L6kJZZgip9R5
	8IE+UbY/Rt9Xs/UkfxKl/VsopLuZ6OA6xZKsBqBwiH0Kv7Fx/mlT+5KOgf5eXJtCBVwFSA/Jhyz
	PK4Q77BaSX82fb5QstmQfTwgGh830
X-Received: by 2002:a05:622a:6114:b0:536:64fd:7b5c with SMTP id d75a77b69052e-55e7da75151mr75572921cf.58.1796872461529;
        Wed, 09 Dec 2026 19:14:21 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:21 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	ljs@kernel.org,
	liam@infradead.org,
	surenb@google.com,
	vbabka@kernel.org,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	david@kernel.org,
	jannh@google.com,
	akpm@linux-foundation.org
Subject: [PATCH v3 10/10] mm/madvise: share cold and pageout walk setup
Date: Wed,  9 Dec 2026 22:14:03 -0500
Message-ID: <20261210031403.3567263-11-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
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

madvise_cold() and madvise_pageout() each open-code the same mmu_gather
and page-walk sequence, differing only in the pageout flag they pass to
the walk.

Move that sequence into madvise_lru_vma_range(), which takes the flag.

The walk now gathers into madv_behavior->tlb instead of an mmu_gather
on each caller's stack.

madvise_init_tlb() and madvise_finish_tlb() leave that mmu_gather
untouched for both behaviors, since neither batches TLB flushes
across VMAs.

No functional change intended.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 37 +++++++++----------------------------
 1 file changed, 9 insertions(+), 28 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index 27e2ab72b312..96c3397cab3b 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -689,21 +689,23 @@ static const struct mm_walk_ops cold_walk_ops = {
 	.walk_lock = PGWALK_RDLOCK,
 };
 
-static void madvise_cold_page_range(struct mmu_gather *tlb,
-		struct madvise_behavior *madv_behavior)
-
+static void madvise_lru_vma_range(struct madvise_behavior *madv_behavior,
+		bool pageout)
 {
 	struct vm_area_struct *vma = madv_behavior->vma;
 	struct madvise_behavior_range *range = &madv_behavior->range;
+	struct mmu_gather *tlb = madv_behavior->tlb;
 	struct madvise_walk_private walk_private = {
-		.pageout = false,
+		.pageout = pageout,
 		.tlb = tlb,
 	};
 
+	tlb_gather_mmu(tlb, madv_behavior->mm);
 	tlb_start_vma(tlb, vma);
 	walk_page_range_vma(vma, range->start, range->end, &cold_walk_ops,
-			&walk_private);
+			    &walk_private);
 	tlb_end_vma(tlb, vma);
+	tlb_finish_mmu(tlb);
 }
 
 static inline bool can_madv_lru_vma(struct vm_area_struct *vma)
@@ -715,37 +717,18 @@ static inline bool can_madv_lru_vma(struct vm_area_struct *vma)
 static long madvise_cold(struct madvise_behavior *madv_behavior)
 {
 	struct vm_area_struct *vma = madv_behavior->vma;
-	struct mmu_gather tlb;
 
 	if (!can_madv_lru_vma(vma))
 		return -EINVAL;
 
 	lru_add_drain();
-	tlb_gather_mmu(&tlb, madv_behavior->mm);
-	madvise_cold_page_range(&tlb, madv_behavior);
-	tlb_finish_mmu(&tlb);
+	madvise_lru_vma_range(madv_behavior, false);
 
 	return 0;
 }
 
-static void madvise_pageout_page_range(struct mmu_gather *tlb,
-		struct vm_area_struct *vma,
-		struct madvise_behavior_range *range)
-{
-	struct madvise_walk_private walk_private = {
-		.pageout = true,
-		.tlb = tlb,
-	};
-
-	tlb_start_vma(tlb, vma);
-	walk_page_range_vma(vma, range->start, range->end, &cold_walk_ops,
-			    &walk_private);
-	tlb_end_vma(tlb, vma);
-}
-
 static long madvise_pageout(struct madvise_behavior *madv_behavior)
 {
-	struct mmu_gather tlb;
 	struct vm_area_struct *vma = madv_behavior->vma;
 
 	if (!can_madv_lru_vma(vma))
@@ -762,9 +745,7 @@ static long madvise_pageout(struct madvise_behavior *madv_behavior)
 		return 0;
 
 	lru_add_drain();
-	tlb_gather_mmu(&tlb, madv_behavior->mm);
-	madvise_pageout_page_range(&tlb, vma, &madv_behavior->range);
-	tlb_finish_mmu(&tlb);
+	madvise_lru_vma_range(madv_behavior, true);
 
 	return 0;
 }
-- 
2.56.1

