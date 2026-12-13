Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797200710;
	b=pI3YErmo9AAffJ1Fwt/a52mbOkFTHBcWdY0JGagWMs9ZDVGSKVf4KjT51xNavmU1DhM3
	 WNQXOKUOSKyOdzuLiDI6dEJvjxQzux0sSwK26jvvxHhfqPjHE/YEY8nb0kftINgOkVDoh
	 2HtxAhngjY35p3IRijlWrIVZq8N8/LkdXlZbjsJnoocuDai26YuQmMOXY8UkcWlPMPFH0
	 oGnmjVRqJ0C9LHQRBpeuVrXIpAHYt8+KFqfMJUuA3beLdZLy4c2Bkap4MysG5gwfbO9cz
	 qC2TefywS5RTeTeeKApqpGpuKbgh2pUZsefBcUqKGDyvVYyrFe0rAT9TuQYX1AVfm6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=udBzxqPWmXrwtGfFrSCtDxerU1NT7UlEPpMMnAieCkg=;
	b=nQLSKtD9T1xk5VAFUO2xdjANip+FfZTYFhoaBFiCGnNmh1N4KAoLK4TeU8ld219BU8Ls
	 Vgn1fdeS8PuQOrURX4pdq+Wt8wejS/MViFdzsnt+kpBa+IwVziztgkTE2vwHkCAwF5fEn
	 ZjTuy8OvUu5a7nDMho3pWrEEx+iKXbVKDekHIOYcKmhPpCAgKm6Ediy5sdC+GeskXzuao
	 KtzIZ/8mlvmJejv+eAOgI61xpSbQxBQPV38X+K0J9LEItWjCJgFMl4dlNac+mnG2Fvd9p
	 AAJDTMa7NTIW8iQdH6yoG3xaywHYv/jvsXajyzKrO2603sHQkfc+gITc1KbaJaI4s0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2elhFl6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C087606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C087606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2elhFl6
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c559930c761so371500366b.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:25:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797200708; cv=none;
        d=google.com; s=arc-20260327;
        b=HlB7XwBNdmJMxpHgkGsNNP8HhglAuWgOF5abDjOWudcwdKgOe0XGYvLr/ja7rCyhH+
         L+GnRKniulrxY0BOjUexexATTk1waQZhnpwjlJhY8rdqDGh8v2fhaajqoCSSVT0vHkuG
         /KO/d9R2EkIQxq4k7KIi4rRFXnZjOg6CeLD5jGxqsAcMr9sJkkOVSi7SmKuuppvBkYFY
         8PJ5vPooT7RaY3HgKLsoJZ0g2nSW3PcYFCPcEw9Sc4J/eECzMlR/SAH7m2Cu+HY3fJFj
         3+MhhJMgtrLII2VBRBNY3oMe+6LkjlJqWjJZetvVYvWEzB1hRls8Uqjj0GawtUdVDeSh
         QUuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=udBzxqPWmXrwtGfFrSCtDxerU1NT7UlEPpMMnAieCkg=;
        fh=4jhnCYhWEcJR6W4cuHWy5+VRiM5IETEFo9rFNHPHpnk=;
        b=fqyZAS9QqkSskBwqTYmllBcwSsG63rf4SzCPBOLhHtGT/GFvWfAVU/ROLYYODb2Sjv
         cxpsYXHEzQcv0pKxUuKPPNVSgfdcGWIY3+Jyh5c1yxp/dMNjBQP7GVEXTs8tZBhGeYsY
         1a4WrnJ94F5eLg+pjC5LRiSdCS8+DVSyYOehsodr067CWrBy6QCwY12XYzf98Lca3/0i
         T/v6nRz2O4rca8S15WyeDiBFBMv3F1dFGCpbmyKXAD2EXnjehFMuKwF7iLRIJ0c3YNrX
         iHwNJd2IZAbCDmkam/P60kP4Pjo+Oqu7QmTpFjpdBr0+mYEVM1F45MGxH1AV7qiwFmkr
         KkTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797200708; x=1797805508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=udBzxqPWmXrwtGfFrSCtDxerU1NT7UlEPpMMnAieCkg=;
        b=t2elhFl6awagc5FZsng6myQtrxl+drMv0vjkK/UZ+zp4IpOH6Fd8rMA98Vlc6e6UpY
         YXPuCxY8cD3UXKqCGIje1XGwd76hnfpAqrhXq9TT/RkAI7kwoypsX5A/Espu6mjyi/eL
         FDgjZ2/KkqgHTYaMDc99wYicITQVXbWTxgrb8MuVT/64+ScdUfPyVpfAcnv4B9hdTcGK
         E8X+gDwMEkXHRrOaI0cTw7gX1S9jqsPWP1q+LuhwDBSGtdvAg8ewWA5xK0AsEmJhkybm
         FhM/Bl863V0fg5d3m+/GRV2soQBRuv/CC1N6HHk5lnLOvS2mXk2Du1htiLZIdRNnLaCn
         CmtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200708; x=1797805508;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udBzxqPWmXrwtGfFrSCtDxerU1NT7UlEPpMMnAieCkg=;
        b=fwT6DOr6SfDpGFamRNLJNkLrvQdJGuUbzFsMSRMNh/eZLPbV3bRHM+xF50+gEoyZd6
         UrhcLam6ozpOv9XHK4Wos3PA4XsJ3c1qOwbbvyugSYgTjTsyhIC2Q+ix8HKrVLkwYONB
         574zJtIyXNYDnd+jcERmXPD0d8I2xYinK7J09U00nQKxUqPnJvHwfLdgoQU6HrYO5JaW
         dEPZtr3KNzNIbmhcezNUYBvurcOCq1olRcoxQPj+Dl7bcgKcJ0FbLywTLRLYynNiB9Ma
         HxIE6ePxHOSKnrm2TeWtNgOQFSUThjA4Mm2YY2sYcdsKRynh31zqWdhoco7rBgQ2t4Z1
         iY7A==
X-Forwarded-Encrypted: i=1; AL+hErFtf3egtA7kYrXDqgwekCIo9m9WSzDXjT0OYD8xgqps6LACJ4nfA9fjFoxhoKfael9OIcK971BjNqvzlSo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+p+HpPiPGTUtgCFyhgOCtObY3F7g1DTwUQtMZ5+bLLu91lNK6j
	ePp3Wpyi74EmBfS2bHkgtX12XcqBPxgHV7QkB8oi6Skg6M//udDpFJU2/DJWRYzf6h4lvdyiI1b
	uh0FDg3cOzm+KVtk+VajdmGMvUiQPu2PqoU3gm3k=
X-Gm-Gg: AZFdTZcIhk2oNUltS7+39wN+20oV76OhF6UYjZ6PyjSU9anEr2Q6/BYxk/rP7F+sERu
	bjltz1bMzlijotnXM6qmLASZSoSxF89Gj0+A+aoLW98UTYvI2kjdKTz1pgUEuLiTmwtSM+QxNo6
	hgKuwzu9yFoS5otJC0vrH0yY+PvjMcrvfBpNythIrozsOsOgNI7LDQZU2RIfMZ9fscm8OoJTh7N
	IXP8AYvyvayw0yoTdUe4a/1DW7VjMr1RIchqYLkYMu64zWM+Hg7KJn7uQDK4HRfQ+tG5t+bsa0T
	MOJ9wNPmhUiH4e7KTKcZbrGqhMkqo4qqc3ZVH83e+WBizvkQgpSZxuoBPfmeAdRMfh5MiUPTK/W
	Q43bFWxdqpMl8DBueOCGKP62DhRPFF6SxEKxJh4RLZJVUvHljERP1uMQG6TxRIebjZVyF6YGkQz
	ddC1UXaGu+Lvy93NoEADEfNQ==
X-Received: by 2002:a17:907:3d93:b0:c52:7613:9b3e with SMTP id
 a640c23a62f3a-c55f384aec4mr262827866b.18.1797200707763; Sun, 13 Dec 2026
 14:25:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-marvel-pal-rendezvous-fix-v1-0-7e27a2c183f5@gmail.com> <20261213-marvel-pal-rendezvous-fix-v1-2-7e27a2c183f5@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v1-2-7e27a2c183f5@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Sun, 13 Dec 2026 23:24:55 +0100
X-Gm-Features: Aa3M54p8Q0FiH5BQ3BGm5IAzjAeLlySUPG6ZQve-_tkevfzPDzAw5M1d0cYMEMI
Message-ID: <CA+=Fv5SAN1HAeMP72x=bpSZQG9bWTQwxUkKsxOJnh-zqjhx8wQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] alpha: marvel: keep the console's periodic IO7 reads
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Sun, Dec 13, 2026 at 8:02=E2=80=AFPM Matt Turner <mattst88@gmail.com> wr=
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
> ticks at HZ=3D1024. Start it only when Linux cleared the flag, which is
> when the PALcode stopped doing the reads.
>
> marvel_io7_poke=3D0 on the command line leaves the reads off. Writing 0 t=
o
> /sys/module/kernel/parameters/marvel_io7_poke at run time stops them
> without removing the timer.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  Documentation/admin-guide/kernel-parameters.txt |  9 ++++
>  arch/alpha/kernel/core_marvel.c                 | 67 +++++++++++++++++++=
++++++
>  2 files changed, 76 insertions(+)
>
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index 0b3c140babd9..7c2d21ed1f66 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -3773,6 +3773,15 @@ Kernel parameters
>                         different yeeloong laptops.
>                         Example: machtype=3Dlemote-yeeloong-2f-7inch
>
> +       marvel_io7_poke=3D
> +                       [ALPHA,SMP] On Marvel, repeat the console's perio=
dic
> +                       POx_SCRATCH reads of each IO7 from a timer on the
> +                       console's primary CPU, after clearing the console=
's CPU
> +                       rendezvous flag. The PALcode did these reads only=
 while
> +                       the flag was set. Default is 1; 0 disables the ti=
mer.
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
> index 809e12704bf2..e7240d29e31a 100644
> --- a/arch/alpha/kernel/core_marvel.c
> +++ b/arch/alpha/kernel/core_marvel.c
> @@ -452,6 +452,8 @@ __setup("io7=3D", marvel_specify_io7);
>   */
>  #define MARVEL_CONSOLE_RENDEZVOUS      0x140UL
>
> +static bool marvel_rendezvous_cleared __initdata;
> +
>  static void __init
>  marvel_clear_console_rendezvous(void)
>  {
> @@ -468,6 +470,7 @@ marvel_clear_console_rendezvous(void)
>         pr_info("marvel: clearing console CPU rendezvous flag (%lx)\n", o=
ld);
>         WRITE_ONCE(*flag, 0);
>         mb();   /* the store reaches memory before the timer starts */
> +       marvel_rendezvous_cleared =3D true;
>  }
>
>  void __init
> @@ -1181,3 +1184,67 @@ static int __init marvel_env_init(void)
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
> +       if (marvel_rendezvous_cleared)
> +               marvel_start_io7_poke();
> +       return 0;
> +}

I think this misses the warm boot you describe in the cover letter.

After shutdown -h and a boot from SRM without a power cycle, the flag is
already clear. marvel_clear_console_rendezvous() returns early, so
marvel_rendezvous_cleared stays false and this initcall never arms the
timer. Neither PALcode nor Linux will do the reads, even with
marvel_io7_poke=3D1.

I reproduced that control flow with a dummy timer on the host. I don't
have EV7 hardware. Did you see the "doing the console's periodic IO7
reads" message on the second boot with this version of the series?

> +late_initcall(marvel_io7_poke_init);
> +#endif
>
> --
> 2.56.1
>

Magnus
