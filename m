Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424205;
	b=0jEEOwyV87UWzEa3f4ZVD72uL4NaOmxMrnOSWF1LgdJPQKV7bZw0nTH/QbCJTSjj2Xoq
	 zx5vVbaEUgDcMbnQDh5lH0Ltrofk/lgPLYKnnmDmXs4pE/lfTe69A6xBcP9CVVbNWtI0k
	 P1upKSaeK/Mlqp0PMT7NAN89VFmonNwUBjOj4S6n5Oiuc3A9vSqr3UbCSQty1ErHINzkr
	 QvZSHoB3q9ntuPjtEWJh9YjBVYyIgUsvl6xUpXzfjOf6hgXP3OZIONCPZ+cnKuf22gzAG
	 D9ITlEbK5zbtvrfN4RYaBjGR80/nlzmazPxR1x/sRShj2POxF+nNXdiPl3yYgT6IKig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+Qxxi6+Uw/RcFFnnHZNYBJb21OJYaQa34t2Rl/xYLzI=;
	b=ru94FFYFIAheYvpxyw4YKwq0gyNo0Akw7uwP9GSFuEjz36mkk2CrefXSw9Ps5UPrKOrX
	 NXLOrd67fxNV2vb4S74iFW/FWXjR3ktD8XsNqsExpnwCsllsqGd3YoLgxX+IamEEPXtgL
	 NXN0gb9XSoxDoEb5Zwb3HBVFrtSOHm/oolHuh9bVwtg+3YzniyCjwhchSm59Lj8cDhPln
	 tmIxik4bicMmmnp6vvzJa/Tqc8BOG64HbonEy4Lr5j9pByT6BkZq7WHVTiruCd/vlmjLk
	 7XfF0I9JplrMpno7GVYUh1gHjIXRP9uMNVrX6Xr+V9WnmeoWFPPHTxqTEZkTkR3f/oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PI98O9KS;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC461606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC461606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PI98O9KS
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so12167175e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424203; x=1798029003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Qxxi6+Uw/RcFFnnHZNYBJb21OJYaQa34t2Rl/xYLzI=;
        b=PI98O9KSZlAA73dFjWYGpIqb1YmpZU0D0sYxh0jV10CZbMMgDzl8fhPb+SGdwS6J8A
         GwHYKu6+wEw8IXyxnj1dqtXzSXSHyp7m607q92zJDLCuYUakdfJz8cf5agK+VaruZ9wo
         1otYPLoeTqCFYqfuNijLQuQycX4lf6+vqwrmHFHhMj/Hbp2jdzu4Pv6CD27r240i2hoq
         TW7YyGWXv8OIJjZtXQHX7ixPnvpkGUdxWUhw/Kj2Z5n05stke++nGVd3yLM2WbjE1DtB
         gf7FfKOfcyGKLoc6CSgZdsIk3Ej3sqvk5wv+n+3j/44Jp7WcLl9sKq3ENWqh5bKR2vM7
         koDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424203; x=1798029003;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Qxxi6+Uw/RcFFnnHZNYBJb21OJYaQa34t2Rl/xYLzI=;
        b=n9+ckDcDltfOKEiveCSjLIglSZDWdadXN5+KqCi8QHbgrPrOLY3dmiHtOTeConOsqU
         fbDBIncwIV2iYKSqKaS2tS6X+A1cbu+chBXg4Qhm7qIWeRA1ZL2i1/0t4EO01/DjdTz7
         0HSgdX/8XbZWAVqfDFRBcd28D+feRNu3ofLLTvgWMefrylBzyksrVz3QacE9cMRxfqRW
         YavNEP6cqCygQlJ6+Adbr6H4OdAe8kgleSdarOS323C3fEDU1KTgvKLSvKnvfVWUI1jE
         VUIh3DrKVv6y4FtPGshNb6RRuUyODXHv9E+bhZgPEErR/V0H3zEgQqqzDBcA+3cWw6aP
         vvVw==
X-Forwarded-Encrypted: i=1; AL+hErHPZJ1bLzdtNSjZCmNuJVBaZxTYZt5vqP7L8G+Mjry9anBtCSumE3OjUxIzo5hv5idml9xv/NoUN0CdCzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE47WtHXjUrGFGxtSswGh+yHMk+zJgRaf9F7RIGuLLbggkaX5XZ
	TfdvlrfyeQVAOUTNhRPwohqFPu/xx5MpFBJ6Ec06G6wf8MBykkvMThJ3
X-Gm-Gg: AZFdTZcY3nlAdum/FnL050dYo7q6wjtdZjJ9PASlsu1Qme0X7y3d6feNXE98FDaNqZ/
	jUddSHfdxdIrBQmbfDq4nDyGysotc89In0HT64J4RiGMYrEshatDbG3DkUNXtbmtaIOes/RisUE
	Ehmh/IHSAn0fsNqudCk7fWmO9Hb4mhK5Zy7+msTNm0jVod9UR16Q37U1WRRB4YysNRf0u6GKFFD
	gqlGg6pWeH2V/ZzcxAYyD0SKslzUQcfe9wwva6baf0YTeQ+X4UGXFJ8uUVF4htr29WWqEo7fNWn
	YTQobz4i4YdV9uL17AHVJXcvLbVeVnn5G7b/LwH5dfVpDuLtxE/4Ly/63X6/qYrC8BvvjBRqyvE
	QynDq3OxHQH1EGJpMYMZGzosYwEAuawtKElvoOFhHMCx4EFlnj1Mg9jvmT1ajIFvj4FzCz4QK9T
	GUNU0SyfSYUpaKsXgO2MV08q6wfV2bQKzIG1B5t0SVMuIBcMFc7VVlUHq2w32LGM/2T74A9T6Yf
	k1PbO51oyGQLDCV5x065tvRYE0cRKbkq779jb2NAmyrR2REZScwCOGsErCPpKq97MJxb0EZxQaU
	Qxdb34BGv/CJMKs0LdlQYnT4h9sJb0k+KA0R40/KZFw4ACwR6gasDjHmFKY1WW7Jqs0LaXUImUx
	MirFi0PZpIiUH
X-Received: by 2002:a05:600c:8716:b0:4bc:2616:6f91 with SMTP id 5b1f17b1804b1-4bd92e47f4bmr46183385e9.25.1797424202866;
        Wed, 16 Dec 2026 04:30:02 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm150916375e9.1.2026.12.16.04.30.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:30:02 -0800 (PST)
Date: Wed, 16 Dec 2026 12:29:59 +0000
From: David Laight <david.laight.linux@gmail.com>
To: yunhui cui <cuiyunhui@bytedance.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
 alex@ghiti.fr, dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
 oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com,
 puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net,
 jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com,
 thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk,
 rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com,
 debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com,
 menglong8.dong@gmail.com, cyrilbur@tenstorrent.com,
 wangruikang@iscas.ac.cn, atishp@rivosinc.com, apatel@ventanamicro.com,
 arnd@arndb.de, nathan@kernel.org, nick.desaulniers+lkml@gmail.com,
 morbo@google.com, justinstitt@google.com, qingfang.deng@siflower.com.cn,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org,
 llvm@lists.linux.dev
Subject: Re: [External] Re: [PATCH] riscv: clean up AMOCAS handling in
 this_cpu cmpxchg
Message-ID: <20261216122959.0ef7e94d@pumpkin>
In-Reply-To: <CAEEQ3w=_5+BzuHK94doGyxK_DPgQyPbs2mXK_=eXetzJrAN3Sg@mail.gmail.com>
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
	<20261208034923.62248-1-cuiyunhui@bytedance.com>
	<20261208090837.37fbdabf@pumpkin>
	<CAEEQ3w=_5+BzuHK94doGyxK_DPgQyPbs2mXK_=eXetzJrAN3Sg@mail.gmail.com>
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

On Wed, 16 Dec 2026 19:11:41 +0800
yunhui cui <cuiyunhui@bytedance.com> wrote:

> Hi David,
>=20
> On Tue, Dec 8, 2026 at 5:08=E2=80=AFPM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > On Tue,  8 Dec 2026 11:49:23 +0800
> > Yunhui Cui <cuiyunhui@bytedance.com> wrote:
> > =20
> > > The native-width and subword AMOCAS paths duplicate the per-CPU addre=
ss
> > > handling and operand constraints. This is a cleanup suggested in revi=
ew,
> > > with no functional change.
> > >
> > > Factor out the shared assembly while preserving the expected-value
> > > input/output constraint and helper interfaces.
> > >
> > > Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%=
40bytedance.com?part=3D8
> > > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > > ---
> > > Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
> > > preemptible this_cpu cmpxchg operations".
> > >
> > >  arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++---------------=
--
> > >  1 file changed, 24 insertions(+), 27 deletions(-)
> > >
> > > diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm=
/percpu.h
> > > index 275abdd1c5a76..1bb2d7e5d992d 100644
> > > --- a/arch/riscv/include/asm/percpu.h
> > > +++ b/arch/riscv/include/asm/percpu.h
> > > @@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, uns=
igned long val)          \
> > >  __PERCPU_8_16_XCHG_CASE(8, .b)
> > >  __PERCPU_8_16_XCHG_CASE(16, .h)
> > >
> > > +#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)        =
 \
> > > +do {                                                                =
 \
> > > +     __PCPU_OP_CONTEXT();                                           =
 \
> > > +                                                                    =
 \
> > > +     asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,          =
 \
> > > +                                     pcpu_offset)                   =
 \
> > > +             ".option push\n"                                       =
 \
> > > +             ".option arch, +" isa "\n"                             =
 \
> > > +             "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"          =
 \
> > > +             ".option pop\n"                                        =
 \
> > > +             __PCPU_GPRS_END(gprs)                                  =
 \
> > > +             : [gprs] "=3Dm" (__ti->pcpu_gprs),                     =
   \
> > > +               [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),      =
     \
> > > +               [ret] "+&r" (ret_arg)                                =
 \
> > > +             : [pcpu_offset] "m" (__ti->pcpu_offset),               =
 \
> > > +               [pcp] "r" (pcp_arg), [new] "r" (new_arg)             =
 \
> > > +             : "memory");                                           =
 \
> > > +} while (0)
> > > + =20
> >
> > Don't believe everything the AI bots suggest :-)
> > =20
>=20
> Thanks for the suggestion. The duplication noted by Sashiko is real,
> and you're right that the current helper hides the operand constraints
> from the call sites.

Imagine you are looking at the code in a few months time and can't
really remember why you wrote it that way.
Then think about how easy it is to see what it does and how it does it.

Chasing through too many #defines can just make life more painful
than strictly necessary.

David

>=20
> > This adds back hidden arguments.
> > Something like:
> > #define AMOCAS(sfx, ...) \
> >         ".option push\n"        \
> >         ".option arch +zacas +zabha\n"  \
> >         "amocas" #sfx ", " #__VA_ARGS__ "\n"    \
> >         ".option pop\n"
> > with the define below then having:
> >         AMOCAS(sfx, %[ret], %[new], 0(%[addr]))
> > would factor out most of the repeated mess.
> >
> > Although for grepability passing amocas_sfx through instead of
> > pasting on the suffix wouldn't do any harm.
> > In which case the name of the define could be more generic.
> > =20
>=20
> The helper is used only internally, defines its own context and
> temporary variables, and takes explicit data arguments. Keeping the
> common constraints in one place also keeps the call sites concise.
> Does that sound reasonable to you?
>=20
> Thanks,
> Yunhui
>=20
> > The ".option arch" is there to stop the assembler rejecting the opcode.
> > It can't matter if all the possible extensions are always requested
> > provided the same version of the assembler adds them all.
> >
> > David
> > =20
> > >  #define __PERCPU_CMPXCHG_CASE(sz, sfx)                              =
         \
> > >  static __always_inline unsigned long                                =
 \
> > >  __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,   =
 \
> > >                          unsigned long new)                          =
 \
> > >  {                                                                   =
 \
> > > -     __PCPU_OP_CONTEXT();                                           =
 \
> > >       u##sz ret =3D (u##sz)old;                                      =
   \
> > >                                                                      =
 \
> > >       if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&                      =
 \
> > >           IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&                  =
 \
> > >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {       =
 \
> > > -             asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, p=
cpu_offset)\
> > > -                     ".option push\n"                               =
 \
> > > -                     ".option arch, +zacas\n"                       =
 \
> > > -                     "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"  =
 \
> > > -                     ".option pop\n"                                =
 \
> > > -                     __PCPU_GPRS_END(gprs)                          =
 \
> > > -                     : [gprs] "=3Dm" (__ti->pcpu_gprs),             =
   \
> > > -                       [off] "=3D&r" (__off), [addr] "=3D&r" (__addr=
),   \
> > > -                       [ret] "+&r" (ret)                            =
 \
> > > -                     : [pcpu_offset] "m" (__ti->pcpu_offset),       =
 \
> > > -                       [pcp] "r" (pcp), [new] "r" ((u##sz)new)      =
 \
> > > -                     : "memory");                                   =
 \
> > > +             __PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);   =
 \
> > >       } else {                                                       =
 \
> > > +             __PCPU_OP_CONTEXT();                                   =
 \
> > >               const long cmp =3D (long)(s##sz)(u##sz)old;            =
   \
> > >               unsigned long rc;                                      =
 \
> > >                                                                      =
 \
> > > @@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, u=
nsigned long old,        \
> > >           IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&                  =
 \
> > >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&       =
 \
> > >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {       =
 \
> > > -             __PCPU_OP_CONTEXT();                                   =
 \
> > > -                                                                    =
 \
> > > -             asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, p=
cpu_offset)\
> > > -                     ".option push\n"                               =
 \
> > > -                     ".option arch, +zacas, +zabha\n"               =
 \
> > > -                     "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"  =
 \
> > > -                     ".option pop\n"                                =
 \
> > > -                     __PCPU_GPRS_END(gprs)                          =
 \
> > > -                     : [gprs] "=3Dm" (__ti->pcpu_gprs),             =
   \
> > > -                       [off] "=3D&r" (__off), [addr] "=3D&r" (__addr=
),   \
> > > -                       [ret] "+&r" (ret)                            =
 \
> > > -                     : [pcpu_offset] "m" (__ti->pcpu_offset),       =
 \
> > > -                       [pcp] "r" (pcp), [new] "r" ((u##sz)new)      =
 \
> > > -                     : "memory");                                   =
 \
> > > +             __PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,        =
 \
> > > +                             (u##sz)new);                           =
 \
> > >       } else {                                                       =
 \
> > >               __PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);      =
 \
> > >               const unsigned long old_field =3D                      =
   \
> > > @@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128=
 old, u128 new)
> > >  #undef __PERCPU_8_16_OP_CASE
> > >  #undef __PERCPU_XCHG_AMO_CASE
> > >  #undef __PERCPU_8_16_XCHG_CASE
> > > +#undef __PERCPU_AMOCAS
> > >  #undef __PERCPU_CMPXCHG_CASE
> > >  #undef __PERCPU_8_16_CMPXCHG_CASE
> > >  #undef __PCPU_8_16_LRSC_CONTEXT
> > >
> > > base-commit: 3e9715c757358569d1fadd1231c04667139d0055 =20
> > =20

