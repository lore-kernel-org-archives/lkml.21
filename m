Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267689;
	b=jQPIzyyWNXU0ANkFva20ZTHyFEnoOViZUGcymkK9dAw1ie6lIGLn3ukRThrALbSRFHbq
	 61YVTSm71zxrgrmveIpttqSwzURT6P+wShmHdyanaqadEpWhxxwd/rT5MYwDPSaUwqrRb
	 9iz8JwSMQnE0eJ62SlDh9AytXAgZkDewX1rkecxTNckXVzv0JkoicSu0vCUSUZfJn/MXH
	 JzAKYUAvYB06IDZmgW849kBTKQvUFaI1Mg81YZzGDHW4jMH6oMCmSJEF9+Xlb0UbcAN/3
	 67+c90UIxou632ke1mm511NnOyn0ur7qdC3bB4PVW02PShGHVAHMjaPDNW32AjCuscA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267689;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=x+lnWenNy856LXqy2PCj7JqlmPYhQaS+1muNDhx0V7c=;
	b=QDPUB7QrEjq4xJ6mMWGEUYk0MkdcQbF2zX7/e+00hO/6SzTygKWLMIkGUJjAOpzc8EBY
	 Z+1pEvnPzFy/3b1wOSKV+7XSKSkwHL1TppuTKBmAzR5LfXarKt1xLmfUEAQciB1sW5i/C
	 j/v8vtcQeUa6zvU/uY+xJt4PwuM79vS1lqEc1dZQhgRiQoHeVS/TH3ucO7idVUGELK9WF
	 UMgZkhRxHlJ4gqraGRrEK3xOUAYMnMzcGtDgahNiTE3P7I4dsnAJTlHQ2VtOvYkHoEoiT
	 zL0QEj1zJ3yOdpOk9Aj5hLmqndKCoHPf4BGTjDsWvFD+UZnFDL7XICWUTIdXCWFxgUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnNnXXEf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A73606A31D;
	Mon, 14 Dec 2026 17:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnNnXXEf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF81E1F01564;
	Mon, 14 Dec 2026 17:01:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267689;
	bh=x+lnWenNy856LXqy2PCj7JqlmPYhQaS+1muNDhx0V7c=;
	h=Date:From:To:Cc:Subject;
	b=lnNnXXEfi7wJEbvParY6D4u1m+Exp11WyT/ITS/EqAlp5MDeLid0Jv/U+1DFowru7
	 wpvTK7EFpoK1tLbg2/sUfBotmTz8SLZ27+RGyPmPTg3/jk9VGF3dde4LpMIlOELnjP
	 tlvRxhMkpAQ+ZAqeWsA31TUNkekVjllhog6bAg5WcdV7pzViREA10ldvP1z/CB5Jhl
	 uswelcNsN+NYjHiyd74iqfIN1ZjIYgsrtJfnUW/ONe+DX1OimeSaiOhWGEZ2Z0oQ/n
	 +N14hojoUQrAfFvypfhbP1/idc3KvPuRpALCXQP46W27Vn6WvCq4/P07IEnVF2ns9K
	 /9WZNX3TNXA9w==
Date: Mon, 14 Dec 2026 17:01:24 +0000
From: Mark Brown <broonie@kernel.org>
To: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Chen Pei <cp0613@linux.alibaba.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Mimi Zohar <zohar@linux.vnet.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>
Subject: linux-next: manual merge of the liveupdate tree with the integrity
 tree
Message-ID: <ayAg5CjfVGTRC7lg@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="t1lL+K+uDu9uCJ7a"
Content-Disposition: inline


--t1lL+K+uDu9uCJ7a
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the liveupdate tree got conflicts in:

  arch/arm64/Kconfig
  arch/loongarch/Kconfig
  arch/riscv/Kconfig
  kernel/Kconfig.kexec

between commit:

  4e15e8ed59e07 ("kexec: Select ima_get/free_kexec_buffer() with CONFIG_HAV=
E_IMA_KEXEC(_OF)")

=66rom the integrity tree and commits:

  3ee61b107303f ("riscv: Add support for KHO")
  458b1223ebda8 ("arch, kexec: declare kexec and crash capabilities in Kcon=
fig.kexec")

=66rom the liveupdate tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined arch/arm64/Kconfig
index 03a027f7642ec,c47a2e8d781b3..0000000000000
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@@ -97,7 -97,6 +97,7 @@@ config ARM6
  	select ARCH_SUPPORTS_SCHED_CLUSTER
  	select ARCH_SUPPORTS_SCHED_MC
  	select ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH
 +	select ARCH_WANT_BPF_JIT_ALWAYS_ON
  	select ARCH_WANT_COMPAT_IPC_PARSE_VERSION if COMPAT
  	select ARCH_WANT_DEFAULT_BPF_JIT
  	select ARCH_WANT_DEFAULT_TOPDOWN_MMAP_LAYOUT
@@@ -206,6 -205,7 +206,6 @@@
  		if DYNAMIC_FTRACE_WITH_ARGS
  	select HAVE_SAMPLE_FTRACE_DIRECT
  	select HAVE_SAMPLE_FTRACE_DIRECT_MULTI
 -	select HAVE_SHARED_GPIOS
  	select HAVE_BUILDTIME_MCOUNT_SORT
  	select HAVE_EFFICIENT_UNALIGNED_ACCESS
  	select HAVE_EXIT_THREAD
@@@ -305,11 -305,11 +305,11 @@@ config ARCH_MMAP_RND_BITS_MI
  	default 18
 =20
  # max bits determined by the following formula:
 -#  VA_BITS - PTDESC_TABLE_SHIFT
 +#  VA_BITS - PAGE_SHIFT - PTDESC_ORDER
  config ARCH_MMAP_RND_BITS_MAX
  	default 19 if ARM64_VA_BITS=3D36
  	default 24 if ARM64_VA_BITS=3D39
 -	default 27 if ARM64_VA_BITS=3D42
 +	default 23 if ARM64_VA_BITS=3D42
  	default 30 if ARM64_VA_BITS=3D47
  	default 29 if (ARM64_VA_BITS=3D48 || ARM64_VA_BITS=3D52) && ARM64_64K_PA=
GES
  	default 31 if (ARM64_VA_BITS=3D48 || ARM64_VA_BITS=3D52) && ARM64_16K_PA=
GES
@@@ -1781,7 -1781,7 +1781,7 @@@ config PARAVIRT_TIME_ACCOUNTIN
  config ARCH_SELECTS_KEXEC_FILE
  	def_bool y
  	depends on KEXEC_FILE
 -	select HAVE_IMA_KEXEC if IMA
 +	select HAVE_IMA_KEXEC_OF if IMA
 =20
  config TRANS_TABLE
  	def_bool y
@@@ -2222,23 -2222,18 +2222,23 @@@ config ARM64_BT
  	  BTI, such binaries can still run, but you get no additional
  	  enforcement of branch destinations.
 =20
 +config LD_HAS_BTI_STUBS
 +	# A linker may need to insert a veneer when a call to a function with
 +	# static linkage in the same compilation unit but in a different
 +	# section is out of range for a direct branch instruction. Such a
 +	# veneer performs an indirect call, and thus requires a landing pad
 +	# under BTI, which the static function may lack. Only recent linkers
 +	# are guaranteed to emit those landing pads correctly in all cases.
 +	def_bool (LD_IS_BFD && LD_VERSION >=3D 24200) || \
 +		 (LD_IS_LLD && LLD_VERSION >=3D 200000)
 +
  config ARM64_BTI_KERNEL
  	bool "Use Branch Target Identification for kernel"
  	default y
  	depends on ARM64_BTI
  	depends on ARM64_PTR_AUTH_KERNEL
  	depends on CC_HAS_BRANCH_PROT_PAC_RET_BTI
 -	# https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D94697
 -	depends on !CC_IS_GCC || GCC_VERSION >=3D 100100
 -	# https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D106671
 -	depends on !CC_IS_GCC
 -	# https://github.com/llvm/llvm-project/issues/215547
 -	depends on !CC_IS_CLANG || CLANG_VERSION < 210000
 +	depends on !LIVEPATCH && LD_HAS_BTI_STUBS
  	depends on (!FUNCTION_GRAPH_TRACER || DYNAMIC_FTRACE_WITH_ARGS)
  	help
  	  Build the kernel with Branch Target Identification annotations
diff --combined arch/loongarch/Kconfig
index 2331ecab5f401,f7738e7b829de..0000000000000
--- a/arch/loongarch/Kconfig
+++ b/arch/loongarch/Kconfig
@@@ -124,7 -124,6 +124,7 @@@ config LOONGARC
  	select HAVE_ARCH_JUMP_LABEL
  	select HAVE_ARCH_JUMP_LABEL_RELATIVE
  	select HAVE_ARCH_KASAN if 64BIT
 +	select HAVE_ARCH_KASAN_VMALLOC if 64BIT
  	select HAVE_ARCH_KFENCE if 64BIT
  	select HAVE_ARCH_KGDB if PERF_EVENTS
  	select HAVE_ARCH_KSTACK_ERASE
@@@ -192,7 -191,6 +192,7 @@@
  	select HOTPLUG_SMT if HOTPLUG_CPU
  	select IRQ_FORCED_THREADING
  	select IRQ_LOONGARCH_CPU
 +	select KASAN_VMALLOC if KASAN
  	select LOCK_MM_AND_FIND_VMA
  	select MMU_GATHER_MERGE_VMAS if MMU
  	select MODULES_USE_ELF_RELA if MODULES
@@@ -593,6 -591,22 +593,6 @@@ config ARCH_IOREMA
  	  protection support. However, you can enable LoongArch DMW-based
  	  ioremap() for better performance.
 =20
 -config ARCH_WRITECOMBINE
 -	bool "Enable WriteCombine (WUC) for ioremap()"
 -	help
 -	  LoongArch maintains cache coherency in hardware, but when paired
 -	  with LS7A chipsets the WUC attribute (Weak-ordered UnCached, which
 -	  is similar to WriteCombine) is out of the scope of cache coherency
 -	  machanism for PCIe devices (this is a PCIe protocol violation, which
 -	  may be fixed in newer chipsets).
 -
 -	  This means WUC can only used for write-only memory regions now, so
 -	  this option is disabled by default, making WUC silently fallback to
 -	  SUC for ioremap(). You can enable this option if the kernel is ensured
 -	  to run on hardware without this bug.
 -
 -	  You can override this setting via writecombine=3Don/off boot parameter.
 -
  config ARCH_STRICT_ALIGN
  	bool "Enable -mstrict-align to prevent unaligned accesses" if EXPERT
  	default y
@@@ -673,7 -687,7 +673,7 @@@ config ARCH_SELECTS_KEXEC_FIL
  	depends on KEXEC_FILE
  	select KEXEC_ELF
  	select RELOCATABLE
 -	select HAVE_IMA_KEXEC if IMA
 +	select HAVE_IMA_KEXEC_OF if IMA
 =20
  config ARCH_SELECTS_CRASH_DUMP
  	def_bool 64BIT
diff --combined arch/riscv/Kconfig
index 9f7bcfbb929fd,acb67a073829d..0000000000000
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@@ -74,6 -74,7 +74,7 @@@ config RISC
  	select ARCH_SUPPORTS_HUGETLBFS if MMU
  	select ARCH_SUPPORTS_KEXEC
  	select ARCH_SUPPORTS_KEXEC_FILE		if 64BIT
+ 	select ARCH_SUPPORTS_KEXEC_HANDOVER	if 64BIT && MMU
  	select ARCH_SUPPORTS_KEXEC_PURGATORY	if 64BIT
  	select ARCH_SUPPORTS_LTO_CLANG if CMODEL_MEDANY
  	select ARCH_SUPPORTS_LTO_CLANG_THIN
@@@ -668,6 -669,17 +669,6 @@@ config RISCV_ISA_
 =20
  	  If you don't know what to do here, say Y.
 =20
 -config RISCV_ISA_V_DEFAULT_ENABLE
 -	bool "Enable userspace Vector by default"
 -	depends on RISCV_ISA_V
 -	default y
 -	help
 -	  Say Y here if you want to enable Vector in userspace by default.
 -	  Otherwise, userspace has to make explicit prctl() call to enable
 -	  Vector, or enable it via the sysctl interface.
 -
 -	  If you don't know what to do here, say Y.
 -
  config RISCV_ISA_V_UCOPY_THRESHOLD
  	int "Threshold size for vectorized user copies"
  	depends on RISCV_ISA_V
@@@ -1109,7 -1121,7 +1110,7 @@@ config ARCH_SELECTS_KEXE
  config ARCH_SELECTS_KEXEC_FILE
  	def_bool y
  	depends on KEXEC_FILE
 -	select HAVE_IMA_KEXEC if IMA
 +	select HAVE_IMA_KEXEC_OF if IMA
  	select KEXEC_ELF
 =20
  config COMPAT
diff --combined kernel/Kconfig.kexec
index b7e29e4d4ad07,af03cc773145b..0000000000000
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@@ -20,10 -20,6 +20,10 @@@ config KEXEC_EL
  config HAVE_IMA_KEXEC
  	bool
 =20
 +config HAVE_IMA_KEXEC_OF
 +	bool
 +	select HAVE_IMA_KEXEC
 +
  config ARCH_SUPPORTS_KEXEC
  	bool
 =20

--t1lL+K+uDu9uCJ7a
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgIOMACgkQJNaLcl1U
h9BGzQf9FMM43RkSMhj7CWSSK3MgrQ0Jvgo/TWZGdyzXcpmK8NqtGREKd+pFxZCD
jxjyyNVsnMU2UzseVssXt/TQHhEmn2LmuRlcUFdUmqFvlmKiNO3cAt40P8F01/Na
s0v5yKVm6g/x9jpr+XiRLk8pV2GguK7MZrWz77kz3lbU5hCu+qmZ9EG1kLlB+UH+
Gv/dd/1D1Pr4P24bcyHkANaFMCfG0RR/+eGwYppWDZ8E99KhfEIs53QzEBCSkzzl
ktknWm2GMvlcdpf3zWErea4Mo5q+pYiNXaIA3IwoEFQHVI8jChmZexBq/afvKhxe
Jyrn/mjam22966c6IPwC+TJJJjWQhA==
=MO1f
-----END PGP SIGNATURE-----

--t1lL+K+uDu9uCJ7a--
