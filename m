Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016488;
	b=fKIUjqxumwK75WDwWIFqbfJzxPTqIxYNZpbKtMsBV00KYgafVQIdhQuoKS1nOpPHK9NA
	 nFzSlqCj/CTSZuww4e+DEL+VUPXfLVzj8N/Zii1Qxs9yn4bFAB5jbevdqEx9M8dxHqlnj
	 aCVlCpmhh2hsu+bjmugiidVizkzP4A2gfluin/qc4+LeKjQKEVJIUuGixqCx9VdvcopsM
	 jZTphgvNx4J6fCshSaZdwEvZ2Xu+czCjc3V3XHVxOq8lfumjJC+p27vFLq/s6qeIAFw0S
	 4pPefEP7DbuVXbC68/7Qn+JdKPuoULyEDWZFmsbd/uj8S4S31JSFeWwJmS0Nh8GOoAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yksFDUe8j3LV8GIA8gQNFnIivb6odHOdOX+Jtu87ncQ=;
	b=jA0L+XE30oM+QR2yftWTsCv0Uip6Qj4MCnQqP3dlgfxK8VS1tFKRRjcQ98DzMOLZ9SVG
	 HNflzETRvIgaNzEdQfxh0Sg3IJXz/AbQ4Oe6WlI5Ft8RXI4b0vdzgDtEInJpsKIL+Oz3C
	 tr7mKxQxDbaWMm+x/ilA4vQ6rvrQ4W44WYpgororgi+nn0QcGC7wojN2nTTVnE+D0k7NC
	 ESd2RHSm5iO1Q9mXSKx2TufyuWQptC4AqlcXrahAotOa0BUb3LyxY5I9v+cvUo694uBWB
	 i9but0Tol4XBgnE3P/Uh+P7sy2+kvqPsslKUQYsps2jjV0dIt2jwceAH6CRgESTVGwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hNU3umzj;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08782606A6A1
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08782606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hNU3umzj
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c559ebec1d2so92426866b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016486; x=1797621286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yksFDUe8j3LV8GIA8gQNFnIivb6odHOdOX+Jtu87ncQ=;
        b=hNU3umzj8SEVRcqoe4PnGuCPwlUwO8Y9uV5fbW/cxyDHobp4i6dZho+7iOlG/8PXCh
         FgO0pIFT8/9Qo29dvh5052qYcG3cmaBg4zYFZV1XmfUC8AqMZnGB8/AlTtl1CAKPG6jp
         RT4DKhmPEe5p190d3tCVBdpQk6JUloitwGbpl/wpsPjUgV8rdr7oyBvGmXABw6RUDQ1b
         x9l5jGq+s91oNSKBqn5t0NR2HzUpb3oJVulGfX278Kni/5x2/udiufAfZi2JaVhx3BtS
         F+YN9MVee5XUJQWmRMco1XxB8IAcsAWJPAH1684b3kLU0hy1x2kiGNllc+1zquvuPWBM
         /suA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016486; x=1797621286;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yksFDUe8j3LV8GIA8gQNFnIivb6odHOdOX+Jtu87ncQ=;
        b=WQ/wVHXBbh+K+U7TCZRH13tP8phvW1d7SGXxE02z04Bj3THNPApUkDEdwygUIaSSpl
         idg/PNr0pV6rclovDkKJY5udwptnOcadFQFeZM7s2Av95bAIaMrgd3gYg5A8Bpg9ZEzw
         q22Yw3HiF9+7UmrbeI09Jz6VO7/bgTVe7uYHF8Wuq5EB1fVWQX57uiCUQf/ZR/X1ttEA
         ZNH343qDrqMjJpgYxVcqvCpP9hEmte16qMHjwImro5Q8GMyZvEkoDUiY1Np/1nvTBnhc
         GDLAwdYq9/UZIsp54RaNbyFkSjWw40HWX+aZDpjRNS+0CDN+vs5zT4U/hbODD2k57sMI
         n+MA==
X-Forwarded-Encrypted: i=1; AL+hErEwWEBHZgB4y8oeEBsMDR8niRSyYu8CpixK2Sq4TkLLU7ihe0gid0ZfBGpgqdMfZ5Ea2aMuK+Css0+NNE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHttLZthhx/x+wpDhblPbQN4TcUJPAnzXlZznXLV5yqItmPc0kI
	fUs//Mx5lfnKThq64IzjL1Be3DQ+Y9AEJY8o7sxRRnuTpAmlFLCAEFmnhdA0GUiB3iLNkg29DW0
	l9A==
X-Received: from ejbfj3.prod.google.com ([2002:a17:906:c3c3:b0:c4d:4ec5:9015])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:794a:b0:c52:6fa0:5f1d
 with SMTP id a640c23a62f3a-c55d119889fmr255094566b.35.1797016486147; Fri, 11
 Dec 2026 11:14:46 -0800 (PST)
Date: Fri, 11 Dec 2026 20:14:22 +0100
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
Message-ID: <20261211-kasan-poison-pages-v2-4-8f41913b6705@google.com>
Subject: [PATCH v2 4/4] kasan: unpoison vmalloc with page-granularity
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

Use kasan_unpoison_pages() on the leading whole page(s) of vmalloc()
allocations, leaving only the trailing sub-page remainder (if any) to
kasan_unpoison().

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 4dfbcf7c6937..6d1ed2e98c5e 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -314,6 +314,8 @@ void *__kasan_unpoison_vmalloc(const void *start, unsig=
ned long size,
 				kasan_vmalloc_flags_t flags)
 {
 	bool init =3D flags & KASAN_VMALLOC_INIT;
+	unsigned long nr_pages;
+	const void *pos;
 	u8 tag;
=20
 	/*
@@ -353,14 +355,19 @@ void *__kasan_unpoison_vmalloc(const void *start, uns=
igned long size,
 	start =3D set_tag(start, tag);
=20
 	/* Unpoison and initialize memory up to size. */
-	kasan_unpoison(start, size, init);
+	size =3D round_up(size, KASAN_GRANULE_SIZE);
+	nr_pages =3D size >> PAGE_SHIFT;
+	kasan_unpoison_pages(start, nr_pages, init);
+	pos =3D start + (nr_pages << PAGE_SHIFT);
+	size &=3D ~PAGE_MASK;
+	kasan_unpoison(pos, size, init);
=20
 	/*
 	 * Explicitly poison and initialize the in-page vmalloc() redzone.
 	 * Unlike software KASAN modes, hardware tag-based KASAN doesn't
 	 * unpoison memory when populating shadow for vmalloc() space.
 	 */
-	poison_page_redzone(start + size, init);
+	poison_page_redzone(pos + size, init);
=20
 	/*
 	 * Set per-page tag flags to allow accessing physical memory for the

--=20
2.56.1.987.g2ec0ab4260-goog

