Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849355;
	b=WRgyYIhgjpjY512jzP1FCxdqqp9/624P6wv/FNHtDLyux1pTdj9ou9QUQwwZ3+GhoDLb
	 w1JWVKZ3gOtgfyrJvPpzntI3WE/GpTZCl8CpYISSuDo8+tagcnbPm6id31Anjp0fMbZFP
	 1/pNPO/Q2/aQdfc7n+vu6jn0GF8fSG82TxXPzmD7oUkXul/9srZ807EnxmnOW+rgT6CLS
	 c0oY9J/FxQy3WziIPnmvqIKw2c1QGPpd/57561HCShfFbmq6Uc9cOunUqTyndHsgy9kAj
	 DzIT8KNEmnzzqsjE9A3JRIrrNQkEbXzRVJtj/K5CgSpXg9r39KzMTIxjw4xgsqBOWHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849355;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=May8oodOTkbDNUlwCEHXIO9WRZuH7vlnnDtdI/mPFFA=;
	b=C6R/1T8+1uu7cIffDjZCx428l7uaj+i4Fz5gfvjvJJVG+q0Pan6w6ucpRQypi5gSckdz
	 m2ycefdwdLJxBTub6dN9B0xP3iddZs6L6S7NsU6FeKbHu6EfUNkr9CwH5xRH1Ck6hZ+yt
	 bacaPOAcJQJpBHF0xPUWXcOseAKyk/DMAboacrwtu+n3Ru3QFEM5tlYPGrd4iSv31E0HH
	 pxiQ2b0sxh03N+ba2U3Th2byrG8/z771b3VFt8LpCLgLgc1n/WUFgYZfW0aJsqwsm4TXm
	 s0uIqHbW/jJvx8bkqmCA4BOd71ewoxMP8imNW2HwwdPMP9bgKuxGTiM51bd+IbJ2F2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=gDHkKsKS;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7014E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7014E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=gDHkKsKS
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 0808C40E0277;
	Wed,  9 Dec 2026 20:49:12 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id G3Itzdn0ftrM; Wed,  9 Dec 2026 20:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796849348; bh=May8oodOTkbDNUlwCEHXIO9WRZuH7vlnnDtdI/mPFFA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=gDHkKsKSaaemU5PbhzA3aWq+t/YaOpNN29fXGDaTT/cpPlmgVl0JgpamTkr1f+bA2
	 M/iBzVjr74dRfbvxhmgU/mXXNts+LyeG/atRwD8yIFiDAE5KGqMGeErQvr8R8EAwVU
	 MVowoeNPSDzHHVbVXW87wxYphhvZzOG4zjS1NTpRVse0AvcJlulc/ceSTbI1bp9EWg
	 sqdsDdfJJ0ckjOESQ1k/et7ys5Wj7ji9bBnmOldHZefJWiqMl3zClaKsza860cMQHE
	 /T+Dsm1Hk6yl9pJ4gX1GfZOp9QT41CjqEhyBSNez9d/RLWlKKaOnAGZcJcGTvPKmUl
	 /AOaQYh9HhyNAoEqPvF5g+z5hkcaBhtxE/rdFckjqhzv1FqAyNfjrYpFpehRCsAxUg
	 DLS+h13Kx2rQZiHjP3ivTqgOWQfz4REQkQaz7aErw56dnl1V8sTpzwGPAmo0jBUjTB
	 QQqgU/ibNlyPavVJnPJkNelrVVkkoJ+0DpGHmuEVJ85js3TXKkxpsChakNtgEhH/gW
	 UgzfN+rhz2XsxIDUO1Mr0sNwz8fCuv9QaC3x3+lXMKyRCEsiionURHxYVSBcyDk0FQ
	 vZlBP5Nq/xxBk7SPvNHCBC995URe0cW03U9BrVTAxmZYrssc+vi+u4Z37If1O1coza
	 oZ8WCLFQg8FLO/D+15L6m/B8=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 0E15D40E026E;
	Wed,  9 Dec 2026 20:48:56 +0000 (UTC)
Date: Wed, 9 Dec 2026 12:48:53 -0800
From: Borislav Petkov <bp@alien8.de>
To: Tom Lendacky <thomas.lendacky@amd.com>
Cc: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>, x86@kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Rong Xu <xur@google.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8] x86/mm/64: free the gap between BSS_MAIN and
 BSS_DECRYPTED
Message-ID: <20261209204853.GCaxm-tQya4Ee5wPd5@fat_crate.local>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261124010635.1299890-1-hamzamahfooz@linux.microsoft.com>

Hey Tom,

On Mon, Nov 23, 2026 at 08:06:35PM -0500, Hamza Mahfooz wrote:
> With CONFIG_AMD_MEM_ENCRYPT=y, BSS_DECRYPTED puts .bss..decrypted on its
> own 2M-aligned range at the end of .bss. When SME or SEV is active,
> sme_postprocess_startup() clears the encryption mask for the whole range

isn't your SME "cleanup" removing all that code along with the BSS_DECRYPTED
gunk? :)

Leaving in the rest below for reference:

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
> 

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
