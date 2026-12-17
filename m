Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522658;
	b=pUpQ/sfMkep+Srofl4HXLAPGzq26Ib3beo4cwfRw7HYrCiHDOWgDtGiGzGH+vG5ml8zT
	 FWEnEKWew5WRyG83Vw+PJpkuQA41AllqYD/WuaQKz8mhgFeKk8U1ajnm/0cFO7/pZpwVp
	 riNF+ghC/EM9KNAZI4/3nRqsyPdrIjpSFItJH1EHfn3CyYFuxQi/DggZl0QU4HeuRYNUp
	 IlvyeUf55KkBLaT5RmeSeEwx58NJIYVtxazsEhXIlH5+OcuZgHH2ge6ncf7fWApK6D4JF
	 aRTPNIF5ZqvnHNOZ23Hm8XHqI/BhXo/EMN9bjLyjn5OC4qwHquNoVrZ18O/JoKROPrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522658;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0aoiNznbxl07JsSTBpi0ghK8gFBfo6sKZoGO+L2JA4M=;
	b=oNLBlSEPPJky7zpSUGnrVteKmmdYyuxUPeNVRVXNjI9hSiUi2Io1MZhVR19Z9Q/TNLKy
	 YDix++D7anG6z22ktHQ/p+RNbAZop+g+rn8K4LNJETsYBtFP94B8AfOPzGsCj6y/UlA6e
	 AKuRGGPivEG/uPMGM/bsKPcjslqTJbD0GsJD8vdAz2/wRr6MGUIZqVZ5e3dKkvjCslHBs
	 jH/L3G6AtVqxBKkPqzkKMXeUjA/0vXJRa0tFUhtEdyTvYU6i7dulmtNmryoX6Byf+6RHA
	 LD/+IePbOwGSow4Oci26qXKefHIZxj2dv4FnZMp9Tnnquet8ybZ771pd5ns5VFuSmwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpKR5DHW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3DC606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpKR5DHW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1362C1F008B4
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:50:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522658;
	bh=0aoiNznbxl07JsSTBpi0ghK8gFBfo6sKZoGO+L2JA4M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FpKR5DHW0DOSHbalR+8gwfVWstXd2do+7BTgz3hGLJQbVKBsxA0OPuzTxMPVD1vED
	 V8jepWKtqKMR84cuPdNRNcvgowgswb/vKQvBofQ23+p29WtuGpzD+sa3HnE+BNps+o
	 8wwGOVNjqJO9GwiWCKpvlULmp/ob3eANOBED5BrKnG12kLb+wZj5OD1bek6g0fS0UA
	 eXVdJaIILw14ZGX08CYvxvPZkykeUax8Bncw39M8kfPF78DcyDRLUtkVvAfWNxtx08
	 GGKVF04PWhHY9ZJs8AVUn38Cd9lWdMIVEB0U0QMH7fe4HDDY8Bw0CPQcjrdlQcy2y2
	 m8RQ2MyZUax3g==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso169226066b.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:50:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEx0C4tnKyPa2vcPQ7pPZ1bx+xFkzhY+k9s65e/it6rVWyXnO35DF3OZNf5wjt78BLB9l+ewx9k+L70X1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkMKSHDj7dCxbzwmAUo/dIl7V9J8S1xjmOA1c6w13ZnniqU9/p
	mGG0oH/3nMLXeU13ToMraS68o3EuscSZthNhAcfBkYdHZxfxWqchu15PONdJPA7vOK329ULF10i
	6A+OQPyvmmbeOLlEDBHb2ta6MljKE604=
X-Received: by 2002:a17:907:c389:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c56a37554b1mr156296366b.37.1797522656871; Thu, 17 Dec 2026
 07:50:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
In-Reply-To: <20261217141511.3973653-1-usama.arif@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 17 Dec 2026 07:50:44 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
X-Gm-Features: Aa3M54qXhPi32XvRGsrAoFS21IBlyWVrzChpN_8HnSv-ev5Ds40dJm7gdU1m7J8
Message-ID: <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:15=E2=80=AFAM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> synchronous devices") made the allocator take free clusters before
> nonfull ones on non-synchronous devices, so that the slots of a reclaim
> batch are contiguous and their writes can be merged.
>
> With zswap, swapout normally doesn't write to the device, so there is
> nothing to merge. But slots still pin metadata: a cluster keeps its
> swap and memcg tables until all of its slots are free, and the zswap
> xarray needs a node for every 64-slot range with an entry. Preferring
> free clusters spreads long-lived entries across the device, so the
> metadata grows with the device size rather than with the amount of
> swapped memory.
>
> On a Meta production host with a 256G swapfile behind zswap, replaying
> two hours of swap slot allocations and frees with free-first populates
> more than twice as many clusters as nonfull-first, ~180M of extra
> metadata, and it is still taking fresh clusters at the end. Left
> running, it would populate the whole swapfile, for 640M of swap and
> memcg tables alone.
>
> Let's fill nonfull clusters first for folios that swapout is unlikely
> to write to the device: zswap is enabled and either writeback is
> disabled for the folio's cgroup, or the zswap pool isn't full, the zswap
> shrinker is off, and memory.zswap.max isn't 0 for the cgroup or an
> ancestor. Checking writeback alone would miss the host above, whose
> workload has writeback enabled but writes nothing to the device. With
> the shrinker on, most stored pages can end up written back to the slots
> allocated at swapout, so keep free-first there. Everything else keeps
> free-first too, including cgroups that swap to the device with
> memory.zswap.max=3D0, and hibernation, which has no folio. Discard
> devices keep spreading their writes. Pages that zswap rejects, or
> writes back when a cgroup hits its memory.zswap.max limit, may merge
> less well.
>
> This is best effort: the current cluster is shared by all folios
> swapped out on that CPU, or on the device for rotational disks, so the
> check only decides where the next cluster comes from.
>
> zswap's state and the cgroup settings can change at runtime, so
> evaluate the policy once per allocation attempt. Otherwise, a change
> between the two checks in cluster_alloc_swap_entry() could skip the
> free list entirely.
>
> Suggested-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
> v2 -> v3: https://lore.kernel.org/all/20261208214248.2212252-1-usama.arif=
@linux.dev/
> - Rename mem_cgroup_zswap_max_is_zero() to mem_cgroup_zswap_enabled()
>   and zswap_folio_skips_device() to folio_swap_to_device_likely(),
>   inverting both (Yosry)
> - Keep free-first while the zswap shrinker is enabled, since most stored
>   pages may then be written back to the device (Alexandre)
>
> v1 -> v2: https://lore.kernel.org/all/20261207210723.703678-1-usama.arif@=
linux.dev/
> - Keep free-first for folios that will likely be written to the device:
>   cgroups with memory.zswap.max=3D0 and swapout while the zswap pool is
>   full, unless the cgroup has writeback disabled (Nhat)
> - Restore free-first for hibernation, which has no folio
> - Drop Nhat's Reviewed-by, since the patch changed significantly
> ---
>  include/linux/memcontrol.h |  5 +++++
>  include/linux/zswap.h      |  6 ++++++
>  mm/memcontrol.c            | 21 +++++++++++++++++++++
>  mm/swapfile.c              | 20 ++++++++++++++------
>  mm/zswap.c                 | 30 ++++++++++++++++++++++++++++++
>  5 files changed, 76 insertions(+), 6 deletions(-)
>
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index c683b1a15ae5a2..72b049473e7d70 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -1971,6 +1971,7 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)=
;
>  void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
>  void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
>  bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
> +bool mem_cgroup_zswap_enabled(const struct mem_cgroup *memcg);
>  #else
>  static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
>  {
> @@ -1989,6 +1990,10 @@ static inline bool mem_cgroup_zswap_writeback_enab=
led(const struct mem_cgroup *m
>         /* if zswap is disabled, do not block pages going to the swapping=
 device */
>         return true;
>  }
> +static inline bool mem_cgroup_zswap_enabled(const struct mem_cgroup *mem=
cg)
> +{
> +       return true;
> +}
>  #endif
>
>
> diff --git a/include/linux/zswap.h b/include/linux/zswap.h
> index 94746fb71bb65c..24a8c68946f64c 100644
> --- a/include/linux/zswap.h
> +++ b/include/linux/zswap.h
> @@ -34,6 +34,7 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *mem=
cg);
>  void zswap_lruvec_state_init(struct lruvec *lruvec);
>  void zswap_folio_swapin(struct folio *folio);
>  bool zswap_is_enabled(void);
> +bool folio_swap_to_device_likely(const struct folio *folio);
>  bool zswap_never_enabled(void);
>  bool zswap_is_present(swp_entry_t entry, unsigned int nr);
>  #else
> @@ -69,6 +70,11 @@ static inline bool zswap_is_enabled(void)
>         return false;
>  }
>
> +static inline bool folio_swap_to_device_likely(const struct folio *folio=
)
> +{
> +       return true;
> +}
> +
>  static inline bool zswap_never_enabled(void)
>  {
>         return true;
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index b75a61ddeded58..63ed5ea7eb4c03 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -6462,6 +6462,27 @@ bool mem_cgroup_zswap_writeback_enabled(const stru=
ct mem_cgroup *memcg)
>         return true;
>  }
>
> +/**
> + * mem_cgroup_zswap_enabled - check whether memory.zswap.max allows zswa=
p
> + * @memcg: memcg to check, or NULL
> + *
> + * Unlike obj_cgroup_may_zswap(), this ignores current usage. It also do=
esn't
> + * check whether zswap itself is enabled.
> + *
> + * Context: RCU or a reference must keep @memcg alive.
> + * Return: false if memory.zswap.max is 0 for @memcg or one of its ances=
tors,
> + * true otherwise.
> + */
> +bool mem_cgroup_zswap_enabled(const struct mem_cgroup *memcg)
> +{
> +       for (; memcg && !mem_cgroup_is_root(memcg);
> +            memcg =3D parent_mem_cgroup(memcg))
> +               if (!READ_ONCE(memcg->zswap_max))
> +                       return false;
> +
> +       return true;
> +}
> +
>  static u64 zswap_current_read(struct cgroup_subsys_state *css,
>                               struct cftype *cft)
>  {
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index d59fa82208620a..37a05fc58c7bfb 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1025,12 +1025,18 @@ static bool __swap_cluster_alloc_entries(struct s=
wap_info_struct *si,
>  /*
>   * Prefer a new cluster over a nonfull one if the device needs discard, =
to
>   * spread out the writes, or if it is not synchronous, to keep the slots
> - * of a swapout batch contiguous so that its writes can be merged.
> + * of a swapout batch contiguous so that its writes can be merged. Folio=
s
> + * that zswap keeps off the device don't need that, so fill nonfull
> + * clusters first for them to keep the swap metadata compact.
>   */
> -static bool swap_prefer_free_cluster(struct swap_info_struct *si)
> +static bool swap_prefer_free_cluster(struct swap_info_struct *si,
> +                                    struct folio *folio)
>  {
> -       return (si->flags & SWP_PAGE_DISCARD) ||
> -              !(si->flags & SWP_SYNCHRONOUS_IO);
> +       if (si->flags & SWP_PAGE_DISCARD)
> +               return true;
> +       if (si->flags & SWP_SYNCHRONOUS_IO)
> +               return false;
> +       return !folio || folio_swap_to_device_likely(folio);
>  }
>
>  /* Try use a new cluster for current CPU and allocate from it. */
> @@ -1174,6 +1180,7 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>         struct swap_cluster_info *ci;
>         unsigned int order =3D likely(folio) ? folio_order(folio) : 0;
>         unsigned int offset =3D SWAP_ENTRY_INVALID, found =3D SWAP_ENTRY_=
INVALID;
> +       bool prefer_free;
>
>         /*
>          * Swapfile is not block device so unable
> @@ -1203,7 +1210,8 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>         }
>
>  new_cluster:
> -       if (swap_prefer_free_cluster(si)) {
> +       prefer_free =3D swap_prefer_free_cluster(si, folio);
> +       if (prefer_free) {
>                 found =3D alloc_swap_scan_list(si, &si->free_clusters, fo=
lio, false);
>                 if (found)
>                         goto done;
> @@ -1215,7 +1223,7 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>                         goto done;
>         }
>
> -       if (!swap_prefer_free_cluster(si)) {
> +       if (!prefer_free) {
>                 found =3D alloc_swap_scan_list(si, &si->free_clusters, fo=
lio, false);
>                 if (found)
>                         goto done;
> diff --git a/mm/zswap.c b/mm/zswap.c
> index 6a66b898ab4706..1159f364887506 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -129,6 +129,36 @@ bool zswap_is_enabled(void)
>         return zswap_enabled;
>  }
>
> +/**
> + * folio_swap_to_device_likely - check if a folio likely goes to the swa=
p device
> + * @folio: folio about to be swapped out
> + *
> + * This is a hint: zswap_store() can still store or reject the folio for
> + * other reasons.
> + *
> + * Context: @folio must be locked. Does not sleep.
> + * Return: true if zswap is disabled, or if writeback is enabled for the
> + * folio's cgroup and the zswap pool is full, the zswap shrinker is enab=
led,
> + * or memory.zswap.max is 0 for the cgroup or an ancestor.
> + */
> +bool folio_swap_to_device_likely(const struct folio *folio)
> +{
> +       struct mem_cgroup *memcg;
> +       bool ret;
> +
> +       if (!zswap_enabled)
> +               return true;
> +
> +       rcu_read_lock();
> +       memcg =3D folio_memcg(folio);
> +       ret =3D (READ_ONCE(zswap_pool_reached_full) ||
> +              READ_ONCE(zswap_shrinker_enabled) ||

Both of these can be checked before holding the RCU lock, and we can
use guard(rcu)() to avoid the temp variable.

But why are we checking zswap_shrinker_enabled? The zswap shrinker
won't writeback folios in a memcg with writeback enabled, so why not
just mem_cgroup_zswap_writeback_enabled()?

If the idea is that writeback being enabled on its own is not enough
to make writeback likely, then we would want to check
zswap_shrinker_enabled && mem_cgroup_zswap_writeback_enabled(), but I
am not sure what's the intention here.

zswap_pool_reached_full is transient, unlike the rest of the items we
check here. It could be a sign that zswap is heavily used, and even if
it goes below the limit it may hit it again soon, but it's all very
hand wavy tbh.

I am generally not a big fan of this heuristic, but IIUC this is just
temporary until vswap lands, so it's probably fine, as long as we come
up with something reasonable and not too tailed for a specific
situation.

> +              !mem_cgroup_zswap_enabled(memcg)) &&
> +             mem_cgroup_zswap_writeback_enabled(memcg);
> +       rcu_read_unlock();
> +       return ret;
> +}
> +
>  bool zswap_never_enabled(void)
>  {
>         return !static_branch_maybe(CONFIG_ZSWAP_DEFAULT_ON, &zswap_ever_=
enabled);
> --
> 2.53.1-Meta
>
