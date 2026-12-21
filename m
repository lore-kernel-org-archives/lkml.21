Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883331;
	b=PdOJCAFdoPXQWACgcsugHNUi3Z6CDLKE9Gcye8WuicoVcm1tGVXtdngADppSW/UHItp0
	 /kxgyYd/7BqMw2Wp2vQVMnXnIo1bySM0qkDPAHlXgp6RXIc4mN94Zh335aYylf2fPL3mJ
	 ARDe4gpR4jpOTLt7ocIMyLSHeQ2t9WeXyDs8tw0VBZr6+mnkVa0X5Z3u95HyMJWRthZc+
	 y8MOtKQpXV5CSidb/iO39NULj2vYQ0Huw0ZJh9/FBYtVECE6G/b+0M/oZR5+NAe/H9Dz5
	 0S7LNjNXJqzKz6gilcV6ZdajYcPI/HblkCBvRtOh2B3u08dZ+B1HvlGT6/B/gIToqNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883331;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=CcpGtkSOIM0ggOOJ4gl+i24Is1Hie3xVV+39mB/JRj0=;
	b=hZr1nkjyipPKuH9qQhoDtSukqrLE/oHiUVNxWRHzkNHYBI+oNwpXK4LWjwCi4rbSjzHV
	 jZJK2FaIdrt8uynoszAQRiwwaZgLPfwoaHiYNl2caFYQ2I+vCxYzwy2/NR7OTH5t8wnUy
	 1MIAFVUcYpVLA+C6tNw6PJh/VJbHM35aSsvHCP7vOyYk/vkHRtFtS7C+lZaIuAmq2ovUB
	 OCUUMGVYDwKklKiOQ3xySJcWvm1KdVRMItSrX3rcQzDxTOAZ1daejq4ff/fq9YZDiKtOp
	 BcuTAJUrf0fa3cbnmmc3/kmZJCyX5DSt/9PrUTFUKiOe1MdD/icTGoI0DUM4AyR8u1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLjaBD4Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D85606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLjaBD4Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA3A21F000DE
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883331;
	bh=CcpGtkSOIM0ggOOJ4gl+i24Is1Hie3xVV+39mB/JRj0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SLjaBD4ZUUeEvKqfclAswwXoEFBphvqB6YVN07GyDQjlJP2Dg2MDERUC3tLtujn1e
	 TiquhVs/7BCVZLThmiaaHbmp4y1X+u17PHlduf7AQDxEzaRL7BN52cK9DWy8IblZAj
	 GcIrPlYB8fSXb76rMrKfe1/KY3IBOp+7lXNxROpD9jc4O5nkFNQBH8enD+n9RCZ6Ei
	 Nz0hQNr1G/0Rn/6M+StPYCGfqCC5g5LWbodpSP4Ml86FLZhlaKN8WJ+rCVoijin3Cj
	 Ozzi3XxjK3zDm9GbfOwyzr62M6d6uCP3IxODLyEF5BNFFA7rIMLcrysEW+Rap4xb4/
	 U58q9wulZxKPw==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5552e47aa3so20115766b.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:02:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFb0nSpXJV0idaBBQpnL321oaTB2xAoQtJF9eriPeHi6qVTixO96h3J7tnfZVC8QWtsaLhlQ2dCePfkRT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuIy2xJ6Eh3KxGBIxMpRsD3yP5S656NYoabHerLukIz7EGArA9
	OtnnzfOjnRIRspDkWWLUOrUIOdgCZPQZDJ96nFFloWovOWz0nMJLkUgIo0x9tZdFtqAnGGlU8eB
	cQGYfuQOVtKV647tW5xCk94a93bGJjbg=
X-Received: by 2002:a17:907:86a5:b0:c55:bfd9:921a with SMTP id
 a640c23a62f3a-c599c693ab6mr538321366b.9.1797883329707; Mon, 21 Dec 2026
 12:02:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com> <20261221064238.7333-5-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261221064238.7333-5-kanchanapsridhar2026@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 21 Dec 2026 12:01:57 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMYN3JKwxx2CgiBQ7w+ctUsN-kXUXDkPU7Peab6AiaAtg@mail.gmail.com>
X-Gm-Features: Aa3M54oMQrfBz9VhnxBFvCuKUBFyLWR57yXz9JzMbeDgUzZAFThZGLU6h-olYq8
Message-ID: <CAO9r8zMYN3JKwxx2CgiBQ7w+ctUsN-kXUXDkPU7Peab6AiaAtg@mail.gmail.com>
Subject: Re: [PATCH v8 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org
Content-Type: text/plain; charset="UTF-8"

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index f077e59a339f..13bbbaf5b75f 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -6348,16 +6348,22 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
>  }
>
>  /**
> - * obj_cgroup_charge_zswap - charge compression backend memory
> + * obj_cgroup_charge_zswap_many - bulk charge compression backend memory
> + *                                from compressing a batch of pages.
>   * @objcg: the object cgroup
> - * @size: size of compressed object
> + * @size: total compressed length of a batch of compressed objects
> + * @nr_pages: # of pages that were compressed to store in zswap
> + * @nr_incomp_pages: # of incompressible pages to store in zswap
>   *
>   * This forces the charge after obj_cgroup_may_zswap() allowed
>   * compression and storage in zswap for this cgroup to go ahead.
>   */
> -void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
> +void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
> +                                 u8 nr_pages, u8 nr_incomp_pages)
>  {
> +       unsigned int nr_whole_pages;
>         struct mem_cgroup *memcg;
> +       size_t rem;
>
>         if (!cgroup_subsys_on_dfl(memory_cgrp_subsys))
>                 return;
> @@ -6367,16 +6373,26 @@ void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
>
>         VM_WARN_ON_ONCE(!(current->flags & PF_MEMALLOC));
>
> -       /* PF_MEMALLOC context, charging must succeed */
> -       if (obj_cgroup_charge(objcg, GFP_KERNEL, size))
> +       /*
> +        * PF_MEMALLOC context, charging must succeed. Charge whole pages
> +        * directly and pass only the sub-page remainder to obj_cgroup_charge()
> +        * to preserve the per-CPU obj_stock byte cache (which is u16-bounded
> +        * on 64KiB base-page kernels).
> +        */
> +       nr_whole_pages = size >> PAGE_SHIFT;
> +       rem = size & (PAGE_SIZE - 1);
> +       if (nr_whole_pages &&
> +           obj_cgroup_charge_pages(objcg, GFP_KERNEL, nr_whole_pages))
> +               VM_WARN_ON_ONCE(1);
> +       if (rem && obj_cgroup_charge(objcg, GFP_KERNEL, rem))
>                 VM_WARN_ON_ONCE(1);

This is something that should probably be handled within
obj_cgroup_charge(), and perhaps have it depend on the u16-bound
directly.
