Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308116;
	b=E1U8bm4oiV7Sr1o8prVA6EDhDyp7JZhmh+dQE0DR6IUaQNLSP6Sq82rn2EhI1h7y0OhZ
	 Bvvci0p6WDpCh0xfo3OCya0Mvpzt2L7P9rcqf4/Cdre/sIhSM49j26amAOQ80NK+LIX1D
	 O5WZnNTWLvoIKwu7NJpavnv/Z1KU64lmW47CLEX4/0bgiPdNhRwveTZtlEMkpsRfL6T0U
	 DBTc1FEsWwMwn6HYc2ClP6g3rD9fA3JyKTUWctf7nYbgJ6nYpfwPpISzbbUyfVeiHdMZw
	 Lu83JDA5AAIzdy/pxfPEUdIRXObkED6ZlENWBn4QuxsaXnCjKNcKg8FiomvvCb3bnNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308116;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/JuIOXgy8hUSvLfuvjqpZQrTecp1iOTRVBZeuHSZ1eQ=;
	b=n3qb4OidIpZ9ZxvYa+7aO7vJBF7hCu7Yyut8DCCQNxCiuE8naXsZsnViWuFnKC8xR9qH
	 b+VjbpWZzBsBDEkCq+5G+TIJ1Cvl48HyE3b7dCIe+t/SgYKKUdcp7gmAdTusmLg54GBJr
	 uIY4Zn92ifUFgwOT89NHEtOSgKa9keg5AHZTKPAruknuybmjVI+jojIdbY9Dfn8rMyWE8
	 /CIGhs2M3lfVjv10YafWmdrBYfMqBCEoN/fbwbX909OlAtB17JMne827KSfFUp7Uxyxg5
	 EMQfRWJnBGAe+8PTuNErqWFgguPmZp1YN4uPpPf7ZUvtNMtwabhv+bI431eRsrCTHYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iDLbdGs2;
	arc=none smtp.remote-ip=95.215.58.100
Received: from mta1.migadu.com (out-100.mta1.migadu.com [95.215.58.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A2C606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A2C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iDLbdGs2
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cS8WrMlhtH9dTFlpUE2/8kWMJA5Uu/FmyFrIh+vZjb4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796308113; v=1; x=1796912913;
 b=iDLbdGs27RjVjlZOvEcLGkiSrlF8TAelZO/LLhUlqxiwU0QCTvP9P6UeNAlkSSLgf5ZCEagJ
 QUJzxjfnvP+wlTmM7eRzTRih9QPV6zSq7d0zEvz7+QLxRKRGBMzxIBg7ePYGm15ABGCRQ3cZ+sd
 Dd5exIfVhqBZ0vfCY66+tu1g=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 97a71b34de019d2b;
	Thu, 03 Dec 2026 14:28:33 +0000
X-Mizu-Trace-ID: 97a71b34de019d2b
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:27:56 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH slab/for-next 03/14] lib/xarray: specify SLAB_MAY_ACCOUNT
 for radix_tree_node cache
Message-ID: <axF8SrxQ2iQ44XV7@fedora>
References: <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-0-096800aa3330@kernel.org>
 <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-3-096800aa3330@kernel.org>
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
In-Reply-To: <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-3-096800aa3330@kernel.org>

On Wed, Oct 21, 2026 at 12:46:44PM +0100, Harry Yoo (Meta) wrote:
> XArrays with XA_FLAGS_ACCOUNT (e.g. the page cache) allocate nodes with
> __GFP_ACCOUNT, and xarray/IDR callers can also pass GFP_KERNEL_ACCOUNT
> directly. Specify SLAB_MAY_ACCOUNT when the object may be charged to a
> memcg. __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: __filemap_add_folio() (i_pages has XA_FLAGS_ACCOUNT)
>   -> xas_store() -> xas_alloc() (gfp |= __GFP_ACCOUNT)
>   -> kmem_cache_alloc_lru(radix_tree_node_cachep)
> 
> Assisted-by: LLM
> Cc: Matthew Wilcox <willy@infradead.org>
> Cc: linux-fsdevel@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  lib/radix-tree.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
