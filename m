Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821892;
	b=vbi8/KmA4Fx/wcV8Y/i44alFZc5elq88NRyCjtXlkc7gHBManydo95VynMv9/Q/jk3ZL
	 pvH1+QMukGYtpqeK+C5RIEQk+alCCKedgKQOOoGY3dQIlakb4gxbAM/mGYsqsnfBcvwVC
	 lHDiIkEl3KN7LsKsyNXs3v0oh7Q8I3+jA41G/Q7tjxhFXDgDK2MB6AnDI1iuTIBCTfI73
	 TQg0fSUKscXMYd4rih077eAVdtC9gsrPuDN6BIyU/9W/JIdiR15TSi6UNXDAo+4utkhuA
	 DbD2e4CXQAnB+yffArw9MsAYZG2K6oSpbTWHLJw3j25MxAQRUjxOR/ZHJPwmiGYGDDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821892;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yzUTQlTKcOp1KxMOyO/Jx9U3vWRxZY6lROFlw4cvb4A=;
	b=blR5CNXLjv8bynxVnxUpTAgvTHSFNGC54f1HapchZ11KGjerRTbg+AtEg1k4lUXrrsJr
	 zCOnoqueq2nP0T60qRzNsr0099StcLPjsGnf7zrCjMzjTKsIRDQBH01G+dupFZh1d151m
	 zoN6pqnN2/xTnm9/amqGP6tiTDp/2gO6Tk0j+vSKNOQycDyja5wWexQEoEWRcbu2ApAFE
	 1btHTwnOy51rNtGUBwxaOkEyBjA/8KxFHYipl5HISJTyaXDnIxT3TZJKqa0GlHV1TlGQY
	 bTuuK/BRbZVxC69CYZ1dQsPpva0ujKiUT7Zg7rCT3Nno+uVN6yqZwRWqbDamL+Km05A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5DVH3Lb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D6E606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5DVH3Lb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF9E11F0092B;
	Wed,  9 Dec 2026 13:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821891;
	bh=yzUTQlTKcOp1KxMOyO/Jx9U3vWRxZY6lROFlw4cvb4A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J5DVH3LbqCWVrlzx4lvkZGVoKDDMwhKKOwS28TJ6JqYRwPMdJxLgePZ1rqP9pyG4V
	 gHTbYlSZRPiVmaexh1cXBv4MODBNi4wKWi+bYlt/2uL7GWahlNbCJClE8rUGl64VbK
	 CdKDSQ+AdwsArsgkjtsKIE3pTWdfnwQxerWdtRhyPRYSkj0HP8+qD1gCEeLTJ3nTLu
	 fM+PCrW28BPHjGNd0+BNF0puWtJRXFUR+4dF/9e6u66VJ1fz5ljHKh59JROb48ziaX
	 55CjHHwAeTprM4dzxwCJmGOzaK4Vv8NZhtXHJHN60Ka/fvra9zlRuFO67WVgava7fH
	 dJF5R+E9FeHzg==
Date: Wed, 9 Dec 2026 08:11:27 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
Cc: x86@kernel.org, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Rong Xu <xur@google.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8] x86/mm/64: free the gap between BSS_MAIN and
 BSS_DECRYPTED
Message-ID: <fe424850-8535-4bf2-a03d-cad6a803bb23-hamza@kernel.org>
References: <20261124010635.1299890-1-hamzamahfooz@linux.microsoft.com>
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
In-Reply-To: <20261124010635.1299890-1-hamzamahfooz@linux.microsoft.com>

On Mon, Nov 23, 2026 at 08:06:35PM -0500, Hamza Mahfooz wrote:
> With CONFIG_AMD_MEM_ENCRYPT=y, BSS_DECRYPTED puts .bss..decrypted on its
> own 2M-aligned range at the end of .bss. When SME or SEV is active,
> sme_postprocess_startup() clears the encryption mask for the whole range
> in the early page tables, one 2M page at a time.
> mem_encrypt_free_decrypted_mem() later frees the part of the range that
> isn't used, re-encrypting it first if needed.
> 
> However, nothing frees the padding that the 2M alignment inserts
> between the end of BSS_MAIN and __start_bss_decrypted. Kernels that
> support AMD memory encryption, e.g. distribution kernels or paravisor
> kernels running inside confidential VMs, still waste anywhere between 0
> and 2M - 4K on every boot, on any CPU, depending on where BSS_MAIN
> happens to end. e.g., built with GCC 16.2:
> 
>   .config                             _end - _text  padding
>   x86_64_defconfig + AMD_MEM_ENCRYPT         44.2M     616K
>   Arch Linux 7.3.5-arch1-1                   60.2M    1160K
>   OpenHCL paravisor, x64 CVM                 12.1M     196K
> 
> Mark the start of the padding with a new __start_bss_decrypted_gap
> symbol, it ends at __start_bss_decrypted. The start can't be derived
> from the existing symbols, as nothing marks the end of BSS_MAIN.
> 
> Free the padding at the beginning of mem_encrypt_free_decrypted_mem(),
> which runs on every CONFIG_AMD_MEM_ENCRYPT=y kernel, whether memory
> encryption is active or not. The padding lies outside of the range that
> sme_postprocess_startup() maps decrypted, so unlike the unused part of
> .bss..decrypted, it doesn't need to be re-encrypted.
> 
> Signed-off-by: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>

Ping?

> ---
> v8:
>  - Go back to freeing the gap from mem_encrypt_free_decrypted_mem(),
>    like v5 did. It is called on every CONFIG_AMD_MEM_ENCRYPT=y kernel,
>    so there is no need for an #ifdef or for a !CONFIG_AMD_MEM_ENCRYPT
>    variant of BSS_DECRYPTED, and only one new symbol is needed. (Boris)
>  - Free the gap before re-encrypting the unused part of
>    .bss..decrypted, so that a set_memory_encrypted() failure can't leak
>    it. (Sashiko)
>  - Explain the problem in the changelog, add measurements and move the
>    testing notes to the appropriate location. (Boris)
> 
> Testing: x86_64_defconfig + AMD_MEM_ENCRYPT + kmemleak +
> debug_pagealloc, booted in QEMU/KVM with pti=on, pti=off and pti=on
> debug_pagealloc=on, and in QEMU/TCG emulating an Intel Skylake CPU, where
> PTI is enabled by default. Each boot ran two kmemleak scans without splats,
> and the W+X check passed:
> 
>   Freeing unused kernel image (bss_decrypted gap) memory: 1948K
>   Freeing unused decrypted memory: 2036K
> 
> Also, tested on a CoCo VM running on an AMD EPYC 7763v which generated
> the following print:
> 
>   Freeing unused kernel image (bss_decrypted gap) memory: 184K
> ---
>  arch/x86/include/asm/mem_encrypt.h | 3 ++-
>  arch/x86/kernel/vmlinux.lds.S      | 2 ++
>  arch/x86/mm/mem_encrypt_amd.c      | 6 ++++++
>  3 files changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/include/asm/mem_encrypt.h b/arch/x86/include/asm/mem_encrypt.h
> index ea6494628cb0..c9722be2808f 100644
> --- a/arch/x86/include/asm/mem_encrypt.h
> +++ b/arch/x86/include/asm/mem_encrypt.h
> @@ -112,7 +112,8 @@ void add_encrypt_protection_map(void);
>  #define __sme_pa(x)		(__pa(x) | sme_me_mask)
>  #define __sme_pa_nodebug(x)	(__pa_nodebug(x) | sme_me_mask)
>  
> -extern char __start_bss_decrypted[], __end_bss_decrypted[], __start_bss_decrypted_unused[];
> +extern char __start_bss_decrypted_gap[], __start_bss_decrypted[],
> +	__end_bss_decrypted[], __start_bss_decrypted_unused[];
>  
>  #endif	/* __ASSEMBLER__ */
>  
> diff --git a/arch/x86/kernel/vmlinux.lds.S b/arch/x86/kernel/vmlinux.lds.S
> index 2438b89a4620..fae895638d06 100644
> --- a/arch/x86/kernel/vmlinux.lds.S
> +++ b/arch/x86/kernel/vmlinux.lds.S
> @@ -94,6 +94,8 @@ const_cpu_current_top_of_stack = cpu_current_top_of_stack;
>   * decrypted to avoid exposing more than we wish.
>   */
>  #define BSS_DECRYPTED						\
> +	. = ALIGN(PAGE_SIZE);					\
> +	__start_bss_decrypted_gap = .;				\
>  	. = ALIGN(PMD_SIZE);					\
>  	__start_bss_decrypted = .;				\
>  	__pi___start_bss_decrypted = .;				\
> diff --git a/arch/x86/mm/mem_encrypt_amd.c b/arch/x86/mm/mem_encrypt_amd.c
> index 2f8c32173972..357e4389a5e4 100644
> --- a/arch/x86/mm/mem_encrypt_amd.c
> +++ b/arch/x86/mm/mem_encrypt_amd.c
> @@ -545,6 +545,12 @@ void __init mem_encrypt_free_decrypted_mem(void)
>  	unsigned long vaddr, vaddr_end, npages;
>  	int r;
>  
> +	vaddr = (unsigned long)__start_bss_decrypted_gap;
> +	vaddr_end = (unsigned long)__start_bss_decrypted;
> +
> +	free_init_pages("unused kernel image (bss_decrypted gap)",
> +			vaddr, vaddr_end);
> +
>  	vaddr = (unsigned long)__start_bss_decrypted_unused;
>  	vaddr_end = (unsigned long)__end_bss_decrypted;
>  	npages = (vaddr_end - vaddr) >> PAGE_SHIFT;
> -- 
> 2.56.1
