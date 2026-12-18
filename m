Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560097;
	b=3IyGK4ukl9iQcr8GjV0rDcmo+QQmP39mZx+HvJp+ZIqvqVm4HYPNC/FTCTH8JD0zoYr6
	 AsUr5lnwxYPMelncl4Ny6s0DtNHSW20gluNBaP77sXTFRDyczhqKBQshOiqRM4/Laq7KL
	 XmTgOIl3LsMQStOdGDqWZ8eXqQsFtbw1+z8Nyx1qIPfKPn9ycF6LAI23s7SSJYbFB8Osy
	 8wipUOpl/cTq1S5LmCfpbyg3FdtJdKju5dbKBHs1u9a8LhWaTyVcCfE10UX4ij4nvQN4s
	 QVlFhpc2ANvylo0RKaOfh0aNWswRcAH3pjGmdy2T7Cg3Y5u9J3/o6bBsLTXE9KhGGBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560097;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=gi/VK/7yNi/lICd9s+1smv1JdbCBk2l67jPTWdvn/To=;
	b=tNfo8u0Fthlz7IROLOv4OiFY4Dg20a0BQGvbUKLBvb0vnD0pIP4+vARvszX3ywaeDT9t
	 j6KZsHfTtONoG1qhMSQYxEACRLWgRcGgMCd2RiOjeylrg5KzaIgasi0Rh/W9BoYPKc+pA
	 oVV5XxRkC65dnqO3N3/nRJOIB+i7wqyWC7FY/UnJo8zD9v8i2qDU2L04EfZlY4xUYBP52
	 DFXyqblkuZzIgUlms+zJdqloFf/Bm4TrdIJuxWIHW5ooqO9KJo9hJqHum4Fkk7LFMGzuF
	 iWd08gO3NpzOHgkH/8Z2QwLakhhOAr2bX/ZpDpiL3/7LXoQFC+hFVYKIl27YdnHv5ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U2Hujt8S;
	arc=none smtp.remote-ip=91.218.175.232
Received: from mta0.migadu.com (out-232.mta0.migadu.com [91.218.175.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35DD606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E35DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U2Hujt8S
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JiuernHadjPCEbqfoRzGRwZasEd1mvFFsZAY2WFz1IA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797560095; v=1; x=1798164895;
 b=U2Hujt8SzjxJRbIek2IJMeMFDIqiVS1SYmRViszx4n/nhPsJkLIgf240LPwa8zjKd5iksENw
 MQfA3mEghsu0XI4LYELAEuSOvPuYyUptcdyvYtmr46nsF7aChEauU3C1jEL0KrM+KQL89kCuNaw
 76nPtLjoydCnu3Qj25Dnsx74=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2efe5315e1de4b0e;
	Fri, 18 Dec 2026 02:14:55 +0000
X-Mizu-Trace-ID: 2efe5315e1de4b0e
X-Migadu-Flow: FLOW_OUT
Message-ID: <8d401388-0640-4c36-ad55-52015b54ad03@linux.dev>
Date: Fri, 18 Dec 2026 10:14:44 +0800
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
Subject: Re: [PATCH 1/2] mm/percpu: move need_pcpuobj_ext() and clean up
 obj_exts ifdefs
To: Suren Baghdasaryan <surenb@google.com>
Cc: david@kernel.org, dennis@kernel.org, abhishekbapat@google.com,
 souravpanda@google.com, tatashin@google.com, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, akpm@linux-foundation.org
References: <20261217164853.3671152-1-surenb@google.com>
 <20261217164853.3671152-2-surenb@google.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261217164853.3671152-2-surenb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 2026/12/18 00:48, Suren Baghdasaryan wrote:
> need_pcpuobj_ext() has no users outside of mm/percpu.c, so move it
> there from mm/percpu-internal.h.
> 
> While at it, wrap obj_exts initialization, allocation and freeing into
> helpers with stubs for !NEED_PCPUOBJ_EXT, to remove the ifdefs from
> pcpu_alloc_first_chunk(), pcpu_alloc_chunk() and pcpu_free_chunk().
> 
> No functional change intended.
> 
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

Reviewed-by: Hao Ge <hao.ge@linux.dev>

> ---
>  mm/percpu-internal.h |  9 ------
>  mm/percpu.c          | 68 +++++++++++++++++++++++++++++++++-----------
>  2 files changed, 51 insertions(+), 26 deletions(-)
> 
> diff --git a/mm/percpu-internal.h b/mm/percpu-internal.h
> index 8cbe039bf847..c9cb948f13f5 100644
> --- a/mm/percpu-internal.h
> +++ b/mm/percpu-internal.h
> @@ -87,15 +87,6 @@ struct pcpu_chunk {
>  	unsigned long		populated[];	/* populated bitmap */
>  };
>  
> -static inline bool need_pcpuobj_ext(void)
> -{
> -	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> -		return true;
> -	if (!mem_cgroup_kmem_disabled())
> -		return true;
> -	return false;
> -}
> -
>  extern spinlock_t pcpu_lock;
>  
>  extern struct list_head *pcpu_chunk_lists;
> diff --git a/mm/percpu.c b/mm/percpu.c
> index 9cae47e985b6..3a42265a79bf 100644
> --- a/mm/percpu.c
> +++ b/mm/percpu.c
> @@ -1301,6 +1301,53 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
>  		pcpu_init_md_block(md_block, PCPU_BITMAP_BLOCK_BITS);
>  }
>  
> +#ifdef NEED_PCPUOBJ_EXT
> +static inline bool need_pcpuobj_ext(void)
> +{
> +	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> +		return true;
> +	if (!mem_cgroup_kmem_disabled())
> +		return true;
> +	return false;
> +}
> +
> +static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk)
> +{
> +	chunk->obj_exts = NULL;
> +}
> +
> +static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
> +{
> +	chunk->obj_exts =
> +		pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> +				sizeof(struct pcpuobj_ext), gfp);
> +
> +	return chunk->obj_exts;
> +}
> +
> +static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
> +{
> +	pcpu_mem_free(chunk->obj_exts);
> +}
> +
> +#else /* NEED_PCPUOBJ_EXT */
> +
> +static inline bool need_pcpuobj_ext(void)
> +{
> +	return false;
> +}
> +
> +static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> +
> +static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
> +{
> +	return false;
> +}
> +
> +static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> +
> +#endif /* NEED_PCPUOBJ_EXT */
> +
>  /**
>   * pcpu_alloc_first_chunk - creates chunks that serve the first chunk
>   * @tmp_addr: the start of the region served
> @@ -1351,10 +1398,8 @@ static struct pcpu_chunk * __init pcpu_alloc_first_chunk(unsigned long tmp_addr,
>  
>  	alloc_size = pcpu_chunk_nr_blocks(chunk) * sizeof(chunk->md_blocks[0]);
>  	chunk->md_blocks = memblock_alloc_or_panic(alloc_size, SMP_CACHE_BYTES);
> -#ifdef NEED_PCPUOBJ_EXT
>  	/* first chunk is free to use */
> -	chunk->obj_exts = NULL;
> -#endif
> +	init_pcpuobj_ext(chunk);
>  	pcpu_init_md_blocks(chunk);
>  
>  	/* manage populated page bitmap */
> @@ -1422,15 +1467,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t gfp)
>  	if (!chunk->md_blocks)
>  		goto md_blocks_fail;
>  
> -#ifdef NEED_PCPUOBJ_EXT
> -	if (need_pcpuobj_ext()) {
> -		chunk->obj_exts =
> -			pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> -					sizeof(struct pcpuobj_ext), gfp);
> -		if (!chunk->obj_exts)
> -			goto objcg_fail;
> -	}
> -#endif
> +	if (need_pcpuobj_ext() && !alloc_pcpuobj_ext(chunk, gfp))
> +		goto objcg_fail;
>  
>  	pcpu_init_md_blocks(chunk);
>  
> @@ -1439,10 +1477,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t gfp)
>  
>  	return chunk;
>  
> -#ifdef NEED_PCPUOBJ_EXT
>  objcg_fail:
>  	pcpu_mem_free(chunk->md_blocks);
> -#endif
>  md_blocks_fail:
>  	pcpu_mem_free(chunk->bound_map);
>  bound_map_fail:
> @@ -1457,9 +1493,7 @@ static void pcpu_free_chunk(struct pcpu_chunk *chunk)
>  {
>  	if (!chunk)
>  		return;
> -#ifdef NEED_PCPUOBJ_EXT
> -	pcpu_mem_free(chunk->obj_exts);
> -#endif
> +	free_pcpuobj_ext(chunk);
>  	pcpu_mem_free(chunk->md_blocks);
>  	pcpu_mem_free(chunk->bound_map);
>  	pcpu_mem_free(chunk->alloc_map);
