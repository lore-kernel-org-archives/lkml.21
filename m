Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319449;
	b=uU8zdjHcsNh2X3H8fdRFdcYRC6/cGcZYxY8a0BM/jMUFg4iJ2XqEQ88adqQebK94DzjL
	 ziS7L1Nx3xWCyJoy4DuXyxO8Raw6e2fsDOOR2i2DLbkhqtQSF6gNvuP8GwBRGtsbgzVwI
	 5oOTamHAMvB+VdzIrGfkDaBAFewGGXfGG8Uv8BOiLrHIqJ0jWvR3wtpqd8SdKlSZu/2sn
	 K2CvxO6tbwPcGCD8EslisCmaTqcS/Iq+EqhYXRcKNCmfSKD1zlZ5gFKI8LU9SkKm0TPN5
	 bpFyIsGn5wsnIcvJBFpZmGjsFlnvhyHbKWdwXDvkJoS+Rst3ggHXAwPme4VZHbNzd9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319449;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m3s33zCuwbnc9CadCxzjr9tMR/KeGN0ErgAFSkX/CBc=;
	b=FV3DXUJZVJXVd2jU2Didam4YhFk2amIfl4HveSyq6IP9Ica6+sreC0WtOat2B43RynX5
	 d7rRW0paPGf2ohUss3ngvgsc9dMIqoBVj0vdpxboMVcoPNR2NgjJSgmKy28svYx5+KaLn
	 Z432FOiDV63yTm8JTAQLrRJj6HTsofQWXQOqEM98TZIRFfY2+J3KeVob44jdsaDsidqDa
	 nK94oBhmEwzbTxmcGldEqWSsjPZIwvDHELI8DuuFe/CB7SUPgkIG+gQccQ+vSBn7zBd4F
	 qg+AyZ6iI9M2acuQRtuiRIFoC4h1lB6VU5ishNYa7SKUYaWKs4OOo6tGkAKnyXHp5cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X9/PHTRf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50502606A31D;
	Tue, 15 Dec 2026 07:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9/PHTRf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CCB21F01564;
	Tue, 15 Dec 2026 07:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797319448;
	bh=m3s33zCuwbnc9CadCxzjr9tMR/KeGN0ErgAFSkX/CBc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X9/PHTRfiBLS566pJ849Z311K4nuYwbZrPpeDuNyFUryGgsoX5yDRuj37FvmXkNCp
	 Vc10qLJZoRDF5/fP+vIn6ySmtdWyUXjjmvxOcVquNNt2xYxPLzwng/Q63HnPhyS6L1
	 QX3iyC6Q13BijNvuQXeGudUWOvvGGUv5OM5bTHOGlizCt4HwBN7V0/DAFz9G7GjVs7
	 W4V5KBPS32KMlbAhD46foOS8AIwABXgD6gTDVIb7X0KPRmgdY2GBPwx6m0lmxgYOHf
	 EIESJf0Lck0d30Taf5P/G8mSVsKNl+vvZwtcbBdiirzX41BcZpHuQVoN4aOfpJvOza
	 65oThoJpfW3Pg==
Date: Tue, 15 Dec 2026 09:24:00 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Chen Pei <cp0613@linux.alibaba.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Mimi Zohar <zohar@linux.vnet.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>
Subject: Re: linux-next: manual merge of the liveupdate tree with the
 integrity tree
Message-ID: <ayDrENj259IjFFqB@kernel.org>
References: <ayAg5CjfVGTRC7lg@sirena.org.uk>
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
In-Reply-To: <ayAg5CjfVGTRC7lg@sirena.org.uk>

Hi Mark,

On Mon, Dec 14, 2026 at 05:01:24PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the liveupdate tree got conflicts in:
> 
>   arch/arm64/Kconfig
>   arch/loongarch/Kconfig
>   arch/riscv/Kconfig
>   kernel/Kconfig.kexec
> 
> between commit:
> 
>   4e15e8ed59e07 ("kexec: Select ima_get/free_kexec_buffer() with CONFIG_HAVE_IMA_KEXEC(_OF)")
> 
> from the integrity tree and commits:
> 
>   3ee61b107303f ("riscv: Add support for KHO")
>   458b1223ebda8 ("arch, kexec: declare kexec and crash capabilities in Kconfig.kexec")
> 
> from the liveupdate tree.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

Thanks!

It seems that diff shows a lot of unrelated changes here :/

> diff --combined arch/arm64/Kconfig
> index 03a027f7642ec,c47a2e8d781b3..0000000000000
> --- a/arch/arm64/Kconfig
> +++ b/arch/arm64/Kconfig
> @@@ -97,7 -97,6 +97,7 @@@ config ARM6
>   	select ARCH_SUPPORTS_SCHED_CLUSTER
>   	select ARCH_SUPPORTS_SCHED_MC
>   	select ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH
>  +	select ARCH_WANT_BPF_JIT_ALWAYS_ON
>   	select ARCH_WANT_COMPAT_IPC_PARSE_VERSION if COMPAT
>   	select ARCH_WANT_DEFAULT_BPF_JIT
>   	select ARCH_WANT_DEFAULT_TOPDOWN_MMAP_LAYOUT
> @@@ -206,6 -205,7 +206,6 @@@
>   		if DYNAMIC_FTRACE_WITH_ARGS
>   	select HAVE_SAMPLE_FTRACE_DIRECT
>   	select HAVE_SAMPLE_FTRACE_DIRECT_MULTI
>  -	select HAVE_SHARED_GPIOS
>   	select HAVE_BUILDTIME_MCOUNT_SORT
>   	select HAVE_EFFICIENT_UNALIGNED_ACCESS
>   	select HAVE_EXIT_THREAD
> @@@ -305,11 -305,11 +305,11 @@@ config ARCH_MMAP_RND_BITS_MI
>   	default 18
>   
>   # max bits determined by the following formula:
>  -#  VA_BITS - PTDESC_TABLE_SHIFT
>  +#  VA_BITS - PAGE_SHIFT - PTDESC_ORDER
>   config ARCH_MMAP_RND_BITS_MAX
>   	default 19 if ARM64_VA_BITS=36
>   	default 24 if ARM64_VA_BITS=39
>  -	default 27 if ARM64_VA_BITS=42
>  +	default 23 if ARM64_VA_BITS=42
>   	default 30 if ARM64_VA_BITS=47
>   	default 29 if (ARM64_VA_BITS=48 || ARM64_VA_BITS=52) && ARM64_64K_PAGES
>   	default 31 if (ARM64_VA_BITS=48 || ARM64_VA_BITS=52) && ARM64_16K_PAGES
> @@@ -1781,7 -1781,7 +1781,7 @@@ config PARAVIRT_TIME_ACCOUNTIN
>   config ARCH_SELECTS_KEXEC_FILE
>   	def_bool y
>   	depends on KEXEC_FILE
>  -	select HAVE_IMA_KEXEC if IMA
>  +	select HAVE_IMA_KEXEC_OF if IMA
>   
>   config TRANS_TABLE
>   	def_bool y
> @@@ -2222,23 -2222,18 +2222,23 @@@ config ARM64_BT
>   	  BTI, such binaries can still run, but you get no additional
>   	  enforcement of branch destinations.
>   
>  +config LD_HAS_BTI_STUBS
>  +	# A linker may need to insert a veneer when a call to a function with
>  +	# static linkage in the same compilation unit but in a different
>  +	# section is out of range for a direct branch instruction. Such a
>  +	# veneer performs an indirect call, and thus requires a landing pad
>  +	# under BTI, which the static function may lack. Only recent linkers
>  +	# are guaranteed to emit those landing pads correctly in all cases.
>  +	def_bool (LD_IS_BFD && LD_VERSION >= 24200) || \
>  +		 (LD_IS_LLD && LLD_VERSION >= 200000)
>  +
>   config ARM64_BTI_KERNEL
>   	bool "Use Branch Target Identification for kernel"
>   	default y
>   	depends on ARM64_BTI
>   	depends on ARM64_PTR_AUTH_KERNEL
>   	depends on CC_HAS_BRANCH_PROT_PAC_RET_BTI
>  -	# https://gcc.gnu.org/bugzilla/show_bug.cgi?id=94697
>  -	depends on !CC_IS_GCC || GCC_VERSION >= 100100
>  -	# https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106671
>  -	depends on !CC_IS_GCC
>  -	# https://github.com/llvm/llvm-project/issues/215547
>  -	depends on !CC_IS_CLANG || CLANG_VERSION < 210000
>  +	depends on !LIVEPATCH && LD_HAS_BTI_STUBS
>   	depends on (!FUNCTION_GRAPH_TRACER || DYNAMIC_FTRACE_WITH_ARGS)
>   	help
>   	  Build the kernel with Branch Target Identification annotations
> diff --combined arch/loongarch/Kconfig
> index 2331ecab5f401,f7738e7b829de..0000000000000
> --- a/arch/loongarch/Kconfig
> +++ b/arch/loongarch/Kconfig
> @@@ -124,7 -124,6 +124,7 @@@ config LOONGARC
>   	select HAVE_ARCH_JUMP_LABEL
>   	select HAVE_ARCH_JUMP_LABEL_RELATIVE
>   	select HAVE_ARCH_KASAN if 64BIT
>  +	select HAVE_ARCH_KASAN_VMALLOC if 64BIT
>   	select HAVE_ARCH_KFENCE if 64BIT
>   	select HAVE_ARCH_KGDB if PERF_EVENTS
>   	select HAVE_ARCH_KSTACK_ERASE
> @@@ -192,7 -191,6 +192,7 @@@
>   	select HOTPLUG_SMT if HOTPLUG_CPU
>   	select IRQ_FORCED_THREADING
>   	select IRQ_LOONGARCH_CPU
>  +	select KASAN_VMALLOC if KASAN
>   	select LOCK_MM_AND_FIND_VMA
>   	select MMU_GATHER_MERGE_VMAS if MMU
>   	select MODULES_USE_ELF_RELA if MODULES
> @@@ -593,6 -591,22 +593,6 @@@ config ARCH_IOREMA
>   	  protection support. However, you can enable LoongArch DMW-based
>   	  ioremap() for better performance.
>   
>  -config ARCH_WRITECOMBINE
>  -	bool "Enable WriteCombine (WUC) for ioremap()"
>  -	help
>  -	  LoongArch maintains cache coherency in hardware, but when paired
>  -	  with LS7A chipsets the WUC attribute (Weak-ordered UnCached, which
>  -	  is similar to WriteCombine) is out of the scope of cache coherency
>  -	  machanism for PCIe devices (this is a PCIe protocol violation, which
>  -	  may be fixed in newer chipsets).
>  -
>  -	  This means WUC can only used for write-only memory regions now, so
>  -	  this option is disabled by default, making WUC silently fallback to
>  -	  SUC for ioremap(). You can enable this option if the kernel is ensured
>  -	  to run on hardware without this bug.
>  -
>  -	  You can override this setting via writecombine=on/off boot parameter.
>  -
>   config ARCH_STRICT_ALIGN
>   	bool "Enable -mstrict-align to prevent unaligned accesses" if EXPERT
>   	default y
> @@@ -673,7 -687,7 +673,7 @@@ config ARCH_SELECTS_KEXEC_FIL
>   	depends on KEXEC_FILE
>   	select KEXEC_ELF
>   	select RELOCATABLE
>  -	select HAVE_IMA_KEXEC if IMA
>  +	select HAVE_IMA_KEXEC_OF if IMA
>   
>   config ARCH_SELECTS_CRASH_DUMP
>   	def_bool 64BIT
> diff --combined arch/riscv/Kconfig
> index 9f7bcfbb929fd,acb67a073829d..0000000000000
> --- a/arch/riscv/Kconfig
> +++ b/arch/riscv/Kconfig
> @@@ -74,6 -74,7 +74,7 @@@ config RISC
>   	select ARCH_SUPPORTS_HUGETLBFS if MMU
>   	select ARCH_SUPPORTS_KEXEC
>   	select ARCH_SUPPORTS_KEXEC_FILE		if 64BIT
> + 	select ARCH_SUPPORTS_KEXEC_HANDOVER	if 64BIT && MMU
>   	select ARCH_SUPPORTS_KEXEC_PURGATORY	if 64BIT
>   	select ARCH_SUPPORTS_LTO_CLANG if CMODEL_MEDANY
>   	select ARCH_SUPPORTS_LTO_CLANG_THIN
> @@@ -668,6 -669,17 +669,6 @@@ config RISCV_ISA_
>   
>   	  If you don't know what to do here, say Y.
>   
>  -config RISCV_ISA_V_DEFAULT_ENABLE
>  -	bool "Enable userspace Vector by default"
>  -	depends on RISCV_ISA_V
>  -	default y
>  -	help
>  -	  Say Y here if you want to enable Vector in userspace by default.
>  -	  Otherwise, userspace has to make explicit prctl() call to enable
>  -	  Vector, or enable it via the sysctl interface.
>  -
>  -	  If you don't know what to do here, say Y.
>  -
>   config RISCV_ISA_V_UCOPY_THRESHOLD
>   	int "Threshold size for vectorized user copies"
>   	depends on RISCV_ISA_V
> @@@ -1109,7 -1121,7 +1110,7 @@@ config ARCH_SELECTS_KEXE
>   config ARCH_SELECTS_KEXEC_FILE
>   	def_bool y
>   	depends on KEXEC_FILE
>  -	select HAVE_IMA_KEXEC if IMA
>  +	select HAVE_IMA_KEXEC_OF if IMA
>   	select KEXEC_ELF
>   
>   config COMPAT
> diff --combined kernel/Kconfig.kexec
> index b7e29e4d4ad07,af03cc773145b..0000000000000
> --- a/kernel/Kconfig.kexec
> +++ b/kernel/Kconfig.kexec
> @@@ -20,10 -20,6 +20,10 @@@ config KEXEC_EL
>   config HAVE_IMA_KEXEC
>   	bool
>   
>  +config HAVE_IMA_KEXEC_OF
>  +	bool
>  +	select HAVE_IMA_KEXEC
>  +
>   config ARCH_SUPPORTS_KEXEC
>   	bool
>   



-- 
Sincerely yours,
Mike.
