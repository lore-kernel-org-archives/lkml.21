Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413727;
	b=L3mkYwPWcQ6NCVmBux3WErv6TJnHxnWCdEbfjG2TxQHN373uwz8vgd4bZamWp18gToWv
	 J/fAhsGwEKozPy5NhoyDAK5bBCls1zbzZAGm2qHYtINJ3TGYbZiSU6Qnu6EuAtGDi8bvS
	 8ZPVmlVFXWf4tCeFb8jqbC0mN84Kwh9ikluw0qtsxZhUj49ROYfF2qFoqRYcNKnA9AMvB
	 i0TefZsUqumKC33X6hZfxs3H+AZ0ji//SE/EmE7FuMDK8cSLRSQGRUFvUaAWHF2C0cHvL
	 GTIlfxbejBKTSc0ky0yvq5KsxEZ1JKhKrlmZR6l+atFFX1PauRBX0whO9F86tXBoeZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=A5yfw2hP7w0dcTFyyd8H86BdibDzjyjtx4x37VXeIPI=;
	b=enQhDfUV8Pg/Y2jFQH3jEoaokuC27hlEa9AnoYTf4TB8pTf4TR6pskSASwWMGQARFfjW
	 rHTKrOgvjk58yDjFop8vA5EUXGI8peSjfw/kzJpHU7OwGsx6erEgniE8J5vU2ymbbhOQv
	 7fdbtMZaY2Ze7YjEwebT9y4Or7e26/p+b1HN+yzhFNdJD4aOgnrr3MLb+jredSe1gnzE2
	 t14Ij6tYkqI7Bv7gzgdwk+gcWu3ryqqzCD6boOH917SdPS4+p5rCfMk7xxMImFsFDAN8+
	 bMNJPBFjjCgqTB3aI9TLurVwh9kRI6iriy1Mj+mI8PBB54y3R17xZL5Q/zVMrA4eBUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKdM2Ik6;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3119F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3119F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKdM2Ik6
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so12504925e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413725; x=1798018525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A5yfw2hP7w0dcTFyyd8H86BdibDzjyjtx4x37VXeIPI=;
        b=AKdM2Ik6U0o5C4iohS+G0AE+zD3/x5YwNoBMM+I6nFGkMN+w03mlQBK8TgF0yne267
         7+No55+vfjh0R7WMmlT90nLy4rFMhdEfOTKEb8eno8TywTrpG7kwCZ/wdjtMnzXPsJPQ
         92sXiEX1o3KjvQBNsAaLIL41ntdVCcR/7eyI1RpRebmJ5hT9YrDfQzCw6EAsZsuaj5Zf
         KHHlcS2yhHmUk1ushXAt7Y6lBnoTGH7jFXFXXhNhznxlCPvXpJPtV/9vOgUxBBBzwOFW
         zt/X6+60ScPtfMhfVjTjABoa/yOg+Z6w+9fhCIMA1Kqx23gdWW52Ta8Nki5zISxJr6Si
         Y8+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413725; x=1798018525;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5yfw2hP7w0dcTFyyd8H86BdibDzjyjtx4x37VXeIPI=;
        b=VFhbXJ8Msw9DGeoJ3rOQic9vx/++NeQXpHn+IVF+jz5SqHOnSILEVNK442xIV9kHQ/
         vEbUId9k7a47WVP7xl7bMefyEotlV5YBgCBG+yNs1Rk2YQBDvCIkK/F4I45UIv++ejQQ
         RSGkPlDciLmhSwePie6/zbWVMM7/VJhvoSAeMIuDm6c1Gdq9yDBZH4T6CixRGfKO9QYr
         IWkIkKJDOJEd7QGeoAqArvH7zpKj7b7A8blo0yB7upeiGiWSKgXaGas+XhzkAuIRv0Nq
         QpwEd9uHiTCc1GPpQXXQ3pd52nnAwwdJbxcH0tF5l1KrkqcXUMnUPeKyB3RnnoZjZZzE
         VEtg==
X-Forwarded-Encrypted: i=1; AL+hErH7HYtkB+Klx4es+MU8FTyBV65E28NszNhYOH+0DdPNOMWVv4UCQpDnjOkoHoYON7J+0YwavobYi0V3/Bg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFycDKSvEp3ruFfrBi6oAHWccgh7mIfB8IIj25IyKl+K16rB3ma
	aqNTyKOSHdvfkMXXx1SYSc/UOvxJgkxPRMyJGeaJp1nmmPOaNmN9LCqH
X-Gm-Gg: AZFdTZfB7dCNDMaPSdKjSEW9sN26ukAmMAtz8HvMVpyozxgfCEnWgJXhHKjKrwpHJBU
	pB/i10Ugs0ywaQadguOpnMb6Qkxgx7cgorDthu1syhQOulyAgWVw6sK+n2J4Mm8kNoalpBGTWo5
	gEPOoiM5mH1FJcCAW9aTSqr95jDwbYLnuuW0QN2QKLylMUgqZmxQO3WoEx2M7wVhsQviroszH1V
	tPTRoUAZcSvZK6wOqRAIiqAsDVP/mfug1uynx3Dr6TIVOXaeV9niuuh8jJsK+vUh27hzlbYUK/i
	trrWuVpuj0B20BwG0mczNEeCwgOHd69MPt/yYybAWQF5N3z2+P62ireEvQaEW/rcIq7/sFJtxrs
	WlKVOWcR/Cs2Iuv9DC9I++/p0kuUg6MGO8DdRbHLMcNrgyoBrBxzRQPcO34Vu8TwtJ52m4RmbYF
	45WAI7VIccCru3C33N2IbgjY0amSkU21NLIMkmT42x3eOptok6d9VIjy6wELH3egCeMeFhuBhvj
	lRfrRo8XCs2JHH42xQejRFZT6Z+VkKe0DTGT6jk4aT/t2nrmaUngNdls3K8nHCju+c1C//tPKWI
	GjSbXo1eQdddRo6IlfEFwoHRm8y8iNgJkyB4wLZaZyv8Z6Dn4+ztvxOdEc8SDco89q35p5THkcq
	r9LwsT8AG3/E=
X-Received: by 2002:a05:600c:4f86:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bd936d290fmr34417905e9.31.1797413725497;
        Wed, 16 Dec 2026 01:35:25 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm123562735e9.13.2026.12.16.01.35.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:35:25 -0800 (PST)
Date: Wed, 16 Dec 2026 09:35:24 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Nylon Chen <nylon.chen@sifive.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Shuah
 Khan <shuah@kernel.org>, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, Zong Li
 <zong.li@sifive.com>
Subject: Re: [PATCH 0/2] riscv: Add support for vector misaligned load/store
Message-ID: <20261216093524.01043e0a@pumpkin>
In-Reply-To: <CAHh=Yk9G-FcYkLP7RKjK9sEh=S5nsGHZHrjPTW=agMHNCXX0kQ@mail.gmail.com>
References: <20261116-riscv-vector-misaligned-v1-0-6c4d0ca905b7@sifive.com>
	<20261117131227.3919c5bd@pumpkin>
	<CAHh=Yk9G-FcYkLP7RKjK9sEh=S5nsGHZHrjPTW=agMHNCXX0kQ@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 11:24:38 +0800
Nylon Chen <nylon.chen@sifive.com> wrote:

> David Laight <david.laight.linux@gmail.com> =E6=96=BC 2026=E5=B9=B411=E6=
=9C=8817=E6=97=A5=E9=80=B1=E4=BA=8C =E4=B8=8B=E5=8D=889:12=E5=AF=AB=E9=81=
=93=EF=BC=9A
> >
> > On Mon, 16 Nov 2026 23:38:36 -0800
> > Nylon Chen <nylon.chen@sifive.com> wrote:
> > =20
> > > This series adds emulation support for misaligned RISC-V vector
> > > load/store instructions, which may currently fault/trap without being
> > > handled on hardware that does not provide misaligned vector memory
> > > access support.
> > >
> > > Patch 1 implements the trap handler, with emulators for vector
> > > load/store covering unit-stride, strided, indexed (ordered and
> > > unordered), segment, whole-register, and fault-only-first forms, for
> > > both user and kernel mode traps. =20
> >
> > I'd have thought that the cost of emulation would so high that you
> > really don't want to be doing it at all.
> > I guess you can't stop userspace (they'll just wonder why their optimis=
ed
> > vector functions perform so badly), but I cant see any reason for fixing
> > up faults in kernel space.
> >
> > David =20
> Hi David,
>=20
> Fair point. I'll remove general kernel-mode emulation in the next
> revision and restrict fixups to traps originating from userspace.
> The boot-time vector misalignment probe's special kernel trap path will r=
emain.
>=20
> Without this patch, if hardware does not handle vector misaligned
> accesses and firmware delegates the trap to S-mode rather than
> emulating it, Linux has no vector fixup path and the task may receive
> SIGBUS. The S-mode handler would be an opt-in fallback.
>=20
> I'll add a user-visible Kconfig option, separate from speed probing
> and disabled by default.
> I'll investigate whether PR_SET_UNALIGN(PR_UNALIGN_SIGBUS) should
> apply to vector faults; today these controls are available only when
> scalar misaligned accesses are emulated on all CPUs, so I'll check
> whether vector support should be generalized or documented as a
> limitation.
>=20
> One Kconfig question: should this option remain available with
> RISCV_M_MODE? In M-mode/no-MMU configurations, Linux may be the first
> software layer to receive the trap rather than relying on an M-mode
> firmware handler. I have not tested that configuration. Should the
> option remain available there, or should the initial series target
> S-mode only?

No idea, I know nothing about riscv ...

David

> > =20
> > >
> > > Patch 2 adds a kselftest exercising these code paths across the
> > > various vector instruction forms and element widths. =20

