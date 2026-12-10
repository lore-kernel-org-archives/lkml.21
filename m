Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906876;
	b=eZSGspbHD5SGyZu7jv5bKVY62kvYtnZLbRe4s1QVb/K5Z9bt/7+W3oeWvgktxfNPD/gO
	 o0DDiE4AVs6Imia8ZDVyMOY/b+GZWixVcUSSv2y39H7EUc/ej0KjiWf1cux5xoZXuDCDK
	 Oei7TMdZ3Tghat5XgZDOvFQcGuDu2Y1prR6Nu8u9a6NaJM/h4tTyeHDdQJMM5pp6JTr4z
	 gy8HRQDsU/EAki5KgDszW1tO3h365h5uVVyH3IWoSblUd7EjSodVBJZSXpF7MQ+URexUE
	 FTrAhLoX9K39RXunnPOlOMUm1sq/mN+auqD+hzwVeaHJy+4mwrKEw+lbPnPdlZyRFtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906876;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=srl/ZONVt785NBfFPhG/3+nouhmdNJsTjpB8m/2Ct9k=;
	b=U4dDSuNi8iLiqis8jhzSoxybWxygr/RLHWqiyzZirdgxIisQ/h5mcnp4lUbjG1Q14oun
	 I7Q16/0d/Q0u/HQofUrb6nPkT2d/LLpRSk3h2qbS6JOaehtIySNVxQlMrWeZEFx8wehbl
	 h26b+YAFf8iVZvSrPtKN5oxmSIoDExsK7yoGjHmjbceX1Iohmm6yxoxVLrR7POkjjcp4Z
	 sDBAWTJ93ZLCPWslNwAmPcEkRdlwsbIsd/7XwMH62/jv01xxk/7OApcPzLZIJYC1Yg+Sd
	 poz/u6p0e/KUAhhNjUrXAoX1lC8TBrPLhj+noMITF1ntz3ky1xEzWSr8TSKNJn/CYNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=igITDnkq;
	arc=none smtp.remote-ip=91.218.175.124
Received: from mta0.migadu.com (out-124.mta0.migadu.com [91.218.175.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01740606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01740606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=igITDnkq
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Zmol6mhRBiwaJpF8ctV36ZYMIk/J1NkrmHwCk8GmGyY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796906874; v=1; x=1797511674;
 b=igITDnkq2518GTRjs3xuRuBCJ0lbiqhjB3Bn4hQnbyzvBW+kfj1vZFeMUaCitbzAZc9eVXat
 unBLTyEVFnWWh249LgAatOvfJzs/CUQ68bBmTxQelKAz6Tp1r7iwwVS8br2GTNvC+RwKFIa9MVE
 zt8PCoEbOAPfFRsBreDLzHqU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1e33b43482e40207;
	Thu, 10 Dec 2026 12:47:53 +0000
X-Mizu-Trace-ID: 1e33b43482e40207
X-Migadu-Flow: FLOW_OUT
From: Hao Li <hao.li@linux.dev>
To: vbabka@kernel.org,
	harry@kernel.org,
	akpm@linux-foundation.org
Cc: cl@gentwo.org,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Hao Li <hao.li@linux.dev>
Subject: [PATCH slab/for-next 2/2] mm/slab: simplify conditional logic in new_kmalloc_cache
Date: Thu, 10 Dec 2026 12:47:06 +0000
Message-ID: <20261210124722.154275-3-hao.li@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124722.154275-1-hao.li@linux.dev>
References: <20261210124722.154275-1-hao.li@linux.dev>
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

For KMALLOC_NORMAL and KMALLOC_PARTITION_CACHES caches, SLAB_NO_MERGE
serves two purposes:

1. As noted in commit d5bf48574699 ("mm/slab_common: use SLAB_NO_MERGE
   instead of negative refcount"), it prevents these kmalloc caches from
   being merged with a cache that uses __GFP_ACCOUNT during allocation,
   when slab_tiny is disabled.
2. For KMALLOC_PARTITION_CACHES, disabling merging improves security.

However, after commit 7def2e8549e5 ("mm/slab: add cache_ and
slab_needs_objcg() helpers"), SLAB_MAY_ACCOUNT is added to
SLAB_MERGE_SAME and thus already prevents such merges, eliminating the
first requirement.

Moreover, the CONFIG_KMALLOC_PARTITION_CACHES "ifdef" block in
new_kmalloc_cache() already sets SLAB_NO_MERGE for
KMALLOC_PARTITION_CACHES, eliminating the second requirement as well.

As a result, we no longer need to explicitly set SLAB_NO_MERGE for
KMALLOC_NORMAL and KMALLOC_PARTITION_CACHES,
so "flags |= SLAB_NO_MERGE;" can be removed from that branch.

Additionally, checking SLAB_NO_OBJ_EXT in flags is equivalent to
checking whether type is KMALLOC_NO_OBJ_EXT.

Putting this together, we can simplify the complex conditions into a
more readable form.

Signed-off-by: Hao Li <hao.li@linux.dev>
---
 mm/slab_common.c | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/mm/slab_common.c b/mm/slab_common.c
index 2c36aa74787f..b949c03a60c6 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -1005,21 +1005,17 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
 		flags |= SLAB_NO_MERGE;
 #endif
 
-	/*
-	 * If memcg_kmem is enabled and this is a KMALLOC_NORMAL or
-	 * KMALLOC_PARTITION_CACHES cache and not aliased with any other type,
-	 * make sure it's never merged with any other cache.
-	 *
-	 * In other cases the kmalloc cache may end up being used for a
-	 * __GFP_ACCOUNT allocation so mark it as such. The exception is a
-	 * KMALLOC_NO_OBJ_EXT cache.
-	 */
 	if (!mem_cgroup_kmem_disabled()) {
-		if (type >= KMALLOC_PARTITION_START &&
-		    type <= KMALLOC_PARTITION_END &&
-		    (!slab_tiny_enabled || type != KMALLOC_NORMAL))
-			flags |= SLAB_NO_MERGE;
-		else if (!(flags & SLAB_NO_OBJ_EXT))
+		/*
+		 * 1. Unconditionally set SLAB_MAY_ACCOUNT for
+		 *    KMALLOC_RECLAIM, KMALLOC_DMA, and KMALLOC_CGROUP.
+		 *
+		 * 2. For KMALLOC_NORMAL, only set it when slab_tiny is
+		 *    enabled.
+		 */
+		if (type > KMALLOC_PARTITION_END && type != KMALLOC_NO_OBJ_EXT)
+			flags |= SLAB_MAY_ACCOUNT;
+		else if (type == KMALLOC_NORMAL && slab_tiny_enabled)
 			flags |= SLAB_MAY_ACCOUNT;
 	}
 
-- 
2.56.1

