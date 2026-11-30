Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=184.106.54.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037845;
	b=gd7riX69Sb6sPS/1DoZAtxhPOh6M8nWtsOL2nA/KecxF7GItJnuTuxbwF9vG9EsXo+67
	 pt8gbdG5Owj2R1vf95C8DaRwF6IEkBlgY4HZBbDYMNuNhkrLDOb/1xhGPGOlI28NCNFYb
	 vCIfmg8AueQSyzmzgDs0a30XMf1Y0nCJEKritQEwK7QZv8fLNnhz8Y0oQGNFrImVq3Tv8
	 gtI/8uc4yn8gDOJDcusE12fJ/9snunFshRJfY2q1xjt7g6XPBxAcJz6PkJL1+EQA6Slxf
	 XOqPIJc6WbMlC+z8igMvN7DeuF8ZQa0SOJ7EPOp3Q/z0U8HycpoVmAztDlVQZcZ7Ltg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037845;
	h=DMARC-Filter:DKIM-Signature:X-Auth-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Classification-ID;
	bh=jHP1w5YWoixgPlCTMQRuYbXRZe6Z+rKtRKiLcEzRQIM=;
	b=y/gebtxwUL3EufEJjSRrHKH4MEKMyJD49bs+LkaugIe93gJJmXq9yIb9bo6nH2L067xL
	 KtOKEL5Nzdvn2kUmD0BCcILUoZnSY9BBP4aJX5JrXXn585msfv3+wvOy8J7Obk6NMBmN7
	 iPOFdcnPsfTYCoL/6V0JC50vL4xsLan1aq7hBWgSZ67MnMLsBY3nXO9kRXMB6BOjY5JZx
	 ERtUhHz7eUmiV5kDG9xQnIw143lL5RV22BQZlP4svkL+it4xFAX8KqeDdcNseJ9bashsF
	 IzFS34z+XMtlgGdREs/OA70hgcThCx+IhO22L3Vo7tm9Jj7tTho8KHW/Wd3OxiFJscw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mev.co.uk;
	spf=pass smtp.mailfrom=mev.co.uk;
	dkim=pass header.d=mev.co.uk header.i=@mev.co.uk header.a=rsa-sha256 header.s=20221208-6x11dpa4 header.b=wOafo7nh;
	arc=none smtp.remote-ip=184.106.54.108
Received: from smtp108.ord1d.emailsrvr.com (smtp108.ord1d.emailsrvr.com [184.106.54.108])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E586606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E586606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mev.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mev.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mev.co.uk header.i=@mev.co.uk header.a=rsa-sha256 header.s=20221208-6x11dpa4 header.b=wOafo7nh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mev.co.uk;
	s=20221208-6x11dpa4; t=1796037838;
	bh=VP8OczjWMITNbcNCFm8wFDhPIMaZ2BupFVLnLyfkZD8=;
	h=Date:Subject:To:From:From;
	b=wOafo7nhG46h3tsc7B2G6ro0TMq0GI1KiKM/xgJE/LLAvoAApk344gqhnquYXbwsD
	 7drFQx4Em8SC89nAffsQevpHMiBZmMTXHJ4JiGYgZk7+rpmArU0tyNIaBL5taDO7ur
	 3ZDtGXPjdft3cW7wxiIK6Rn/po4Wy2Ypowyw/kvU=
X-Auth-ID: abbotti@mev.co.uk
Received: by smtp22.relay.ord1d.emailsrvr.com (Authenticated sender: abbotti-AT-mev.co.uk) with ESMTPSA id CC4ECE0249;
	Mon, 30 Nov 2026 06:23:57 -0500 (EST)
Message-ID: <64e2050d-7718-4358-a3f7-180bf4275144@mev.co.uk>
Date: Mon, 30 Nov 2026 11:23:56 +0000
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
Subject: Re: [PATCH 2/2] comedi: Reject MAP_PRIVATE mappings of the buffer
To: Chris Down <chris@chrisdown.name>,
 H Hartley Sweeten <hsweeten@visionengravers.com>
Cc: linux-kernel@vger.kernel.org,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <cover.1795963468.git.chris@chrisdown.name>
 <d49050ef05ee5b92add1685d7cecad3634efdedd.1795963468.git.chris@chrisdown.name>
Content-Language: en-GB
From: Ian Abbott <abbotti@mev.co.uk>
Organization: MEV Ltd.
In-Reply-To: <d49050ef05ee5b92add1685d7cecad3634efdedd.1795963468.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Classification-ID: 16f0bddf-be64-4aa2-915e-8318572f4d66-1-1

On 29/11/2026 19:33, Chris Down wrote:
> comedi_mmap() maps a buffer that wasn't allocated for DMA one page at a
> time with remap_pfn_range(). For a CoW mapping, remap_pfn_range() only
> works when a single call covers the whole VMA, since it records the pfn
> in vm_pgoff so that vm_normal_page() can tell the original pages from
> CoW copies.
> 
> So today a MAP_PRIVATE mapping of more than one page fails with -EINVAL,
> while a mapping of a single page succeeds and gets its vm_pgoff replaced
> with the pfn. comedi_vm_access() then computes the buffer offset from
> that pfn, which is well past the end of the buffer, so reading the
> mapping through /proc/pid/mem or ptrace fails.
> 
> A private copy of a buffer that the driver keeps writing to isn't useful
> anyway, and comedilib only ever maps it with MAP_SHARED. Let's reject
> CoW mappings up front, as other drivers mapping pfns do, so the result
> no longer depends on the size of the mapping.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>   drivers/comedi/comedi_fops.c | 10 ++++++++++
>   1 file changed, 10 insertions(+)
> 
> diff --git a/drivers/comedi/comedi_fops.c b/drivers/comedi/comedi_fops.c
> index d31214f1a8c1..862590dc7fcf 100644
> --- a/drivers/comedi/comedi_fops.c
> +++ b/drivers/comedi/comedi_fops.c
> @@ -2527,6 +2527,16 @@ static int comedi_mmap(struct file *file, struct vm_area_struct *vma)
>   		goto done;
>   	}
>   
> +	/*
> +	 * remap_pfn_range() can only set up a CoW mapping in a single call
> +	 * covering the whole VMA, but we map the buffer page by page.
> +	 */
> +	if (vma_is_cow_mapping(vma)) {
> +		dev_dbg(dev->class_dev, "mmap() must use MAP_SHARED.\n");
> +		retval = -EINVAL;
> +		goto done;
> +	}
> +
>   	size = vma->vm_end - vma->vm_start;
>   	if (size > async->prealloc_bufsz) {
>   		retval = -EFAULT;

Looks good, thanks!

Reviewed-by: Ian Abbott <abbotti@mev.co.uk>

-- 
-=( Ian Abbott <abbotti@mev.co.uk> || MEV Ltd. is a company  )=-
-=( registered in England & Wales.  Regd. number: 02862268.  )=-
-=( Regd. addr.: S11 & 12 Building 67, Europa Business Park, )=-
-=( Bird Hall Lane, STOCKPORT, SK3 0XA, UK. || www.mev.co.uk )=-
