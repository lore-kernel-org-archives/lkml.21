Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234567;
	b=L2bNKonAA7Wcf/IzlPLA6VFFTwmef/BmyYk/sdQk72uzmT4AH0Wpw6w32i4A+cmXkOA3
	 FVouSoSqlQQY5D4im24Jh+jewzjS2AVRrjlVzdgT0AQQt6B2cbtRO6oVGoGcUhw6+N7Kl
	 2/y4i3ZCoKf3SYRGIHlqsm7mghvUvdjI+kyxhNOKzRtXkkKuPGQ3TJGb5AAY5dUIf5/uR
	 ABNiQ21NO69tZzor9aEKjKobdColQY+hDMrS35U0urH/q1ox1VBkvxcjTsGLX6DV2K1bn
	 lcDILhiIuIdF6uxaoiRCpfGg2cG6NOw6gJUzNIaNaQvzzlb5kvFM6qqBHj8/zT46lHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l7dtPT2IkqVmP5iL2kaRb7se79e/CihseKajt8/oXSo=;
	b=cuGF4V3QjrwJtVJ0PHxRMHhaNZMsdBdHAV1X0NAyWxaB3cLYF3Q7J694B37YnvR9/oOV
	 tNLOWBQhH3p1MBZdKFA4iqErqkMxk0hnhMowN96QrPOzaRRSVwpkjZU2xmASiL2OUYmEl
	 +nsFNk6SsKrPnmcWhCwDJ+D//L0MIag1NX5fiauK3tjRvR02E5Mr/GqOGj8h7w+ACy16C
	 EV6WY1W+hLjlGmPgbkGu7N7PdsVKgIhAxDyEqPyrGPDEh2cJuxf1Qk8ooZbuiy4/XHeWd
	 cy99XI3kw7AjhjibX+feDRmDDbWcCiMdBw9AgBz9+hFavJSPHnYdPja2TvG0El0ikLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+L0g7Un;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB83E606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB83E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+L0g7Un
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55d67e5a29so442021866b.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:49:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797234565; cv=none;
        d=google.com; s=arc-20260327;
        b=qtLcXN05o70DyMB+u3NWCUQgI+trG7Ki06joy8P7larBf/XMFaBut5eN+qfct42pN6
         xdMLoJaJ99enlL4LIl9AUkISnnd17AUk5yi+P6USo3mDHuhuLS0kF2j5yG4pANoWmNlD
         3Xs24bNB4IF64jDM+Z35+TZiMyMvqniPN3NDqEoePCS/Krr0G2TkhuEmR5DHEcsyLbK9
         S5L065yMZtw/UYdMtvC+1LNE3Q5HeYIPHffiMYdw2XTve/+xPwTkeFGY0NTn/UvUyfZg
         PexBv9R8+TgjynjG9MqIrEcOsSNTU7GNSPDYBe5p0IT2f3g1eXZt5t3Wkhycn1Lkufn1
         bgdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l7dtPT2IkqVmP5iL2kaRb7se79e/CihseKajt8/oXSo=;
        fh=+H8hsjRYGCjfpRGTJNZHN7JumaM21kPxe1N+mzfEKOM=;
        b=MWj17Wg/J5AoIn+uRtawnUqKlV30qSxS0WCMvtSLbaKP8zQCvpg+BJogm1RRUE0ZQ9
         oa2XgwoY1GJXK26WI9Mdx9Ewyh6j96R6gNk2FpvXaQVCHPnUm56XOljcc60EWSIvX56o
         FU/XPs+TguiiwkcG/rgh3tSacB2zI7hD/TLCUEfry5XbSehUCkHNzjzsDlqevpAgCqBE
         2/mKoXlqf4OocJJldubMt8KE/aD5CuPehtbnw6KGopR/3hmwMjiMngqGR4LdKlSU2AXx
         552zTi8u46YyyTdRwJCp53b7ef7s5b+LWI2XJDmKCBPweCN6ZrXTC8mTVCNQU6Hr29+a
         WO/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234565; x=1797839365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l7dtPT2IkqVmP5iL2kaRb7se79e/CihseKajt8/oXSo=;
        b=s+L0g7UnpzTi4z7c1q6WtSMSoFFOe65Cp6f9k6ZmN7bxWsumnKUGaFf1fZhEkVtshV
         ggbFmHd9Y75aDvO3/zmbQmJs3niQYbpf8QAqyPu9JXsX8hjTQoe/mZAM4L34GI6Ad+/5
         3+xLqzh28k3gaEX4LL3F7kPT62qWs6M9odWJOpJR5gEBMkenainaI2ApEB+rt0f55iy3
         EYciGATfsAAQiB9oVEs0qaGWk1JwwF95bUOQ+vyfZn9MnXVORGigj/PwFrNVUhV5JiYf
         frtDrlEedqbs6XjaeR8CRaAskFqZTgz+QygrGnCnSIqWXyzdVQkWNdL7nusei/Uxsm6F
         tSOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234565; x=1797839365;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l7dtPT2IkqVmP5iL2kaRb7se79e/CihseKajt8/oXSo=;
        b=cSim2sWzKUt7EOlmpxMjr2k0bWFrPenxZiKyKJfr+yW6GzK+4kwAZ8Z7m1+edcG52L
         f1ijw2QKClAHfp51C0U+ntn4y+WXjrPMHItnzLJRCXZNbOcEgOb+t+9iaR3rHI1Hr8dQ
         pu4e5yrVILd5QwjO+lI9TfBN+6UqOvV16C3VMrhpDwXxsQJNbztGotxD/k2pNqRsN+2w
         eSGGhMegKLPyGw2Ww6dAq0yO1dXhg3imnriDQe5011OmD2RrdxNjNsebRaJoVPg3Ngav
         y7Xww/51mLQuvIIkB43nJI7EAvFwVcjqjGTq0DZUTYVVQ3rmAv+6xq4a1EPnru5okmKA
         fZ/g==
X-Forwarded-Encrypted: i=1; AL+hErHOwvu87OfLi+2ST0Qzd1/GLU32bgq1R9UAp8Ws+68mSrEDMw8FK4R3yckAezu0waeTDE9GKwOsxI/RKEM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM8Ne0Q+GRy+l9EoivIaGjmWRoUmYUSshfFdbCWeoMTxAtrSHI
	PWLTiIMdNj5OONZ3Mv9KWZ/AQmbeI8QkOKiWvjMvHAU/VESyHRxM9nUknYn6fdqHdfmJN4iTWFt
	S+BoQ9CMYKs7ACNoIcFrI5aBBiqh7AQo=
X-Gm-Gg: AZFdTZdCoWS/fHLjwz8APJKcB+rTAePOxvq+7E5JzBqU3Pc8MIJrYVs/aI87mXOh1/L
	C6tJAVCXTALQSBJGgblwbHlNNv/0Ox6evVdO0rNZWo3oqXp5shclQizL4K4fUXUwBzvcGttremE
	HQsSwhwqwcmC4NDXGUiJr87ORy1yYYOo0A+ljP80+h50d7DaUSQTOpN8zY/qPyBtBm/U4A7kISn
	be0R9SB6U32mbTznDDODJQ58/8a2DxOpeP6iTFngv/VLn2Bod0nkO4/WTfpPE+ZBC68d2XHmHgV
	55ONWKuyZ5pnXai3rZkuDD31/OPwaboER0RoCrRx91lB+A+sU7QPsWf7yuMQak6blgicxhz1yI7
	tNylJ1CUrN1l8O6Eaf2VI069achTxeV41E0659XtKb7DXhh3Jutu8pBRjaDbgjAV8tZU8vw==
X-Received: by 2002:a17:907:c23:b0:c50:aa10:d898 with SMTP id
 a640c23a62f3a-c55edb27b94mr415367166b.26.1797234564677; Sun, 13 Dec 2026
 23:49:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-marvel-pal-rendezvous-fix-v2-0-3d848b6ea719@gmail.com> <20261213-marvel-pal-rendezvous-fix-v2-2-3d848b6ea719@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v2-2-3d848b6ea719@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 14 Dec 2026 08:49:14 +0100
X-Gm-Features: Aa3M54oqTKsy1IrcC84rfSd_Jr93ISgfI6dwfqV_M0mFI6EiYKGbEigcSDGOvEw
Message-ID: <CA+=Fv5SvFURYNbnKD_F-0X23ofRgS=nTEp511sMhU-bfAiTX+Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] alpha: marvel: keep the console's periodic IO7 reads
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Mon, Dec 14, 2026 at 2:28=E2=80=AFAM Matt Turner <mattst88@gmail.com> wr=
ote:
>
> With the console rendezvous flag at physical 0x140 set, the primary CPU's
> UNIX PALcode does more on each 128th interval-timer tick than release the
> parked CPUs. Before sending RBOX_IREQ<23>, it walks the console's
> galaxy_iop_mask (the EV7s with an IO7 attached), and for each one it
> executes mb and reads POx_SCRATCH on ports 0-3, discarding the values. A
> final mb follows. Clearing the flag to avoid the rendezvous deadlock stop=
s
> these reads as well.
>
> Nothing in the console, the PALcode or Tru64 says why it does them, and
> they change no IO7 state. Do the same reads from a timer pinned to the
> console's primary CPU (physical 0x100) every HZ / 8 jiffies, which is 128
> ticks at HZ=3D1024.
>
> Start the timer on every SMP Marvel boot, not only when Linux found the
> flag set and cleared it. The console does not set the flag again on a
> warm boot, so after shutdown -h and a boot from the SRM prompt the flag
> is already clear and the PALcode does no reads either. Linux cannot tell
> that case from a console that never set the flag, and the reads are
> harmless, so it does them in both.
>
> marvel_io7_poke=3D0 on the command line leaves the reads off. Writing 0 t=
o
> /sys/module/kernel/parameters/marvel_io7_poke at run time stops them
> without removing the timer.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  Documentation/admin-guide/kernel-parameters.txt | 10 ++++
>  arch/alpha/kernel/core_marvel.c                 | 69 +++++++++++++++++++=
++++++
>  2 files changed, 79 insertions(+)
>
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index 0b3c140babd9..aab913e0e9dd 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -3773,6 +3773,16 @@ Kernel parameters
>                         different yeeloong laptops.
>                         Example: machtype=3Dlemote-yeeloong-2f-7inch
>
> +       marvel_io7_poke=3D
> +                       [ALPHA,SMP] On Marvel, do the console's periodic
> +                       POx_SCRATCH reads of each IO7 from a timer on the
> +                       console's primary CPU. The PALcode does these rea=
ds
> +                       only while the console's CPU rendezvous flag is s=
et,
> +                       and Linux clears the flag at boot. Default is 1; =
0
> +                       disables the timer.
> +                       The parameter can also be changed at run time, bu=
t
> +                       setting it to 1 has no effect if it was 0 at boot=
.
> +
>         maxcpus=3D        [SMP,EARLY] Maximum number of processors that a=
n SMP kernel
>                         will bring up during bootup.  maxcpus=3Dn : n >=
=3D 0 limits
>                         the kernel to bring up 'n' processors. Surely aft=
er
> diff --git a/arch/alpha/kernel/core_marvel.c b/arch/alpha/kernel/core_mar=
vel.c
> index f534de843bb6..33157324125a 100644
> --- a/arch/alpha/kernel/core_marvel.c
> +++ b/arch/alpha/kernel/core_marvel.c
> @@ -1188,3 +1188,72 @@ static int __init marvel_env_init(void)
>                                                                -1, NULL, =
0));
>  }
>  device_initcall(marvel_env_init);
> +
> +#ifdef CONFIG_SMP
> +/*
> + * With the flag set, the primary's PALcode also reads POx_SCRATCH on ev=
ery
> + * IO7 port on each 128th tick. The reason is unknown. Clearing the flag
> + * stops the reads, so do them from a timer on the same CPU at the same
> + * rate, unless marvel_io7_poke=3D0.
> + *
> + * Start the timer whether or not this boot found the flag set. A warm b=
oot
> + * after Linux cleared it finds it clear, and the PALcode does no reads =
then
> + * either. Reading POx_SCRATCH changes no IO7 state, so doing the reads =
on a
> + * machine whose console never set the flag costs only the timer.
> + */
> +static bool marvel_io7_poke =3D true;
> +core_param(marvel_io7_poke, marvel_io7_poke, bool, 0644);
> +
> +#define MARVEL_CONSOLE_PRIMARY         0x100UL
> +#define MARVEL_IO7_POKE_INTERVAL       (HZ / 8)        /* 128 ticks at H=
Z=3D1024 */
> +
> +static struct timer_list marvel_io7_poke_timer;
> +
> +static void marvel_io7_poke_fn(struct timer_list *t)
> +{
> +       struct io7 *io7;
> +       int port;
> +
> +       if (READ_ONCE(marvel_io7_poke)) {
> +               /* Same sequence as the PALcode: mb, the port reads, mb. =
*/
> +               for (io7 =3D NULL; (io7 =3D marvel_next_io7(io7)) !=3D NU=
LL; ) {
> +                       mb();   /* order earlier stores before the reads =
*/
> +                       for (port =3D 0; port < IO7_NUM_PORTS; port++) {
> +                               io7_ioport_csrs *csrs =3D IO7_CSRS_KERN(i=
o7->pe, port);
> +
> +                               (void)csrs->POx_SCRATCH.csr;
> +                       }
> +               }
> +               mb();   /* complete the reads */
> +       }
> +       mod_timer(t, jiffies + MARVEL_IO7_POKE_INTERVAL);
> +}
> +
> +static void __init marvel_start_io7_poke(void)
> +{
> +       unsigned long primary;
> +
> +       if (!marvel_io7_poke) {
> +               pr_info("marvel: not doing the console's periodic IO7 rea=
ds\n");
> +               return;
> +       }
> +
> +       primary =3D READ_ONCE(*(unsigned long *)phys_to_virt(MARVEL_CONSO=
LE_PRIMARY));
> +       if (primary >=3D nr_cpu_ids || !cpu_online(primary))
> +               primary =3D smp_processor_id();
> +
> +       pr_info("marvel: doing the console's periodic IO7 reads on CPU %l=
u\n",
> +               primary);
> +       timer_setup(&marvel_io7_poke_timer, marvel_io7_poke_fn, TIMER_PIN=
NED);
> +       marvel_io7_poke_timer.expires =3D jiffies + MARVEL_IO7_POKE_INTER=
VAL;
> +       add_timer_on(&marvel_io7_poke_timer, primary);
> +}
> +
> +static int __init marvel_io7_poke_init(void)
> +{
> +       if (alpha_mv.init_arch =3D=3D marvel_init_arch)
> +               marvel_start_io7_poke();
> +       return 0;
> +}
> +late_initcall(marvel_io7_poke_init);
> +#endif
>
> --
> 2.56.1
>

The additional explanation of the console base addresses my concerns
from v1. The early initialization also avoids the race associated
with clearing the flag after the secondary CPUs have started.

Looks good to me.

Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
