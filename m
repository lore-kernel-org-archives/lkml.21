Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001711;
	b=hEekwxWKF0PUvVbc8kiArWJTNZlzgx+3g26Le82A+/rL3UPN9OtzymsK23dvk2+DslyM
	 JQobTQM1AkDl1s+qtT8tiqiQ5vbtwVYUxXzi/jJDKuUU1cMgsP9WIlk/BbdMGEjan8E/V
	 2JRrYk4AGBT9d8/8kafHKlAFrTyDB9K76rgPzISGFO3o8wBwrZ6vWzc+/r/j6GZkwY0SA
	 XcCuDTlobAwEHnRuuGY9Irq0I4QA2OecZAjRw25BJ1mEXsZPEt4WTacqdDILktQnljwSu
	 /YPuUm7/Moq5RvTFhugMZb/3nNEP6Cx2KGvCx6875oxgQG2Fji6nV/N1aa92fHl9TXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
	b=ovwcgRjREA7MpQkAQd8tzC36YauUgDTurBmaX5yy9cGiOqIeYIKjyKFQlwLS8M+5UCJF
	 D3wVXdH1u/FC6uy5ryw6yNWrV238hUNx5AaCz0I0d2LcayNP//AxItPFBdzSvroT0SZ5A
	 XxI7VM8TbakwlMgWAHTxWnQM3rv2l20WnqARjoP3hVxHdyW2PYp2NirB2Aqa08iuUKqqk
	 iDzaDBYy61yvUxj6mY108SjMLigfag+rJrtINT/EsMJT5jbcyeSwyUO1MxVs0zn41Wok/
	 7mpio08SlMznz5aGfje3rA5nEHW+xTOvN7iR/6QZG15/gK0Exaz89NvoUgUiaCm+vCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MkAlORkP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42295606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42295606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MkAlORkP
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1049004c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:08:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001709; cv=none;
        d=google.com; s=arc-20260327;
        b=NYlvDjcFWMkXhZbtc/hLCwvX1SA+1TaHb6qHZQaZZsXpzOEyua/F7KrFfZag2L9OMg
         neMJRawfFK22HO2E/KeT+I27hSWIPZ4aWtyKzSo8VSwc+SyqIIwPaU7CQwy5wbNqCuFo
         ZOImKD0AgvgBNA3EPig/mJ0DWgz8K7ZS4xj3t3ZMtbTJX56gLiNnTE9w4GiUH9dml3S+
         Mnx0VnkpkvO+9R32ajJ1Qyi1PyxCHjLd4p5M6qwy47xz7Co142Ip052J0jSTaHyf58i7
         9vs7gSnxwsW/RMBwNPZkP8AABIWeLxTzr74Oq7nhOQSctdJEzgHOP7cj49NJjW5ofShr
         0jJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
        fh=dcfWqHzi10FVDTvc15+8R1xNDOOiZX1P2qTUJV6WIoI=;
        b=RqQNEx9vJILcKxbFixuzQFx/a74e0Jl9/e+d7lRHC/mlyMuRpCVga9LO3JZOT5DW1g
         bbB4kWE7eDBGJHAEoDNu+vtkFxStC5JjyMzJJMJMo08vndCtgDkawD4PvrWx1GObj/H7
         vpKAQa2DtAIkRs6Brajki+YS9cwCfAMawTgU3pY0Xl7KMAEbQujAS4zxldehtqnGUTxk
         B1EdZI9Pf+G64z6NCDt1zqGZGGRosmLcI/tSeG8ZKy0M+tugrgb8g6kqlx7IFnxJAbCU
         YDAUJwGJV6z9HwKHPQirkk9z+Sp8tzOBlpDmtZzqlTTEBdg+CkD9WXenj7DqyCom3mxe
         hbjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797001709; x=1797606509; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
        b=MkAlORkPoKmDZ4C51K/oURutDv8F/v/7/bSFioSvgaWwlBjzbpaFFEUO42jyYbp9bF
         AFxU/CFzdTduIMI77djpwsNcFCY9cQuacUOR8DIPskAsa9XiwPxcVvcmqtS4insQrZXs
         twIGDPvQ2St+570z6jhCYgEE0vH0NzZ/sMmj2Prqz7wao9wD+peuGzsMk7UJZQtptZSm
         eEw3bZ/H9Uv7uEmuK5AfRQjWanMu93OJGPeEmAVbSb8D6wnlwfK9/dEuMWwtGA8SitJl
         TKo2aysODf4RBMRurVa3PdcyzB7P19TFyq58oh+taFGThdCZ5lBGpmeVYbgMlokTnxNc
         xtZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001709; x=1797606509;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
        b=krgG1zQm8C9tk9suf5MVyFkGjWYhX+PaPmM/A5/FGrMy9SjlPHZg1NKWaFn3+q4v4b
         FasHrGGgGJLCqfYjC6PXjPlgDr6MbJok8yDaLlpteFd/Y9/+B5g70kU3NkUSzIUSw80S
         M+8ZLyHpBhAmaVe/5NRryvVkvSSnkdIULP6LoxVyjILksZjfJWhm2tWi+VXYmFKkkbHl
         GSnWuLuC4zl5Vcs3TGGlfeWXoePzDn7S9r7Z24GLzO9aYTjM2YbhZWOlBLDxHdESSm87
         +SAafJyYhDESon51KLQ4Ic3TvJAG0GXrtqPx9Fd46w/jAeM9UGme5WaBFoAPhbYC43OZ
         Eujw==
X-Forwarded-Encrypted: i=1; AL+hErFEA3VU4kX2KRPI6r+ygt/cvavyTmy6t2Tv7pBh55pkpu5xzmm5Yf8q3c3ubwmynAMtAOZqlAcF/hPaYPo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jO6Rt3jHGDoNuxDg8ro3hn/btEm4QPwEYWJiiQ5pmiOjKPWIs
	tQBNAAyyzl9+Yo6PWhzeVxoxuEbBkvntXbwWz4HtA/lPsZ8Vylgc2vIAq7ISVpL9fAwi+8Si5rE
	6XBm3Bnr0U1j2Sie4Gi7BmqqiibkEl93UETEKyxPU
X-Gm-Gg: AZFdTZet/pix03uNEj0UOWU3PH1CdPDi7+E1/yxOIMSSaLHI172nDieIDxWH/XH/P+z
	nmlJjSW+qbvbSllrsU11G6HjrZB/oItGFcVOQzET6mEuNGleXhox9qm8cfF7N+i+0jbmhtYGkVh
	yOaEJ/X0TKySNFDvcl4rJrHhaDrg+v/xA03+GwwwbcSM9et8B6HMQ5xEZ607eHE8KIii+hK8Txr
	DwP7IofE+E4siEa7to13A/gOOUXXHLjOAYWT1wwYXQzMIJwXC6nVskYW9mCFuNoOak1OWQM++RM
	+O2DL0jfy/PxSC+Gyj55Lc5tI7mTAkGvfqCJ76Gv6xvbzFdFzDYmobWVE4l1SfwL0NoMZVwdTS2
	yslcVgIGHD0QaH4RrTTWePtiwBgzVkbWv7LJnrBrXSQz9fFKvPjwVraEJ5YhHmfI0lppQ07Au5X
	RcRUhPWTIb2jAnWg==
X-Received: by 2002:a05:701b:424f:20b0:189:d6bf:7eaa with SMTP id
 a92af1059eb24-1b614ea1e45mr2595603c88.16.1797001708596; Fri, 11 Dec 2026
 07:08:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-8-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-8-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 16:07:51 +0100
X-Gm-Features: Aa3M54rZ_1OoxIk9tHfX8pE5_d8JKnLLWeVFzYDyfsWKTtI8JLoBKj5QoEkCVfQ
Message-ID: <CAG_fn=Waaf+z=CRWn_PRMtFEWzLBLX74qCq=ZXeCYsXPgP=g9w@mail.gmail.com>
Subject: Re: [PATCH v3 7/7] kmsan: fix metadata loss during HugeTLB struct
 page reinitialization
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
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 19, 2026 at 8:01=E2=80=AFAM Muchun Song <songmuchun@bytedance.c=
om> wrote:
>
> KMSAN stores each page's shadow and origin pointers in struct page.
> Boot-time gigantic HugeTLB pages are reinitialized after
> kmsan_init_shadow() installs these pointers, dropping the mappings and
> leaving the allocated metadata pages unreachable.
>
> Move the pointers to page_ext, whose boot-time storage is available
> before kmsan_init_shadow() and survives struct page reinitialization.
> Use the inline unchecked lookup under notrace preemption so metadata
> lookup cannot recurse through instrumented hooks.
>
> This shrinks struct page from 80 to 64 bytes on x86-64 KMSAN builds,
> making its size a power of two and allowing HugeTLB Vmemmap Optimization
> with KMSAN.

I haven't managed to reproduce it yet, but enabling HVO might break KMSAN.
KMSAN assumes that every block returned by alloc_pages(order) has
contiguous shadow and origin: kmsan_alloc_page() only looks up
metadata for the first page and memsets PAGE_SIZE << order bytes from
there.

HVO frees memblock-allocated boot vmemmap pages into the buddy
allocator via free_reserved_page(). Their metadata comes from
kmsan_init_alloc_meta_for_range() and is separate from the metadata of
neighboring free memory, so if those pages merge across a
memblock-reserved/free boundary into a higher-order block, a
subsequent high-order allocation can overwrite unrelated memory past
the end of shadow/origin.

Can you please keep HVO disabled under CONFIG_KMSAN (e.g.
!IS_ENABLED(CONFIG_KMSAN) in vmemmap-optimization.h or "depends on
!KMSAN" in Kconfig), and drop the HVO sentence from the changelog and
cover letter? Making KMSAN and HVO play together can be done as a
separate series.

>
> Fixes: fde1c4ecf916 ("mm: hugetlb: skip initialization of gigantic tail s=
truct pages if freed by HVO")

Will this work if other patches in the series do not have the Fixes: tag?


> diff --git a/Documentation/dev-tools/kmsan.rst b/Documentation/dev-tools/=
kmsan.rst
> index 0dc668b183f6..5330d21d141d 100644
> --- a/Documentation/dev-tools/kmsan.rst
> +++ b/Documentation/dev-tools/kmsan.rst
> @@ -376,13 +376,11 @@ Metadata allocation
>
>  There are several places in the kernel for which the metadata is stored.
>
> -1. Each ``struct page`` instance contains two pointers to its shadow and
> -origin pages::
> +1. Each page frame has a corresponding ``struct page_metadata`` entry co=
ntaining
> +two pointers to its shadow and origin pages::

Please mention somewhere that page_metadata is stored in page_ext.


>         unsigned long *_pp =3D (void *)page;
>
> -        /* Check that struct page is either 56, 64, 72, 80, 88 or 96 byt=
es */
> +       /* Check that struct page is either 56, 64, 72 or 80 bytes */

Nit: Should this go to the patch description?


> +struct page_ext_operations kmsan_ops =3D {
> +       .size   =3D sizeof(struct page_metadata),
> +       .need   =3D need_page_metadata,
> +};

Nit: perhaps name it page_kmsan_ops to match other page_ext clients?
