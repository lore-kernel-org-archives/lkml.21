Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067656;
	b=f7xzMizkN17LoItz5o8N9TTA8umCWuXVDpitZDDl2gRTupDmXgF8aKoMh2HUkhuG45VY
	 scvkNlAviTZWsCMi4jU10WKKcmMWEePPwd699PH/ME6EIx00XENy7GHMnvoMoPpahtRbI
	 aSFdaGTXX+8ACVcDunCx4zJ0am5DegXp7LGeTHBOKgpK4yExqiat3Vwiuf9nJbjChS95c
	 Mh2/QDWpCSw9TWcT2hTtHYNne/yY4sRh0+DZzOK023pcz6PQPUtwRrkvuvsZLyk0pWFc/
	 bMWEhbOxG0yXFyoRI3lHPmgnbUkST1iSIRcsKIAHN6cnR/TRJAKnt7abU2tDsWbualg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067656;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:References:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OGt85dwL9UintP3stGs/ryfgt51z5n/9aOd6b4sqpvE=;
	b=eUubQgKlwhKC2ZCqUbjwtPN2CPGLCjN3lLg0baldo0zBO/zsWrcmHSsiB5uePgh2rLBq
	 rUtyjpGcLwzDfrEKcPaSLHRIig32J3paoEOcJpksM6teMv8IXLpiRJMEZ2iGLmW3dcBQL
	 LhBGpNnda4g8k+Nfud1nqRsfEdRRtrrTN7biRv8D0T2cjcqkAgNNhRmsjEq9SSVzVF8Fo
	 dopxqyaN3rZhW9RXD52gOlgCX5oXOKBD/KfDOYkzfzzGnvGTU1Up4IP3ORelII89yQoG3
	 w7kcWS9GQXOopwiDhcqDTTmhW+X9cK1/Esi/vwGjcZUbvKdiIjvYmf8IEGnP1nngyiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezUb3sSB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C266E606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezUb3sSB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75DC61F000DB;
	Wed, 23 Dec 2026 23:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067656;
	bh=OGt85dwL9UintP3stGs/ryfgt51z5n/9aOd6b4sqpvE=;
	h=Date:From:To:Cc:Subject:References;
	b=ezUb3sSBPjBMKBHyvA/JeFQ5lYkdJgUxiWBYx66tQFbXR1sbDtgNQXx5wfyt8ikIn
	 1CeG8YIApE7UQmZ2ANarhSZikhCl5EziYZZps1a8c2AZyTJ7JAMcvlSffqvjQoytQH
	 nTeop3/wYTHAwDT/+JZDjd6+Yu+p4/zZ71oVaY90NseouYJy92A9NotPmZqiDV2Dud
	 1gfTZfexkzqy139gMAxzzom5L10IO7y0bO2vFDgfvgJjJ3OQ3orIJ0S1KVi2nCUw33
	 jEGzDyfqbCgdR42n9gYjtqMGfW8qoDDzgf/C/o9NxUZu2jzA902aosyJ+m+ZMjSoMh
	 Cd/XczYO8AgoQ==
Date: Thu, 24 Dec 2026 00:14:13 +0100
From: Thomas Gleixner <tglx@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, x86@kernel.org
Subject: [GIT pull] timers/vdso for v7.5-rc1
References: <179806758089.2122741.8623621352650262847.tglx@fw13>
Message-ID: <179806759060.2122741.17162398494499302513.tglx@fw13>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Linus,

please pull the latest timers/vdso branch from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers-vdso-2026=
-12-23

up to:  1e8c597f99ee: clocksource: Drop the inclusion of asm/clocksource.h


Updates for the VDSO subsystem:

  - Complete the conversion of the architecture specific VDSO
    implementations and remove all the leftovers.

  - Support CLOCK_REALTINE/BOOTIME_ALARM in the VDSO

    There is no real reason why userspace has to enter the kernel to
    retrieve timestamps from those clocks other than the checks whether the
    clocks are supported, which is a run-time decision.

    Add the required checks into the VDSO clock handling infrastructure and
    let the alarmtimer code enable it once a suitable wakeup capable RTC is
    registered.

    The extra run-time conditional hides in the slow path of the clock ID
    evaluation and does not affect the usual hotpath (REALTIME, MONOTONIC,
    ...)

  - Various cleanups and improvements both in the runtime source and
    selftests.

Thanks,

	tglx
---

This conflicts with the timers/core pull request in the alarm timer
code. The conflict resolution is:

diff --cc kernel/time/alarmtimer.c
index 94946d4222e7,161a4b4127f8..fbfdea83927f
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@@ -95,22 -96,23 +96,23 @@@ static int alarmtimer_rtc_add_device(st
 =20
  	pdev =3D platform_device_register_data(dev, "alarmtimer",
  					     PLATFORM_DEVID_AUTO, NULL, 0);
 -	if (!IS_ERR(pdev))
 -		device_init_wakeup(&pdev->dev, true);
 -
 -	scoped_guard(spinlock_irqsave, &rtcdev_lock) {
 -		if (!IS_ERR(pdev) && !rtcdev && try_module_get(rtc->owner)) {
 -			rtcdev =3D rtc;
 -			vdso_time_enable_alarmclock();
 -			/* hold a reference so it doesn't go away */
 -			get_device(dev);
 -			pdev =3D NULL;
 -		} else {
 -			ret =3D -1;
 -		}
 +	if (IS_ERR(pdev))
 +		return PTR_ERR(pdev);
 +
 +	if (!try_module_get(rtc->owner)) {
 +		platform_device_unregister(pdev);
 +		return -1;
  	}
 =20
 -	platform_device_unregister(pdev);
 -	return ret;
 +	device_init_wakeup(&pdev->dev, true);
 +	WRITE_ONCE(wakeup_ctl.rtc, rtc);
 +	/* Hold a reference so it doesn't go away */
 +	get_device(dev);
 +	/* Store it for the PM notifier check */
 +	WRITE_ONCE(wakeup_ctl.alarm_dev, &pdev->dev);
++	vdso_time_enable_alarmclock();
 +
 +	return 0;
  }
 =20
  static inline void alarmtimer_rtc_timer_init(void)



------------------>
Thomas Wei=C3=9Fschuh (18):
      vdso/gettimeofday: Replace the clock_data array with regular members
      selftests: vDSO: vdso_test_abi: Also test ALARM clocks
      vdso: Add alarmclock support infrastructure
      vdso/gettimeofday: Add support for CLOCK_BOOTTIME_ALARM
      vdso/gettimeofday: Add support for CLOCK_REALTIME_ALARM
      csky/vdso: Remove all gettimeofday() remnants
      arm64/vdso: Directly include the generic vDSO implementations
      ARM: vdso: Directly include the generic vDSO implementations
      LoongArch: vDSO: Directly include the generic vDSO implementations
      powerpc/vdso: Directly include the generic vDSO implementations
      MIPS: VDSO: Directly include the generic vDSO implementations
      riscv: vdso: Directly include the generic vDSO implementations
      s390/vdso: Directly include the generic vDSO implementations
      vdso: Drop the old inclusion machinery
      MIPS: vdso: Drop the inclusion of asm/clocksource.h
      x86/vdso: Drop the inclusion of asm/vdso/clocksource.h
      clocksource: hyper-v: Explicitly include asm/clocksource.h
      clocksource: Drop the inclusion of asm/clocksource.h

Zhan Xusheng (2):
      vdso/gettimeofday: Assert that the clockid fits into the u32 bitmask
      vdso/datapage: Correct the vdso_timestamp kernel-doc


 arch/arm/include/asm/clocksource.h           |  7 -----
 arch/arm/vdso/Makefile                       |  4 ---
 arch/arm/vdso/vgettimeofday.c                |  2 ++
 arch/arm64/include/asm/clocksource.h         |  7 -----
 arch/arm64/kernel/vdso/Makefile              |  8 -----
 arch/arm64/kernel/vdso/vgetrandom.c          |  2 ++
 arch/arm64/kernel/vdso/vgettimeofday.c       |  2 ++
 arch/arm64/kernel/vdso32/Makefile            |  4 ---
 arch/arm64/kernel/vdso32/vgettimeofday.c     |  2 ++
 arch/csky/include/asm/clocksource.h          |  8 -----
 arch/csky/kernel/vdso/Makefile               |  9 +-----
 arch/loongarch/include/asm/clocksource.h     | 12 --------
 arch/loongarch/vdso/Makefile                 |  8 -----
 arch/loongarch/vdso/vgetrandom.c             |  2 ++
 arch/loongarch/vdso/vgettimeofday.c          |  2 ++
 arch/mips/include/asm/clocksource.h          | 11 -------
 arch/mips/include/asm/vdso/gettimeofday.h    |  1 -
 arch/mips/vdso/Makefile                      | 10 ++----
 arch/mips/vdso/vgettimeofday.c               |  2 ++
 arch/powerpc/include/asm/clocksource.h       |  7 -----
 arch/powerpc/kernel/vdso/Makefile            | 10 +-----
 arch/powerpc/kernel/vdso/vgetrandom.c        |  2 ++
 arch/powerpc/kernel/vdso/vgettimeofday.c     |  2 ++
 arch/riscv/include/asm/clocksource.h         |  7 -----
 arch/riscv/kernel/vdso/Makefile              | 10 ++----
 arch/riscv/kernel/vdso/getrandom.c           |  2 ++
 arch/riscv/kernel/vdso/vgettimeofday.c       |  2 ++
 arch/s390/include/asm/clocksource.h          |  7 -----
 arch/s390/kernel/vdso/Makefile               |  4 ---
 arch/s390/kernel/vdso/vgetrandom.c           |  2 ++
 arch/sparc/include/asm/clocksource.h         |  8 -----
 arch/x86/include/asm/clocksource.h           |  2 --
 drivers/clocksource/hyperv_timer.c           |  1 +
 include/linux/clocksource.h                  |  4 ---
 include/vdso/datapage.h                      | 20 ++++++------
 include/vdso/helpers.h                       | 12 +++-----
 kernel/time/alarmtimer.c                     |  2 ++
 kernel/time/namespace_vdso.c                 | 21 ++++++++++---
 kernel/time/timekeeping_internal.h           |  4 +++
 kernel/time/vsyscall.c                       | 46 +++++++++++++++++++-------=
--
 lib/vdso/Makefile.include                    |  6 ----
 lib/vdso/gettimeofday.c                      | 41 +++++++++++++++++--------
 tools/testing/selftests/vDSO/vdso_test_abi.c | 23 ++++++++++++--
 43 files changed, 150 insertions(+), 198 deletions(-)
 delete mode 100644 arch/arm/include/asm/clocksource.h
 delete mode 100644 arch/arm64/include/asm/clocksource.h
 delete mode 100644 arch/csky/include/asm/clocksource.h
 delete mode 100644 arch/loongarch/include/asm/clocksource.h
 delete mode 100644 arch/mips/include/asm/clocksource.h
 delete mode 100644 arch/powerpc/include/asm/clocksource.h
 delete mode 100644 arch/riscv/include/asm/clocksource.h
 delete mode 100644 arch/s390/include/asm/clocksource.h
 delete mode 100644 arch/sparc/include/asm/clocksource.h

diff --git a/arch/arm/include/asm/clocksource.h b/arch/arm/include/asm/clocks=
ource.h
deleted file mode 100644
index 13651c731a81..000000000000
--- a/arch/arm/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_CLOCKSOURCE_H
-#define _ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif /* _ASM_CLOCKSOURCE_H */
diff --git a/arch/arm/vdso/Makefile b/arch/arm/vdso/Makefile
index cf8cd39ab804..c1dc650672bf 100644
--- a/arch/arm/vdso/Makefile
+++ b/arch/arm/vdso/Makefile
@@ -27,11 +27,7 @@ CFLAGS_REMOVE_vdso.o =3D -pg
=20
 # Force -O2 to avoid libgcc dependencies
 CFLAGS_REMOVE_vgettimeofday.o =3D -pg -Os $(RANDSTRUCT_CFLAGS) $(KSTACK_ERAS=
E_CFLAGS) $(GCC_PLUGINS_CFLAGS)
-ifeq ($(c-gettimeofday-y),)
 CFLAGS_vgettimeofday.o =3D -O2
-else
-CFLAGS_vgettimeofday.o =3D -O2 -include $(c-gettimeofday-y)
-endif
=20
 # Force dependency
 $(obj)/vdso.o : $(obj)/vdso.so
diff --git a/arch/arm/vdso/vgettimeofday.c b/arch/arm/vdso/vgettimeofday.c
index 3eebeddbfd18..610f09301f39 100644
--- a/arch/arm/vdso/vgettimeofday.c
+++ b/arch/arm/vdso/vgettimeofday.c
@@ -10,6 +10,8 @@
 #include <asm/unwind.h>
 #include <vdso/gettime.h>
=20
+#include "../../../lib/vdso/gettimeofday.c"
+
 #ifdef CONFIG_COMPAT_32BIT_TIME
 int __vdso_clock_gettime(clockid_t clock,
 			 struct old_timespec32 *ts)
diff --git a/arch/arm64/include/asm/clocksource.h b/arch/arm64/include/asm/cl=
ocksource.h
deleted file mode 100644
index 482185566b0c..000000000000
--- a/arch/arm64/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_CLOCKSOURCE_H
-#define _ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif
diff --git a/arch/arm64/kernel/vdso/Makefile b/arch/arm64/kernel/vdso/Makefile
index f6619e1cb2ce..b119f08a14da 100644
--- a/arch/arm64/kernel/vdso/Makefile
+++ b/arch/arm64/kernel/vdso/Makefile
@@ -49,14 +49,6 @@ CFLAGS_REMOVE_vgetrandom.o =3D $(CC_FLAGS_REMOVE_VDSO)
 CFLAGS_vgettimeofday.o =3D $(CC_FLAGS_ADD_VDSO)
 CFLAGS_vgetrandom.o =3D $(CC_FLAGS_ADD_VDSO)
=20
-ifneq ($(c-gettimeofday-y),)
-  CFLAGS_vgettimeofday.o +=3D -include $(c-gettimeofday-y)
-endif
-
-ifneq ($(c-getrandom-y),)
-  CFLAGS_vgetrandom.o +=3D -include $(c-getrandom-y)
-endif
-
 targets +=3D vdso.lds
 CPPFLAGS_vdso.lds +=3D -P -C -U$(ARCH)
=20
diff --git a/arch/arm64/kernel/vdso/vgetrandom.c b/arch/arm64/kernel/vdso/vge=
trandom.c
index 832fe195292b..e77f45e1fa1d 100644
--- a/arch/arm64/kernel/vdso/vgetrandom.c
+++ b/arch/arm64/kernel/vdso/vgetrandom.c
@@ -2,6 +2,8 @@
=20
 #include <uapi/asm-generic/errno.h>
=20
+#include "../../../../lib/vdso/getrandom.c"
+
 typeof(__cvdso_getrandom) __kernel_getrandom;
=20
 ssize_t __kernel_getrandom(void *buffer, size_t len, unsigned int flags, voi=
d *opaque_state, size_t opaque_len)
diff --git a/arch/arm64/kernel/vdso/vgettimeofday.c b/arch/arm64/kernel/vdso/=
vgettimeofday.c
index 9941c5b04f15..090e6a45751d 100644
--- a/arch/arm64/kernel/vdso/vgettimeofday.c
+++ b/arch/arm64/kernel/vdso/vgettimeofday.c
@@ -6,6 +6,8 @@
  *
  */
=20
+#include "../../../../lib/vdso/gettimeofday.c"
+
 int __kernel_clock_gettime(clockid_t clock, struct __kernel_timespec *ts);
 int __kernel_gettimeofday(struct __kernel_old_timeval *tv, struct timezone *=
tz);
 int __kernel_clock_getres(clockid_t clock_id, struct __kernel_timespec *res);
diff --git a/arch/arm64/kernel/vdso32/Makefile b/arch/arm64/kernel/vdso32/Mak=
efile
index 00efdc5d2354..f521d5e4b5cd 100644
--- a/arch/arm64/kernel/vdso32/Makefile
+++ b/arch/arm64/kernel/vdso32/Makefile
@@ -95,10 +95,6 @@ hostprogs :=3D $(munge)
 c-obj-vdso :=3D note.o
 c-obj-vdso-gettimeofday :=3D vgettimeofday.o
=20
-ifneq ($(c-gettimeofday-y),)
-VDSO_CFLAGS_gettimeofday_o +=3D -include $(c-gettimeofday-y)
-endif
-
 VDSO_CFLAGS_REMOVE_vgettimeofday.o =3D $(CC_FLAGS_FTRACE) -Os
=20
 # Build rules
diff --git a/arch/arm64/kernel/vdso32/vgettimeofday.c b/arch/arm64/kernel/vds=
o32/vgettimeofday.c
index 12d0255cc2cf..1e3f141f0fd4 100644
--- a/arch/arm64/kernel/vdso32/vgettimeofday.c
+++ b/arch/arm64/kernel/vdso32/vgettimeofday.c
@@ -8,6 +8,8 @@
 #define BUILD_VDSO32_64
 #include <vdso/gettime.h>
=20
+#include "../../../../lib/vdso/gettimeofday.c"
+
 #ifdef CONFIG_COMPAT_32BIT_TIME
 int __vdso_clock_gettime(clockid_t clock,
 			 struct old_timespec32 *ts)
diff --git a/arch/csky/include/asm/clocksource.h b/arch/csky/include/asm/cloc=
ksource.h
deleted file mode 100644
index 54da0e49efa1..000000000000
--- a/arch/csky/include/asm/clocksource.h
+++ /dev/null
@@ -1,8 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-
-#ifndef __ASM_VDSO_CSKY_CLOCKSOURCE_H
-#define __ASM_VDSO_CSKY_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif
diff --git a/arch/csky/kernel/vdso/Makefile b/arch/csky/kernel/vdso/Makefile
index a3042287a070..77c70851318a 100644
--- a/arch/csky/kernel/vdso/Makefile
+++ b/arch/csky/kernel/vdso/Makefile
@@ -1,19 +1,12 @@
 # SPDX-License-Identifier: GPL-2.0-only
=20
-# Include the generic Makefile to check the built vdso.
-include $(srctree)/lib/vdso/Makefile.include
-
 # Symbols present in the vdso
 vdso-syms  +=3D rt_sigreturn
=20
 # Files to link into the vdso
 obj-vdso =3D $(patsubst %, %.o, $(vdso-syms)) note.o
=20
-ifneq ($(c-gettimeofday-y),)
-	CFLAGS_vgettimeofday.o +=3D -include $(c-gettimeofday-y)
-endif
-
-ccflags-y :=3D -fno-stack-protector -DBUILD_VDSO32
+ccflags-y :=3D -fno-stack-protector
=20
 # Build rules
 targets :=3D $(obj-vdso) vdso.so vdso.so.dbg vdso.lds vdso-dummy.o
diff --git a/arch/loongarch/include/asm/clocksource.h b/arch/loongarch/includ=
e/asm/clocksource.h
deleted file mode 100644
index 58e64aa05d26..000000000000
--- a/arch/loongarch/include/asm/clocksource.h
+++ /dev/null
@@ -1,12 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * Author: Huacai Chen <chenhuacai@loongson.cn>
- * Copyright (C) 2020-2022 Loongson Technology Corporation Limited
- */
-
-#ifndef __ASM_CLOCKSOURCE_H
-#define __ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif /* __ASM_CLOCKSOURCE_H */
diff --git a/arch/loongarch/vdso/Makefile b/arch/loongarch/vdso/Makefile
index 0b84892d084b..7244c6b157a4 100644
--- a/arch/loongarch/vdso/Makefile
+++ b/arch/loongarch/vdso/Makefile
@@ -34,14 +34,6 @@ cflags-vdso :=3D $(ccflags-vdso) \
 aflags-vdso :=3D $(ccflags-vdso) \
 	-D__ASSEMBLY__ -Wa,-gdwarf-2
=20
-ifneq ($(c-gettimeofday-y),)
-  CFLAGS_vgettimeofday.o +=3D -include $(c-gettimeofday-y)
-endif
-
-ifneq ($(c-getrandom-y),)
-  CFLAGS_vgetrandom.o +=3D -include $(c-getrandom-y)
-endif
-
 # VDSO linker flags.
 ldflags-y :=3D -Bsymbolic --no-undefined -soname=3Dlinux-vdso.so.1 \
 	$(filter -E%,$(KBUILD_CFLAGS)) -shared --build-id --eh-frame-hdr -T
diff --git a/arch/loongarch/vdso/vgetrandom.c b/arch/loongarch/vdso/vgetrando=
m.c
index d5f258ac4a36..e72cdde0b8db 100644
--- a/arch/loongarch/vdso/vgetrandom.c
+++ b/arch/loongarch/vdso/vgetrandom.c
@@ -4,6 +4,8 @@
  */
 #include <linux/types.h>
=20
+#include "../../../lib/vdso/getrandom.c"
+
 ssize_t __vdso_getrandom(void *buffer, size_t len, unsigned int flags, void =
*opaque_state, size_t opaque_len)
 {
 	return __cvdso_getrandom(buffer, len, flags, opaque_state, opaque_len);
diff --git a/arch/loongarch/vdso/vgettimeofday.c b/arch/loongarch/vdso/vgetti=
meofday.c
index 0885c1f3a89d..250d188b65af 100644
--- a/arch/loongarch/vdso/vgettimeofday.c
+++ b/arch/loongarch/vdso/vgettimeofday.c
@@ -7,6 +7,8 @@
 #include <linux/types.h>
 #include <vdso/gettime.h>
=20
+#include "../../../lib/vdso/gettimeofday.c"
+
 int __vdso_clock_gettime(clockid_t clock, struct __kernel_timespec *ts)
 {
 	return __cvdso_clock_gettime(clock, ts);
diff --git a/arch/mips/include/asm/clocksource.h b/arch/mips/include/asm/cloc=
ksource.h
deleted file mode 100644
index 2f1ebbea3d72..000000000000
--- a/arch/mips/include/asm/clocksource.h
+++ /dev/null
@@ -1,11 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-or-later */
-/*
- * Copyright (C) 2015 Imagination Technologies
- * Author: Alex Smith <alex.smith@imgtec.com>
- */
-#ifndef __ASM_CLOCKSOURCE_H
-#define __ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif /* __ASM_CLOCKSOURCE_H */
diff --git a/arch/mips/include/asm/vdso/gettimeofday.h b/arch/mips/include/as=
m/vdso/gettimeofday.h
index 32d2d173fdc0..807cddd090ce 100644
--- a/arch/mips/include/asm/vdso/gettimeofday.h
+++ b/arch/mips/include/asm/vdso/gettimeofday.h
@@ -14,7 +14,6 @@
 #ifndef __ASSEMBLER__
=20
 #include <asm/vdso/vdso.h>
-#include <asm/clocksource.h>
 #include <asm/unistd.h>
 #include <asm/vdso.h>
=20
diff --git a/arch/mips/vdso/Makefile b/arch/mips/vdso/Makefile
index 00d3ba2c482a..fd07eaedc2d5 100644
--- a/arch/mips/vdso/Makefile
+++ b/arch/mips/vdso/Makefile
@@ -35,16 +35,12 @@ cflags-vdso :=3D $(ccflags-vdso) \
 aflags-vdso :=3D $(ccflags-vdso) \
 	-D__ASSEMBLY__ -Wa,-gdwarf-2
=20
-ifneq ($(c-gettimeofday-y),)
-obj-vdso-y +=3D vgettimeofday.o
-CFLAGS_vgettimeofday.o =3D -include $(c-gettimeofday-y)
+obj-vdso-$(CONFIG_MIPS_GENERIC_GETTIMEOFDAY) +=3D vgettimeofday.o
=20
 # config-n32-o32-env.c prepares the environment to build a 32bit vDSO
 # library on a 64bit kernel.
-# Note: Needs to be included before than the generic library.
-CFLAGS_vgettimeofday-o32.o =3D -include $(src)/config-n32-o32-env.c -include=
 $(c-gettimeofday-y)
-CFLAGS_vgettimeofday-n32.o =3D -include $(src)/config-n32-o32-env.c -include=
 $(c-gettimeofday-y)
-endif
+CFLAGS_vgettimeofday-o32.o =3D -include $(src)/config-n32-o32-env.c
+CFLAGS_vgettimeofday-n32.o =3D -include $(src)/config-n32-o32-env.c
=20
 CFLAGS_REMOVE_vgettimeofday.o =3D $(CC_FLAGS_FTRACE)
=20
diff --git a/arch/mips/vdso/vgettimeofday.c b/arch/mips/vdso/vgettimeofday.c
index a1fb06b8973e..60831451ba3e 100644
--- a/arch/mips/vdso/vgettimeofday.c
+++ b/arch/mips/vdso/vgettimeofday.c
@@ -11,6 +11,8 @@
 #include <linux/types.h>
 #include <vdso/gettime.h>
=20
+#include "../../../lib/vdso/gettimeofday.c"
+
 #if _MIPS_SIM !=3D _MIPS_SIM_ABI64
=20
 #ifdef CONFIG_COMPAT_32BIT_TIME
diff --git a/arch/powerpc/include/asm/clocksource.h b/arch/powerpc/include/as=
m/clocksource.h
deleted file mode 100644
index 0a26ef13a34a..000000000000
--- a/arch/powerpc/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_POWERPC_CLOCKSOURCE_H
-#define _ASM_POWERPC_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif /* _ASM_POWERPC_CLOCKSOURCE_H */
diff --git a/arch/powerpc/kernel/vdso/Makefile b/arch/powerpc/kernel/vdso/Mak=
efile
index 0d1a49529885..386eb3778934 100644
--- a/arch/powerpc/kernel/vdso/Makefile
+++ b/arch/powerpc/kernel/vdso/Makefile
@@ -11,19 +11,11 @@ obj-vdso64 =3D sigtramp64-64.o gettimeofday-64.o datapage=
-64.o cacheflush-64.o not
 obj-vdso32 +=3D getrandom-32.o vgetrandom-chacha-32.o
 obj-vdso64 +=3D getrandom-64.o vgetrandom-chacha-64.o
=20
-ifneq ($(c-gettimeofday-y),)
-  CFLAGS_vgettimeofday-32.o +=3D -include $(c-gettimeofday-y)
 # Go prior to 1.16.x assumes r30 is not clobbered by any VDSO code. That use=
d to be true
 # by accident when the VDSO was hand-written asm code, but may not be now th=
at the VDSO is
 # compiler generated. To avoid breaking Go tell GCC not to use r30. Impact o=
n code
 # generation is minimal, it will just use r29 instead.
-  CFLAGS_vgettimeofday-64.o +=3D -include $(c-gettimeofday-y) $(call cc-opti=
on, -ffixed-r30)
-endif
-
-ifneq ($(c-getrandom-y),)
-  CFLAGS_vgetrandom-32.o +=3D -include $(c-getrandom-y)
-  CFLAGS_vgetrandom-64.o +=3D -include $(c-getrandom-y)
-endif
+CFLAGS_vgettimeofday-64.o +=3D $(call cc-option, -ffixed-r30)
=20
 # Build rules
=20
diff --git a/arch/powerpc/kernel/vdso/vgetrandom.c b/arch/powerpc/kernel/vdso=
/vgetrandom.c
index cc79b960a541..e164e2052615 100644
--- a/arch/powerpc/kernel/vdso/vgetrandom.c
+++ b/arch/powerpc/kernel/vdso/vgetrandom.c
@@ -7,6 +7,8 @@
 #include <linux/time.h>
 #include <linux/types.h>
=20
+#include "../../../../lib/vdso/getrandom.c"
+
 ssize_t __c_kernel_getrandom(void *buffer, size_t len, unsigned int flags, v=
oid *opaque_state,
 			     size_t opaque_len)
 {
diff --git a/arch/powerpc/kernel/vdso/vgettimeofday.c b/arch/powerpc/kernel/v=
dso/vgettimeofday.c
index 4b712fb01a3f..11a69411e04a 100644
--- a/arch/powerpc/kernel/vdso/vgettimeofday.c
+++ b/arch/powerpc/kernel/vdso/vgettimeofday.c
@@ -5,6 +5,8 @@
 #include <linux/time.h>
 #include <linux/types.h>
=20
+#include "../../../../lib/vdso/gettimeofday.c"
+
 #ifdef __powerpc64__
 int __c_kernel_clock_gettime(clockid_t clock, struct __kernel_timespec *ts,
 			     const struct vdso_time_data *vd)
diff --git a/arch/riscv/include/asm/clocksource.h b/arch/riscv/include/asm/cl=
ocksource.h
deleted file mode 100644
index 482185566b0c..000000000000
--- a/arch/riscv/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_CLOCKSOURCE_H
-#define _ASM_CLOCKSOURCE_H
-
-#include <asm/vdso/clocksource.h>
-
-#endif
diff --git a/arch/riscv/kernel/vdso/Makefile b/arch/riscv/kernel/vdso/Makefile
index c023046a3fd7..f9ce25984bff 100644
--- a/arch/riscv/kernel/vdso/Makefile
+++ b/arch/riscv/kernel/vdso/Makefile
@@ -44,14 +44,8 @@ asflags-y +=3D $(CFI_FULL)
=20
 ccflags-remove-y +=3D $(CC_FLAGS_FTRACE) $(CC_FLAGS_SCS) $(CC_FLAGS_LTO)
=20
-ifneq ($(c-gettimeofday-y),)
-  CFLAGS_vgettimeofday.o +=3D -fPIC -include $(c-gettimeofday-y)
-endif
-
-ifneq ($(c-getrandom-y),)
-  CFLAGS_getrandom.o +=3D -fPIC -include $(c-getrandom-y)
-endif
-
+CFLAGS_vgettimeofday.o +=3D -fPIC
+CFLAGS_getrandom.o +=3D -fPIC
 CFLAGS_hwprobe.o +=3D -fPIC
=20
 # Build rules
diff --git a/arch/riscv/kernel/vdso/getrandom.c b/arch/riscv/kernel/vdso/getr=
andom.c
index f21922e8cebd..05711a04f547 100644
--- a/arch/riscv/kernel/vdso/getrandom.c
+++ b/arch/riscv/kernel/vdso/getrandom.c
@@ -4,6 +4,8 @@
  */
 #include <linux/types.h>
=20
+#include "../../../../lib/vdso/getrandom.c"
+
 ssize_t __vdso_getrandom(void *buffer, size_t len, unsigned int flags, void =
*opaque_state, size_t opaque_len)
 {
 	return __cvdso_getrandom(buffer, len, flags, opaque_state, opaque_len);
diff --git a/arch/riscv/kernel/vdso/vgettimeofday.c b/arch/riscv/kernel/vdso/=
vgettimeofday.c
index b35057802584..a7134b5aebd6 100644
--- a/arch/riscv/kernel/vdso/vgettimeofday.c
+++ b/arch/riscv/kernel/vdso/vgettimeofday.c
@@ -10,6 +10,8 @@
 #include <linux/types.h>
 #include <vdso/gettime.h>
=20
+#include "../../../../lib/vdso/gettimeofday.c"
+
 int __vdso_clock_gettime(clockid_t clock, struct __kernel_timespec *ts)
 {
 	return __cvdso_clock_gettime(clock, ts);
diff --git a/arch/s390/include/asm/clocksource.h b/arch/s390/include/asm/cloc=
ksource.h
deleted file mode 100644
index 03434369fce4..000000000000
--- a/arch/s390/include/asm/clocksource.h
+++ /dev/null
@@ -1,7 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/* s390-specific clocksource additions */
-
-#ifndef _ASM_S390_CLOCKSOURCE_H
-#define _ASM_S390_CLOCKSOURCE_H
-
-#endif /* _ASM_S390_CLOCKSOURCE_H */
diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf2984ca1..8c43fde99151 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -10,10 +10,6 @@ CFLAGS_REMOVE_getcpu.o =3D $(VDSO_CFLAGS_REMOVE)
 CFLAGS_REMOVE_vgetrandom.o =3D $(VDSO_CFLAGS_REMOVE)
 CFLAGS_REMOVE_vdso_generic.o =3D $(VDSO_CFLAGS_REMOVE)
=20
-ifneq ($(c-getrandom-y),)
-	CFLAGS_vgetrandom.o +=3D -include $(c-getrandom-y)
-endif
-
 # Build rules
=20
 targets :=3D $(obj-vdso) $(obj-cvdso) vdso.so vdso.so.dbg
diff --git a/arch/s390/kernel/vdso/vgetrandom.c b/arch/s390/kernel/vdso/vgetr=
andom.c
index b5268b507fb5..dd7e0fd50d44 100644
--- a/arch/s390/kernel/vdso/vgetrandom.c
+++ b/arch/s390/kernel/vdso/vgetrandom.c
@@ -4,6 +4,8 @@
 #include <uapi/asm-generic/errno.h>
 #include "vdso.h"
=20
+#include "../../../../lib/vdso/getrandom.c"
+
 ssize_t __kernel_getrandom(void *buffer, size_t len, unsigned int flags, voi=
d *opaque_state, size_t opaque_len)
 {
 	if (test_facility(129))
diff --git a/arch/sparc/include/asm/clocksource.h b/arch/sparc/include/asm/cl=
ocksource.h
deleted file mode 100644
index 68303ad26eb2..000000000000
--- a/arch/sparc/include/asm/clocksource.h
+++ /dev/null
@@ -1,8 +0,0 @@
-/*
- * Copyright (c) 2017 Oracle and/or its affiliates. All rights reserved.
- */
-
-#ifndef _ASM_SPARC_CLOCKSOURCE_H
-#define _ASM_SPARC_CLOCKSOURCE_H
-
-#endif /* _ASM_SPARC_CLOCKSOURCE_H */
diff --git a/arch/x86/include/asm/clocksource.h b/arch/x86/include/asm/clocks=
ource.h
index dc9dc7b3911a..70f0981d212c 100644
--- a/arch/x86/include/asm/clocksource.h
+++ b/arch/x86/include/asm/clocksource.h
@@ -4,8 +4,6 @@
 #ifndef _ASM_X86_CLOCKSOURCE_H
 #define _ASM_X86_CLOCKSOURCE_H
=20
-#include <asm/vdso/clocksource.h>
-
 extern unsigned int vclocks_used;
=20
 static inline bool vclock_was_used(int vclock)
diff --git a/drivers/clocksource/hyperv_timer.c b/drivers/clocksource/hyperv_=
timer.c
index dddfff458ebf..4abb98d97827 100644
--- a/drivers/clocksource/hyperv_timer.c
+++ b/drivers/clocksource/hyperv_timer.c
@@ -25,6 +25,7 @@
 #include <linux/export.h>
 #include <clocksource/hyperv_timer.h>
 #include <hyperv/hvhdk.h>
+#include <asm/clocksource.h>
 #include <asm/mshyperv.h>
=20
 static struct clock_event_device __percpu *hv_clock_event;
diff --git a/include/linux/clocksource.h b/include/linux/clocksource.h
index 283d7297aa79..f5939229697c 100644
--- a/include/linux/clocksource.h
+++ b/include/linux/clocksource.h
@@ -25,10 +25,6 @@ struct clocksource_base;
 struct clocksource;
 struct module;
=20
-#if defined(CONFIG_GENERIC_GETTIMEOFDAY)
-#include <asm/clocksource.h>
-#endif
-
 #include <vdso/clocksource.h>
=20
 /**
diff --git a/include/vdso/datapage.h b/include/vdso/datapage.h
index 09897f76ae07..07aa420c0180 100644
--- a/include/vdso/datapage.h
+++ b/include/vdso/datapage.h
@@ -40,10 +40,8 @@ struct vdso_arch_data {
 			 BIT(CLOCK_MONOTONIC_COARSE))
 #define VDSO_RAW	(BIT(CLOCK_MONOTONIC_RAW))
 #define VDSO_AUX	__GENMASK(CLOCK_AUX_LAST, CLOCK_AUX)
-
-#define CS_HRES_COARSE	0
-#define CS_RAW		1
-#define CS_BASES	(CS_RAW + 1)
+#define VDSO_ALARM	(BIT(CLOCK_BOOTTIME_ALARM)	| \
+			 BIT(CLOCK_REALTIME_ALARM))
=20
 /**
  * struct vdso_timestamp - basetime per clock_id
@@ -52,11 +50,11 @@ struct vdso_arch_data {
  *
  * There is one vdso_timestamp object in vvar for each vDSO-accelerated
  * clock_id. For high-resolution clocks, this encodes the time
- * corresponding to vdso_time_data.cycle_last. For coarse clocks this encodes
+ * corresponding to vdso_clock.cycle_last. For coarse clocks this encodes
  * the actual time.
  *
  * To be noticed that for highres clocks nsec is left-shifted by
- * vdso_time_data[x].shift.
+ * vdso_clock.shift.
  */
 struct vdso_timestamp {
 	u64	sec;
@@ -111,12 +109,13 @@ struct vdso_clock {
  * struct vdso_time_data - vdso datapage representation
  * @arch_data:		architecture specific data (optional, defaults
  *			to an empty struct)
- * @clock_data:		clocksource related data (array)
+ * @hres_coarse:	high and coarse resolution clocksource related data
+ * @raw:		raw clocksource related data
  * @aux_clock_data:	auxiliary clocksource related data (array)
  * @tz_minuteswest:	minutes west of Greenwich
  * @tz_dsttime:		type of DST correction
  * @hrtimer_res:	hrtimer resolution
- * @__unused:		unused
+ * @alarmclock_mask:	Mask to enable alarmclock readout at runtime
  *
  * vdso_time_data will be accessed by 64 bit and compat code at the same time
  * so we should be careful before modifying this structure.
@@ -128,13 +127,14 @@ struct vdso_clock {
 struct vdso_time_data {
 	struct arch_vdso_time_data	arch_data;
=20
-	struct vdso_clock		clock_data[CS_BASES];
+	struct vdso_clock		hres_coarse;
+	struct vdso_clock		raw;
 	struct vdso_clock		aux_clock_data[MAX_AUX_CLOCKS];
=20
 	s32				tz_minuteswest;
 	s32				tz_dsttime;
 	u32				hrtimer_res;
-	u32				__unused;
+	u32				alarmclock_mask;
 } ____cacheline_aligned;
=20
 /**
diff --git a/include/vdso/helpers.h b/include/vdso/helpers.h
index 65151b681c4f..135a9c417151 100644
--- a/include/vdso/helpers.h
+++ b/include/vdso/helpers.h
@@ -93,22 +93,18 @@ static __always_inline void vdso_write_end_clock(struct v=
dso_clock *vc)
=20
 static __always_inline void vdso_write_begin(struct vdso_time_data *vd)
 {
-	struct vdso_clock *vc =3D vd->clock_data;
-
-	vdso_write_seq_begin(&vc[CS_HRES_COARSE]);
-	vdso_write_seq_begin(&vc[CS_RAW]);
+	vdso_write_seq_begin(&vd->hres_coarse);
+	vdso_write_seq_begin(&vd->raw);
 	/* Ensure the sequence invalidation is visible before data is modified */
 	smp_wmb();
 }
=20
 static __always_inline void vdso_write_end(struct vdso_time_data *vd)
 {
-	struct vdso_clock *vc =3D vd->clock_data;
-
 	/* Ensure the data update is visible before the sequence is set valid again=
 */
 	smp_wmb();
-	vdso_write_seq_end(&vc[CS_HRES_COARSE]);
-	vdso_write_seq_end(&vc[CS_RAW]);
+	vdso_write_seq_end(&vd->hres_coarse);
+	vdso_write_seq_end(&vd->raw);
 }
=20
 #endif /* !__ASSEMBLER__ */
diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index ea5be5870e51..161a4b4127f8 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -29,6 +29,7 @@
 #include <linux/time_namespace.h>
=20
 #include "posix-timers.h"
+#include "timekeeping_internal.h"
=20
 #define CREATE_TRACE_POINTS
 #include <trace/events/alarmtimer.h>
@@ -101,6 +102,7 @@ static int alarmtimer_rtc_add_device(struct device *dev)
 	scoped_guard(spinlock_irqsave, &rtcdev_lock) {
 		if (!IS_ERR(pdev) && !rtcdev && try_module_get(rtc->owner)) {
 			rtcdev =3D rtc;
+			vdso_time_enable_alarmclock();
 			/* hold a reference so it doesn't go away */
 			get_device(dev);
 			pdev =3D NULL;
diff --git a/kernel/time/namespace_vdso.c b/kernel/time/namespace_vdso.c
index 5ac7b6a6d3a8..4880bfdb23af 100644
--- a/kernel/time/namespace_vdso.c
+++ b/kernel/time/namespace_vdso.c
@@ -68,6 +68,20 @@ static void timens_setup_vdso_clock_data(struct vdso_clock=
 *vc,
 	offset[CLOCK_BOOTTIME_ALARM]	=3D boottime;
 }
=20
+/*
+ * Best effort attempt to provide VDSO support for CLOCK_ALARM_* for
+ * namespaces. This can only be initialized when the namespace is set up. If
+ * that happens before a RTC is registered with alarm timers, then this
+ * namespace will fall back to the syscall even when a RTC becomes available
+ * later.
+ */
+static void timens_setup_vdso_alarmmask(struct vdso_time_data *ns_vdata)
+{
+	struct vdso_time_data *vdata =3D vdso_k_time_data;
+
+	ns_vdata->alarmclock_mask =3D READ_ONCE(vdata->alarmclock_mask);
+}
+
 struct page *find_timens_vvar_page(struct vm_area_struct *vma)
 {
 	if (likely(vma->vm_mm =3D=3D current->mm))
@@ -87,7 +101,6 @@ static void timens_set_vvar_page(struct task_struct *task,
 				struct time_namespace *ns)
 {
 	struct vdso_time_data *vdata;
-	struct vdso_clock *vc;
 	unsigned int i;
=20
 	if (ns =3D=3D &init_time_ns)
@@ -104,10 +117,10 @@ static void timens_set_vvar_page(struct task_struct *ta=
sk,
=20
 	ns->frozen_offsets =3D true;
 	vdata =3D page_address(ns->vvar_page);
-	vc =3D vdata->clock_data;
=20
-	for (i =3D 0; i < CS_BASES; i++)
-		timens_setup_vdso_clock_data(&vc[i], ns);
+	timens_setup_vdso_alarmmask(vdata);
+	timens_setup_vdso_clock_data(&vdata->hres_coarse, ns);
+	timens_setup_vdso_clock_data(&vdata->raw, ns);
=20
 	if (IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS)) {
 		for (i =3D 0; i < ARRAY_SIZE(vdata->aux_clock_data); i++)
diff --git a/kernel/time/timekeeping_internal.h b/kernel/time/timekeeping_int=
ernal.h
index 6d719b8e5ea2..3ffda8af157f 100644
--- a/kernel/time/timekeeping_internal.h
+++ b/kernel/time/timekeeping_internal.h
@@ -55,6 +55,7 @@ long ktime_get_ntp_seconds(unsigned int id);
 extern void update_vsyscall(struct timekeeper *tk);
 extern void update_vsyscall_tz(void);
 extern void vdso_time_update_aux(struct timekeeper *tk);
+extern void vdso_time_enable_alarmclock(void);
=20
 #else
=20
@@ -67,6 +68,9 @@ static inline void update_vsyscall_tz(void)
 static inline void vdso_time_update_aux(struct timekeeper *tk)
 {
 }
+static inline void vdso_time_enable_alarmclock(void)
+{
+}
 #endif
=20
 #endif /* _TIMEKEEPING_INTERNAL_H */
diff --git a/kernel/time/vsyscall.c b/kernel/time/vsyscall.c
index 658553fd910b..2125c462913b 100644
--- a/kernel/time/vsyscall.c
+++ b/kernel/time/vsyscall.c
@@ -41,15 +41,14 @@ static inline void fill_clock_configuration(struct vdso_c=
lock *vc, const struct
=20
 static inline void update_vdso_time_data(struct vdso_time_data *vdata, struc=
t timekeeper *tk)
 {
-	struct vdso_clock *vc =3D vdata->clock_data;
 	struct vdso_timestamp *vdso_ts;
 	u64 nsec, sec;
=20
-	fill_clock_configuration(&vc[CS_HRES_COARSE],	&tk->tkr_mono);
-	fill_clock_configuration(&vc[CS_RAW],		&tk->tkr_raw);
+	fill_clock_configuration(&vdata->hres_coarse,	&tk->tkr_mono);
+	fill_clock_configuration(&vdata->raw,		&tk->tkr_raw);
=20
 	/* CLOCK_MONOTONIC */
-	vdso_ts		=3D &vc[CS_HRES_COARSE].basetime[CLOCK_MONOTONIC];
+	vdso_ts		=3D &vdata->hres_coarse.basetime[CLOCK_MONOTONIC];
 	vdso_ts->sec	=3D tk->xtime_sec + tk->wall_to_monotonic.tv_sec;
=20
 	nsec =3D tk->tkr_mono.xtime_nsec;
@@ -65,26 +64,32 @@ static inline void update_vdso_time_data(struct vdso_time=
_data *vdata, struct ti
 	nsec	+=3D (u64)tk->monotonic_to_boot.tv_nsec << tk->tkr_mono.shift;
=20
 	/* CLOCK_BOOTTIME */
-	vdso_ts		=3D &vc[CS_HRES_COARSE].basetime[CLOCK_BOOTTIME];
+	vdso_ts		=3D &vdata->hres_coarse.basetime[CLOCK_BOOTTIME];
 	vdso_ts->sec	=3D sec;
 	vdso_ts->sec	+=3D __iter_div64_u64_rem(nsec, (u64)NSEC_PER_SEC << tk->tkr_m=
ono.shift,
 						&vdso_ts->nsec);
=20
+	/* CLOCK_BOOTTIME_ALARM, copy of CLOCK_BOOTIME */
+	vdata->hres_coarse.basetime[CLOCK_BOOTTIME_ALARM] =3D *vdso_ts;
+
 	/* CLOCK_MONOTONIC_RAW */
-	vdso_ts		=3D &vc[CS_RAW].basetime[CLOCK_MONOTONIC_RAW];
+	vdso_ts		=3D &vdata->raw.basetime[CLOCK_MONOTONIC_RAW];
 	vdso_ts->sec	=3D tk->raw_sec;
 	vdso_ts->nsec	=3D tk->tkr_raw.xtime_nsec;
=20
 	/* CLOCK_TAI */
-	vdso_ts		=3D &vc[CS_HRES_COARSE].basetime[CLOCK_TAI];
+	vdso_ts		=3D &vdata->hres_coarse.basetime[CLOCK_TAI];
 	vdso_ts->sec	=3D tk->xtime_sec + (s64)tk->tai_offset;
 	vdso_ts->nsec	=3D tk->tkr_mono.xtime_nsec;
+
+	/* CLOCK_REALTIME_ALARM, copy of CLOCK_REALTIME */
+	vdso_ts		=3D &vdata->hres_coarse.basetime[CLOCK_REALTIME_ALARM];
+	*vdso_ts	=3D vdata->hres_coarse.basetime[CLOCK_REALTIME];
 }
=20
 void update_vsyscall(struct timekeeper *tk)
 {
 	struct vdso_time_data *vdata =3D vdso_k_time_data;
-	struct vdso_clock *vc =3D vdata->clock_data;
 	struct vdso_timestamp *vdso_ts;
 	s32 clock_mode;
 	u64 nsec;
@@ -93,21 +98,21 @@ void update_vsyscall(struct timekeeper *tk)
 	vdso_write_begin(vdata);
=20
 	clock_mode =3D tk->tkr_mono.clock->vdso_clock_mode;
-	vc[CS_HRES_COARSE].clock_mode	=3D clock_mode;
-	vc[CS_RAW].clock_mode		=3D clock_mode;
+	vdata->hres_coarse.clock_mode	=3D clock_mode;
+	vdata->raw.clock_mode		=3D clock_mode;
=20
 	/* CLOCK_REALTIME also required for time() */
-	vdso_ts		=3D &vc[CS_HRES_COARSE].basetime[CLOCK_REALTIME];
+	vdso_ts		=3D &vdata->hres_coarse.basetime[CLOCK_REALTIME];
 	vdso_ts->sec	=3D tk->xtime_sec;
 	vdso_ts->nsec	=3D tk->tkr_mono.xtime_nsec;
=20
 	/* CLOCK_REALTIME_COARSE */
-	vdso_ts		=3D &vc[CS_HRES_COARSE].basetime[CLOCK_REALTIME_COARSE];
+	vdso_ts		=3D &vdata->hres_coarse.basetime[CLOCK_REALTIME_COARSE];
 	vdso_ts->sec	=3D tk->xtime_sec;
 	vdso_ts->nsec	=3D tk->coarse_nsec;
=20
 	/* CLOCK_MONOTONIC_COARSE */
-	vdso_ts		=3D &vc[CS_HRES_COARSE].basetime[CLOCK_MONOTONIC_COARSE];
+	vdso_ts		=3D &vdata->hres_coarse.basetime[CLOCK_MONOTONIC_COARSE];
 	vdso_ts->sec	=3D tk->xtime_sec + tk->wall_to_monotonic.tv_sec;
 	nsec		=3D tk->coarse_nsec;
 	nsec		=3D nsec + tk->wall_to_monotonic.tv_nsec;
@@ -125,8 +130,8 @@ void update_vsyscall(struct timekeeper *tk)
 	if (clock_mode !=3D VDSO_CLOCKMODE_NONE)
 		update_vdso_time_data(vdata, tk);
=20
-	__arch_update_vdso_clock(&vc[CS_HRES_COARSE]);
-	__arch_update_vdso_clock(&vc[CS_RAW]);
+	__arch_update_vdso_clock(&vdata->hres_coarse);
+	__arch_update_vdso_clock(&vdata->raw);
=20
 	vdso_write_end(vdata);
=20
@@ -143,6 +148,17 @@ void update_vsyscall_tz(void)
 	__arch_sync_vdso_time_data(vdata);
 }
=20
+#ifdef CONFIG_RTC_CLASS
+void vdso_time_enable_alarmclock(void)
+{
+	struct vdso_time_data *vdata =3D vdso_k_time_data;
+
+	WRITE_ONCE(vdata->alarmclock_mask, VDSO_ALARM);
+
+	__arch_sync_vdso_time_data(vdata);
+}
+#endif
+
 #ifdef CONFIG_POSIX_AUX_CLOCKS
 void vdso_time_update_aux(struct timekeeper *tk)
 {
diff --git a/lib/vdso/Makefile.include b/lib/vdso/Makefile.include
index cedbf15f8087..25aa53cfdc3b 100644
--- a/lib/vdso/Makefile.include
+++ b/lib/vdso/Makefile.include
@@ -1,11 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
=20
-GENERIC_VDSO_MK_PATH :=3D $(abspath $(lastword $(MAKEFILE_LIST)))
-GENERIC_VDSO_DIR :=3D $(dir $(GENERIC_VDSO_MK_PATH))
-
-c-gettimeofday-$(CONFIG_GENERIC_GETTIMEOFDAY) :=3D $(addprefix $(GENERIC_VDS=
O_DIR), gettimeofday.c)
-c-getrandom-$(CONFIG_VDSO_GETRANDOM) :=3D $(addprefix $(GENERIC_VDSO_DIR), g=
etrandom.c)
-
 # This cmd checks that the vdso library does not contain dynamic relocations.
 # It has to be called after the linking of the vdso library and requires it
 # as a parameter.
diff --git a/lib/vdso/gettimeofday.c b/lib/vdso/gettimeofday.c
index a324b2f2ec6c..9fd9ac287309 100644
--- a/lib/vdso/gettimeofday.c
+++ b/lib/vdso/gettimeofday.c
@@ -99,10 +99,24 @@ static __always_inline const struct vdso_time_data *__arc=
h_get_vdso_u_time_data(
=20
 static __always_inline bool vdso_clockid_valid(clockid_t clock)
 {
+	/*
+	 * The callers turn an accepted clockid into a bitmask with
+	 * 1U << clock, so the largest one has to fit into that u32.
+	 */
+	BUILD_BUG_ON(CLOCK_AUX_LAST >=3D 8 * sizeof(u32));
+
 	/* Check for negative values or invalid clocks */
 	return likely((u32) clock <=3D CLOCK_AUX_LAST);
 }
=20
+static __always_inline u32 vdso_alarmclock_mask(const struct vdso_time_data =
*vd)
+{
+	if (!IS_ENABLED(CONFIG_RTC_CLASS))
+		return 0;
+
+	return READ_ONCE(vd->alarmclock_mask);
+}
+
 /*
  * Must not be invoked within the sequence read section as a race inside
  * that loop could result in __iter_div_u64_rem() being extremely slow.
@@ -202,7 +216,7 @@ bool do_coarse_timens(const struct vdso_time_data *vdns, =
const struct vdso_clock
 {
 	const struct vdso_time_data *vd =3D vdso_timens_data(vdns);
 	const struct timens_offset *offs =3D &vcns->offset[clk];
-	const struct vdso_clock *vc =3D vd->clock_data;
+	const struct vdso_clock *vc =3D &vd->hres_coarse;
 	const struct vdso_timestamp *vdso_ts;
 	u64 nsec;
 	s64 sec;
@@ -280,7 +294,7 @@ static __always_inline bool
 __cvdso_clock_gettime_common(const struct vdso_time_data *vd, clockid_t cloc=
k,
 			     struct __kernel_timespec *ts)
 {
-	const struct vdso_clock *vc =3D vd->clock_data;
+	const struct vdso_clock *vc;
 	u32 msk;
=20
 	if (!vdso_clockid_valid(clock))
@@ -292,13 +306,15 @@ __cvdso_clock_gettime_common(const struct vdso_time_dat=
a *vd, clockid_t clock,
 	 */
 	msk =3D 1U << clock;
 	if (likely(msk & VDSO_HRES))
-		vc =3D &vc[CS_HRES_COARSE];
+		vc =3D &vd->hres_coarse;
 	else if (msk & VDSO_COARSE)
-		return do_coarse(vd, &vc[CS_HRES_COARSE], clock, ts);
+		return do_coarse(vd, &vd->hres_coarse, clock, ts);
 	else if (msk & VDSO_RAW)
-		vc =3D &vc[CS_RAW];
+		vc =3D &vd->raw;
 	else if (msk & VDSO_AUX)
 		return do_aux(vd, clock, ts);
+	else if (msk & vdso_alarmclock_mask(vd))
+		vc =3D &vd->hres_coarse;
 	else
 		return false;
=20
@@ -357,7 +373,7 @@ static int
 __cvdso_gettimeofday_data(const struct vdso_time_data *vd,
 			  struct __kernel_old_timeval *tv, struct timezone *tz)
 {
-	const struct vdso_clock *vc =3D vd->clock_data;
+	const struct vdso_clock *vc =3D &vd->hres_coarse;
=20
 #ifndef __NR_gettimeofday
 	BUILD_BUG();
@@ -368,7 +384,7 @@ __cvdso_gettimeofday_data(const struct vdso_time_data *vd,
 	if (likely(tv !=3D NULL)) {
 		struct __kernel_timespec ts;
=20
-		if (!do_hres(vd, &vc[CS_HRES_COARSE], CLOCK_REALTIME, &ts))
+		if (!do_hres(vd, vc, CLOCK_REALTIME, &ts))
 			return gettimeofday_fallback(tv, tz);
=20
 		tv->tv_sec =3D ts.tv_sec;
@@ -396,7 +412,7 @@ __cvdso_gettimeofday(struct __kernel_old_timeval *tv, str=
uct timezone *tz)
 static __kernel_old_time_t
 __cvdso_time_data(const struct vdso_time_data *vd, __kernel_old_time_t *time)
 {
-	const struct vdso_clock *vc =3D vd->clock_data;
+	const struct vdso_clock *vc =3D &vd->hres_coarse;
 	__kernel_old_time_t t;
=20
 #ifndef __NR_time
@@ -407,10 +423,10 @@ __cvdso_time_data(const struct vdso_time_data *vd, __ke=
rnel_old_time_t *time)
=20
 	if (vdso_is_timens_clock(vc)) {
 		vd =3D vdso_timens_data(vd);
-		vc =3D vd->clock_data;
+		vc =3D &vd->hres_coarse;
 	}
=20
-	t =3D READ_ONCE(vc[CS_HRES_COARSE].basetime[CLOCK_REALTIME].sec);
+	t =3D READ_ONCE(vc->basetime[CLOCK_REALTIME].sec);
=20
 	if (time)
 		*time =3D t;
@@ -429,14 +445,13 @@ static __always_inline
 bool __cvdso_clock_getres_common(const struct vdso_time_data *vd, clockid_t =
clock,
 				 struct __kernel_timespec *res)
 {
-	const struct vdso_clock *vc =3D vd->clock_data;
 	u32 msk;
 	u64 ns;
=20
 	if (!vdso_clockid_valid(clock))
 		return false;
=20
-	if (vdso_is_timens_clock(vc))
+	if (vdso_is_timens_clock(&vd->hres_coarse))
 		vd =3D vdso_timens_data(vd);
=20
 	/*
@@ -456,6 +471,8 @@ bool __cvdso_clock_getres_common(const struct vdso_time_d=
ata *vd, clockid_t cloc
 		ns =3D LOW_RES_NSEC;
 	} else if (msk & VDSO_AUX) {
 		ns =3D aux_clock_resolution_ns();
+	} else if (msk & vdso_alarmclock_mask(vd)) {
+		ns =3D READ_ONCE(vd->hrtimer_res);
 	} else {
 		return false;
 	}
diff --git a/tools/testing/selftests/vDSO/vdso_test_abi.c b/tools/testing/sel=
ftests/vDSO/vdso_test_abi.c
index b162a4ba9c4f..b98ede039151 100644
--- a/tools/testing/selftests/vDSO/vdso_test_abi.c
+++ b/tools/testing/selftests/vDSO/vdso_test_abi.c
@@ -126,7 +126,24 @@ static void vdso_test_clock_gettime(clockid_t clk_id)
 			       (long long)ts.tv_sec, (long long)ts.tv_nsec);
 		ksft_test_result_pass("%s %s\n", name[1],
 				      vdso_clock_name[clk_id]);
-	} else {
+		return;
+	}
+
+	switch (clk_id) {
+	case CLOCK_REALTIME_ALARM:
+	case CLOCK_BOOTTIME_ALARM:
+		/*
+		 * If no RTC device available or disabled in Kconfig
+		 * the syscall fallback returns -EINVAL.
+		 */
+		if (ret =3D=3D -EINVAL) {
+			ksft_test_result_skip("%s %s\n", name[1],
+					      vdso_clock_name[clk_id]);
+			return;
+		}
+
+		/* fallthrough; */
+	default:
 		ksft_test_result_fail("%s %s\n", name[1],
 				      vdso_clock_name[clk_id]);
 	}
@@ -261,7 +278,7 @@ static inline void vdso_test_clock(clockid_t clock_id)
 	vdso_test_clock_getres_time64(clock_id);
 }
=20
-#define VDSO_TEST_PLAN	38
+#define VDSO_TEST_PLAN	46
=20
 int main(int argc, char **argv)
 {
@@ -284,7 +301,9 @@ int main(int argc, char **argv)
 	vdso_test_gettimeofday();
=20
 	vdso_test_clock(CLOCK_REALTIME);
+	vdso_test_clock(CLOCK_REALTIME_ALARM);
 	vdso_test_clock(CLOCK_BOOTTIME);
+	vdso_test_clock(CLOCK_BOOTTIME_ALARM);
 	vdso_test_clock(CLOCK_TAI);
 	vdso_test_clock(CLOCK_REALTIME_COARSE);
 	vdso_test_clock(CLOCK_MONOTONIC);

