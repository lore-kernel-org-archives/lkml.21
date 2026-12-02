Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239343;
	b=RibRsJBtOWv1GsCMJJlnOqQ1Q+xxjYkomgm/FC+cvjl7fS4JNFLXcR+LDvtl52pCJ3Wi
	 BtTRUXeM16hYlZwKV0+6h6oSH4c3kKDt/QlArcOj2Mpg7CigG/Uj1GsGWcGEnnNrfiGcA
	 sr1VC6w/jPQ46rR548lxnDMMms0mc+KJiKA+X0iYapsLzkCtp0CyvFwBZTSY9ptKRxSRZ
	 DURmaIg2H5zMrojOfKRf/L3Sqimg6m3KKRNZFC4qAQ4H3JsOVFQzP/ZbgbEIvCgGrAb/p
	 FQfvz6Uurn32GI5O6+aAE9PjaswfOlIeFEu8NscuzPjknvGgsqJTZtTL2NJjnTxQdgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239343;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TmfMBhfaad98D9SaPZcz0wnawIPUpdaDdz/dEEwTlDY=;
	b=DGk47leGuHcdf+briZq4dLPoJWjKBl7MAb3J9q29qyHNLbp2CzUUHAcR9AsEeDxoJFRR
	 7evWQqXiS4c0kn6qJEsGxuP1d1QGoNx1Sgb12x9BmXl2PgkJniJg7NPG2YAeFU2LY+fyI
	 kfPpRXVeDaPnshAAqu3jnrwL/x/sqgBr22XIaplgDqddlwPoVHejP+34TjzaaWfT7i3Rs
	 gc+npvImlHqREQceDfEExU3talueA7XEx5xKJjUqBn98aEzrrBwErAmEdN4rd5B5Cgo5O
	 gHOwuSPP+lQPgu0uT1n86m4eLJbTDWGxx2i/mwtxL3exXEbAFoTZmSJDvEdyZVUhqEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ol870kPa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1DC606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ol870kPa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B2401F00896;
	Wed,  2 Dec 2026 19:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796239342;
	bh=TmfMBhfaad98D9SaPZcz0wnawIPUpdaDdz/dEEwTlDY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ol870kPaPA0V8Mky3aCEDsYj9l8mLnjJtgnzrwrsBdYOyCKA6pL5EB4N+t6A8VTnh
	 HryJMPjRkwp9s9qh4c3MufnQFBWkOSTblNgrIOCEYuiseIs40RD7pof/oOehN94H0f
	 OzKdTh1ykQ9+Dl3SuPHZg60YNfts810mqpUPEP2N2MGXSx3v2oHjJUvB/0XzhgcOJV
	 JJTvlfkeTz82eXqmmbogkI9bIDmhmhjOArD1fD5m8cTI/fHKYwsBrqRyMzvCmS0lHE
	 31eqpiqrnkQBVUe68h3ZiIAno2hQqaiEpm7nVdq7VzlqKM8+TV+IqrVYYOGcQR+GWs
	 kZy5jRTv/N3BQ==
Date: Wed, 2 Dec 2026 19:22:20 +0000
From: Harry Yoo <harry@kernel.org>
To: Michal Hocko <mhocko@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
	David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, mhocko@suse.com, Andrew Morton <akpm@linux-foundation.org>, 
	linux-mm@kvack.org, LKML <linux-kernel@vger.kernel.org>, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 07/10] memcg, oom: wait for rcu_call callbacks before
 retrying reclaim
Message-ID: <axBt-bpsIh1CqjJL@thinkstation>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-8-mhocko@kernel.org>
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
In-Reply-To: <20261202095450.296675-8-mhocko@kernel.org>

On Wed, Dec 02, 2026 at 10:54:00AM +0100, Michal Hocko wrote:
> From: Michal Hocko <mhocko@suse.com>
> 
> In a memory cgroup with a small limit, the OOM killer can kill a task
> while most of the limit is taken up by memory that is already queued to
> be freed after an RCU grace period.
> 
> Memory that was passed to call_rcu() stays charged until its callback
> frees it. The task_struct and the credentials of an exited child are
> freed that way. With MMU_GATHER_RCU_TABLE_FREE, so are its page tables.
> Reclaim cannot free such memory, and call_rcu() does not throttle its
> caller.
>
> So tasks that fork short-lived children can fill the limit with
> memory that only waits to be freed. When a charge then fails at the
> limit, try_charge_memcg() reclaims and drains the per-CPU stocks. It
> then calls mem_cgroup_oom() without waiting for a grace period.
> 
> Call rcu_barrier before retrying the charge after unsuccessful reclaim
> (slow path) to reduce this potential issue.
> 
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> ---

I was wondering why we have to call rcu_barrier() for every retry
instead of just once before OOM. Retrying memory won't free page
tables anyway.

Apparently sashiko wondered it too.

>  mm/memcontrol.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 84f4a8fd4d16..a8dd933273c8 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -2800,8 +2800,11 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
>  	if (nr_reclaimed && nr_pages <= (1 << PAGE_ALLOC_COSTLY_ORDER))
>  		goto retry;
>  
> -	if (nr_retries--)
> +	if (nr_retries--) {
> +		/* Wait for any potential call_rcu memory freers */
> +		rcu_barrier();
>  		goto retry;
> +	}
>  
>  	if (gfp_mask & __GFP_RETRY_MAYFAIL)
>  		goto nomem;
> -- 
> 2.56.1

-- 
Cheers,
Harry / Hyeonggon
