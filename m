Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040252;
	b=Ee05+RW9oX6k+mtzgWqXXl6/Hh//7AieZCzTTTGRVK1gSkCUjRxizGKU4EPqWPdSsQ5b
	 nhntQw5uzkketryvUJyqVXkayliN80UU0eQ7XLpchhNOMAlk4TkapPFO7YMgC6mLwjyXQ
	 /qoi9MO9S7EQ3OW6oWXSyDI2wi3WZYkR9TzOnVwbtIzbv+WlcmmOjNFCG8GUyW+RUOia4
	 gK8bmtmA7GkZC1BYTsmpW10NAfkW34w4ar2opAoKIYSYc1q4HdZT4w9PrMaG4B54W9+S3
	 QrtRg+pR9Uo/jkYvWfDCYcR1L5GAR8QAa1W6fXve2mph90Hoh/h12jC2VocQ/QGdmHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040252;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1op+hQTq9CCm6PnSc8fZyq/0A0yvbWqkc/2uDInu3GM=;
	b=xvnrJ/cF3B2lLZneQ2VEREyIfmoGi6Mo+FAiT/TiNm/tYoMcaIcRlOsHtVrQxEaYL2VJ
	 udkU5PZhnaSxgTWXQNDWmyRGDto/db5/Gy/oxBQScxbhyEw5mmXrs3GtoUzKMJTELgJ2I
	 C7H4GZtzacD9tLHnPgYaBRTsVhIWoZ3BztmWH3pa3+a96wBVFp5puZK/SN5eUxIFRA+4+
	 hQui8O1sh5NFH5YnxHZcUNGJJuZtV5Pj2XxsXz4U1q2x872s9B4z7R6oMFkQEIYEvqeA8
	 JnYUfviMK+9PHiy3jSqzg1k1tq99rdc1eaKS+uo+nRIqbungd0Td93682DUI4jbyxuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Dh3ajVOb;
	arc=none smtp.remote-ip=95.215.58.145
Received: from mta1.migadu.com (out-145.mta1.migadu.com [95.215.58.145])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023B4606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 023B4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Dh3ajVOb
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QKL1ICgAofQbVeysANafnUnctPpVlCRJy+Nu7rlhkOw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796040248; v=1; x=1796645048;
 b=Dh3ajVObxbv0zUOKqGfy7VgZNtie0Jq3JbHAHCN4q7DVrjjSo84cJdc3WbLDEbpKBAX6zd/a
 Os4EkG+POIrjrkqREHjwrd7bTi/sScI3jXE3jlPaRAzugY70pXZpHQl1Ilj62NuJpoJZ0MTa0Pj
 CiWCFXTH6g1rOPEF/gL7iFbY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ad41fe9010971c73;
	Mon, 30 Nov 2026 12:04:08 +0000
X-Mizu-Trace-ID: ad41fe9010971c73
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 12:03:56 +0000
From: Hao Li <hao.li@linux.dev>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Chris Down <chris@chrisdown.name>, 
	Kees Cook <kees@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] mm/slab: add own entry points for
 kmem_buckets_alloc() family
Message-ID: <aw1ciiXYI06gegvd@fedora>
References: <20261124-kmalloc-entry-rework-v1-0-37b1631a67b5@kernel.org>
 <20261124-kmalloc-entry-rework-v1-2-37b1631a67b5@kernel.org>
 <awzs9-yvJGGPHQwO@fedora>
 <ed04e064-2f64-4b5f-a69b-0edd699838f1@kernel.org>
 <6f13cfd3-29a5-473e-af36-8f7b8ea635f3@kernel.org>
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
In-Reply-To: <6f13cfd3-29a5-473e-af36-8f7b8ea635f3@kernel.org>

On Mon, Nov 30, 2026 at 09:38:03AM +0100, Vlastimil Babka (SUSE) wrote:
> On 11/30/26 09:31, Vlastimil Babka (SUSE) wrote:
> > On 11/30/26 04:34, Hao Li wrote:
> >> On Tue, Nov 24, 2026 at 05:30:03PM +0100, Vlastimil Babka (SUSE) wrote:
> >>>  
> >>> +void *__kmem_buckets_valloc_noprof(kmem_buckets *b, size_t size,
> >>> +		unsigned long align, gfp_t flags, int node)
> >>> +{
> >>> +	void *ret;
> >>> +	const struct slab_alloc_context ac = {
> >>> +		.caller_addr = _RET_IP_,
> >>> +		.orig_size = size,
> >>> +		.alloc_flags = SLAB_ALLOC_DEFAULT,
> >>> +	};
> >>> +
> >>> +	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
> >>> +		b = NULL;
> >>> +
> >>> +	/*
> >>> +	 * It doesn't really make sense to fallback to vmalloc for sub page
> >>> +	 * requests
> >>> +	 */
> >>> +	ret = __do_kmalloc_node(b, kmalloc_gfp_adjust(flags, size),
> >>> +				node, (kmalloc_token_t){}, &ac);
> >>> +	if (ret || size <= PAGE_SIZE)
> >>> +		return ret;
> >>> +
> >>> +	return __kvmalloc_fallback(size, align, flags, node,
> >>> +				__builtin_return_address(0));
> >>> +}
> >> 
> >> It looks like __kmalloc_node_noprof, __kmalloc_node_track_caller_noprof, and
> >> __kvmalloc_node_noprof are exported without any module users.
> >> 
> >> Could we unexport them, or do we need to export their counterparts as well for
> >> consistency?
> > 
> > We must unexport them before hch notices.
> 
> But seriously, also we should be careful. How confident are you e.g. in the
> case of __kmalloc_node_noprof? It can end up called by anything doing
> kmalloc_node() if the size isn't constant, or the compiler fails to
> recognize it as such. But I think there are actually many callers that are
> not constant?
> 

Ah, you're right. My brain blanked and I only checked direct calls...

That said, kmem_buckets_create() is also exported while the new
__kmem_buckets_*_noprof() functions aren't exported, so a module could create
buckets but no longer allocate from them. Since no modules use
kmem_buckets_create (I'm more confident about this one :P), do we need to
unexport kmem_buckets_create() before hch notices? ;)

-- 
Thanks,
Hao
