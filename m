Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091499;
	b=Ue6jmozzAY3dQVOceIwujr2ajGwx3YIbacwEKRvlQRUQh1GgkduunO1bFYEIc3FPn08H
	 7mM+TZ8s1qAEvnD8Idzal1vupbLrMLMJceBZoCKd3GmBj+28Q/xfKS2le9Sm/AQMfgpMg
	 d/TkeJBzdl/SglJZWBFLEac5zck93jlDaxiKo0b40462D8/nxx2J4+ndQvppF7tjK097o
	 8BJ2zOAmCJ3Q+0j0beocG+2UY+gGRuaN8Pl6t76hYDa8Upye1HRqqwwlC6K8HfWG7Z4eX
	 sHvQJQ4U6W2dfiI/KFhni1xrQ+MmKLFN2agrWQq7f3i0eDAVzb111G9oMhy+SOJiz4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tWe+fl1ZUhddzsc0stcTOHL3WYB1rxnRWypgrKz/Jc8=;
	b=f0MEGBZVKvixONRif+22bsjk5JOwGoKogTB4S23KIKgxjLEgOcNnYdtiZJCUcyyqDBZx
	 yNPjDcbKkEY2QOUs8Bwln7VO6up+Eq+l4WMsOE1NerP2FRw6BmOXTjY3b8QoRxNGdcUFw
	 7N4irswitKByZ50HZAKyPQI29ElOOHXN6Or+ftb/Y+XUwhGztin2MJCPSEMyXuSg1CqEh
	 iFU8+1zHvVeMaHtVrmKaC0KaM8Qi5t8iN2vW7BHy7L7VyK31voF5hil5kMG+0NWd/0b/p
	 fN6dVZxD8yGahQ9Mu3ygAHcsxj4BgneygXBom0CSZ949lIHdZSkjyrPo+UU0bcOFiPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEC26KQ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E28606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEC26KQ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C21F1F0156C;
	Sat, 12 Dec 2026 16:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797091498;
	bh=tWe+fl1ZUhddzsc0stcTOHL3WYB1rxnRWypgrKz/Jc8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LEC26KQ7WN+KJVPNC3W1qIbenss7ZUVIKwDTbdRkaUdQtGAOiWKu1M4jLTVsmLxj9
	 oB94UYSKPwJW4kMrSpAt+lbuq/7+feSuLdVSWtmSEwEIALDclFJQOobJw0fVuYHl1/
	 9bZt4EnhmdUrr6A2Dy3S2BgoBYN9e1/pfpW5AbsCB4Oh2ioe9kKolja7dMUc6dRml3
	 /qbi1+O0MGnJ2CRR7ngZT1mHyNEQ+93o7VD5I7+gZ/yTcT+QfysL/5j9hlCQFY8tYz
	 qnsxmX1O6KyoHMPvD728myVyU11iC6c3W24yV8pAdT2k+6jKkQm6o9q+V9tCr5MMgd
	 IPBUvIZ3wWpaQ==
From: SJ Park <sj@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: SJ Park <sj@kernel.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 6.18.y] mm/internal: implement mmdrop_async() for !CONFIG_MMU
Date: Sat, 12 Dec 2026 08:04:47 -0800
Message-ID: <20261212160448.159894-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026121213-treadmill-veto-9357@gregkh>
References: <2026121213-treadmill-veto-9357@gregkh>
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

Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
vma_start_read()") fails build for !CONFIG_MMU, like below:

    kernel/fork.o: In function `__put_task_struct':
    fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'

Fix by adding a definition of mmdrop_async() for !CONFIG_MMU.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/internal.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/internal.h b/mm/internal.h
index bd513f35b139a..db022055cb64d 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1719,7 +1719,13 @@ static inline bool reclaim_pt_is_enabled(unsigned long start, unsigned long end,
 void dup_mm_exe_file(struct mm_struct *mm, struct mm_struct *oldmm);
 int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm);
 
+#ifdef CONFIG_MMU
 /* mmap_lock.c */
 void mmdrop_async(struct mm_struct *mm);
+#else	/* CONFIG_MMU */
+static inline void mmdrop_async(struct mm_struct *mm)
+{
+}
+#endif	/* CONFIG_MMU */
 
 #endif	/* __MM_INTERNAL_H */

base-commit: 05ba2b7861c24e9cf14789cc51a4b3f885f0a94e
-- 
2.47.3
