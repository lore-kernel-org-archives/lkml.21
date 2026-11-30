Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049801;
	b=jQZ/H04WoUdNszCHPIDjesXx4KdeT0rMfQ0Pym7PxHslgdxiHH41YIJsK7H+hYxba9Cp
	 bgE/jiz1ixevzIxzyDq/l7cMtBqHxDQuashBuR+nurZrq4MQWadjVn4qO+O3dG7+Coi/V
	 6k7WEbGeAzYhGe0Rr4OVxCVsCo1TKjq4LP6hehxnodl0/HhVoOlUIhCXlE8K7SwCeF3Iz
	 EJwteZKA8SOP93ZEr/0RpbaNPMRrDyaKdsF29ujBRD9YgkYOecocr/ZIr18TdbFKy6zaV
	 l30gv+i7CnEq8C8Ousql6UIpp/8LZqZD0tEYRkwRQ/1o2HZuPeXovUUvZBpZqPDNYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7SC7umqrVVgDk/XLEXpKi4KJQFV8bcdSVHuLve0PVVg=;
	b=SkdT+4fmBQ1MfSIajJT4aWeFgD+0GcApteHBlMFyHy26TFOnUed0vhs4CQCg+ga6qjI+
	 p+dubTpiz6youBOz61A/GyzSPcfKkFVp5c+WjJaAH4sxJ2FW55Y4cbnGD+1fjT8jXqHWu
	 Ra9j1Pj6U4z9tI4E3ubtLWpeWW6TT9ANgz2TNxZ2KjZBYqF2Zh2C74ONtTtJH/9tYgwhL
	 O/KE+COvJUBypK6yqlVHRtkqB0OkUZUS6D2r1RtjDl4+vamvWIuLJIvWvjSUjwoVWhyI4
	 AAa4dvMtKS7rGbeT1a83pzEvoudy6Ua6Tlwzpl4KsL0ySWJ9jTMc5zDgT1yhyMXJQcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pD0wJMSz;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CD7606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CD7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pD0wJMSz
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso4164431b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796049800; x=1796654600; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7SC7umqrVVgDk/XLEXpKi4KJQFV8bcdSVHuLve0PVVg=;
        b=pD0wJMSzauKFbXg7Dp3BKHWZZAMxMOQIlseCMJV9Qy3d6OlxVb4bQfAZPaT44MsyG1
         MiYA+UUf7xyCzHoeA/wjiVnowRCgajhBrBvZsz9QKLHPqgVKYrvfElb0u4InUS28V158
         KAsB+1Wedu7RvESS/kjmS9ft8B2i6zDXGCfcDzrqLnoYD/5LJ6GXqzk/BdjalurzV5LK
         P7resjEQfDxovEz0Rax5RzRwLcTNT8PLetGeiGyM9R37GLN9BW0a9xoWE2prxcDzBkcM
         BWHM+I1EyiTE2XvGwDWuSnprl233BVs9aIaql3q4w6tWnj7NVDg5g+daM3O3nAedcabE
         SFMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049800; x=1796654600;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7SC7umqrVVgDk/XLEXpKi4KJQFV8bcdSVHuLve0PVVg=;
        b=fcfQPiCWQhkCb7T4twmdOTeKZvw2cAMg4t64ACzUZAF47bnr8hTzw1uNtwiG6xCFkj
         pzOUsMsvZFbZ0S0r8PJmckjYJKF4GsmSn0e/UUiJpbKdXjxpogD2UbNSSzPizYntOUBK
         paI123SYKV9mZfx2wr8SiKzNnt5nhrhKTUT/Sdu+HcUOkRK3jT0UyU179PPmKRQQSYtc
         CdEjJbtne53OoD3pf7NwNkA0EAXzTDQePQhd0EuWm375Dx96azS+rQvm92BKzup1Omnr
         7dB8scN6cT1Ve22Fcxw4CLrbEW/JVwEkpfuiWEA8Au2AjGRE8nQ5wK/LAQzs+dzljir8
         nupA==
X-Forwarded-Encrypted: i=1; AL+hErEE515q9Oy6r6Kr+uCJe2ZhuNng0sDZov5aD5jXXLEI7wi6u7KjrOEomgqFj5TLM3F/Uqkdic06LDCawBM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/phV/0ftsh4qWFxyUjkeimEAs3Ui98e5MmzuDi7BWQF/ytIe6W
	lKgaOvqbUv4e5mLNvmgwsyTQmYFVU6emCpStOZJ9mCRfFXY+A6HEFfe4
X-Gm-Gg: AZFdTZcZ0D1zOQy+wGtS3u5UL8prxnIs+2Uxj6R50DDCU1uNSpGlsAFUv8GRNwMiYtk
	4OgENvFJCPeZ2pHQUwJmEyTBR0/lPRKl4rH6wrKRdJqtXcOX8Xr+BSFoUVA9ZWmUl0l/LtWCyY6
	CmNwxDaWTN+7FnqJa3xJjljciEauPH/X47zzSyDtK7iFfc37ojXIj5pgcEuVf7S9S8kqVl6ZX23
	QRXnRAvSJRoTj79lj65TOT9qup64RBlyUJVv0p0J7iEjKSPlS9tyVOYFaEMMaN+lXOY353UB3YB
	0WDqBLyxmerh7cxLMp1CSyJsMd3IzW66GHcwAyvcu7exyOjR1ynns6qijffdmTwcdnxc8kOmr7I
	brm/jFXTdqkYekhR3XGablmZInkUC9nC5H9qlh8cguYXPYhf8k/Tss3PcqxOvvJ7oH6Uxh+79xC
	v+syj4hTm7vNhU9g/+Yls+boCbWdgngmttBaOEOhpyX7EyyVIHsZLqG8QJS/9dsGGVn8uO/PG+H
	GJqW1pHoGPYnNwY4P827lVoIu+PdLG2x9HiFKYKvlCqZiSf9lSM8nzuUEOePVcGB5VTA6ybLjsi
	Bd9W3Nb8adtB/JSzV+SHLJHnrdtOyB7smk6r6oRylD3CHA==
X-Received: by 2002:a05:6a00:23d6:b0:89e:8242:f35f with SMTP id d2e1a72fcca58-8c87bdb52cemr36411718b3a.13.1796049800278;
        Mon, 30 Nov 2026 06:43:20 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cfafsm18222438b3a.50.2026.11.30.06.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:43:19 -0800 (PST)
Date: Mon, 30 Nov 2026 22:42:54 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: kasong@tencent.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
	Yu Zhao <yuzhao@google.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Kairui Song <ryncsn@gmail.com>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, Tianyi Chen <hi@tychen.cc>, 
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v6 07/18] mm/mglru: frequency guided workingset promotion
 (MGLRU-FG)
Message-ID: <04b1403e-8c34-4045-a75f-6c40df113af3@gmail.com>
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-7-8ffea39934a6@tencent.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-mglru-fg-v6-7-8ffea39934a6@tencent.com>

On Tue, Nov 24, 2026 at 02:52:59AM +0800, Kairui Song via B4 Relay wrote:
> From: Kairui Song <kasong@tencent.com>
>
> [...]
>
> diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> index 4e85bb520f76..27ba7fa6ddd6 100644
> --- a/include/linux/mmzone.h
> +++ b/include/linux/mmzone.h
> @@ -453,57 +453,103 @@ enum lruvec_flags {
>  #define MAX_NR_GENS		4U
>
>  /*
> - * Each generation is divided into multiple tiers. A folio accessed N times
> - * through file descriptors is in tier order_base_2(N). A folio in the first
> - * tier (N=0,1) is marked by PG_referenced unless it was faulted in through page
> - * tables or read ahead. A folio in the last tier (MAX_NR_TIERS-1) is marked by
> - * PG_workingset. A folio in any other tier (1<N<5) between the first and last
> - * is marked by additional bits of LRU_REFS_WIDTH in folio->flags.
> + * Each generation is divided into multiple tiers. A folio's referenced
> + * count maps to a tier as shown below (with one extra refs bit):
>   *
> - * In contrast to moving across generations which requires the LRU lock, moving
> - * across tiers only involves atomic operations on folio->flags and therefore
> - * has a negligible cost in the buffered access path. In the eviction path,
> - * comparisons of refaulted/(evicted+protected) from the first tier and the rest
> - * infer whether folios accessed multiple times through file descriptors are
> - * statistically hot and thus worth protecting.
> + * MGLRU (frequency guidance)
> + *  Refs  Tier  |- Refs: observed accesses, capped on promotion.
> + *   0      0   |- Mostly cold pages, readahead, etc. [1]
> + *   1      0   |= LRU_REFS_REFERENCED: Used at least once. [2]
> + * -WORKINGSET-+|- Workingset floor, unless explicitly reset. [3]
> + *   2      1<-+|= LRU_REFS_WORKINGSET: Classical workingset, accessed twice, protected. [4]
> + *   3      2   |- LRU_REFS_PROTECTED: Protected workingset, promoted pages capped at here. [5]
> + *   4      2   |
> + *   5      3   |- The tier here is MAX_NR_TIERS - 1
> + *   6      3   |
> + *   7      3   |= LRU_REFS_MAX: Promotion candidate. [6]
> + * -PROMOTION->-/
>   *

Excellent design! Unifying the scattered PG_referenced and PG_workingset
bits. Thank you very much for your hard work.

>
> [...]
>
> +/**
> + * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote it.
> + * @folio: The folio being accessed.
> + * @flags: The type of ref: FD access, or mapped access optionally with
> + * executable access.
> + *
> + * Used by both cache access (flags == 0) and page table access (flags ==
> + * LRU_REF_MAPPED, optionally with LRU_REF_EXEC).
> + * Context: The caller must keep the folio alive by a reference or the page
> + * table lock of a mapped folio.
> + */
> +void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
> +{
> +	int max_gen;
> +	int type, refs, old_gen, gen;
> +	unsigned long new_flags, old_flags, max_seq;
> +	struct lru_gen_folio *lrugen;
> +	struct lruvec *lruvec = NULL;
> +
> +	type = folio_is_file_lru(folio);
> +	old_flags = READ_ONCE(*folio_flags(folio, 0));
> +	do {
> +		new_flags = old_flags;
> +		old_gen = lru_get_gen_flags(old_flags);
> +		refs = lru_get_refs_flags(old_flags) + 1;
> +		gen = old_gen;
> +		if (old_gen < 0)
> +			goto out;
> +		/*
> +		 * Lock the lruvec if the folio is on-list. We are already
> +		 * doing lazy promotion so in theory we don't need this,
> +		 * but for now, concurrent aging would still corrupt the
> +		 * size counters.  This is a temporary limitation and
> +		 * will be lifted very soon, so the lock here is not a
> +		 * performance concern.
> +		 */
> +		if (!lruvec) {
> +			lruvec = lruvec_live_lock_irq(folio_lruvec(folio));
> +			lrugen = &lruvec->lrugen;
>  		}
> +		max_seq = READ_ONCE(lrugen->max_seq);
> +		max_gen = lru_gen_from_seq(max_seq);
> +		if (old_gen == max_gen)
> +			goto out;
>
> -		folio_set_lru_refs(folio, 1);
> -		return false;
> -	}
> +		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
> +			/* Promote second page table access or executable */
> +			if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
> +				gen = max_gen;
> +			/* First access only defers eviction of an old generation */
> +			else if (lru_gen_is_old(lruvec, type, old_gen))
> +				gen = (old_gen + 1) % MAX_NR_GENS;
> +			refs = min(refs, LRU_REFS_PROTECTED);
> +		} else if (refs > LRU_REFS_MAX) {
> +			/* LRU refs counting overflow, bump the gen */
> +			gen = (old_gen + 1) % MAX_NR_GENS;
> +			refs = LRU_REFS_PROTECTED;
> +		} else if (lru_gen_is_old(lruvec, type, old_gen) &&
> +			   lru_refs_is_workingset(refs)) {
> +			/* Defer eviction of just accessed workingset */
> +			gen = (old_gen + 1) % MAX_NR_GENS;
> +			refs = min(refs, LRU_REFS_PROTECTED);
> +		}
> +out:
> +		refs = min(refs, LRU_REFS_MAX);
> +		lru_set_refs_flags(&new_flags, refs);
> +		if (gen != old_gen)
> +			lru_set_gen_flags(&new_flags, gen);
> +		if (new_flags == old_flags)
> +			break;
> +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
>
> -	/* Promote on second access */
> -	if (folio_lru_refs(folio) > 1) {
> -		folio_set_workingset(folio);
> -		folio_set_lru_refs(folio, 0);
> -	} else {
> -		folio_mark_accessed(folio);
> -	}
> -	return true;
> +	if (gen != old_gen)
> +		lru_gen_update_size(lruvec, folio, old_gen, gen);
> +	if (lruvec)
> +		lruvec_unlock_irq(lruvec);
> +}
> +
> +/**
> + * folio_inc_lru_refs_walk - Update the folio's LRU refs and lazily promote it.
> + * @folio: The folio.
> + * @lruvec: The lruvec the folio belongs to.
> + * @vma_flags: The flags of the VMA being walked.
> + * @new_gen: The gen the folio is moved to; may be unchanged.
> + * @type: Returns the folio's type: file or anon.
> + *
> + * Similar to folio_inc_lru_refs(), but for the page table walker and the
> + * look-around. The LRU size accounting is batched by the caller for
> + * better performance.
> + *
> + * Return: The old generation the folio belongs to if the folio is still
> + * on the LRU and not in the newest generation, or -1 otherwise. -1 means
> + * the folio should not be promoted and @new_gen is not set.
> + */
> +static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
> +				   const vma_flags_t *vma_flags,
> +				   int *new_gen, int *type)
> +{
> +	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> +	int refs, gen, max_gen, ret;
> +	unsigned long max_seq;
> +
> +	do {
> +		max_seq = READ_ONCE(lruvec->lrugen.max_seq);
> +		max_gen = lru_gen_from_seq(max_seq);
> +		gen = lru_get_gen_flags(old_flags);
> +		refs = lru_get_refs_flags(old_flags) + 1;
> +		*type = folio_flags_is_file_lru(&old_flags);
> +		new_flags = old_flags;
> +
> +		if (gen >= 0 && gen != max_gen) {
> +			ret = gen;
> +			/* Promote second page table access or executable */
> +			if (lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags))
> +				*new_gen = max_gen;
> +			/* First access only defers eviction of an old generation */
> +			else if (lru_gen_is_old(lruvec, *type, gen))
> +				*new_gen = (gen + 1) % MAX_NR_GENS;
> +			else
> +				*new_gen = gen;
> +			lru_set_gen_flags(&new_flags, *new_gen);

I see that when folio_inc_lru_refs() sets gen, it checks
`if (gen != old_gen)`, a similar check may be needed here as well.

> +			lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));

The old refs may also already be equal to LRU_REFS_PROTECTED, do we need
to check that as well?

But I also looked at the implementation code for
lru_set_gen_flags()/lru_set_refs_flags(), which are simple clear/set
operations, so I'm wondering whether the check is really necessary?

> +		} else {
> +			ret = -1;
> +			lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_MAX));
> +		}
> +		if (new_flags == old_flags)
> +			break;
> +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> +
> +	return ret;
> +}
> +
> +/**
> + * folio_inc_lru_refs_isolated - Update the folio's LRU refs
> + * @folio: The folio.
> + * @vma_flags: The flags of all the VMAs that referenced the folio.
> + *
> + * Similar to folio_inc_lru_refs(), but the folio is isolated.  Only used
> + * on mapped folios upon the final eviction RMAP walk. Since the folio is
> + * isolated, folio promotion needs to be done by the caller.
> + *
> + * Return: true if the caller should activate the folio, false to put it
> + * back in an older gen and wait for a second chance.
> + */
> +static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
> +{
> +	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> +	unsigned int refs;
> +
> +	do {
> +		new_flags = old_flags;
> +		refs = lru_get_refs_flags(old_flags) + 1;
> +		lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));

When the old refs already be equal to LRU_REFS_PROTECTED, the following
checks may also be needed.

		if (new_flags == old_flags)
			break;

> +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> +	/* Promote second page table access or executable */
> +	return lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags);
>  }

--
Cheers,
Vernon
