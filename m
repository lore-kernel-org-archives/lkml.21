Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796710019;
	b=kbm57YhqDwM0xkakOI2R5ogLfxPEcR8Qndqbm+q4CFfKDpIPT8th1wq0+VvoknelDKVO
	 QWS97KB/ErP8gBs6uwNGcRUYi0O3441IYww59j5Xj6+QIVO0C8K3ox5+OqzooOmgh7iU6
	 c2lxpyMKgsLnugvBh7LnNAtlfneMJhkv8+ttYt+xHZPHNfVpDzWfU/L1IFUEhCNh4Wp/n
	 7899DjwgyotNpjpBy0X30ctJnnNRepi+HSC8jlSem4nRasPRXTPZ/RRPd5oBjK2EmTDfZ
	 7/IeEnBzoywLLU7UgYtoSFt2DVOYy443uyeQBGLfS9Xjb3ubVWQ4t3PlpKZI+eTIRag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hlrQJOZgrNuqmqJyY+lynq44jCFKBb7TqcjPendq4lA=;
	b=EM5vNkx5Lj/RcVwH3lsbjM5ZWY+V+JfSYN2UYt67NK4NEwp5+6jVHrFMDmtAHmN62d/x
	 PLu9mYI6+suwao0TFxZBzY4YXwEACZZL8SuDgIkeWF9QH7TBr435B36ek6yp2V4gjldbV
	 0dXOKgPpaslwC4x2QtnrTMsJdiyuGQD+ZwNKD04KdE3hZNnbEH5pwsqNas+eCQekVJM0x
	 Mh1AlXFjNYJ++vD6E92eq/x/+ccsw4jSUv/54spQWR47Xi2g/kHC4Y+Fuxaspd+4AlhJR
	 gv7rx5yoQQPVNSiDg04PzSyFbh0Ws2zNGOiYqbSrtHJEDziVijsGkEBwOSwUtW1Gmsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN6nf7+C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A763F606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A763F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN6nf7+C
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a4128725so257822e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:06:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796710016; cv=none;
        d=google.com; s=arc-20260327;
        b=EArjLqcPgaV5xW/6tyUucaVPnab2ylXlc1/OtAmXin/oWuHca/gUbcqO820JthKAS3
         YZYoBe+HrrvpfmNGcOArl/dg4WlNWazEuy+ho86Letdri3d5bh041FABAUoZJ25oR0RA
         wyXyntdUD1OslDfdrLj/uSf0TQmm1X3Edu9R5rm3haM6r9EH+qWFbvLccK5cTWMyjWpI
         UX10BMpBrblnRGyo+loRR/dZFb9nNf6NsaaDi0zau4z+LAQ3AgNh7skSaDrwrNJQS0Ku
         wAJhIwde3iqGD20joeAGaE4YVJHOpqjf6B6Ak93fK6/1Dg0Agy/Nr//HBDi+n1ND4X6u
         weeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hlrQJOZgrNuqmqJyY+lynq44jCFKBb7TqcjPendq4lA=;
        fh=fiXeoorMpbRwXSg9tLdbGzukmYZxohvM/N+n1N/08ps=;
        b=j6szSzY/aafOdKcmHDB1eIQHsyUJullhPYiS7A5O5C98mXNgHkxKRTtA1QypYyO/bn
         B8L65YbqlyZLP7N4QAA6bCv8GrxHBdh5H4UDGcfRBL2YkpYKPsSTymIzWLqMNKe7nwEt
         FVWCWxaxAVFQAj7oBFBo633mFj/7T/Ct2YWqtvaB2NJOCTGCE+36gJIlnARlffVgcqv6
         +Fkw+UGjBzFHOkoaY8EEzGcaGJQPTGe/hD9y8MNvyAAlUV45MI5PJtEvAfIKoHBr4cyp
         4np+aJEyrP2siyIGpxX2G/TO36DR6Ar4eJ2/3XSjPrk+Y51qEGfXTwawtGTbVCkpQIvT
         g8ZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710016; x=1797314816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hlrQJOZgrNuqmqJyY+lynq44jCFKBb7TqcjPendq4lA=;
        b=NN6nf7+C31LReB+WKUjXaZH62N2CrC1UOIGmpoRTtKnN5mVDn/b2c4R4UPBVJinyB2
         kwzO3tmQNMNfB9CsFBR1dnHXE4XIvWq7kU5ygI1txuNep7ylRSyygoqGA5In/vrfqg98
         iAv70UskS9pqbswTOb82ZuLjP2fjqCqwYZ5GoEizezEx+Ksz9j3Ayhpj4MffBMTPN8Ml
         HaM28BTEqnLX+qfbhFLxLtURrJILg8lNuHvzJzAxnojrWqXySYO7M7HqJ/JEuGkzu37t
         CeRe2oP8ZMuJC2H861KcPsZgXmmnL9P5fl6oTelkCK697bCVPykYKD5vYb3dMPlEmC1w
         0Riw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710016; x=1797314816;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hlrQJOZgrNuqmqJyY+lynq44jCFKBb7TqcjPendq4lA=;
        b=VFvHZNOhrW52gx0xjuU0Hm3M969XHRcxHmHQct4OZaWhtEXO7kzBYsJ/z2bHrDsAYR
         ZPuU9QnX0qRenpF84VCOwUSH95t+Nn9xgoqG+imxroNcczJfoXE8grAxw0RbRIQt1xOx
         5w/VjdKYR5p6Suy4a+UQxk8eJP6XKKE1XsE4rQqMWAjd14DOO1pf5CG7MWoYN3XhRov8
         bfr/ZkjLPvWLqsaj8VDL8Qbai7Z+qytp0+21mv5icEvQUoHxsOCiuuFO/DggN5/OJ+pP
         GMRkh20+MHk267zolk5gaycqxSs/SMJxxFh36KQvO/l1fZAGPPlJI3kcoY8D/+pVLZu2
         HT7A==
X-Forwarded-Encrypted: i=1; AL+hErHaT4a3gX4GB7Q6/uuZ2rS93JRXpaQboVrpaonL9IAQYQapyehQnuhg97sRmyIyjd6/4uUh8F47nntkOVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQn3nT8S9lbBTdy9SYEXjSQYidAa8Nk1mMa2PKRo/ztCUfXOoA
	/JYEm7wikyUngpw0YtrQ/0LhKMkxFukc9Cto3/rIW8mdiIu4sYpIPZnO0MVmqp6vrsHJvuWDeRY
	aBuJKg1lIJmO5LC1ZEAQEsP6dzy5z9Hg=
X-Gm-Gg: AZFdTZemacK+MrOv96PZXi0sGsbdJg83nnAqnnoX83ChG153Pz17ZrvStg6S5H2qix/
	P9RU9RwlJUKbiiEDXcAEkvKXSHZnW05YyrNyLr0qJnDyhjbLMSxB3AlFv2JrRQRIb8tuLjTScMS
	OeBlbA04nuh1sLNrgilQMX2q6/PhhPXH7GlppEOZ7VDVcyRx6gHRc0Jj9zokLZ19uBvbRdtlV/v
	RE5Jz1ddUynHGd5TisYWLs+52ZT82+PePkR1M0sCJidiSbSz/pnR84g34tabgbfNqZu6iZxiB3/
	0wZLfqOvMSBnkHzA/+hTmqYLo4Oy9iJp2qCy1+EQw/deuuSCNhKosIINDAmFT9/69bbmMOTK3ie
	VeqwSJCDjzOCGJKG2usHIWyfLs4s2DVPa6MgF
X-Received: by 2002:a05:6512:33d6:b0:5c3:3b2f:dc6c with SMTP id
 2adb3069b0e04-5c38616c239mr3288047e87.16.1796710016394; Mon, 07 Dec 2026
 22:06:56 -0800 (PST)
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
 <20261201053711.8090-6-kanchanapsridhar2026@gmail.com> <axb6gMP7W6ZCgrXS@google.com>
In-Reply-To: <axb6gMP7W6ZCgrXS@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:06:43 -0800
X-Gm-Features: Aa3M54rLc4NggX74rDi7F4eRLHEOLZoNPxlLHdNWxQV_YT2mbVphxA58KEUAG3A
Message-ID: <CACpmpoeP1kHDPEr01hPBSsHXxgMeuRPcpEBV85-U4dyd9h8fVA@mail.gmail.com>
Subject: Re: [PATCH v5 5/9] mm: zswap: Store the folio's node id in the zswap_entry.
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:29=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 09:37:07PM -0800, Kanchana P. Sridhar wrote:
>
> Please drop the '.' at the end of the subject.

Done.

>
> > When storing a folio in zswap, save the folio's node id in the zswap
> > entry instead of relying on the zswap_entry being allocated on the same
> > node. This enables optimizations such as batch allocation of zswap
> > entries for large folios using kmem_cache_alloc_bulk() that does not
> > support specifying a node id.
> >
> > Accordingly, replace the SLUB allocation in zswap_entry_cache_alloc() t=
o
> > be node-agnostic.
> >
> > The size of the zswap_entry remains unchanged as 'referenced' is lumped
> > in with the 'length' (as it doesn't need a full unsigned int anyway).
> > A build time assertion checks for the zswap_entry's 'length' bitfield
> > being large enough to represent PAGE_SIZE, which can be 256KB on some
> > architectures.
> >
> > Suggested-by: Nhat Pham <nphamcs@gmail.com>
> > Suggested-by: Yosry Ahmed <yosry.ahmed@linux.dev>
> > Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
> > Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> > ---
> >  mm/zswap.c | 33 ++++++++++++++++++---------------
> >  1 file changed, 18 insertions(+), 15 deletions(-)
> >
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 9ee20b576eff..cdca497ef8db 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> > @@ -181,6 +181,7 @@ struct zswap_pool {
> >   */
> >  #define ZSWAP_FIRST_POOL_ID 1
> >  #define ZSWAP_MAX_POOL_ID U8_MAX
> > +#define ZSWAP_MAX_COMPR_LENGTH_SHIFT 19U
>
> Why SHIFT? I think BITS is clearer? ZSWAP_COMPRESSED_LENGTH_BITS?

Changed this in v6, as follows:

#define ZSWAP_COMPRESSED_LENGTH_BITS (PAGE_SHIFT + 1)

along with a static_assert to ensure the bitfield length effectively
does the packing.

>
> >  static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOC=
K_BH);
> >  static struct zswap_pool __rcu *zswap_current_pool;
> >
> > @@ -207,15 +208,19 @@ static struct shrinker *zswap_shrinker;
> >   *              logic if referenced is unset. See comments in the shri=
nker
> >   *              section for context.
> >   * pool_idx - id of the zswap_pool that the entry's data is in.
> > + * nid - NUMA node id of the original page of this zswap entry.
> >   * handle - zsmalloc allocation handle that stores the compressed page=
 data
> >   * objcg - the obj_cgroup that the compressed memory is charged to
> >   * lru - handle to the pool's lru used to evict pages.
> >   */
> >  struct zswap_entry {
> >       swp_entry_t swpentry;
> > -     unsigned int length;
> > -     bool referenced;
> > -     u8 pool_idx;
> > +     struct {
> > +             unsigned int length:ZSWAP_MAX_COMPR_LENGTH_SHIFT;
> > +             bool referenced:1U;
> > +             u8 pool_idx;
> > +     };
>
> Why do we need an anonymous struct here?

It was as per a prior code review comment (I think). Anyway, I have deleted=
 it.

>
> > +     int nid;
> >       struct zs_handle handle;
> >       struct obj_cgroup *objcg;
> >       struct list_head lru;
> > @@ -680,14 +685,8 @@ static int zswap_enabled_param_set(const char *val=
,
> >  * lru functions
> >  **********************************/
> >
> > -static inline int entry_to_nid(struct zswap_entry *entry)
> > -{
> > -     return page_to_nid(virt_to_page(entry));
> > -}
> > -
> >  static void zswap_lru_add(struct zswap_entry *entry)
> >  {
> > -     int nid =3D entry_to_nid(entry);
> >       struct mem_cgroup *memcg;
> >
> >       /*
> > @@ -704,19 +703,18 @@ static void zswap_lru_add(struct zswap_entry *ent=
ry)
> >       rcu_read_lock();
> >       memcg =3D obj_cgroup_memcg(entry->objcg);
> >       /* will always succeed */
> > -     list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
> > +     list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
> >       rcu_read_unlock();
> >  }
> >
> >  static void zswap_lru_del(struct zswap_entry *entry)
> >  {
> > -     int nid =3D entry_to_nid(entry);
> >       struct mem_cgroup *memcg;
> >
> >       rcu_read_lock();
> >       memcg =3D obj_cgroup_memcg(entry->objcg);
> >       /* will always succeed */
> > -     list_lru_del(&zswap_list_lru, &entry->lru, nid, memcg);
> > +     list_lru_del(&zswap_list_lru, &entry->lru, entry->nid, memcg);
> >       rcu_read_unlock();
> >  }
> >
> > @@ -764,10 +762,11 @@ void zswap_memcg_offline_cleanup(struct mem_cgrou=
p *memcg)
> >  **********************************/
> >  static struct kmem_cache *zswap_entry_cache;
> >
> > -static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp, int nid)
> > +static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp)
> >  {
> >       struct zswap_entry *entry;
> > -     entry =3D kmem_cache_alloc_node(zswap_entry_cache, gfp, nid);
> > +
> > +     entry =3D kmem_cache_alloc(zswap_entry_cache, gfp);
> >       if (!entry)
> >               return NULL;
> >       zs_handle_init(&entry->handle);
> > @@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *folio=
, long index,
> >  {
> >       swp_entry_t page_swpentry =3D folio_swap_entry(folio, index);
> >       struct zswap_entry *entry, *old;
> > +     int nid =3D folio_nid(folio);
> >
> >       /* allocate entry */
> > -     entry =3D zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
> > +     entry =3D zswap_entry_cache_alloc(GFP_KERNEL);
> >       if (!entry) {
> >               zswap_reject_kmemcache_fail++;
> >               return false;
> > @@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *folio,=
 long index,
> >        * to an unrelated live pool.
> >        */
> >       entry->pool_idx =3D pool->idx;
> > +     entry->nid =3D nid;
>
> nid is only used here AFAICT, so just call folio_nid() here.

I would like to avoid calling folio_nid() for every batch, to minimize comp=
utes.

>
> >
> >       old =3D xa_store(swap_zswap_tree(page_swpentry),
> >                      swp_offset(page_swpentry),
> > @@ -1928,6 +1929,8 @@ static int zswap_setup(void)
> >       struct zswap_pool *pool;
> >       int ret;
> >
> > +     BUILD_BUG_ON(ZSWAP_MAX_COMPR_LENGTH_SHIFT <=3D PAGE_SHIFT);
>
> It's probably clearer if we put this where the entry length is assigned?
> Or use a static assert right after the zswap_entry definition?

Resolved.

>
> > +
> >       zswap_entry_cache =3D KMEM_CACHE(zswap_entry, 0);
> >       if (!zswap_entry_cache) {
> >               pr_err("entry cache creation failed\n");
> > --
> > 2.39.5
> >
