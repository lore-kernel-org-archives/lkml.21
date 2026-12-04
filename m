Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796403098;
	b=GPAk0cLl8Oh7rU3apIk68Kl82Yh02nDRBJfdzxUmqMyCqGs801V4dtO3JAV9LrDx7UNw
	 Rw6Vyh4iQWuAPJ9/fSSF6Km/IA9C9ED7D01g1zJwRqnMz00LqjSGB0ua2iX1KJpZ8o4HM
	 xjSZhH+XywMKBo6zqqFdefIIesxbpOoACWXFRAMLxpPQCMUOPI8T8mynUzZgzXN9xkU/N
	 xexjEVjp9SQFQ45t09Nvh50P542MLlfNoh3TH+7K7HZub9s+KEgr98y8U3OxBOrHpzu2C
	 /GipXZQ3HWv2LwLhH05mOQoiKtYemzljdx40eL2Wutnm0VhG47yJuKdk22nAuG3n2Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
	b=MMW1fXCq19y6aaq74Asg9KnG+OWjym5tjtWYM04nsYRDgM4JozuimVcndAXR+b+cNquG
	 iiQwJ3F1tKVNGhA6Oe3+qyeTfr2u9bObcdfmf3VRrtO4JSx9o87ww0EKv4rPT1VJd8CJ7
	 HlD+uWhPB/DIPi19eV64Sp0ro/anaX3fZeibhCvi54+UoV4YAptlvTPoIPQsdiNUUsRiD
	 dPl1WdRfKCqw/k60jrI/I/iFaufihQxdc4jNa4VrbUl0QIy9etpl/AprtdeEoLs34TYjB
	 qP5VAK6sRzew6cIRXFMXRkVmtgwlHeoRjTJnAFjURTA7m3PW1a1SKMjwzvyUEE02z0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUSZP06Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B94F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B94F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUSZP06Z
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1429025a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:51:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796403096; cv=none;
        d=google.com; s=arc-20260327;
        b=qLNt6Mqz86ntG+AG+aCYAlaG8rtKoFop2lpdNlSlaian2/l44+2mA8Phvx6WLfJh2Q
         DfHRZaJtmZCpVfDN9lQFzUGq4qnqgZLhM1tWb2+pXaLOnyFVwTyRdP111ZWtTwCL5gaG
         D7WKygYeFaXvwr6wwJUS3vLZJbNg1fKqimNsHrlxFiPZ0saGG5hcvHeu2Xk3bTyHP/uU
         ZZChXAlNbcj7lkQiPo+9W5QTtWQv2UfP3CHFxn0wT/1oLVycItYonlkWJ4xcUxl0debj
         xEDdHDd/RU8n41JYo3VUFXzr+1jK1aK8fGhDTciHBC6BTwZKnMaDCiCF0etZnhHM9cS9
         NzBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        fh=d2Rc/xi+5uhqkFACbrnRtpq4uqUrfb5NevgQEgjiHsE=;
        b=Ss/dau8NPXrkZcxp5q9iw9BqBwoQ1lmoZ5uE1v/rik/8UQadUJEGAyMKYdT7p3/6hB
         7YPL0cgR3ZGuObkUa3QAVFvhn1rEhF0cYGfcVQJgmhg9WRG9LLkxJ4CBsHgYE/nWcR4z
         S1ANgkE8JefP4iWgxe0CeTa063KA9neeEdK6N6CT679n0AJJlLtmCVJ3GMdPwsxA/ouF
         Oe+Cbwd2pDF+KpQlNBO1jWsncS7MdyGfZEjq4b5UCxo0CAuGr6oGiLVx5bGqLpqf2WEY
         7TGGA6FBkr+o9Ib3rL423O7HNv5A5bq9beL9FXnPyGNwvLIHVeTb2X3od+q41/B7npbo
         5CPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796403096; x=1797007896; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        b=mUSZP06ZF8K2iB/GSep3t/DWm+aTFJ86VUJbJ/o7kZP/uvBXu48eRvlHk8A5XQMwca
         mjcMCLZAwnVGnawByXj8ho4oxiqoKt4+LHqF8WYRDwNiLKc9FxO1KqmGrmbvBjGV0kvq
         lIiWSfkGDxl+izg2qWesXPVHV3tvjDTPMONvY1dhUtqlYSsICvG19nksxENoG7cilPTt
         Y9p7Py0995Be70uRFvRkfYFpirLuk7fg/f+1PjabywVY4tyPdqJPX4AtofZ/hUwt07F4
         SK9AXbLW1WpdN+HcjAnygtHJvdNhxyM3LJlAIyRhwg+DSiu9T/1em5Pk2NKqJkU9nyek
         ay0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403096; x=1797007896;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        b=WJPMP+fTnd0BahhAuGmcgwHL0RrqQ3iskWX/EZe1OjBOXJ9OULFaz+DInNWa20zIZ5
         KS5+etJYkmS5uH6SQcKa8Ofs9VNnVfo8swd6dVYhudxLyeKYHJ5Lml2M1/nS2toW4htA
         er00833hEV4es8dXlkHCIex0lryyxZOAuW/mFi664+252gcKvujkERC8BqwGzoiTM9/F
         hMMq+hBB6gQ33CJuIldYyvF80CL4yLksfPTnHB+IdYyZ2CIZWNcSBKEv439wS49vmney
         /Md412cXCaB4BqY3KVD3rldPYUsRPPIK/MdIcT9ak6DhbEHywnh3PUc+Q16QdqEuhXTy
         RMug==
X-Forwarded-Encrypted: i=1; AL+hErGTeLiYs4GyEKwXtj7SEtjznG8sS2zf59ZBtWUC3WvMgTD3bewnTyugsFpTkposrLiafctDizzSV7x3uY4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+H1uFJiJtUuaAg0CBBDOEGtLkNX3dXMbkB+RNdbr9OLiuB1mSh
	CYFrtmXXZxH8iSCBrKc0O2EUX1kzIvz8tergSfNcZfxH8xJ31ZPsZVJcDAZ6pJ+UtK6ghws+j1h
	rUmecveZ/m6+ThuWavpsNb/9IDMnhhSs=
X-Gm-Gg: AZFdTZfFg5pUy/xMZcYA9KX5Jl34mzmIbqKWZ8l57PTLKiqKMB2BnblBOHE0IgB7usc
	sXJViKY4RLI21nUu1ZH1rsrEbCN35JMcyTbd9T34KveZqStAy43hEbcgzazqYqK0Xt9oDnBsoyv
	QrMLuCr9fmkpHvJjc0j5AkBKULivYPBAcy0Vu6qToaOoAH5dZYlos8slHbW8zF26pj6T16rq+yY
	qrYDXgXMOESJw6av77beBUQ47BdIsNt0NS7VOi17V7qNfprO0gKhrMJLpou296Do/YrnMWNjd0+
	MsLbtWD0U2knMXO70qLn4H7ynJOlhihAb2cBhqZmvSG/pvHpFHhHkHM3BhZLraZa6TySKkE2p1g
	53U9Fwq9hpO+DP319ALWtHEJ4886RP3t3Hmw=
X-Received: by 2002:a05:6402:4445:b0:6ba:85f6:9b4b with SMTP id
 4fb4d7f45d1cf-6bcc125d15fmr1850886a12.41.1796403095743; Fri, 04 Dec 2026
 08:51:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118104935.1716-1-linux.amoon@gmail.com> <20261118104935.1716-2-linux.amoon@gmail.com>
 <awS8c3RFkv1D07dc@aurel32.net>
In-Reply-To: <awS8c3RFkv1D07dc@aurel32.net>
From: Anand Moon <linux.amoon@gmail.com>
Date: Fri, 4 Dec 2026 22:21:19 +0530
X-Gm-Features: Aa3M54q8QL3GEx5LtmV91E_Y2ckxKIY5BCaYULjfx5j4VnsA84tG-f-ny5C8eKQ
Message-ID: <CANAwSgSbA4h72k33EsHk22eVez8=UG3RBEaP1KmQJvJoAPLTQQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] riscv: sbi: Register SRST handlers with firmware priority
To: Anand Moon <linux.amoon@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Sebastian Reichel <sre@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	=?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <rkrcmar@ventanamicro.com>, 
	"open list:RISC-V ARCHITECTURE" <linux-riscv@lists.infradead.org>, open list <linux-kernel@vger.kernel.org>, 
	"open list:I2C SUBSYSTEM HOST DRIVERS" <linux-i2c@vger.kernel.org>, 
	"open list:SYSTEM RESET/SHUTDOWN DRIVERS" <linux-pm@vger.kernel.org>, 
	"open list:RISC-V SPACEMIT SoC Support" <spacemit@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"

Hi All,

Gentle ping. Any more review comments on this patch?

On Tue, 24 Nov 2026 at 03:51, Aurelien Jarno <aurelien@aurel32.net> wrote:
>
> On 2026-11-18 16:19, Anand Moon wrote:
> > The SBI System Reset (SRST) extension currently registers its poweroff
> > handler using register_platform_power_off(), which assigns it a lower
> > priority than the default PMIC poweroff handlers.
> >
> > On platforms where OpenSBI handles system poweroff, a PMIC handler may
> > run first and perform I2C-backed regmap operations in atomic context,
> > triggering invalid wait context and scheduling-while-atomic warnings.
> >
> > Register both SBI SRST restart and poweroff handlers using
> > register_sys_off_handler() with SYS_OFF_PRIO_FIRMWARE. This gives firmware
> > handlers precedence over default-priority PMIC handlers and avoids
> > board-specific workarounds in individual PMIC drivers.
> >
> > Defer handler registration to a device initcall because sbi_init() runs
> > during early architecture initialization, before dynamic memory
> > allocation required by register_sys_off_handler() is available.
> >
> > Preserve warm and cold reboot selection, retain the existing legacy
> > poweroff fallback, and report handler registration failures.
> >
> > Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> > Cc: Aurelien Jarno <aurelien@aurel32.net>
> > Suggested-by: Aurelien Jarno <aurelien@aurel32.net>
> > Signed-off-by: Anand Moon <linux.amoon@gmail.com>
> > ---
> > New patch:
> >    Link: https://lore.kernel.org/all/20261110061429.2036-2-linux.amoon@gmail.com/
> > ---
> >  arch/riscv/kernel/sbi.c | 43 +++++++++++++++++++++++++++++++----------
> >  1 file changed, 33 insertions(+), 10 deletions(-)
> >
> > diff --git a/arch/riscv/kernel/sbi.c b/arch/riscv/kernel/sbi.c
> > index af1ccea222f1..ab6e5bf25411 100644
> > --- a/arch/riscv/kernel/sbi.c
> > +++ b/arch/riscv/kernel/sbi.c
> > @@ -512,23 +512,50 @@ static void sbi_srst_reset(unsigned long type, unsigned long reason)
> >               __func__, type, reason);
> >  }
> >
> > -static int sbi_srst_reboot(struct notifier_block *this,
> > -                        unsigned long mode, void *cmd)
> > +static int sbi_srst_reboot(struct sys_off_data *data)
> >  {
> > -     sbi_srst_reset((mode == REBOOT_WARM || mode == REBOOT_SOFT) ?
> > +     sbi_srst_reset((reboot_mode == REBOOT_WARM ||
> > +                     reboot_mode == REBOOT_SOFT) ?
> >                      SBI_SRST_RESET_TYPE_WARM_REBOOT :
> >                      SBI_SRST_RESET_TYPE_COLD_REBOOT,
> >                      SBI_SRST_RESET_REASON_NONE);
> > +
> >       return NOTIFY_DONE;
> >  }
> >
> > -static struct notifier_block sbi_srst_reboot_nb;
> > -
> > -static void sbi_srst_power_off(void)
> > +static int sbi_srst_power_off(struct sys_off_data *data)
> >  {
> >       sbi_srst_reset(SBI_SRST_RESET_TYPE_SHUTDOWN,
> >                      SBI_SRST_RESET_REASON_NONE);
> > +
> > +     return NOTIFY_DONE;
> > +}
> > +
> > +static int __init sbi_srst_sys_off_init(void)
> > +{
> > +     struct sys_off_handler *handler;
> > +
> > +     if (sbi_spec_version < sbi_mk_version(0, 3) ||
> > +         !sbi_probe_extension(SBI_EXT_SRST))
> > +             return 0;
> > +
> > +     handler = register_sys_off_handler(SYS_OFF_MODE_RESTART,
> > +                                        SYS_OFF_PRIO_FIRMWARE,
> > +                                        sbi_srst_reboot, NULL);
> > +     if (IS_ERR(handler))
> > +             pr_warn("Failed to register SBI SRST restart handler: %ld\n",
> > +                     PTR_ERR(handler));
> > +
> > +     handler = register_sys_off_handler(SYS_OFF_MODE_POWER_OFF,
> > +                                        SYS_OFF_PRIO_FIRMWARE,
> > +                                        sbi_srst_power_off, NULL);
> > +     if (IS_ERR(handler))
> > +             pr_warn("Failed to register SBI SRST poweroff handler: %ld\n",
> > +                     PTR_ERR(handler));
> > +
> > +     return 0;
> >  }
> > +device_initcall(sbi_srst_sys_off_init);
> >
> >  /**
> >   * sbi_probe_extension() - Check if an SBI extension ID is supported or not.
> > @@ -677,11 +704,7 @@ void __init sbi_init(void)
> >               if (sbi_spec_version >= sbi_mk_version(0, 3) &&
> >                   sbi_probe_extension(SBI_EXT_SRST)) {
> >                       pr_info("SBI SRST extension detected\n");
> > -                     register_platform_power_off(sbi_srst_power_off);
> >                       srst_power_off = true;
> > -                     sbi_srst_reboot_nb.notifier_call = sbi_srst_reboot;
> > -                     sbi_srst_reboot_nb.priority = 192;
> > -                     register_restart_handler(&sbi_srst_reboot_nb);
> >               }
> >               if (sbi_spec_version >= sbi_mk_version(2, 0) &&
> >                   sbi_probe_extension(SBI_EXT_DBCN) > 0) {
>
> Reviewed-by: Aurelien Jarno <aurelien@aurel32.net>
> Tested-by: Aurelien Jarno <aurelien@aurel32.net>
Thanks for your testing.
>
> --
> Aurelien Jarno                          GPG: 4096R/1DDD8C9B
> aurelien@aurel32.net                     http://aurel32.net
Thanks
-Anand
