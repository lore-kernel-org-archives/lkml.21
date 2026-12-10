Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923390;
	b=uf+MCjSkw9SlxZS+kZzJkdmt+z1Kd/Vyy4zsH6V3Xt4zJDOkJouF2IvFxWvbQSMFtYSL
	 dvJe9L1r9dirRm0/l2b3ved6FnyDjsVyqwu0weDOaQ9Hq1nbZzpq4zxVrTnVCmaAlH93z
	 WkTvzUMguQI2ynd4bn/v+wnT96TY4bhFo8Byv5LhZpuWVkYKqP4H3CJpEQ5hEjQeUZLtl
	 OUbnsg9R1qyjTR2zOnxlHXDkg5PNVZ1BwclvUbf8W0Qa53s8Zn/l352oOKmxSWrddAQ+Z
	 /pao5RIkLKmp6YWbvGtgCp+jMYS0AUgSY3ikGYmSz0Em+LKaL2E7ardO5POZBI7jxXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923390;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iLkt5siwNHOWb7WS7x6Va2YA8sJSsh7a+fhMOm6EfVo=;
	b=OW9VuY1ph8fe31D1hfOONLOjX3zPiaOOY9I5nPvN7eXDDpZcVbhDTmxFfqzeFM5tPtRx
	 Gx2Rq8EQPPCRd/7djyuUsnZKlpyuQaPJlcyhi9tbPCEXQsm2Qd6BL1dedMx3OFV2rzU/m
	 eRfxWDlYMVzNeCOWf4W1jz8cA1NeLeID8PXKBKvMWlpgRZg85fMZtaf6s2JG7DEjWYmHm
	 JohVwQrL1kFZcAlL7zQAMfmsNFN1WwMLmdFiGAj+/kXtPks48iDNQsm38Ba2V+83xGa0S
	 SM1iO5avkphSvehlh19PND4kPpJ9cMUx1yAyL9BZwly2XycKtruRPg73Q5VfqFTDJpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeW5IdDt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B339E606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeW5IdDt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27CF01F0092B;
	Thu, 10 Dec 2026 17:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923390;
	bh=iLkt5siwNHOWb7WS7x6Va2YA8sJSsh7a+fhMOm6EfVo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SeW5IdDt/A9/QUQsbXJx0fpQCDIRVx2OBEg/lhBftALd5o82GiJNi7MFd0jFbDhSo
	 //ZYaVGQhdIO9sSfrVvJOoKqijH7qpRqYyCUWM18X66RXWtLvJIOVEs3GhKMzNVlOZ
	 xc+li62PedehF8UR9oa7ZbiBcOfgt75jCnQQWF1BcSb81ZMxzNogvte7E9rzfRgghF
	 9nqU3Wa8QJXH7vmhNL0MtOcTBG32/1VKiXURlvWZO7LOGOm6Bf5g2eY7HC990d/R5h
	 oSwHFQ7i9x9VCprypPxaOdwBZ2Kqqkv5+XIFo3206UlgjymAY5bRtPYK5xXoOGKNX8
	 xafetk2kaEjww==
Date: Thu, 10 Dec 2026 17:23:08 +0000
From: Harry Yoo <harry@kernel.org>
To: Hao Li <hao.li@linux.dev>
Cc: vbabka@kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
	cl@gentwo.org, rientjes@google.com, roman.gushchin@linux.dev, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH slab/for-next 1/2] mm/slab: don't set SLAB_MAY_ACCOUNT
 for kmalloc cache copies
Message-ID: <axrfGQTyFVpxAcvB@minisforum>
References: <20261210124722.154275-1-hao.li@linux.dev>
 <20261210124722.154275-2-hao.li@linux.dev>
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
In-Reply-To: <20261210124722.154275-2-hao.li@linux.dev>

On Thu, Dec 10, 2026 at 12:47:05PM +0000, Hao Li wrote:
> When slab_tiny is enabled, KMALLOC_RECLAIM is an alias of
> KMALLOC_NORMAL, so SLAB_MAY_ACCOUNT needs to be set.
> 
> However, the current code also sets SLAB_MAY_ACCOUNT for
> KMALLOC_PARTITION_START+1..15. This is unnecessary because no
> __GFP_ACCOUNT allocations can reach them, so we should exclude this
> case.
> 
> Signed-off-by: Hao Li <hao.li@linux.dev>
> ---
> The Fixes: tag is omitted because, although the initial logic came
> from commit 7def2e8549e5, the recent commits ec81fa8f7dbc and
> 08c78a6d33af have changed the code structure, and these two commits
> are not in mainline yet. Mainline is not affected either, since
> slab_tiny can't be enabled together with partition caches there.
> Therefore, a Fixes: tag does not seem necessary here.
> ---
>  mm/slab_common.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/slab_common.c b/mm/slab_common.c
> index 464695504248..2c36aa74787f 100644
> --- a/mm/slab_common.c
> +++ b/mm/slab_common.c
> @@ -1017,7 +1017,7 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
>  	if (!mem_cgroup_kmem_disabled()) {
>  		if (type >= KMALLOC_PARTITION_START &&
>  		    type <= KMALLOC_PARTITION_END &&
> -		    !slab_tiny_enabled)
> +		    (!slab_tiny_enabled || type != KMALLOC_NORMAL))

my brain paused for a while reading it :)
I'll change it to !(slab_tiny_enabled && type == KMALLOC_NORMAL)

and squash it into
"mm, slab: rework KMALLOC_RECLAIM handling of SLUB_TINY".

>  			flags |= SLAB_NO_MERGE;
>  		else if (!(flags & SLAB_NO_OBJ_EXT))
>  			flags |= SLAB_MAY_ACCOUNT;
> -- 

-- 
Cheers,
Harry / Hyeonggon
