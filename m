Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958059;
	b=fJpNBYrWJZezqmRnt3lNU+XB2aq6CNcybM+Ivn2cujB7s/Vl4BWZW1VwRzVaDGmoN+84
	 e3QeDzhqY2xkM6SB+3+sChZXfQaU4I50Qq1rbfo9x1VnZAbQVmpbLEywgMORfa0/TQ3Z/
	 wnEQ+VYNXysDa72r/X3h4P2PdlUFuEwR1S+cbtwML/LH/AlDvw2dN8lHD+KVaUFHNt+8i
	 n1Ygb/0g8wsGEdptgD5CZpy/66wFyOjyklMoO8YnlaSthmKIa63XIe8qSbV7GiZsr/7jL
	 bemYop9lyxK+/orSNVLu9x+9BeyOlMtV1tuzMjjqCDr69DZ9PBkN2W0G1P22DaUvWBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958059;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fnRo8C8rmh7zH+DvlNo/ITLFI1q4m0E3mQqc92UDyyM=;
	b=nBZNAhBdLIwwKBBoJ3MqPLQMd5a760xyDuaf5rnqUyfHlKAQ4s8yfmxOd93a+fbWjBep
	 nUjfLhIU9o86zIV35Jr1UaJURvItyum/sH3mLDUMRpGKBH4+HhwQyP98Z7mrMenrW8C7G
	 S1m/z7xVI/fIoSyMcENyPeaKgXxCDCvMrCEXj4hCoeglcrTrpBRWwIXJlWCqY6SnZppKb
	 bE7OK9zoEwpyMcspn3JyiYGGHyGyzn3yFgCoLzzDuHMD4ehfgX03QwmWD6q6r8IOr7Xby
	 8FT+UrAIptHHHoS1QM/rKCLaBwTlF1t5fyPf0y9D20LZHWdprUwuOy0wwn0ZZWmUu3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="JZ/Q6m7b";
	arc=none smtp.remote-ip=91.218.175.38
Received: from mta0.migadu.com (out-38.mta0.migadu.com [91.218.175.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB41606A681
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB41606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JZ/Q6m7b
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=olm7biWfi2B27MBSUpWoDgP298Wnu4FGiwDDhgwQjGA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796958056; v=1; x=1797562856;
 b=JZ/Q6m7bUTSY5bj2D8iUxDRcfdJtjR8SDM5jmJ/gH4HUVqUSw+VYGTaeD65eGfgtsU/AW8cF
 84JFotRpBbUxJ0V7DH0AIJyqF0FxFuuZHv08JzC0TmyUAFJCMKtvBglpNZdPQ0ij99uXdh+Ku81
 dw3p5bmwyzl8qkOx8Jy2bWeo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 25ab16d4415e116d;
	Fri, 11 Dec 2026 03:00:56 +0000
X-Mizu-Trace-ID: 25ab16d4415e116d
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 03:00:50 +0000
From: Hao Li <hao.li@linux.dev>
To: Harry Yoo <harry@kernel.org>
Cc: vbabka@kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
	cl@gentwo.org, rientjes@google.com, roman.gushchin@linux.dev, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH slab/for-next 1/2] mm/slab: don't set SLAB_MAY_ACCOUNT
 for kmalloc cache copies
Message-ID: <axtmVTzvQG4uXJjr@fedora>
References: <20261210124722.154275-1-hao.li@linux.dev>
 <20261210124722.154275-2-hao.li@linux.dev>
 <axrfGQTyFVpxAcvB@minisforum>
 <axrmaVXka3x2zKDO@minisforum>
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
In-Reply-To: <axrmaVXka3x2zKDO@minisforum>

On Thu, Dec 10, 2026 at 05:52:08PM +0000, Harry Yoo wrote:
> On Thu, Dec 10, 2026 at 05:23:10PM +0000, Harry Yoo wrote:
> > On Thu, Dec 10, 2026 at 12:47:05PM +0000, Hao Li wrote:
> > > When slab_tiny is enabled, KMALLOC_RECLAIM is an alias of
> > > KMALLOC_NORMAL, so SLAB_MAY_ACCOUNT needs to be set.
> > > 
> > > However, the current code also sets SLAB_MAY_ACCOUNT for
> > > KMALLOC_PARTITION_START+1..15. This is unnecessary because no
> > > __GFP_ACCOUNT allocations can reach them, so we should exclude this
> > > case.
> > > 
> > > Signed-off-by: Hao Li <hao.li@linux.dev>
> > > ---
> > > The Fixes: tag is omitted because, although the initial logic came
> > > from commit 7def2e8549e5, the recent commits ec81fa8f7dbc and
> > > 08c78a6d33af have changed the code structure, and these two commits
> > > are not in mainline yet. Mainline is not affected either, since
> > > slab_tiny can't be enabled together with partition caches there.
> > > Therefore, a Fixes: tag does not seem necessary here.
> > > ---
> > >  mm/slab_common.c | 2 +-
> > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > > 
> > > diff --git a/mm/slab_common.c b/mm/slab_common.c
> > > index 464695504248..2c36aa74787f 100644
> > > --- a/mm/slab_common.c
> > > +++ b/mm/slab_common.c
> > > @@ -1017,7 +1017,7 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
> > >  	if (!mem_cgroup_kmem_disabled()) {
> > >  		if (type >= KMALLOC_PARTITION_START &&
> > >  		    type <= KMALLOC_PARTITION_END &&
> > > -		    !slab_tiny_enabled)
> > > +		    (!slab_tiny_enabled || type != KMALLOC_NORMAL))
> > 
> > my brain paused for a while reading it :)
> > I'll change it to !(slab_tiny_enabled && type == KMALLOC_NORMAL)
> > 
> > and squash it into
> > "mm, slab: rework KMALLOC_RECLAIM handling of SLUB_TINY".
> 
> Oh wait, no.
> 
> This should be fixed in the merge commit as slab/for-7.5/slab_tiny
> doesn't have the type >= KMALLOC_PARTITION_START && type <=
> KMALLOC_PARTITION_END part.

Make sense to me. Handling it in merge commit is clean since the problem only
emerge when two different changes merged :P

And `!(slab_tiny_enabled && type == KMALLOC_NORMAL)` is also clear to me!

-- 
Thanks,
Hao
