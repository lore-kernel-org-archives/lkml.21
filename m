Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796989433;
	b=sIrJe6pNK/fuXmejUrY6tx6tSZ+PBBZ4Mq5L9SzY+lAATao5xWtkRdAHJsURmVWtrGdX
	 Sd53jV8vsxLSa27CcMJQPmR7IuQHA0WkdGh7sFiT8/jlq4NnY4tSRPtFvnxVVeJxd9f+m
	 8iOuxDeKUkweaSYnG6OSz21erNmeR1p4eg7TJhMktZyUhiUzv+/LPOe0XCCpGQxDFyHFw
	 qqLwVTYxm97JAWX0qteqdvWs04Xj5m1hA8SGfgQYEphYibxJL61GfXMESpJM0uf1Uc3Zd
	 IvThbMbyny1K2p54bjIP5r1FLJ9JoA2eDXM+zKOmWc++Nezg01SkvZgUcn9HwVnba7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
	b=aAlQlqhcxtT7lTx2w7uurD1yPlNQGF+20fGpHg9puAmWOp1G84744XjLkQbqbRB5O2RW
	 vd8S8kIMgn7YB88aaoZwRQuwObiM9WXKDr209C2EaF8OvKHngt6H6/hUyQTUzzw+UyJWU
	 9VE0eeREooxdBdX84nf4bro+6bCg/3D0lAEYE5MRVFf9gxo8UBjNmz+t86SxwsG/DFOyq
	 C7mcmKa6FuF9JwMvewmqrRjS9lGbUJt1MvxSDQ7tqTy8Ut8eMsJX4XVbGmrDdKo0qD/px
	 BoaZ4uUgGoo6kVnqqSxvaZsVoMuBTPyE78zlJkLTewDH0Yq68KO9C0+zxlA5cSkQ3ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ap6HSJNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A727D606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A727D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ap6HSJNt
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so1128961c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:43:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989432; cv=none;
        d=google.com; s=arc-20260327;
        b=h0voFrlcUyp7hIYLa1osPb5gtShlPqLWfV92gulXyQzrdB3tXKJ9gr+J1k5tK4VCxq
         +A6sPDOpKjYqtLZmDG3O5ASAYw79B7JF/uBFAPSqzLGap7srmG4yBH5x+hw7Ly/a9yMT
         jon/h8B3wPoxp/1jYJyxLzzkmg85RWLITf7aK42owQnr6PQCXPQBjtQ6INc42ujVdIzH
         nq1jeneSFoynjhNBJXPkqK5hpK7TfzfpD6lagyzCxj3NhrrqE6YzH0gX/jnuw23QWCmF
         HytRKuGWv9F7SfZ6RRsGbWZuFwuJt2GBLdOk191Y0WKlAsmXzgXYuD451Fv9ctgiqRS+
         gs+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
        fh=TkZhIfzTYllmaffpllTxMpe07gDZk3uGW9okVIvikak=;
        b=ZcQu+JaG0O2AFjerAddc56u1L5ofkB12WJ33WqyKY1S/ddk5pqoWD0W2zrHXs793MM
         nlW7umFQETidhhiOCAyDW01lseOhuxMMLR/NuBDwrYNnTbc7MpaaanHj7YO/urAr+75s
         +Rl+fvr+PSLk2n+K+rwXxKT+tUxSPy81d8ZlkXvw0Y63ExNwqGOQGXcyavGoU4XT/g8o
         I+69QRcdGxaXl3ZNwAX66h6lQroapen7sd4Rxl9zW50Zu1O52HyQPK2T916r5HwZ0wEM
         JqsXXXimHeJhRiR7KxGf9WZi8RJRmmvfis5w95mmkWeauRvScARd0TA/lUH2XA+5FvCD
         ah1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796989432; x=1797594232; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
        b=Ap6HSJNtlxzytiZYBshkfClN8Vi+yahEcjU7lCprc90uDOHAyxua5TDxqJ4O4n9iDs
         HifWyrLRFhBAn9nATKldNqoGmwux8JU5jsqt2P6vWHZqG0T769Crdso1nc3OK5kEXSn1
         txR9+/71BJ+ed6z6cMnIit9K4UkXZfY3hktbI3y7YswXo/9eIHhxN1DCSwlo4BsAPdfP
         jMHM8ehmDhcH4vfRUryUTqay/TOgrU5T38Jai1cbnkPDYPXLQWaAiMYvxN/MiGDFpsRa
         IoAt3cPBj6QCwxOajXgL1fc78ab+9EZftCNsho21+YnxkQH/ePJaMqgQzIDXF8c5xOzr
         nv7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989432; x=1797594232;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
        b=eAlMjUypJ8sG5gfNiWDZCBsARKPyl18tR40o3DCIXH+zMjs6QkK2Rr36anMQj+0P4i
         DOsTGpkBCB1324ng/N7vuEnYwntWkyA+LTGAie36ObwDYuR2SUvMAMFsWR+SV2GOt8kc
         HVWe87XFFdVP+ZsVpqMoC7z+oOsEYVXIwd7ITYxGUNLElEtHqJkWT6P1Wig9M/n5yY/1
         FTV49lJbBtGwS3PbS9E8VlfDPhu/FwPxceos2W1sVN/BnQ/pV63GHSp43+ax6LxuEgrp
         dKESen21gghTHmCFnITXHy6Hrr40Jb8RM1s7kX3rOpUByLAUF4g/5iDPiGrbdtVxZtm3
         u1rw==
X-Forwarded-Encrypted: i=1; AL+hErFfOqC4mmnSyNY8H/eNSiJUTONquxc+ZjQisu7yM90QrYXGv2PFoI1AgBePOSntZEam+vxEJlkIQCctx84=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dtrwu1mKnnrmokOX65Bnj9OpKiG6GggbmULkSeuPlXKTirh17
	bSTEkcQF2mH3ZxZRplba5iKcTCcPhnEXdMwAIoohBrSj6hpdfa3Pf3ZAiZtgK2FKHeXt7S67GIL
	Q/8GEnq2/LdDTSVFPYCHLuvzTy2yW2qhxRA7oQzLo
X-Gm-Gg: AZFdTZeFQqBnmc9IM+kvyjuoNS1gBKalJngjmMwWOXAdhHiLNZQMGUK4Nv5K2YTp3IQ
	B4tkCMHhr+xc6n21VLSsfvHm52O3m4mPd+cLFAj4xS9Av5bCgqiCVhhSXvNJRuBkc7V7XicTnow
	jv+OkPpmsXXGXINnstPZau/iRxAFmdyB/3MRFVibcJ3mZWbhsfZL4aM6B2yfrzAQDI9hJN/aMw6
	SlRVc2IY/voTllmm5AItp881DCfe2a3MQ3zbHgkqKKujd2DWlpeHSwY59kPuuL09n5jko+xCnmr
	UTDkNN7pbQ1kvJLVL08EygMNbwt6JqMg68XFzcqixLYiUIsXkwiSccUr9UjIgdlvopusgjUFZYz
	2BhPOc4wYgXx3WNSI+lBvCAuACESUJdRWJ2Ixzmjpjf+fbvclnBLF7pyY4DXphrtVRnNeP1U1ge
	2cm4qaR7B3L1Gn9qaJonIiy1cuL0LZ2yQubQ==
X-Received: by 2002:a05:701b:2903:b0:144:eaa7:2763 with SMTP id
 a92af1059eb24-1b614db9501mr2063564c88.16.1796989430967; Fri, 11 Dec 2026
 03:43:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-2-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-2-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 12:43:14 +0100
X-Gm-Features: Aa3M54pdyqWe3u9mW3OADFyMfS2-mHoUSRciKgBR3HdZhkvAoKZVYVA3rQC-t0o
Message-ID: <CAG_fn=Wu1Z9OzzNQM8EkvkZvkLSrmGt6HSaGjiFgy5G_z5kkVA@mail.gmail.com>
Subject: Re: [PATCH v3 1/7] kmsan: encapsulate per-page metadata access
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, 
	David Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Muchun Song <muchun.song@linux.dev>, Joerg Roedel <joerg.roedel@amd.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Pranjal Shrivastava <praan@google.com>, 
	Ketan <ketan.kishore@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>, 
	Sang-Heon Jeon <ekffu200098@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sashiko <sashiko-bot@kernel.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

> No functional change is intended.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Alexander Potapenko <glider@google.com>
(feel free to only fix the nits if you respin a v4)

>
> +static __always_inline
> +struct shadow_origin_ptr __kmsan_get_metadata(void *address, unsigned int mask)

Nit: Can this be named kmsan_internal_get_metadata() instead?

> +{
> +       struct shadow_origin_ptr ret = {};
> +       struct page_metadata meta;
> +       struct page *page;
> +       u64 addr = (u64)address;
> +       u64 origin_addr = ALIGN_DOWN(addr, KMSAN_ORIGIN_SIZE);
> +
> +       if (kmsan_internal_is_vmalloc_addr(address) ||
> +           kmsan_internal_is_module_addr(address)) {
> +               if (mask & KMSAN_META_MASK_SHADOW)
> +                       ret.shadow = (void *)vmalloc_meta(address, KMSAN_META_SHADOW);
> +               if (mask & KMSAN_META_MASK_ORIGIN)
> +                       ret.origin = (void *)vmalloc_meta((void *)origin_addr,
> +                                                         KMSAN_META_ORIGIN);
> +               return ret;
> +       }
> +
> +       if (mask & KMSAN_META_MASK_SHADOW) {
> +               ret.shadow = arch_kmsan_get_meta_or_null(address, KMSAN_META_SHADOW);
> +               if (!ret.shadow)
> +                       goto lookup_page;

Nit: Can you please add a comment here that we assume
arch_kmsan_get_meta_or_null() always returns either both shadow and
origin or neither?

Alex
