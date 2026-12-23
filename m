Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041357;
	b=VVso83F/U0cO0eZ7YtWmCnO8F26ParLecl6wyZmkrCfpht0AyEjI7N5OSOomxKA7x5Rj
	 EhXJ+sPF4UD0QpDV6h2E0fj/Pc5Nbv3wihTCKLEsw6f9W9nrNnF6bUd4bIB4ukgT1MlI9
	 C0EendfA4aFjguC1pSPygKG56s58PJjxUz2wnhjMTYTOZT60355VJsv6kF+R8I+p72L2Y
	 8GdmIHa/5wYPb0/yOoZITDCNK2EGGN3ypxNQwjG0ZLKA5lMgPWqkAjex0Ygn/5hHwMu2E
	 AjpMLXBx0wWQJcS8aYaCuSoQ9r2cb+Mr+fPnMi8DvZdg+Ww3OOJvtDsDfX1j2YFE7qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041357;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=/7P0PFvNrS13HEcnU9bkujXTYCWL/uLZSAMdm6pkAvs=;
	b=TVNKK9aHHlmZFF95sPuKTIehuXYQlL/BvgwuQpbRh7N+0F+ejqSd7FYt6yvGAUInvkWu
	 XYcA+VTAKTOV+LceprN25xa9ImKzVa6DD7pXfjLtQ9hAxphvn7O10gwv3EaQExVhYyGcr
	 mlBnpMLgOtrj+0tGrQrYbzRGaW3yspFfRkroEDqUot+MUiioyIq+LiIthce/AbO3bjk/M
	 d3syFQY+MjE3sv9yTJE56q5Y1MzbnVFjsWC/j2114vO5XvDVQS9qaKxNowQn4SmxcR/j5
	 lUpyVmrAirMsg8LAEYV4KVBcYKQidwnNTae1khPInIGpXaAevN/wyTjQJDIsd7v9MOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PgXcnZzN;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E04606A31A;
	Wed, 23 Dec 2026 15:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PgXcnZzN
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 01F741D001CC;
	Wed, 23 Dec 2026 10:55:54 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 23 Dec 2026 10:55:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798041354; x=
	1798127754; bh=/7P0PFvNrS13HEcnU9bkujXTYCWL/uLZSAMdm6pkAvs=; b=P
	gXcnZzN4+2OWzNrAErPB4CdCFF7MuaCa2v9GXBKghtEvvFZdiM6qVH70Q9B6UP5D
	kWJUzrS6lrXXAKq4R0JcVzrJL6pLzH37UM+t5nkaB44PzL1042DwAS23FeOiadTl
	oiJ6DACVShFHcx0gO4y3naOUDbQFCsxHkEluBF1Xy1Sp6+rmBeMR2Wnt72DBtpOb
	o6rgnAXWsH3oDSrN9ydkxfUckQfbajrPQ1O/ZGxhfYA0IW0vKP3fMfzsT8GBziEJ
	5GEJvNWEJ8wDfFYcpCkwcOEkSk52TeCUw3zz5xP8Mc0IrCuXxFQvb6oXTSK116YR
	6cVGVsk9jG4SLWjkZ+0sw==
X-ME-Sender: <xms:Be8ra-KfA8tt87qZIV2qQZJ63tmMP_do8T0zqw3RQ6wvq4Xt6LxivA>
    <xme:Be8raw_zFu5tdKUWkR-4jSx5Lqy9i4J4f4ARHyAL8c1xfgTAvgCRdT1Gp4FmnwYer
    ETncqbUPekFq5IF2q5q5ShO1DosBoRHbIeillNc3BiSmgxVBe0RZw>
X-ME-Proxy-Cause: dmFkZTFNpyyXLdodoRZxFmdLMx//U0g5zVNPyDowhe4XGmSt0N4l0cmA+yFBAa1MFnmaMJ
    ffYCP2izXyVgLR6VIZWLTEtQTai9xBbop2cHRgzEhnVw6isf78OGTiys5jT+eSGUp8oker
    w7f3efqIvH66tbAHnVsr4NrSyyxFB1A9aPRXVwj+4wSijxwg9tGZfQ50MePYWnptazNEvP
    WGmxbWLqZZNm1EB3MUsHHuUc5GE5069eMVJdRlflDZlIBe+dBJJabzycFqvh9KQ02NEbD1
    TRNPhBF1zc1RjRmwpeUTX/ZPEt6O2ZMBj1z0qS7Tzit99YRpbnDK3byjafQF9XDtGlT6so
    y37+zuDjYpK5pBKF6LiW9mPITUl+nmNJQ0+QaDDaXEm3nsBDATinvLnG4ecZCje+w5im3V
    Osa8jPlnU+lTMEbJMtcEU4D+wAzouiq+Rb7kUCjGrvOQvbXzZPH1qi5YdJw6Mb8N8YICD5
    h9HqmEa7szg1O7seGanCe95E1lpanFfwIk0F1pfyzouK/mFD8QGb6FGOpFSvAv9VKGUGkV
    AS7prprTy5ttNERSLG92ZcIK2qE3s2QEgW/U2QufEG0nr21w6pLBquYmHdzEolkpl+oHKP
    ZM+IZXSyQ9dTOftgUsx8Lg/cmfDC/L7PLJOKy9hHHqcyx1iJUBBTd0rSTwvg
X-ME-Proxy: <xmx:B-8ra-Otz8JNMCxWQtLHvhyqBkxIazE_VDYgzFgjGCQ5kPHb0DuHmg>
    <xmx:B-8rayKKKdg4mkEu9UvktkcJ1CB58K9Ts-y71Mlsotl2gl7bPqbyuw>
    <xmx:B-8ra2Ja2g-5tycvEvBbrMe5UwzJ4i_lWmE-NM2YKLpQ3sigxnkcvw>
    <xmx:B-8ra07YR75Exp5nK954bcLDHz5H2tAI-gyPO6NktQiyaJvqGalYPw>
    <xmx:Cu8ra2IGLMTbPChBZeS80EwRO4snLO5DXkqbNfIL6wil8OGzJ5dp4-Jm>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 6678EF800A1; Wed, 23 Dec 2026 10:55:49 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Awqfo2SuMPc7
Date: Wed, 23 Dec 2026 16:53:11 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Linus Walleij" <linusw@kernel.org>
Cc: "Russell King" <linux@armlinux.org.uk>,
 "Mark Rutland" <mark.rutland@arm.com>, "Arnd Bergmann" <arnd@arndb.de>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Linux-Renesas <linux-renesas-soc@vger.kernel.org>
Message-Id: <b6aa08ee-07a9-48cf-a096-d915f14b2701@app.fastmail.com>
In-Reply-To: 
 <CAD++jL=bqO+cvAH=kTNedOyLMGBmXs9aXXhoGOhviOg=RjKUSQ@mail.gmail.com>
References: <20261117-arm-lazy-preempt-v1-1-b5a9b0824b59@kernel.org>
 <CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42rP4izMTwddA@mail.gmail.com>
 <CAD++jL=bqO+cvAH=kTNedOyLMGBmXs9aXXhoGOhviOg=RjKUSQ@mail.gmail.com>
Subject: Re: [PATCH] ARM: enable PREEMPT_LAZY
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Linus,

On Wed, Dec 23, 2026, at 15:39, Linus Walleij wrote:
> On Tue, Dec 22, 2026 at 5:21=E2=80=AFPM Geert Uytterhoeven <geert@linu=
x-m68k.org> wrote:
>> > Tested with Debian armhf on QEMU virt with four Cortex-A15 CPUs, in
>> > both lazy and full modes: 45 futex, 21 POSIX timer and 12 nanosleep
>> > checks passed, along with CPU/syscall, affinity and signal stress.
>> > A temporary test module verified scheduling on lazy-only syscall
>> > return requests. Single-CPU lazy-mode boot and stress also passed.
>> > ARMv5 and Thumb-2 static-lazy return-path build checks passed.
>>
>> Cortex-A15 has the arch timer...
>
> I tested on stuff with TWD as well (such as the U8500).
>
> Also on Gemini (custom timer drivers/clocksource/timer-fttmr010.c)
> and IXP4xx (custom timer drivers/clocksource/timer-ixp4xx.c)
>
> Tested again on the Gemini now, and managed to enable all the
> RCU tests and it worked fine.
>
>> On R-Mobile A1 (Cortex-A9, sh-tmu instead of arch timer), the boot
>> hangs at:
>>
>>     Running RCU Tasks wait API self tests
>
> So the RCU self-tests.
> CONFIG_PROVE_RCU=3Dy
> CONFIG_TASKS_RCU=3Dy
> ?
>
> This requires CONFIG_RCU_EXPERT and kernel debugging
> to even get here, right.
>
> Does this mean the system actually boots fine and works if you
> don't enable expert debug options? (They should work of course,
> just checking how serious this is.)

No, CONFIG_RCU_EXPERT is disabled in all my ARM configs.
I do have CONFIG_EXPERT enabled in some configs, but not on R-Mobile A1.

> Were these RCU tests even *configurable* and *runnable*
> before this patch? I.e. is it really a regression in the sense
> that something that used to work is now no longer working?

The tests run if CONFIG_TASKS_RCU=3Dy, which was not set before.
But as I said below, choosing PREEMPT instead of PREEMPT_VOLUNTARY
before does enable it, runs the test, and hangs, too.

The regression is in that now both of the offered preempt options
hang the system, while before the system booted with the default
option (PREEMPT_VOLUNTARY).

>> Presumably this hangs because the test is run before the sh-tmu timer
>> is initialized (timestamps are still "[    0.000000]").
>
> Yeah... I think it is safe to assume the RCU tests think they
> have a clocksource when they run.
>
>> ARCH_HAS_PREEMPT_LAZY has impact on kernel/Kconfig.preempt:
>>
>>     choice:
>>          prompt "Preemption Model"
>>         default PREEMPT_LAZY if ARCH_HAS_PREEMPT_LAZY
>>         default PREEMPT_NONE
>>
>> and on kernel/rcu/Kconfig:
>>
>>     config TASKS_RCU
>>         bool
>>         default NEED_TASKS_RCU && PREEMPTION
>>
>> and on kernel/rcu/tasks.h:
>>
>>     #ifdef CONFIG_TASKS_RCU
>>             pr_info("Running RCU Tasks wait API self tests\n");
>>             tests[0].runstart =3D jiffies;
>>             synchronize_rcu_tasks();
>>             call_rcu_tasks(&tests[0].rh, test_rcu_tasks_callback);
>>      #endif
>>
>> Before, I was offered:
>>
>>     Preemption Model
>>     > 1. Voluntary Kernel Preemption (Desktop) (PREEMPT_VOLUNTARY)
>>       2. Preemptible Kernel (Low-Latency Desktop) (PREEMPT)
>>     choice[1-2?]:
>>
>> The default was PREEMPT_VOLUNTARY, and TASKS_RCU stayed disabled.
>>
>> After, I am offered:
>>
>>     Preemption Model
>>       1. Preemptible Kernel (Low-Latency Desktop) (PREEMPT)
>>     > 2. Scheduler controlled preemption model (PREEMPT_LAZY)
>>     choice[1-2?]:
>>
>> The default is PREEMPT_LAZY, and TASKS_RCU becomes enabled,
>> thus the RCU Tasks wait API self tests are run =3D> hang.
>>
>> Note that chosing PREEMPT triggers the hang before/after, as it
>> enables TASKS_RCU, and thus runs the test.
>
> I had to select the self tests manually, it sound wrong that the self
> test are run constantly, maybe this is a Kconfig issue then?

Apparently these tests are not optional, but come with the TASKS_RCU
feature...

>> I guess sh-tmu should be switched to TIMER_OF_DECLARE(), too?
>
> Yeah you bet it should. :D
>
> To me the entire implementation in sh_tmu.c seems to assume that
> there is another timer available.
>
> Then there is this:
>
> static struct platform_driver sh_tmu_device_driver =3D {
>         .probe          =3D sh_tmu_probe,
>         .driver         =3D {
>                 .name   =3D "sh_tmu",
>                 .of_match_table =3D of_match_ptr(sh_tmu_of_table),
>                 .suppress_bind_attrs =3D true,
>         },
>         .id_table       =3D sh_tmu_id_table,
> };
>
> subsys_platform_driver(sh_tmu_device_driver);
>
> #ifdef CONFIG_SUPERH
> sh_early_platform_init("earlytimer", &sh_tmu_device_driver);
> #endif
>
> Eh... if this is also used as the *only* timer on *ARM* systems,
> why is this only early initialized for superH?

subsys_platform_driver() is rather early, but no longer sufficient ;-)

> #ifdef CONFIG_ARM
> TIMER_OF_DECLARE()
> #endif
> should do the trick I think.

I'll look into align sh_tmu with ostm, which already combines early
and platform device probing, after the holidays...

>> Regardless, I expect more fall-out on other SoCs lacking the arch or
>> global timer...
>
> I have just tested on Gemini and it has neither.
>
> The real issue is lack of early timer, which is something of a bug,
> because at least one timer should by definition be available early.
> The affected systems should be possible to patch up like above
> I think.

Until now, these systems could do without an earlier timer as long as
they set preset_lpj, and thus delay loop calculation is skipped:

    Calibrating delay loop (skipped) preset value.. 1600.00 BogoMIPS (lp=
j=3D8000000)

preset_lpj is set from shmobile_init_delay() on all Renesas SoCs
that lack an arch or global timer.

> But I have been known to be overly enthusiastic.

No worries, the devil is in the details, as usual ;-)

> I will ask an LLM to analyze the situation for a second opinion.

Thanks!

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m=
68k.org

In personal conversations with technical people, I call myself a hacker.=
 But
when I'm talking to journalists I just say "programmer" or something lik=
e that.
                                                            -- Linus Tor=
valds
