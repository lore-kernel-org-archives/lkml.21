Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236933;
	b=uQ3oM9QSSxTOFi1Z5jKJHeTc4ADjA3cH3rtsTamdarBtZCbiTQ8wqNf6pGUTGI12+QpG
	 7VCLzMMATatH7afqQpJyUDIJs0WFoCLe7PCYRgujKWwgP+6kKUNfqcXZAZC/J0ezrQDaX
	 /X29PlDnR4A5QbzqzQszSPC2y2ofrR8+IjPM2vgRst1agJeNWnGvXZednwNcDr97XjDdU
	 FUoMvaf1/VGZQkAFe0YbNtKEaH99uMSizy/p6h3hLwEPbDtS2VIpU5xndQVk3R0in4RfC
	 /TUklxDdaz4UR98DsyyvSMf4+vskyB6f2DlHDkccgPWZEUG6F/EFkc9JwypCumhGA2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236933;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+J+QX8IZ4oStfaGSfWpAu22M2pPXhRwJiTxE0hxeLJ4=;
	b=hvYK2Isg56LB8nDAnIpuSaSsZ8hufk16Bi7lQpt90T7sN2VKaVc2ZIBRrbVd+NniIZ4E
	 fxD/LvYhrZaKrIV0zltEVZ10k24+LoXPtAhKXBZTIlZZbsr5u6+NqB7red7Juf/dUPd+6
	 vOZ1M66jOjgfQrbznWVCShbw2raZJ/rG3HOkMQrx3FfdenVkAQSh/E4fIXWAdQJ4rkndj
	 IvzzQ5yzKkpnexVzAFLIfuMG0haXLdS8ESf4UhutGX1fx0C0Ws1+i5rXjfn9SkDt8f/YY
	 qBUM0NWfIQkaZUn7unHTFOyW94H42waLzQlEgrvFFweTRAbk3vTtwdbCk6ANUSvzppw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZGaBj3P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7615E606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZGaBj3P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1856D1F01565
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236933;
	bh=+J+QX8IZ4oStfaGSfWpAu22M2pPXhRwJiTxE0hxeLJ4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mZGaBj3PylT+0/fdQoIUuAB8wssUTUW2jiTBDhsKG95q5a9myZ0Gf7zkbbxpONHZG
	 bg2CDgtbQwhOGjmY/AM/3aRM7+Vdc8sjlldVtvSXNWnhoJSa57mutCClQxtaR6NLOb
	 RXhsK2IPqNBDlqElU6WiVck2yMpy52MT7ZABfWETNPEaLPUpaTeTqckOg9MugNMgtk
	 GmQhu4beVHfDqLwlrrJ8dZPhGhPyzzNkEbdcbj3Gg3E6AWx5UPdI5gNLI54B4WfQw1
	 31RC+5MVu6bX87MBnMfctEaz9zw2kiUsSq7GHurMvPyUM3wgIdvXApVGjsbjzNgQ1F
	 A+vXF7YrY0O+w==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f20b304c0so274708585a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:28:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEt4o8MS1QV+NVrqWiLRUNCoKhVDemVYRKMr3m1m+z8NYbLV36yQi6I0UOCOblk41ayqlCND7e5OUYeyr4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CesHBLRrBBBNQ10BhYgmCVEscXQ+V94M38Og0a9dUBZgv2pQQ
	dPyq2JmzfoBq0Dq1EJAzIanCCCuYjhaopO/P1mAirkXZ6PxuyrS92qMew3wysfZu6zzpHVe3ssx
	Aru2c2pxCxgD6gJSeTK+YdDe3nma9yWs=
X-Received: by 2002:a05:620a:1492:b0:94b:989:bde2 with SMTP id
 af79cd13be357-94b0989d009mr736019385a.31.1797236932473; Mon, 14 Dec 2026
 00:28:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <20261211072047.1868714-5-chenhongfeng0212@gmail.com>
In-Reply-To: <20261211072047.1868714-5-chenhongfeng0212@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 14 Dec 2026 16:28:41 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xkDibJciQpSkkwhQ=FGj=rRdZKWjzWz_O_0bcSMFEP6g@mail.gmail.com>
X-Gm-Features: Aa3M54pdJzHu51iBcs4Bw03HTdTXDJPElXjY1NmGKzPHnZJIGag05MIBZFqC1D4
Message-ID: <CAGsJ_4xkDibJciQpSkkwhQ=FGj=rRdZKWjzWz_O_0bcSMFEP6g@mail.gmail.com>
Subject: Re: [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Jens Axboe <axboe@kernel.dk>, Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Yosry Ahmed <yosry@kernel.org>, Wenchao Hao <haowenchao@xiaomi.com>, 
	Wenchao Hao <haowenchao22@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:21=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> From: Hongfeng Chen <hongfengchen@xiaomi.com>
>
> swap_range_free() calls arch_swap_invalidate_page() for each slot.  On
> arm64 with MTE, each call takes xa_lock and walks mte_pages from the
> root.
>
> Replace it with arch_swap_invalidate_range(), called once per range.
> arm64 erases the tags of the range in one walk under one xa_lock hold.
> A single slot keeps using mte_invalidate_tags().
>
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> ---
>  arch/arm64/include/asm/mte.h     |  1 +
>  arch/arm64/include/asm/pgtable.h |  9 +++++++--
>  arch/arm64/mm/mteswap.c          | 15 +++++++++++++++
>  include/linux/pgtable.h          |  3 ++-
>  mm/swapfile.c                    |  6 +-----
>  5 files changed, 26 insertions(+), 8 deletions(-)

This patch is fairly self-contained. I'd strongly suggest moving it to
the beginning of the series to avoid unnecessary churn when revising
the preceding patches.

>
> diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
> index ff3d78329be0..7bfd248ca100 100644
> --- a/arch/arm64/include/asm/mte.h
> +++ b/arch/arm64/include/asm/mte.h
> @@ -26,6 +26,7 @@ unsigned long mte_copy_tags_to_user(void __user *to, vo=
id *from,
>  void mte_save_page_tags(const void *page_addr, void *tag_storage);
>  void mte_restore_page_tags(void *page_addr, const void *tag_storage);
>  void mte_invalidate_tags(int type, pgoff_t offset);
> +void mte_invalidate_tags_range(int type, pgoff_t offset, unsigned int nr=
);
>  void mte_invalidate_tags_area(int type);
>  void *mte_allocate_tag_storage(void);
>  void mte_free_tag_storage(char *storage);
> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pg=
table.h
> index ce51c1b9be22..34a940e96287 100644
> --- a/arch/arm64/include/asm/pgtable.h
> +++ b/arch/arm64/include/asm/pgtable.h
> @@ -1498,10 +1498,15 @@ static inline pmd_t pmdp_establish(struct vm_area=
_struct *vma,
>  extern int arch_prepare_to_swap(struct folio *folio);
>
>  #define __HAVE_ARCH_SWAP_INVALIDATE
> -static inline void arch_swap_invalidate_page(int type, pgoff_t offset)
> +static inline void arch_swap_invalidate_range(int type, pgoff_t offset,
> +                                             unsigned int nr)
>  {
> -       if (system_supports_mte())
> +       if (!system_supports_mte())
> +               return;
> +       if (nr =3D=3D 1)
>                 mte_invalidate_tags(type, offset);
> +       else
> +               mte_invalidate_tags_range(type, offset, nr);
>  }

Could we drop this if/else and treat nr =3D=3D 1 just like any other
value of nr? I don't see a compelling reason to special-case it.

I'd also suggest simply renaming arch_swap_invalidate_page() to
arch_swap_invalidate_pages() and adding an nr argument.

>
>  static inline void arch_swap_invalidate_area(int type)
> diff --git a/arch/arm64/mm/mteswap.c b/arch/arm64/mm/mteswap.c
> index f64202b69309..3a7294d17cd2 100644
> --- a/arch/arm64/mm/mteswap.c
> +++ b/arch/arm64/mm/mteswap.c
> @@ -63,6 +63,21 @@ void mte_invalidate_tags(int type, pgoff_t offset)
>         mte_free_tag_storage(tags);
>  }
>
> +void mte_invalidate_tags_range(int type, pgoff_t offset, unsigned int nr=
)
> +{
> +       swp_entry_t entry =3D swp_entry(type, offset);
> +       void *tags;
> +
> +       XA_STATE(xa_state, &mte_pages, entry.val);
> +
> +       xa_lock(&mte_pages);
> +       xas_for_each(&xa_state, tags, entry.val + nr - 1) {
> +               xas_store(&xa_state, NULL);
> +               mte_free_tag_storage(tags);

The original implementation frees the tag storage outside xa_lock.

Could we batch the removals under xa_lock and defer freeing the tag
storage until after dropping the lock?

> +       }
> +       xa_unlock(&mte_pages);
> +}

Rather than introducing mte_invalidate_tags_range(), I'd suggest
extending the existing mte_invalidate_tags() with an nr argument.
The name is already plural, so it naturally accommodates multiple
entries.

We have plenty of similar APIs in MM, for example:

    void __swap_cluster_free_entries(struct swap_info_struct *si,
                                     struct swap_cluster_info *ci,
                                     unsigned int ci_start,
                                     unsigned int nr_pages);

    static __always_inline void __folio_add_rmap(struct folio *folio,
                    struct page *page, int nr_pages,
                    struct vm_area_struct *vma,
                    enum pgtable_level level);

We don't maintain separate implementations for nr =3D=3D 1 and nr > 1
in these cases. Unless there is a measurable performance benefit
from special-casing nr =3D=3D 1, I'd prefer a single implementation
that handles both cases.

Even if a fast path for nr =3D=3D 1 is justified, we could simply
handle it within mte_invalidate_tags() rather than introducing
a separate function.

Thanks,
Barry
