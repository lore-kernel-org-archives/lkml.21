Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332453;
	b=vq38M9EagU9hm+d6zfTCzSjuK88oMy3+fn3eHxB2mVbwEHpY68wy9nNvzKJ6AWRIG0Wl
	 9mvVPL4FRSUad7/80RD1udu8QZXGIXSNASI9Mjpdl1t+VKUVPG8tcIdKfhSudnkLGH1Ol
	 dRnq3BnQifYKLvDkYi0gfKOhC7BFRA8X/Pe3KY7fMWTjx2jomd6E+miG+PXHaZIqzOFQV
	 SqiDWGUD5c0+H0Zp62MiQwtyh83vBgGiN5WADUeWUBBFrmMcATgNmlzAEa2v3oYR++Qew
	 nHsAAPEgkHJpp7l8i+ER9xaVeFuj0PO38Xuke9FSpHbld1uX4sFxe1LyJrDcaJGkoYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Mec3srOZaL9JncxUlL1mT5GjToRy9j2DPw7LBlMIBc0=;
	b=FJugQs2meNY7WbP9OUDg4b75+PR6K2AB0muozl3eYkdantSHsn11e8yVKJ6POuzfU8NY
	 5BZSGHJCql58fb4v1wHJFGskrzDR7uSurOEdrEfC67vlGQp5kJhGnwRtvCOLuiQ6Nx1bc
	 b64X69yiKd9oOmDF7FVDLJdAizNst5tWINVEpmPTgxp1npFSiUE50ZKr9vdN22s1lFAm9
	 OXvHfyVuTZiYs6CS7zYQK2wNWcfNJHWIkADrUklYp7HN5vXL6DUJSflW/d0pQXi+m04EN
	 fIAtBQpvtheEkWc4zjzjwJ4vlzd1C9s6yQI9oRLyWFTFX0Ic3Gs1THkaQeMkl7a4pZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="n4fl/csy";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52057606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52057606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n4fl/csy
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so990149c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:00:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332452; cv=none;
        d=google.com; s=arc-20260327;
        b=NWprcPjc53ghgvYr+IBr5sqdgeWt+DXtLwNtCpvScS/b4FXuU0bObnqw0Msb5nGtZx
         9OzgJIkDzMLtcpzm6QP57FLPdF/D8sFCrcAxYzw0JHb656s0pLDbBttTYlc+/JXkec1k
         sWNflJotE5gue4jK+5iOfPj8c3cgQ1Fw5SN6kMUwbzdgH+pE9pZk7mGoCSnZeKMKs+4k
         glHs8oxZ6So6jW1f26PIQtEokuYkkRdOtoq7XXSwf+Ete8Ha2qZyRNLyi/7hfypD7Nsv
         xZBMCU9Y/SP5goHx35PqneQy9S1dON72PgvVFtTkJNZ4kgAnMyzW/YO821WqMxF91Sgm
         m3Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mec3srOZaL9JncxUlL1mT5GjToRy9j2DPw7LBlMIBc0=;
        fh=RvhXi1bIpwIfCdu+F8pyyJ4itBqBIUJhXYgn4bZo8UQ=;
        b=UoMgDwj+PuOTaiy0Ib8LaZN+AA9j5hGgW1LUl/KLJ+PswR5F0GOg0cT24yTupePOyW
         MR7Kye3GYnq6wh6BhLBYVw7LAs1TDnRNJNtlCS9ws8wkdYA8fSVKsZZ+xDiIdiUb9/w7
         OcJFa/qrxPXx9+RMrRB7isYmn7jHx23U6RkOBRJCVk7lTM9wt1uNp5aiLT1BgiW9/VCj
         E/lvvhu8dtjM2NMgK3M30BgbFtBBJCgRmPmuoWuR3w4DVnXiSOHXiboeJk8LrakFwnup
         ru42rguXAm+tA+3AE8FjhNBDCxdcb3FhYyXbp08/Wg8Slima46IPXr6SDvroH2tEaE4P
         v0+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797332452; x=1797937252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mec3srOZaL9JncxUlL1mT5GjToRy9j2DPw7LBlMIBc0=;
        b=n4fl/csyu9gf8gdZ87R8pdvHgl7+7a22vOQbOYUidlp7lcgn6Vct+nrqZbarwKRlVa
         MpzW4bpn5MKGo13UYM07kTX+EOtd5326A9pemnD7mDc7aTstgIPENRLgtLmTLHSGI41V
         CoDwrJ73H2yoM/N1stz4/J2Y4vnw9pym+W1TPSuiOd8sNheQkTqbt4tkXbIMVNus/dNc
         3bpOQZPdblmxV7JRlEijbVj+IeA2SqmFaNUs9v5RvTJCOLQVQQXSicV6ApHMvFmKzU4+
         Dt7fWiWSK2+7VVTvjbvRlNW2rc7SbKUn8gLfsnLRLxZ/sVNw1+4tjpLB9LDuXnECUsxp
         rBOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332452; x=1797937252;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mec3srOZaL9JncxUlL1mT5GjToRy9j2DPw7LBlMIBc0=;
        b=2y2USb55BHLKbfLvvmQL+BCoYrxOg/Y9BwB8B/8yvyQksWn6HakN6my/J+/fjngOUJ
         gMdGc7JPrnxav3qCyooJSkCpEW/ARzCHSFI5b+65HEP7Hnzs7k30wiXHB7fAW5WMxNvn
         jLv/l8BF9A1MvUcShi4HIlHlb1o1xm3WamPcVPZf4fZgKn4jjv2gBr5OLU7PKONRuola
         NJWnNiEqSGJ28h4a6RGAverm62C9SSH5kuRl0f3o0d6VCH5qJazxtXJLk+a0meDyVHRg
         v/Iav6QSSJJMO1FYCJ2L46VMp/K+NVXPW3A+kp0dJLG9XIFz5fAZRgYmSf4NDi6pKYXk
         u/WQ==
X-Forwarded-Encrypted: i=1; AL+hErEgRV9Lk4zFvqwPPo6BNBggygNg4XH1OXLPsKVo3Uo5NLXLMBbmdNAtlPrm64bthGlVYZnnEwHKLGwn7Ns=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SjtG/+jSCJGGgSiAMmIpQ5JwdpZJyXu6+Gmgd/8RyaajXt3Vj
	ntk/c1R/8NMAJh8JJ1YzFB08bD8yIisKr6PwKa2d5+gjG+o6nGXlAuLvG9mFizIzX+7bsQblfCO
	4dcXgALPSfWIYvl/sIiRaNra/w4hvXUY+AZRmFBvE
X-Gm-Gg: AZFdTZen0cm2xuqgPI4KvVhhBC7bqfrhwFfySXvMJZ2Nfkigfx6mG8mxsH/PTs5HyiR
	9kQcDxdDIUbkIJsIEEvB+QqhIsgyuiPxjnKqeJ0eCL2DpTEPFY+PYQUKeP3jEQd/nriAzw7Ro0o
	djs9b30+yGQ4gfKEkXuXav7uS+ORcdd3WFnFHAo5pS1OI1Rcni/0TnSVUSSksxGqOj+7hQ51AhY
	rnq1NbGGlpi/vad5PjnSmYMUkenHvxG3lrXEQro30QWjg8QQjrqVSL6NteCP3yKhOlaJlMKvIlh
	cJWS4K4fFOLC3tX8l+lZt91HYfjzC0+FRlz7DV3BCRVzqB8LneVpi/lH4Rz4HCcvk9tSz9P4aOa
	5gioAettamfi+WqgRinQv1HFYB9cCM2rNZdRl+VALgR6ptswDaP0X30HUQ9i5evG6bh+VxBYaPl
	hAd5ItmRJ3e6sGcw9KD0mhHekcxlSiw3rtuw==
X-Received: by 2002:a05:7022:b199:10b0:14a:d8fe:3390 with SMTP id
 a92af1059eb24-1b783c0a287mr1536133c88.32.1797332451354; Tue, 15 Dec 2026
 03:00:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213103641.857677-1-songmuchun@bytedance.com>
In-Reply-To: <20261213103641.857677-1-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 15 Dec 2026 12:00:14 +0100
X-Gm-Features: Aa3M54qt4ktS8n6_1itS2bYUf-_Bs2LQ5opLuuRAD2Johxd0wAJMdWBjrk6SxOI
Message-ID: <CAG_fn=W2jvo=bsdmSE5gzvQHHwd0MkQxB9zVrda382uW4mhTiw@mail.gmail.com>
Subject: Re: [PATCH] mm/page_ext: skip kmemleak tracking for early sections
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, muchun.song@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 11:36=E2=80=AFAM Muchun Song <songmuchun@bytedance.=
com> wrote:
>
> Boot-time SPARSEMEM page extensions are allocated from memblock before
> kmemleak_init().  memblock_alloc_try_nid() with MEMBLOCK_ALLOC_ACCESSIBLE
> registers each allocation with kmemleak, taking one entry from the static
> mem_pool (16000 entries by default).  One allocation is made per memory
> section, so a machine with about 2 TiB of RAM exhausts the pool and
> disables kmemleak permanently.
>
> Allocate these sections with MEMBLOCK_ALLOC_NOLEAKTRACE, matching
> memmap_alloc() in mm/mm_init.c, and drop the now unnecessary
> kmemleak_free_part_phys() from free_page_ext().  kmemleak_not_leak() is
> only needed for vmalloc-backed sections, because section->page_ext
> stores an offset pointer that kmemleak cannot associate with the
> allocation.
>
> Fixes: e662086a66a1 ("mm/page_ext: allocate page extensions early for SPA=
RSEMEM")
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
