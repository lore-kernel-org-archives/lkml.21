Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991817;
	b=EXAsit4ATIGjwTqBRr0MTLRvoQDjCHaWR8D2VNKb3yeTQtD+gTccuUZ/+B0Tz1YbecIi
	 swFKxRgOnCUVgvDW4K5WEmtzkXTP1d7g3UDrpuyi4woD18WYJCeFWRTbSYYkYwPT+5CKG
	 UuVFHx9w1t/9ekH91m/LhyiPGu5yxT7MJKY1ZDTSwgZrqBQbGEdjG1cmBCH26dsja5t/N
	 EDRsL9pvbdF6NF9ipBnXzpBKoIDQ+ZF+MpAamE1J3RpK4pobi2SC3i4ievWm7s3U6J7pe
	 ZXr3C5MvZcthphn7piEvCXLtf2wBahfzdLD8MDF/GwGvdm01eOMGMYbU/kuk0fpbu4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991817;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L/P9zPFCekV8n4+oFiTNwprkdOOUd3O7bTuUsz/wuRE=;
	b=gRil1VVftKclWFUH1a24leBYHLWDyQg2EqACwVONVK6Xv4jCtxZTuOMtW/+5GwgYzylL
	 rNifjY6+kEH2avkhVOd8e0g1QAGdiP1t3GmNlC74b88Lm+KQcENuEsebpz7nNcWZ1UxEP
	 fjzcCLdmNk/vxxm81uZKMs+fUbz0yUO/nLPOEzWAXN0sghL1pmIPRMlGZCM+eiAw0uUit
	 Nni/y1nrlABDC8kPfzIq9+S00K0JakTyFQukb+vNeifvynDpvUK39ohJvhhNKMU2/KheR
	 TDrgVUnpoxtQoeFOVDL1UXOG6xhN7v5ixy7Ot64gHQYaIeh+hiOBOUb1LA+IrGZ5Rxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxluMm6u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4465F606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxluMm6u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 765361F0092B;
	Fri, 11 Dec 2026 12:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991816;
	bh=L/P9zPFCekV8n4+oFiTNwprkdOOUd3O7bTuUsz/wuRE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AxluMm6u45Rrsxtpg9OpMqu7Ml/7XI94qVKYMiyu/utX4j2rKfYxYpaNSaJCbn5BT
	 0q6+goMQIA9NysRL05+0mHoHkPTg/o09uHIOrw1iHQHVCd1waWffGprASmOU5AOgmY
	 L8ftj7vuU2+ZObfeb1GLZKHb1wD7Hi2C2pZq0VMvmD85zDf6pt6R5OlQKmKU/R2QBr
	 klf4g9O7hQN/3EsQdDxZZ5QIyLNo4UHDlAkS9/ye5w2wJ80uTqllwT4SaEPaWC31/W
	 vIajUHmdAqieR5FPDx+OXWDBKUCn9RzpzrzX1U37rVI+ncDlaDGNmB36FnbnAx2kR2
	 qK1und3CUTHCg==
Date: Fri, 11 Dec 2026 12:23:34 +0000
From: Harry Yoo <harry@kernel.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Christoph Lameter <cl@gentwo.org>, 
	Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: Re: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
Message-ID: <axvmBRqFQdi6CKmu@minisforum>
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
 <20261201165256.1286791-4-ekffu200098@gmail.com>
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
In-Reply-To: <20261201165256.1286791-4-ekffu200098@gmail.com>

On Wed, Dec 02, 2026 at 01:52:51AM +0900, Sang-Heon Jeon wrote:
> If SLAB_STORE_USER is enabled, the requested size is tracked and
> kzalloc() zeroes only the requested size.
> 
> But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> the requested size up to ksize(p), which might be non-zero even if
> __GFP_ZERO is set.
> 
> So copy only the requested size instead, like krealloc() already does.

We'd need Cc: stable I think...

But looks like backporting this automatically would cause quite some
pain though :)

> Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> ---

FWIW,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

with some comments below.

>  mm/slub.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index 8e6e900fc39b..9742c2825a06 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -7272,10 +7272,18 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
>  		if (!n)
>  			return NULL;
>  
> -		if (p) {
> +		if (!ZERO_OR_NULL_PTR(p)) {

Ok, this is to skip ZERO_SIZE_PTR as virt_to_slab() doesn't work for it.

> +			struct slab *slab = virt_to_slab(p);

Slab objects and kfence objects will return their slab here.
(and NULL for large kmalloc)

> +			size_t old_size;
> +
> +			if (!slab)
> +				old_size = ksize(p);

so this is for large kmalloc.

Hmm perhaps page_size() (or large_kmalloc_size()) would be better?
(It's hard to think about all the things that ksize() do and we don't
 need that)

so what about amending below:

diff --git a/mm/slub.c b/mm/slub.c
index 947cdc1f6b4f..7f37bb7464e5 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7305,11 +7305,12 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
 			return NULL;
 
 		if (!ZERO_OR_NULL_PTR(p)) {
-			struct slab *slab = virt_to_slab(p);
+			struct page *page = virt_to_page(p);
+			struct slab *slab = page_slab(page);
 			size_t old_size;
 
 			if (!slab)
-				old_size = ksize(p);
+				old_size = page_size(page);
 			else
 				old_size = get_orig_size(slab->slab_cache, (void *)p);
 

> +			else
> +				old_size = get_orig_size(slab->slab_cache, (void *)p);

Slab and kfence objects will return orig_size here.
(My previous comment was wrong, get_orig_size() handles kfence objects)

> +
>  			/* We already know that `p` is not a vmalloc address. */
>  			kasan_disable_current();
> -			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
> +			memcpy(n, kasan_reset_tag(p), min(size, old_size));
>  			kasan_enable_current();
>  
>  			kfree(p);
> -- 

-- 
Cheers,
Harry / Hyeonggon
