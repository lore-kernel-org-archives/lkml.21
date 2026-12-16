Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391491;
	b=ykGTi0Icirgs2trdJ7qLsEeu/EXg17qJBr3LDIUopw/wqvTfDC0EHOasti762EYqUbOh
	 whF1pKw9yNTB0nx+ZLlIqF/V4yNCWRS8hwWO8rAGDyuf/GRHZIeh8IiIIGHuIaruboS3J
	 84veJwUHj1UwvHcyomVoSnK832S+MitJWysPgGghxusZJjcaRRKl8upO++arYA8b5EQY5
	 gQVKgKCM2PU4+9qXD9EyUcSNP6ZkBEiWXVZOibZ/2MLfHr2FHlyQA92WTdSduq8xqIdlB
	 lGKxx7g4I1nOnGEiZBHCIzBjVoBtmT5EFIuz2XujVbelBn1Cpk2UfJGDY59pP8DzfPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WLs0LQjCII59FeFSTp99lUmKlThitRYN3TbPbG0KtCk=;
	b=e3v21BGedxgBm6Yi2rjNLc3pcDcd6gffq8eXYlITlFFJHNpy8d/MVkl69lT8fB9aYpFX
	 +VZ37uqtQm9Cskh68g+875c+F2Nmd+NBvm8hexoT6YU3BIpseT2AMzG42cnfSS6JBLl36
	 hUKCrK9Y4SrvtVrYA6gF8MJJP+iJmCMFmJWTVIqMhMwN/JHwhy/pebxG7SiJPY8Mjjlj/
	 2xdYvtwQRFTlgUIaS/Bk/d3Z4uqS5cbJUBIxkRt2HIIfAhvNPk5iU5aAe/fotKO29crwU
	 6yniCPYtai0Guy8tF4Le1SlbIy84uRBj6OHjga5fCRb+DtnV6WyBpfHb1u5wf8Cuvcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=mQka6VoN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD77606A338
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD77606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=mQka6VoN
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7cc0ccc2fddso378187137.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:24:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797391490; cv=none;
        d=google.com; s=arc-20260327;
        b=QgDCQPbWa/DoqEbiTnS+Xq9ZrFRAIWrJHcsbKyU7U23mpID76I9nxwpoq78hzSo/b7
         Y6sKvBzFdwEXRx/bHFzfy+w83bLsxrcrME+t8S574RWc/wi2NBM1dx1uCCPAdaEnBsDj
         GIxtQgwgmrQ895tEJVuR7TyuyAMUBAk5b9kazGQZR4Y/9sHZ68yKX5tPvlMFOWlWu6R0
         p+KPe+5OPVidjCHgp8zMX3wOMJbKuZNY8yEn8tA8AQl1K9lUFRB7M32ltwHpPvps/Fw3
         +bShF2u8n3qEZ8SZnYqnxyP/zIt83gZmUn4jKbbtNyBYDdUWPXGl4/9fbjgBQWZ+5GDq
         IrdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WLs0LQjCII59FeFSTp99lUmKlThitRYN3TbPbG0KtCk=;
        fh=ntt4ISaR63j3Ba6aXGMBkYEE8EKrVGFEv4Vr6QAVDTM=;
        b=m6+E84ZlAcoNYUoAsl3cB5M7ob20IYYjjrb3pbbpEc2brNe3HTV9k3lIcDLNIbLYK8
         T0X4cfcB0QS3qp7Qf/ej3Baq5gg3A5bCZGj9zVU+ygR76iGFIrM0OoPWFKQOMmKcXG7w
         QI+derbQtyDqLbMl9FTRJv5vJs6E+YBA9do+lphpG/bU9sov6gqjCXR9WCZOr0lOqXiG
         PmvaNH6m7VkB3rid3CShtl8ke/jZ2YuQ2eSTI8LGKqCwOD3ti/aizjvmkIj5jC/Bq+mp
         JAvmxlPfvO3iuMNK7bBszizfg6jTOpoq10nVb5jCmzaszMObBLFvTB3X/wNIzubJ2NVB
         uZfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797391490; x=1797996290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WLs0LQjCII59FeFSTp99lUmKlThitRYN3TbPbG0KtCk=;
        b=mQka6VoNHB8hqjnKbC6LkPpVpocEET+c7MG/Ltv0gTVJyGF4MmYvAEvqkgtwctjkCD
         hLTS6HWj0+3tg138faRx94DinHQPMdV24nJVcobBiMdtlpoWappCLCb9AiKfbOIp2EoB
         YMhChJcaANaGwvA0geFkeodTHHso1G6R1Kx/EWfaKQVIkK5oJJAxtvkhbqGDPqCUHxEs
         zVTGAq38xv2H9q8mN3X1kAT58g1vHviwTHgOg5aLFVB+0+iz5CqI3I+d/tie0cPPwjcL
         k/E1nDirX8Gf0e+p8CZkDpsL5GRcWw9gpH8hLhQvDpdpWVwQz3R1P5smkzrnv3699jmd
         iOYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391490; x=1797996290;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLs0LQjCII59FeFSTp99lUmKlThitRYN3TbPbG0KtCk=;
        b=XVLi1fnDJAbvVfHYP2MCoJIgGfCcW+DqZfRIYcHP3oHeTqG1ej3cfwNyMtuxmOdKL6
         7aXOEirkKl2LGpeKqv2EFuOzH9eUspdU8qOWvrpx5FKOQmx+LQIrCKxJ/klG3Z/vZmGh
         /jSk5Sdn4bRzN1+w2cehtzk9ft7h5c7tH8aAFsNHpquxG7Kqua2SVip6mnLr2J6uYIA+
         ohXGXcBuEQ9u8COCqwy57+bNmqyIBILWuhrxHDg/8Yqdm52z5Xb0e771ADVMQvBJ+6CZ
         rLSdyU32eIkhjbgcEg7gd9WQWG0M2eRAB2NCShzVuktov6+4asnXj95+jvHMC/sG5U9Z
         e8vw==
X-Forwarded-Encrypted: i=1; AL+hErHFNUBfdG7NNASwPhACKOVhbPWSlOgoinzPhd9Qz9i+1lrpOiUNWWM2r0WiGGNiOMTDxN+lNBNIXHsaUuw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJX7QxHPHVUryCZTK+4Ajnvswf9sozweKzAD0yq4PKp1d42PLe
	711NXk5oyacwxVpl6uvGqeoNTw1kZFM0ltylm4lnl3QfzQFB8mJ3DyJ2nI5QnaoCdtwTO0nNpRn
	hCHAL2UZjm57WoRAh77ZRno2Nv71QnyDL924mxO1kcw==
X-Gm-Gg: AZFdTZeIQD98u5VT2qRNj+XNqOJThGsyRNLthUgZ3SNTKE5AgDrrXa0YZh2vIqDeixW
	oEfpEtMbmk5ZENo/RSQB/Wbbn4zSvGGcCNLYLIzTLqHTUxgfkWnRIxMKmWUxogOMpjILZ1SxooV
	f3+QZmNUouq8VY5XhswOPaxC+DmjdCvn2hyI/SVCVkoqVv9Nya/fnfCzlbQIpl2Xdybs+3sVFDT
	5aB0QsuW3m/0RM6PqKl4xLMjfZVfezmsAh3o2Vs8NXtPv7yoQEfZ2Z+1BsC1qjeoX/2Zva3Ec0e
	P8iPA1gMNM/x8TkwDw3CZIfX0oQdoWJYZJTQbCBwMUx+doWbCcgkHJQdbYWQh13m/siGtoCREbS
	LMGOwyDT8KIWK6zdhq1ZH3jUVRiIzK/6ypt2TTLEzKmNmj118cmqREiiIub3B
X-Received: by 2002:a05:6102:4248:b0:7d2:d194:3dd7 with SMTP id
 ada2fe7eead31-7dbd03a6f85mr722409137.36.1797391490123; Tue, 15 Dec 2026
 19:24:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116-riscv-vector-misaligned-v1-0-6c4d0ca905b7@sifive.com> <20261117131227.3919c5bd@pumpkin>
In-Reply-To: <20261117131227.3919c5bd@pumpkin>
From: Nylon Chen <nylon.chen@sifive.com>
Date: Wed, 16 Dec 2026 11:24:38 +0800
X-Gm-Features: Aa3M54q4z37xJGlC0jAouxe1Am-EdtSGJgDiXAKnT2pFxmbFwGDg5hmqw_vfeHE
Message-ID: <CAHh=Yk9G-FcYkLP7RKjK9sEh=S5nsGHZHrjPTW=agMHNCXX0kQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] riscv: Add support for vector misaligned load/store
To: David Laight <david.laight.linux@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Shuah Khan <shuah@kernel.org>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Zong Li <zong.li@sifive.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

David Laight <david.laight.linux@gmail.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=
=8817=E6=97=A5=E9=80=B1=E4=BA=8C =E4=B8=8B=E5=8D=889:12=E5=AF=AB=E9=81=93=
=EF=BC=9A
>
> On Mon, 16 Nov 2026 23:38:36 -0800
> Nylon Chen <nylon.chen@sifive.com> wrote:
>
> > This series adds emulation support for misaligned RISC-V vector
> > load/store instructions, which may currently fault/trap without being
> > handled on hardware that does not provide misaligned vector memory
> > access support.
> >
> > Patch 1 implements the trap handler, with emulators for vector
> > load/store covering unit-stride, strided, indexed (ordered and
> > unordered), segment, whole-register, and fault-only-first forms, for
> > both user and kernel mode traps.
>
> I'd have thought that the cost of emulation would so high that you
> really don't want to be doing it at all.
> I guess you can't stop userspace (they'll just wonder why their optimised
> vector functions perform so badly), but I cant see any reason for fixing
> up faults in kernel space.
>
> David
Hi David,

Fair point. I'll remove general kernel-mode emulation in the next
revision and restrict fixups to traps originating from userspace.
The boot-time vector misalignment probe's special kernel trap path will rem=
ain.

Without this patch, if hardware does not handle vector misaligned
accesses and firmware delegates the trap to S-mode rather than
emulating it, Linux has no vector fixup path and the task may receive
SIGBUS. The S-mode handler would be an opt-in fallback.

I'll add a user-visible Kconfig option, separate from speed probing
and disabled by default.
I'll investigate whether PR_SET_UNALIGN(PR_UNALIGN_SIGBUS) should
apply to vector faults; today these controls are available only when
scalar misaligned accesses are emulated on all CPUs, so I'll check
whether vector support should be generalized or documented as a
limitation.

One Kconfig question: should this option remain available with
RISCV_M_MODE? In M-mode/no-MMU configurations, Linux may be the first
software layer to receive the trap rather than relying on an M-mode
firmware handler. I have not tested that configuration. Should the
option remain available there, or should the initial series target
S-mode only?
>
> >
> > Patch 2 adds a kselftest exercising these code paths across the
> > various vector instruction forms and element widths.
