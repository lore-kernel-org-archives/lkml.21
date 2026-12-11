Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016484;
	b=JEEJyJ7B3TuUdSYHOrUClZZpgGJ9p0R9DcAawEe8fX0maJ9XCjVR/RzC83LRt7PFP9BO
	 Qw54iZrNC5j888aSTEWxpyubaGaYhKqQHN9neA8QMQIOdb/t2htrgkNW9JGcIBjISV6fS
	 /7Rl8JTvARXsbdK7RAdDOdh/Xy99WZcrusnnSs+4BjxLIGzEwBmR/F+IPNLSWc04/7F39
	 wJ7kejfKbATHOYje/czLYkZYtCgaRXHAeuqG9i5x4NOHwsPrvP5Vj6dXUWuMdh8jB+6QX
	 aZfDUaSN9JpNCHNj2cSe7VPx7jh4dN3HlmL5R81FEUdTnIeApyBLIxU9zA0MK6BCm7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eTl9VMPWsDlcmxG732IyE8aGznykD0jEXSAbzTTjh3c=;
	b=cKj/xpxuvTXMfWPLTVrcz6GKlXzY1cAEwuogeu2wCJRRPXZtpamtDKllj04ygnxG3zzh
	 sTpWZXMdj7xkjxW6lQcofuL3PL9NBZmgN3YCyuaMw4hPfag3zNOp6rvfkgdylrJzXyEx/
	 mpsSo3rm0iWanE7db9IuNiPqC9tleeE0ERelkMd2XjjlRJ2nWgMWBB4bcd0biUKiAC+gQ
	 nQx/OvL8Bqixj2FLGCrhsre8freL+VO/1Qk+50eTTV5AGWeaKi4vGUCVKb4Tr5H9yeyNg
	 KQdQlqjtjDfKUezyCKppZeZYVAJOurndzb7QV5noN+qfl+xFYeXNLyHyXTpWrlSCgzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WEGPWd4d;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1D9606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F1D9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WEGPWd4d
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c558b99e743so94099366b.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016483; x=1797621283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eTl9VMPWsDlcmxG732IyE8aGznykD0jEXSAbzTTjh3c=;
        b=WEGPWd4dYex7g7GPUNHwv6/zu0WtbUIhgEnhFDmvPcDNiygT9MszGihzlbb1J+qFrT
         i7kD1btdk7ik5E/UbH3PttmZHWKRIxeuZ+Br3J6Ow92ht0g8GdXm1pz0gFJxQ+egig/X
         kHAdV530v4aK+s5VCd+qZMxWzYQTHd6PerhxSlefqTqd976uoH656iNn44eSUUPh+2SN
         L5SNMFH2GHyDbmlIErARyoFh7mvxw9oRRyZQmLbeui9+Jdf3RgcNEmcFs3COGknhyt4H
         tRgpVUSVPenTDhp45V7ln8HEUp7g47/beoWJsZKHgw5UeAZ8Sp1CMNcyeLlOI6zZUSnZ
         29Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016483; x=1797621283;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eTl9VMPWsDlcmxG732IyE8aGznykD0jEXSAbzTTjh3c=;
        b=cJGO5+bI4yyJW13SeoD1yGaWFjjNwAfJUxF0ejCIGaC9r7O0YHVhoKF7dY2UmcxTwS
         ObgyiHiIMsP+N53iB8tyfot9kCd8/48QbthMWV3DJbOOlvTLq29vvEh/1zfNfgQXQo/F
         rXpq8X8Mt9dZtbsjv7fQ3jIm3nEpPVOW9OJOThtw8kaCF2I74dgBBOm0KTzxwdUvy+1s
         uahuQz7s0PnSR6t5KyKp1WlV05yhotSHlGRKNrgDRHVbK+3bdn6Yz/Hq2tEUTGW3R/5l
         kBZ0z+3p1RS0cLMgnFdP9Q2U/HtZJ4KK/FLAHuviLK33W9iQxMgF2ahWymDrwBLku17Q
         l4aw==
X-Forwarded-Encrypted: i=1; AL+hErEGimuubXem3n9m7hTmhw8uvVipWZYWRAkO3o0icAlwQr7LXHvqpbNbrvJXZves1MvzsfG7A6NU3ROiHDs=@vger.kernel.org
X-Gm-Message-State: APuU4Z97K3SE1QTfrv711lsKpZ9s8ntc99jmlv1LllA0szNKV+uslWZ4
	kkvlrtWiwXeWRm7v7XUxE+T0n2iR8xkdkF8bRIQthmDVXZZeZ8WXanX7EcqU7nzhd7kQ8ivKfXj
	o4w==
X-Received: from ejbuz25.prod.google.com ([2002:a17:907:1199:b0:c55:7321:d0d4])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:d08c:b0:c55:854c:3742
 with SMTP id a640c23a62f3a-c55d114b5d9mr245332466b.22.1797016482831; Fri, 11
 Dec 2026 11:14:42 -0800 (PST)
Date: Fri, 11 Dec 2026 20:14:19 +0100
In-Reply-To: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-poison-pages-v2-1-8f41913b6705@google.com>
Subject: [PATCH v2 1/4] kasan: rename kasan_[un]poison_pages() as hooks
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Harry Yoo <harry@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

These functions are page_alloc lifecycle hooks, called exclusively from
__free_pages_prepare() and post_alloc_hook(), and are more than raw
page-poisoning primitives, as their name would suggest by analogy with
kasan_[un]poison().

Therefore, rename them to kasan_page_{alloc,free}(), matching
kasan_slab_{alloc,free}() and page_table_check_{alloc,free}(), which
clarifies their allocator-hook semantics and frees up their previous
names for upcoming page-granularity tagging helpers.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/kasan.h | 24 ++++++++++++------------
 mm/kasan/common.c     |  8 ++++----
 mm/page_alloc.c       |  6 +++---
 3 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/include/linux/kasan.h b/include/linux/kasan.h
index 942fc4dda0b3..68138aa8f0dc 100644
--- a/include/linux/kasan.h
+++ b/include/linux/kasan.h
@@ -110,20 +110,20 @@ static __always_inline void kasan_unpoison_range(cons=
t void *addr, size_t size)
 		__kasan_unpoison_range(addr, size);
 }
=20
-void __kasan_poison_pages(struct page *page, unsigned int order, bool init=
);
-static __always_inline void kasan_poison_pages(struct page *page,
-						unsigned int order, bool init)
+void __kasan_page_free(struct page *page, unsigned int order, bool init);
+static __always_inline void kasan_page_free(struct page *page,
+					    unsigned int order, bool init)
 {
 	if (kasan_enabled())
-		__kasan_poison_pages(page, order, init);
+		__kasan_page_free(page, order, init);
 }
=20
-bool __kasan_unpoison_pages(struct page *page, unsigned int order, bool in=
it);
-static __always_inline bool kasan_unpoison_pages(struct page *page,
-						 unsigned int order, bool init)
+bool __kasan_page_alloc(struct page *page, unsigned int order, bool init);
+static __always_inline bool kasan_page_alloc(struct page *page,
+					     unsigned int order, bool init)
 {
 	if (kasan_enabled())
-		return __kasan_unpoison_pages(page, order, init);
+		return __kasan_page_alloc(page, order, init);
 	return false;
 }
=20
@@ -410,10 +410,10 @@ static __always_inline bool kasan_check_byte(const vo=
id *addr)
 #else /* CONFIG_KASAN */
=20
 static inline void kasan_unpoison_range(const void *address, size_t size) =
{}
-static inline void kasan_poison_pages(struct page *page, unsigned int orde=
r,
-				      bool init) {}
-static inline bool kasan_unpoison_pages(struct page *page, unsigned int or=
der,
-					bool init)
+static inline void kasan_page_free(struct page *page, unsigned int order,
+				   bool init) {}
+static inline bool kasan_page_alloc(struct page *page, unsigned int order,
+				    bool init)
 {
 	return false;
 }
diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index 1a6d6a87a88e..a24db9a51106 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -150,7 +150,7 @@ static void unpoison_page_alloc(struct page *page, unsi=
gned int order,
 		page_kasan_tag_set(page + i, tag);
 }
=20
-bool __kasan_unpoison_pages(struct page *page, unsigned int order, bool in=
it)
+bool __kasan_page_alloc(struct page *page, unsigned int order, bool init)
 {
 	if (unlikely(PageHighMem(page)))
 		return false;
@@ -163,7 +163,7 @@ bool __kasan_unpoison_pages(struct page *page, unsigned=
 int order, bool init)
 	return true;
 }
=20
-void __kasan_poison_pages(struct page *page, unsigned int order, bool init=
)
+void __kasan_page_free(struct page *page, unsigned int order, bool init)
 {
 	if (likely(!PageHighMem(page)))
 		kasan_poison(page_address(page), PAGE_SIZE << order,
@@ -343,7 +343,7 @@ void __kasan_kfree_large(void *ptr, unsigned long ip)
 {
 	check_page_allocation(ptr, ip);
=20
-	/* The object will be poisoned by kasan_poison_pages(). */
+	/* The object will be poisoned by kasan_page_free(). */
 }
=20
 static inline void unpoison_slab_object(struct kmem_cache *cache, void *ob=
ject,
@@ -469,7 +469,7 @@ void * __must_check __kasan_kmalloc_large(const void *p=
tr, size_t size,
 	if (unlikely(ptr =3D=3D NULL))
 		return NULL;
=20
-	/* The object has already been unpoisoned by kasan_unpoison_pages(). */
+	/* The object has already been unpoisoned by kasan_page_alloc(). */
 	poison_kmalloc_large_redzone(ptr, size, flags);
=20
 	/* Keep the tag that was set by alloc_pages(). */
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6..24a4d8f10de9 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -1192,7 +1192,7 @@ static int free_tail_page_prepare(struct page *head_p=
age, struct page *page)
  * 2. The allocation was not unpoisoned due to __GFP_SKIP_KASAN, with the
  *    exception of pages unpoisoned by kasan_unpoison_vmalloc.
  * 3. The allocation was excluded from being checked due to sampling,
- *    see the call to kasan_unpoison_pages.
+ *    see the call to kasan_page_alloc.
  *
  * Poisoning pages during deferred memory init will greatly lengthen the
  * process and cause problem in large memory systems as the deferred pages
@@ -1433,7 +1433,7 @@ static __always_inline bool __free_pages_prepare(stru=
ct page *page,
 	 * page becomes unavailable via debug_pagealloc or arch_free_page.
 	 */
 	if (!skip_kasan_poison) {
-		kasan_poison_pages(page, order, init);
+		kasan_page_free(page, order, init);
=20
 		/* Memory is already initialized if KASAN did it internally. */
 		if (kasan_has_integrated_init())
@@ -1853,7 +1853,7 @@ inline void post_alloc_hook(struct page *page, unsign=
ed int order,
 		init =3D tag_clear_highpages(page, 1 << order, /* clear_pages=3D */init)=
;
=20
 	if (!should_skip_kasan_unpoison(gfp_flags) &&
-	    kasan_unpoison_pages(page, order, init)) {
+	    kasan_page_alloc(page, order, init)) {
 		/* Take note that memory was initialized by KASAN. */
 		if (kasan_has_integrated_init())
 			init =3D false;

--=20
2.56.1.987.g2ec0ab4260-goog

