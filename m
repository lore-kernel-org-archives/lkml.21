Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211082;
	b=UpuaIG1vDK1OGc3yriNUSesJ8yzWiCc95QJEphKPUWiWgyZ7Pd9S9v51wq2wW/dlQ3OI
	 y0zBBouRrpg4KOZDJJwYikfsA/3VXFth5BTBoTV4cEPlLza3QKC5o2FNFxmm1uUwAbfgM
	 WKKib9ZNpwfDC5znHXMAwUR1rPiCfGlrc4Z6pToGPz7g9IKITStUlKhRy+TMTePB15e2T
	 nCksy4N4RbnALo3jX2tcIxd9NbBNc971eWlGnFZRjmb+d/EtQm0lDnWYWY2n/4FSuJobC
	 oXZd7mSoTiV0HrkEhm2AFB9Tq8plbpPalyRL+B/ON84gDC4jbEZwc2XijsO4iJqhzwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211082;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6kVxcibCh4JrrgQQK8PL2HyUtScOJQ1v8cS3Qduhit8=;
	b=LGbg44/7By2go5CMKlGwRGNJpakodh/ERqQ1AAAf5HKLY725rPcbb7Ppz2Nyb5vFWJk2
	 jw8bwoBO0Ms0gR26p0OpHLGMXbIa6I1e3AUxm34hnZWJQyFswECD1p9Z3D5xctDi+qvHH
	 Wr1PfffpMoZjYzK71FAfLIFiQqavZW97lqcdoJrgJS9tw63KNJbrDLITmnl9hgRyk9oiN
	 vQNBMjf2MhDJ4yf8qM5JiqbrIzjLe+DXRPd/R0wzw3YeGJ+uUvbGNxWv/8V0ZgheAzXwG
	 ZhJj4VlAbCEohgN3Rz+YBIt3elW51ws0GyJC96E2/GmXC6r9cL5NYGZKCWgkHmUXHYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m4nvcNp1;
	arc=none smtp.remote-ip=95.215.58.37
Received: from mta1.migadu.com (out-37.mta1.migadu.com [95.215.58.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D84606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m4nvcNp1
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9hKx/wXjgdZZymuvlvYdxUHZdjjFEearcH+E55f8lyc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797211078; v=1; x=1797815878;
 b=m4nvcNp1qa+ODISJ17b0EmdY6Rqdj2uljBFGYycIGDFizF3hsZrVCRKAEIehet581LPmy+y5
 iMQGTQRLe9I8Av/0f6fkUeLHJnwIUoSBA/1grqzFjiu0HtPBmy4G10P+27cd1t9sFOj4wkrFtSq
 JKbkYaJbBeE9wgL08QfEniaY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id e8f4def157297cff;
	Mon, 14 Dec 2026 01:17:58 +0000
X-Mizu-Trace-ID: e8f4def157297cff
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 09:17:46 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Uladzislau Rezki (Sony)" <urezki@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	LKML <linux-kernel@vger.kernel.org>,
	David Hildenbrand <david@kernel.org>
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
Message-ID: <ax9DujFbczWnX76S@fedora>
References: <20261213181635.2596444-1-urezki@gmail.com>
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
In-Reply-To: <20261213181635.2596444-1-urezki@gmail.com>

On 12/13/26 at 07:16pm, Uladzislau Rezki (Sony) wrote:
> __vmap_pages_range() may fail during installing PTEs. When
> __GFP_NOFAIL is specified, the attempt is retried without
> clearing the PTEs left in the previous attempt.
> 
> The problem is that, next attempt will trigger a kernel splat
> if PTEs have been partially installed within the mapping range,
> the __vmap_pages_range() fails and the retry loop never makes
> progress.
> 
> This can be reproduced with a map fault injection:
> 
> <snip>
> ...
> WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
> CPU: 33 PID: 2091 Comm: vmalloc_test/36
> ...
> <snip>
> 
> Fix this by calling vunmap_range() to clear the mapping, flush
> the caches and TLB before retrying.
> 
> Cc: David Hildenbrand <david@kernel.org>
> Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
> Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> ---
>  mm/vmalloc.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index aeb1cd4a5385..ff04b4581dc4 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -4153,8 +4153,11 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
>  	do {
>  		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
>  				page_shift, nested_gfp);
> -		if (nofail && (ret < 0))
> +		if (nofail && (ret < 0)) {
> +			/* Remove PTEs before next repeat. */
> +			vunmap_range(addr, addr + size);


This is rarely happen, and fixing it with simple but available code
looks good to me. We don't need to spend much effort to optimize the
code on how to rollback.

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

>  			schedule_timeout_uninterruptible(1);
> +		}
>  	} while (nofail && (ret < 0));
>  	memalloc_restore_scope(flags);
>  
> -- 
> 2.47.3
> 
