Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478783;
	b=3o69syJJEzCfH9vH6g0AFlsamp9twxBu6d0xY3GbGgSp45dg+TDqbsvkaEOk8JJDCbx/
	 FspCWAX6wtGlKJHO3cXO6cIyqVnIN4k71za2RU7wAolov9tJtj4vkiMOqPKOMQ6Ki1fS5
	 1y/PCV3qPy7atRCb3dOw8FelbGAJaG8W+jWz1u/RPR6fqChwRqqhnGdCKI9mTqDfT6B24
	 BuAwYHs6lNusDCpey+eDE9Jdexa/QeeBrriQfrOz+b7oHKfzdG+EA5nsBVJ5zpQXe/sfI
	 UXk51GBFjdi6qwX9wfajgDeuP1JOTzI5q7z1O24vR/nh8eUSh9d2XfkyP5wTmZjNBOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bamLuSZSxghSVToAKswyJdNMYdRbhOtGVvOkghHmNpA=;
	b=a35gCTobXri5ODCRf9SfhUOUD1vAFeyOWgteZt5UHexD9s2P5F/VA/1ZaopfvDahhvfT
	 1mHEqLxSETjMqqGbWhisLGjb+2wrfz0j+BLnKGESG58GRO202blv7PhB6ebqANw628YJH
	 U6yuct1EYGIt8IyQjCt4U8t5FVI4TkUDP3JbwLp7D6Zm/Lb+Mr5X9XoOElDh/DVLAQmDl
	 ZDzxmf0GJjGTYcW7ODP1xgvXsbckwywX/bf7JfKE7A+igx5wT/2z+PqZNj99Cyu3ELtWs
	 HeIY8zQPeXP4wOaFT+sKxqqcd+rOCQHrRqTeL81klP85V9xNrXI4lVXtMYzItdSTJrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFtJcx5F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C79606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFtJcx5F
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-49412eb1474so120359f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:39:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478781; cv=none;
        d=google.com; s=arc-20260327;
        b=QLogTPbdr8jkwobP/HEHouuNO/ZBOyzazGaFJb0x8zGkYoIeBQxbF7C1qpjQyet4Za
         Gvd9+tA81yd8SgG7wDq1gCIZE5MGJ+yO+prHZRw9hevC8WGUJlhLwni4Z6/wVme61h1h
         l6t2Y1CrIJxAkG/+SjWncoYAzw9mNrs9tVDW1RvUYuVbu0VLc3CV7/1cdTHRgnVB4wdn
         zQwitWWuLjuML8ixKWu+qXJ+wg9Yomvyn5vOei0DKegxMy9R6O6TcD2vqXEoJVO02OZN
         AI5LplsQ6jm07pLfo1Ts+vpiqLlW3OjsMy7CjgFG2nGIkPNyq3CKf9McAXT84mIN5Qgq
         ahcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bamLuSZSxghSVToAKswyJdNMYdRbhOtGVvOkghHmNpA=;
        fh=oFqAFBFwlfYUIcFW2vgCcpDcrmr/tca7PIZq/M8Ig3Y=;
        b=nZQgWGGkSqCVji5FVeGIjmlVIDGl+yYmdVcf1hf6WOHCexMof8YDncROo5e5swIOcR
         Ta8tLXjjRo2sfS2DGnYWkyjWK2fclkAywOvMohZxJ+riuav2NJ0V5h7moWY/PxUjERoi
         NumsmDF0SHEQSCQs4I87S5ezHWrvRzQx9MRBC1yU9qx169jhRrbukDDFORVYOwKO6OiB
         KwIP3xEBRKb9ih9UgnLkzK8Pg24h1tm0ZshD5eCBl61ryiMPT8/YA4lCJ/lzd3q+ZhEL
         YsR3QFhdBs4sSz07mgAFKAxeD20oh9+jPROCJXDQM1/Y/TWu0WUzAlFI+1V1zVMhMwb4
         4aOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797478781; x=1798083581; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bamLuSZSxghSVToAKswyJdNMYdRbhOtGVvOkghHmNpA=;
        b=uFtJcx5FU65nhRCqEfDPPoyWMH88cz/cqb+2OsebDW3UC2FXBQhxW6gcs5s7VMeSGf
         qqBqxHddpB+Vf/2wtIAvol3tYpvvRRPnVJ4yQX5pOGU5xCQnOwEK80Sn52vBKGfdP7Fv
         O2aed5URRly4m2FrvbhcWnl8Tb3WS9Jm+B1NeVPbAzcBLbtE+T4uI1tRekl8/gms4OTG
         B48i8wt7u7fROpUgGO8ybB36T28eh/askFsHRkt3IbnCPRr/oKo7np81hnKfdfERzTKw
         Lh6bpBZz+fedCrBi9IqWDjqGnjN436jj8/KNQMYjddffSvqjSB0LL7fA38M3rUv93vD2
         adTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478781; x=1798083581;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bamLuSZSxghSVToAKswyJdNMYdRbhOtGVvOkghHmNpA=;
        b=vqfuXDyIyCnzqnjgtt/5aeDSiXleDwMAf8WHHz1o7E8x82WkXMCYfVBHryO9wNCflY
         svdwBtIAXtLUN5ZvExmJARLOf2hNEXnFjW14vh28Ze7ok44kG6Vztzbzxhson2tlM7Q3
         tpBZso3iFyPCIIg7ZnpX0EcLEQGNuXNkHPCSNXX7BBQyGRPAhzZv9QizFqrjBTBKIUOL
         TkSrFxfZCoVlpr9cFCxM6woYVjySh9MsOj0IIgGvm+ZD/+xiXIyOsRrNZU9YUrbifdLB
         uwSdbkx+XNt6IMDr35xXaOn6NSR5+5uV/FoFCFPE430m6UrnwAKDp83gmyOFc27DWJQR
         TPjA==
X-Forwarded-Encrypted: i=1; AL+hErE5Gc4+Z3zgC12WtBxHxOWe9yhGsmQsjzFaWxZfJRwE4jlq5gy6YKxvtlTfLa4UqdXB9ewSOG4p8Z/sg7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmHYEmUT22hBCtjlg2qFXq3juRjc7yQN0V4QDj1NJLVu3Q8prx
	MmvguuJFHpynbJGXo/e848YEDdSlpo3AQLA3X4CjKFdocmYaODZAczlbIQ0aG2pWH9VBQA/URUm
	sB5qOG8OM0+GeT9ASsgQ1QwaVPo6mGqesdKlicN89kA==
X-Gm-Gg: AZFdTZdMP+WuT0jmOksVzQxIpr+39VAOHuAMsHd1oRr1BSqbmA1koJef2ZvoYkUm8YC
	2Z1WIsaiE5gW0pg+WgW9wJ4aK6nSm1u8WARuyCmgVECK6HB2fhXidrQPOcFKIqJWE+I26Jaizwr
	ouYEQ/02wkQhk55dym9nnRTtHGsqYt9DdIVfixSvjhnH+h0SBraib9zrUsvwD0OsOk9bJ/AB7J6
	k8ILCm//eukQysfFzSZts+YsqqzoqEN+GY5hyKLY/7UbEzufmdbpk+4aOtf/7CJ1VEH/L0i5953
	rWojIc28MMhfk+eEGsrTFwFWulpVjE9WMz6wzukuary4yUK7Eoyz+DWAf99+MPnFdL+rZZWhJtz
	BL22nQuHijD1d5dQvWuafaxDeI3KVDPlLK2d6RwwLUcXX+sjvS9ioAdX8o5zuASH4Tt7kybD6r0
	Y0aH2frfnGz+vcV1ZQUV5i1ghKfoi2vGyZ14WYlDSCPDQtu3edDdl6UYF0//3Inlb7a0iRuu8bt
	OQ=
X-Received: by 2002:adf:e014:0:20b0:4c3:c220:c1a0 with SMTP id
 ffacd0b85a97d-4ec1df51ad8mr576621f8f.56.1797478781458; Wed, 16 Dec 2026
 19:39:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208214248.2212252-1-usama.arif@linux.dev>
In-Reply-To: <20261208214248.2212252-1-usama.arif@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 10:39:29 +0700
X-Gm-Features: Aa3M54rLHVj6drX_ujQhkBiIXkGyJDDeR6QwFPuTa9vFOs5TlTtU223iSNTHNWU
Message-ID: <CAKEwX=OpVxS_G-xSK5g3dWsu6U3d1D1iaNihKdywNoYbH=DT+Q@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, baoquan.he@linux.dev, baohua@kernel.org, 
	youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:42=E2=80=AFAM Usama Arif <usama.arif@linux.dev> wr=
ote:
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
> disabled for the folio's cgroup, or the zswap pool isn't full and
> memory.zswap.max isn't 0 for the cgroup or an ancestor. Checking
> writeback alone would miss the host above, whose workload has writeback
> enabled but writes nothing to the device. Everything else keeps
> free-first, including cgroups that swap to the device with
> memory.zswap.max=3D0, and hibernation, which has no folio. Discard
> devices keep spreading their writes. Pages that zswap rejects for other
> reasons, or writes back later, may merge less well.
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

FWIW, naming-aside, code LGTM.

> ---
> v1 -> v2: https://lore.kernel.org/all/20261207210723.703678-1-usama.arif@=
linux.dev/
> - Keep free-first for folios that will likely be written to the device:
>   cgroups with memory.zswap.max=3D0 and swapout while the zswap pool is
>   full, unless the cgroup has writeback disabled (Nhat)
> - Restore free-first for hibernation, which has no folio
> - Drop Nhat's Reviewed-by, since the patch changed enough (hope
>   thats ok Nhat and you are ok to put Reviewed-by again if it
>   looks good to you).
> ---
>  include/linux/memcontrol.h |  5 +++++
>  include/linux/zswap.h      |  6 ++++++
>  mm/memcontrol.c            | 19 +++++++++++++++++++
>  mm/swapfile.c              | 22 ++++++++++++++++------
>  mm/zswap.c                 | 28 ++++++++++++++++++++++++++++
>  5 files changed, 74 insertions(+), 6 deletions(-)
>
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index c683b1a15ae5a2..aaed2c5232e182 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -1971,6 +1971,7 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)=
;
>  void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
>  void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
>  bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
> +bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg);
>  #else
>  static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
>  {
> @@ -1989,6 +1990,10 @@ static inline bool mem_cgroup_zswap_writeback_enab=
led(const struct mem_cgroup *m
>         /* if zswap is disabled, do not block pages going to the swapping=
 device */
>         return true;
>  }
> +static inline bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup =
*memcg)
> +{
> +       return false;
> +}
>  #endif
>
>
> diff --git a/include/linux/zswap.h b/include/linux/zswap.h
> index 94746fb71bb65c..2b2962f42334ac 100644
> --- a/include/linux/zswap.h
> +++ b/include/linux/zswap.h
> @@ -34,6 +34,7 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *mem=
cg);
>  void zswap_lruvec_state_init(struct lruvec *lruvec);
>  void zswap_folio_swapin(struct folio *folio);
>  bool zswap_is_enabled(void);
> +bool zswap_folio_skips_device(const struct folio *folio);
>  bool zswap_never_enabled(void);
>  bool zswap_is_present(swp_entry_t entry, unsigned int nr);
>  #else
> @@ -69,6 +70,11 @@ static inline bool zswap_is_enabled(void)
>         return false;
>  }
>
> +static inline bool zswap_folio_skips_device(const struct folio *folio)
> +{
> +       return false;
> +}
> +
>  static inline bool zswap_never_enabled(void)
>  {
>         return true;
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index b75a61ddeded58..5891ec6d242b9e 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -6462,6 +6462,25 @@ bool mem_cgroup_zswap_writeback_enabled(const stru=
ct mem_cgroup *memcg)
>         return true;
>  }
>
> +/**
> + * mem_cgroup_zswap_max_is_zero - check whether memory.zswap.max disable=
s zswap
> + * @memcg: memcg to check, or NULL
> + *
> + * Unlike obj_cgroup_may_zswap(), this ignores current usage.
> + *
> + * Context: RCU or a reference must keep @memcg alive.
> + * Return: true if memory.zswap.max is 0 for @memcg or one of its ancest=
ors.
> + */
> +bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg)

+1 to mem_cgroup_zswap_enabled()

> +{
> +       for (; memcg && !mem_cgroup_is_root(memcg);
> +            memcg =3D parent_mem_cgroup(memcg))
> +               if (!READ_ONCE(memcg->zswap_max))
> +                       return true;
> +
> +       return false;
> +}
> +
>  static u64 zswap_current_read(struct cgroup_subsys_state *css,
>                               struct cftype *cft)
>  {
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index d59fa82208620a..dc0a60c7894686 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1025,12 +1025,20 @@ static bool __swap_cluster_alloc_entries(struct s=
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
> +       if (folio && zswap_folio_skips_device(folio))
> +               return false;
> +       return true;
>  }
>
>  /* Try use a new cluster for current CPU and allocate from it. */
> @@ -1174,6 +1182,7 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>         struct swap_cluster_info *ci;
>         unsigned int order =3D likely(folio) ? folio_order(folio) : 0;
>         unsigned int offset =3D SWAP_ENTRY_INVALID, found =3D SWAP_ENTRY_=
INVALID;
> +       bool prefer_free;
>
>         /*
>          * Swapfile is not block device so unable
> @@ -1203,7 +1212,8 @@ static unsigned long cluster_alloc_swap_entry(struc=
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
> @@ -1215,7 +1225,7 @@ static unsigned long cluster_alloc_swap_entry(struc=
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
> index 6a66b898ab4706..70a0504203f439 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -129,6 +129,34 @@ bool zswap_is_enabled(void)
>         return zswap_enabled;
>  }
>
> +/**
> + * zswap_folio_skips_device - check whether a folio will stay off the de=
vice
> + * @folio: folio about to be swapped out
> + *
> + * This is a hint: zswap_store() can still reject the folio for other re=
asons.
> + *
> + * Context: @folio must be locked. Does not sleep.
> + * Return: true if zswap is enabled and either writeback is disabled for=
 the
> + * folio's cgroup, or the zswap pool isn't full and memory.zswap.max isn=
't 0
> + * for the cgroup or an ancestor.
> + */
> +bool zswap_folio_skips_device(const struct folio *folio)

+1 to folio_swap_to_device_likely() or folio_swap_writeback_likely()
