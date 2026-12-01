Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138597;
	b=299bUzoGyIVtJpsFeUpaWCHQ8RBKGiPh/3Iq+AU4Uw5V5v0CwrfKq+gwWZ+z5NWV1v0K
	 NJoIA8w6hh3LxAHduMb8dR+on2VeuEnObrXv0e9bihun2kEamTPXJ54ZAaTQACGNDAUSA
	 SwEYhPYVx0ZvYjk1nxt+yFGULlHdbvje3ZmDi+Q9o8GNefGUC7AsMBLEVtv+5anlmvheP
	 BgrpATyWUUMz5vX9c085gZslyN9hFioD94WDwRfZtHBi7MA4lgaHPqX5p8lpF0hggQbLx
	 h0ABfcJnUpMjkutjrYO8RsHAD/ju4rF6+0LgQsRi/FHBQSqeCwXLIlMc3b4ZkInzuzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2yxmTGel6peJtwcM9GNCvgxrlEnRY0QJMPwRdQHUnwM=;
	b=0sRczE3WCRNUtyWmubyEVW1M62eTueARycc21457iupnmn7c1wEopK7Uvyy5CSzlZksL
	 Wg47ahnmPqQ+nJOKh2G4YmqDbw/xyToevKkh1dRyw6axW46DXOcIXNJ0+R5OaLE+OEHyP
	 zUjFhT8MKGUngSPmHh8D5zFHD6xpl8GSfDVcgY18RbN1vL5q+w7jZDfergykh0hRypjLu
	 Jr3HrzNajJw99hESciRXzNbsnyxf13KjF7YbYRWNidzsrRxhcTacDEaEJumN1GEtfDIJx
	 aXsaa2K8+jf1n7jAj5OgK1LXXjy2Kaj/dcOnP4p05owSy62IOB8GLKMGjXNnEideqvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cDvdeBAP;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6EA606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E6EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cDvdeBAP
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c5095dd1514so1082604666b.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796138595; x=1796743395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2yxmTGel6peJtwcM9GNCvgxrlEnRY0QJMPwRdQHUnwM=;
        b=cDvdeBAP8VMZuZdEDpGCXarKSWfRjxjSO92Tok+N8D42L3HzoubH39KjzH14sXedMy
         oIR9j7U+Rv79CPHAC7suzM7quhOBFFm4uAAr/UxDlVXMyy/XA6OrGzNdJ0dl4w/xcG95
         HI1qSTlKXByQles5T8pgj29OpCWOpL+vLB6+olYHDOzbAqL44w96CuIn5iMA+Nc5hClS
         vRsa4kPKOdCUYja8TX6qI3qh9z+5AanLRV9WD2KSRB8OefkSRve5G/y3i6zXxzchO7So
         1dybB1bCHehWgfIZBbrpKZzA6PTW+UFF4Fcq6R6ju8PJjmWkqHJ4vrYe8JGufzWx4a2A
         7t+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138595; x=1796743395;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2yxmTGel6peJtwcM9GNCvgxrlEnRY0QJMPwRdQHUnwM=;
        b=qwuVM8IDiRQxEilvRSX4sDZxYoePc0Irqmlrs7GLMkMw+797PNzf5Y5hP5b1GshUM2
         tbNK0+598pg6IsGYfupP4uwaa13aATznz3g6M/2VT3Q8/PND38X86rrJSMYsOeR6DYvj
         aiQVaBbeY5MYjGII1hqEvA5/LsEqTyL0CMikYGvEmoGbAKt6X9A7LilvCgOszeYy8W8C
         0jEnxbUQpY8D2UEGbVzW/qCKA/1pgayJCppkN1WjwGcAny146qcOUj0gNIOkU8dcv0wN
         eSDXpjsbxo1+t4zigNJVocfCSdyUASMYA/SgMKPqihIkU2fq8j2iY0NqIkte+WDJQBTn
         Cjog==
X-Forwarded-Encrypted: i=1; AL+hErE1mxqJDpedA/jQgajbUMBJraOspsPbVLgz9WFfG1l9Yxt3ctkClcwCJdbX8gRVjZyCeKtyufns3mZD9eY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DhtuD0XpHp/jLdzpzQpi7pBiourjSuc5MBOiSPcZG2tnPf5EZ
	2nguBF5fthaVqqRQssjybStPveKv92YkhQe5UvS5ObN6ePLqHfENG0nWSwX6DTwsTSsLPKUj1+9
	nyQ==
X-Received: from ejgp6.prod.google.com ([2002:a17:906:1b46:b0:c3a:a8e2:413f])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:9c84:b0:c40:80eb:c541
 with SMTP id a640c23a62f3a-c513a4347e4mr3119334166b.2.1796138595072; Tue, 01
 Dec 2026 07:23:15 -0800 (PST)
Date: Tue, 01 Dec 2026 16:22:45 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAETmDmsC/x2MUQqAIBAFrxL73UIKGXSV6MPqVQuaohCBdPekz
 4GZKZSRBJnGplDCLVnCVUG1Da2nvQ6wbJVJd9oopQfe5WEPH0NwnJCtjw4M2xu1WBiDnWoaE6r 3b6f5fT8VIArwZgAAAA==
X-Change-Id: 20261127-fix-mempool-resample-ea561bae66ef
X-Mailer: b4 0.14.3
Message-ID: <20261201-fix-mempool-resample-v1-1-79bdf0278f68@google.com>
Subject: [PATCH] kasan: fix resampling of mempool page unpoisoning
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>
Cc: Alexander Potapenko <glider@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Marco Elver <elver@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

With CONFIG_KASAN_HW_TAGS and kasan.page_alloc.sample > 1, alloc_pages()
tags sampled allocations with a random tag while skipped allocations
are marked with KASAN_TAG_KERNEL.

When a page-backed mempool caches an allocation in add_element(),
__kasan_mempool_poison_pages() already skips unsampled pages. However,
a later remove_element() ends up rolling kasan_sample_page_alloc() a
second time, from executing __kasan_unpoison_pages() through
__kasan_mempool_unpoison_pages().

When remove_element() rolls a "no-sample" on an element previously
sampled by alloc_pages(), it skips unpoisoning and the region stays
tagged with KASAN_PAGE_FREE while page_address(page) is tagged with
the random tag. Any subsequent access to the allocation (or returning it
to the mempool) triggers tag mismatches and false-positives such as

    "BUG: KASAN: double-free [...] Pointer tag: [fd], memory tag: [fe]"

during mempool_free(), under

    kasan.mode=3Dsync
    kasan.page_alloc.sample=3D2
    kasan.page_alloc.sample.order=3D2

Note that in this illustration, mempool then drops the element (as it
should for genuine double-frees) which leaks its pages, permanently
shrinking the pool's reserve.

Therefore, skip unsampled allocs in __kasan_mempool_unpoison_pages() and
remove the double-sampling, as likely originally intended.

Fixes: 44383cef54c0 ("kasan: allow sampling page_alloc allocations for HW_T=
AGS")
Fixes: 9f41c59ae316 ("kasan: introduce kasan_mempool_unpoison_pages")
Cc: stable@vger.kernel.org
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/common.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index 4187606a88cf..0c198ad895b4 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -137,22 +137,28 @@ asmlinkage void kasan_unpoison_task_stack_below(const=
 void *watermark)
 }
 #endif /* CONFIG_KASAN_STACK */
=20
-bool __kasan_unpoison_pages(struct page *page, unsigned int order, bool in=
it)
+static void unpoison_page_alloc(struct page *page, unsigned int order,
+				bool init)
 {
 	u8 tag;
 	unsigned long i;
=20
+	tag =3D kasan_random_tag();
+	kasan_unpoison(set_tag(page_address(page), tag),
+		       PAGE_SIZE << order, init);
+	for (i =3D 0; i < (1UL << order); i++)
+		page_kasan_tag_set(page + i, tag);
+}
+
+bool __kasan_unpoison_pages(struct page *page, unsigned int order, bool in=
it)
+{
 	if (unlikely(PageHighMem(page)))
 		return false;
=20
 	if (!kasan_sample_page_alloc(order))
 		return false;
=20
-	tag =3D kasan_random_tag();
-	kasan_unpoison(set_tag(page_address(page), tag),
-		       PAGE_SIZE << order, init);
-	for (i =3D 0; i < (1 << order); i++)
-		page_kasan_tag_set(page + i, tag);
+	unpoison_page_alloc(page, order, init);
=20
 	return true;
 }
@@ -527,7 +533,15 @@ bool __kasan_mempool_poison_pages(struct page *page, u=
nsigned int order,
 void __kasan_mempool_unpoison_pages(struct page *page, unsigned int order,
 				    unsigned long ip)
 {
-	__kasan_unpoison_pages(page, order, false);
+	if (unlikely(PageHighMem(page)))
+		return;
+
+	/* Bail out if allocation was excluded due to sampling. */
+	if (!IS_ENABLED(CONFIG_KASAN_GENERIC) &&
+	    page_kasan_tag(page) =3D=3D KASAN_TAG_KERNEL)
+		return;
+
+	unpoison_page_alloc(page, order, false);
 }
=20
 bool __kasan_mempool_poison_object(void *ptr, unsigned long ip)

---
base-commit: 130b10745521b04ea857b9ac33580c9cb421143b
change-id: 20261127-fix-mempool-resample-ea561bae66ef

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

