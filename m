Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036772;
	b=cOfenIFeQp/IK2MmUS8i9rYPPEoDV217pPgIBZZLoglP7tK/dE47DDT34JBTwX/O6zRD
	 6Wwld6b/iWCj5F8hgS4xiWArIp91y45Du8LctQcLb4BfH0mntPQzMAzGV8751+Z91Ha+O
	 3kCXu0Yk7lcGfg+uMoHT5fsROjsJhjMpbAOY9z++O1tz+YQQJbSN2+SE77KKDei2V5ufK
	 RDI8L3Bzlc8I+j7KDc59VlbbKudiLiKxD1K3S4mR5yHkyImhXg8gtS0YwYTsa12QfnbBJ
	 pJAVyiYt5bSpgWTWEAEntMqBNM1PhdJcs2DtXLwbe1oXtZwayI2qTbmMf+wR6jQaGHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036772;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qvfLZTnAM7KWKasXV3knlVGp0vzu6nnmfEJe5VtwMtA=;
	b=qJjDHdQbWQmyhCWXPR9VTtICskcQppOsYRh7LtRoi60dAHDrk+jAGrUMz19rCB0vOAzY
	 Rkxv94ADJ8Dgl0Y+eIEUW8v9fWd1+buMEDuSR9KzZGXwO8Jks/j2xpKYXvI5OsTzj8akl
	 9kL60gEsZwAaJN4Cvrxqvks+bViOazmeAh14HkamWehTvz0yge7ODxlv5uhCar+Z45AF+
	 XwyARZnyFDM/V5S5uBF6RrYOYwHWbIbuFKP8F2rFFxgELHpgFFp516I1AJUyYgJj3DfLl
	 rQXtGdWVFT+oAkAT6m+iuaAMFqMhI9W1Ms4WxPI9lUs+KSZAhxFFxoFRxTkw+6slqRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiy9A1Cz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA52A606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiy9A1Cz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFC641F000DA
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036771;
	bh=qvfLZTnAM7KWKasXV3knlVGp0vzu6nnmfEJe5VtwMtA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kiy9A1CzSppwXFT8YSrFr8Myj0vOH5lGKyXaM5cktygG4i0R/rPdrwVFkbJHZ2GUQ
	 in6DqCiwkKHusdhKpWaS9xsbEI35+gPU7sf39qiqImaWrjWjHmW3r1oCe9rwjC7uFo
	 os3/hYGWWEaK9d0XjL0aIQgxH973axyzC3Tjr2jER8Hb6e3qY7Zb5lgup2bGJbDeBx
	 ROoeXB/dANft9PpkZaUL26+D2H3MuuFuLVsZagzDyc4AIFi9Hba3ez8lyBQxiOI6Ix
	 YScAE+JQfNQefeozGLqUK3MNP42m44wLY5r6m3xKAqhPwK0f9o4UP9937h6Um0oZSP
	 7V9plcujr5vMQ==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c5c022939aso984770e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:39:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFAZRwM47i0e1Up9CefkLCBrSPCSbYbg4orFKaKSA6leGELaF1SbFiCfYtrZf3nHkSI3aTzQot4+ynEIik=@vger.kernel.org
X-Gm-Message-State: AB4q+uE33RqMA20my1xm9nq2BTwDYMspinVacl3TWBqdSoZSInSbGKgg
	15L9FnsLfAVlf1DEEiRvYf9B6oFo1sUfGfm74UJ9XxLwBqV0fQsND8aqR+Don5NrykrdFv1zGJD
	8w6zTsJi8xPXi50N75WZtkyLWlWRLjUA=
X-Received: by 2002:a05:6512:1243:b0:5c5:566d:f050 with SMTP id
 2adb3069b0e04-5c5a3d09496mr1353894e87.49.1798036770546; Wed, 23 Dec 2026
 06:39:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-arm-lazy-preempt-v1-1-b5a9b0824b59@kernel.org> <CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42rP4izMTwddA@mail.gmail.com>
In-Reply-To: <CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42rP4izMTwddA@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 23 Dec 2026 15:39:17 +0100
X-Gmail-Original-Message-ID: <CAD++jL=bqO+cvAH=kTNedOyLMGBmXs9aXXhoGOhviOg=RjKUSQ@mail.gmail.com>
X-Gm-Features: Aa3M54o_hfuz6B3noJv7CWFE84s3g71Rm-pS1lzc9V49cvJ_GKK1p5wtxR2iiOM
Message-ID: <CAD++jL=bqO+cvAH=kTNedOyLMGBmXs9aXXhoGOhviOg=RjKUSQ@mail.gmail.com>
Subject: Re: [PATCH] ARM: enable PREEMPT_LAZY
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Russell King <linux@armlinux.org.uk>, Mark Rutland <mark.rutland@arm.com>, 
	Arnd Bergmann <arnd@arndb.de>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	Linux-Renesas <linux-renesas-soc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Tue, Dec 22, 2026 at 5:21=E2=80=AFPM Geert Uytterhoeven <geert@linux-m68=
k.org> wrote:

> > Tested with Debian armhf on QEMU virt with four Cortex-A15 CPUs, in
> > both lazy and full modes: 45 futex, 21 POSIX timer and 12 nanosleep
> > checks passed, along with CPU/syscall, affinity and signal stress.
> > A temporary test module verified scheduling on lazy-only syscall
> > return requests. Single-CPU lazy-mode boot and stress also passed.
> > ARMv5 and Thumb-2 static-lazy return-path build checks passed.
>
> Cortex-A15 has the arch timer...

I tested on stuff with TWD as well (such as the U8500).

Also on Gemini (custom timer drivers/clocksource/timer-fttmr010.c)
and IXP4xx (custom timer drivers/clocksource/timer-ixp4xx.c)

Tested again on the Gemini now, and managed to enable all the
RCU tests and it worked fine.

> On R-Mobile A1 (Cortex-A9, sh-tmu instead of arch timer), the boot
> hangs at:
>
>     Running RCU Tasks wait API self tests

So the RCU self-tests.
CONFIG_PROVE_RCU=3Dy
CONFIG_TASKS_RCU=3Dy
?

This requires CONFIG_RCU_EXPERT and kernel debugging
to even get here, right.

Does this mean the system actually boots fine and works if you
don't enable expert debug options? (They should work of course,
just checking how serious this is.)

Were these RCU tests even *configurable* and *runnable*
before this patch? I.e. is it really a regression in the sense
that something that used to work is now no longer working?

> Presumably this hangs because the test is run before the sh-tmu timer
> is initialized (timestamps are still "[    0.000000]").

Yeah... I think it is safe to assume the RCU tests think they
have a clocksource when they run.

> ARCH_HAS_PREEMPT_LAZY has impact on kernel/Kconfig.preempt:
>
>     choice:
>          prompt "Preemption Model"
>         default PREEMPT_LAZY if ARCH_HAS_PREEMPT_LAZY
>         default PREEMPT_NONE
>
> and on kernel/rcu/Kconfig:
>
>     config TASKS_RCU
>         bool
>         default NEED_TASKS_RCU && PREEMPTION
>
> and on kernel/rcu/tasks.h:
>
>     #ifdef CONFIG_TASKS_RCU
>             pr_info("Running RCU Tasks wait API self tests\n");
>             tests[0].runstart =3D jiffies;
>             synchronize_rcu_tasks();
>             call_rcu_tasks(&tests[0].rh, test_rcu_tasks_callback);
>      #endif
>
> Before, I was offered:
>
>     Preemption Model
>     > 1. Voluntary Kernel Preemption (Desktop) (PREEMPT_VOLUNTARY)
>       2. Preemptible Kernel (Low-Latency Desktop) (PREEMPT)
>     choice[1-2?]:
>
> The default was PREEMPT_VOLUNTARY, and TASKS_RCU stayed disabled.
>
> After, I am offered:
>
>     Preemption Model
>       1. Preemptible Kernel (Low-Latency Desktop) (PREEMPT)
>     > 2. Scheduler controlled preemption model (PREEMPT_LAZY)
>     choice[1-2?]:
>
> The default is PREEMPT_LAZY, and TASKS_RCU becomes enabled,
> thus the RCU Tasks wait API self tests are run =3D> hang.
>
> Note that chosing PREEMPT triggers the hang before/after, as it
> enables TASKS_RCU, and thus runs the test.

I had to select the self tests manually, it sound wrong that the self
test are run constantly, maybe this is a Kconfig issue then?

> On Cortex-A9 MPCore with working global timer (e.g. R-Car H1, SH-Mobile
> AG5), everything works fine.

OK nice

> On Cortex-A9 MPCore with broken global timer (RZ/A2M), I have
> PROVE_LOCKING disabled (the bootloader cannot load kernels larger than
> 4 MiB), so NEED_TASKS_RCU is disabled, and the test is not run.
> But the ostm timer is initialized earlier than sh-tmu anyway:
>      subsys_platform_driver(sh_tmu_device_driver);
>      TIMER_OF_DECLARE(ostm, "renesas,ostm", ostm_init);

OK looks safe

> BeagleBone Black has Cortex-A8 and is not affected, as dmtimer is
> initialized early:
>      TIMER_OF_DECLARE(systimer_am33x, "ti,am335x-timer", dmtimer_systimer=
_init);

OK looks safe

> I guess sh-tmu should be switched to TIMER_OF_DECLARE(), too?

Yeah you bet it should. :D

To me the entire implementation in sh_tmu.c seems to assume that
there is another timer available.

Then there is this:

static struct platform_driver sh_tmu_device_driver =3D {
        .probe          =3D sh_tmu_probe,
        .driver         =3D {
                .name   =3D "sh_tmu",
                .of_match_table =3D of_match_ptr(sh_tmu_of_table),
                .suppress_bind_attrs =3D true,
        },
        .id_table       =3D sh_tmu_id_table,
};

subsys_platform_driver(sh_tmu_device_driver);

#ifdef CONFIG_SUPERH
sh_early_platform_init("earlytimer", &sh_tmu_device_driver);
#endif

Eh... if this is also used as the *only* timer on *ARM* systems,
why is this only early initialized for superH?

#ifdef CONFIG_ARM
TIMER_OF_DECLARE()
#endif
should do the trick I think.

> Regardless, I expect more fall-out on other SoCs lacking the arch or
> global timer...

I have just tested on Gemini and it has neither.

The real issue is lack of early timer, which is something of a bug,
because at least one timer should by definition be available early.
The affected systems should be possible to patch up like above
I think.

But I have been known to be overly enthusiastic.

I will ask an LLM to analyze the situation for a second opinion.

Yours,
Linus Walleij
