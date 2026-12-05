Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481489;
	b=DZwH6jS9GpV2eWavgf81SCFz1mK1asYs9C78miY14ysQ8GxzPJEzNLPMddm7AA+ODfq5
	 huLMTAA1I9QMkBkiI5b2i8yxzHd/5zkMVibOVlJ3D85EG4xRCPBF7yk5A8YgPzfi9RpZy
	 GrnDogkDI16njKfpPSjykUtdeyG5OnqCScHONoj+wq9PWVSNwxRMDtVrm/iCTqWeS57XY
	 uivvWuHWC4pv7hgNxKa5oHE0r/lBktd7a9aJ+qnorJ8aRcXRzEtYTtbHgCf5ad1IvqI+H
	 gIWgmhq4n9gUwokDMkezdS3vq9lnu3DklkUJe0gnEVWVXfk2CVH+eKSQ9j0+gRaB/tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481489;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=c0pWYe0/vENDTF9X583euHn2T3ryboBCoH8coHAD/gs=;
	b=dsig2htBzFfCwoVdys9TMU623Di5B5OAALTuaULOOJKoH0f5ukU/yropHu4nUf4rQYO3
	 x2qJoesg3PeWHR8uGZjGGfA8ssR8meH8UM2cLcEKKl2q7ozI8d5ZpgGE9wD7E35iq1tIt
	 F0VgkE5lHHx9213mJPI9fiZGxvj0nFXMiGR3pdSgi0S8CGRXZFvbDBM8CQVgZyRUqNC71
	 EmjHpZgJfTLyFXxi10dbjSIUuEulkjI0MC0SXvsmLTxbvUA64OjdXSNmaoUCQ8+OFJqDV
	 1J4+TLDgJCZr70pCB091q8y42jpOBigFnHWinMpOyl1jIVbH4uMuMxhOHdJFyO9rbyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b="A/OpaOlr";
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FC6606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42FC6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=A/OpaOlr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1796481486; bh=c0pWYe0/vENDTF9X583euHn2T3ryboBCoH8coHAD/gs=;
	h=From:Message-ID:From;
	b=A/OpaOlrpZPkRXWi1nQQSPr7FuFyXSlOgzahDFwvtyaFdTIockI5iw1Gn6FQR7JVW
	 TESIvLZaS36qTKi1oSjPgKsgtVGRdah/VzMam2+I6ipQ+6hgvRTn3PhK2PJKrkN+rB
	 RD9o2SySVEV3nP9kEBuNSJwjWCAea/vheS7tVnXI=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id 5221AC000B;
	Sat, 05 Dec 2026 15:38:06 +0100 (CET)
Date: Sat, 5 Dec 2026 15:38:05 +0100
From: Willy Tarreau <w@1wt.eu>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>
Cc: Michal Simek <monstr@monstr.eu>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] tools/nolibc: add support for microblaze
Message-ID: <axQhzZSXOjL7E03F@1wt.eu>
References: <20261202-nolibc-microblaze-v1-0-795490036c34@weissschuh.net>
 <20261202-nolibc-microblaze-v1-2-795490036c34@weissschuh.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202-nolibc-microblaze-v1-2-795490036c34@weissschuh.net>

Hi Thomas!

On Wed, Dec 02, 2026 at 06:20:32PM +0100, Thomas Weiﬂschuh wrote:
> Add support for microblaze to nolibc.
> 
> QEMU system tests are skipped by default, as there is no clean way to
> signal the shutdown to QEMU. CONFIG_MB_POWER_OFF_THROUGH_UNALIGNED_PC
> works but generates coredumps and ugly output.
> 
> Signed-off-by: Thomas Weiﬂschuh <linux@weissschuh.net>
> ---
>  tools/include/nolibc/Makefile                  |   1 +
>  tools/include/nolibc/arch-microblaze.h         | 156 +++++++++++++++++++++++++
>  tools/include/nolibc/arch.h                    |   2 +
>  tools/testing/selftests/nolibc/Makefile.nolibc |   7 ++
>  tools/testing/selftests/nolibc/run-tests.sh    |   3 +-
>  5 files changed, 168 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/include/nolibc/Makefile b/tools/include/nolibc/Makefile
> index 0880be0f6ef5..fe2e7f5cbae4 100644
> --- a/tools/include/nolibc/Makefile
> +++ b/tools/include/nolibc/Makefile
> @@ -24,6 +24,7 @@ architectures := \
>  		hexagon \
>  		loongarch \
>  		m68k \
> +		microblaze \
>  		mips \
>  		openrisc \
>  		parisc \
> diff --git a/tools/include/nolibc/arch-microblaze.h b/tools/include/nolibc/arch-microblaze.h
> new file mode 100644
> index 000000000000..54f96ba1b007
> --- /dev/null
> +++ b/tools/include/nolibc/arch-microblaze.h
> @@ -0,0 +1,156 @@
> +/* SPDX-License-Identifier: LGPL-2.1 OR MIT */
> +/*
> + * Microblaze specific definitions for NOLIBC
> + * Copyright (C) 2026 Thomas Weiﬂschuh <linux@weissschuh.net>
> + */
> +
> +#ifndef _NOLIBC_ARCH_MICROBLAZE_H
> +#define _NOLIBC_ARCH_MICROBLAZE_H
> +
> +#include "compiler.h"
> +#include "crt.h"
> +
> +/*
> + * Syscalls for Microblaze:
> + *   - syscall number is passed in r12
> + *   - arguments are in r5, r6, r7, r8, r9, r10
> + *   - the system call is performed by calling brki r14,8
> + *   - syscall return value is in r3
> + */
> +
> +#define __nolibc_syscall0(num)                                                \
> +({                                                                            \
> +	register long _num __asm__ ("r12") = (num);                           \
> +	register long _ret __asm__ ("r3");                                    \
> +									      \
> +	__asm__ volatile (                                                    \
> +		"brki r14,8\n"                                                \
> +		: "=r"(_ret)                                                  \
> +		: "r"(_num)                                                   \
> +		: "r4", "memory"                                              \
> +	);                                                                    \
> +	_ret;                                                                 \
> +})
> +
> +#define __nolibc_syscall1(num, arg1)                                          \
> +({                                                                            \
> +	register long _num __asm__ ("r12") = (num);                           \
> +	register long _ret __asm__ ("r3");                                    \
> +	register long _arg1 __asm__ ("r5") = (long)(arg1);                    \
> +									      \
> +	__asm__ volatile (                                                    \
> +		"brki r14,8\n"                                                \
> +		: "=r"(_ret)                                                  \
> +		: "r"(_num), "r"(_arg1)                                       \
> +		: "r4", "memory"                                              \
> +	);                                                                    \
> +	_ret;                                                                 \
> +})
> +
> +#define __nolibc_syscall2(num, arg1, arg2)                                    \
> +({                                                                            \
> +	register long _num __asm__ ("r12") = (num);                           \
> +	register long _ret __asm__ ("r3");                                    \
> +	register long _arg1 __asm__ ("r5") = (long)(arg1);                    \
> +	register long _arg2 __asm__ ("r6") = (long)(arg2);                    \
> +									      \
> +	__asm__ volatile (                                                    \
> +		"brki r14,8\n"                                                \
> +		: "=r"(_ret)                                                  \
> +		: "r"(_num), "r"(_arg1), "r"(_arg2)                           \
> +		: "r4", "memory"                                              \
> +	);                                                                    \
> +	_ret;                                                                 \
> +})
> +
> +#define __nolibc_syscall3(num, arg1, arg2, arg3)                              \
> +({                                                                            \
> +	register long _num __asm__ ("r12") = (num);                           \
> +	register long _ret __asm__ ("r3");                                    \
> +	register long _arg1 __asm__ ("r5") = (long)(arg1);                    \
> +	register long _arg2 __asm__ ("r6") = (long)(arg2);                    \
> +	register long _arg3 __asm__ ("r7") = (long)(arg3);                    \
> +									      \
> +	__asm__ volatile (                                                    \
> +		"brki r14,8\n"                                                \
> +		: "=r"(_ret)                                                  \
> +		: "r"(_num), "r"(_arg1), "r"(_arg2), "r"(_arg3)               \
> +		: "r4", "memory"                                              \
> +	);                                                                    \
> +	_ret;                                                                 \
> +})
> +
> +#define __nolibc_syscall4(num, arg1, arg2, arg3, arg4)                        \
> +({                                                                            \
> +	register long _num __asm__ ("r12") = (num);                           \
> +	register long _ret __asm__ ("r3");                                    \
> +	register long _arg1 __asm__ ("r5") = (long)(arg1);                    \
> +	register long _arg2 __asm__ ("r6") = (long)(arg2);                    \
> +	register long _arg3 __asm__ ("r7") = (long)(arg3);                    \
> +	register long _arg4 __asm__ ("r8") = (long)(arg4);                    \
> +									      \
> +	__asm__ volatile (                                                    \
> +		"brki r14,8\n"                                                \
> +		: "=r"(_ret)                                                  \
> +		: "r"(_num), "r"(_arg1), "r"(_arg2), "r"(_arg3), "r"(_arg4)   \
> +		: "r4", "memory"                                              \
> +	);                                                                    \
> +	_ret;                                                                 \
> +})
> +
> +#define __nolibc_syscall5(num, arg1, arg2, arg3, arg4, arg5)                  \
> +({                                                                            \
> +	register long _num __asm__ ("r12") = (num);                           \
> +	register long _ret __asm__ ("r3");                                    \
> +	register long _arg1 __asm__ ("r5") = (long)(arg1);                    \
> +	register long _arg2 __asm__ ("r6") = (long)(arg2);                    \
> +	register long _arg3 __asm__ ("r7") = (long)(arg3);                    \
> +	register long _arg4 __asm__ ("r8") = (long)(arg4);                    \
> +	register long _arg5 __asm__ ("r9") = (long)(arg5);                    \
> +									      \
> +	__asm__ volatile (                                                    \
> +		"brki r14,8\n"                                                \
> +		: "=r"(_ret)                                                  \
> +		: "r"(_num), "r"(_arg1), "r"(_arg2), "r"(_arg3), "r"(_arg4),  \
> +		  "r"(_arg5)                                                  \
> +		: "r4", "memory"                                              \
> +	);                                                                    \
> +	_ret;                                                                 \
> +})
> +
> +#define __nolibc_syscall6(num, arg1, arg2, arg3, arg4, arg5, arg6)            \
> +({                                                                            \
> +	register long _num __asm__ ("r12") = (num);                           \
> +	register long _ret __asm__ ("r3");                                    \
> +	register long _arg1 __asm__ ("r5") = (long)(arg1);                    \
> +	register long _arg2 __asm__ ("r6") = (long)(arg2);                    \
> +	register long _arg3 __asm__ ("r7") = (long)(arg3);                    \
> +	register long _arg4 __asm__ ("r8") = (long)(arg4);                    \
> +	register long _arg5 __asm__ ("r9") = (long)(arg5);                    \
> +	register long _arg6 __asm__ ("r10") = (long)(arg6);                   \
> +									      \
> +	__asm__ volatile (                                                    \
> +		"brki r14,8\n"                                                \
> +		: "=r"(_ret)                                                  \
> +		: "r"(_num), "r"(_arg1), "r"(_arg2), "r"(_arg3), "r"(_arg4),  \
> +		  "r"(_arg5), "r"(_arg6)                                      \
> +		: "r4", "memory"                                              \
> +	);                                                                    \
> +	_ret;                                                                 \
> +})
> +
> +#ifndef NOLIBC_NO_RUNTIME
> +/* startup code */
> +void __attribute__((weak,noreturn))
> +__nolibc_entrypoint __nolibc_no_stack_protector
> +_start(void)
> +{
> +	__asm__ volatile (
> +		"addi r5, r1, 0\n"           /* save stack pointer to r5, as arg1 of _start_c */
> +		"bri _start_c\n"             /* transfer to c runtime                         */
> +	);
> +	__nolibc_entrypoint_epilogue();
> +}
> +#endif /* NOLIBC_NO_RUNTIME */
> +
> +#endif /* _NOLIBC_ARCH_MICROBLAZE_H */
> diff --git a/tools/include/nolibc/arch.h b/tools/include/nolibc/arch.h
> index 79ed5900f2a7..de8cfac5113b 100644
> --- a/tools/include/nolibc/arch.h
> +++ b/tools/include/nolibc/arch.h
> @@ -36,6 +36,8 @@
>  #include "arch-alpha.h"
>  #elif defined(__hexagon__)
>  #include "arch-hexagon.h"
> +#elif defined(__microblaze__)
> +#include "arch-microblaze.h"
>  #else
>  #error Unsupported Architecture
>  #endif
> diff --git a/tools/testing/selftests/nolibc/Makefile.nolibc b/tools/testing/selftests/nolibc/Makefile.nolibc
> index 529244356280..1f903057444a 100644
> --- a/tools/testing/selftests/nolibc/Makefile.nolibc
> +++ b/tools/testing/selftests/nolibc/Makefile.nolibc
> @@ -84,6 +84,7 @@ IMAGE_loongarch  = arch/loongarch/boot/vmlinuz.efi
>  IMAGE_sparc32    = arch/sparc/boot/image
>  IMAGE_sparc64    = arch/sparc/boot/image
>  IMAGE_sh4        = arch/sh/boot/zImage
> +IMAGE_microblaze = arch/microblaze/boot/linux.bin
>  IMAGE            = $(objtree)/$(or $(IMAGE_$(XARCH)),vmlinux)
>  IMAGE_NAME       = $(notdir $(IMAGE))
>  
> @@ -105,6 +106,7 @@ DEFCONFIG_sparc64    = sparc64_defconfig
>  DEFCONFIG_m68k       = virt_defconfig
>  DEFCONFIG_sh4        = rts7751r2dplus_defconfig
>  DEFCONFIG_openrisc   = virt_defconfig
> +DEFCONFIG_microblaze = defconfig petalogix-ml605.config
>  DEFCONFIG            = $(or $(DEFCONFIG_$(XARCH)),defconfig)
>  
>  EXTRACONFIG_x32       = -e CONFIG_X86_X32_ABI
> @@ -115,6 +117,8 @@ EXTRACONFIG_m68k      = -e CONFIG_BLK_DEV_INITRD
>  EXTRACONFIG_sh4       = -e CONFIG_BLK_DEV_INITRD -e CONFIG_CMDLINE_FROM_BOOTLOADER
>  EXTRACONFIG_alpha     = -e CONFIG_BLK_DEV_INITRD
>  EXTRACONFIG_parisc64  = -d CONFIG_COMPAT
> +EXTRACONFIG_microblaze= -e CONFIG_BLK_DEV_INITRD -e CONFIG_NAMESPACES -d CONFIG_CMDLINE_BOOL \
> +			-e CONFIG_MB_POWER_OFF_THROUGH_UNALIGNED_PC
>  EXTRACONFIG           = $(EXTRACONFIG_$(XARCH))
>  
>  # optional tests to run (default = all)
> @@ -142,6 +146,7 @@ QEMU_ARCH            = $(or $(QEMU_ARCH_$(XARCH)),$(XARCH))
>  QEMU_ARCH_USER_ppc64le = ppc64le
>  QEMU_ARCH_USER_mipsn32le = mipsn32el
>  QEMU_ARCH_USER_mipsn32be = mipsn32
> +QEMU_ARCH_USER_microblaze = microblazeel
>  QEMU_ARCH_USER         = $(or $(QEMU_ARCH_USER_$(XARCH)),$(QEMU_ARCH))
>  
>  QEMU_BIOS_DIR = /usr/share/edk2/
> @@ -180,6 +185,7 @@ QEMU_ARGS_openrisc   = -M virt -m 512M -append "console=ttyS0 panic=-1 $(TEST:%=
>  QEMU_ARGS_parisc32   = -M B160L -append "console=ttyS0 panic=-1 $(TEST:%=NOLIBC_TEST=%)"
>  QEMU_ARGS_parisc64   = -M C3700 -append "console=ttyS0 panic=-1 $(TEST:%=NOLIBC_TEST=%)"
>  QEMU_ARGS_alpha      = -M clipper -append "console=ttyS0 panic=-1 $(TEST:%=NOLIBC_TEST=%)"
> +QEMU_ARGS_microblaze = -M petalogix-ml605 -append "console=ttyS0 panic=-1 $(TEST:%=NOLIBC_TEST=%)"
>  QEMU_ARGS            = -m 1G $(QEMU_ARGS_$(XARCH)) $(QEMU_ARGS_BIOS) $(QEMU_ARGS_EXTRA)
>  
>  # OUTPUT is only set when run from the main makefile, otherwise
> @@ -213,6 +219,7 @@ CFLAGS_sparc32 = $(call cc-option,-m32) -mcpu=v8
>  CFLAGS_sh4 = -ml -m4
>  # github.com/llvm/llvm-project/issues/216765
>  CFLAGS_hexagon = -fno-sanitize=undefined
> +CFLAGS_microblaze = -mlittle-endian -mno-xl-soft-mul -mno-xl-soft-div -mxl-multiply-high
>  ifeq ($(origin XARCH),command line)
>  CFLAGS_XARCH = $(CFLAGS_$(XARCH))
>  endif
> diff --git a/tools/testing/selftests/nolibc/run-tests.sh b/tools/testing/selftests/nolibc/run-tests.sh
> index cc91b8656b20..30dc022b20b7 100755
> --- a/tools/testing/selftests/nolibc/run-tests.sh
> +++ b/tools/testing/selftests/nolibc/run-tests.sh
> @@ -32,6 +32,7 @@ all_archs=(
>  	parisc32 parisc64
>  	alpha
>  	hexagon
> +	microblaze
>  )
>  archs="${all_archs[@]}"
>  
> @@ -221,7 +222,7 @@ test_arch() {
>  		echo "Unsupported configuration"
>  		return
>  	fi
> -	if [ -z "$llvm" -o "$test_mode" = "system" ] && [ "$arch" = "hexagon" ]; then
> +	if [ -z "$llvm" -o "$test_mode" = "system" ] && [ "$arch" = "hexagon"  -o "$arch" = "microblaze" ]; then
>  		echo "Unsupported configuration"
>  		return
>  	fi

While I don't have any opinion on the microblaze-specific details, from
a nolibc perspective, this look good!

Acked-by: Willy Tarreau <w@1wt.eu>

Thanks!
Willy
