Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797200211;
	b=wonwYuFGdCohQ9PMpzlKk4L/VK3TNfQ4mwybrh8F/MZBDTbSJuzTLp0DeKpTj/7cmhMp
	 DihqHNTWRCGzFvd+mCyqI1CWP5FV2mqTWrjpt76JBmXdM3IUByCmJUoCDINb/SnKz3bgP
	 5HUGPwNalq6GRpomwYcWB1tUKQ1Vm0p0WJfsyFr/8bQObuRA7OErn/6xyfbGaSZZzH+7N
	 qvClJwHrC3gy/kAGS/GW1w/Sv4KZmm5+0M0cuG5amIn3uSHVvV8jhS74qovmVB3Fm6wjR
	 7Miu1Sx7hjbjydor0z6dQN2u+SEXNGiXkBw12acEwf5QRq+lVAoF8ukskaJ8aEqajiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=t86egMSNtGxkyGRwTW4oMnTRwZl2WgCVIIdvGWC1Ty4=;
	b=uW8zofGYM692L6y59dhA9wN3Exmm1Xj6cH9D9mxTPLiuw9KG6BBI6BwIKx2fBnG48hHj
	 dLMEfeoNp46Un/f75zNr4zEjKcNke6KL1LU5JpP8jBUKSpYgLfLtYleaUIXiuh4JVo5Fb
	 YZYnP59zypxZQ6D97dEuLWPBduSEAODTBfWNWtjM7mUJinDV6e3GayccLWnlHtBpB+UTQ
	 wJLfzjaRWVCdOpOcNxrswP4i8n0W+S6+qAiI5/4UuI2vCxtjcQjckW7Al6KSSGF49AtaL
	 QfNpf6+7tCBWZjgLPRE2toujP9L1mbSU85o1AjkDY72+r+czFksWhSFMLQyfVfU/tmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlLAbw9S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23D3606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23D3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlLAbw9S
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso272400866b.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:16:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797200209; cv=none;
        d=google.com; s=arc-20260327;
        b=SCg2v3hV5WGEyUL/iWdH9/BW+4fOWs3UB6ox2TRdA9uKV/tUId8tQ+uchJLvX0mkW0
         MIbxOyvcE7irlGlSkk6Z8hf2WoRJACzPiD6GxCS94o+7KWyz+ZlZnXlzDZTWDts7NF1H
         ttXF/yE3ppYcb+iBZw81jZtc2MoYP4N96KgqnlL9d8Jj6auPE3F6HuG3liL2UVnlbhZX
         WmR/2FjjDKGOGTPqoTtBU983lTxFbPwCrAa95/8G7NPivRj2fk5dR05ohruTQYW9mXMJ
         a+hd9K3WASep7smMRnI8Rl9aiK8m9YbwtIyVXQPj4R2BCZM44ZPEgtZ2FIsG7bK6i/3S
         ToJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=t86egMSNtGxkyGRwTW4oMnTRwZl2WgCVIIdvGWC1Ty4=;
        fh=/v930C5VBbA3AcerL00UQWxZkq1LnA9unrombhJTmCE=;
        b=su+HSuf+KYOzR1c+Dkwrmx1A3NmhvGeSIDS7T0xYSCqpEQpuKihNBAX5YNZrP3BX54
         DoJmo5hRlfJz+a7wq8v3LsmenXiXJHaekrIbFtwH+nDJkMwOvZeVZhx5q5LmEJs4gcdu
         fLSroEB+KskUUCNrJqolvGHGU3fAe5VXAWIWf2x8064f2TQMNkNoOBj62bWpGKK160uW
         XY3Hh/8TFYvD4c4uBH06g173XdQFgeiFK9cmZnUSb0saP5MIslMlZbjw6lgqZ9tIg8jh
         2vMRW/aGGfgJzqsNVLSCK69eIm/WvD4R7kWaq0zjDDe0mRn2guNJa3JZuih8XowUL/Bh
         Ivig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797200209; x=1797805009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t86egMSNtGxkyGRwTW4oMnTRwZl2WgCVIIdvGWC1Ty4=;
        b=zlLAbw9SONAuHy+ejHYl0rR/VHLKaLyPLrP5QTCIJCJdrvvFojLWDlTjYycmeuASFk
         yxyYkmt9kst0IyDrf1DWiyz0UB7Z4dFnQ23BxHIQC+ALa/n2BgITfQ+YridKKhV6QLBA
         jb7BcMlAH8M+/mGjfBKf2MwI7edj8wLCrFy3l7182BAncYfZnSMtgx4q9LILmFPoN8oC
         T6+t8Mw0C8CdmJMpRYpvhJdS7WWBhxXJOnwrxgkXNfNT4ZueSG23nYSRdgXo62HH59UR
         HQXOdH3E3Pbx3EQP81qY1Nm+j/wYrXDFoviV73erPQM788UfZkWhpL7tmkQaiE5LAyGi
         XP6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200209; x=1797805009;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t86egMSNtGxkyGRwTW4oMnTRwZl2WgCVIIdvGWC1Ty4=;
        b=W/wO0KkBXY+8I9xbtRAnA0Oj0E8myjG2eVWyl+9gWVU+INvWg6DGReZF7nvaQxsuVe
         mFBIUQocX5FQn1KviQupbp01YcbbkzjylP/XqrV91Lreeskt7sF/04opZOFkWiFXdPdU
         XDTwEdJeDayy2J4WjDsSaGPyJvC5NMbrvhRMKOGzhiG0l7ApFnoH7eRJhKJx9Y2SQisk
         1itGKczWmiUE8QhdmgilJ+FbFsBir+WvoB2gQCTUvEqttyYYYkeZaIcyxAm+yJHcIzhI
         OUyWy3FLoNXnA9VMIplI88JhvTk8zbUgFS2S33ZNjNnJoVCgTdFDb6WCUTi/1KsWiQFN
         ICtA==
X-Forwarded-Encrypted: i=1; AL+hErEWR0RtqMZ4C5/baaASfYLkF6tnmAHrEiEYxDpdtdtS3vevjZWc0Rn+KI5I0xbDecYo4YM1fkc8uGhNhyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUofzkgy/fe+u0p0W+hz0YE6iCTqQA+rzXS92Y1RMDWAauJB8E
	TaVvMbD4Vk0mE1/MsubEqPoYEOIdkf7XBusIy4v0gZ2P+EzNu9KAJrJEuQQ92E2rsmvZG58L2SY
	Ke8cT0D78EJO6z5aBOt1u9Uc3OBSMmfM=
X-Gm-Gg: AZFdTZdlCfxwx3o+F3h+2lb45Nqe9IfGjKwTKJZyCO99P/Pvz0Dqk1sHUlW/JCMUARm
	q63bpAil8Yj1CkbIYy0zLdinHDpJi/1ysuhEFvhExO00oHu1SCrlZIwfSBgvzjx6HIA8QAfCZ5l
	BCKBXaZ6POcBWWcEdYeEwLZNuFsrsdqv6dKnOMHvPYDlAazlqp2CxPliT0Wb+AbOUWhF5nxr1jT
	+/4hLIz5g+R75UIasZbUfYoafCbT8tKWEFvOqE+a4Eqichwfo2PmdQDFudDsxoVENRUrQej1XYN
	8anBRJ8WMUvq4ZaXr5UisG9sj56Wc//PKSCtllwkQ6VEHCgQRHld4j1Lh1RuCczvf499qF/qWzA
	k9zSttr7wSEu1HLISIC+u617AgFkJCKq1DCoCV/7V+U6id6ebw+0RPegM3bhL5ZTL8UeQH7GWZQ
	FqQ6qz1Ls/EYATADOmmuLYD34=
X-Received: by 2002:a17:907:cf88:b0:c55:71c3:b7a5 with SMTP id
 a640c23a62f3a-c55f39a6387mr250118566b.32.1797200208871; Sun, 13 Dec 2026
 14:16:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-marvel-pal-rendezvous-fix-v1-0-7e27a2c183f5@gmail.com> <20261213-marvel-pal-rendezvous-fix-v1-1-7e27a2c183f5@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v1-1-7e27a2c183f5@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Sun, 13 Dec 2026 23:16:38 +0100
X-Gm-Features: Aa3M54orJWqSYAxKYnFaIagU_L0M0bXTTv0KUtTUep-o38w2xILRPwlEN3pqEps
Message-ID: <CA+=Fv5Qn9_1+kgbrR7t-Cd6hcJfYdnsRV3iG5L42hevEAGOrkg@mail.gmail.com>
Subject: Re: [PATCH 1/2] alpha: marvel: clear the console CPU rendezvous flag
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Sun, Dec 13, 2026 at 8:02=E2=80=AFPM Matt Turner <mattst88@gmail.com> wr=
ote:
>
> The SRM console leaves a CPU rendezvous flag set in its shared area at
> physical 0x140 when it boots the OS. While it is set, the UNIX PALcode's
> interval timer handler checks it every 128 ticks: the primary CPU (the
> one named at physical 0x100) sends RBOX_INT<23> to the other CPUs in the
> console's bitmap, and every other CPU acknowledges RBOX_INT<23> and then
> spins in PALcode until RBOX_INT<22> (HALT) or <23> is set again.
>
> So a secondary CPU stops at an arbitrary instruction on its own 128th
> tick, until the primary's 128th tick releases it. On an ES47 the two
> ticks are about 1 ms apart, once every 129 ms. If the primary is
> meanwhile spinning with interrupts disabled on something the parked CPU
> holds, it never takes that tick and both CPUs hang for good. The parked
> CPU ignores the CMM's HALT, no machine check is logged, and the CMM
> eventually reports "EV7 n ... needs to be reset". A parent reaping
> CLONE_VM children with wait4() on both CPUs of an ES47 reliably gets
> there: one CPU parks inside wait4's tasklist_lock read section while the
> other spins in write_lock_irq(&tasklist_lock) from release_task(),
> exit_notify() or copy_process().
>
> The console's show_version() sets the flag during power-on
> initialization to
>
>         !!(vg_controllers || mc_controllers || datafire_found)
>
> that is, when it found a graphics controller, a Memory Channel adapter
> or a Digi DataFire SYNC 2000 card (PCI IDs 114f:0021 and 114f:0022).
> There is no test of the OS type, and machines without one of those
> devices never have the flag set. The ES47 used here has a Radeon 7500 on
> AGP (1002:5157, subsystem 1002:013a), which the console's probe table
> counts in vg_controllers.
>
> Clear the flag from marvel_init_arch(), before the interval timer
> starts. No CPU can be parked yet, so there is nothing to release. Only
> SMP kernels need it.
>
> The console computes the flag only during power-on initialization, so
> once it has been cleared, halting to SRM and booting again starts both
> CPUs with it still clear.
>
> With the flag cleared this way, an ES47 ran the workload above for 30
> minutes on both CPUs. Without it, the same machine hangs within about
> 30 seconds, and writing 1 back to 0x140 on a running machine wedges it
> again.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  arch/alpha/kernel/core_marvel.c | 28 ++++++++++++++++++++++++++++
>  1 file changed, 28 insertions(+)
>
> diff --git a/arch/alpha/kernel/core_marvel.c b/arch/alpha/kernel/core_mar=
vel.c
> index d2e1e45cdf1e..809e12704bf2 100644
> --- a/arch/alpha/kernel/core_marvel.c
> +++ b/arch/alpha/kernel/core_marvel.c
> @@ -444,11 +444,39 @@ marvel_specify_io7(char *str)
>  }
>  __setup("io7=3D", marvel_specify_io7);
>
> +/*
> + * The console leaves a CPU rendezvous flag in its shared area. While it=
 is
> + * set, the PALcode parks every secondary CPU at an arbitrary instructio=
n on
> + * its 128th interval-timer tick, until the primary's own 128th tick. Cl=
ear it
> + * before the timer starts, when no CPU can be parked yet.
> + */
> +#define MARVEL_CONSOLE_RENDEZVOUS      0x140UL

Could you mention in the comment that 0x140 is an offset from the SRM
console base, and why it's OK to assume a base of zero here?

In the V7.3 image I checked, UNIX PALcode loads the console base from
[r21 + 0x1a8] at 0x69f4 and reads the flag at base + 0x140 at 0x69f8.

> +
> +static void __init
> +marvel_clear_console_rendezvous(void)
> +{
> +       unsigned long *flag =3D phys_to_virt(MARVEL_CONSOLE_RENDEZVOUS);
> +       unsigned long old;
> +
> +       if (!IS_ENABLED(CONFIG_SMP))
> +               return;
> +
> +       old =3D READ_ONCE(*flag);
> +       if (!old)
> +               return;
> +
> +       pr_info("marvel: clearing console CPU rendezvous flag (%lx)\n", o=
ld);
> +       WRITE_ONCE(*flag, 0);
> +       mb();   /* the store reaches memory before the timer starts */
> +}
> +
>  void __init
>  marvel_init_arch(void)
>  {
>         struct io7 *io7;
>
> +       marvel_clear_console_rendezvous();
> +
>         /* With multiple PCI busses, we play with I/O as physical addrs. =
 */
>         ioport_resource.end =3D ~0UL;
>
>
> --
> 2.56.1
>

Thanks,
Magnus
