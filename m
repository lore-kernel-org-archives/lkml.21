Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214215;
	b=L0//6l9nAIGlT81n8FxgGVlVkmdGYWWRzUeD+qAf5yQxJFAlZVbx8kTzEmNZnTU1J6JS
	 H14kk1YKms8yo2jRojuyK9pqc7QVWzz0S+gH4sLlOaVkJ4mXV6X8zQ81E7BGWj8Akh6JP
	 3ZMLuCeuzcSXyXQlpyCsbZUgdiDJZdNc71GNu7lJ8lkq2oJn0uc36WuBAv59ZPYwpig0f
	 /Mouc5eGR8rUwlc4QLn4OrFTtXPmL+5eQrpLW4tvy2LQUO+zqbknhlAWhxxS+rXJXJ7Ys
	 lba5Sck2TAc2+Br0K3OD/UvHJY0C6PTCBigwx2K4B6YSIBF9brySrsX8R88k+EOyfdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214215;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Pj1HpjpUO+cF2eEoOe2ykST2G59hp6Wt0ILQbQOJhA0=;
	b=drMUruU2SB8E9S6YZ6TQLCdOlnqvuBR3a3kTamLBSL4Me48qm9D4uDqmAes6uJf3x2Ie
	 tQLzI95LCHvw0NYwURKbZes95SIfaiBXnwLJWRqHio0/Bwoy0D7smAWCqSDEKXcNLLgka
	 F2QYd7wVg64w9oA29MeasAdhxKiJf74I4cZbUPhFqQCYFDZSeYGhvK0WJhYTrr94bhb+C
	 qOA5Y2ZGON93hF6JuXpOHuIg4VE7ee0XtxjtJi0GXYYpKaD38mmxuhrjuyQ2oChTQ/AIh
	 8DVOyXLhW6MAV/TMnRL33bJOTkp4wNxw5Mlj9DuVZrXHFY1RmHkbvyxVimdK0QX7EkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JS542niI;
	arc=none smtp.remote-ip=91.218.175.18
Received: from mta0.migadu.com (out-18.mta0.migadu.com [91.218.175.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A70606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JS542niI
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=McUums+ef6TY2eEnajMlE8bCOozxonoMVrLoQE3Kjn0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797214212; v=1; x=1797819012;
 b=JS542niIJq+GHZyUOLTC0Cllt/MiQE9/DBAIADQVREQGUUPawMLeMeekoabhxRiS+iH1Tkfw
 iLCCtIi0dH+eSIcXUrWX2xYIdQxZrm3nHuwqCTD/KwB8hnXeTeOQJzI2dZtUO7qySZXhQVKfmSO
 IgGfDSIlyEtZzB0jirfFNqhU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id eba28b2f797b279b;
	Mon, 14 Dec 2026 02:10:11 +0000
X-Mizu-Trace-ID: eba28b2f797b279b
X-Migadu-Flow: FLOW_OUT
Message-ID: <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev>
Date: Mon, 14 Dec 2026 10:09:53 +0800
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
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
To: "Uladzislau Rezki (Sony)" <urezki@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>, LKML <linux-kernel@vger.kernel.org>,
 David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>
References: <20261213181635.2596444-1-urezki@gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261213181635.2596444-1-urezki@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ulad

On 2026/12/14 02:16, Uladzislau Rezki (Sony) wrote:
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

We are still discussing whether __vmap_pages_range should perform
its own cleanup on failure, right?

Thanks
Best Regards
Hao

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
>  			schedule_timeout_uninterruptible(1);
> +		}
>  	} while (nofail && (ret < 0));
>  	memalloc_restore_scope(flags);
>  
