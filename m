Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798428989;
	b=JPun16eEAQDL8MjcKAaj93KnTUOou79fjbrUlczeyGsKB6/dD+d5uIUMtsiLiWV6Qddg
	 hVQDLVct6jD/64BPNASSWBz6eZb275M8AeG/gPlcY+AQcQvw7i3Lxbt8U76NTV6a4PcA8
	 LIwquZAXh2h2/QlWWm8pcMI8yHVAbN3qCfb4MZfE7EFFhm+ngnAGnrtC/33ImCPYts4XY
	 YGECS/TaoB6f0b2h+uK6DNIK5y8V4EXqQT118JP/maWlA65bAPsumH46h90FZoX49gFdW
	 KA9M4lyExG82BDLVuEtPvk7xOM0OsjtHbamTmJxx7zYi1u5+fBguAWnQytrycrhvhtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798428989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0WHGxbtzMRZBMcPgGqFvv0zXC6lA5s9sZvE7i8LqNq8=;
	b=UolbVc1xmRUOsPV62sUFzFpwZ4zv+2ThdOJKkprLlx1+AbRZ8sEaVUzCcpB+0jXo/yPF
	 6UVtpuFXGRyu+J2kKmfcDvwYVQqBhHUVxIGN4aoZ/N0WH/3vcQkE1vHCpPK0Bq0GdHDNA
	 +ULTG9zU0pEsZhWtvb4gLyPqi1GdjFw6x1aPfxo9lFzFyGdnDfnU1sBbkE+rhv/SZvO98
	 4zbdJyQFw/G4NnEhgKtM1jfinEOkPxil1OeP+dwogPPZFbJ2X6/lIFwfxgBUpGlPGVv61
	 n6atuRGhoqRi5wCunsPvetKf8LJRoUPFfc3lt6OtQDAv9SepSd+OQyIWcDjS8WPv/AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pafllvAi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF63606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pafllvAi
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5607b499302so1286671cf.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:36:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798428987; cv=none;
        d=google.com; s=arc-20260327;
        b=aZT5WNUSdb8QYDJOp8iKD18MTYnSs2j4dZiMNG2leif/x37TPsz2S775bFC/hkQoed
         Mw0WHtPz/9McSk2ep49s+6CPO3Mmb+FaLf6tDHY8cNy4t2gZTXUP5Kiu0F9C33CdtGzb
         6qHtZQXMMpJvffDf1tx19xpA2v5cmOwSIiAjTDP8EUkMlOM29wbSeCrm+qppKiELtuY/
         zeRl0WFhWLKs5hlh8kFjD5jy/d/D35BKkOrLIXXalBdx9cwFtmng05xqene4hAtmnfN3
         emubfIN5r6724Fb5ioDVaSdF/kExVfQOxQ0z+kLVz9WWD5JwCIIeoN+9KW/qjyqC6ote
         xH8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0WHGxbtzMRZBMcPgGqFvv0zXC6lA5s9sZvE7i8LqNq8=;
        fh=p5L7mfg2nYPqBsaY0tlqGcAnHz3DMJ9uueIA805gyzY=;
        b=c7PrpTpSRI3cMTKwHYJxaMWMsyDgzItLOz9CtnXt5Ch8gc4OSuKHGfEQSv0TOp353m
         lUK5wf1FZoWFX9GbsHrzb8zh01pzlZX/qa0nkkH2hYwALXEMKgO0vnsIopFFaSbKGBiI
         Uo070t0I2fUwjoqqlrIbcnQbzSq9mNdplOrqeukww78YRmnSFcQe+EFVJ1q3LkMEHG1f
         UtD4RHLJ6UAUfejlzUH9iSD2wdXi3K1yhpdp27XzqDYKEK7hruUYmEoxoAG/oufgVB1r
         z3Po3BNLiLyR+HRdNsIVpA+7sCTs5Ih5e/jlDMXRMOJ3okn1MfOET6TYG3VsYrUH7A5/
         YD9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798428987; x=1799033787; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0WHGxbtzMRZBMcPgGqFvv0zXC6lA5s9sZvE7i8LqNq8=;
        b=pafllvAibBweE5Vn2E+UrLxO003KiQF9+3Omp1gjBc45F5kaNWQm4MpMTYQnBY+TwZ
         mqMcbjOHgHnHoxUmNyhfssjsiw3vHoIEx27om4elDnzh7BOkvBZnzadVDJhpWv72m7za
         Tjr8qNSbdNYFXA7PkguWwkrcWdnbelk7QeRo5pS64bbytxmzwbrJxDMqi57c9gacjf90
         bOfsnrOXZ7QHZdrHgnQ0ERTnKRMiuD6nwIhI1xuT1HvxMyNcMziWKAY4rNCgyoGPAJL7
         fE6DsHTVpoprhUJXRkrS0gG18f+kEmd5U16y4khPD6CAHVLX5+RUo0GYkXRKIAd8HEbs
         6Z3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798428987; x=1799033787;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0WHGxbtzMRZBMcPgGqFvv0zXC6lA5s9sZvE7i8LqNq8=;
        b=wSvEPsONgHLAwewPVUSXfGeeTzFFIsfOt9SbGLhyZDRF6c90OKqHpDF9V7Vv/FPOPx
         howxQKaHwCicGBkC/3mfXwjb0jtoCsimIEdtAUZPBUybkdoeDF5tLh//u2mEuHN8Uc0b
         0W+lFzZlDCbSrorRkxLfD5P43pMdnIFbZWAqhY4AI7UeV3S0z2oqBZE6fxyBY5xQCWC5
         hRO36/orYNy6nL8hB3/kC37Dy1SI2oLfYUgwd8UbBBOmWuT1JvTNbhcMkTmMk8d2FVLe
         iLB7hihxo59Tx1GJ8Z5oGcFjsQ2Esx3vuYFQ9de0seXt3p1gkPJTrHCIr+yGVw3fjNfg
         ETWw==
X-Forwarded-Encrypted: i=1; AL+hErF4cSklX5tZrcSAgOlP9oLlTc2PqylB1fawz+Uv4Z2l2EC8rI0dWGt7lTsQsHGwJzx/JWev7bM4ZTn4fIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPNKLp1CoZzrTtmVKYh8V5FHF9H60o5Xan0dhBQc8v1K2mMKYe
	ApG8zwZCh9z/99Wa7CicGGClTYdlF3iAuN+lEcNWajnR5w3zUKDj8CRk0LaMg0NYyZNjJomJ0xl
	2L+NrkyolbPDIzF6quvtvTQLDZzoyrCOd3WwKXoV1
X-Gm-Gg: AZFdTZd0Gm/rW/37u/FW6EHfuln9CwL5C9jTBcuJBoEJ9KBPwu0LbRHQgYGqJRDIqxY
	XYwtMvtf8qzVaxr0by3wFvFgCw/bjmyViMSkF3RDBbzmuXLG6KnEPmpSm3AUdabRBM7smr6GW5h
	L8VWBX5/C4npI8hLa+drRqqbAitrEcjv4VrZX1UIT8jR21S4gLzRnULSOU/Hb6RL7VnAj9tT/Nr
	zWYFyZqQV9AX/UxpYBUIum5qrfDkt+a8LK6mhram7fTy0X+Nf/vHgAgZsOkEiO5recfLP7CgVAf
	nAt29G+bQ2Ajyier4bFZBxsM9N3FQdHTTrOcGVuABq0l0t3Xf0ECNunQhnKX/L5EPrvLR321raq
	AfMy/6BsUOINPJogngRaVKn1jpe5oQ8qORrSuJ/HZOmSOaPxsPh02SGTiy45+zDGfH7+1QD0Q8R
	ceaqObwfA4JZTq5qQ/
X-Received: by 2002:ac8:5cd0:0:b0:560:7193:70c9 with SMTP id
 d75a77b69052e-5608d70f133mr73238691cf.9.1798428986969; Sun, 27 Dec 2026
 19:36:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227192409.3379080-1-surenb@google.com> <20261227192409.3379080-4-surenb@google.com>
 <1cf2c421-5d8b-4287-be18-32657330428e@linux.dev>
In-Reply-To: <1cf2c421-5d8b-4287-be18-32657330428e@linux.dev>
From: Suren Baghdasaryan <surenb@google.com>
Date: Sun, 27 Dec 2026 19:36:15 -0800
X-Gm-Features: Aa3M54oT5kbqQF7mF7nhJ-UZ5eYffjfLVh3IDmhjKZXvD6Y8bCo4YZAEvpI0Lxg
Message-ID: <CAJuCfpGJEjJC1z1Y4uRk0LRXCAzpPTEPv5HBAkQq95GYEvuCuw@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] mm/percpu: shrink obj_exts when profiling or
 kmemcg is disabled
To: Hao Ge <hao.ge@linux.dev>
Cc: david@kernel.org, vbabka@kernel.org, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, akpm@linux-foundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 5:59=E2=80=AFPM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Suren
>
> On 2026/12/28 03:24, Suren Baghdasaryan wrote:
> > When both CONFIG_MEMCG and CONFIG_MEM_ALLOC_PROFILING are enabled,
> > struct pcpuobj_ext contains both a struct obj_cgroup pointer and a
> > union codetag_ref. If memory allocation profiling is permanently
> > disabled (at boot or after a runtime shutdown) while kmem accounting
> > remains enabled, or if cgroup.memory=3Dnokmem is set while profiling is
> > supported, every dynamic chunk still allocates the full struct, wasting
> > half of its obj_exts vector.
> >
> > Mirror struct slabobj_ext by turning struct pcpuobj_ext into a union of
> > the two pointer-sized fields and allocating one or two entries per map
> > bit depending on which features are active. Wrap the definition in
> > NEED_PCPUOBJ_EXT so builds with both configs disabled do not declare an
> > empty union.
> >
> > When both configs are enabled, record the active entries per chunk in a
> > u8 obj_exts_flags bitmask in the existing 2-byte padding hole between
> > isolated and start_offset (so struct pcpu_chunk does not grow on
> > architectures with 4-byte-aligned int, leaving 1 byte of padding).
> > Storing the layout on each chunk avoids changing the stride for chunks
> > allocated before a runtime profiling shutdown, while allowing chunks
> > allocated afterwards to omit the tag slots as well. The bitmask is set
> > once before the chunk is published under pcpu_lock. In builds with
> > only one of the configs enabled, the helpers fold to compile-time
> > constants with no extra fields or runtime checks.
> >
> > Fold the availability check into alloc_pcpuobj_ext() (removing
> > need_pcpuobj_ext()) and return true when neither field is needed, so
> > a concurrent shutdown cannot produce a spurious allocation failure.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > Suggested-by: Hao Ge <hao.ge@linux.dev>
> > ---
> >  mm/percpu-internal.h |  27 +++++++---
> >  mm/percpu.c          | 120 ++++++++++++++++++++++++++++++++++---------
> >  2 files changed, 117 insertions(+), 30 deletions(-)
> >
> > diff --git a/mm/percpu-internal.h b/mm/percpu-internal.h
> > index c9cb948f13f5..d55d7bb530f5 100644
> > --- a/mm/percpu-internal.h
> > +++ b/mm/percpu-internal.h
> > @@ -32,17 +32,29 @@ struct pcpu_block_md {
> >       int                     nr_bits;        /* total bits responsible=
 for */
> >  };
> >
> > +#if defined(CONFIG_MEMCG) || defined(CONFIG_MEM_ALLOC_PROFILING)
> > +
> > +#define NEED_PCPUOBJ_EXT
> > +
> > +/* Flags are needed only if both configs are enabled */
> > +#if defined(CONFIG_MEMCG) && defined(CONFIG_MEM_ALLOC_PROFILING)
> > +#define NEED_PCPUOBJ_EXT_FLAGS
> > +#endif
> > +
> >  struct pcpuobj_ext {
> > +     /*
> > +      * All elements of the union should be pointer-sized to avoid mem=
ory
> > +      * waste.
> > +      */
> > +     union {
> >  #ifdef CONFIG_MEMCG
> > -     struct obj_cgroup       *cgroup;
> > +             struct obj_cgroup       *cgroup;
> >  #endif
> >  #ifdef CONFIG_MEM_ALLOC_PROFILING
> > -     union codetag_ref       tag;
> > +             union codetag_ref       tag;
> >  #endif
> > +     };
> >  };
> > -
> > -#if defined(CONFIG_MEMCG) || defined(CONFIG_MEM_ALLOC_PROFILING)
> > -#define NEED_PCPUOBJ_EXT
> >  #endif
> >
> >  struct pcpu_chunk {
> > @@ -71,6 +83,9 @@ struct pcpu_chunk {
> >       bool                    immutable;      /* no [de]population allo=
wed */
> >       bool                    isolated;       /* isolated from active c=
hunk
> >                                                  slots */
> > +#ifdef NEED_PCPUOBJ_EXT_FLAGS
> > +     u8                      obj_exts_flags; /* PCPUOBJ_EXT_* flags */
>
> Thanks for your work. Perhaps we can simplify this a bit.
> Rather than the u8 obj_exts_flags, we could record the layout
> in the low bits of the obj_exts pointer itself, the way folio->mapping
> does with FOLIO_MAPPING_*:
>
> #define PCPUOBJ_EXT_CGROUP   BIT(0)
> #define PCPUOBJ_EXT_TAG      BIT(1)
> #define PCPUOBJ_EXT_FLAGS    (PCPUOBJ_EXT_CGROUP | PCPUOBJ_EXT_TAG)
>
> static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
> {
>         return (unsigned long)chunk->obj_exts & PCPUOBJ_EXT_FLAGS;
> }
>
> static inline struct pcpuobj_ext *pcpu_obj_exts(struct pcpu_chunk *chunk)
> {
>         return (struct pcpuobj_ext *)((unsigned long)chunk->obj_exts &
>                                       ~PCPUOBJ_EXT_FLAGS);
> }
>
> static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
> {
>         pcpu_mem_free(pcpu_obj_exts(chunk));
> }
>
> and in alloc_pcpuobj_ext(), after a successful zalloc:
>
>         chunk->obj_exts =3D
>                 (struct pcpuobj_ext *)((unsigned long)obj_exts | flags);
>
> The vector comes from pcpu_mem_zalloc() (kzalloc/ __vmalloc), so it is
> at least pointer-aligned and the two low bits are free.
>
> This way, we may be able to drop the NEED_PCPUOBJ_EXT_FLAGS branch entire=
ly.

Hi Hao,
True, we could reuse the low bits of the obj_exts pointer but I don't
think such bit squeezing is justified here. We don't gain any space
because adding obj_exts_flags does not change the size of the
pcpu_chunk struct. On any architecture with 4-byte-aligned integers
bool immutable (1 byte) and bool isolated (1 byte) immediately follow
void *data, leaving a 2-byte padding hole before int start_offset. u8
obj_exts_flags fits into that hole with 1 extra padding byte.
It's true that we can get rid of NEED_PCPUOBJ_EXT_FLAGS but OTOH we
also will have to mask those bits when we need to access the pointer.
Overall, I think having a separate field for these flags is cleaner.
Please let me know if you disagree.
Thanks,
Suren.

>
> Thanks
> Best Regards
> Hao
>
> > +#endif
> >       int                     start_offset;   /* the overlap with the p=
revious
> >                                                  region to have a page =
aligned
> >                                                  base_addr */
> > @@ -81,7 +96,7 @@ struct pcpu_chunk {
> >       int                     nr_populated;   /* # of populated pages *=
/
> >       int                     nr_empty_pop_pages; /* # of empty populat=
ed pages */
> >  #ifdef NEED_PCPUOBJ_EXT
> > -     struct pcpuobj_ext      *obj_exts;      /* vector of object cgrou=
ps */
> > +     struct pcpuobj_ext      *obj_exts;      /* vector of object exten=
sions */
> >  #endif
> >
> >       unsigned long           populated[];    /* populated bitmap */
> > diff --git a/mm/percpu.c b/mm/percpu.c
> > index 60439d34040a..fe5a277aa802 100644
> > --- a/mm/percpu.c
> > +++ b/mm/percpu.c
> > @@ -1303,27 +1303,82 @@ static void pcpu_init_md_blocks(struct pcpu_chu=
nk *chunk)
> >  }
> >
> >  #ifdef NEED_PCPUOBJ_EXT
> > -static inline bool need_pcpuobj_ext(void)
> > +#define PCPUOBJ_EXT_CGROUP   BIT(0)
> > +#define PCPUOBJ_EXT_TAG              BIT(1)
> > +
> > +#ifdef NEED_PCPUOBJ_EXT_FLAGS
> > +static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
> >  {
> > -     if (!mem_alloc_profiling_permanently_disabled())
> > -             return true;
> > -     if (!mem_cgroup_kmem_disabled())
> > -             return true;
> > -     return false;
> > +     return chunk->obj_exts_flags;
> > +}
> > +
> > +static inline void pcpu_obj_ext_set_flags(struct pcpu_chunk *chunk, u8=
 flags)
> > +{
> > +     chunk->obj_exts_flags =3D flags;
> > +}
> > +#else /* NEED_PCPUOBJ_EXT_FLAGS */
> > +static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
> > +{
> > +     return IS_ENABLED(CONFIG_MEMCG) ? PCPUOBJ_EXT_CGROUP : PCPUOBJ_EX=
T_TAG;
> > +}
> > +
> > +static inline void pcpu_obj_ext_set_flags(struct pcpu_chunk *chunk, u8=
 flags)
> > +{
> > +}
> > +#endif /* NEED_PCPUOBJ_EXT_FLAGS */
> > +
> > +static inline bool pcpu_obj_ext_has_cgroup(struct pcpu_chunk *chunk)
> > +{
> > +     return pcpu_obj_ext_flags(chunk) & PCPUOBJ_EXT_CGROUP;
> > +}
> > +
> > +static inline bool pcpu_obj_ext_has_tag(struct pcpu_chunk *chunk)
> > +{
> > +     return pcpu_obj_ext_flags(chunk) & PCPUOBJ_EXT_TAG;
> > +}
> > +
> > +static inline size_t pcpu_obj_ext_stride(u8 flags)
> > +{
> > +     return !!(flags & PCPUOBJ_EXT_CGROUP) + !!(flags & PCPUOBJ_EXT_TA=
G);
> > +}
> > +
> > +static inline struct pcpuobj_ext *pcpu_obj_ext(struct pcpu_chunk *chun=
k,
> > +                                            int off)
> > +{
> > +     size_t stride =3D pcpu_obj_ext_stride(pcpu_obj_ext_flags(chunk));
> > +     size_t idx =3D off >> PCPU_MIN_ALLOC_SHIFT;
> > +
> > +     return &chunk->obj_exts[idx * stride];
> >  }
> >
> >  static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk)
> >  {
> >       chunk->obj_exts =3D NULL;
> > +     pcpu_obj_ext_set_flags(chunk, 0);
> >  }
> >
> > +/* Returns false only on allocation failure. */
> >  static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t g=
fp)
> >  {
> > +     u8 flags =3D 0;
> > +
> > +     if (!mem_cgroup_kmem_disabled())
> > +             flags |=3D PCPUOBJ_EXT_CGROUP;
> > +     if (!mem_alloc_profiling_permanently_disabled())
> > +             flags |=3D PCPUOBJ_EXT_TAG;
> > +     if (!flags)
> > +             return true;
> > +
> >       chunk->obj_exts =3D
> >               pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> > +                             pcpu_obj_ext_stride(flags) *
> >                               sizeof(struct pcpuobj_ext), gfp);
> > +     if (!chunk->obj_exts)
> > +             return false;
> > +
> > +     pcpu_obj_ext_set_flags(chunk, flags);
> >
> > -     return chunk->obj_exts;
> > +     return true;
> >  }
> >
> >  static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
> > @@ -1333,16 +1388,11 @@ static inline void free_pcpuobj_ext(struct pcpu=
_chunk *chunk)
> >
> >  #else /* NEED_PCPUOBJ_EXT */
> >
> > -static inline bool need_pcpuobj_ext(void)
> > -{
> > -     return false;
> > -}
> > -
> >  static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> >
> >  static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t g=
fp)
> >  {
> > -     return false;
> > +     return true;
> >  }
> >
> >  static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> > @@ -1468,7 +1518,7 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t =
gfp)
> >       if (!chunk->md_blocks)
> >               goto md_blocks_fail;
> >
> > -     if (need_pcpuobj_ext() && !alloc_pcpuobj_ext(chunk, gfp))
> > +     if (!alloc_pcpuobj_ext(chunk, gfp))
> >               goto objcg_fail;
> >
> >       pcpu_init_md_blocks(chunk);
> > @@ -1614,6 +1664,13 @@ static struct pcpu_chunk *pcpu_chunk_addr_search=
(void *addr)
> >  }
> >
> >  #ifdef CONFIG_MEMCG
> > +static inline struct obj_cgroup **pcpu_obj_ext_cgroup(struct pcpu_chun=
k *chunk,
> > +                                                   int off)
> > +{
> > +     /* If cgroup is present, it comes first. */
> > +     return &pcpu_obj_ext(chunk, off)->cgroup;
> > +}
> > +
> >  static bool pcpu_memcg_pre_alloc_hook(size_t full_size, gfp_t gfp,
> >                                     struct obj_cgroup **objcgp)
> >  {
> > @@ -1640,9 +1697,10 @@ static void pcpu_memcg_post_alloc_hook(struct ob=
j_cgroup *objcg,
> >       if (!objcg)
> >               return;
> >
> > -     if (likely(chunk && chunk->obj_exts)) {
> > +     if (likely(chunk && chunk->obj_exts &&
> > +                pcpu_obj_ext_has_cgroup(chunk))) {
> >               obj_cgroup_get(objcg);
> > -             chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup =3D o=
bjcg;
> > +             *pcpu_obj_ext_cgroup(chunk, off) =3D objcg;
> >
> >               rcu_read_lock();
> >               mod_memcg_state(obj_cgroup_memcg(objcg), MEMCG_PERCPU_B,
> > @@ -1656,15 +1714,16 @@ static void pcpu_memcg_post_alloc_hook(struct o=
bj_cgroup *objcg,
> >  static void pcpu_memcg_free_hook(struct pcpu_chunk *chunk, int off,
> >                                size_t full_size)
> >  {
> > -     struct obj_cgroup *objcg;
> > +     struct obj_cgroup **objcgp, *objcg;
> >
> > -     if (unlikely(!chunk->obj_exts))
> > +     if (unlikely(!chunk->obj_exts || !pcpu_obj_ext_has_cgroup(chunk))=
)
> >               return;
> >
> > -     objcg =3D chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup;
> > +     objcgp =3D pcpu_obj_ext_cgroup(chunk, off);
> > +     objcg =3D *objcgp;
> >       if (!objcg)
> >               return;
> > -     chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup =3D NULL;
> > +     *objcgp =3D NULL;
> >
> >       obj_cgroup_uncharge(objcg, full_size);
> >
> > @@ -1695,11 +1754,23 @@ static void pcpu_memcg_free_hook(struct pcpu_ch=
unk *chunk, int off,
> >  #endif /* CONFIG_MEMCG */
> >
> >  #ifdef CONFIG_MEM_ALLOC_PROFILING
> > +static inline union codetag_ref *pcpu_obj_ext_tag(struct pcpu_chunk *c=
hunk,
> > +                                               int off)
> > +{
> > +     struct pcpuobj_ext *ext =3D pcpu_obj_ext(chunk, off);
> > +
> > +     if (pcpu_obj_ext_has_cgroup(chunk))
> > +             ext++;
> > +
> > +     return &ext->tag;
> > +}
> > +
> >  static void pcpu_alloc_tag_alloc_hook(struct pcpu_chunk *chunk, int of=
f,
> >                                     size_t full_size)
> >  {
> > -     if (mem_alloc_profiling_enabled() && likely(chunk->obj_exts)) {
> > -             union codetag_ref *ref =3D &chunk->obj_exts[off >> PCPU_M=
IN_ALLOC_SHIFT].tag;
> > +     if (mem_alloc_profiling_enabled() &&
> > +         likely(chunk->obj_exts && pcpu_obj_ext_has_tag(chunk))) {
> > +             union codetag_ref *ref =3D pcpu_obj_ext_tag(chunk, off);
> >
> >               alloc_tag_add(ref, current->alloc_tag, full_size, ref);
> >       }
> > @@ -1708,8 +1779,9 @@ static void pcpu_alloc_tag_alloc_hook(struct pcpu=
_chunk *chunk, int off,
> >  static void pcpu_alloc_tag_free_hook(struct pcpu_chunk *chunk, int off=
,
> >                                    size_t full_size)
> >  {
> > -     if (mem_alloc_profiling_enabled() && likely(chunk->obj_exts)) {
> > -             union codetag_ref *ref =3D &chunk->obj_exts[off >> PCPU_M=
IN_ALLOC_SHIFT].tag;
> > +     if (mem_alloc_profiling_enabled() &&
> > +         likely(chunk->obj_exts && pcpu_obj_ext_has_tag(chunk))) {
> > +             union codetag_ref *ref =3D pcpu_obj_ext_tag(chunk, off);
> >
> >               alloc_tag_sub(ref, full_size, ref);
> >       }
