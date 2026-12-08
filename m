Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796710393;
	b=Ij2rOr+fsGUDH8qLsYhWZai9kGXYaNGCBmXGh9OQSFQpzjMjiG+729Alc371/j6LnzBd
	 YZfzMx5pgcXTsgp/4963pg+8yNmoxaPl6CN1ozfvfEBWuiqFirLgwtHBJNBuJ3V3B6rVW
	 2lJE4RK3U7x18wNyxoR9aSXZOVkErNOEFlJMXoOtjcvlJCb/pqs8lOhJljP2N2Wv5Stuk
	 cbq3kgjrglSc2Cp+YzRwDf1CcLXrdEW2dV55c6lkUIwuPnJE2eS2N4Dgcvl9UMdkV8QKP
	 tPVfHg1EMSl+t/e6cyk0LBhVzJnFpzAAV1y/Vih+ZossowWI9QW5QjrzhgraF0qsvoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1xhzWh3GLW30CxvQlbmQNgiKt1Genub1knuyjDzfSHU=;
	b=AzjcM+aItUtTeexhzsUjoPdp0xAhN4RyoKF9XFnoZ+0dvXg6bUabCvTDu5OVulXlhtDn
	 QqGaeFRT/ylRbzgOtE4VuEHoR2zbWxbYn7yJW0+7jzpYbY9h5WuYnFId7aHoYBrntTu3A
	 PrMf6cDfhc0p3C3L8LmyuBifVhxqZQx1HuxGPOo5lJq4wCLokI3gS9+GGn2s3IsNWK+jB
	 QQkOyGbP+ih19jphr4GUrIfRfhBCEze0GzbtgLuVyK02zHkA1qW1qdxHherxzzmqOVvIG
	 McUpCPCBT1k4ghrz8sbbprOCt5GokfAVEuPP8q/RcNMiqAp5vpOK2q2Syo4eVcNy40g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I/fxROzb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1048C606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1048C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I/fxROzb
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so4927766e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:13:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796710391; cv=none;
        d=google.com; s=arc-20260327;
        b=OyBXrHaUNMMoTZMGhmg9SQtVjX5X1vqSNmoWIoj0UMCQQwBjmMSHbXNETVGlFhE8nr
         I4jo4xdXvAo21NMmKdSBsZG591LKbO3H5fxVjqPpLSX4soS7+IhKtb/ui+nzwxEEvPdr
         HNPLD+MlWviheCvwdeMHaF2agZg2ANg1GC/+TtRXKzy7sxWucEsj0qXvujgCRW6+LjKA
         qHc1CN6s5lVU82gpGNXbTHbaslHQ1BI9SYcO8SEUKHLWiSIxiCdr1buK21yWHmaiz51i
         tFeoHX0Y6xjp7FTHVbbbVEHVZgs6+wwO2LrMqpqNFjYh2UIoIpOxEf8DUuVlgFXVo8M/
         piPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1xhzWh3GLW30CxvQlbmQNgiKt1Genub1knuyjDzfSHU=;
        fh=Y7Rg7Vewq9KeaaBvhdbEMUQ9vYMcqXOycTy2Xyi4TY8=;
        b=ByfeR64UG/0zsiK0ACaypvrbJ6goTD4XbRiR31qHPeF6dUs5kpzlcniYz1wKmwUbq3
         cgbYEVkQEKBgMQKjVrD43RS1i/j2vgFTGPASjLAL/XNPUm/bYeq7NX4ICY4JsAyRHIn1
         O2LNzE6uTt1N/wbmBREp2Zme/Y2HiIDHcjRsHXmsBLJM+EfUN9ZArQt/QS5OxTjbyKC5
         249bNy3KW1+RsnQT/0y+O7ro3+3UIoNkTErP4jw+ttv/Ud2S7uRdly7/+AdQz1EhlY4x
         9TylFEvazurpLnyS2WzscPClEWLq4k6ZdrnGyw+mj5oCKQ9UVcrGNASsPGShkAtCkC70
         s6wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710391; x=1797315191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1xhzWh3GLW30CxvQlbmQNgiKt1Genub1knuyjDzfSHU=;
        b=I/fxROzbt6B3lwSgWHasdq2V+rOWOISW3AFUTURIGMQ3fMMhWCtqU8uaLqnhaJ3OXH
         GGX219bWhKnExB7HIOq/NiRIYuUG/3ELgaPzxnZEkUGTKw+8ZkDlHbYi9e+QlT2AvYsZ
         Pcpwp+jedvVFUsRYXprUcBH66mZ32M9Xc9r4bEG2rc/+YbI1CVK/nXAedWkghU2zJYkd
         /ZsJxYws2s9/FmNFg5jQ8WpthvhHFcy/i+y/fmBtDQBkMlWU67c+i62LanzQlOgFdMVw
         soG4lSO2vKagxhsqYS2Wte5uha0QI7DCykx5R1at92pyx9GAJvsVnDZS+D8WKySuwW+q
         I68A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710391; x=1797315191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1xhzWh3GLW30CxvQlbmQNgiKt1Genub1knuyjDzfSHU=;
        b=f47Sqvljs90R8mPGu4WCUi5adnC7fbGCRwvYzZV8vvzrZ3geuCW5QYI9uUA8ueaRKe
         ZtmCU9xj8IFpAF+STXm59Bd3JHz5Zz+XKWrScQLX+ddD3L86qHx0CFgnQ2IQLGRYiS0l
         VoAIOERCTi/dITvWhLmZTUjv4hLEi2ItN15lrvBRCMuaTApkkdjQ9wlx8NhfEL+NbBZK
         hbPHLd/YNMSZWxiaQAbSS4Te3aXiO4Khc+OwCs89gfejXZEwq/MS+RqHAx5xpXoJO0XZ
         6o/Dm/v4nzNCn7ooy5xZn3kSBW44BvBfsvSplxu93ccyEMzdpLxXtk7wGBaWhf3hjNxb
         m4Pg==
X-Forwarded-Encrypted: i=1; AL+hErFtbZw65Gnf14ofvdwliWXIfz1gzhy/jGIURuZ7qJDHd+dwFTy+XB5XFsjgG9FZgC3aMQmE6WNPCVRGcY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO+EgekMhjKvqa0ZvzOV9QolcRvb8v6Q/+xcT0Nvf0azmBvrcU
	xS3PUEXrpt+bmntIslTm+jKg3rVR7hJ5n+gthinycuHrQwrf6TQi9Zr84eGwJWWWqkkamOdnlso
	mgcHN8MQ59QmLr/GoLzdSTHOQsE4C7Dw=
X-Gm-Gg: AZFdTZfTNgCXktqQRthg7esfIuI5ztynH02tcB33PVjEtsQP9j/els+dyvKhcz8LAoH
	Mk7mciQxRAkKCEwA6DBPREJplouIyW+Z3G+erIi6PoRH6mjFmaVYn69/AVYI1Dmc3UqpPwr6G9d
	b+RxN7ZtzB//CvVyADyeQSJd1zvoWdcOyxqCs2eEEktyEJ5049wWl45pUl6PYetmd/OmuhaGXtJ
	QlrUv+kAGEU27DbKNLckg/uy1HjFpAsqQleaYTDdH67RqIYC6fbGxPO8F+aSal9zh+wzsWAXnI4
	oyGAaQLJdJsn8dEavlfOpzSvIBtRSELn+sNYl+08Lac5NBL9ChFgRKoklK7377O65jOmGAKp1pV
	BOwQqpfF3gMBqGlHlm0+AUMwgbNOwH1sV7wCvAw==
X-Received: by 2002:a05:6512:648e:b0:5c3:99f8:fb6d with SMTP id
 2adb3069b0e04-5c399f9d6ccmr1324299e87.22.1796710390815; Mon, 07 Dec 2026
 22:13:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-7-kanchanapsridhar2026@gmail.com> <axb9yK62wSqItol1@google.com>
In-Reply-To: <axb9yK62wSqItol1@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:12:58 -0800
X-Gm-Features: Aa3M54pYD7FbTeb3Tqkt0bIosTVYTACjrmZLHtAe4rRs4H3fq_JN3fUVUWIJVf4
Message-ID: <CACpmpoeRAP33NvpDLRpRhrd50LdmS92rNi9gLo=LxOLR833VCg@mail.gmail.com>
Subject: Re: [PATCH v5 6/9] mm: zswap: Obtain folio's wb_enabled status once
 in zswap_store().
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:42=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 09:37:08PM -0800, Kanchana P. Sridhar wrote:
> > Instead of querying mem_cgroup_zswap_writeback_enabled() in each call t=
o
> > zswap_compress() for large folios, obtain the folio memcg's writeback
> > enabled status once in zswap_store(), and pass it to zswap_store_page()=
,
> > which passes it to zswap_compress(), thus eliminating redundant
> > computes.
> >
> > Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> > ---
> >  mm/zswap.c | 21 ++++++++++++---------
> >  1 file changed, 12 insertions(+), 9 deletions(-)
> >
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index cdca497ef8db..c0c00696599b 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> > @@ -890,7 +890,8 @@ static int zswap_cpu_comp_prepare(unsigned int cpu,=
 struct hlist_node *node)
> >  }
> >
> >  static bool zswap_compress(struct folio *folio, long index,
> > -                        struct zswap_entry *entry, struct zswap_pool *=
pool)
> > +                        struct zswap_entry *entry, struct zswap_pool *=
pool,
> > +                        bool wb_enabled)
> >  {
> >       struct zswap_comp_ctx *comp_ctx;
> >       struct scatterlist input, output;
> > @@ -942,12 +943,8 @@ static bool zswap_compress(struct folio *folio, lo=
ng index,
> >        * to the active LRU list in the case.
> >        */
> >       if (comp_ret) {
> > -             rcu_read_lock();
> > -             if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio=
))) {
> > -                     rcu_read_unlock();
> > +             if (!wb_enabled)
> >                       goto unlock;
> > -             }
> > -             rcu_read_unlock();
> >               comp_ret =3D 0;
> >               dlen =3D PAGE_SIZE;
> >               dst =3D kmap_local_folio(folio, index * PAGE_SIZE);
> > @@ -1532,7 +1529,8 @@ static void shrink_worker(struct work_struct *w)
> >
> >  static bool zswap_store_page(struct folio *folio, long index,
> >                            struct obj_cgroup *objcg,
> > -                          struct zswap_pool *pool)
> > +                          struct zswap_pool *pool,
> > +                          bool wb_enabled)
> >  {
> >       swp_entry_t page_swpentry =3D folio_swap_entry(folio, index);
> >       struct zswap_entry *entry, *old;
> > @@ -1545,7 +1543,7 @@ static bool zswap_store_page(struct folio *folio,=
 long index,
> >               return false;
> >       }
> >
> > -     if (!zswap_compress(folio, index, entry, pool))
> > +     if (!zswap_compress(folio, index, entry, pool, wb_enabled))
> >               goto compress_failed;
> >
> >       /*
> > @@ -1624,6 +1622,7 @@ bool zswap_store(struct folio *folio)
> >       struct mem_cgroup *memcg =3D NULL;
> >       struct zswap_pool *pool;
> >       bool ret =3D false;
> > +     bool wb_enabled;
> >       long index;
> >
> >       VM_WARN_ON_ONCE(!folio_test_locked(folio));
> > @@ -1658,8 +1657,12 @@ bool zswap_store(struct folio *folio)
> >               mem_cgroup_put(memcg);
> >       }
> >
> > +     rcu_read_lock();
> > +     wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(fol=
io));
> > +     rcu_read_unlock();
>
> All these RCU lock-unlocks are annoying. We should add a helper that
> takes in a folio. Can you slot this before this patch (untested):
>
> (Separate note, I don't like mem_cgroup_zswap_writeback_enabled() or
> folio_mem_cgroup_zswap_writeback_enabled(), these names are too long,
> but that's a fight for another day)
>
> diff --git a/mm/page_io.c b/mm/page_io.c
> index c6824fcd483e0..d3bb5489da627 100644
> --- a/mm/page_io.c
> +++ b/mm/page_io.c
> @@ -240,13 +240,10 @@ int swap_writeout(struct swap_io_ctx *ctx, struct f=
olio *folio)
>                 goto out_unlock;
>         }
>
>
> -       rcu_read_lock();
> -       if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
> -               rcu_read_unlock();
> +       if (!folio_mem_cgroup_zswap_writeback_enabled(folio)) {
>                 folio_mark_dirty(folio);
>                 return AOP_WRITEPAGE_ACTIVATE;
>         }
> -       rcu_read_unlock();
>
>         __swap_writeout(ctx, folio);
>         return 0;
> diff --git a/mm/zswap.c b/mm/zswap.c
> index ae19e301fced7..3c3fbb533fa30 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -898,13 +898,10 @@ static bool zswap_compress(struct folio *folio, lon=
g index,
>          * to the active LRU list in the case.
>          */
>         if (comp_ret || !dlen || dlen >=3D PAGE_SIZE) {
> -               rcu_read_lock();
> -               if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio=
))) {
> -                       rcu_read_unlock();
> +               if (!folio_mem_cgroup_zswap_writeback_enabled(folio)) {
>                         comp_ret =3D comp_ret ? comp_ret : -EINVAL;
>                         goto unlock;
>                 }
> -               rcu_read_unlock();
>                 comp_ret =3D 0;
>                 dlen =3D PAGE_SIZE;
>                 dst =3D kmap_local_folio(folio, index * PAGE_SIZE);
> @@ -1207,7 +1204,7 @@ static unsigned long zswap_shrinker_scan(struct shr=
inker *shrinker,
>         bool encountered_page_in_swapcache =3D false;
>
>         if (!zswap_shrinker_enabled ||
> -                       !mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
> +           !mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
>                 sc->nr_scanned =3D 0;
>                 return SHRINK_STOP;
>         }

Please take a look at the v6 optimization I will post shortly,
pertaining to wb_enabled.
Adding a helper is a good idea, I am not sure if it should gate the
batching patch-series, since it is sort of unrelated.
