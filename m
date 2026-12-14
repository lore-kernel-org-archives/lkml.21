Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797236423;
	b=oiYFkptfgEgpd0t12Y5HClXZXyYEe+CRjGLl9iaVhXT8yu44QRVC8Bbb/Q4hYK7briIs
	 MAGSFFoNX+B52wICVy0/QpQdudV2jab+XWHxHUFeljvkEc6OYaQ8VEElfiGq+pFUlSQvH
	 lAO4rX+h7i3ykxhUr5kSCiEH1RfSDBFY1TzEZzQB4yXGvtkvN8w72/Pxmplt27xOIFv8E
	 eZAL+ClvXc/Ll1rvOqB6CgqJ7toiZLEdVevvvpszcBsDAK8Nlx6uYv/ykdioqImwpZ/sd
	 X1UxaNzq1mr9kb0CAFXGQAJFPqABEJudmssH24y475HqMhNRmyHIFuzRbmx6QsbfKug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uygSItDMfysgDjknkV2EoTsnfrpuc06gtWF7hiyd6Tg=;
	b=pVcAozYP26HMQhDdXAta5qCrv8a4YxH9JgOtI4NzjQtzgFGATFsR2kRVDaOsyiGcDa5F
	 SGHfFGp2VBw1q49CFYYr11tTPRBE9S+9wHJdTx7g55H1y/9Q4gLiDbnfY8g7KIw7WFvxl
	 1KVDrQPMesDNXNc75bLMJoUjDBRGhR77XwMjwPbmIW+LE98eE5So2QzlzEtC7L3o+YkDZ
	 6XyxBq1v9j4ViiQ0AG2GULjJejNt1WatB+teaQzNUvbicjLCHDFDcxKZfVzqL/iX6cmTt
	 7aB3xAVsTBIabJy2mf7gmSIvlSnFTUWffzySlbEZ3IHDTkHcX9vjSn+VYg0HO4TuVkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qys94Bpp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9FA606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9FA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qys94Bpp
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so5053411a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:20:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797236422; cv=none;
        d=google.com; s=arc-20260327;
        b=fveIiKiwqx2yVMxpwemGo7cttctKs8WFnd1e9P/8x7K4HG1LUo6vU+U07qNUo2OAkE
         Q5NlKm1hWK+Xeh+62a0ND2dHdKMItqsCbEv0RnNBZiQJcoqk4J6lkoiuUVoFsIoiR/PS
         oQl1F9dr/rkp2KWdetCUPAURY+51tc4B1eyfsfNoNibUB+ykycDODvT2Y0qgQpl8w21/
         QIaLm+jYsUjWd5prpEhqrDMC2g+d0g6awbafPd/0fwv8UoA+hm2DpAXI7NVGIDlgU+aY
         6G0xPP7nFuihZYRSMWF6ojManpBwUvDiC4cRRZl67h3vV1tN6grgHcs2b+y1etq58Z5s
         So+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uygSItDMfysgDjknkV2EoTsnfrpuc06gtWF7hiyd6Tg=;
        fh=4kFOAIZcr+kiAdj9wGLWri1myv8WqAgNuDI1S1ghaes=;
        b=RlbkLslc9VECq624Irz8JNSKQNhN0SyYSsHz7DApuUHOUCsS8MfXMreAFUFsj8zNQp
         ai6R0qcws1ZZ/5WzhFHVHHehWCx3nMuxfEcvXrtrkktrbmHGZk4Z/8RpszyfvGfMu358
         9aGHG/eHwgRwTV6HEyk5bbx3FJzzKtSOxi5uKyFvcTpjI6QDB+dTcEkw9KoD8/wC+j8U
         ibecPZs4T6vyxaHM6VHsfqV2ctcRlwqqS3RM9+6wILFiQSAsSOGH13hP3CIeygS7aKFG
         UmUnXFo+IDu33HE5fjeNwP3j5st0aPFJ8GtBS7Bts5d1vjnq4fQVAHeHmyE0Lvg+73jU
         beTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236422; x=1797841222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uygSItDMfysgDjknkV2EoTsnfrpuc06gtWF7hiyd6Tg=;
        b=Qys94BppGEMmP87CgjjSM28ulGw1j/j7X5eQmbNmhemFNm4XdAXfcMvg6NYa2ZFHBJ
         DLHV/1lb3zE2GFaHxbnowZHS3Zg0f6NeP98WOJCrxpRjp9HrXMIOTplAeCbgjUihYXoC
         cYjheiJRYiDDsaFkn7oTEtlV99x0hODOxT0Tqcg7ENPTooIiKxP9rf8fMwdjk7gshKEy
         ezBiq+xnUmpC7L1b5i2slnlscx+nxy2eSEaHZDVSsyXvVGZkTZFueLDYDY+vYdMpatua
         e1RQ+RGVgpxEo3TMUMMGxGSFiU8NsQw3z9k4I4j6JhnCf3BF2LbvheXP0l6JmRIAwFh3
         amfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236422; x=1797841222;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uygSItDMfysgDjknkV2EoTsnfrpuc06gtWF7hiyd6Tg=;
        b=wGsRiX9P2ZGs74PFborwMbPMXcKZdTff2G9pJrqby08NwttuL58m1TDos0uqkTzE+o
         7pabiCDHJGl24iY3Tvhp9XZZaIrbdJGYibsZT2tQjS2ZGsVqStzgKVQL9+KnoZtw+WDG
         LHPNkI10jjx1EGfLXfLxuiEL+ef12jKSqJVrLquWIEHp2KUmfLAoFAvsdzYda+H2SAzt
         mp+2Z3zVArC7VB4qVFkJCkTskJTrzTt7+iqWk6iz+1K/qRoicZL2BTz1JUVMv8HL+ogM
         u1SfpCVuWVixerp8LnBWuvujsbwvUPwwnHFfgLs8iHF5zfy9JxrCHbdKMEKI4QOkq15C
         HHog==
X-Forwarded-Encrypted: i=1; AL+hErFkK981YkPNE93kv8XJUQ4/AZxpJpDEde020q/P7Ai4BWNiu6mNcm+tRaWnOJ9FNKkjyY5HPz39TZ0a1N4=@vger.kernel.org
X-Gm-Message-State: APuU4Z91PyniOMdUUhCkeYTRuNOrUK/wzh93rki4T/VRXlf/NSpwipBv
	Sb52NUpXVYSJV15G3fhAv2jGgz6RForzY6Kf+19Ns26DpvVpZ4t5FSMoHcric3jEuD8YHD/cT7Z
	RoEo4IYW6byARgAPJZe6b8yQDv4mOArwNIdnY
X-Gm-Gg: AZFdTZci8bJMC7+w7jha2LW5i/fzeyULUZUd7v2WmeTJ/3nKSB/dUq963KZ2AfKTkkA
	ZwhAkLLZ8O23C9lG76iAYbaa4d8co5Cicng4zmC7s67oMeQNbiWyGbj+yPY7Z4XGrKPDHidvGPe
	Q2EiZ+qiwQCuDo/rRt9uFUb+PIgQucNJKbligtPkXHP6LrgA11x298seaXKLS5IY6W6wMAcwAHZ
	VagvCTluQba/N5xn5WHwvbLh6QkzkYmsVS45F5jsLyWsoaLvQo9QD0eXLZsY4hUTdxXhWR+vG8F
	6MWgd3o6EyNuDfeVNQza99qMjOwZF70SnhT7K4csKMRx4iQM1+NPFcaNTk2pffbfbzzYmJfN0/y
	7i+TwvUwed6GNIoDiFfIHpsIfp1QQX7TSWKEcZyajbOZblKmHnkQTdLBOoC0btEI3tFWxGQ==
X-Received: by 2002:a17:907:2d29:b0:c51:5f6:cf70 with SMTP id
 a640c23a62f3a-c55ed8d892bmr406931966b.1.1797236421798; Mon, 14 Dec 2026
 00:20:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-marvel-pal-rendezvous-fix-v2-0-3d848b6ea719@gmail.com> <20261213-marvel-pal-rendezvous-fix-v2-1-3d848b6ea719@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v2-1-3d848b6ea719@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 14 Dec 2026 09:20:10 +0100
X-Gm-Features: Aa3M54pmFdceLBPclCUg_6wMn_uOg4DxcKz9xzfx2rXMYEhmTYLhI25bBt1F_sM
Message-ID: <CA+=Fv5SUVjsUo2BSbJOGzW05kwgzwT__wEgSCE9xzF=H1GFtsA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] alpha: marvel: clear the console CPU rendezvous flag
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,


On Mon, Dec 14, 2026 at 2:28=E2=80=AFAM Matt Turner <mattst88@gmail.com> wr=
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
>  arch/alpha/kernel/core_marvel.c | 35 +++++++++++++++++++++++++++++++++++
>  1 file changed, 35 insertions(+)
>
> diff --git a/arch/alpha/kernel/core_marvel.c b/arch/alpha/kernel/core_mar=
vel.c
> index d2e1e45cdf1e..f534de843bb6 100644
> --- a/arch/alpha/kernel/core_marvel.c
> +++ b/arch/alpha/kernel/core_marvel.c
> @@ -444,11 +444,46 @@ marvel_specify_io7(char *str)
>  }
>  __setup("io7=3D", marvel_specify_io7);
>
> +/*
> + * The console leaves a CPU rendezvous flag at offset 0x140 in its share=
d
> + * area. While it is set, the PALcode parks every secondary CPU at an
> + * arbitrary instruction on its 128th interval-timer tick, until the pri=
mary's
> + * own 128th tick. Clear it before the timer starts, when no CPU can be =
parked
> + * yet.
> + *
> + * The PALcode finds the area through a base address at offset 0x1a8 of =
its
> + * per-CPU scratch area, which Linux cannot read. The UNIX PALcode never
> + * writes that slot, so the console sets it. Console V7.3 on an ES47 set=
s it
> + * to 0, so the area starts at physical 0, and the other fields read the=
re
> + * (the primary CPU ID at 0x100, the CPU bitmap offset at 0x130) agree.
> + */
> +#define MARVEL_CONSOLE_RENDEZVOUS      0x140UL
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

Thanks for the update, for this patch:

Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
