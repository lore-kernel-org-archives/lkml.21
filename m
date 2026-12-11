Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015904;
	b=TU1fb8kn6mR7W4JHZt5mlMfL1xeaHNefi+FgZZnSWFfDHOJ6lLTfhOQN47H5E+cX9D4Z
	 TrCxrJ2Ei4/Xvfc6fYZk6GlzM9ZkI+rXCTmlwmvafG0W5dbz8bhGHM5IAKgskVnvRd0WI
	 KbGOhlE0a2aGBcMtbWsdWnPte8ZI/EWq9KmRwgkLEYplNrh41q6lsJq6bxyxHz6/0bj/r
	 P1/fMf/HGTTpAqSMOkKqGjdTKSb4Bb5uZquZ4LB1RhRW1e6LxLhB/GQoTYK0HbOkBAl40
	 a4xZZc5p2W08d/Pl8nvhtLz4NkOQ7EwPExxOtNJYOZ7TwvemXhBNxdhEEL372tFPtUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=uKYUV8av6lb9JbObySzQ7tPEhJvrg/Xo/wO1XLjcWB0=;
	b=knfzklIDCaef0fIDtBEQLSzRMbErwFKD4pV+RxZhQ3SgAj9H0XO/6Gm14pWB29iytVlK
	 TNBgtUFeglAT7RLo9wxGqSQSMlEqM5DtOS+OJWySRzEKctFafOQ6HT06g6JQYuIu9jemH
	 QaBy5JLqh67cBAxpElzCiBwlHKHImcHi2qPyOXqPBmvm2qIRlsMSp320mrK0nZB02XsPh
	 Qt/cf6Gdy1fnXkWUpY84w6CQf9l0QUaodBrZF3kuK7n9GVQzAbk/eHYcHDRe52qocoUB6
	 cvHJg2ijGlcO34HVCO96pj1Qe8Yb+TRpmfOU/KxPkHlkLKiFq/TLr9LIgFLcKdgQoXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PS4GAaEQ;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D251606A68E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D251606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PS4GAaEQ
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c5274178075so52328366b.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015902; x=1797620702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uKYUV8av6lb9JbObySzQ7tPEhJvrg/Xo/wO1XLjcWB0=;
        b=PS4GAaEQ4Dz3FkdQV1dbYXoAdtZANOVCT0YHXS5XmGtEhZUoc9zeRCF3z6EcjqeRM7
         KVvE/RB6K6MQY+YHUTu5rh3j2qAzZaELTtDw44eXRkuWrzkG8BJpIAhE85DvP++KLl2V
         9E6qF/gK6WfObaS3Y5p9pezgfbGAN9iv8f/9JUbcktV+eVY+/Kauy6xMy/2o4c4oPqHc
         JS6AzNossmqqm+WSIYy58D/Apbl7a5v4RKXSQaBe7huVfYMFIGpn1mqG/84xR9OUValr
         Xguvq9dYTG/zsciocScey1cWUrX2AAZywKmI54b/wS8b/JBtcKyW5lcAxnVFeria88/c
         MtbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015902; x=1797620702;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKYUV8av6lb9JbObySzQ7tPEhJvrg/Xo/wO1XLjcWB0=;
        b=HtcpE6gn98uCZAlGHA2wDfGU/uIrgCMmwmdoZRewn9Kf5r+tN9Zpd6y0RKQkNRzzMC
         uQ4e3qbhWZltzv7JnKUnwTTb3CM/aF7GrWUl1+7P+SC9nopyDUfGFX8nnX/VVYRPjSwR
         uYWlNwL/ZDN5ukjUvFBMi5Bq4kK9l8n7AlC5Vxk3lbpe7g5uWJE2BVeXbe3XLG3aP1FG
         b63mmQKgHe1xvHfXi3WdXCPqaMX9oKC9y02btZQFc6Z52u9RJP9JREpP/Rw+EHjguOe/
         JKErW1MXNdnFUO5+fEv092qVE0o/QzjfXzpSq2/BeL3nw+3RbfK4l5+3CzUoUSn6VaJG
         LQ9A==
X-Forwarded-Encrypted: i=1; AL+hErHYpraPd4INd6UGLnrVcuzRzCqEimAW3WeNoNW2BuIt4H3ZF2uLMziL+xXJigX64p5adAKXIhn6nPQzCP4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kDgtCxSplUQPkmCEoXdP3lV88ny/DfuZmdXlLDr8WH6U6tYFb
	5xQzrCeVMOLpLGRxYN2QOJqrJGlcbKkxvsRKqsdkXebo7Uii9jQWWMMFQx64XNS/xn9JeX0fSlr
	Udg==
X-Received: from ejej12.prod.google.com ([2002:a17:906:2a0c:b0:c55:7df8:cb24])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:9490:b0:c55:90dd:4ab2
 with SMTP id a640c23a62f3a-c55d0cc2dcamr294716766b.3.1797015902171; Fri, 11
 Dec 2026 11:05:02 -0800 (PST)
Date: Fri, 11 Dec 2026 20:04:55 +0100
In-Reply-To: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-unpoison-vmalloc-v1-3-ed7a0adbd1cd@google.com>
Subject: [PATCH 3/5] mm/vmalloc: fix reliance on KASAN when kasan.vmalloc=off
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

With CONFIG_KASAN_HW_TAGS active, __vmalloc_node_range_noprof()
instructs the page allocator to skip zeroing and tagging (__GFP_SKIP_ZERO
and __GFP_SKIP_KASAN), delegating that work to kasan_unpoison_vmalloc()
to avoid successive passes and tag conflicts.

However, it does so unconditionally even when !CONFIG_KASAN_VMALLOC or
kasan.vmalloc=3Doff, causing several issues:

1. When !CONFIG_KASAN_VMALLOC, kasan_unpoison_vmalloc() is a no-op stub,
   so pages are never zeroed, even when __GFP_ZERO or init_on_alloc=3D1

2. When kasan.vmalloc=3Doff, init_vmalloc_pages() misses huge-page slack
   as it only zeroes PAGE_ALIGN(size) rather than all area->nr_pages

3. Mappings are always arch_vmap_pgprot_tagged() even though disabling
   vmalloc tagging makes it unnecessary

Fix this with the much more straightforward logic: vmalloc delegates
page initialization to its KASAN hook (mapping allocated pages tagged)
only when kasan.vmalloc=3Don and otherwise relies on the page allocator.

Remove the now unused init_vmalloc_pages().

Note that without vmalloc tagging, the page allocator now tags the
physical pages backing vmalloc allocations, so linear-map accesses via
page_address() are tag-checked just like non-VM_ALLOC mappings or
regular page_alloc allocations.

Fixes: 23689e91fb22 ("kasan, vmalloc: add vmalloc tagging for HW_TAGS")
Fixes: 6c2f761dad78 ("kasan: fix zeroing vmalloc memory with HW_TAGS")
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 16 +---------------
 mm/vmalloc.c       |  3 +++
 2 files changed, 4 insertions(+), 15 deletions(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index a848eb2f9910..4e647ded035a 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -305,28 +305,14 @@ static void unpoison_vmalloc_pages(const void *addr, =
u8 tag)
 	}
 }
=20
-static void init_vmalloc_pages(const void *start, unsigned long size)
-{
-	const void *addr;
-
-	for (addr =3D start; addr < start + size; addr +=3D PAGE_SIZE) {
-		struct page *page =3D vmalloc_to_page(addr);
-
-		clear_highpage_kasan_tagged(page);
-	}
-}
-
 void *__kasan_unpoison_vmalloc(const void *start, unsigned long size,
 				kasan_vmalloc_flags_t flags)
 {
 	u8 tag;
 	unsigned long redzone_start, redzone_size;
=20
-	if (!kasan_vmalloc_enabled()) {
-		if (flags & KASAN_VMALLOC_INIT)
-			init_vmalloc_pages(start, size);
+	if (!kasan_vmalloc_enabled())
 		return (void *)start;
-	}
=20
 	/*
 	 * Don't tag non-VM_ALLOC mappings, as:
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 941787791d09..e2df276660d4 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4201,6 +4201,9 @@ static inline bool should_skip_vmalloc_kasan(gfp_t fl=
ags)
 	if (!kasan_enabled())
 		return true;
=20
+	if (!kasan_vmalloc_enabled())
+		return true;
+
 	return flags & __GFP_SKIP_KASAN;
 }
=20

--=20
2.56.1.987.g2ec0ab4260-goog

