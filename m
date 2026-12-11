Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796996788;
	b=XbMM4EhxUX11rqsI7SsPJrehUV2tJQpNDjNYEZYc4T9cEGs+uIFthWhyP7f9/SEAqh3X
	 FaTvJmnNUZqc8aJ4ZMCaYGa1QTIFk5D/GaxSBZaLXxOT0342oo4RIEc1VpYFsYYGEg4JY
	 P+4cnN9/u2RnzAmVNPBjhs7rsKK/Ch6ms+SMzir6kBjuFpAG7JZO7mNJeRKI8zYpv8kDr
	 ssYwhtkr5SgXyEYtx07E71YWHRrJamIrcxrlMkyWCOAqisq1HRkjbJBnAdtqh7+MESDne
	 Y/ALLvo58uTaWItSRjsCJjiG8Y/POc+RAGw5D+N3gK4rJEH+P3VkFwhQqq1m3kTY05Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
	b=v0BIumGwRw0NwM7g6RKJT+iqNmL0bjmAktIk4TWNL/9InJoCMgzdo87XhlAu1OgXYarl
	 FFRXbQyy89MlJ4Zs63lWTO6l4YdrXEC3V+byqupr2S31ofoX+4jY/cbMULij6dRta6k/Q
	 mdp6UMztTnabwTspQQH6cbc1R2EVZUO29q/m4g12F0y08YPiyuFBkpGJfQ2MrraiR4jE+
	 2zygAg7bYxMeh1+wmR8wIitYEsMo4xkm6Gwxh+dTUAAiBXuA/9mOS69BgBltJoon4D9UT
	 2WLewRv0Dlfco5YhavD1FW2IRSD2XKifsr14rmXixIPLk2ObwNjHuXkn5CaPbhwXmEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LDWuyCWQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC15606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC15606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LDWuyCWQ
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1983851c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:46:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796996787; cv=none;
        d=google.com; s=arc-20260327;
        b=fb1hgrGdeg/5MG1d5QgAJwvn44KJpwg/9L9uvnJeBrMXKxrcROJXiznzK9lC64xDFI
         8MSKzdx5LwZrZGPbMkjTm7wIM5k9OdNlW4p+utLvr3YHQyHJ2RLeinYh46uDOcejF6hw
         tIOwdPzii+xPg4NXUJSfuT/Zo4sHVDdffxSzi7EtpwaCf4v5G8vo6o0V2RrQ7vGrilDG
         DLVE1RvweS6uCo5X2htVYHvP+feGgMX5/d0OESKxXyJEI4fDMuNZnpdzUsnRdh7unzBZ
         fC9XfHeIQ5tfv/Y2taZzjhEUURr8t7pgHl6qsxF7ZUr/n8fUeaksXeq7YL4/bIeWYzR7
         aKmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
        fh=p6w3o2N3xotyLrzO5oWmdOyxzEyOWJCzUzDaslobTCs=;
        b=MxH0zblx/34oYjutyzh1JlOFplcUMQlrXExxSEgA6StAwUQXXQ7rfd0NiN/9Doab2z
         f+ohj4c7LSiH/KY4w1FapZGrexbfdOhld57J0MG4MjZiURQT0JqhL9C1ZhfexJiip76/
         5PShQ6kS5yW/j2a8RKXBKDQFr05epMY4hsFxnZfv2SxxTxEa4Ju5LrAZiHkdvb3p5uQO
         iuCPgsGVaDkpLigX/FHax7l1QI3YO7JqtleOaBr4NKwBXb3wPMjkYhsGRwbJqe4ZSwZb
         Wob/ZG1DdEnWBmb9yA+aNn1Lor59Zk5lKdM2xvQJw5/pRD62pm9neEtRSZFeQ6fKSEJi
         jlZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796996787; x=1797601587; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
        b=LDWuyCWQcyhYIyU1Jz4x8BF7xLYEE24ceCibIVQaNVmd5cqWmPp+RaVwiUkBqIL6f7
         uR0ub49rUb+TnzOo7Y672UwCpiUPXYvB6kux1OUyrcnL10WqbkqYqXm8+Nq51tvciNaA
         kkSyimFCKY9ALUUBrprPlKA4pYee5diKr6y+OyF9XrhU4MSDLJa6ce0SnQl52TPaA5M9
         aQ18PJE6RpFZoWiBCksR9UyJY1K2/HOgdscZ/Pq2/9xuM7UMmrVh8WCi4gGZMD0hv1P2
         f6Ma1HlcruOfVMZIrOOwCOXwkrlrUEUKdl106KlioGkMlMdVZo/gDnZrgtOmgR97NU+5
         wC/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996787; x=1797601587;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
        b=Tu7wg97ifi2On/L8ceEhailIf580j1+ISdJKSoZmUWrJExf2+IZKBTaT+7PnecMy1A
         2uKF0lj13qc5zE6JpXZXt6lSiM7VEqKFi6Cml9G6ye3GmSgATksGENxbKJI0qpf8ulTm
         AflJfomYjUSmsaKrpO9u5R5WG6QZvEgLjrTiEtOuSDD7z7ck4tDPP+J8Onkb9/ggWQBQ
         0hF7gC0kJs03JZhIIblQyF+0Rtc0uHjfG4uvTrQ39prfhftqty9m3fEA5ZaLPjoXsDP/
         6PPM+VPZr8ohOjXtCK/MnJ75vwNHbxC1Us7eVtWwWXQ4TRR5sAppI2kxX65p2D6hWZiB
         F3Xg==
X-Forwarded-Encrypted: i=1; AL+hErGLIwa/gfacJN+S1ujV8hXC0+R1qHCEnWwj0rKiL5xyaS0YoakNu219YmzI8/OCCVEAkydWP9YrK3LmBok=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gESZrjvjHVPnyoGg4L3SAJzZxoFub4hMXM7uYjeZmEuG8Jbz5
	WBdCoK2xWjYQ3OcLO5vmjewyxZgVfSX4LQ9YVz7frR2VH2T7d30mHMnZprAs98uh1RJ2WratY5s
	gwjRg4J5MDSPbv2Wz+X0Bgy805XHLOt0JSxqJhVWK
X-Gm-Gg: AZFdTZfgFJVg6mSudIUu6GwvTZMkewjios/x0V0R59FJBHJvToGS/IdWgGP0QVM87uM
	lcYPM5snBeBlASUylB6jrztr7gZuwe7M6uRePvKu0PHZObTaIWgcC0EtGR8u8IDD/5Rb5Gu3hQU
	QBqTyq8Rx0KRkqCsoaVvNMBTgJSHtargseoRVQKpqj4wWg2jSnofQU4aj+moiZZOR3wS4Yn8Wef
	kti69bUlJPDs0jM/oqU1rtvco58QZCiwlMgHkcDbqXBPw8KXGbrumhiyiR6KI35PPCmwCdtCbVL
	JSzDGGlc7AxnesyhkP/KhLRg79HYOl0orIzuUSMCKMIitOIpUkNL/L6VV5V+v4f8oFIAtoqlyZI
	Idc0CHuTkMJxqfKVPEsuM6+NCO/ucTJmQu05PrOU8tiGr8tCVVQEqX6xw8Cfr0sDQzcpMVs3XaS
	g5zloj4vJz68fl
X-Received: by 2002:a05:7022:5f07:b0:1b5:b9a4:803a with SMTP id
 a92af1059eb24-1b614de58b2mr2060042c88.26.1796996785958; Fri, 11 Dec 2026
 05:46:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-6-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-6-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 14:45:48 +0100
X-Gm-Features: Aa3M54ps5wK_ZCXcahpJFlbo3pbRkjC_CyNthRpN7C7HVWc2HnQMeIEgm1HCyHE
Message-ID: <CAG_fn=XB=yx4R_Jj5b+MCWjpZUCizRddGKKo9wa2wGj9g58W7Q@mail.gmail.com>
Subject: Re: [PATCH v3 5/7] mm/page_ext: allocate page extensions early for SPARSEMEM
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

> --- a/mm/mm_init.c
> +++ b/mm/mm_init.c
> @@ -2705,10 +2705,6 @@ void __init mm_core_init(void)
>         build_all_zonelists(NULL);
>         page_alloc_init_cpuhp();
>         alloc_tag_sec_init();
> -       /*
> -        * page_ext requires contiguous pages,
> -        * bigger than MAX_PAGE_ORDER unless SPARSEMEM.
> -        */
We probably need a comment here noting that page_ext_alloc() must run
before kmsan_init_shadow() and memblock_free_all()
Otherwise KMSAN will silently lose per-page metadata if someone
reorders this later.

This patch also obsoletes some comments:
https://elixir.bootlin.com/linux/v7.3.4/source/mm/page_ext.c#L55
(boot-time SPARSEMEM page_ext is now allocated early, before
memblock_free_all())
https://elixir.bootlin.com/linux/v7.3.4/source/include/linux/page_ext.h#L14
(@offset is now computed in page_ext_alloc())
https://elixir.bootlin.com/linux/v7.3.4/source/mm/mm_init.c#L2683
(page_ext_init() no longer allocates tables via vmalloc)


>
> -static void *__meminit alloc_page_ext(size_t size, int nid)
> +static __ref void *alloc_page_ext(size_t size, int nid)
>  {
>         void *addr;
>
> +       if (!slab_is_available()) {
> +               addr = memblock_alloc_try_nid(size, PAGE_SIZE, __pa(MAX_DMA_ADDRESS),
> +                                             MEMBLOCK_ALLOC_ACCESSIBLE, nid);

This now runs before kmemleak_init(), so MEMBLOCK_ALLOC_ACCESSIBLE
calls kmemleak_alloc_phys() for every 128 MiB section and takes an
entry from kmemleak's static mem_pool (default 16000 entries).

On a machine with ~2 TiB of RAM, that is enough to exhaust the pool
and disable kmemleak permanently.
I think we should use MEMBLOCK_ALLOC_NOLEAKTRACE here (matching
memmap_alloc() in mm/mm_init.c) and drop kmemleak_free_part_phys() in
free_page_ext().


> +               if (addr)
> +                       memmap_boot_pages_add(DIV_ROUND_UP(size, PAGE_SIZE));
> +               return addr;
> +       }
> +
>         addr = vzalloc_node(size, nid);
>         if (addr)
>                 memmap_pages_add(DIV_ROUND_UP(size, PAGE_SIZE));
> @@ -309,7 +305,7 @@ static int __meminit init_section_page_ext(unsigned long pfn, int nid)
>         if (section->page_ext)
>                 return 0;
>
> -       table_size = page_ext_size * PAGES_PER_SECTION;
> +       table_size = PAGE_ALIGN(page_ext_size * PAGES_PER_SECTION);
>         base = alloc_page_ext(table_size, nid);

We are unconditionally calling kmemleak_not_leak(base) right below.
If we go with MEMBLOCK_ALLOC_NOLEAKTRACE above, we won't need it for
`base` allocated in alloc_page_ext() on the memblock_alloc_try_nid()
path - only on the vzalloc_node() path.
