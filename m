Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992381;
	b=qgC4gc2lo7XfywSnvwLERiEwPW9UupJFF3JbsgZpL+KZ8rkGRMbpMgEuvn0mOIz5/wtj
	 nrJSCFm7d+KatMYYvpkqJandwtAxh11STcQTb2DFgQ5Q9Nj92Hh5lCJEjkYt8WhAdRUQh
	 sOGsP6d+b47ph46k0LyeZ34cPgR+Ms8rhaIvxu64hzmsJbTyGN3uZOQ7GAhMswzsh7WFV
	 NDVyKkU1+RRAAfcu2teDAv5R/8/FIyE5Gywrzgzz77burLGajdxpYU5gxqcwGSVdfhCDf
	 s36/3L63HVmIfkpr2Kl1tDAglp6njyfQxtkzk7d+WTkf7uj0nKVP3eGg+anu0Tz0XGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992381;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=0HjtcBO8crqlwvEvLInPpmIjj1EydYqUIygV9oGDUFY=;
	b=XTQL6ZT/H33O53sHJAfL1K2fAk0D0Sx8GoZq6nExWeQqQaIf+HvfJEL0/S+/5b5V9n62
	 l1owaR5BwmtXXhc3FV04V1HweFeVYHET76qrjdqgeQkB0EzDQgReaBKU5hRQ+SgU++SBk
	 zTyqZyk7BWEBdvWKeNZvQu8uhPkd8nrICxUZoKbGBe7FU9WzhMQHjcL0pbRVet9JeUEos
	 PxW106q1Ea2PN7yZERPs9pHsaLhslU46WAIFxYRHPk0TX9fLb3oWTi1E8UmFBT+s+tnf1
	 Bx4Z+Dl+Mgd00XKfwQNpo0WxYO/Ep0E76r+Ak9sHYlKxQcaagXk1CVnMuLHzu4Wa+kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGHt+F8p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D686606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGHt+F8p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885BB1F000D9;
	Wed, 23 Dec 2026 02:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797992380;
	bh=0HjtcBO8crqlwvEvLInPpmIjj1EydYqUIygV9oGDUFY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=XGHt+F8p9gESVLjsFTLicoStLwq30fDix7SCUMb6Eu8FyqG2ZoAFfTcWv6AogSOGw
	 AVv0RlPpYz9g5lRm2CC/BII3pmwZOsGYS7r7fo05GCq7Jb22y0A47EuhZ01ei1bRCo
	 DKIB3u6t4dhbyI0Ou9lL+oOwmSakmuzBppRV5McSLqvpXZC0u4/FT7T4L3IbQACPXq
	 4T2eHwc5WM+QlhwIBZTAhWbsJb+AklyvLiWPDCeioAYXiFB5/sA9OzRGI4sUR8oVUK
	 /GYYOFYy4wfE0pCAxgFVhUri4gFyh7432ZimCykM5Refx8FdLmaZy0q06NIE5aszrL
	 uK0dIKacTTk1Q==
Date: Tue, 22 Dec 2026 18:19:38 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Edwin Thankachan <Edwin.Thankachan@electrifex.com>
cc: Juergen Gross <jgross@suse.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] xen/gntdev: split dma-buf segments at bus frame breaks
In-Reply-To: <PN3PPFE3DC477796FCFBED78B4DB3D2A00EEC532@PN3PPFE3DC47779.INDPRD01.PROD.OUTLOOK.COM>
Message-ID: <93dcbc37-49e4-fdba-7b68-5d7ba0f327d7@kernel.org>
References: <PN3PPFE3DC477796FCFBED78B4DB3D2A00EEC532@PN3PPFE3DC47779.INDPRD01.PROD.OUTLOOK.COM>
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

On Fri, 11 Dec 2026, Edwin Thankachan wrote:
> dmabuf_pages_to_sgt() merges pages with consecutive pfns into one
> segment. For grant-mapped pages, pfn_to_bfn() returns the granted
> machine frame, so consecutive pfns can have non-consecutive bus frames.
> xen-swiotlb then has to bounce the segment, which fails above the
> 256 KiB swiotlb limit, so dma_map_sgtable() fails and the importer gets
> -ENOMEM. Seen when importing a 4.6 MB guest framebuffer.
> 
> Start a new segment wherever the pfn or the bus frame of the next page
> does not follow on, as range_straddles_page_boundary() checks. Where
> pfn_to_bfn() returns the pfn, the table is unchanged.
> 
> Fixes: a240d6e42e28 ("xen/gntdev: Implement dma-buf export functionality")
> Cc: stable@vger.kernel.org
> Signed-off-by: Edwin Thankachan <edwin.thankachan@electrifex.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
> Tested on i.MX95 with Xen 4.21, dom0 and an Android domU.
> 
>  drivers/xen/gntdev-dmabuf.c | 34 +++++++++++++++++++++++++++++++---
>  1 file changed, 31 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/xen/gntdev-dmabuf.c b/drivers/xen/gntdev-dmabuf.c
> index 80fc91dc88e8..8596321c1a24 100644
> --- a/drivers/xen/gntdev-dmabuf.c
> +++ b/drivers/xen/gntdev-dmabuf.c
> @@ -19,6 +19,7 @@
>  
>  #include <xen/xen.h>
>  #include <xen/grant_table.h>
> +#include <xen/page.h>
>  
>  #include "gntdev-common.h"
>  #include "gntdev-dmabuf.h"
> @@ -194,24 +195,51 @@
>  
>  /* DMA buffer export support. */
>  
> +/*
> + * Grant-mapped pages with consecutive pfns can still have discontiguous
> + * bus frames. Use the same test as xen-swiotlb, so that no segment
> + * crosses a bus frame break and has to be bounced.
> + */
> +static bool dmabuf_pages_contiguous(struct page *a, struct page *b)
> +{
> +	unsigned long pa = page_to_xen_pfn(a), pb = page_to_xen_pfn(b);
> +
> +	return pb == pa + XEN_PFN_PER_PAGE &&
> +	       pfn_to_bfn(pb) == pfn_to_bfn(pa) + XEN_PFN_PER_PAGE;
> +}
> +
>  static struct sg_table *
>  dmabuf_pages_to_sgt(struct page **pages, unsigned int nr_pages)
>  {
> +	unsigned int i, start, nents = 0;
> +	struct scatterlist *sg;
>  	struct sg_table *sgt;
>  	int ret;
>  
> +	for (i = 0; i < nr_pages; i++)
> +		if (!i || !dmabuf_pages_contiguous(pages[i - 1], pages[i]))
> +			nents++;
> +
>  	sgt = kmalloc_obj(*sgt);
>  	if (!sgt) {
>  		ret = -ENOMEM;
>  		goto out;
>  	}
>  
> -	ret = sg_alloc_table_from_pages(sgt, pages, nr_pages, 0,
> -					nr_pages << PAGE_SHIFT,
> -					GFP_KERNEL);
> +	ret = sg_alloc_table(sgt, nents, GFP_KERNEL);
>  	if (ret)
>  		goto out;
>  
> +	sg = sgt->sgl;
> +	for (start = 0, i = 1; i <= nr_pages; i++) {
> +		if (i < nr_pages &&
> +		    dmabuf_pages_contiguous(pages[i - 1], pages[i]))
> +			continue;
> +		sg_set_page(sg, pages[start], (i - start) << PAGE_SHIFT, 0);
> +		sg = sg_next(sg);
> +		start = i;
> +	}
> +
>  	return sgt;
>  
>  out:
> 
> base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
> 
