Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186363;
	b=ueBAI5UeNpuyIYKvO2Q9NzbsEtR5OIQGWjoTdkBYrN5GPddYpF5wsKoTYtrTjPD4Rsc1
	 kr5n1OLudPc5mwclsZ4YWetbpERpnhobvpnMGmvABazFHoMDbbX0xfJhStzOv/IQCsVpS
	 6EemqWJgfjTdvpxU+rvXKSCR3iNR43NQKEo1A9MAoTgJ2P+LYXPFraOqLOdGww4TgjhSM
	 NeETevOauweLtMnozCR2vy81i7XKeyjAxDUJxIqjyzcVK2WvxZLRnRVb/ALe/MUJhAUpM
	 CHWqVFKPAFRmKRpYRTrv2tK+ST7ikCJv13GNlhbvyH0joSp3gn8BKNq2RcosqDsqfmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hKdTwLX+z/XCuiyq8+z2O5H4wxcwOmx5rROUzzLaZAg=;
	b=PgNXhjs/YT/1qj/uU/ho9dVUDNagRy9K7HtTrpIwW6onAxbbxGRAG85rRlCX6G9NO0if
	 TuMyM/9sk5aJsGGwCjkFacA4BUYchnHEY9z/6mbYZdUxwshcgl88CUd6mYE/cdO4xjbfp
	 i6dxVEeByQaPKbXyyk/68VQM/MYjPIMp8YHRfzkwJVOhBT+qupH1tMttI2kNHVfzXI58/
	 qnii/eS40HZzUOJNx8QhpL/6E0aNYz6YucQBsqp0oMYylDVmbLbNh5YxBshX2+1jUBdTU
	 BoghdfK1Aea7m0a7dMPDLl0xcdHbv7SwyltUh6qZWqmfVld7vZWGUQPPDFFf+R5VLjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jenhaochen.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jc9BQZiS;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A35606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A35606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jenhaochen.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jc9BQZiS
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c734afb8deso12354539b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796186361; x=1796791161; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hKdTwLX+z/XCuiyq8+z2O5H4wxcwOmx5rROUzzLaZAg=;
        b=Jc9BQZiSFSBK/k5delmyWgKbQjvnGecIlduH7X4ciOT61IhcXD++IbTI9rWtNw6ZPj
         6R4gbmi/+I18YF8zs2aKLLNpQ4AFtyr/hSLcATxiIgTRvNBmhvrMdNzOLdqYgnBSuI9d
         jB86EUwv6HWR5wHs87h5gtlFMQF/m4HZ6jAi1A+5hxf7Wwz11CMKrt8JNJ7sCdhlMOH+
         vtPYRbSR3w9ohij7ew/xa5ivGwfWMWv/1Eqzn87So6poXhHY+8j5NXoQNmotum7vjvUb
         am93k+vdlK8kamLD1HozPbXN1sk1Uwt236Ova4/R/Pg2mu88Dfj1kBmW/lQiP8rjd36w
         fcZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186361; x=1796791161;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKdTwLX+z/XCuiyq8+z2O5H4wxcwOmx5rROUzzLaZAg=;
        b=ve+N3mvCMQulNGYwV4Bxf3M9gDAcYeuLWhjQlU+3v+xXHNq1B3lhjfcdYgFxi0Gxvc
         +hmCH631dJhrZuph90n91J13nNBA4xCMxqT2aQ4yMGYT5rydBA72cOJrkzbyD+LLqnqq
         uWDV3KoBjqSXPQk9Y3WF3H/aUSASAx/5sO3Ou6+Q9DfJ2NcYvwxfC/iDIED/i/AInNh+
         QzpWfA8LE7fbTRy8KqwmvSYuJ6hZkEilzlAlAQArAzdYpAsrTQSJ3mMi6Kdf45WYR1AO
         NLhbwZZmRRja3bB+497AEFq2qer76Dba7YVmKAYfki/VtzUv6GGZPtr1fv+MdAkLBvrA
         rVIw==
X-Forwarded-Encrypted: i=1; AL+hErGVZ4uE1Cgmmndli6KfXYm/GEbbgpid/PYrO2Qn+6/ds3kpwgakUwhFKnKJu0Rih3OIEdLJJoMOXrygi5A=@vger.kernel.org
X-Gm-Message-State: APuU4Z81/x211h2XF7cT/dwp2YbC+lUu0fjTteEYwQAOriFALTF6CEdi
	Lkm1bCCDhYuiCzY5O+TB0gbmZPjhXUOZe4sLIaGkTwQ/jUqNfq+ahAHgYXJM4tgm1ZOgS5+HkUQ
	BdJy0Xv1H1cjBybxHrBrO6A==
X-Received: from iobn6-n2.prod.google.com ([2002:a05:6602:c6c6:20b0:9e8:de6c:a5a3])
 (user=jenhaochen job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:10d2:b0:4e5:c2b4:33a3 with SMTP id 5614622812f47-57a0be9d008mr45408679b6e.45.1796186361347;
 Tue, 01 Dec 2026 20:39:21 -0800 (PST)
Date: Wed,  2 Dec 2026 04:39:11 +0000
In-Reply-To: <20261202043911.2556266-1-jenhaochen@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202043911.2556266-1-jenhaochen@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202043911.2556266-3-jenhaochen@google.com>
Subject: [PATCH v2 2/2] mm/zsmalloc: pass payload location to obj_write()
From: Jenhao Chen <jenhaochen@google.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>, Minchan Kim <minchan@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Brian Geffon <bgeffon@google.com>, minchan@google.com, 
	liumartin@google.com, benwei@google.com
Content-Type: text/plain; charset="UTF-8"

obj_malloc() already walks to m_zpdesc, computes m_offset, and checks
ZsHugePage(zspage) before encoding (m_zpdesc, obj_idx, zspage->class)
into obj; it also re-derives size_class from pool->size_class[] even
though every caller already has it.  obj_write() then immediately decodes
obj via obj_to_location(), recomputes class->size * obj_idx, and re-checks
ZsHugePage(zspage).  Both helpers are also left out of line by Clang 22
and GCC 15 (obj_write.isra.0), adding two calls per store (one inside
class->lock).

Pass size_class and an optional struct obj_loc *loc (zpdesc and payload
offset past ZS_HANDLE_SIZE for non-huge zspages) to obj_malloc(), pass
(loc.zpdesc, loc.off) directly to obj_write(), and mark both helpers
__always_inline.  Add VM_WARN_ON_ONCE(class->index != zspage->class) to
guard the caller-supplied class.

The location handoff and __always_inline are paired because passing &loc
out of line spills loc to the stack (+1.7 insns/pair on Clang -O2), while
forcing __always_inline without struct obj_loc fails to CSE across the
lock calls on GCC 15 (+3.7% cycles, +139..243 B extra .text).  With
__always_inline, @loc is a compile-time constant at every call site
(scalarized in zs_store()/zs_store_slow() and folded away when NULL in
migrate_zspage()).

Locking is unchanged: obj_write() already decoded the local obj returned
by obj_malloc().  On the fast path the location stays stable under
class->lock until zspage_read_lock() takes over; on the slow path the
zspage is unpublished until insert_zspage() and SetZsPageMovable() run
after obj_write().  In migrate_zspage(), src_zspage and dst_zspage come
from the same class in __zs_compact().

mm/zsmalloc.o sizes (delta vs patch 1; trades modest net .text growth for
a faster zs_store()):

  Build                   zs_store()          net .text   bloat-o-meter
  arm64  Clang 22 -O2       940 -> 1,360 B    +712 B      +1.96%
  arm64  Clang 22 AFDO      940 -> 1,360 B    +728 B      +2.03%
  x86_64 Clang 22 -O2       622 ->   993 B    +396 B      +2.66%
  x86_64 Clang 22 AFDO      850 -> 1,200 B    +268 B      +1.83%
  x86_64 GCC 15   -O2       540 ->   885 B    +281 B      +2.10%

Steady-state zs_store() + zs_free() benchmark (delta vs patch 1; same
setup, 4K pages, chain size 8, CONFIG_DEBUG_VM=n; arm64 insns via QEMU,
x86_64 native on AMD EPYC 7B13, n=15 interleaved runs without retpoline
thunks):

  Build                   insns/pair  pair cyc   zs_store cyc   pool grow
  arm64  Clang 22 -O2     -5.4%       -          -              -
  arm64  Clang 22 AFDO    -5.4%       -          -              -
  x86_64 Clang 22 -O2     -5.8%       -5.1%      -6.4%          -3.7%
  x86_64 Clang 22 AFDO    -6.0%       -4.0%      -5.4%          -5.4%
  x86_64 GCC 15   -O2     -3.3%       neutral    neutral        -2.4%

Signed-off-by: Jenhao Chen <jenhaochen@google.com>
---
 mm/zsmalloc.c | 66 ++++++++++++++++++++++++++++++---------------------
 1 file changed, 39 insertions(+), 27 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 5f4e589..3e660a0 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -261,6 +261,17 @@ struct link_free {
 	};
 };
 
+/*
+ * Payload location handed from obj_malloc() to obj_write().  @off is past
+ * the inline handle for !ZsHugePage() zspages and may equal PAGE_SIZE, in
+ * which case the payload starts at offset 0 of get_next_zpdesc(@zpdesc).
+ * Valid only while the zspage is pinned or unpublished.
+ */
+struct obj_loc {
+	struct zpdesc *zpdesc;
+	unsigned long off;
+};
+
 static struct kmem_cache *zspage_cachep;
 
 struct zs_pool {
@@ -1190,19 +1201,10 @@ void zs_obj_read_sg_end(struct zs_pool *pool, const struct zs_handle *handle)
 }
 EXPORT_SYMBOL_GPL(zs_obj_read_sg_end);
 
-static void obj_write(struct size_class *class, struct zspage *zspage,
-		      unsigned long obj, const void *src, size_t size)
+/* Always inlined so (zpdesc, off) stay in registers across zs_store(). */
+static __always_inline void obj_write(struct zpdesc *zpdesc, unsigned long off,
+				      const void *src, size_t size)
 {
-	struct zpdesc *zpdesc;
-	unsigned long off;
-	unsigned int obj_idx;
-
-	obj_to_location(obj, &zpdesc, &obj_idx);
-	off = offset_in_page(class->size * obj_idx);
-
-	if (!ZsHugePage(zspage))
-		off += ZS_HANDLE_SIZE;
-
 	if (off + size <= PAGE_SIZE) {
 		/* this object is contained entirely within a page */
 		void *dst = kmap_local_zpdesc(zpdesc);
@@ -1241,19 +1243,20 @@ size_t zs_huge_class_size(struct zs_pool *pool)
 }
 EXPORT_SYMBOL_GPL(zs_huge_class_size);
 
-static unsigned long obj_malloc(struct zs_pool *pool,
-				struct zspage *zspage, struct zs_handle *handle)
+/* Always inlined so @loc folds at compile time (NULL in migrate_zspage()). */
+static __always_inline unsigned long obj_malloc(struct size_class *class,
+						struct zspage *zspage,
+						struct zs_handle *handle,
+						struct obj_loc *loc)
 {
 	int i, nr_zpdesc, offset;
 	unsigned long obj;
 	struct link_free *link;
-	struct size_class *class;
-
 	struct zpdesc *m_zpdesc;
-	unsigned long m_offset;
+	unsigned long m_offset, payload_off;
 	void *vaddr;
 
-	class = pool->size_class[zspage->class];
+	VM_WARN_ON_ONCE(class->index != zspage->class);
 	obj = get_freeobj(zspage);
 
 	offset = obj * class->size;
@@ -1267,12 +1270,15 @@ static unsigned long obj_malloc(struct zs_pool *pool,
 	vaddr = kmap_local_zpdesc(m_zpdesc);
 	link = (struct link_free *)vaddr + m_offset / sizeof(*link);
 	set_freeobj(zspage, link->next >> OBJ_TAG_BITS);
-	if (likely(!ZsHugePage(zspage)))
+	if (likely(!ZsHugePage(zspage))) {
 		/* record handle in the header of allocated chunk */
 		link->handle = (unsigned long)handle | OBJ_ALLOCATED_TAG;
-	else
+		payload_off = m_offset + ZS_HANDLE_SIZE;
+	} else {
 		zspage->first_zpdesc->handle =
 			(unsigned long)handle | OBJ_ALLOCATED_TAG;
+		payload_off = m_offset;
+	}
 
 	kunmap_local(vaddr);
 	mod_zspage_inuse(zspage, 1);
@@ -1280,6 +1286,11 @@ static unsigned long obj_malloc(struct zs_pool *pool,
 	obj = location_to_obj(m_zpdesc, obj, zspage->class);
 	record_obj(handle, obj);
 
+	if (loc) {
+		loc->zpdesc = m_zpdesc;
+		loc->off = payload_off;
+	}
+
 	return obj;
 }
 
@@ -1295,7 +1306,7 @@ static noinline int zs_store_slow(struct zs_pool *pool,
 {
 	struct size_class *class = lookup_size_class(pool, size);
 	struct zspage *zspage;
-	unsigned long obj;
+	struct obj_loc loc;
 	int newfg;
 
 	zspage = alloc_zspage(pool, class, gfp, nid);
@@ -1307,8 +1318,8 @@ static noinline int zs_store_slow(struct zs_pool *pool,
 	 * can allocate the object and copy data before taking class->lock
 	 * and without zspage_read_lock().
 	 */
-	obj = obj_malloc(pool, zspage, handle);
-	obj_write(class, zspage, obj, src, size);
+	obj_malloc(class, zspage, handle, &loc);
+	obj_write(loc.zpdesc, loc.off, src, size);
 
 	spin_lock(&class->lock);
 	newfg = get_fullness_group(class, zspage);
@@ -1345,7 +1356,6 @@ int zs_store(struct zs_pool *pool, struct zs_handle *handle, const void *src,
 	     size_t size, gfp_t gfp, const int nid)
 {
 	struct size_class *class;
-	unsigned long obj;
 	struct zspage *zspage;
 
 	if (WARN_ON_ONCE(!valid_unallocated_handle(handle)))
@@ -1363,14 +1373,16 @@ int zs_store(struct zs_pool *pool, struct zs_handle *handle, const void *src,
 	spin_lock(&class->lock);
 	zspage = find_get_zspage(class);
 	if (likely(zspage)) {
-		obj = obj_malloc(pool, zspage, handle);
+		struct obj_loc loc;
+
+		obj_malloc(class, zspage, handle, &loc);
 		/* Now move the zspage to another fullness group, if required */
 		fix_fullness_group(class, zspage);
 		class_stat_add(class, ZS_OBJS_INUSE, 1);
 		zspage_read_lock(zspage);
 		spin_unlock(&class->lock);
 
-		obj_write(class, zspage, obj, src, size);
+		obj_write(loc.zpdesc, loc.off, src, size);
 		zspage_read_unlock(zspage);
 		return 0;
 	}
@@ -1676,7 +1688,7 @@ static void migrate_zspage(struct zs_pool *pool, struct zspage *src_zspage,
 		}
 
 		used_obj = handle_to_obj(handle);
-		free_obj = obj_malloc(pool, dst_zspage, handle);
+		free_obj = obj_malloc(class, dst_zspage, handle, NULL);
 		zs_object_copy(class, free_obj, used_obj);
 		obj_idx++;
 		obj_free(class->size, used_obj);
-- 
2.56.1.911.g883d8bcb20-goog

