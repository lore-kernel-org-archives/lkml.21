Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263519;
	b=xqPHVpx5s6IIkuFmjqUOyQk2GRbFvmY+NNDcLDyvYKDao5WaZR+qJe8ZWXQ72wWYDUbo
	 gVn/mlxrQyTxcUKw/FxvwbPzLLbQASXhdtTHHLSYfCFxJi7zd22C0fOGJq5u3olA6yhXw
	 AEx46sKm8WYOVvwX6HEyQJNPFCiJ6uINS0pNbEasYq7x9jyEXoJAL/vmqPOQLMfde/mYZ
	 fYIbiMYW000dBfkqnFP1sT3nJxUPTbrFISDLhisKPkiWLaJEe3d3FghNlSN4x18VPxpSa
	 p+V1iBk5kc7gk7JN8cWCfqNLIxaNovYc3JFuUwirVhI4a9LBsAvpQNM5KocHqYugA8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263519;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dBtO4Ul0YukoOBd1YQRAkgnlXs51o3saICMRsq+539w=;
	b=PrhzU84B+PVUMffTHFGTTx4loRpKy7lVOmCPzPgSE7n4//qmodArlYV65EpYXCrKPYD3
	 69K2WDG8njzgRQSn9Gt2hUmOuRptqgbFtxCEn9H93P0SbAHeoJNSAuDcWWbTE5RIIDmsp
	 Yj8kfRuvO0YrfOeJG17fWSxMnVbz3SMm8FRkRQqqzBdHeGAwNjlQVJlRhQ49GVs4ahNZp
	 vBfr6FCpymFoGwycZJg4sm5nuFZgGmyYFGDP+U03eC3ACjBFg05QBrjxDU/jUI7TmmrFJ
	 ztxP/O4EeGfKco1/qN33DRvl1vSrjWMkr4k3URbhB7U/4f+F+IUKoxmIgL4ZCLVIs2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYNyPvpm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E87606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYNyPvpm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8BDB1F01569
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263518;
	bh=dBtO4Ul0YukoOBd1YQRAkgnlXs51o3saICMRsq+539w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fYNyPvpmBKGzNOIOdAbCho0Gt6A1BBkjEjtsZhLRZvqZZl2HRu3quLJouvP0m4t8r
	 8+5hkS96CTdgphNR2M3o3VJ1UQ/KIYI+6vJLYel6+AQMKJYvA3G+up5nmYgJ4ooY5o
	 pu/D0fUBaXtae5fR/as1IYBdTOS/ncbx8dIX+NDcpbgBxU3hDdYwXFLLP0neGjAyBa
	 2p0aBxsLjt/x8G5ywewxsmgQ0zRC6rMrfJfJGg57HF6YxpcpOll1sntkXcQwNVQ09r
	 /NTM7YNqLp1qbF33kxMU5a991n/xd/mMjxSZ6AhEpdEZYfQ085q88OlOUy6RTwwpjX
	 ldVMSqfpYGafg==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55d67e5a29so528276766b.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:51:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFzCKkXyolWszj4ypuy0fLb+9pZL1TlGlNfqu6eISi4wryyrW8gtEQD9nOrWu5FQLHm/44n3FmqaQjVL58=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCXWxpKuNf5cCk9acdaFcC78/GAPnL6z9lQco9sLLCOqTSO65k
	KXhrZO2VHtsXZObJ/R3atGuIgHhpFtCJaaOdS9FdsKgm38EMn62pIRRaeCftxk7R4mXiP1JDac7
	08dlFuzdZoXwZsXll5qxkWxd9uKaQdOs=
X-Received: by 2002:a17:907:7293:b0:c55:7bd0:6418 with SMTP id
 a640c23a62f3a-c55edb0e2e6mr541562466b.22.1797263517654; Mon, 14 Dec 2026
 07:51:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-zswap-pools-xa-irq-v3-1-ae34b0074e4f@gmail.com>
In-Reply-To: <20261213-zswap-pools-xa-irq-v3-1-ae34b0074e4f@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 14 Dec 2026 07:51:45 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPop5S72P5oz1dtBB91bHadxcnY8Un2Dfq02pqkEg1GHQ@mail.gmail.com>
X-Gm-Features: Aa3M54rXBieIn7mGv1m9a5kUrGR4DS-ap4eZFWZJJgBZo6Cj1Jpta6LUw512rbg
Message-ID: <CAO9r8zPop5S72P5oz1dtBB91bHadxcnY8Un2Dfq02pqkEg1GHQ@mail.gmail.com>
Subject: Re: [PATCH v3] mm/zswap: make zswap_pools xarray lock IRQ-safe
To: Masaharu Noguchi <nogunix@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Jianyue Wu <wujianyue000@gmail.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Kairui Song <ryncsn@gmail.com>, Shakeel Butt <shakeel.butt@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 10:13=E2=80=AFPM Masaharu Noguchi <nogunix@gmail.co=
m> wrote:
>
> zswap_pools is currently initialized with XA_FLAGS_LOCK_BH and updated
> via xa_alloc_bh() and xa_erase_bh(), assuming __zswap_pool_empty() only
> runs in softirq or process context.
>
> However, when zswap_invalidate() is invoked from __remove_mapping() ->
> __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> swap_range_free(), the caller holds swap_cluster_info::lock via
> swap_cluster_get_and_lock_irq() with hardirqs disabled.  If
> zswap_entry_free() drops the last reference to a decommissioned pool in
> this path, percpu_ref_put() invokes __zswap_pool_empty() synchronously
> with hardirqs disabled.  Calling xa_erase_bh() then invokes
> spin_unlock_bh() -> __local_bh_enable_ip(), triggering
> lockdep_assert_irqs_enabled() in kernel/softirq.c.
>
> Convert zswap_pools to XA_FLAGS_LOCK_IRQ, use xa_alloc_irq() in
> zswap_pool_create(), and use xa_lock_irqsave() / __xa_erase() /
> xa_unlock_irqrestore() in __zswap_pool_empty() so erasing preserves the
> caller's IRQ state.
>
> Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D8c0d16449ca24f4c9d82
> Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize=
 layer")
> Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>

Please do not send too many versions in close succession, especially
to just enable the changelog. It's fine to note that the changelog
needs to be updated in the next version but not send it right away.

Yeah I think it's possible for this scenario to happen, although it's
not very common to have multiple pools at runtime which is the only
way this can happen AFAICT. We can fix it as suggested in this patch
by disabling IRQs when accessing the zswap pools xarray, but I worry
about having IRQs disabled when zswap_invalidate() is called. That's a
lot of work to do with IRQs off and I am not sure if it's actually
required.

(Adding Kairui and Shakeel)

Does __remove_mapping() actually need to use
swap_cluster_get_and_lock_irq() to begin with? Or is it just
__memcg1_swapout() for the swapcache folios?

(Separately, seems like __remove_mapping() needs a completely separate
path and/or helper for the swapcache folios)

> ---
> Note: An LLM (Gemini) was used to help analyze the report and draft the
> patch and commit message; all changes were reviewed, verified (W=3D1 buil=
d
> and ARCH=3Dum lockdep test), and signed off by the submitter.
> ---
> Changes in v3:
> - Point Fixes: tag to 2732acda82c9 ("mm, swap: use swap cache as the swap
>   in synchronize layer"), since __zswap_pool_empty() already used
>   spin_lock_bh() before the xarray conversion (reported by Sashiko).
> - Link to v2: https://lore.kernel.org/r/20261212-zswap-pools-xa-irq-v2-1-=
ce8a498b9797@gmail.com
>
> Changes in v2:
> - Fix typo in Closes: URL (appspotmail.com -> appspot.com).
> - Link to v1: https://lore.kernel.org/r/20261212-zswap-pools-xa-irq-v1-1-=
361b5247d372@gmail.com
> ---
>  mm/zswap.c | 26 +++++++++++++++-----------
>  1 file changed, 15 insertions(+), 11 deletions(-)
>
> diff --git a/mm/zswap.c b/mm/zswap.c
> index ae19e301fced..c36503ad8aa0 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -163,13 +163,14 @@ struct zswap_pool {
>
>  /*
>   * Live pools keyed by id (1..ZSWAP_MAX_POOL_ID).  XA_FLAGS_ALLOC1 keeps=
 id 0
> - * reserved so it is never handed to a live pool.  XA_FLAGS_LOCK_BH make=
s the
> - * xa_lock softirq-safe: it is taken from __zswap_pool_empty(), which ru=
ns from
> - * a percpu_ref release callback in softirq context.
> + * reserved so it is never handed to a live pool.  XA_FLAGS_LOCK_IRQ mak=
es the
> + * xa_lock IRQ-safe: it is taken from __zswap_pool_empty(), which can ru=
n from
> + * percpu_ref_put() in hardirq-disabled context (e.g., zswap_invalidate(=
) under
> + * swap_cluster_info::lock) as well as softirq context.
>   */
>  #define ZSWAP_FIRST_POOL_ID 1
>  #define ZSWAP_MAX_POOL_ID U8_MAX
> -static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_=
BH);
> +static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_=
IRQ);
>  static struct zswap_pool __rcu *zswap_current_pool;
>
>  /* Global LRU lists shared by all zswap pools. */
> @@ -347,12 +348,12 @@ static struct zswap_pool *zswap_pool_create(char *c=
ompressor)
>
>         /*
>          * Publish only after the pool is fully built, so lockless walker=
s
> -        * never see a half-initialized pool.  The _bh variant pairs with=
 the
> -        * softirq-context xa_lock taken in __zswap_pool_empty().
> +        * never see a half-initialized pool.  The _irq variant pairs wit=
h the
> +        * IRQ-safe xa_lock taken in __zswap_pool_empty().
>          */
> -       ret =3D xa_alloc_bh(&zswap_pools, &id, pool,
> -                         XA_LIMIT(ZSWAP_FIRST_POOL_ID, ZSWAP_MAX_POOL_ID=
),
> -                         GFP_KERNEL);
> +       ret =3D xa_alloc_irq(&zswap_pools, &id, pool,
> +                          XA_LIMIT(ZSWAP_FIRST_POOL_ID, ZSWAP_MAX_POOL_I=
D),
> +                          GFP_KERNEL);
>         if (ret) {
>                 if (ret =3D=3D -EBUSY)
>                         pr_err("cannot allocate pool id (max %d live pool=
s)\n",
> @@ -436,12 +437,15 @@ static void __zswap_pool_release(struct work_struct=
 *work)
>  static void __zswap_pool_empty(struct percpu_ref *ref)
>  {
>         struct zswap_pool *pool;
> +       unsigned long flags;
>
>         pool =3D container_of(ref, typeof(*pool), ref);
>
>         WARN_ON(pool =3D=3D rcu_access_pointer(zswap_current_pool));
>
> -       xa_erase_bh(&zswap_pools, pool->idx);
> +       xa_lock_irqsave(&zswap_pools, flags);
> +       __xa_erase(&zswap_pools, pool->idx);
> +       xa_unlock_irqrestore(&zswap_pools, flags);
>
>         INIT_RCU_WORK(&pool->release_rwork, __zswap_pool_release);
>         queue_rcu_work(system_percpu_wq, &pool->release_rwork);
> @@ -499,7 +503,7 @@ static struct zswap_pool *zswap_pool_find_get(char *c=
ompressor)
>         unsigned long id;
>
>         /*
> -        * __zswap_pool_empty() can erase from zswap_pools in softirq whi=
le we
> +        * __zswap_pool_empty() can erase from zswap_pools concurrently w=
hile we
>          * walk.  rcu_read_lock() keeps the walk consistent and each pool=
 alive
>          * across tryget().  xa_for_each()'s own RCU does not span the lo=
op body.
>          */
>
> ---
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
> change-id: 20261212-zswap-pools-xa-irq-9b8e74c959e7
>
> Best regards,
> --
> Masaharu Noguchi <nogunix@gmail.com>
>
