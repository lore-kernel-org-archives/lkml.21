Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015903;
	b=onU3AEHmiNXrV0TVFCgD5L5/mkJFw9nuLif1K0vQJ7rhc3f7GBqoBLetis6sD0OMqC8n
	 5Wt4YacLb7BpBhFEMD7lkRQcgWw7F9c46GYbxfQCLllQgrQqVWFH77eFNcKr0D/dr8iEn
	 JTxOptQNhy0UqcAK8JjZeCgtiqmsE/gkpqd0yha0tig9AXVYlMA9sHNVjKg1sxjmuh+ZL
	 taC33AoJ08RqAU/PcntnTF/yCTfsxaLahCtbVq07+vzuNT8dFxzTA2Mz7m5qU6F6dx0bE
	 EPr0KL7CeRNaen5Ht3UlDTtj/QKHBkgZcB06hNgkK2fOqX55kr1xIS0x06ebhdQDQEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=bDLvLnl8SFT+h9HrfzD/wS43bT/s9MVfpbb8UHcW1hc=;
	b=3CUvHYnpOS5rZKKBeT5XC9yN9l5IVQIDQPShqEWSJvk9/5Ls3k7jd5DvpTBDpz4FWUgQ
	 6SeNt/I93GGoXGTegbadhooxAxvGnen1GIjRl570n+MHZFY6SYwIADrcOdOXUY8TOtHNs
	 U0p2fwxzgPvFWgglz9LCAvZdYCq7uDkqh4m4Bb/ituTFm5G5XrUqizPIoVU4S4qszhje0
	 lwF5APdByUk3xTJgheccKV1l6HLgykbZcXSrgfx+mFCXIi7moBQ0uvV7lGe5BizM9oqq3
	 AH5nB6tPtIZHo7DTNtmqat+Fh2GNtHWgIjmVSyrv0RPyAYX1yvqouYm99dOMGg2vJGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UfFLcjxD;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE678606A680
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE678606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UfFLcjxD
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c525afa7494so94960166b.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015901; x=1797620701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bDLvLnl8SFT+h9HrfzD/wS43bT/s9MVfpbb8UHcW1hc=;
        b=UfFLcjxD1nMJkaAxLEZHoKlB9o+zI7cIkqUcJKrbzeakqQf4VZWi6rSgWXaF7ENSYS
         l4CVDMOcOOvVX1aVEc1bnRTDzUO9TUCw0srRPLlK8a1WlbVzHk3kZcgcg7ilwktlpfdK
         qXTfXJJu5wZV80ZD3H/SeEHUC1pgR6xEqjHcdVZhC06QiF79cIH6AKzGIIlyFCCnyRG7
         GY9INdJ/Rf7L6rCBoqELFR5NsEiwNbTNLgK6PPjV4YkN4BL45dIAROx7cjmIB9TIdJpd
         Kmf024RKEhq9RYcg6BPYaCOasFDQJrs83SCYd+AEWxK2jyK8K6sGlEqiCMvNPpwfIsPO
         2SPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015901; x=1797620701;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bDLvLnl8SFT+h9HrfzD/wS43bT/s9MVfpbb8UHcW1hc=;
        b=hKR4U0T2/l1UIO1IpytHjaBWa7Vft+SooyrMsKUxUkTohkRReuMVRiInR7xxAN0s+7
         9cuadK8rt9PQq+QUAaE5BIRgHAiN4wCCpDcQHzWbvi62XcEGnhdx/DOcMyLaezPSmwqZ
         LpIyYKIDWx8hBMQnws9ckiXv84uXLUpJ/oe+FDKSxaolgzOolm2OoRcwq3aMF+tDsdXY
         a1WQOWkIYb1OhEoNUBqay/qOVwSUniTtFeGXsjxNsy1waZmec0iLWzRev+MLDM7U9hIM
         htKBXxmiRgiYA0SUgMfLXCLJGjvyoBXwvMbsJzvdL3vl5zRiM9mN3wM6JQ40U7HjA1EK
         N0Dg==
X-Forwarded-Encrypted: i=1; AL+hErHOwszuRykMv9CWQkZ61UC+nAIKv08Vq63Fmm09IWaitpogGXQmGv7/KLcyDPfVxTUOPgSndrfjejiNwxA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpIEd8CXaHJELxdSIsRdEuAVb5RqsIaQT8nG5OTULRMtC+ql9m
	dU62EkbL6E/yBz7Qt0JImdU43/ckGnKNs2Q65saz71HVFsZGDZTfT6ePnDITHvDHm4Hq+AiuF8t
	/aQ==
X-Received: from ejdai4-n1.prod.google.com ([2002:a17:907:e144:10b0:c2d:c9e0:1b5a])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:1609:b0:c55:8fff:b92b
 with SMTP id a640c23a62f3a-c55d1170919mr306010266b.37.1797015901174; Fri, 11
 Dec 2026 11:05:01 -0800 (PST)
Date: Fri, 11 Dec 2026 20:04:54 +0100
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
Message-ID: <20261211-kasan-fix-unpoison-vmalloc-v1-2-ed7a0adbd1cd@google.com>
Subject: [PATCH 2/5] mm/vmalloc: introduce should_skip_vmalloc_kasan()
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

Extract a helper similar to should_skip_kasan_unpoison() for vmalloc.

Note that __GFP_SKIP_KASAN is 0 when !IS_ENABLED(KASAN_HW_TAGS), such
that the way skip_vmalloc_kasan is computed checks that HW_TAGS is
not disabled twice (once in kasan_hw_tags_enabled(), second in the mask)
which can be simplified to kasan_enabled() and the GFP flag check. This
future-proofs the helper for a hypothetical decoupling of KASAN_HW_TAGS
from __GFP_SKIP_KASAN.

Furthermore, as "hw_tags_enabled() && !skip_vmalloc_kasan" i.e.

  hw_tags_enabled() && !(hw_tags_enabled() && (gfp & __GFP_SKIP_KASAN))

is equivalent to

  hw_tags_enabled() && !(gfp & __GFP_SKIP_KASAN)

which expands into

  IS_ENABLED(HW_TAGS) && kasan_enabled() && !(gfp & __GFP_SKIP_KASAN)

so simplify the expression with our new helper, since it is the inverse
of those last two operands; no functional change.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/vmalloc.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index d4bac018571f..941787791d09 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4196,6 +4196,14 @@ static gfp_t vmalloc_fix_flags(gfp_t flags)
 	return flags;
 }
=20
+static inline bool should_skip_vmalloc_kasan(gfp_t flags)
+{
+	if (!kasan_enabled())
+		return true;
+
+	return flags & __GFP_SKIP_KASAN;
+}
+
 /**
  * __vmalloc_node_range - allocate virtually contiguous memory
  * @size:		  allocation size
@@ -4247,7 +4255,7 @@ void *__vmalloc_node_range_noprof(unsigned long size,=
 unsigned long align,
 	kasan_vmalloc_flags_t kasan_flags =3D KASAN_VMALLOC_NONE;
 	unsigned long original_align =3D align;
 	unsigned int shift =3D PAGE_SHIFT;
-	bool skip_vmalloc_kasan =3D kasan_hw_tags_enabled() && (gfp_mask & __GFP_=
SKIP_KASAN);
+	bool skip_vmalloc_kasan =3D should_skip_vmalloc_kasan(gfp_mask);
=20
 	if (WARN_ON_ONCE(!size))
 		return NULL;
@@ -4299,7 +4307,7 @@ void *__vmalloc_node_range_noprof(unsigned long size,=
 unsigned long align,
 	 * kasan_unpoison_vmalloc().
 	 */
 	if (pgprot_val(prot) =3D=3D pgprot_val(PAGE_KERNEL)) {
-		if (kasan_hw_tags_enabled() && !skip_vmalloc_kasan) {
+		if (IS_ENABLED(CONFIG_KASAN_HW_TAGS) && !skip_vmalloc_kasan) {
 			/*
 			 * Modify protection bits to allow tagging.
 			 * This must be done before mapping.

--=20
2.56.1.987.g2ec0ab4260-goog

