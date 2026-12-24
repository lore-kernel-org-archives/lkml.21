Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100476;
	b=39y9mtwKh2sO46KSZ9Z+NW4l41ZmsdDYiWwaIvRzUl55XfWpSS1adDL/WLnCo0pg7TEF
	 SJDI/AKNN4iN/94SrVQnUhFgYYarH/c5+vNxzlCJ9M5b6kii2QKel7Shwtymr/nO0T+v8
	 RlJ4GrfASvGfYUFdKErrXJutlDYJE5uQqfny53WSEtvHUVqTnATMrP5K8K43vukafVIj5
	 zJUY8no54zxd2q8drLLdXoTzP30qwZl96JF5S75H0aGdUyvnzqg6C3hQRC+9nCF0HASqW
	 b4obFJbIr95K5o/sJtrac9duokiUgInA2HvxIo4FPBl9ozhZrHNfg81xaGMKJqSa8nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100476;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kms0dAu9cEi69meVReOrnJy+stKcduCHl26hQZHL1XA=;
	b=Z3iPkn86sXwrXoE0m2IwNChbVtZFciGV/8vOZWakCWMrc8rKB/TbM3fnfhI+v0sUrAc/
	 odGbJA9loCWJFwEwbtPrHVPmKupRRaJ9J6wUFDwzlfBrkPg9ppnyYTV7r9avxDtoTc2Vb
	 BYkxD3bGVrkHXXPVavYtTNMVTVqx0QUWFIi4S8qgqoD9as0Qw68zGo7ikPMRWrrx9SbIM
	 EW+AXWgKQ40oq0nhMzepGxmhIx/nWoXXDTUOpNjigjY6j9XyruhpprFBDQ/a16xl6fwSu
	 tp4JHgE6Qem14TWPLw7LuFlOy5FuBjZ1xCKuRBg5MXMOjiqqiynasRC06FXKQbm0o3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="iC/FOttC";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031D5606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 031D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iC/FOttC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=km
	s0dAu9cEi69meVReOrnJy+stKcduCHl26hQZHL1XA=; b=iC/FOttCLy+/Melm8M
	sRvTTZHxgOtlvnTSUofcoaCqm/YoUuGq/3smNIFPf8ArPPcrDWxkyz+3tGFT7lwS
	jTgA/jWb0Cw/1cL13RAnvv3PtR7XLOZ/sNw2K7RsN9O6KrLGAg0cFOerCCfFujNQ
	zXb3HODth0wAB3IShm95ns35A=
Received: from 5219-2604 (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3P5u61SxrR6_MNg--.33789S2;
	Thu, 24 Dec 2026 16:20:20 +0800 (CST)
From: Xionggui Chen <evers_chen@163.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>
Cc: Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	evers_chen@163.com,
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: [PATCH] mm/slub: Clear stale sheaf pointers to avoid kmemleak false negatives
Date: Thu, 24 Dec 2026 16:20:07 +0800
Message-ID: <20261224082007.8829-1-evers_chen@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:PygvCgD3P5u61SxrR6_MNg--.33789S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw13Gr1UJFW5tFyrAw4DXFb_yoWrCF43pr
	WIgw15trWrZF47Kw4rAa4kCF4fKr929r18uFyagr18ZryY9r1v9F1rtF98ZF98Jr93A3Zx
	trsYqFW3WFyDAr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEZjjJUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7ASMlmss1cR04wAA3z

From: Xionggui Chen <chenxionggui@lanxincomputing.com>

SLUB sheaves store cached object pointers in an array allocated
according to the sheaf capacity. When objects are removed from a
sheaf, its size is reduced without clearing the unused entries.

Kmemleak scans the allocated memory rather than the logical size
of the sheaf. Stale pointers in unused entries can therefore
keep otherwise unreachable objects marked as reachable, causing
false negatives.

Clear unused entries when objects are allocated, flushed or
transferred between sheaves. Also clear stale entries left by
RCU sheaf preparation and failed bulk allocations.

Use kmemleak_erase() for individual pointers and condition bulk
clearing on CONFIG_DEBUG_KMEMLEAK so that kernels built without
kmemleak support incur no additional pointer clearing overhead.

On a 32-CPU RISC-V system running Linux 7.4-rc1 with sheaves
enabled and SLUB sanity checks disabled, all 50 SLAB objects
from the kmemleak test module were reported after module unload.
The 42 objects retained by the module were not reported before
unload and were all reported after their references were removed.

Fixes: 2d517aa09bbc ("slab: add opt-in caching layer of percpu sheaves")
Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
---
 mm/slub.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 45e077c7526c..89bbda1126d6 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -2962,6 +2962,9 @@ static unsigned int __sheaf_flush_main_batch(struct kmem_cache *s)
 
 	sheaf->size -= batch;
 	memcpy(objects, sheaf->objects + sheaf->size, batch * sizeof(void *));
+	if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
+		memset(sheaf->objects + sheaf->size, 0,
+		       batch * sizeof(void *));
 
 	remaining = sheaf->size;
 
@@ -3021,6 +3024,9 @@ static void sheaf_flush_unused(struct kmem_cache *s, struct slab_sheaf *sheaf)
 
 	__kmem_cache_free_bulk(s, sheaf->size, &sheaf->objects[0]);
 
+	if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
+		memset(sheaf->objects, 0, sheaf->size * sizeof(void *));
+
 	sheaf->size = 0;
 }
 
@@ -3040,6 +3046,7 @@ static bool __rcu_free_sheaf_prepare(struct kmem_cache *s,
 
 		if (unlikely(!slab_free_hook(s, p[i], init, true))) {
 			p[i] = p[--sheaf->size];
+			kmemleak_erase(&p[sheaf->size]);
 			continue;
 		}
 
@@ -4905,6 +4912,7 @@ void *alloc_from_pcs(struct kmem_cache *s, gfp_t gfp, unsigned int alloc_flags,
 	}
 
 	pcs->main->size--;
+	kmemleak_erase(&pcs->main->objects[pcs->main->size]);
 
 	local_unlock(&s->cpu_sheaves->lock);
 
@@ -4976,6 +4984,9 @@ unsigned int alloc_from_pcs_bulk(struct kmem_cache *s, size_t size, void **p)
 
 	main->size -= batch;
 	memcpy(p, main->objects + main->size, batch * sizeof(void *));
+	if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
+		memset(main->objects + main->size, 0,
+		       batch * sizeof(void *));
 
 	local_unlock(&s->cpu_sheaves->lock);
 
@@ -5158,6 +5169,9 @@ static bool refill_sheaf_from_barn(struct kmem_cache *s,
 		memcpy(&sheaf->objects[sheaf->size], &src->objects[src->size],
 		       to_move * sizeof(void *));
 		sheaf->size += to_move;
+		if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
+			memset(&src->objects[src->size], 0,
+			       to_move * sizeof(void *));
 
 		if (src->size) {
 			barn->sheaf_partial = src;
@@ -5382,8 +5396,13 @@ int kmem_cache_refill_sheaf(struct kmem_cache *s, gfp_t gfp,
 			return __prefill_sheaf_pfmemalloc(s, sheaf, gfp);
 
 		if (!__kmem_cache_alloc_bulk(s, gfp, sheaf->capacity - sheaf->size,
-					     &sheaf->objects[sheaf->size]))
+					     &sheaf->objects[sheaf->size])) {
+			if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
+				memset(&sheaf->objects[sheaf->size], 0,
+				       (sheaf->capacity - sheaf->size) *
+				       sizeof(void *));
 			return -ENOMEM;
+		}
 		sheaf->size = sheaf->capacity;
 
 		return 0;
@@ -5430,8 +5449,10 @@ kmem_cache_alloc_from_sheaf_noprof(struct kmem_cache *s, gfp_t gfp,
 
 	ret = kfence_alloc(s, s->object_size, gfp);
 
-	if (likely(!ret))
+	if (likely(!ret)) {
 		ret = sheaf->objects[--sheaf->size];
+		kmemleak_erase(&sheaf->objects[sheaf->size]);
+	}
 
 	/* add __GFP_NOFAIL to force successful memcg charging */
 	slab_post_alloc_hook(s, gfp | __GFP_NOFAIL, 1, &ret, &ac);
-- 
2.53.0

