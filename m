Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872455;
	b=AW62mskvd6MBJPgipOtcTcUrAYYqVBEdARqixjlSJIL+rfsBFcfb4vKPJzgH+RnBpxAR
	 w/DBDAnlnuepIEINtu1lYP76Irx+KvnIQ1yxIta8QBj4YiWRrnuIj/wOhxZGENFE+PILR
	 0j3VrH7tFAuLFyKqJ97aGR/d6GIvhlJOXg2B/86KPNujf7A5BJjnOtD6FisbA1M4gBRbD
	 TYzHmrjhW9mEpMKSRs88wdLNO44sSuQNBZfkSMSXTRlhIXVdAoxvTS5Nz8rzBzyYy8uKj
	 XZSGHEqWiA498TdfdGn+vxfDSuhZpK3IZ7QvAUyD045CsXt9SJhwTwt8NDSWDe3LZ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XYXg6z0hTZ+n3tS0Oi/AZnfHsP2qps37qtY3D2F4jxY=;
	b=SWZsuynnwpil+UHDqBLdmiIi2rngmDzTJ4+yMV7zIP7wlF77r1ANZNFiWyER6yeBzEUc
	 GJqY/QkYQ3UhA5vMFhGIQUpVAFnjY+J5f3ni4a+pSB5/XvxhSdl/eWNdfXgG7tCtpkiZB
	 2mEGuNUpHL9H76LnPmR/LR+RYgjvc/ZSjo65qKxBxfTDzka8PHpfI2mQHvjkAN2Vfr0z+
	 6JAVyAUngPF+0RElvwJwjLTa57mBUb05w2whHvqHAvwuEqiMbEm1oDGOXMOuW9SllSuTH
	 z8tcM6d5tieAkPBNtyBmh+TrZdxwSzRmega19SQi0UgD5BNajUxIF7pBCm7wOcwpMsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CyID7DMe;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C5E606A68B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C5E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CyID7DMe
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53644b28706so19606071cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872454; x=1797477254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYXg6z0hTZ+n3tS0Oi/AZnfHsP2qps37qtY3D2F4jxY=;
        b=CyID7DMewORHFwnP774v0QRVPNRYw/njgfAwzC4HiTaPWc/aIvHaDW8KZ7Tu3Ja361
         fsgm9ajoR58i+AbrEj0Ed0xfQ3hT634M6kpQFL/cUoeg1+M7a4JJUBsdj/JqZ/Q4q+Kh
         l5dN02jBEMEMmIA+SctLTRIlnJfq7/ezQedTH1Wc1t7utLaDQqq3kyk5ktcPsmkmliNb
         5nBWIfD+7lRj8wCQ6wsFLhDOJv1BtH66/dIgSN0rv095lR3pcxR5icjSuv2ZbMas5DSC
         BiFE0oKxohtFvO0T1PoPq/U0ADhTZQXso2if2BMBE9zp7WXbmHRio5XgoRZqX5rXDKxo
         Erkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872454; x=1797477254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XYXg6z0hTZ+n3tS0Oi/AZnfHsP2qps37qtY3D2F4jxY=;
        b=KYquc+vo54AFiAitRwREg5kVVjfHOjePtXt4AgUaGsQtwv9rlqZ3SfivjfNgvFNybl
         VYTVaPUZ9WZCyqz0UeXSA5C3KQcviyiOQUn4tovfY08vGZw429i+k1gh2DlToT5KkvnR
         GEqAXbcYylBPjcsIKyJark/kKKUA2MHmrrdJ/KvrxWkEpO8koDYVejZCnrVlyX2HELB6
         /coxzhhAkGFkvV7o6mJQRNhaW1K9on4HzaKDLYY0RV7ukljXCcs8RLLqZJIwN/+tR+TF
         L+PME9HKu2QXTkIkqy9eBZKyvjtTMaIYsrypwVfNFByA1rvkxwzmE/aKvvvp+m45c5lG
         8zbg==
X-Gm-Message-State: APuU4Z+9RuGFECRJcMjqcGbU98z+eYYClYyIjZQNK95OY9N+PFVHumHl
	UMuDtiV+wvR/NVKcoFkdUwx3TXwYjs3eOFzljT7PWRz7Rv+GKjKnnuX7KRylnkym7kU=
X-Gm-Gg: AZFdTZcepq9zG4MGCczi+ALggVx+lmxB0CS3uGGzcCV4bRap6xzcvx0EvUL5VmmMjjK
	x5qAvNanU6l6DsMvucGZZd0AJgDqi4GXGh5cNF36Zp47hqUn2K54eyzymtYmYZSOTJfYFvp4deo
	iCk3UUueoWcdydNCmLZSpdp9Sn5jnN1tIoMeK/9S5dWRNRcNC1hOu9n6dmeKhVZ5WCboFL/kfwM
	CyxqQ8+fqd4ze/AdNoxVAQEblLNHdsbds7B6FvQ+871XB0ZA6qtvuCCQpxZAo7CD+6RSlFnkYS2
	r150rbUP8i3EoejMJxBDE+YJF7wAdaH5XxCQ8t5fLqUt4Q9aoY1dpOroStfAv2kfQTyRyzX0P5s
	KZldUtLrgF+i1n6LdafME5nSwbwMOIPceyeUZlRCmMFmx/J7I0Kv6UmU+FIfdvwnnj0h5jbziA1
	Fb+jb/9pLQ6eMG4MrKHA4Q+P70H22kjN1yKruskQDa04qaApuZ+bUah+AalK+WCV4bjkS8cYqlM
	k4YPDfQxy4ORqPaksyuWDPBTnB0m/HVDWLZUIxI49q+MxtlpHoH+oksnFaBJ19zQ+5IxRP7bSb+
	7QKZ9vsFbVqjfwYoNxrq8JN8ecaj9kZGONXQi8w3VY843g0YNT0jaw6ZGVYFob9NRAo3uB8DzFB
	v2j/F+PSBhEdYJn3ODiVdZGDBpUq4
X-Received: by 2002:a05:622a:992:b0:537:cc9a:a8fb with SMTP id d75a77b69052e-55e7da50fbfmr64931081cf.33.1796872454501;
        Wed, 09 Dec 2026 19:14:14 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:14 -0800 (PST)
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
Subject: [PATCH v3 04/10] mm/madvise: factor the cold and pageout folio split
Date: Wed,  9 Dec 2026 22:13:57 -0500
Message-ID: <20261210031403.3567263-5-gourry@gourry.net>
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

Both the huge-PMD and PTE paths of madvise_lru_pmd_entry() split a folio
they hold locked and referenced, then drop the lock and the reference,
with the same three calls open-coded at each site.

Move that sequence into madvise_lru_split_folio(), which returns the
result of split_folio().

No functional change intended.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index e15d241f646f..bc3ff71c9f5e 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -430,6 +430,16 @@ static bool madvise_lru_folio_is_filtered(struct folio *folio,
 	       (pageout_anon_only && !folio_test_anon(folio));
 }
 
+/* Split a locked and referenced folio, then drop the lock and reference. */
+static int madvise_lru_split_folio(struct folio *folio)
+{
+	int err = split_folio(folio);
+
+	folio_unlock(folio);
+	folio_put(folio);
+	return err;
+}
+
 static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 		unsigned long end, struct mm_walk *walk)
 {
@@ -478,16 +488,11 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 			goto huge_unlock;
 
 		if (next - addr != HPAGE_PMD_SIZE) {
-			int err;
-
 			if (!folio_trylock(folio))
 				goto huge_unlock;
 			folio_get(folio);
 			spin_unlock(ptl);
-			err = split_folio(folio);
-			folio_unlock(folio);
-			folio_put(folio);
-			if (!err)
+			if (!madvise_lru_split_folio(folio))
 				goto regular_folio;
 			return 0;
 		}
@@ -559,9 +564,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 				lazy_mmu_mode_disable();
 				pte_unmap_unlock(start_pte, ptl);
 				start_pte = NULL;
-				err = split_folio(folio);
-				folio_unlock(folio);
-				folio_put(folio);
+				err = madvise_lru_split_folio(folio);
 				start_pte = pte =
 					pte_offset_map_lock(mm, pmd, addr, &ptl);
 				if (!start_pte)
-- 
2.56.1

