Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276986;
	b=NJ19jUtbHs4AUZbPuWpjdb4pAwueJBcA+6O6ZFD9+SvQX9G7HkVgMUiuXqS+ISqvWoUc
	 cG/X3+6M2WHw03OJUiQ89Rotz9fg6G+UekYR57txjAs+qluWIG4hxoK8zW0WK/5JsvVOB
	 WxFTiu0iX5E3lMZ0zWjwDgpTVBT5ADlbTOx76Myzvi6V48SZLbUuBrPMG/JFhQwdH8i+H
	 18nIqZvFYRFSaGtRf/r7PTfQUGc/e6iAFEbvj9o1Wxh5e7K5nBtb7z9N6UxVLqOBYCDaj
	 tTeEy/ML2dgMUaoHzN2fTwBz0Z5j58UFOXqNUnVc2ZhGE3Fs0wYLFnUtcwHVlPOajYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R+kPIQQFkwRB7f8VEXj9CFPgNdkfPkABH+illACYKik=;
	b=47RCRgenYxMZo8YYVnEDRM4C3XAUBF/525xwUSBIFbqGbaCKAhy5ibzn72CifGEojpFc
	 6mS0P45Y8reo+z7li1RATaAXuOcVK2QC9LDUuK8Mx1HtuY0XG3UDIXvuTot78q/ARpDId
	 i9c/9eHfb+SU2NhbeAUrbNj5/VYfch62KIL8Ctjj1S3vVe37cK3bIdVndoPgxvg3mffrV
	 S3rRm722i9Pe2FDNMdzXfizm57Ki45svh058pSKerw1DF+mku8/wnmnBgkt+0yLPYk0bj
	 Pxv9FOr1zC7AvM8PfbKjFfAJs5bBiSa+HdNn1ss8Kc4zuOvuawoWls7mjGpqyz2oBpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0OnaGbL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357A3606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0OnaGbL
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8643070b8d8so673857a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:36:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276985; cv=none;
        d=google.com; s=arc-20260327;
        b=I7zcLZmvKz+Xdo7Yc0gRC/fhzE7C+wUtkaiXEo6SXWaH7MPr2Su0yfPH9AKQRXisDp
         htgxV7A6t06EaukjXTbi0tXKnoW3G5tiVwnrRYx7X4tfkvfJt5VKX7AAqaTRvsqn4dcx
         FpvNSkx9Pd4cQhTyb8383o5f0pA9vbvuWFTj2GVdu/jahAB1gTAaNBIuTmMXGCnMqS6m
         IF7XTFtaV+s8VYc7AjYzAZTwxgaSaT/TXJFeRZqUcmfXKRdSUlLTM5alpmMGDz753syh
         DYz4nEtA4TZBlDE7F3x9Y4SpFDtAsQ4Wwr+u2YsueSicbRmyAygpCxqwmr7b+q8XtpnY
         Q1Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=R+kPIQQFkwRB7f8VEXj9CFPgNdkfPkABH+illACYKik=;
        fh=zT9PoOlJkrpettMWEuYlECE6tq3FIvc/piBvL2oi+Bg=;
        b=JQWo2v3CM1G/4eD7GEyKZuE+hSPFaoIgReoILfnfMBLSaqvzrldtZOmU6fUAufI3ux
         ekUI0E+Lh8hJ5bDCsj79dc29cbuGD2n/TX39cQaxF2kdmWG2KI38IuANeG7fHrnSFEs8
         BjaOLCGdpPPF39olGjvsksI6CQ3N4xBw27OUWf0mcKXRdVp0o8zM7juyLn5H4vEwHpLI
         VVFUeuwUWyxvlwmsXZX8jYex1GYZ4D3w4fem5g8wOEZD9ASRu24KNf6CmYqNj5F352RA
         ZCSiNzKUkSDELU4EMs3cFlpbP3oeDqOeSd3pAWNiQ+6C3gFEDxj8clp/+wo8xOzxGcyy
         5IaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276985; x=1797881785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R+kPIQQFkwRB7f8VEXj9CFPgNdkfPkABH+illACYKik=;
        b=j0OnaGbLyek54CW5X9uPO1lG1/527rMP4rL81BFfH5yXLPypzdo0alxHmKiiy+xSvd
         KK75JPuaQGsS0gzWMrVRjnPM2sD47iFQmILQrXWhUIUFKdlTTaC+qsToR2pKSjrPI7L/
         Wf8P4iFT0IkqcTj5wgfLDL+Rp3JcMa+gnDV69TBHG1NG7kyz5ul9A4+6EIUczTZw92Y4
         ozCDQoi8GhyA3cDIg1hX1f579gHZNiSMxBeN/geLJ5/QUqJ4AA8YfM6tMFNtrlgdOxCa
         eLGYTyJQbbqiqnq2Kp0LFx7YeVW+mwzL7x/YuML/HFSeV/6j5BEA5VefZVO8G3S/M++A
         u85w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276985; x=1797881785;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R+kPIQQFkwRB7f8VEXj9CFPgNdkfPkABH+illACYKik=;
        b=LJ3UkrBi2S3fYgiZqZ0VPzOzCXTgfar6F5odZUQHGoV6alal+TZ7YozXCqj5qXmNXr
         T5lTs5hsET9dBTy3FVVKb0h0102Am7dKP1v7lAaOPJRvTuYnNba3AqA7QMOw+J9KGlnx
         wgxlLZievMkJjSZdTqkeV0Imcu/WZZEco20IA4fub6PhyhGeEHy+3Cm8YEnQHUHFgpw0
         eCa2kxwYJQD8xKrT4VN1m6HuJO6AsnXKd7j0u+0gFGsjftqPzS33UeUMExBZZ+fj+BZq
         sXT2QNQIQdAalWojp/JTN7+qFDtC+dKID22Qo+Qf3o6wIiUEl9WmjEFG4ApJsZBbH2YV
         6QXQ==
X-Forwarded-Encrypted: i=1; AL+hErH+JLE4B0DNHyX3zQ1DBk2SovQfzc1QEH/Lnu3Fcb4eBLedwFSf1IfjnygcC4nmAAA6LU2jpigxL2Wv+HY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dlShBgdGFaMtZ2s53ePheI/1Un5dl/VfsTUW0OFH0yVYJxcKk
	D5C5uLKSSpZSvx8ltlhWNYvNUkw2NSyFndp1wepAHjenVGvenAJPNyqcTfomPGn49y7RmY6Q2A9
	QNqF28+T2N/kMhzNeSgSE8BRrFCtoNZs=
X-Gm-Gg: AZFdTZcUwJb3hD40l0s6Pqr79ekv8GoSn682psiIGHu+etIx9wGqsvZwX0NQkkhxhuU
	SNqCcLtvknAnLzzQU80rGqxQ5d+aC2zZS3fIKecjYNvX1KYklj9RFGorwpEO0BnYCpgSKnHVzYH
	uRG7CRvpKrNbEaFoXqXOr2MaPNqZS6EoBbJJkS0jvp/8DQRGqK2UyqsKJehbK1MTBLwceVKxqWe
	VBcYIlUKv74OziGwe7nNdfpIf/cuQrnV/4UOPdHmoYbSGoMW6hkCeFKcUg1rW2NLrTw8OGuel3u
	0YEL7Fyk18xBlUZzXs4zDT2fHglxYjFeQc2gZwSYAI7w2pCyYtIFC6R4NvDI4EFTIi6dL1tgjE2
	jC1PdWhzCQTj9n5IWGPk3b6888iw+3yAMeUgRTMw48HAdMciJHVre++6L
X-Received: by 2002:a4a:d667:0:b0:71a:ef18:ef3 with SMTP id
 006d021491bc7-71c5b1142ecmr10269566eaf.0.1797276985058; Mon, 14 Dec 2026
 11:36:25 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 11:36:23 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211-kasan-poison-pages-v2-2-8f41913b6705@google.com>
References: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com> <20261211-kasan-poison-pages-v2-2-8f41913b6705@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:36:23 -0800
X-Gm-Features: Aa3M54o8v_CzWAGnZz1AJxmj79QpxLGzk0WoYEA4vJ882s7Vbs75xQ8PLLPF8SE
Message-ID: <CAPAsAGyvbT0H2FuKG1atfNxiW2nHAET+YRcnSP_rv+sDrCGBGw@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] kasan: add page-granularity (un)poison helpers
To: =?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Harry Yoo <harry@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

"Pierre-Cl=C3=A9ment Tosi" <ptosi@google.com> writes:

> Multiple KASAN callers deal with whole-page ranges, which they pass
> directly into the byte-granularity kasan_[un]poison() API. However,
> certain KASAN implementations such as MTE (HW_TAGS on arm64) already
> provide optimized page-granularity routines, for tagged user memory.
>
> Therefore, introduce a KASAN abstraction for such arch APIs, which are
> expected to perform better (purpose-built & I-cache resident if user MTE
> is active) and lead to more compact KASAN code by replacing the inlined
> arch_set_mem_tag_range() and its unnecessary head/tail handling code.
>
> Fall back to the byte-granularity API if this API isn't supported. For
> now, that includes arm64 but a future change will switch it over.
>
> Convert whole-page users to the new API, slightly improving readability.
>
> Note that npages=3D=3D0 is short-circuited since there's nothing to do,
> permitting arch_set_mem_tag_pages() to directly wrap arch routines that
> assume a non-zero page count.
>

Instead of adding a second set of helpers and converting the callers one
by one, couldn't the HW_TAGS kasan_poison()/kasan_unpoison() do this on
their own? For a range of a page or more:

  1. tag the part up to the first page boundary the way we do now,
  2. pass the whole pages to arch_set_mem_tag_pages(),
  3. tag what is left.

Something like this:

---
diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index a848eb2f9910..9700feb2147f 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -282,6 +282,28 @@ void __init kasan_init_hw_tags(void)
 		str_on_off(kasan_flag_write_only));
 }

+/*
+ * Tag the part up to the first page boundary, then the whole pages, then
+ * what is left. A step that has nothing to do tags nothing.
+ */
+void kasan_set_mem_tag(void *addr, size_t size, u8 tag, bool init)
+{
+	size_t head =3D min(size, offset_in_page(-(unsigned long)addr));
+	unsigned long nr_pages;
+
+	hw_set_mem_tag_range(addr, head, tag, init);
+	addr +=3D head;
+	size -=3D head;
+
+	nr_pages =3D size >> PAGE_SHIFT;
+	if (nr_pages) {
+		hw_set_mem_tag_pages(addr, nr_pages, tag, init);
+		addr +=3D nr_pages << PAGE_SHIFT;
+	}
+
+	hw_set_mem_tag_range(addr, offset_in_page(size), tag, init);
+}
+
 #ifdef CONFIG_KASAN_VMALLOC

 static void unpoison_vmalloc_pages(const void *addr, u8 tag)
diff --git a/mm/kasan/kasan.h b/mm/kasan/kasan.h
index 43d608899544..f1fbc8b346e1 100644
--- a/mm/kasan/kasan.h
+++ b/mm/kasan/kasan.h
@@ -470,6 +470,17 @@ static inline const void
*arch_kasan_set_tag(const void *addr, u8 tag)
 #define hw_set_mem_tag_range(addr, size, tag, init) \
 			arch_set_mem_tag_range((addr), (size), (tag), (init))

+/*
+ * An architecture may provide a faster routine for tagging whole pages:
+ * @addr is page-aligned and @npages is not zero.
+ */
+#ifndef arch_set_mem_tag_pages
+#define arch_set_mem_tag_pages(addr, npages, tag, init) \
+	arch_set_mem_tag_range((addr), (size_t)(npages) << PAGE_SHIFT, (tag), (in=
it))
+#endif
+#define hw_set_mem_tag_pages(addr, npages, tag, init) \
+			arch_set_mem_tag_pages((addr), (npages), (tag), (init))
+
 void kasan_enable_hw_tags(void);

 #else /* CONFIG_KASAN_HW_TAGS */
@@ -508,6 +519,8 @@ static inline u8 kasan_random_tag(void) { return 0; }

 #ifdef CONFIG_KASAN_HW_TAGS

+void kasan_set_mem_tag(void *addr, size_t size, u8 tag, bool init);
+
 static inline void kasan_poison(const void *addr, size_t size, u8
value, bool init)
 {
 	if (WARN_ON((unsigned long)addr & KASAN_GRANULE_MASK))
@@ -515,7 +528,7 @@ static inline void kasan_poison(const void *addr,
size_t size, u8 value, bool in
 	if (WARN_ON(size & KASAN_GRANULE_MASK))
 		return;

-	hw_set_mem_tag_range(kasan_reset_tag(addr), size, value, init);
+	kasan_set_mem_tag(kasan_reset_tag(addr), size, value, init);
 }

 static inline void kasan_unpoison(const void *addr, size_t size, bool init=
)
@@ -526,7 +539,7 @@ static inline void kasan_unpoison(const void
*addr, size_t size, bool init)
 		return;
 	size =3D round_up(size, KASAN_GRANULE_SIZE);

-	hw_set_mem_tag_range(kasan_reset_tag(addr), size, tag, init);
+	kasan_set_mem_tag(kasan_reset_tag(addr), size, tag, init);
 }

 static inline bool kasan_byte_accessible(const void *addr)
