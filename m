Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393740;
	b=F94gYQ0jgG2BJQdzDxBpRQPevQNi7MovG6BXJR1AfJLPwOADMh2jZ5YcWJpjqu8yTl3d
	 W1+MLx/dWcys/SACA8q3tFPFV53sBbvmuckg1E92pEs4qtVwQbqfP8nJH3rP5D1pSl7qP
	 8NbolrBDUPpjAVOtDGHzfKXh3E9kt3nhOu/VJqc10gKfMABaWdVmQugzd64LP0nq4PK+V
	 R8jyHQbCCSI7zq0SB+WeidUHzkZdlfiWEo1/k6/qZ1EtFwsuChuuEu0ZO1eTi+XBFz3Vq
	 W0EfQ3S5iMg3Fa9ImD9yPgT91tn5AyoCJin/e3Hc7WhT6rhTczc6NfhSpu5vEy23R3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393740;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gtHBviXIVljwJPO7NYi6Qr45TFKvfw4RO//epcUPOv8=;
	b=1qXrA+tBpgTc2dMgSOXiJE8AdTP2cDoADZZy/UO8SEekmCocxNmlwLotkaXmLrLscGsY
	 tTPbvGskYURb82ymfeJhrIFWIerDQntOk93wYe8Qs0g9em+GOS+lP2gLihuahga6XujE/
	 pAV3WedubM4K3CvmP2RboyLm/d4mYNJ4g3mb3Jd8aDywi8ndqlDP1Vrz3DjvGIGl+xATA
	 XKjUX5RP4vOfvFE+XvkgipQ1T+fotK0ZGBF+AP/or48yheoyo3UT7R7HuCSDQn4HLlKA1
	 g+nou7iUZEyKDzUm0EIgOQ/MLIljEleTN82PKIn09mjXB02qZcm96TNi4ze9G5Ab0ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARmY7CDZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A7F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARmY7CDZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CA3F1F000C2;
	Fri,  4 Dec 2026 14:15:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393740;
	bh=gtHBviXIVljwJPO7NYi6Qr45TFKvfw4RO//epcUPOv8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ARmY7CDZjBuIPEbj1iwsqtRnI0WZUG8M1SL72nO2glTXgzcFkuELX53xNog1qhoq9
	 wdg0Fa145HKbYegm4RRucZf43rJsgxxUfhgP9dCFMd3IEvVFOAb3nzLTX0tsTnKDrC
	 aHQWP6bih4DrA0KUNPG1lRA1Jm650buQcc6B2bYOwpvh4hstSl+akI5mhT7Bhl4G55
	 KBOy0feqrt84+I847qy1eef0IH6A7yP607+Zj33fNG/+MjdWXhzzqnsFImnmJ+MXK+
	 9aIhgFM3paHMzxB9fbRaPujoZyU8Eb2Olc4bIPDT9FvePqJFoXPSeIgxwnTwIV5Yts
	 X+w2352Idpewg==
Date: Fri, 4 Dec 2026 14:15:38 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, akpm@linux-foundation.org, cl@gentwo.org, 
	rientjes@google.com, roman.gushchin@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] slub: avoid duplicate trace_kmalloc() in
 __do_kmalloc_node()
Message-ID: <axK_39yW14OtEADn@thinkstation>
References: <20261204042323.94164-1-hao.li@linux.dev>
 <61f7fd6c-1799-4bac-9a56-40197bacd376@kernel.org>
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
In-Reply-To: <61f7fd6c-1799-4bac-9a56-40197bacd376@kernel.org>

Thanks for catching and fixing this Hao!

On Fri, Dec 04, 2026 at 10:39:38AM +0100, Vlastimil Babka (SUSE) wrote:
> On 12/4/26 05:18, Hao Li wrote:
> > The call path __do_kmalloc_node() -> __kmalloc_large_node_noprof()
> > results in duplicate trace_kmalloc() calls.
> > 
> > Since __kmalloc_large_node_noprof() is a thin wrapper around
> > ___kmalloc_large_node(), call ___kmalloc_large_node() directly instead.
> > This skips the trace_kmalloc() in __kmalloc_large_node_noprof() and
> > eliminates the duplication.
> > 
> > Fixes: a0a44d9175b3 ("mm, slab: don't wrap internal functions with alloc_hooks()")

I'd add Cc: stable as the patch is simple and it'll look like a memory
leak on some tools as allocation is counted twice and free is counted
only once.

> Closes: https://sashiko.dev/#/bug/linux-a862b54f-88e8-4e5f-b187-67f23315c7ca
>
> I know you found the problem independently before that bug was assigned to
> us, so just to complete the metadata.

I'll add it as I apply it, thanks.

-- 
Cheers,
Harry / Hyeonggon
