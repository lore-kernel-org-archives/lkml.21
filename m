Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515484;
	b=cG9Hj3t+iCgEKYD9jodxhctE0xTl6JGSogr5tzFTwsEwG/M+bBNt9/x0O8F0KpggGgW0
	 vendAa0pVUzW74psJXCA7QQBa/TY6YUZomQaN57P8kRfZOtPa2ahmXO2SBqXb4wK52ny8
	 pJ8UgvHkhb62Xu8Jy5UTYMEP49EesS/JDS2yo34t0mVGoxHw2EY22qa/fHPc+8DnH45Ow
	 a2KGPNRjgpVr59dpl+VQpidisfiC3i3KlFGyeGJpl1Ibu9N+styImr7f/i1WcVSkM0uxz
	 dCSxdowDR2bk2LYoZYX+JplmDSE/SZ8HU8ipCHXf6kL21FNf4oL/YhZj9cEk5gZ1J+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515484;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CWNmkqUuI5/FykyP3fXQrhUeuyONTbWkf+WsrZiZB1w=;
	b=k7IFaenEWNVrjiMVEm4cyuOioikSP4HVNNXz2vn5s1KLDCehfqFO5+Tm1evTqtrJh4d8
	 XALwkYoGWJasZobuipouGdSPQbjzuuhPj8/tFd00Qm2vwjLYlGMwdI4JXNC8z5nbamMi2
	 4eyfZkHMp/Y2U+mhvDJ5uoh/KjZiFg5QxnW6kPOeAUewiAqJ0cwhx7hPXQ4wYfVJihHU/
	 3uP9Z+HvNwiY2AenvGZaZY6ijcZuQXdk5qtldT4ciqr/G3HnWu35zd+B+ngQd4y5XdNG6
	 mpPMR0y2D9wpu8aEI7tI8ES9IWqJ8Q1uyRUguEGsVhLPgyDylWgkXTJNeHEp/suc2Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=im48aCdj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B86606A323;
	Thu, 17 Dec 2026 13:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=im48aCdj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B1121F01564;
	Thu, 17 Dec 2026 13:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515484;
	bh=CWNmkqUuI5/FykyP3fXQrhUeuyONTbWkf+WsrZiZB1w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=im48aCdjA6LXlxI3XgCIJaLNgdAUYa1J9nV0yAQ/8/Xxfdcze3z78lBQPuceVzICo
	 3RSPXOuFLEq6bgtlKLUrmPP0xTurRzAzBrbnrPEmYZhqlYRz5vw7/ySsfOHmWMeIgK
	 MZG9X/xpMH1jJ71BRvPNcFH73u4umLr3flLV9jBOfk6+SDj0l3UUWEaYVb6sHdlhIw
	 WCw/MM47nzwEE+ozUZR3Um7+SjTcQXWWc7RMpf+Tmw7neCKERhrmNst7ODhb0P9Yd0
	 WL5hZeHfzzSUnJd06l9cZg12BDQM4a20IjYxG+fb8QdNBPMsZqI2GkRN2mjUvLnCbl
	 ahgABXnt5nBZA==
Date: Thu, 17 Dec 2026 15:51:16 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>, Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Alexander Graf <graf@amazon.com>, linux-doc@vger.kernel.org,
	kexec@lists.infradead.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH] kho: docs: note that early allocations use memory
 without preservations
Message-ID: <ayPo1HVFBQRdjddz@kernel.org>
References: <c290893412df36aae1ce31d2abc0e9cbefaf0f1e.1796934988.git.chris@chrisdown.name>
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
In-Reply-To: <c290893412df36aae1ce31d2abc0e9cbefaf0f1e.1796934988.git.chris@chrisdown.name>

Hi Chris,

On Thu, Dec 10, 2026 at 03:37:07PM -0500, Chris Down wrote:
> The boot memory regions section says that after kexec the new kernel
> only allocates from bootmem until the page allocator is up. That stopped
> being true with commit 14773e2aa4c5 ("kho: extend scratch"). Once
> kho_discover_noprsrv() has marked each 1 GiB block with no preserved
> memory MEMBLOCK_KHO_NOPRSRV, memblock allocates from those blocks as
> well as from bootmem. HugeTLB pages that memblock allocates at boot are
> kept out of bootmem altogether, and since commit fdd843f2be1a ("kho:
> exclude hugetlb memory from scratch size calculation") they are not
> counted when sizing it.

This is too wall-of-texty :)
 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
> This is based on the liveupdate tree's next branch, since it needs
> 8bf088cb4aa5 ("kho: docs: update description of bootmem regions") from
> liveupdate-7.5, which mainline doesn't have yet.
> 
>  Documentation/core-api/kho/index.rst | 18 ++++++++++++++----
>  1 file changed, 14 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/core-api/kho/index.rst b/Documentation/core-api/kho/index.rst
> index b09547e10ba2..92860ed1bdd2 100644
> --- a/Documentation/core-api/kho/index.rst
> +++ b/Documentation/core-api/kho/index.rst
> @@ -47,8 +47,8 @@ Boot Memory Regions
>  
>  To boot into kexec, we need to have a physically contiguous memory range that
>  contains no handed over memory. Kexec then places the target kernel and initrd
> -into that region. The new kernel exclusively uses this region for memory
> -allocations before during boot up to the initialization of the page allocator.
> +into that region. The new kernel uses this region for memory allocations
> +during boot up to the initialization of the page allocator.
>  
>  We guarantee that we always have such regions through the boot memory regions:
>  On first boot KHO allocates several physically contiguous memory regions. Since
> @@ -63,9 +63,19 @@ Regions that would be empty are not allocated. For example, there is no low
>  memory region when ``ARCH_LOW_ADDRESS_LIMIT`` covers all memory, and there is
>  no global region when ``CONFIG_NUMA`` is disabled.
>  
> +The boot memory regions are not the only memory that early allocations can use
> +after kexec. Right after ``setup_arch()``, the new kernel finds every 1 GiB
> +block that holds no preserved memory and marks it ``MEMBLOCK_KHO_NOPRSRV``.
> +From then on, memblock allocates from these blocks as well as from the boot
> +memory regions. HugeTLB pages that memblock allocates during boot only come from
> +these blocks and never from the boot memory regions, because they can be
> +preserved. Allocations made from ``setup_arch()``, such as the area reserved for
> +``cma=``, happen before this and can only use the boot memory regions.

I wouldn't mention setup_arch() here. Just distinguish "very early" vs "not
too early".

And HugeTLB part should be a separate paragraph IMHO.

> +
>  By default, the size of the boot memory regions is calculated based on the
> -amount of memory allocated during boot. The ``kho_bootmem`` kernel command line
> -option may be used to explicitly define the size of the boot memory regions.
> +amount of memory allocated during boot, not counting those HugeTLB pages. The

The free memory KHO finds is not necessarily for HugeTLB, it just happens
to be the largest and in some cases the only consumer.

> +``kho_bootmem`` kernel command line option may be used to explicitly define the
> +size of the boot memory regions.
>  
>  The boot memory regions are declared as CMA when the page allocator is
>  initialized so that their memory can be used during system lifetime. CMA gives
> 
> base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.
