Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918763;
	b=gnCJfYpLEbr18T29zDY01A4FLdX4APy998ggKzz2Iamv4WFagY5zYqAGYjmeOR3pxfnM
	 C2Qvd9R3fmAeDCICWM/RLLcAjSmCZzX97k5qO7sLKtzMzJQBBvYQGd3EmkPCni5BpPNgb
	 LeBB6MxIrF3vo9rn3UAwxZVWtC0jaN7QaaZuu8qwQ7paPrpN7HGN8xEJkjhwiqx/gAQN1
	 hm/geGhIAulnG1vrY2x4IjqGz1IuNLTpRKsedH2BqjiV9FUiR5xRns5SQLCDgO4Wyo5zH
	 7HKi6wI6NEkUAswTEUqbMgE8dWbf+5YhCd6BTLAzQK9biHvtWlfsYkvyGAHbixv2pVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=axjljXwaNCWSkAgY8QPmROjzxdMbAdSlG7KydbJiBig=;
	b=A8m7cCCB2kMYGZ1RPEOOisdN4eT0jiY+7Q9ocqeVKcmv5FGGuO5UqMVWp3Wx28Dx8SQy
	 a8YRma/R9wRp3WN40wrjc8kdLQACITOnR/Ahpg26JGCWc3aPUE05MX96d9YsjsacQyuud
	 poEx3rhMImKQclN2YxMAiRIx1mTef2hIm12DXKloFz7a8U6sl62yzNqhQ2MsyWa87U+zo
	 8mOSrM6/hM6LcM/4/24gX6NYRsRqOq65RCocEApobyyxsDmt2GAITSTkvBUIsCSONmXu4
	 QHCg+GFnUyLPjsRFBWaP4UY1wWPENRD49MBGejdJ0znlctMBzRnDTcLjq+hmPc9nl1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qJUv/VO0";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBD0606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBD0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJUv/VO0
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491971ac844so583548f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918760; x=1797523560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=axjljXwaNCWSkAgY8QPmROjzxdMbAdSlG7KydbJiBig=;
        b=qJUv/VO0KBZqxWHJlr3Ig4NdJgDrI/JZaDkhmb9hldFDP696Y2RzlBQKXOw1iSqAIM
         XvDQB7fY90oIGJIFtG7LD8wFKjCsR2Vv+XNC0+Atsp1dcwAomsWqQFMle9yRsXMyWpT5
         9iTXYoYHoMhID3HRqpd3lKkIL9vrxd00rmm825HSubmWIBK999YSgdHtojg5EpaLSMwk
         l79T44w6jObl7Di86FlmOnRoSMK3+GCCPNwwmXX6VM2ZnhivJSKeHpmVqa8/F+ou83/5
         iBHdkCu7sL7BxJ+A1v+ysBtjyUJj7A93t9SW16Q3ofih7xA8YB+gLSyf2HeLWFNkxUOb
         Pb1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918760; x=1797523560;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=axjljXwaNCWSkAgY8QPmROjzxdMbAdSlG7KydbJiBig=;
        b=eOeGkAASrHu797nE//WoVMNCIT1BNF27M8QvtUampIu06fy43dZJVn0vBb1/YCTsxE
         De8cODyhxlt5of/CW+Nt2TyyCaImT2uovaobfYH5Rp4NS8AJE2BWuDg3fb6rXDTE8UYr
         36ywSmpCrR7AyOMAVKqbQyu8gjrzQFxMAQ9rJ9jZ9oodwmAp53WFO1LGjW0V42kNb78D
         lzP/ZEk68liuGOmr/IzkzScQofLzI9xZIgKXw6WpqUUabUG+R9ESWLIkAcD2ZsoYEdqu
         YYSPYHdQCAAwUIZwOWrC+UPeYLY7LFYCVcWXoGFL32tFQlXQ653aB1oqfF8xPrhmZudz
         RzbQ==
X-Forwarded-Encrypted: i=1; AL+hErEy2iLQjBvRwVKkTDARiOi7nDBSqNJCgDhbLJKzGoYksw7bxMkOZOi/rRMYA55LJBqTNiSIr1VBnktHUiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV49khl47W2MvLi7S7RNHMcairzZWAw/UjymTMhBLLbUvMRCA/
	03WuCFVYGfY7hNjipcqQu4sKcvw+vrC3RJpvoR1zhwZlLIlI2Dzpnmgj
X-Gm-Gg: AZFdTZeQw5mtk47aBn50XDaeKWSw0dQ7lfJ9UmC/xROqcX7AGsZ9VCIIxXM0gmCzA7b
	I/UoBomcVO1xHWWoeWTvI3liAgpJlEy/XWqqNjWR0G/vSJQQP6qLRQ/JGjtBSc3LyQVzFpE/S+z
	PvHBJO9pYezAicxXsX4AfMqVNVubPRQzT5n7z6vydiK29xpEygj5sDCCHdRPjDif9q1/7qwBdJF
	67Bam0u5j8HAB/3zQnjQAtMwUHds3QvGZIYB666sdus23Dpg9JST342UWnluuntVneS5nY0LBH8
	sdK9uHDhlhckkWjJz43lM32A6AFDqQEHS5OVGYYrTW9PyUteSViQg6nNsPNAwvu0AzYKpazTuxO
	r3Jos2ywkVb64FHDIdG9cS2fmoJt9DKX9NPRhfjhFh7Vgk8EsMsEqPnCwseU8H7/EMi4wIFViN6
	TBObqyZCre1Bd4+k30E4ExVKosoKHZEunVAgGsYdUgS8ck5jhCnB2JodYQuqY0vaIUwm/m4vN8i
	Gmu9S9QSDSJzCrrGijcA5w0IJMQC3QfXkSciN2/7h8HT9/YnZyQfWHWFPvSqqsquSQSDlce/oVv
	jTuKXu0EVSd++XIUFUMcmplfrTN6lZSIVzBLZWsKEyKwBrZMsu5O3CehR2o7p9ou6w==
X-Received: by 2002:a05:6000:2906:b0:49d:7e8c:e8a2 with SMTP id ffacd0b85a97d-4e048983f12mr10518623f8f.33.1796918760312;
        Thu, 10 Dec 2026 08:06:00 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1608sm14257149f8f.40.2026.12.10.08.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:05:59 -0800 (PST)
Date: Thu, 10 Dec 2026 16:05:57 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, Jeevitha Palanisamy
 <jeevitha@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>,
 linux-mm@kvack.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael
 Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)"
 <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan
 Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Zi Yan <ziy@nvidia.com>, "Kiryl Shutsemau (Meta)"
 <kas@kernel.org>, Kevin Brodsky <kevin.brodsky@arm.com>, Usama Arif
 <usama.arif@linux.dev>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH v2 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261210160557.3ffb5001@pumpkin>
In-Reply-To: <20261210134202.1595683-2-nysal@linux.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
	<20261210134202.1595683-2-nysal@linux.ibm.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 19:11:47 +0530
"Nysal Jan K.A." <nysal@linux.ibm.com> wrote:

> Implement arch_cmpxchg128() and arch_cmpxchg128_local() for 64-bit
> little-endian PowerPC (POWER8 and later) using the lqarx and stqcx.
> instructions.
> 
> This enables HAVE_CMPXCHG_DOUBLE, which allows SLUB to use the lockless
> __update_freelist_fast() path and provides kmalloc_nolock() required by
> BPF task-local storage and arena allocations.
> 
> Select HAVE_ALIGNED_STRUCT_PAGE to ensure 16-byte alignment for struct
> page as required by quadword load/store instructions.
> 
> The lqarx and stqcx. instructions require a consecutive even/odd
> register pair, with the most significant 64 bits in the even register
> and the least significant 64 bits in the odd register. Leverage GCC's
> PTI mode variable attribute to allow the compiler to allocate suitable
> register pairs. On little-endian, the halves are swapped to match the
> memory layout.
> 
> Link: https://github.com/linuxppc/issues/issues/463
> Link: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106895
> Link: https://github.com/llvm/llvm-project/issues/246292
> Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
> ---
>  arch/powerpc/Kconfig                   | 11 ++++
>  arch/powerpc/include/asm/cmpxchg.h     | 78 ++++++++++++++++++++++++++
>  arch/powerpc/platforms/Kconfig.cputype |  4 ++
>  3 files changed, 93 insertions(+)
> 
> diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> index c3b6cd655606..fc6350c733d2 100644
> --- a/arch/powerpc/Kconfig
> +++ b/arch/powerpc/Kconfig
> @@ -15,6 +15,12 @@ config CC_HAS_PCREL
>  	# do pcrel yet.
>  	def_bool PPC64 && CC_IS_GCC && $(cc-option, -mcpu=power10 -mpcrel)
>  
> +config CC_HAS_PTI_MODE_VAR_ATTR
> +	def_bool $(success,echo 'void foo(void) { unsigned __int128 u128 __attribute__((__mode__(PTI))); }' | $(CC) $(CLANG_FLAGS) -x c - -c -o /dev/null)
> +	# gcc: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106895 - first fixed in
> +	# 17.0.0, backported in 16.2.0, 15.4.0, and 14.5.0
> +	# clang: not supported - https://github.com/llvm/llvm-project/issues/246292
> +
>  config 32BIT
>  	bool
>  	default y if PPC32
> @@ -214,6 +220,7 @@ config PPC
>  	select GENERIC_PCI_IOMAP		if PCI
>  	select GENERIC_SMP_IDLE_THREAD
>  	select HAS_IOPORT			if PCI
> +	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
>  	select HAVE_ARCH_AUDITSYSCALL
>  	select HAVE_ARCH_HUGE_VMALLOC		if HAVE_ARCH_HUGE_VMAP
>  	select HAVE_ARCH_HUGE_VMAP		if PPC_RADIX_MMU || PPC_8xx
> @@ -234,6 +241,7 @@ config PPC
>  	select HAVE_ARCH_SECCOMP_FILTER
>  	select HAVE_ARCH_TRACEHOOK
>  	select HAVE_ASM_MODVERSIONS
> +	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
>  	select HAVE_CONTEXT_TRACKING_USER
>  	select HAVE_C_RECORDMCOUNT
>  	select HAVE_DEBUG_KMEMLEAK
> @@ -341,6 +349,9 @@ config PPC_BARRIER_NOSPEC
>  config PPC_HAS_LBARX_LHARX
>  	bool
>  
> +config PPC_HAS_LQARX
> +	bool
> +
>  config EARLY_PRINTK
>  	bool
>  	default y
> diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/asm/cmpxchg.h
> index dbb50c06f0bf..f57478ccdfff 100644
> --- a/arch/powerpc/include/asm/cmpxchg.h
> +++ b/arch/powerpc/include/asm/cmpxchg.h
> @@ -6,6 +6,7 @@
>  #include <linux/compiler.h>
>  #include <asm/synch.h>
>  #include <linux/bug.h>
> +#include <linux/types.h>
>  
>  #ifdef __BIG_ENDIAN
>  #define BITOFF_CAL(size, off)	((sizeof(u32) - size - off) * BITS_PER_BYTE)
> @@ -617,6 +618,83 @@ __cmpxchg_u64_acquire(u64 *p, unsigned long old, unsigned long new)
>  }
>  #endif
>  
> +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> +
> +union __u128_halves {
> +	u128 full;
> +	struct {
> +		u64 low, high;
> +	};
> +};
> +
> +#define __CMPXCHG128(name, entry_mb, exit_mb)			\
> +static __always_inline u128					\
> +__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> +{								\
> +	/*							\
> +	 * lqarx/stqcx. require a consecutive even/odd register \
> +	 * pair for the operand, where the most and least	\
> +	 * significant 64-bits are in the even and odd		\
> +	 * registers respectively (Big-endian register layout). \
> +	 * PTI mode attribute gets us a register pair that	\
> +	 * meets these conditions.

That isn't really right. Maybe:
	 * lqarx/stqcx require an even/odd register pair with
	 * the least significant 64 bits in the odd register
	 * (on both BE and LE).
	 * So the hardware does the swap for you.
	 * Gcc's PTI mode allocates an even/odd pair but, on LE,
	 * with the low 64bits in the odd register.
	 * This is backwards (from the hardware point of view).
	 * Resolve by defining a union (that only ever exists
	 * as a pair of registers) that has the u64 fields swapped.

>    The field names in the below	\
> +	 * union refer to the register pair view, not memory	\
> +	 * order.						\
> +	 */							\
> +	union {							\
> +		u128 full __mode(PTI);				\
> +		struct {					\
> +			u64 high, low;				\
> +		};						\
> +	} tmp, ret;						\
> +								\
> +	__asm__ __volatile__ (					\
> +	entry_mb						\
> +"1:     lqarx   %[ret],0,%[ptr]\n"				\
> +"       xor     %L[tmp],%L[ret],%[old]\n"			\
> +"       xor     %[tmp],%[ret],%L[old]\n"			\
> +"       or.     %[tmp],%[tmp],%L[tmp]\n"			\
> +"       bne-    2f\n"						\
> +"       mr      %L[tmp],%[new]\n"				\
> +"       mr      %[tmp],%L[new]\n"				\

I think you'll get better code if the above are done in C.
(The compiler should be able to pick the correct registers earlier.)
So in the 'PTI' union definition add (say):
	new_pti = {.high = new >> 64, .low = new }

Then 'tmp' doesn't need to be 'pti', not even adjacent registers.
Indeed reducing register pressure by using two cmp and two bne
instead of tmp may be overall faster.
I'm pretty sure you want the bne to be predicted not-taken.

> +"       stqcx.  %[tmp],0,%[ptr]\n"				\
> +"       bne-    1b\n"						\
> +	exit_mb							\
> +"2:\n"								\
> +	: [ret] "=&r" (ret.full),                               \
> +	  [tmp] "=&r" (tmp.full), "+m" (*p)                     \
> +	: [ptr] "r" (p),					\
> +	  [old] "r" (old),					\
> +	  [new] "r" (new)					\
> +	: "cc", "memory");					\
> +								\
> +	union __u128_halves retval = {				\
> +		.low  = ret.low,				\
> +		.high = ret.high				\
> +	};							\
> +	return retval.full;					\

Just:
	return (u128)ret.high << 64 | ret.low;
should work and may well generate better code.
(It is certainly smaller in the source file.)
I've had a feeling that 'hi << 64 | lo' can stay as two registers
rather than being converted to a 'register pair'.
In this case that might completely remove the register swap.

David

> +}
> +
> +__CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
> +__CMPXCHG128(_local, ,)
> +
> +#undef __CMPXCHG128
> +
> +#define system_has_cmpxchg128() 1
> +
> +#define arch_cmpxchg128(ptr, o, n)				\
> +({								\
> +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> +	__cmpxchg_u128((ptr), (o), (n));			\
> +})
> +
> +#define arch_cmpxchg128_local(ptr, o, n)			\
> +({								\
> +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> +	__cmpxchg_u128_local((ptr), (o), (n));			\
> +})
> +#endif
> +
>  static __always_inline unsigned long
>  __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new,
>  	  unsigned int size)
> diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
> index f0adbf7ecb7f..f9b5e22dba36 100644
> --- a/arch/powerpc/platforms/Kconfig.cputype
> +++ b/arch/powerpc/platforms/Kconfig.cputype
> @@ -129,6 +129,7 @@ config POWERPC64_CPU
>  	select ARCH_HAS_FAST_MULTIPLIER if CPU_LITTLE_ENDIAN
>  	select PPC_64S_HASH_MMU
>  	select PPC_HAS_LBARX_LHARX if CPU_LITTLE_ENDIAN
> +	select PPC_HAS_LQARX if CPU_LITTLE_ENDIAN
>  
>  config POWERPC_CPU
>  	bool "Generic 32 bits powerpc"
> @@ -163,12 +164,14 @@ config POWER8_CPU
>  	select ARCH_HAS_FAST_MULTIPLIER
>  	select PPC_64S_HASH_MMU
>  	select PPC_HAS_LBARX_LHARX
> +	select PPC_HAS_LQARX
>  
>  config POWER9_CPU
>  	bool "POWER9"
>  	depends on PPC_BOOK3S_64
>  	select ARCH_HAS_FAST_MULTIPLIER
>  	select PPC_HAS_LBARX_LHARX
> +	select PPC_HAS_LQARX
>  
>  config POWER10_CPU
>  	bool "POWER10"
> @@ -176,6 +179,7 @@ config POWER10_CPU
>  	select ARCH_HAS_FAST_MULTIPLIER
>  	select PPC_HAVE_PREFIXED_SUPPORT
>  	select PPC_HAVE_PCREL_SUPPORT
> +	select PPC_HAS_LQARX
>  
>  config E5500_CPU
>  	bool "Freescale e5500"

