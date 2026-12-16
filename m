Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797419515;
	b=IEB+uJQIPm6r9vfOcR+9NN9L4xZPYv9JO2+Tn6kJwJKLVCPlwnS7vw8qm9PKhFu1PVP3
	 I8idQhcl6U7xns7QL1oXiyiq1e9LiBW3daIahYqFyUCsUKrx1ZZxumx/0PLBu6X1pecoI
	 xCP98ktKgvb9SvcFxa/9HPFsJBOvoJSxYX5/9cfDWMb2KX3UVue/M2ly23x7NE5hX8rWA
	 0pPPuUnQBNgF6XqaYWYL9kMtY0o3O+MB9vyPIlMklfwCpkCfPXBfi+YFgoO/Ke3W7jwZ+
	 SYB1z85LjUWAEciKdJuV/zEHRGqraTHsdY3RzmfSgOC6dJA5a2xGFBbTSY+wXUA7Dlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
	b=BKN1578/fNNHq0HvCnWd74pazAnv5UxsL6tfnuhellciVMpnvaaH1SBanAeKkOzDa8Ea
	 TI3RCTTP/rZxTNcCadORvdwt3x2tQq7E7ukwrGv+O6+HWWTvD7GqPC1GwmgKh0PJi9/Dd
	 UX/31p2kQ0hNo24phJSHeS8ki9I1YExLdMXa0imjBvumbrCk5MhKVwZlQ8Y/ANHM4EVws
	 4TD5aZql1S21y85riCy92SyIxIDKTDyf33KB0+yi2wFf+5TEEsnz5n772yCWaRA3LWGvx
	 HptqDoJ/sMQDW4q3gbk3VBjKek+IPYEmw7S/+p0Is/sYczcs+SKVl9hbgUs59DYpmYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="jw1+s+7/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC1E606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC1E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jw1+s+7/
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4cde21f3efcso1061986fac.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:11:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797419513; cv=none;
        d=google.com; s=arc-20260327;
        b=LNYqsrUrxkn5os7bVyXj067fp0cuolor1hFCez9VlWLgctfoBZHHX3JxzPpdQ+HuzB
         gPA3HhnQPn53lIL2zHBUe15egJJ+xhPOTIiMojZNtKnbwcXKrxGDru7FXTVi4nMuOc2g
         Z5hGYiFA85hei7ZvI3SxxaFFoAzaRyHDtlNP/HiAvLLwpRGOi14vN5tiVs38MT9yPVUI
         gUUWt6yIqnVaC/syCiZ9OF39ysLQhNkj5UM7B3eLqS0yKdEq06s1o5rO3YEl+d8Dc9jt
         VI4G+RAW/g7Hkn9RN277Zegwnn6FScoxXaARwRDYUZawHf9YYNz/U9/ihrzoN5DwOdP+
         CrMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        fh=mjzSwE2rEugye8qDkgqzqN7SfTKYvrq508hZQtelP5A=;
        b=ID9qXj4QKcqsro0VKDecrtcGPbBLwx3zk3ueyrEYFRI7bRsmFpGnn55aXTNfCrhJaK
         jHSyuIAYsjUIymYm9yFkgvNk6haYqdFCMrjqMrzudfnRD6vZsiksdAjC3WIZMG4gdDU9
         fdrncpvaS/goD2b0q1DX0+QJ35p63SInj0UyVtyAj/WjS8QJMEz6O+Wmah2RKDsJ+Png
         nZVN3zKgcAITbS9jACsOunHJ+fURTQFW8XCqsvvbBkB3SQjgLaCN9SgGMrIX5t1nUgue
         wJr1aZNIVq2usglD3sqzswZ83yAOR9DQE/w8BdzYll5AcaofbZHZHFxUHT1ZdvBIvi91
         /EDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797419513; x=1798024313; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        b=jw1+s+7/AHkcHraGRglWY6o4x1NARRmF3UKPvYsG8G4i2Ntxa8I3kpff0wUm7REIuc
         rVoCdyYP1qykXcYZv3Xv6WGajViObvvBrR6YIkvpVwkr8FGGR0GipwUAkbbnSQ9KPp/4
         agrN2ouRJCemhxtcTRCQIk3y7tSDnLIgfB1YhZodKfhvIjAa3wNuxVyfDLBuPTsoF4LW
         vSMzuD4tGHuvOLQdqHGAqpC0HnMxe0WRsuBfjWjffxtKpSxIPviKuxrySaS2/GlAR3Nm
         oxScprcxGONH+I0LTVSLB3BWexRi14OtChNMjVTqvK5vL6B9oqkzu1WTrsAKzbOjsWOc
         Dn2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419513; x=1798024313;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        b=oZpCdp/3TParwyOJqJlspwQDUYzjaDCVY5pHsv5ViE5VpRrFV9bn2ZyAPe1N2Eaxmx
         bgSqYx2L0shtFXy8Q8WUpXVLsj2oyfsdVs/CWcC/UubhJgSvOrIiDU5o3IDOkypZ0Ogs
         JgF+/7lpQzsFNceRiolqqGrMrN2KEXXlqiJxAeqiJAii114ijptFZDGAUeAE91zLApjz
         471kqwrXfdcibsr73qgmPUsti3Zytjq8Gd/JL0poPJi53KBS7D15EwOQ3JjGP6LmXlrH
         SRCF984ITPrpKDmK7fI+wT3XCI6k6b1fm86ovx8I57xUkrdSesE0B3TWyQmCS+/cFgtu
         Ktzg==
X-Forwarded-Encrypted: i=1; AL+hErEB0iw3T00a2ZmZAn3PlxdUpuwhY/5sTT7z4ctFWifMCmdrkhSTsCsCVIERCNXRvuNevrYtVzbrJL9sq5s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHmuQLf4UzrOBlwTMzHnxOtPzcExXtRKpSdbGnItrVw7kjn0sM
	nWAojjkrsDvWK+MR5rAdgV/LZ5N6YZ2HBo8Q2EiQwfcubikFIBngIZoiCPTa7JJ4rHsGQrI1YZy
	8LnzELG0aCoxzEYgRkaON7ffB8nBY52eDbaHQ2S8uNw==
X-Gm-Gg: AZFdTZef3a1/AGwubDwctDsBhl39IW+pSMWWRJfLEfD6PqwohyBnB5HJjTj+6OMrYG6
	KgUXiIeWz7kKKwEAG/yOi3wqTIZL/Rz6+tAzTCn7c3h8XRwBMWPYavA8e46RsNW+bYluJ/BRO9r
	Dg6t2UvmUeuHDeNUC/L+oeCPom1SMHb3m4N934MnP1Rs9aZVW6TZEWutMzgTDOMvbxolv5zkiPn
	qI/qPvfryXCihQzDAlpKhdMGT4mOoWUZ44dWnmiARNFJutvPexHCrJa/ZPf1toeexUcXGQk1cU4
	be+wMagZWYU4MIqASwjaoQs77d6XhsKsvhsrc43KnPS8LQzasjxKLsElvZmExe483mu2JVBmoHD
	VVyL4JT28Vs19CJ06aLq4brP0nu/WPBCtU4RZH3tsBwT5sw1MfPumxbbdXBcyqw3Z
X-Received: by 2002:a05:6820:a008:b0:6f5:467a:aedb with SMTP id
 006d021491bc7-71f57554d37mr1582985eaf.6.1797419513447; Wed, 16 Dec 2026
 03:11:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
 <20261208034923.62248-1-cuiyunhui@bytedance.com> <20261208090837.37fbdabf@pumpkin>
In-Reply-To: <20261208090837.37fbdabf@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 16 Dec 2026 19:11:41 +0800
X-Gm-Features: Aa3M54qLKpMXhQ9BQ0mzv7mYQJWsrKgvVgJhUuXiNVDxFYvcWX4TP2MCs-otgPs
Message-ID: <CAEEQ3w=_5+BzuHK94doGyxK_DPgQyPbs2mXK_=eXetzJrAN3Sg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] riscv: clean up AMOCAS handling in
 this_cpu cmpxchg
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Tue, Dec 8, 2026 at 5:08=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Tue,  8 Dec 2026 11:49:23 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > The native-width and subword AMOCAS paths duplicate the per-CPU address
> > handling and operand constraints. This is a cleanup suggested in review=
,
> > with no functional change.
> >
> > Factor out the shared assembly while preserving the expected-value
> > input/output constraint and helper interfaces.
> >
> > Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%40=
bytedance.com?part=3D8
> > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > ---
> > Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
> > preemptible this_cpu cmpxchg operations".
> >
> >  arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++-----------------
> >  1 file changed, 24 insertions(+), 27 deletions(-)
> >
> > diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/p=
ercpu.h
> > index 275abdd1c5a76..1bb2d7e5d992d 100644
> > --- a/arch/riscv/include/asm/percpu.h
> > +++ b/arch/riscv/include/asm/percpu.h
> > @@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsig=
ned long val)          \
> >  __PERCPU_8_16_XCHG_CASE(8, .b)
> >  __PERCPU_8_16_XCHG_CASE(16, .h)
> >
> > +#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)         \
> > +do {                                                                 \
> > +     __PCPU_OP_CONTEXT();                                            \
> > +                                                                     \
> > +     asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,           \
> > +                                     pcpu_offset)                    \
> > +             ".option push\n"                                        \
> > +             ".option arch, +" isa "\n"                              \
> > +             "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"           \
> > +             ".option pop\n"                                         \
> > +             __PCPU_GPRS_END(gprs)                                   \
> > +             : [gprs] "=3Dm" (__ti->pcpu_gprs),                       =
 \
> > +               [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),        =
   \
> > +               [ret] "+&r" (ret_arg)                                 \
> > +             : [pcpu_offset] "m" (__ti->pcpu_offset),                \
> > +               [pcp] "r" (pcp_arg), [new] "r" (new_arg)              \
> > +             : "memory");                                            \
> > +} while (0)
> > +
>
> Don't believe everything the AI bots suggest :-)
>

Thanks for the suggestion. The duplication noted by Sashiko is real,
and you're right that the current helper hides the operand constraints
from the call sites.

> This adds back hidden arguments.
> Something like:
> #define AMOCAS(sfx, ...) \
>         ".option push\n"        \
>         ".option arch +zacas +zabha\n"  \
>         "amocas" #sfx ", " #__VA_ARGS__ "\n"    \
>         ".option pop\n"
> with the define below then having:
>         AMOCAS(sfx, %[ret], %[new], 0(%[addr]))
> would factor out most of the repeated mess.
>
> Although for grepability passing amocas_sfx through instead of
> pasting on the suffix wouldn't do any harm.
> In which case the name of the define could be more generic.
>

The helper is used only internally, defines its own context and
temporary variables, and takes explicit data arguments. Keeping the
common constraints in one place also keeps the call sites concise.
Does that sound reasonable to you?

Thanks,
Yunhui

> The ".option arch" is there to stop the assembler rejecting the opcode.
> It can't matter if all the possible extensions are always requested
> provided the same version of the assembler adds them all.
>
> David
>
> >  #define __PERCPU_CMPXCHG_CASE(sz, sfx)                                =
       \
> >  static __always_inline unsigned long                                 \
> >  __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,    \
> >                          unsigned long new)                           \
> >  {                                                                    \
> > -     __PCPU_OP_CONTEXT();                                            \
> >       u##sz ret =3D (u##sz)old;                                        =
 \
> >                                                                       \
> >       if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&                       \
> >           IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&                   \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {        \
> > -             asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcp=
u_offset)\
> > -                     ".option push\n"                                \
> > -                     ".option arch, +zacas\n"                        \
> > -                     "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"   \
> > -                     ".option pop\n"                                 \
> > -                     __PCPU_GPRS_END(gprs)                           \
> > -                     : [gprs] "=3Dm" (__ti->pcpu_gprs),               =
 \
> > -                       [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),=
   \
> > -                       [ret] "+&r" (ret)                             \
> > -                     : [pcpu_offset] "m" (__ti->pcpu_offset),        \
> > -                       [pcp] "r" (pcp), [new] "r" ((u##sz)new)       \
> > -                     : "memory");                                    \
> > +             __PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);    \
> >       } else {                                                        \
> > +             __PCPU_OP_CONTEXT();                                    \
> >               const long cmp =3D (long)(s##sz)(u##sz)old;              =
 \
> >               unsigned long rc;                                       \
> >                                                                       \
> > @@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, uns=
igned long old,        \
> >           IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&                   \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&        \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {        \
> > -             __PCPU_OP_CONTEXT();                                    \
> > -                                                                     \
> > -             asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcp=
u_offset)\
> > -                     ".option push\n"                                \
> > -                     ".option arch, +zacas, +zabha\n"                \
> > -                     "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"   \
> > -                     ".option pop\n"                                 \
> > -                     __PCPU_GPRS_END(gprs)                           \
> > -                     : [gprs] "=3Dm" (__ti->pcpu_gprs),               =
 \
> > -                       [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),=
   \
> > -                       [ret] "+&r" (ret)                             \
> > -                     : [pcpu_offset] "m" (__ti->pcpu_offset),        \
> > -                       [pcp] "r" (pcp), [new] "r" ((u##sz)new)       \
> > -                     : "memory");                                    \
> > +             __PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,         \
> > +                             (u##sz)new);                            \
> >       } else {                                                        \
> >               __PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);       \
> >               const unsigned long old_field =3D                        =
 \
> > @@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128 o=
ld, u128 new)
> >  #undef __PERCPU_8_16_OP_CASE
> >  #undef __PERCPU_XCHG_AMO_CASE
> >  #undef __PERCPU_8_16_XCHG_CASE
> > +#undef __PERCPU_AMOCAS
> >  #undef __PERCPU_CMPXCHG_CASE
> >  #undef __PERCPU_8_16_CMPXCHG_CASE
> >  #undef __PCPU_8_16_LRSC_CONTEXT
> >
> > base-commit: 3e9715c757358569d1fadd1231c04667139d0055
>
