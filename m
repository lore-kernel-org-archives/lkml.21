Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140816;
	b=pU/mXRQfLqY+ntvMhJBk01UpYuLcxA2XZ/qbglO0P54gA3hxgizLrJ51VBxK+X9bTf7P
	 IJuQVe+K+IgnKhaOcSL2VMQh1D2/keoE0uWPQoEr5Xdq2DSnQO5EmkUvikr23sGRo/nuq
	 vYoFAc7hX9oGXRuovcSjFKrlKaF6JCVyUrbNTPqYkTYmrVKWisZXKmzPrSH7WLdoF2Bci
	 5d7xsGvS5KgSott4Prp3g/Lv4tWNsWfqdDmjZVPbJyHJ30xckjOQXVUBFPIwrbTOicR9u
	 6ZRcL4ASKovYm29cdYcCFvZQhAfmoqJGiF98VQxL8IacoSJMe7fv2lmFTe7Onsq+37g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ej04zkSZy1lW2/YAyIrf1scjgL+gLpBkfo/OCULtzyQ=;
	b=PWkv46kKSW+Pit6GvTCWFlfKYEJrVFbfkW7ti0jl8wQvSqwYsFulPwMbbbMYf3Pco7gF
	 dAtloISDNYpb8Npw3TwrDa04nekxZteLQ+ossHlIErqyjNK+A9b+sdhyxQxjNBwnDRbQX
	 Psu7aLD7jx7MkLTts+J2U21SFbTEylm661xK6FRZhLERJCTa7AcO3+S8Is4j84DusxY4i
	 M4ljok5tnpiYBqF/LvD+OT4eKDuEWRFCjPToT9r3e9ZHQwiJvDCZ/wsE6Oar4ismQ5Dbl
	 Qq5mpFHuQspvSvIHRoQ+IoHpgJcgnq1LpFMTY/oL184DCmUfvKYotQWoK7bmN2t1s5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M81l+zIc;
	arc=none smtp.remote-ip=209.85.208.69
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F34606A686
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77F34606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M81l+zIc
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6bbc9761891so2110171a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796140815; x=1796745615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ej04zkSZy1lW2/YAyIrf1scjgL+gLpBkfo/OCULtzyQ=;
        b=M81l+zIcDmhsDd2uimvmQOHvpWsnEpdXIkqnJiEsWawCbSDM7cDm9PCJFn4tGSNb8P
         ERgRSOHy0bxOXZdS2BIqzgNcntJMCtbWibW61SSJDnfWx99fgR84/AJ0vl6Cf9Usca17
         PptTn9jEhktAFlfwHtCxcowGREfj0WG0lNR+k35q2A21ATN4L2Q/IjUBH8FtFM2mpYkH
         JfNpLCl88lR6wRljCeDdN5qqTFrSlm0ZMZcYjlAnJsY31tykWIdDRTpIx9dKK1mGpkA/
         O06myhonAKhxhzqnUAxc4eByARHI670QPuNOAyC9IlaaYU5fkOsKzRSZWZb/Cp5GyEVl
         NuVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140815; x=1796745615;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ej04zkSZy1lW2/YAyIrf1scjgL+gLpBkfo/OCULtzyQ=;
        b=2VeElMTa+Hnxh0EsPg2OBUUjh6seRc04sI7b9/PgZdiC6JH5/1g4Vnt2YQiOg6MtR9
         1qZsNDcAumlcjAs4k9OnqyuZVbRBtbKKR45GeVUpAzGkVOK7Sag0+1RwEdUpeZfx28Xa
         KMBOtKHMESeHGqaqYtxAu6hVBZ762LfgNuaRWasehzhqitx5eNsfuJZYUOovuGs9ABYd
         Me4kQuDo9T+A0ikCv+19cSVYpLXTuOuT+WXRYMM9Gwz0Bh6jLbNN0q/4pIgmy3SEqjS/
         ekdLX9oI966+NITw+Qpg7Y54uIOztqkMv6op8+ylWnjn41Jpz4tMKBuIUjIEmlD9yFgA
         A3LQ==
X-Forwarded-Encrypted: i=1; AL+hErE6gwBepb7FSvTGQOi4nMYDsJJIh4DwIsv+i00R+nK9TNfZn4A65zEVjrqLPZFeaoGpil14KhnD3KkrVK8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ahMOiCN4xsaSPCnYY7n0mrMW/aoza69HWoJ1+Vpy+l67hCPPy
	lc1jYX0RefrpYu3pamj0+gFEtXW4CiFCgL0P+VMNG4oveFOzPiWpubgOIgNG61Hwg2JgrjI1i5R
	zhw==
X-Received: from edwy7.prod.google.com ([2002:a05:6402:1347:b0:6ba:bdfe:4b07])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:897:b0:6b8:8328:8e66
 with SMTP id 4fb4d7f45d1cf-6ba37d62a2dmr18461848a12.7.1796140814320; Tue, 01
 Dec 2026 08:00:14 -0800 (PST)
Date: Tue, 01 Dec 2026 16:59:38 +0100
In-Reply-To: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-kasan-poison-pages-v1-4-6b262a1e4c2f@google.com>
Subject: [PATCH 4/4] kasan: unpoison vmalloc with page-granularity
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Use kasan_unpoison_pages() on the leading whole page(s) of ranges that
are page-aligned, which is very common with vmalloc() allocations.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 8efe6b1f88a7..c25268b76569 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -331,6 +331,7 @@ void *__kasan_unpoison_vmalloc(const void *start, unsig=
ned long size,
 				kasan_vmalloc_flags_t flags)
 {
 	bool init =3D flags & KASAN_VMALLOC_INIT;
+	const void *pos;
 	u8 tag;
=20
 	if (!kasan_vmalloc_enabled()) {
@@ -374,16 +375,26 @@ void *__kasan_unpoison_vmalloc(const void *start, uns=
igned long size,
=20
 	tag =3D (flags & KASAN_VMALLOC_KEEP_TAG) ? get_tag(start) : kasan_random_=
tag();
 	start =3D set_tag(start, tag);
+	pos =3D start;
=20
 	/* Unpoison and initialize memory up to size. */
-	kasan_unpoison(start, size, init);
+	if (PAGE_ALIGNED(pos)) {
+		unsigned long nr_pages;
+
+		size =3D round_up(size, KASAN_GRANULE_SIZE);
+		nr_pages =3D size >> PAGE_SHIFT;
+		kasan_unpoison_pages(pos, nr_pages, init);
+		pos +=3D nr_pages << PAGE_SHIFT;
+		size &=3D ~PAGE_MASK;
+	}
+	kasan_unpoison(pos, size, init);
=20
 	/*
 	 * Explicitly poison and initialize the in-page vmalloc() redzone.
 	 * Unlike software KASAN modes, hardware tag-based KASAN doesn't
 	 * unpoison memory when populating shadow for vmalloc() space.
 	 */
-	poison_redzone(start + size, init);
+	poison_redzone(pos + size, init);
=20
 	/*
 	 * Set per-page tag flags to allow accessing physical memory for the

--=20
2.56.1.839.g22a8290db9-goog

