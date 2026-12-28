Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798423165;
	b=YPfk4UwXtllNb55cdjr1HMgekmK9JsCToFWmxjmrY5F8Sb3OmL6YXa9ljyff74liTo5E
	 TdPA1a8+T4t1e9wIJTZt8m6dPCJN1boXNfAr4Al/3XgBw3cSp8plXt0RiN8jiJ0WgLBy4
	 sCapnA97ngPbSWqGsGmIYwikeempCED2deDRtGUEwWuS0OmNcyfjB4EtuDR+aJBSx03AD
	 gsCkORp7BctE4vAyRQF/MnERMJRSUCq6w76a+2KQbOMXNmrSIlTohSB31scYHleGMBNh5
	 p0YYaCLiRMbRNoDe5AWeTtYGdsN0KwT1ryx69qqhnp7hCquusrZleTeGYeul6E8YzEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798423165;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JQUZpJd2vkCej+gKW0owC//Xg1y8Jo+vywofrL54TKI=;
	b=WLwnEkKVcnE3lWgCKDUiW86wAwvdI0Th6q7XpxTarUj+WAAkPbQ9YYf35b7efq0hWu0z
	 RZKDHg0di4c//FSY3Rep6WKTkrOT/o0W4KbX1UytZs0bxQ17mHrZ39ddLyTPkOymM72vi
	 dGrJy+3PFPeBbUhSSXrz8tUNilaPXiCf/MOCJuoC37kbL3Gp7TMaLBoCgUSDDcO/Wj4KU
	 6yQwQ1tM0rXCEE/WrezE+Hba7pT2oStiHYWQStJdRgDsyLSKUuvNCwzbcc1wcI+h4Tu2H
	 G1YIzh/g0nbXUK/4MdgmoCWWPG+Il5BHqHi6M527Rzfbzh41RT3qlOlQ06pYGe0pFwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="YF/a+35J";
	arc=none smtp.remote-ip=91.218.175.248
Received: from out-248.mta0.migadu.com (out-248.mta0.migadu.com [91.218.175.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4C4606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YF/a+35J
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=P3or11Pvjq2bkC+LxHjOU/OPabcCoCOg/amrZ4RXhAk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798423161; v=1; x=1799027961;
 b=YF/a+35J4e7/exs+IOWYe1D1fvN1fItV+y3NuNIEd3DTIN94g3W4Kj5ELXBaOMAWQVQfDKNk
 re3h9Rvto8RaRjCLmGZifVkh3LRJuqz67B8sSKepHUpVaNtFjOntO9YX2QZ11qLoZGm95p22lBk
 Wvl79qiFreZhc5Tjz9RUGruw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fca3972fbe8e8509;
	Mon, 28 Dec 2026 01:59:21 +0000
X-Mizu-Trace-ID: fca3972fbe8e8509
X-Migadu-Flow: FLOW_OUT
Message-ID: <1cf2c421-5d8b-4287-be18-32657330428e@linux.dev>
Date: Mon, 28 Dec 2026 09:59:07 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] mm/percpu: shrink obj_exts when profiling or
 kmemcg is disabled
To: Suren Baghdasaryan <surenb@google.com>
Cc: david@kernel.org, vbabka@kernel.org, dennis@kernel.org,
 abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, akpm@linux-foundation.org
References: <20261227192409.3379080-1-surenb@google.com>
 <20261227192409.3379080-4-surenb@google.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261227192409.3379080-4-surenb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Suren

On 2026/12/28 03:24, Suren Baghdasaryan wrote:
> When both CONFIG_MEMCG and CONFIG_MEM_ALLOC_PROFILING are enabled,
> struct pcpuobj_ext contains both a struct obj_cgroup pointer and a
> union codetag_ref. If memory allocation profiling is permanently
> disabled (at boot or after a runtime shutdown) while kmem accounting
> remains enabled, or if cgroup.memory=nokmem is set while profiling is
> supported, every dynamic chunk still allocates the full struct, wasting
> half of its obj_exts vector.
> 
> Mirror struct slabobj_ext by turning struct pcpuobj_ext into a union of
> the two pointer-sized fields and allocating one or two entries per map
> bit depending on which features are active. Wrap the definition in
> NEED_PCPUOBJ_EXT so builds with both configs disabled do not declare an
> empty union.
> 
> When both configs are enabled, record the active entries per chunk in a
> u8 obj_exts_flags bitmask in the existing 2-byte padding hole between
> isolated and start_offset (so struct pcpu_chunk does not grow on
> architectures with 4-byte-aligned int, leaving 1 byte of padding).
> Storing the layout on each chunk avoids changing the stride for chunks
> allocated before a runtime profiling shutdown, while allowing chunks
> allocated afterwards to omit the tag slots as well. The bitmask is set
> once before the chunk is published under pcpu_lock. In builds with
> only one of the configs enabled, the helpers fold to compile-time
> constants with no extra fields or runtime checks.
> 
> Fold the availability check into alloc_pcpuobj_ext() (removing
> need_pcpuobj_ext()) and return true when neither field is needed, so
> a concurrent shutdown cannot produce a spurious allocation failure.
> 
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> Suggested-by: Hao Ge <hao.ge@linux.dev>
> ---
>  mm/percpu-internal.h |  27 +++++++---
>  mm/percpu.c          | 120 ++++++++++++++++++++++++++++++++++---------
>  2 files changed, 117 insertions(+), 30 deletions(-)
> 
> diff --git a/mm/percpu-internal.h b/mm/percpu-internal.h
> index c9cb948f13f5..d55d7bb530f5 100644
> --- a/mm/percpu-internal.h
> +++ b/mm/percpu-internal.h
> @@ -32,17 +32,29 @@ struct pcpu_block_md {
>  	int			nr_bits;	/* total bits responsible for */
>  };
>  
> +#if defined(CONFIG_MEMCG) || defined(CONFIG_MEM_ALLOC_PROFILING)
> +
> +#define NEED_PCPUOBJ_EXT
> +
> +/* Flags are needed only if both configs are enabled */
> +#if defined(CONFIG_MEMCG) && defined(CONFIG_MEM_ALLOC_PROFILING)
> +#define NEED_PCPUOBJ_EXT_FLAGS
> +#endif
> +
>  struct pcpuobj_ext {
> +	/*
> +	 * All elements of the union should be pointer-sized to avoid memory
> +	 * waste.
> +	 */
> +	union {
>  #ifdef CONFIG_MEMCG
> -	struct obj_cgroup	*cgroup;
> +		struct obj_cgroup	*cgroup;
>  #endif
>  #ifdef CONFIG_MEM_ALLOC_PROFILING
> -	union codetag_ref	tag;
> +		union codetag_ref	tag;
>  #endif
> +	};
>  };
> -
> -#if defined(CONFIG_MEMCG) || defined(CONFIG_MEM_ALLOC_PROFILING)
> -#define NEED_PCPUOBJ_EXT
>  #endif
>  
>  struct pcpu_chunk {
> @@ -71,6 +83,9 @@ struct pcpu_chunk {
>  	bool			immutable;	/* no [de]population allowed */
>  	bool			isolated;	/* isolated from active chunk
>  						   slots */
> +#ifdef NEED_PCPUOBJ_EXT_FLAGS
> +	u8			obj_exts_flags;	/* PCPUOBJ_EXT_* flags */

Thanks for your work. Perhaps we can simplify this a bit.
Rather than the u8 obj_exts_flags, we could record the layout
in the low bits of the obj_exts pointer itself, the way folio->mapping
does with FOLIO_MAPPING_*:

#define PCPUOBJ_EXT_CGROUP   BIT(0)
#define PCPUOBJ_EXT_TAG      BIT(1)
#define PCPUOBJ_EXT_FLAGS    (PCPUOBJ_EXT_CGROUP | PCPUOBJ_EXT_TAG)

static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
{
	return (unsigned long)chunk->obj_exts & PCPUOBJ_EXT_FLAGS;
}

static inline struct pcpuobj_ext *pcpu_obj_exts(struct pcpu_chunk *chunk)
{
	return (struct pcpuobj_ext *)((unsigned long)chunk->obj_exts &
				      ~PCPUOBJ_EXT_FLAGS);
}

static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
{
	pcpu_mem_free(pcpu_obj_exts(chunk));
}

and in alloc_pcpuobj_ext(), after a successful zalloc:

	chunk->obj_exts =
		(struct pcpuobj_ext *)((unsigned long)obj_exts | flags);

The vector comes from pcpu_mem_zalloc() (kzalloc/ __vmalloc), so it is
at least pointer-aligned and the two low bits are free.

This way, we may be able to drop the NEED_PCPUOBJ_EXT_FLAGS branch entirely.

Thanks
Best Regards
Hao

> +#endif
>  	int			start_offset;	/* the overlap with the previous
>  						   region to have a page aligned
>  						   base_addr */
> @@ -81,7 +96,7 @@ struct pcpu_chunk {
>  	int			nr_populated;	/* # of populated pages */
>  	int                     nr_empty_pop_pages; /* # of empty populated pages */
>  #ifdef NEED_PCPUOBJ_EXT
> -	struct pcpuobj_ext	*obj_exts;	/* vector of object cgroups */
> +	struct pcpuobj_ext	*obj_exts;	/* vector of object extensions */
>  #endif
>  
>  	unsigned long		populated[];	/* populated bitmap */
> diff --git a/mm/percpu.c b/mm/percpu.c
> index 60439d34040a..fe5a277aa802 100644
> --- a/mm/percpu.c
> +++ b/mm/percpu.c
> @@ -1303,27 +1303,82 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
>  }
>  
>  #ifdef NEED_PCPUOBJ_EXT
> -static inline bool need_pcpuobj_ext(void)
> +#define PCPUOBJ_EXT_CGROUP	BIT(0)
> +#define PCPUOBJ_EXT_TAG		BIT(1)
> +
> +#ifdef NEED_PCPUOBJ_EXT_FLAGS
> +static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
>  {
> -	if (!mem_alloc_profiling_permanently_disabled())
> -		return true;
> -	if (!mem_cgroup_kmem_disabled())
> -		return true;
> -	return false;
> +	return chunk->obj_exts_flags;
> +}
> +
> +static inline void pcpu_obj_ext_set_flags(struct pcpu_chunk *chunk, u8 flags)
> +{
> +	chunk->obj_exts_flags = flags;
> +}
> +#else /* NEED_PCPUOBJ_EXT_FLAGS */
> +static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
> +{
> +	return IS_ENABLED(CONFIG_MEMCG) ? PCPUOBJ_EXT_CGROUP : PCPUOBJ_EXT_TAG;
> +}
> +
> +static inline void pcpu_obj_ext_set_flags(struct pcpu_chunk *chunk, u8 flags)
> +{
> +}
> +#endif /* NEED_PCPUOBJ_EXT_FLAGS */
> +
> +static inline bool pcpu_obj_ext_has_cgroup(struct pcpu_chunk *chunk)
> +{
> +	return pcpu_obj_ext_flags(chunk) & PCPUOBJ_EXT_CGROUP;
> +}
> +
> +static inline bool pcpu_obj_ext_has_tag(struct pcpu_chunk *chunk)
> +{
> +	return pcpu_obj_ext_flags(chunk) & PCPUOBJ_EXT_TAG;
> +}
> +
> +static inline size_t pcpu_obj_ext_stride(u8 flags)
> +{
> +	return !!(flags & PCPUOBJ_EXT_CGROUP) + !!(flags & PCPUOBJ_EXT_TAG);
> +}
> +
> +static inline struct pcpuobj_ext *pcpu_obj_ext(struct pcpu_chunk *chunk,
> +					       int off)
> +{
> +	size_t stride = pcpu_obj_ext_stride(pcpu_obj_ext_flags(chunk));
> +	size_t idx = off >> PCPU_MIN_ALLOC_SHIFT;
> +
> +	return &chunk->obj_exts[idx * stride];
>  }
>  
>  static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk)
>  {
>  	chunk->obj_exts = NULL;
> +	pcpu_obj_ext_set_flags(chunk, 0);
>  }
>  
> +/* Returns false only on allocation failure. */
>  static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
>  {
> +	u8 flags = 0;
> +
> +	if (!mem_cgroup_kmem_disabled())
> +		flags |= PCPUOBJ_EXT_CGROUP;
> +	if (!mem_alloc_profiling_permanently_disabled())
> +		flags |= PCPUOBJ_EXT_TAG;
> +	if (!flags)
> +		return true;
> +
>  	chunk->obj_exts =
>  		pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> +				pcpu_obj_ext_stride(flags) *
>  				sizeof(struct pcpuobj_ext), gfp);
> +	if (!chunk->obj_exts)
> +		return false;
> +
> +	pcpu_obj_ext_set_flags(chunk, flags);
>  
> -	return chunk->obj_exts;
> +	return true;
>  }
>  
>  static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
> @@ -1333,16 +1388,11 @@ static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
>  
>  #else /* NEED_PCPUOBJ_EXT */
>  
> -static inline bool need_pcpuobj_ext(void)
> -{
> -	return false;
> -}
> -
>  static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk) {}
>  
>  static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
>  {
> -	return false;
> +	return true;
>  }
>  
>  static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> @@ -1468,7 +1518,7 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t gfp)
>  	if (!chunk->md_blocks)
>  		goto md_blocks_fail;
>  
> -	if (need_pcpuobj_ext() && !alloc_pcpuobj_ext(chunk, gfp))
> +	if (!alloc_pcpuobj_ext(chunk, gfp))
>  		goto objcg_fail;
>  
>  	pcpu_init_md_blocks(chunk);
> @@ -1614,6 +1664,13 @@ static struct pcpu_chunk *pcpu_chunk_addr_search(void *addr)
>  }
>  
>  #ifdef CONFIG_MEMCG
> +static inline struct obj_cgroup **pcpu_obj_ext_cgroup(struct pcpu_chunk *chunk,
> +						      int off)
> +{
> +	/* If cgroup is present, it comes first. */
> +	return &pcpu_obj_ext(chunk, off)->cgroup;
> +}
> +
>  static bool pcpu_memcg_pre_alloc_hook(size_t full_size, gfp_t gfp,
>  				      struct obj_cgroup **objcgp)
>  {
> @@ -1640,9 +1697,10 @@ static void pcpu_memcg_post_alloc_hook(struct obj_cgroup *objcg,
>  	if (!objcg)
>  		return;
>  
> -	if (likely(chunk && chunk->obj_exts)) {
> +	if (likely(chunk && chunk->obj_exts &&
> +		   pcpu_obj_ext_has_cgroup(chunk))) {
>  		obj_cgroup_get(objcg);
> -		chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup = objcg;
> +		*pcpu_obj_ext_cgroup(chunk, off) = objcg;
>  
>  		rcu_read_lock();
>  		mod_memcg_state(obj_cgroup_memcg(objcg), MEMCG_PERCPU_B,
> @@ -1656,15 +1714,16 @@ static void pcpu_memcg_post_alloc_hook(struct obj_cgroup *objcg,
>  static void pcpu_memcg_free_hook(struct pcpu_chunk *chunk, int off,
>  				 size_t full_size)
>  {
> -	struct obj_cgroup *objcg;
> +	struct obj_cgroup **objcgp, *objcg;
>  
> -	if (unlikely(!chunk->obj_exts))
> +	if (unlikely(!chunk->obj_exts || !pcpu_obj_ext_has_cgroup(chunk)))
>  		return;
>  
> -	objcg = chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup;
> +	objcgp = pcpu_obj_ext_cgroup(chunk, off);
> +	objcg = *objcgp;
>  	if (!objcg)
>  		return;
> -	chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup = NULL;
> +	*objcgp = NULL;
>  
>  	obj_cgroup_uncharge(objcg, full_size);
>  
> @@ -1695,11 +1754,23 @@ static void pcpu_memcg_free_hook(struct pcpu_chunk *chunk, int off,
>  #endif /* CONFIG_MEMCG */
>  
>  #ifdef CONFIG_MEM_ALLOC_PROFILING
> +static inline union codetag_ref *pcpu_obj_ext_tag(struct pcpu_chunk *chunk,
> +						  int off)
> +{
> +	struct pcpuobj_ext *ext = pcpu_obj_ext(chunk, off);
> +
> +	if (pcpu_obj_ext_has_cgroup(chunk))
> +		ext++;
> +
> +	return &ext->tag;
> +}
> +
>  static void pcpu_alloc_tag_alloc_hook(struct pcpu_chunk *chunk, int off,
>  				      size_t full_size)
>  {
> -	if (mem_alloc_profiling_enabled() && likely(chunk->obj_exts)) {
> -		union codetag_ref *ref = &chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].tag;
> +	if (mem_alloc_profiling_enabled() &&
> +	    likely(chunk->obj_exts && pcpu_obj_ext_has_tag(chunk))) {
> +		union codetag_ref *ref = pcpu_obj_ext_tag(chunk, off);
>  
>  		alloc_tag_add(ref, current->alloc_tag, full_size, ref);
>  	}
> @@ -1708,8 +1779,9 @@ static void pcpu_alloc_tag_alloc_hook(struct pcpu_chunk *chunk, int off,
>  static void pcpu_alloc_tag_free_hook(struct pcpu_chunk *chunk, int off,
>  				     size_t full_size)
>  {
> -	if (mem_alloc_profiling_enabled() && likely(chunk->obj_exts)) {
> -		union codetag_ref *ref = &chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].tag;
> +	if (mem_alloc_profiling_enabled() &&
> +	    likely(chunk->obj_exts && pcpu_obj_ext_has_tag(chunk))) {
> +		union codetag_ref *ref = pcpu_obj_ext_tag(chunk, off);
>  
>  		alloc_tag_sub(ref, full_size, ref);
>  	}
