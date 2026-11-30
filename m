Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=184.106.54.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037815;
	b=2tCjIuQ8/J02Za2YYp9aMI3+LgBjUGNOkZYxP/bTfAfShso+/byMhXPnenqfsinHGMcM
	 UvLqAZOH5OK2Qka/Bn2PfETEJRJqS5ezkghRGTW++QSe4AH9pDEGgXW2Hm38gA7TgOzu/
	 BWZMsWM4NoIfz3Ic1HxJbwk8hi7dkCQkeS433xT65v98xJMCDIG1imtmGyCFFztIEKffs
	 lzb45aP5z9mnmC0jj6P8QeUkw3aoIclihl1cA4VCs6sEWLCTwi1D044lAimCe/SAJJchk
	 3LKPLKRQs4XOA4wq06zufhTepQ07DxsISZnuHnmJXiQ0OUXm6nE4yMeZfj1e6G1EgOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037815;
	h=DMARC-Filter:DKIM-Signature:X-Auth-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Classification-ID;
	bh=+u7Bc8f/GPNwsFEbTU2B2O9VZACBacyCeVoFvzb3pwc=;
	b=de2er57c8TdbDJtMcmuSbSFSUMXFbfSxVDveeYV6CJDRIlZRp95+lfFHeDJT9qzla+h8
	 YR4pIFGGXS+XUFfmb2gERUPzHWo2DBFR/2XxcRDfzI0oiWINWfiBtpRkN27bX4g2aC+kt
	 tccZ1/NT7Y3+K9Ki/PImFyzLTh93VFs33Nb3kfbXvJwfnkMFIrheQHcFNqGF+acKxVowL
	 BfnvVa/F41tZbi7sxokJAQerv+R5H0iYwRrMu6/yc0/KmJGcse11itcf/KC/Jdw7agzil
	 +5/FU/sTyu7Lz+NUyPL/kxywaGcbfWruA6rduOKb10pkRfcloTGLAJtCUXym2BSX5sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mev.co.uk;
	spf=pass smtp.mailfrom=mev.co.uk;
	dkim=pass header.d=mev.co.uk header.i=@mev.co.uk header.a=rsa-sha256 header.s=20221208-6x11dpa4 header.b=xoFq5k7M;
	arc=none smtp.remote-ip=184.106.54.91
Received: from smtp91.ord1d.emailsrvr.com (smtp91.ord1d.emailsrvr.com [184.106.54.91])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C232B606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C232B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mev.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mev.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mev.co.uk header.i=@mev.co.uk header.a=rsa-sha256 header.s=20221208-6x11dpa4 header.b=xoFq5k7M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mev.co.uk;
	s=20221208-6x11dpa4; t=1796037808;
	bh=Kv7UfbVTl/5UoHThj1EpxewvUW2fjpXfmdhAdhNh5UY=;
	h=Date:Subject:To:From:From;
	b=xoFq5k7M5Ijli/3N9yaLlD0fQIS3g/X/ZNeI7wjxp44SRSr53+aPXvWobvtccmy/p
	 tJvkos6GLWO1Cwfe6FSQVZ2WFFQovlA2R4cgxYWL7a7Fm+CSLy1LhcHHi9NgB0WqNB
	 mLHew5xKduM6cQvXDEwoXdK2iXYnofwwLPV65K5k=
X-Auth-ID: abbotti@mev.co.uk
Received: by smtp12.relay.ord1d.emailsrvr.com (Authenticated sender: abbotti-AT-mev.co.uk) with ESMTPSA id 1534FE0197;
	Mon, 30 Nov 2026 06:23:27 -0500 (EST)
Message-ID: <aa0e7f60-97b5-4db7-b7d0-836758254f5f@mev.co.uk>
Date: Mon, 30 Nov 2026 11:23:27 +0000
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
Subject: Re: [PATCH 1/2] comedi: Prevent writes to the buffer through
 read-only mappings
To: Chris Down <chris@chrisdown.name>,
 H Hartley Sweeten <hsweeten@visionengravers.com>
Cc: linux-kernel@vger.kernel.org,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <cover.1795963468.git.chris@chrisdown.name>
 <13c8fcd517154be888f62bc76754f4052b3590ff.1795963468.git.chris@chrisdown.name>
Content-Language: en-GB
From: Ian Abbott <abbotti@mev.co.uk>
Organization: MEV Ltd.
In-Reply-To: <13c8fcd517154be888f62bc76754f4052b3590ff.1795963468.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Classification-ID: cefd4e19-71f8-47cc-8892-d734e2db3759-1-1

On 29/11/2026 19:33, Chris Down wrote:
> comedi_mmap() maps the pages of a buffer that wasn't allocated for DMA
> with remap_pfn_range(..., PAGE_SHARED), ignoring vma->vm_page_prot. As a
> result, the PTEs it installs are always writable, even for a PROT_READ
> mapping, and even when the device was opened O_RDONLY (where VM_MAYWRITE
> is clear and mprotect() refuses to add PROT_WRITE).
> 
> For example, with comedi_test attached as /dev/comedi0:
> 
>      fd = open("/dev/comedi0", O_RDONLY);
>      p = mmap(NULL, 4096, PROT_READ, MAP_SHARED, fd, 0);
>      *p = 0x5a;
> 
> The store doesn't fault, and the byte in the read subdevice's buffer
> changes from 00 to 5a. So anyone who can open a comedi device read-only
> can overwrite the samples in the acquisition buffer that are read by
> whoever is running the command. The same goes for a one page
> MAP_PRIVATE mapping, where a store should break CoW but goes straight to
> the shared buffer instead.
> 
> The DMA path is already fine, since dma_mmap_coherent() builds its PTEs
> from vma->vm_page_prot.
> 
> Let's pass vma->vm_page_prot to remap_pfn_range() as well, so the PTEs
> are only writable when the mapping is. Writable MAP_SHARED mappings of a
> device opened O_RDWR, as comedilib's demos use, still work as before.
> 
> Fixes: ed9eccbe8970 ("Staging: add comedi core")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>   drivers/comedi/comedi_fops.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/comedi/comedi_fops.c b/drivers/comedi/comedi_fops.c
> index 6d71ceeff6fc..d31214f1a8c1 100644
> --- a/drivers/comedi/comedi_fops.c
> +++ b/drivers/comedi/comedi_fops.c
> @@ -2574,7 +2574,7 @@ static int comedi_mmap(struct file *file, struct vm_area_struct *vma)
>   			buf = &bm->page_list[i];
>   			pfn = page_to_pfn(virt_to_page(buf->virt_addr));
>   			retval = remap_pfn_range(vma, start, pfn, PAGE_SIZE,
> -						 PAGE_SHARED);
> +						 vma->vm_page_prot);
>   			if (retval)
>   				break;
>   

Looks good, thanks!

Reviewed-by: Ian Abbott <abbotti@mev.co.uk>

-- 
-=( Ian Abbott <abbotti@mev.co.uk> || MEV Ltd. is a company  )=-
-=( registered in England & Wales.  Regd. number: 02862268.  )=-
-=( Regd. addr.: S11 & 12 Building 67, Europa Business Park, )=-
-=( Bird Hall Lane, STOCKPORT, SK3 0XA, UK. || www.mev.co.uk )=-
