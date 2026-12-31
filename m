Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683808;
	b=v7HJ8yl1+WhOjn2UmLMFkh/eatL6/GpSeVxv2B6NYdn2D89aCa7mAlt0SgF7VjdJ1SLu
	 k6FprN0P6P3Bk1yoFWa5Uzl5X4Utuv7jIrv9fQUcpnF7fUhrf6KQg6mvWPbqes5bz9kif
	 JfFKPwg4X3f5TV7lM4oJsLfPYTLSghocTA2nIEcmNd4zk6T8gCMzAF1wmQplpPQuL/xay
	 YIHVRlqpChkNQoKAd44+SyvvRckOqHvFFGEptGwoBg4b4sNzWzh348Mk7nTRugygcHg9B
	 nh3vwGc886dc91Z6QIaKgDMkIpfvoyALcXhbjgLMXnicEA4kTAHtPq5Mdd6NS0UJkIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tc/UA3C5t0q0mxCHKZamCQdutpsnT6/HNEi07XgkhM8=;
	b=Xa0Q7gC8rKLIUO3JLoeFCtqrZPIMa1P2FPo32DKpCCq/9Mz5spf/aY4qj52Gy+KuFVin
	 bwtDHU6f2KA1oWp780Vg0UmG/9UHRieqAzIXpOVMwi+jfBzFIqE5bWUVviex5pFgcwh88
	 H2uOQ6bvCBo1u2sVf9YQ5izX0zH+DA7DH1zS4+YZIsfWw51uCaDIXY+1u+fVy5hEeny9N
	 JTdldOUyMNZJwOH+ru5OfkXcEM3FPU2HJogipq0Ut7PiKnujHZxFZpw6smxHOqeRzr/pg
	 hD3vRupUR8Om4kHaPLo7Fo4aFN/Cw2YLFTCH/2IOTmMmToBREubX8jKd5MSGAxhIwkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KB372qk2;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C50D606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C50D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KB372qk2
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso4943100a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798683807; x=1799288607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tc/UA3C5t0q0mxCHKZamCQdutpsnT6/HNEi07XgkhM8=;
        b=KB372qk2Sv3lBWDs4WISUp5xwEOrDK0b8yqA+UK18x2OeIKXH2szyxsHGhCsbT7INX
         +Dr8HZblpuribg21PCekVMEA6TaPVRO3uwkzQNkU3Gva534en7ZaX6RnYxSGneUWIljA
         VLf8EKELTKV917OICI8JdQngNFi+c4t5ZfVKHKqb56BYxncfesZN/xI+aJOEBvx827kR
         4nl+/CJwBpDZXAm31yGY/WWbWF3LV2oPYQpIE+JkphhwytBvcgK35zA8rEGOooaFWlXY
         4YL+N9H7WAsjL/ZmNWXKTSGWPCS2nCJYPL+W6kGO0yZEPiY6n9bZrLZXqguUBudpZoEy
         HjLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683807; x=1799288607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tc/UA3C5t0q0mxCHKZamCQdutpsnT6/HNEi07XgkhM8=;
        b=jjkIuNPMvyrw/VmT1oib/b/cKzitLabj9r09gjdXpGQD5esKfPG8Vi6U+nWqOFOPda
         +BkKmOd4ZJrpGgkm6+FgEaRPL6EvlvYSbZ8i2T+QvdZ/gBsvAXlOhDKFIomWVQo/6ik/
         O+zMp0JBWXddpuUQoty+lgcmt11RPdqXwohFXqVDu+g6J6TI8z3aX78poCpNjtYz3nC3
         28+APjy4SolzGPCt4ErJ6lBuhObgWP2Lw5XRMGSrGRftjFk3WMD2jfPctzL9EOaFqp7c
         pm8rjHuwZ/Se2CxfOouNICAA+umK44bV69tR9AzsNXvpBRYM+4pwK2JHyhu4Uuu8yV1F
         xiUA==
X-Forwarded-Encrypted: i=1; AL+hErEYr09BCw0WNphoyh43MDgcZVQ0nxbHTM52qrqkHZ7AJLzTMoCgQpkB0u5ELhuHBI3+6QDBE7UsMP7IRx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uERavEjTcXBJzIW6zjp088j8hTl9V3lZvXN+/y4u8h5YmdaCtPn
	BCkALgi9AekhNEf/pNJzt+fHCiIZss5SIcb6T2MP9e2kQAcevu8rI5OClBdEJ11ZdHM=
X-Gm-Gg: AZFdTZejop/FgI/wrFgDv+YnanME5tvax55HLirRMVTxOUqlFroh4EJRpXUHlI0QavA
	kH9wyuTlT4GQqjHxEetmEfBBBs/UX9sSBwphVSbh7H5LcrRYPRbm+PT2EOk6a1P4aHEXqNaGke1
	0j1Ylx8yJ3Nv3IZQ6cTzgAKCm2I7zQey38IR15Lyc+/iSjooriUUdTkcd6RbCTx+DdwPV+vu7Iw
	oCkU5qE9kSsfcv/k7qY+8AgjuclcppZ1QXwia3eE4Gc2tPDUXTzTRcL+YPTatRPlxIWOaeyNnXb
	a56E8pavjbkUP8JcP/aV+sH4FXdy/qmg0812rp7ZXsBlg0E+4LwiQSf7IQQwJmdyyfLXTsVCgaf
	4delmkXhLM6mZZSvZ502K7HUzgPND/SMm17pyv2sZzanCVZd0Q2ORUdhPrByRWDjZD6U27XmGDi
	d5UKLPGjsyPfBt4sMzSl6EivtutNqOwgZ6zMujtu629aFaXobXb6PjZzzvWH/rx7o5HIg6LbcKf
	Zsztl48vnnd8N0w0EUfQb2p3n7dkSfdCym6jNp2wjREUv7r8W2boVLFNA/aWs6vpAA7X1C3ba7E
	WWPg809h2BOpyIO2H+S6KqpC/qYMPVd/TT5d8Z2uCeeDLEZfIatbHDpsrI2P52+ijcoUtkbPkv6
	PKqXPIepZkNrLXnzhEw==
X-Received: by 2002:a17:90b:39af:b0:3b8:d7ee:8fbf with SMTP id 98e67ed59e1d1-3bbbb6b5b45mr23656640a91.32.1798683807132;
        Wed, 30 Dec 2026 18:23:27 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm44409143a91.11.2026.12.30.18.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:23:26 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Heiko Carstens <hca@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm/sparse-vmemmap: reject unexpected PMD mappings for HVO sections
Date: Thu, 31 Dec 2026 10:23:20 +0800
Message-ID: <20261231022320.2555944-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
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

An optimizable section can span more than one PMD even when each of
its compound pages occupies less than a PMD of vmemmap. Finding an
existing PMD after installing shared PTEs can clear the section's
optimization state with read-only mappings still in place. Later
struct page initialization may then write through those mappings.

Reject an existing PMD when the section or compound-page vmemmap
covers a full PMD. A neighboring section cannot account for that
mapping.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
On s390, the vmemmap for one sparsemem section spans two 1 MiB PMDs
with 64-byte struct pages. This patch will be needed when s390 gains
HVO support.

 mm/sparse-vmemmap.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index d67272e20b3b..80ce48404287 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -357,18 +357,25 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
 			unsigned long nr_pages = 1UL << section_compound_order(ms);
 
 			/*
-			 * A naturally aligned HVO compound page covering a full
-			 * PMD-sized vmemmap range cannot share that range with
-			 * a neighboring section. An existing PMD mapping is
-			 * therefore unexpected.
+			 * An optimizable section is populated as a whole
+			 * section, and an HVO compound page is naturally
+			 * aligned. If the section's vmemmap or the compound
+			 * page's vmemmap spans one or more complete PMD
+			 * entries, those PMD entries cannot be shared with a
+			 * neighboring section, so an existing PMD mapping is
+			 * unexpected.
 			 */
-			if (WARN_ON_ONCE(nr_pages >= PMD_SIZE / sizeof(struct page)))
+			if (WARN_ON_ONCE(section_vmemmap_optimizable(ms) &&
+					 max(nr_pages, PAGES_PER_SECTION) >=
+					 PMD_SIZE / sizeof(struct page)))
 				return -EOPNOTSUPP;
 
 			/*
-			 * A PMD mapping from a neighboring section may also cover
-			 * this section. Reuse its ordinary vmemmap backing and
-			 * disable HVO.
+			 * Otherwise, the section is not optimizable or a PMD
+			 * can span multiple sections, so an existing PMD
+			 * mapping may be ordinary vmemmap backing from an
+			 * earlier population or a neighboring section. Reuse
+			 * it.
 			 */
 			section_set_compound_order(ms, 0);
 			continue;

base-commit: 1d13ac1521613f14596217d28de93389b3cd2924
-- 
2.54.0

