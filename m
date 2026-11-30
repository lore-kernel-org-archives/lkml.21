Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047024;
	b=i1aJi61FCTE27tkSx0UVoqmiMYrJS8Sm/Dak+qRhtwtPVozJmq1pJCO+7Bej25YRkBi+
	 JXp4RZzbqhmWuYSi/TR8c1agJ5M1tzcNC0Bagf1xI8AEQr/ITfAS/6jkReVqB62b2wE5K
	 ZtP5kbr8wAlJoT/AWMxrY04GgjUzLLfSgEDwYa0q6z8asntGP+IePQSFWN/EhVU5ixOcq
	 mHUAMbaJ0yemZgLuhDoYAjCxNHKT/aPGuD5+vV1oZcLKKNPtgbkallDYgeBDRa1fEYdFn
	 T28wTCIqOX/iXYM/6IXes7FCJXFQFl/m7OhfFw14U/p8M4ce8eMtQ3Wpoob5IEtR5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047024;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:cc:Subject:
	 In-Reply-To:Message-ID:References:MIME-Version:Content-Type:
	 X-Scanned-By;
	bh=zIj32VwThA4G+wPutZ5Md2QYJbyDQ8nJTB07NHSdtWk=;
	b=Q8tb0NERUppO2tLloAD4MC2+lTVstDvkoktdo2mKaYZyXGbb2lkL70OH8O1sT2tvbJ9g
	 1X5X9+2gf2vC5sqZstGNT9DsFT4qxH+52Iz4NAM0GDjHVlaH55ix7QLKdM/iMAEaDkmgW
	 TmP5rUF4qCbZwcCQjGZPrGvQylabNszugcF0yyDEsEwHYeS8+qog2nvfoGgsvq0bBFySE
	 bKaYMkM5R+ABQiJ0eHNg0dTHPVPTbKVUQByS1n6cpW2/KrNQP30yxeFvzSd0yVq84vdUj
	 IRX0PoQTbVrBdDjJysqCezVTlDUMSWsko5Nmus54c5pSg5Td3nrlfUe/oPlMK6jZMAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jup+jv4s;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DA4606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DA4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jup+jv4s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796047021;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zIj32VwThA4G+wPutZ5Md2QYJbyDQ8nJTB07NHSdtWk=;
	b=Jup+jv4s0jBsIpYQ4vYAXwNhE+Vvgrqoake274KxSQkSdiIYNDBQjx82OyNLsNeU6jA3tk
	76sMmE0SatvWZmCLdvS85c2qxzWiujCwvUL7oCrMuRHFX+jhaeMSu8SwoYRB371+1wgM4L
	GRKcLBlUT8a2RySCnBrBRFwWUeR+FoA=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-106-msISpUeiNR2CTfpR2ZnXdQ-1; Mon,
 30 Nov 2026 13:56:59 +0000
X-MC-Unique: msISpUeiNR2CTfpR2ZnXdQ-1
X-Mimecast-MFC-AGG-ID: msISpUeiNR2CTfpR2ZnXdQ_1796047018
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 16E7F1800C34;
	Mon, 30 Nov 2026 13:56:58 +0000 (UTC)
Received: from mpatocka-thinkpadx1carbongen12.rmtcz.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 33C4D1800543;
	Mon, 30 Nov 2026 13:56:55 +0000 (UTC)
Date: Mon, 30 Nov 2026 14:56:53 +0100 (CET)
From: Mikulas Patocka <mpatocka@redhat.com>
To: tongzhiwei <tongzhiwei@cmss.chinamobile.com>
cc: Dongsheng Yang <dongsheng.yang@linux.dev>, Zheng Gu <cengku@gmail.com>, 
    dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
    stable@vger.kernel.org
Subject: Re: [PATCH] dm-pcache: fix use-after-free of cache segments on
 teardown
In-Reply-To: <20261127032934.484-1-tongzhiwei@cmss.chinamobile.com>
Message-ID: <267d1742-767a-fa5c-f6db-d27b8547d486@redhat.com>
References: <20261127032934.484-1-tongzhiwei@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

Hi

I accepted the patch, but it is quite a bad practice to have two static 
functions cache_exit that do the same thing. So, I made the function 
cache_exit non-static and deleted the second definition.

Mikulas



On Fri, 27 Nov 2026, tongzhiwei wrote:

> NOTE: this fix is found by LLM but reviewed by human.
> 
> pcache_cache_stop() (called from dm_pcache_dtr() BEFORE
> backing_dev_stop()) freed cache->segments via cache_exit().  An
> inflight KMEM writeback completion can still be in flight then: its
> late callback path
> 
>   req_complete_fn -> backing_dev_req_end -> writeback_end_req ->
>   writeback_ctx_end -> cache_pos_advance
> 
> dereferences dirty_tail.cache_seg (== &cache->segments[id]), already
> freed -> use-after-free.  backing_dev_stop() is the authoritative
> drain (wait_event(inflight_reqs == 0) + flush_work(req_complete_work))
> but ran after the free.
> 
> Drop the cache_exit() call from pcache_cache_stop() and free
> segments/seg_map from dm_pcache_dtr() instead, after backing_dev_stop().
> The free is a local static cache_exit() in dm_pcache.c (not exported);
> cache.c's static cache_exit() is left untouched for the start-failure
> error path (pcache_cache_start's cache_exit: label, reached only when
> cache_init() succeeded).
> 
> The other resources the late completion touches (cache_dev mapping,
> req/bvec pools, task_wq, backing dm_dev) are already released after
> the drain, so relocating segments/seg_map closes the only UAF window.
> 
> Fixes: 1d57628ff95b ("dm-pcache: add persistent cache target in device-mapper")
> Cc: stable@vger.kernel.org
> Signed-off-by: tongzhiwei <tongzhiwei@cmss.chinamobile.com>
> ---
>  drivers/md/dm-pcache/cache.c     | 2 +-
>  drivers/md/dm-pcache/dm_pcache.c | 7 +++++++
>  2 files changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/md/dm-pcache/cache.c b/drivers/md/dm-pcache/cache.c
> index b0b3e21677de..c41f7b7d1d04 100644
> --- a/drivers/md/dm-pcache/cache.c
> +++ b/drivers/md/dm-pcache/cache.c
> @@ -453,7 +453,7 @@ void pcache_cache_stop(struct dm_pcache *pcache)
>  	if (cache->req_key_tree.n_subtrees)
>  		cache_destroy_req_keys(cache);
>  
> -	cache_exit(cache);
> +	/* cache_exit() is called from dm_pcache_dtr() after backing_dev_stop(). */
>  }
>  
>  struct workqueue_struct *cache_get_wq(struct pcache_cache *cache)
> diff --git a/drivers/md/dm-pcache/dm_pcache.c b/drivers/md/dm-pcache/dm_pcache.c
> index 645fc27d82ba..b7abe585098e 100644
> --- a/drivers/md/dm-pcache/dm_pcache.c
> +++ b/drivers/md/dm-pcache/dm_pcache.c
> @@ -351,6 +351,12 @@ static void defer_req_stop(struct dm_pcache *pcache)
>  	}
>  }
>  
> +static void cache_exit(struct pcache_cache *cache)
> +{
> +	kvfree(cache->seg_map);
> +	kvfree(cache->segments);
> +}
> +
>  static void dm_pcache_dtr(struct dm_target *ti)
>  {
>  	struct dm_pcache *pcache;
> @@ -364,6 +370,7 @@ static void dm_pcache_dtr(struct dm_target *ti)
>  
>  	pcache_cache_stop(pcache);
>  	backing_dev_stop(pcache);
> +	cache_exit(&pcache->cache);
>  	cache_dev_stop(pcache);
>  
>  	pcache_destroy_args(pcache);
> -- 
> 2.43.0
> 
> 
> 

