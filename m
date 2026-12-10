Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913724;
	b=NE58jTB9TNWyGTfkaJezB9tKv3hpzO/1V+r+BeDLkdkqeN4w2a4gMrkRFmW7cuqABlrG
	 QJFWfGfPpFuMbBhLH0GEngPERV9TP/ro8HP8j4Llq0T5XBPOHB8iG7oJlcM2foaGlI6Ku
	 1eG+WA1u6s88tL8Cq9ZTpN3qEZzPy9UsW+WUaqwnFDRIOdCC2OvOvqBq5/T7rMR6yKgnW
	 S09nAXR/uq0+pVV6ZFLZW4ZZ3A0u2afdmlDrAa/UvL1s/VE4ITLhPuJZfrJj7HXQ8yffT
	 thHW1x5UAAQm6yLavm9p/Ax24ZSJxb1IcGSzXzUmyUaioaS3hZ4XerLTEXuUn5cGlXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913724;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=st0zOARxicODzJkWoOu/buh5LZIcvKbwaaLta0u2jrE=;
	b=bIlvpg5cc/XnbBKlpkRUbKQKSiJNoGLNbc/VsV8y7Dx3EJQHebJp8qSHBOkacIuqaHxK
	 wYbamyMVNPwpdARjmBUesu78P/8N+6C8+5FzRqJ3qMpgXTtKE5TV9bQi5k+HP9QQzbJhG
	 DnJwVcx9lGObFIJZA9jjgPw+Y+0jRpy2xAjZkUNbf4XI9GmjpkfeGmcrfjA0Mj/z2yBhJ
	 UWZXS/xbo0482h9VxLEf67rdaXaZRwEl6SauvkCJxTPx7/zroKUE6RoQKXsKXTvejCoPN
	 4KNK+rTT0P4154ZTYsmoEwdu6EPiBe9marTQOkp8iKd/iVT9RN2HeCgwEoYLgV3jfWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAUkE2Gb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31193606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAUkE2Gb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7071F00A06;
	Thu, 10 Dec 2026 14:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913724;
	bh=st0zOARxicODzJkWoOu/buh5LZIcvKbwaaLta0u2jrE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oAUkE2GbiXFRA4W+b/4b5ajNSMO9aVO58JA1IpnPb4RK0eNyjuVlUmmxAJLNfyr2W
	 D2z0qJk8NT4HOTwMSzbTC6yCoadSGnfbdEBfgenhcUGbPwa9/OVHzo695uN8zLljZw
	 OpYDw2yAXHrOHou2dAYZvdIl066SvEtovnFhxRbUW+2eMGK/J3bklC4CzGkiq251kV
	 br0uvqeivsDOHY2uix9dGsSSawscdzI9E6uyOBhOh8ORQJgNmNEF5KOtZPU/ImR5l+
	 yzCtMn8LphQFDw32KlNiYdMQIbzxzAfnA0gDt22f2SrSfXC+mUz96Yk/gP7RcCYaci
	 JjGnU3MLMDDvA==
Message-ID: <c5ccf028-53e5-4d80-a7e8-fe7e1336b04b@kernel.org>
Date: Thu, 10 Dec 2026 15:42:00 +0100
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
Subject: Re: [PATCH slab/for-next] mm/slab: fix a hang in sheaf refills for
 __GFP_NOFAIL
Content-Language: en-US
To: Harry Yoo <harry@kernel.org>, Chris Mason <mason@kernel.org>
Cc: hao.li@linux.dev, cl@gentwo.org, rientjes@google.com,
 roman.gushchin@linux.dev, david@kernel.org,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261209050705.18210-1-mason@kernel.org>
 <axq4QHNOsF2dkE36@minisforum>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <axq4QHNOsF2dkE36@minisforum>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 15:38, Harry Yoo wrote:
> On Wed, Dec 09, 2026 at 02:44:52PM -0500, Chris Mason wrote:
>> If memory runs out, a slab allocation with __GFP_NOFAIL hangs until
>> another task frees memory, instead of using the reserves.
>> 
>> A sheaf refill drops __GFP_NOFAIL, so that it can fail if memory is
>> short. Then the fallback can use the reserves. But the page allocator
>> keeps retrying small allocations even without __GFP_NOFAIL. So the
>> refill doesn't fail, and the fallback isn't reached.
>> 
>> alloc_empty_sheaf() also drops __GFP_NOFAIL, so it can hang as well.
>> For an OOM victim, it can even fail, because the page allocator stops
>> retrying. But kmem_cache_prefill_sheaf() has no fallback, and returns
>> NULL despite __GFP_NOFAIL. The error path of mmap() doesn't expect
>> that, and frees VMAs that are still in the maple tree.
>> 
>> The fix used here is to let the refill fail early with __GFP_NORETRY,
>> and to keep __GFP_NOFAIL where there is no fallback.
>> 
>> Fixes: 7226265425e7 ("mm/slab: drop __GFP_NOFAIL when refilling sheaves")
>> Fixes: 73eccf8075ca ("mm/slab: handle __GFP_NOFAIL better with prefilled sheaves")
>> Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
>> Signed-off-by: Chris Mason <mason@kernel.org>
>> ---
>> This is an AI generated fix, on top of slab/for-next.
>> 
>>  mm/slub.c | 10 ++++++++--
>>  1 file changed, 8 insertions(+), 2 deletions(-)
>> 
>> diff --git a/mm/slub.c b/mm/slub.c
>> index c0068a7e47398..e68057b6a9d8a 100644
>> --- a/mm/slub.c
>> +++ b/mm/slub.c
>> @@ -4849,7 +4850,12 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
>>  	/*
>>  	 * We don't want refills to rely on __GFP_NOFAIL or memalloc reserves to
>>  	 * succeed, nor to warn on failure. Leave that to the fallback.
>> +	 *
>> +	 * Dropping __GFP_NOFAIL isn't enough to get there: without
>> +	 * __GFP_NORETRY, the page allocator keeps retrying small allocations.
>>  	 */
>> +	if (gfp & __GFP_NOFAIL)
>> +		gfp |= __GFP_NORETRY;
> 
> Why not set __GFP_NORETRY always if the page allocator keeps retrying
> small allocations?
> 
> Whether @gfp has __GFP_NOFAIL or not doesn't matter here?

Yeah let's do that.
