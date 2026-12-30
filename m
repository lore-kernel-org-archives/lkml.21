Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632640;
	b=XHYcj+gABkpAswiGNjYsuFTOcGtEWuWamLQtMzO78iz9xgEMb8eIuQtF4AdxmspMKegs
	 JqRQK70FO+9iImgZKTLXfZyiubxiYi+gOj3lz2cwOxurJ+BnyKDM281T1T9LZL67my/Br
	 Nm/+SuzBjG04YYlizbXuKKPlbJJeZ54nK/TA2OzYKlMgQ3RpLwbkaSeTVnrLUrtt8KfNv
	 cJHRtXiu4jFPGsjYGIyXQtbYophRSYz82q4bKB+yMG4jjfWmrgDTaacG22K+NljchpI9r
	 ZCYMRmxltXZ2K1VTRDnKSIJ1p9y4KsqZCsSLL82Hnb/tfRYE45JDg+xk3nhYXyPp6nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632640;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wB7ui2HUQnQlCKBCAUHsbwUYFzPDKWvrOBEwST0RSn0=;
	b=VqbE2odjz/K3SItCRKl3U9N8JOMsBcbgnYb/q8Db/3PO9fSZIFn4awQgAeTVBw9xDuBT
	 tmfWIOLulHYvxjwSwJa2XGhbeOE+uAaGlIQyO9jzhkpOYBCA501MHuyXtRLX7BHaI+hp9
	 TNw+CkY8750y9vDZwRqT96DHDwUPu+ZEoOTX8uznZFv7/9+f4/EvETGYKKqDr/bUWBnuD
	 ImsOST9arP9fHSlas7+3A46H3MCWHNqpGmrohC01b3B0VmaasMA+VJ2j/Dn7kpxQOpf9c
	 jfqThBt/iuUYuXTDijvEiS06Z1+D6pbieQKQqGOA1NiShiFh8j3up8L0FReNmMX4yNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JmW1dMIA;
	arc=none smtp.remote-ip=91.218.175.218
Received: from out-218.mta0.migadu.com (out-218.mta0.migadu.com [91.218.175.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E0F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JmW1dMIA
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=n+/PoAk7FVCCXyzCxWxEfItTHDMdx9lzCU1O7RjD3TY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798632636; v=1; x=1799237436;
 b=JmW1dMIA6Tp9jHb3Hcp85/VGKyaHtrVX9K1PiGH9E7HoCQguzd7u0SlUk0o2kPFvd4JBrQ2c
 1ZQgDo02TSycUjgJpoiKzXZnB2e2QwxCckyAhPcn0cmyWWjFERI+wIWQJd+K6GpzZK9c1ZKf3LC
 OA4AIZzEIRuCk8195kqQvk/E=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 20acdec68f91c2b6;
	Wed, 30 Dec 2026 12:10:34 +0000
X-Mizu-Trace-ID: 20acdec68f91c2b6
X-Migadu-Flow: FLOW_OUT
From: Hao Li <hao.li@linux.dev>
To: Junseo Lim <zirajs7@gmail.com>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/slub: cap the number of sheaves in each barn
Date: Wed, 30 Dec 2026 04:10:23 -0800
Message-ID: <2e8cd90a-1990-4148-adbb-953b881bf9c0@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221112846.17064-1-zirajs7@gmail.com>
References: <20261221112846.17064-1-zirajs7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 21, 2026 at 08:28:46PM +0900, Junseo Lim wrote:
> During __pcs_replace_empty_main(), the per-CPU sheaf lock is released
> while an empty sheaf is refilled. Other tasks can enter the same path
> and obtain or allocate more sheaves before the first task returns.
> The recovery paths then put those sheaves into the barn without
> enforcing an overall limit. Although this recovery path is uncommon,
> a userspace workload can trigger it repeatedly, causing the barn
> to grow well beyond its intended limits.
> 
> Enforce a hard limit of 20 sheaves per barn, counting its full, empty,
> and partial sheaves. Once the limit is reached, free the returned sheaf
> instead, flushing its objects first if it is full.
> 
> Fixes: 2d517aa09bbc ("slab: add opt-in caching layer of percpu sheaves")
> Signed-off-by: Junseo Lim <zirajs7@gmail.com>
> ---
> changelog
> v1 -> v2:
> - Drop the eviction of an empty sheaf in barn_put_full_sheaf() (Harry Yoo)
> 
> v1: https://lore.kernel.org/linux-mm/20261208140254.6380-1-zirajs7@gmail.com/
> 
> I tried limiting each list to 2*MAX_{FULL,EMPTY}_SHEAVES in
> barn_put_{full,empty}_sheaf() respectively, but this still allowed some
> overshooting in the adversarial workload. In 20 runs, all of them got up
> to a total of 40, and two even exceeded that bound, by 7 and 20. So
> while this limits the overshooting to some extent, there are still
> interleavings like the one Hao pointed out, where
> barn_replace_empty_sheaf() turns a full sheaf into an empty one without
> checking the limit.
> 
> To ensure the hard limit, checking the total of full, empty and partial
> sheaves under barn->lock is reliable, and it has little overhead from
> what I've tested. In the regular alloc/free paths, the total stays
> within 10 unless there is a race, since a new sheaf is only added when
> the barn has no empty sheaf and nr_full is below its limit. So a cap of
> 20 still leaves some room for rare races. It is also the most that
> rcu_free_sheaf() would normally leave in the barn (10 full and 10
> empty).
> 
> With this patch, the total stayed at or below 20 in 20 runs of the same
> workload.
> 
> hackbench -T -g 16 -l 30000, 15 runs after one warm-up run:
> 
>                          mean (s)   stddev (s)
>   unpatched                6.2067       0.0242
>   patched                  6.1984       0.0363
> 
> One thing I left as is: at the cap, a sheaf can be flushed and freed with
> cpu_sheaves->lock held, as Sashiko pointed out. It only happens at the
> cap and keeps the callers simple, but I can defer it if you prefer.
> 
> If there is a better benchmark for this, please let me know.

Maybe you can try the https://github.com/antonblanchard/will-it-scale
Its mmap testcase could be more sensitive to slab performance.

For a change to the alloc/free behavior like this, I'm not quite sure if it
might introduce any unexpected regressions. CONFIG_SLUB_STATS can provide
detailed data on slab behavior.

> 
>  mm/slub.c | 78 ++++++++++++++++++++++++++++++++++++-------------------
>  1 file changed, 51 insertions(+), 27 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index 45e077c7526c..3e9561906c21 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -448,6 +448,7 @@ void stat_add(const struct kmem_cache *s, enum stat_item si, int v)
>  
>  #define MAX_FULL_SHEAVES	10
>  #define MAX_EMPTY_SHEAVES	10
> +#define MAX_BARN_SHEAVES	(MAX_FULL_SHEAVES + MAX_EMPTY_SHEAVES)
>  
>  struct node_barn {
>  	spinlock_t lock;
> @@ -3198,8 +3199,8 @@ static struct slab_sheaf *barn_get_empty_sheaf(struct node_barn *barn,
>  
>  /*
>   * The following two functions are used mainly in cases where we have to undo an
> - * intended action due to a race or cpu migration. Thus they do not check the
> - * empty or full sheaf limits for simplicity.
> + * intended action due to a race or cpu migration. The put helpers limit
> + * the total number of sheaves in the barn.
>   */
>  
>  static void barn_put_empty_sheaf(struct node_barn *barn, struct slab_sheaf *sheaf)
> @@ -3208,22 +3209,38 @@ static void barn_put_empty_sheaf(struct node_barn *barn, struct slab_sheaf *shea
>  
>  	spin_lock_irqsave(&barn->lock, flags);
>  
> -	list_add(&sheaf->barn_list, &barn->sheaves_empty);
> -	barn->nr_empty++;
> +	if (barn->nr_empty + barn->nr_full +
> +	    !!barn->sheaf_partial < MAX_BARN_SHEAVES) {
> +		list_add(&sheaf->barn_list, &barn->sheaves_empty);
> +		barn->nr_empty++;
> +		spin_unlock_irqrestore(&barn->lock, flags);
> +		return;
> +	}
>  
>  	spin_unlock_irqrestore(&barn->lock, flags);
> +	free_empty_sheaf(sheaf->cache, sheaf);
>  }
>  
> -static void barn_put_full_sheaf(struct node_barn *barn, struct slab_sheaf *sheaf)
> +static bool barn_put_full_sheaf(struct node_barn *barn, struct slab_sheaf *sheaf)
>  {
>  	unsigned long flags;
>  
>  	spin_lock_irqsave(&barn->lock, flags);
>  
> -	list_add(&sheaf->barn_list, &barn->sheaves_full);
> -	barn->nr_full++;
> +	if (barn->nr_empty + barn->nr_full +
> +	    !!barn->sheaf_partial < MAX_BARN_SHEAVES) {
> +		list_add(&sheaf->barn_list, &barn->sheaves_full);
> +		barn->nr_full++;
> +		spin_unlock_irqrestore(&barn->lock, flags);
> +		return true;
> +	}
>  
>  	spin_unlock_irqrestore(&barn->lock, flags);
> +
> +	sheaf_flush_unused(sheaf->cache, sheaf);
> +	free_empty_sheaf(sheaf->cache, sheaf);
> +
> +	return false;
>  }
>  
>  static struct slab_sheaf *barn_get_full_or_empty_sheaf(struct node_barn *barn)
> @@ -4828,9 +4845,8 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
>  
>  	/*
>  	 * If we put any empty or full sheaf to the barn below, it's due to
> -	 * racing or being migrated to a different cpu. Breaching the barn's
> -	 * sheaf limits should be thus rare enough so just ignore them to
> -	 * simplify the recovery.
> +	 * racing or being migrated to a different cpu. The put helpers
> +	 * discard excess sheaves to keep the barn within its total limit.
>  	 */
>  
>  	if (pcs->main->size == 0) {
> @@ -4854,8 +4870,10 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
>  	}
>  
>  barn_put:
> -	barn_put_full_sheaf(barn, full);
> -	stat(s, BARN_PUT);
> +	if (barn_put_full_sheaf(barn, full))
> +		stat(s, BARN_PUT);
> +	else
> +		stat(s, BARN_PUT_FAIL);
>  
>  	return pcs;
>  }
> @@ -5344,8 +5362,10 @@ void kmem_cache_return_sheaf(struct kmem_cache *s, gfp_t gfp,
>  		return;
>  	}
>  
> -	barn_put_full_sheaf(barn, sheaf);
> -	stat(s, BARN_PUT);
> +	if (barn_put_full_sheaf(barn, sheaf))
> +		stat(s, BARN_PUT);
> +	else
> +		stat(s, BARN_PUT_FAIL);
>  }
>  
>  /*
> @@ -5953,14 +5973,14 @@ static void __slab_free(struct kmem_cache *s, struct slab *slab,
>   * the empty sheaf, we need to handle some unlikely but possible cases.
>   *
>   * If we put any sheaf to barn here, it's because we were interrupted or have
> - * been migrated to a different cpu, which should be rare enough so just ignore
> - * the barn's limits to simplify the handling.
> + * been migrated to a different cpu. The put helpers discard excess sheaves
> + * to keep the barn within its total limit.
>   *
>   * An alternative scenario that gets us here is when we fail
>   * barn_replace_full_sheaf(), because there's no empty sheaf available in the
> - * barn, so we had to allocate it by alloc_empty_sheaf(). But because we saw the
> - * limit on full sheaves was not exceeded, we assume it didn't change and just
> - * put the full sheaf there.
> + * barn, so we had to allocate it by alloc_empty_sheaf(). If the barn is full
> + * when we return the displaced full sheaf, barn_put_full_sheaf() flushes and
> + * frees it.
>   */
>  static void __pcs_install_empty_sheaf(struct kmem_cache *s,
>  		struct slub_percpu_sheaves *pcs, struct slab_sheaf *empty,
> @@ -5995,9 +6015,11 @@ static void __pcs_install_empty_sheaf(struct kmem_cache *s,
>  	 * We probably failed barn_replace_full_sheaf() due to no empty sheaf
>  	 * available there, but we allocated one, so finish the job.
>  	 */
> -	barn_put_full_sheaf(barn, pcs->main);
> -	stat(s, BARN_PUT);
> -	pcs->main = empty;
> +	swap(pcs->main, empty);
> +	if (barn_put_full_sheaf(barn, empty))
> +		stat(s, BARN_PUT);
> +	else
> +		stat(s, BARN_PUT_FAIL);
>  }
>  
>  /*
> @@ -6191,14 +6213,16 @@ static void rcu_free_sheaf(struct rcu_head *head)
>  		goto empty;
>  
>  	/*
> -	 * Checking nr_full/nr_empty outside lock avoids contention in case the
> -	 * barn is at the respective limit. Due to the race we might go over the
> -	 * limit but that should be rare and harmless.
> +	 * Checking nr_full outside the lock avoids contention when the full
> +	 * list is at its limit. The put helper enforces the total limit
> +	 * under the lock.
>  	 */
>  
>  	if (data_race(barn->nr_full) < MAX_FULL_SHEAVES) {
> -		stat(s, BARN_PUT);
> -		barn_put_full_sheaf(barn, sheaf);
> +		if (barn_put_full_sheaf(barn, sheaf))
> +			stat(s, BARN_PUT);
> +		else
> +			stat(s, BARN_PUT_FAIL);
>  		return;
>  	}
>  
> -- 
> 2.56.1
> 
