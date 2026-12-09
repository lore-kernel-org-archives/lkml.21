Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782319;
	b=APSA3PzomkBYQe3v/f028b3izdDRAWzAp+kCITIxBoO8U96heXt80AXlfPvCzWHxJwQL
	 zHhdctIt1a1q6oS+hM06MTcGo01hm7wxfbLA62rZuR/lGsTp6i+2A3Y/MAotlTat6xrV1
	 2DqPNX7WgDIjBvCbSe1Dp/fAn+kTYEMf6BXIWg8iB+/Z1lxjo4TYka+zOrrMAfSs494pv
	 TK5UryZp4CC2N0mP4vOYiX7KzTqIFNYSsSs6x+ERBeH0Rh1EbzZCBdlW0LYY6j7KVqK3v
	 NIHxOlnCbfxDgJj/QVJsZ+eEvrfjo2v2+pg+D7/9nMbq/nbhdcl4Dq1yl+XFWF9EQ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782319;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Pnz0Uzm7I6trT/hpNinlGUI/rnyv8x6XqRcFvq+UnzY=;
	b=kdoNWdZ4rgH6fWZNsybxRfwTOvtMpgOYshlviTSqfcuhL3biZQjdlVZIiVRqjSZinIJm
	 jsdxCWwt4pcLEbDtpJlYwjCWvU6le9KsWSX1PN7wkJqPlKrAgXFYgbRugy5hVwxBgFChZ
	 iqksNLS+VwKWXlezjdIFHxLF84jpUQmQ0k/sPX2E/Yjo8AYiD2Iw2eVlejBqtbTiDkt/w
	 n6tp9P4NOaAA3kXmZxmD3QAWwZe1eVBhXgVyWW4AmDmzcephB0s2vlH6OJwqKjRk8o75y
	 HoLWzGROpxnWVBFUOiX2gFLBstgiG7mDWluit5UKKX3ns4Ri+4RBrtzvCbOMo1w69OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="rL/OslcP";
	arc=none smtp.remote-ip=91.218.175.110
Received: from mta0.migadu.com (out-110.mta0.migadu.com [91.218.175.110])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9DD606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rL/OslcP
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NCdgK89cC/C2bUzXDsi8IxumAPuoUVw7fc4Is3ttwH4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796782315; v=1; x=1797387115;
 b=rL/OslcPXiQhXt/KriFtvk0N8D8w1YzMhSUpFa6Q9fNqnZez/85EqndsUHvScop/YP5ZgeCx
 GwECEE3Px7nx38jQ9Dws3riPdeV5QCJppGtIKMFhE40z6yJirUL8GuWXz90kJngzxX/XMLwKaAm
 etyXfZZGBtHir2rknR1BMOWg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 90cb6096d1921f42;
	Wed, 09 Dec 2026 02:11:55 +0000
X-Mizu-Trace-ID: 90cb6096d1921f42
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 10:11:51 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] Documentation: kdump: Mention that the
 crashkernel offset must be aligned
Message-ID: <axi45_JXhFJUebL6@fedora>
References: <cover.1796764253.git.chris@chrisdown.name>
 <2eca4e934dd7aabb5f39e80e8f7b2b2f55e76572.1796764253.git.chris@chrisdown.name>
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
In-Reply-To: <2eca4e934dd7aabb5f39e80e8f7b2b2f55e76572.1796764253.git.chris@chrisdown.name>

On 12/08/26 at 04:38pm, Chris Down wrote:
> kdump.rst says that if the start address in crashkernel=size@offset
> isn't aligned to the architecture's alignment, the space below the
> alignment point is wasted. That isn't quite true even for s390, which
> rounds the start address up, since the reservation then just starts at
> the next aligned address and the memory below it stays usable. But x86,
> arm64, riscv and loongarch pass the offset unchanged to
> reserve_crashkernel_generic(), which actually has different behaviour.
> It, instead, simply reserves nothing at all, which is quite different
> from what the docs say.
> 
> So, let's document the rules here to avoid confusion and a missing
> kdump when it's needed.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/admin-guide/kdump/kdump.rst       | 15 ++++++++++-----
>  Documentation/admin-guide/kernel-parameters.txt |  4 +++-
>  2 files changed, 13 insertions(+), 6 deletions(-)
> 
> diff --git a/Documentation/admin-guide/kdump/kdump.rst b/Documentation/admin-guide/kdump/kdump.rst
> index 7587caadbae1..b0c270ba66e6 100644
> --- a/Documentation/admin-guide/kdump/kdump.rst
> +++ b/Documentation/admin-guide/kdump/kdump.rst
> @@ -264,10 +264,14 @@ crashkernel syntax
>  
>           crashkernel=256M
>  
> -   If the start address is specified, note that the start address of the
> -   kernel will be aligned to a value (which is Arch dependent), so if the
> -   start address is not then any space below the alignment point will be
> -   wasted.
> +   If the start address is specified, it has to be aligned to a value which
> +   is arch dependent. For example, it is 1MiB on x86, and 2MiB on arm64,
> +   loongarch, and 64-bit riscv. If it is not aligned properly, nothing will
> +   be reserved.
> +
> +   However, note well that on some architectures like s390, unaligned start
> +   addresses are rounded up instead, and the reservation starts at the next
> +   aligned address.

Then it sounds like s390 isn't doing a right thing. crashkernel=x@y is
supposed to be an expert command, means you know very clearly the memory
layout and occupation of the current system, and you want to reserve the
memory region exactly as you see. Rounding up will obviously break the
semantics. Anyway, it's up to s390 dev.

>  
>  2) range1:size1[,range2:size2,...][@offset]
>  
> @@ -341,7 +345,8 @@ Boot into System Kernel
>  
>     On x86 and x86_64, use "crashkernel=Y[@X]". Most of the time, the
>     start address 'X' is not necessary, kernel will search a suitable
> -   area. Unless an explicit start address is expected.
> +   area. Unless an explicit start address is expected. Note that X, if
> +   explicitly specified, must be aligned to 1MiB (0x100000).
>  
>     On ppc64, use "crashkernel=128M@32M".
>  
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index dce9b8f3ae98..91592d86e998 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -1061,7 +1061,9 @@ Kernel parameters
>  			upon panic. This parameter reserves the physical
>  			memory region [offset, offset + size] for that kernel
>  			image. If '@offset' is omitted, then a suitable offset
> -			is selected automatically.
> +			is selected automatically. Some architectures require
> +			offset to be aligned, and will fail to reserve anything
> +			if it is not properly aligned.
>  			[KNL, X86-64, ARM64, RISCV, LoongArch] Select a region
>  			under 4G first, and fall back to reserve region above
>  			4G when '@offset' hasn't been specified.
> -- 
> 2.56.1
> 
