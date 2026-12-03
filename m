Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321864;
	b=q9W5/01bVdL6bHmacvPKfEhkmZPl+3mnYoeOivq6q1/gDjF7cCWV6dbDcXr/20BDmcqg
	 C0ERHU/rPcw7n7jajk26z6d9jMyMY3wFA5w9RMmTlVE9Dh1QnPH3nLcw9+M+AhP4cTh6P
	 IcgYBsuAeMq8D7mXV2MtH76Mz/oqKHC22Ey4Gkplk008GiqIdAblsU6EzTMms++d8Wr2x
	 6DQqCSVX5UsRVltbrK9wV97u/ON7F7r4ev4AmYJ1IPHEgph28HgJIrM855Ggc79umJnR3
	 kBN5ywfPDsYTG4zHjsUeWIjcHh+PyTKvXJVPUdpdsbz5TDVmx0ndqe6+y43JYs+Z3Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KD0bR8F05Sy5rUZpxe2eCR86JS1O0/STzVAiKDuJmJc=;
	b=i368mO0LOpeg2ICvcRviGGu/wSWUgByhnh+2fMKkZIbHrzGig3zqjZZPZCKRSuhGsv0O
	 iFFVznuTK4Y3dYaQ7jibjseI53ERz2fGuXj02AcNHDyzVNq93D8YnbLqoCNmmW5ubT9Ar
	 dWn6Se6ldoy7xtTxuQiA8UKKAWAaJjFfOIa/Oao9VCBjm7Tt7EL98ooDu+2N1uRnyK2eD
	 c6u54OTR8AYDh7j59FfHJUJrSgf7Iq30t9eXSU/qdFYkjdEf81s3vlDXdGQI/YvXx3xzi
	 z9EeDEVBfEqU6ZnbzXQTmyovzmC0Pc+BlrSRzn59XOsNJ6zRKtcL45R3VNIgURjobHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UXQ3v/a6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866EF606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 866EF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UXQ3v/a6
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso25323666b.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:17:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321863; cv=none;
        d=google.com; s=arc-20260327;
        b=lraG7icjwCDZ6Qr75c2xD2jhRUzZg1ZwFv8GnEebRcOup9/RNnJ4Cus52rkPSQcYjM
         MfZykS6JBrbaRO7W3iWUUnKvT4QLj8f/6PUjJcvdiPncRySifW0y7bmJRPaet80wFeFg
         5qGy/mHLBLmLrwax2CammDfNem3TTxzZr7qpRi2S5lI4p9jTYJcdptMouhv1ndyddlyW
         eNMnDzWeZLJjedQXYYWabuX0baFXg0VmAfnypCGb+Ly5al/keOPBLcfpbNHQHXYThTeD
         rnMrJ4bixZeRpoed/xAZgpcNeF6UtJklsuYtU2jPc4K2Yw1oRP1DYVrBjPQgYK8iD9hP
         32vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KD0bR8F05Sy5rUZpxe2eCR86JS1O0/STzVAiKDuJmJc=;
        fh=9emsPGnH2zKb0SqjQI1KLLU1sBRaYQMmqt3aTAB73ls=;
        b=NEEyx9gL2aDgfhhVCk3j5/EL3zGODoi5IeZoDifHupIRcjZwjIHsOk+AsDto/r36fL
         GT5DJyO/vtm0bay6TELWtetSdxEx80qTtk8b89psTGOo8vbC86WnYWZQX7u/1iDHVFlg
         U2NgUSV4tJ5BdgmGlRbn0wG7ly3/3YjQ98E/oTQ6DmQAf6Yjy4ReA4EijNTqMv/aIyU4
         phKNb4vwvU41z915QLjJ31cV7I70rFW78AxImArFLxgQ0hqI2UawrsIufokTYYMUko5K
         vgvYIPU+xae3XYzwucvyULPGWkEKHfNwcQ2+N4nRGovIG3OhBd2esB2ne2EBBlu6hi7Z
         JmEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321863; x=1796926663; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KD0bR8F05Sy5rUZpxe2eCR86JS1O0/STzVAiKDuJmJc=;
        b=UXQ3v/a6Bn576G29w9at+nKQgNa35UoX+opVxfaZSOQxYoV0fcyy3SNl7kCUqe4JG4
         HIuUZg/G5bf8FlnGaLYuWYHIGT7y+ogljPaLqSgIVej4RepyXZCjUkPQCcDJvmbxxoM6
         iYNt0kVxmHi9Yb+z5KWrzaUGdwekAf+YrD/D7Q4uVyKBxx3YLlaflJQRXglpk7a5fhAe
         wDmQa+5LsWrvjzd8GoaQIazvEob47KsVkuB+GGlo0XyhDE0aMajDeJkjZs9LPmK8aDZQ
         cLxV763uPP5X2p36J8GoYFhA7ellmrQenbZ8A5wtTIQgMXp2rz8Ro9CxrO3uAKmRGNH3
         lBuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321863; x=1796926663;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KD0bR8F05Sy5rUZpxe2eCR86JS1O0/STzVAiKDuJmJc=;
        b=Rs0LqNgp79DDzfAFpyN5aQINw48kaWBYGBEZRLq25O3Y0sR6fGedDk3WWdj7GO/xUf
         e6dt5mvfmsjxjQMFAQCp9vULLQIzKi+q7AMplGoDGRyc5yfXRmcleBn/WaFYqAQKdLRj
         o1Hs3qfWodm8ZICflXyVPHL6EUxZuajSSWuzcg/0ZRWWX7NHz1El9K7gu5c3tubQ26G2
         yjSql/2TgR9t47Wb6r3cYJbfVC2vPV7ishiz9mrvCXWJNkCczq9M6Ha76U3AVoJUhpR1
         l6G7wBo7vvGzce+zVmCqKsqA9jGduU8x+2Ukti12TP4zo7S3cTyxO78TnOanMSWClsRp
         fdAA==
X-Forwarded-Encrypted: i=1; AL+hErE7LIPQTzXaxoBJwa1ON9agyjjVDAxZl3wKZF8YW1lCHOtfROZp/MyGEl46xetEz3gkgAVuRaPsc64lQ4k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JRHjRR7wl7b0KFtdZGJj0iPKqwuwcsZJuUKRWxzICReMgliki
	DPihruqFXv3oDCLWXl7LQ9rlQeH2wv3JOaNvir5NFRVj36j3HUD8FjrlKGWGrV7gXF0Onr33/dE
	5gGEi7zFvbhEWknvgYTXmgHRbPqzAtn4=
X-Gm-Gg: AZFdTZfcDGRr119sU26uR8haM2Qu4wF0C3W7JRoGrkfFWL/XkZ2w5LTA4O4FO35JPox
	rHVky8ifGoOabjs8fdH0/CU35c5lJ7aHes8/dLtT5ZWC1wKUQbOBubRI4021IXDNOf41ilwSLSQ
	jvpP/MImIuJ6tI6Zrqb6lT9v0EzCNbEQ/7hlOuop56gARvLNohMISEZiGyx401gMepws9TvNTNY
	y7FaIBEzLD9uRK5j4KD9CVjgbvj2xtnuwwm24CbA775gyKyFn0yCVcPTIA/5nsBnKVVZ3dYLmO4
	LxKlmMDrz/gv6FApQN8Kspbwdv5gbk+CQKf0ysJMt4VYPAUrIhAIYDSJbA7L2lixLyah8NBNh0i
	sWKr55ToEHuowvFltjTdQnhI2KeMLRV7BcDlcXQ==
X-Received: by 2002:a17:907:9348:b0:c52:5c23:4840 with SMTP id
 a640c23a62f3a-c525c23487bmr18475666b.49.1796321862483; Thu, 03 Dec 2026
 10:17:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128095254.358131-1-william@wkennington.com>
In-Reply-To: <20261128095254.358131-1-william@wkennington.com>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Thu, 3 Dec 2026 20:17:31 +0200
X-Gm-Features: Aa3M54rLo2BUUgIUcJ9seSnotvrdG6rXyFTxxCyrBiKQGH5S_ctVLu8u3RNe8yQ
Message-ID: <CAP6Zq1hd+6c+Nvn6jO25G+oarp=b0PFApcJi+fT3iLzWUVTiUg@mail.gmail.com>
Subject: Re: [PATCH v3] ARM: npcm: Add CPU hotplug callbacks for kexec support
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>, 
	Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi William,

Sorry for the late reply, and thanks for updating the patch.
What workflow are you looking to enable with kexec on NPCM7xx? It
would help to understand where a normal reboot isn't sufficient.
Have you tested repeated CPU1 offline/online cycles and a kexec into a
second kernel that successfully brings CPU1 online?

Thanks,

Tomer

On Sat, 28 Nov 2026 at 11:52, William A. Kennington III
<william@wkennington.com> wrote:
>
> kexec_load() fails with -EINVAL on NPCM7xx because the platform does not
> provide the CPU hotplug callbacks that machine_kexec_prepare() requires
> on SMP systems. Add them.
>
> The NPCM7xx cannot reset or power down a single core, so hand an offlined
> core back to the boot ROM instead of leaving it in a WFI loop in kernel
> text. The dying core switches to a static stack, takes the identity
> mapping, disables caches and branch prediction, flushes L1, leaves
> coherency, turns the MMU off and jumps to the reset vector in the ROM.
> The ROM then parks it as it does after a real reset, overwriting SCRPAD
> and waiting in WFE for npcm7xx_smp_boot_secondary(). The core can
> therefore be brought back online, and it no longer executes from RAM that
> a kexec'd kernel is free to overwrite.
>
> cpu_kill() waits for the ROM to overwrite the kernel entry point left in
> SCRPAD before reporting the core dead.
>
> Map the GCR once in smp_prepare_cpus() since it is now also needed after
> init.
>
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
> Changes in v3:
> - Park offlined secondary cores back in the boot ROM reset vector instead of a
>   WFI loop in kernel text so cores can be re-onlined and do not execute from
>   RAM across kexec.
> - Poll GCR SCRPAD in cpu_kill() until the ROM overwrites the kernel entry
>   point, and map GCR once in smp_prepare_cpus().
> - Drop Tomer's Reviewed-by due to the implementation rewrite.
> - Link to v2: https://lore.kernel.org/r/20231102101009.15104-1-william@wkennington.com
>
> Changes in v2:
> - Fix NPCM7xx/NPCN8xx typo in the commit message.
>
>  arch/arm/mach-npcm/headsmp.S |  38 ++++++++++++
>  arch/arm/mach-npcm/platsmp.c | 109 ++++++++++++++++++++++++++++-------
>  2 files changed, 127 insertions(+), 20 deletions(-)
>
> diff --git a/arch/arm/mach-npcm/headsmp.S b/arch/arm/mach-npcm/headsmp.S
> index 84d2b6daaf0b..1718b70b7e1d 100644
> --- a/arch/arm/mach-npcm/headsmp.S
> +++ b/arch/arm/mach-npcm/headsmp.S
> @@ -5,6 +5,7 @@
>  #include <linux/linkage.h>
>  #include <linux/init.h>
>  #include <asm/assembler.h>
> +#include <asm/cp15.h>
>
>  .arch armv7-a
>
> @@ -17,3 +18,40 @@ ENTRY(npcm7xx_secondary_startup)
>
>         b       secondary_startup
>  ENDPROC(npcm7xx_secondary_startup)
> +
> +#ifdef CONFIG_HOTPLUG_CPU
> +/*
> + * void npcm7xx_cpu_park(unsigned long phys_reset, unsigned long rom_addr)
> + *
> + * Exit cache coherency and jump back to the boot ROM reset vector via
> + * cpu_reset() in the identity mapping.  Must be called after
> + * setup_mm_for_reboot() with IRQs and FIQs disabled, and must not access
> + * memory or the stack once SCTLR.C is cleared.
> + */
> +ENTRY(npcm7xx_cpu_park)
> +       mov     r7, r0
> +       mov     r8, r1
> +
> +       mrc     p15, 0, r0, c1, c0, 0
> +       bic     r0, r0, #(CR_I | CR_Z)
> +       bic     r0, r0, #(CR_C | CR_A)
> +       mcr     p15, 0, r0, c1, c0, 0
> +       isb
> +
> +       bl      v7_flush_dcache_louis
> +
> +       mrc     p15, 0, r0, c1, c0, 1
> +       bic     r0, r0, #(1 << 6)               @ clear ACTLR.SMP
> +       mcr     p15, 0, r0, c1, c0, 1
> +
> +       mov     r0, #0
> +       mcr     p15, 0, r0, c7, c5, 0           @ ICIALLU
> +       mcr     p15, 0, r0, c7, c5, 6           @ BPIALL
> +       dsb
> +       isb
> +
> +       mov     r0, r8
> +       mov     r1, #0
> +       bx      r7
> +ENDPROC(npcm7xx_cpu_park)
> +#endif
> diff --git a/arch/arm/mach-npcm/platsmp.c b/arch/arm/mach-npcm/platsmp.c
> index 4c1fc9983746..6055d44075ac 100644
> --- a/arch/arm/mach-npcm/platsmp.c
> +++ b/arch/arm/mach-npcm/platsmp.c
> @@ -7,37 +7,35 @@
>  #include <linux/delay.h>
>  #include <linux/smp.h>
>  #include <linux/io.h>
> +#include <linux/iopoll.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
>  #include <asm/cacheflush.h>
> +#include <asm/idmap.h>
> +#include <asm/irqflags.h>
> +#include <asm/proc-fns.h>
>  #include <asm/smp.h>
>  #include <asm/smp_plat.h>
>  #include <asm/smp_scu.h>
>
>  #define NPCM7XX_SCRPAD_REG 0x13c
>
> +/* The boot ROM is mapped at the high vectors and holds the reset vector. */
> +#define NPCM7XX_ROM_RESET_VECTOR 0xffff0000
> +
>  extern void npcm7xx_secondary_startup(void);
> +#ifdef CONFIG_HOTPLUG_CPU
> +extern void __noreturn npcm7xx_cpu_park(unsigned long phys_reset,
> +                                       unsigned long rom_addr);
> +#endif
> +
> +static void __iomem *gcr_base;
>
>  static int npcm7xx_smp_boot_secondary(unsigned int cpu,
>                                       struct task_struct *idle)
>  {
> -       struct device_node *gcr_np;
> -       void __iomem *gcr_base;
> -       int ret = 0;
> -
> -       gcr_np = of_find_compatible_node(NULL, NULL, "nuvoton,npcm750-gcr");
> -       if (!gcr_np) {
> -               pr_err("no gcr device node\n");
> -               ret = -ENODEV;
> -               goto out;
> -       }
> -       gcr_base = of_iomap(gcr_np, 0);
> -       of_node_put(gcr_np);
> -       if (!gcr_base) {
> -               pr_err("could not iomap gcr");
> -               ret = -ENOMEM;
> -               goto out;
> -       }
> +       if (!gcr_base)
> +               return -ENODEV;
>
>         /* give boot ROM kernel start address. */
>         iowrite32(__pa_symbol(npcm7xx_secondary_startup), gcr_base +
> @@ -45,13 +43,12 @@ static int npcm7xx_smp_boot_secondary(unsigned int cpu,
>         /* make sure the previous write is seen by all observers. */
>         dsb_sev();
>
> -       iounmap(gcr_base);
> -out:
> -       return ret;
> +       return 0;
>  }
>
>  static void __init npcm7xx_smp_prepare_cpus(unsigned int max_cpus)
>  {
> +       struct device_node *gcr_np;
>         struct device_node *scu_np;
>         void __iomem *scu_base;
>
> @@ -70,11 +67,83 @@ static void __init npcm7xx_smp_prepare_cpus(unsigned int max_cpus)
>         scu_enable(scu_base);
>
>         iounmap(scu_base);
> +
> +       gcr_np = of_find_compatible_node(NULL, NULL, "nuvoton,npcm750-gcr");
> +       if (!gcr_np) {
> +               pr_err("no gcr device node\n");
> +               return;
> +       }
> +       gcr_base = of_iomap(gcr_np, 0);
> +       of_node_put(gcr_np);
> +       if (!gcr_base)
> +               pr_err("could not iomap gcr\n");
> +}
> +
> +#ifdef CONFIG_HOTPLUG_CPU
> +/*
> + * The dying CPU moves to this stack before it takes the identity mapping,
> + * because its vmapped idle stack is not guaranteed to be mapped there. One
> + * stack is enough: CPU hotplug is serialised and npcm7xx_cpu_kill() waits
> + * for the CPU to leave the kernel.
> + */
> +static u64 npcm7xx_cpu_die_stack[64];
> +
> +/*
> + * The SoC cannot reset or power down a single core, so hand the core back
> + * to the boot ROM instead. Entered through the reset vector with the MMU
> + * and caches off, the ROM parks a secondary core the same way it does
> + * after a real reset: it overwrites SCRPAD and waits in WFE for
> + * npcm7xx_smp_boot_secondary(). The core no longer executes from RAM.
> + */
> +static void __noreturn npcm7xx_cpu_reset(void)
> +{
> +       unsigned long phys_reset = virt_to_idmap(cpu_reset);
> +
> +       setup_mm_for_reboot();
> +       npcm7xx_cpu_park(phys_reset, NPCM7XX_ROM_RESET_VECTOR);
> +}
> +
> +static void npcm7xx_cpu_die(unsigned int cpu)
> +{
> +       u64 *stack = npcm7xx_cpu_die_stack +
> +                    ARRAY_SIZE(npcm7xx_cpu_die_stack);
> +
> +       local_fiq_disable();
> +
> +       asm volatile("mov\tsp, %0\n\t"
> +                    "mov\tfp, #0\n\t"
> +                    "bx\t%1"
> +                    :
> +                    : "r" (stack), "r" (npcm7xx_cpu_reset)
> +                    : "memory");
> +
> +       unreachable();
> +}
> +
> +static int npcm7xx_cpu_kill(unsigned int cpu)
> +{
> +       u32 val;
> +
> +       if (!gcr_base)
> +               return 0;
> +
> +       /*
> +        * The boot ROM overwrites the kernel entry point left in SCRPAD once
> +        * the core is parked, so wait for that before declaring it dead.
> +        */
> +       return !readl_poll_timeout(gcr_base + NPCM7XX_SCRPAD_REG, val,
> +                                  val != __pa_symbol(npcm7xx_secondary_startup),
> +                                  100, 100 * USEC_PER_MSEC);
>  }
> +#endif
>
>  static struct smp_operations npcm7xx_smp_ops __initdata = {
>         .smp_prepare_cpus = npcm7xx_smp_prepare_cpus,
>         .smp_boot_secondary = npcm7xx_smp_boot_secondary,
> +#ifdef CONFIG_HOTPLUG_CPU
> +       .cpu_die = npcm7xx_cpu_die,
> +       .cpu_kill = npcm7xx_cpu_kill,
> +#endif
>  };
>
>  CPU_METHOD_OF_DECLARE(npcm7xx_smp, "nuvoton,npcm750-smp", &npcm7xx_smp_ops);
