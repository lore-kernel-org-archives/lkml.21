Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956460;
	b=fY+dxndvrey5uz8KGzx7HITNSl/e1MiZ2g0wN6dBJPcms+yMxssRpZcDkN0aq/8bANzy
	 I/5jr9WjhdNYLTETdJDX6MTFbxKDghuybusUixn7Ab5epbkm8SEKj2qQUggYfIhegQxjK
	 6BJr2DX+peIqtEmFsP8wsXS+UJAZsIh4aQqF2a/QrqMlz0HXy1u8ErLNcbNKtLBFOoz4J
	 l+UmgOhcj159yOOGESYfX1G8SvqR8Lr4sYamfRSGoDe0JS3kE1Yxv6ORpFvUfe61TvcJq
	 9xC6YflPHCEetSDVwC9gJBheoGq8awKUQwBSrlnEQyCEgcDKrcOlBPiLmN0RIri3lwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956460;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=4dsI3klslqR8cW0Adav/1tXtP+/9iUv29nfIBUDoowY=;
	b=DmHjPTG0emWkAvV2o5iCtYb/VuZBEX7fSyZtAm+EYCjJiB4+ugZiYZA3k0jLYxLRpW27
	 OlgrRG3IX+tiLWytcKy45iHfbxnb2d+ZMbwoiNhM8Up7wGUA64GuHt1Rw1czY9SUL8qv4
	 ZzicqzIywgiqUJibBnjlMEOwxNVqg7Ud+v8a+xrFDWiMLlwhdGXhkS3oB+8gs4voGDz3k
	 U0A058xP9KtmJBCf85bRp7TERcb40m9A9Mdc4bG3dLdOpPzB57fKwLPuetV3V9I1Aicyd
	 oQXSHtp18OP/Z7tK7uy0ck3KaRvmF2vU79Et5UhkGhQrJX8L055NYL0S8XOq8Wf5phw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABA3606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ABA3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7dd7673d449so406078137.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:21:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956459; x=1798561259;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4dsI3klslqR8cW0Adav/1tXtP+/9iUv29nfIBUDoowY=;
        b=f19HRTFn/H0pPP4R2QuWXkmwk3G7FF3c+RxVGH3Zw1MTR2c5BvWgyk3Oi/pJOBYnnw
         uwtkxXUloOWTuCA2ER4JbZb5LdkWW7URXgpSUPyLXxQLlhrclU1t2mPd3Q8CzxFZgGYy
         E2a85VstkzMS3U/cildRDQxhNt2xvzht2P4u1cBapxBQkQ+N4oytWDoU5j44537Q3geD
         hORwQrJgn/8I9v5WJbHxYTy02v2aVjQVG64uewkxXB+NZTVurBH7wd7Am9vv65/I/W3U
         5odKjzBBGPapK6rJxW1xAFgkJV07snwJ4PCtrzdz6AXe+aLG9mTR2wTKtB/fVv1J602P
         7X1A==
X-Forwarded-Encrypted: i=1; AL+hErHV9GwC/397aPFZla4OiiJhBOccmkcH5hf8dONcLXQn2N5p6heC04Ri2E3NvlGoSQqLvurXHG3D4JsLDqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7BLvcppGuyeZi/McPOzks0xogwynoVufEMuBB/kalxZV8b4p5
	GhK8HjRFM8rljYmaF398FyHKRG3dmIlh3fg2SxZNVxwRpcTkYLZrTfRgRwNiTk0K
X-Gm-Gg: AZFdTZf6jl4JGAt/aBhvcVRE5gw1QAT9DjLVWI9yK09co54eMvuieck4IJtt3VEqDpD
	2f++bVDlGrcEO/vZfWa4MFsyxgfySuh6QrZf2kJ9A/txLuxUQ7JQDNLur07h0Dl0JOA7azLxR+L
	wMTMmPjERfqSloSkT7PMwv5wNWZlgVr0LMefyALXpGltjYGIttfXMPUFuCCqIqVOIbwkQGyiIER
	GAKLIZw9NlzoPVstqjRwBnPKSU1tkc2pJP/iUDK6xa7kFvC03Vn1djoImeB4oYK6s7qea3pIGJq
	5GuWcea/zOxQHRpLKmAF5/Dmz2qzEPJbgr2f7VSkVi+KC0yuKv35J6+OjPgplLWyvG70eNMlWOS
	7Glw+f15Ig+LLKhwDWg0z0JUOTVUwzEr6Ihs+6C/f2/cA9ipNoXGhuZ8wPuxpcHRzfQtiZuOO15
	j9axcjLq5HphmS06WioSJVYQgH1Vv88P1iIV8eQbZ4oQt390SH4rhASCabKtuezUZq7KsXkx+xn
	pJ9vkWjurWnW1oGJlqXFCA+vIPEmp8eua4R4MSeeboni2jnRovpbFOOMMLXykg1bCS5dIUDoN09
	LBxgignt6/GCTPAb0PvRJbLD+sKPWAfMsQTD9JRtyZUM7eS4pg7DtZTzKFyWGJL7UxeLnn7oEQL
	90bPmqgY6l2Y7
X-Received: by 2002:a05:6102:2929:b0:7dd:bd76:ae46 with SMTP id ada2fe7eead31-7ddbfeb210fmr1166068137.4.1797956459033;
        Tue, 22 Dec 2026 08:20:59 -0800 (PST)
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com. [209.85.222.43])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9029149sm3143025e0c.8.2026.12.22.08.20.57
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:20:58 -0800 (PST)
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-9a36679832cso390569241.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:20:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGDqcxcs7JT2XqxkCxCcindPZKyNxDOJm7YXzHANzXQjARhGje1L0OTjrGFc+bje/gjEGfY9bbfJ9RQYU=@vger.kernel.org
X-Received: by 2002:a05:6102:4190:b0:7db:2e75:9dd6 with SMTP id
 ada2fe7eead31-7ddc0057e3bmr1071405137.17.1797956457686; Tue, 22 Dec 2026
 08:20:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-arm-lazy-preempt-v1-1-b5a9b0824b59@kernel.org>
In-Reply-To: <20261117-arm-lazy-preempt-v1-1-b5a9b0824b59@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 22 Dec 2026 17:20:46 +0100
X-Gmail-Original-Message-ID: <CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42rP4izMTwddA@mail.gmail.com>
X-Gm-Features: Aa3M54o929TUpUOd7SyosxxXQbdMtCgc5-CfzaRQ4XQQ1lAyiXZNkY9FKOym_qE
Message-ID: <CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42rP4izMTwddA@mail.gmail.com>
Subject: Re: [PATCH] ARM: enable PREEMPT_LAZY
To: Linus Walleij <linusw@kernel.org>
Cc: Russell King <linux@armlinux.org.uk>, Mark Rutland <mark.rutland@arm.com>, 
	Arnd Bergmann <arnd@arndb.de>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	Linux-Renesas <linux-renesas-soc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

On Tue, 17 Nov 2026 at 09:21, Linus Walleij <linusw@kernel.org> wrote:
> Add lazy preemption support following commit c8597e2dd8b6 ("arm64:
> enable PREEMPT_LAZY"). Define TIF_NEED_RESCHED_LAZY in the low flag
> bits inspected by the assembly return-to-user paths, include it in
> _TIF_WORK_MASK, and handle it in do_work_pending() by calling schedule().
>
> Keep kernel-mode IRQ return preemption restricted to TIF_NEED_RESCHED,
> so lazy requests can defer preemption until return to userspace or
> escalation by the scheduler tick.
>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Thanks for your patch, which is now commit f5b2b08e715764c0 ("ARM:
9529/1: enable PREEMPT_LAZY") in arm/for-next.

> Tested with Debian armhf on QEMU virt with four Cortex-A15 CPUs, in
> both lazy and full modes: 45 futex, 21 POSIX timer and 12 nanosleep
> checks passed, along with CPU/syscall, affinity and signal stress.
> A temporary test module verified scheduling on lazy-only syscall
> return requests. Single-CPU lazy-mode boot and stress also passed.
> ARMv5 and Thumb-2 static-lazy return-path build checks passed.

Cortex-A15 has the arch timer...

> --- a/arch/arm/Kconfig
> +++ b/arch/arm/Kconfig
> @@ -21,6 +21,7 @@ config ARM
>         select ARCH_HAS_KCOV
>         select ARCH_HAS_MEMBARRIER_SYNC_CORE
>         select ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> +       select ARCH_HAS_PREEMPT_LAZY
>         select ARCH_HAS_PTE_SPECIAL if ARM_LPAE
>         select ARCH_HAS_SETUP_DMA_OPS
>         select ARCH_HAS_SET_MEMORY

On R-Mobile A1 (Cortex-A9, sh-tmu instead of arch timer), the boot
hangs at:

    Running RCU Tasks wait API self tests

Presumably this hangs because the test is run before the sh-tmu timer
is initialized (timestamps are still "[    0.000000]").

ARCH_HAS_PREEMPT_LAZY has impact on kernel/Kconfig.preempt:

    choice:
         prompt "Preemption Model"
        default PREEMPT_LAZY if ARCH_HAS_PREEMPT_LAZY
        default PREEMPT_NONE

and on kernel/rcu/Kconfig:

    config TASKS_RCU
        bool
        default NEED_TASKS_RCU && PREEMPTION

and on kernel/rcu/tasks.h:

    #ifdef CONFIG_TASKS_RCU
            pr_info("Running RCU Tasks wait API self tests\n");
            tests[0].runstart = jiffies;
            synchronize_rcu_tasks();
            call_rcu_tasks(&tests[0].rh, test_rcu_tasks_callback);
     #endif

Before, I was offered:

    Preemption Model
    > 1. Voluntary Kernel Preemption (Desktop) (PREEMPT_VOLUNTARY)
      2. Preemptible Kernel (Low-Latency Desktop) (PREEMPT)
    choice[1-2?]:

The default was PREEMPT_VOLUNTARY, and TASKS_RCU stayed disabled.

After, I am offered:

    Preemption Model
      1. Preemptible Kernel (Low-Latency Desktop) (PREEMPT)
    > 2. Scheduler controlled preemption model (PREEMPT_LAZY)
    choice[1-2?]:

The default is PREEMPT_LAZY, and TASKS_RCU becomes enabled,
thus the RCU Tasks wait API self tests are run => hang.

Note that chosing PREEMPT triggers the hang before/after, as it
enables TASKS_RCU, and thus runs the test.

On Cortex-A9 MPCore with working global timer (e.g. R-Car H1, SH-Mobile
AG5), everything works fine.

On Cortex-A9 MPCore with broken global timer (RZ/A2M), I have
PROVE_LOCKING disabled (the bootloader cannot load kernels larger than
4 MiB), so NEED_TASKS_RCU is disabled, and the test is not run.
But the ostm timer is initialized earlier than sh-tmu anyway:
     subsys_platform_driver(sh_tmu_device_driver);
     TIMER_OF_DECLARE(ostm, "renesas,ostm", ostm_init);

BeagleBone Black has Cortex-A8 and is not affected, as dmtimer is
initialized early:
     TIMER_OF_DECLARE(systimer_am33x, "ti,am335x-timer", dmtimer_systimer_init);

I guess sh-tmu should be switched to TIMER_OF_DECLARE(), too?

Regardless, I expect more fall-out on other SoCs lacking the arch or
global timer...

Thanks for your comments!

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
