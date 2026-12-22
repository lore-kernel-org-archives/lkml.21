Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797965148;
	b=0es63DmDfHJXCkBANdLYrtaB+pVcnp3UCes1r3PzciWXLk/8uB2K3smmFniMNCjWfaGa
	 Ff3EsUWnVjljuzc3jmfJUXaX9WeI4FKCPb5h0hN16DQWEQ410GiM+VV54CQ9tTaywO+vy
	 TCKLtFmfWqwMDHj4My8TmchzkN2RokdWeXPhDTOmT9DVoJ4eETsSUTU0mzRWiUrtrSgnk
	 iQbUlf1Inu6ahv3B8yrWBe1tP/byfdKb9nmLk9VtwpIDMSoOmE+DlBR+4iOOLrtVGdeEi
	 IOl7fJmBG61fpqAmdHFBODBqMiijUHo3rvUhPFpfQfD3Eu0/uTQsWWQmHSH8h5i84Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DP3J2JuBU3T9MAWwBf4HRTTnujfrOzorngfqBIqN4YY=;
	b=Ic203BEIaNtlFUyX313ImwU9aUP3FJiPwc/AOTS165gGtmX1aaJANoD76aW5Y+BUT1sH
	 8t1C6Yi9FYJCnp5mOmFVTYqy9Vax6lUNMMQ23PZfQIKAXCpcbvbxBBTuN+SSina5efxYZ
	 Z3ku6UW2/JV+m6/Lf2BVQAax3NXeoTMpwMwORcbNStt8nGXt2ipoK7iz0f3N3EWnjcSek
	 MMA7s5SIScVqX+5jMzYGZkd69r5UkybQQpIQZhV4r+uLbg1aOyBH3jfS9HR9KDckAOPFQ
	 E4TXkuVPBfZOmoW1LNq23wwiv0JArJ2A0qbbpMJb7+sYLRav/6Q2rWFr4owT4dOit2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XWnoE1GX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54857606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54857606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XWnoE1GX
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso306813f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:45:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797965146; cv=none;
        d=google.com; s=arc-20260327;
        b=ar6m+t0Wajx2wDGiBlem1Ugla1tkM5HVUqfuu3wxt/886cZx3Ky6GbfTA147Ft72Pf
         DVYriRbw2daTZ0x/dL6A5tHDBWsHg2//IjND/HKG0MuhNbbbnp43YlxbS9X7DCoxTUc7
         IFf5JEUNah35F/mIqwlQmWAStEefAVDpS5sq8eggh2QyuFT+IHA77nydGDCseaNvthEX
         JrBmT01Jm9H4G4B0rU4TSAlgDgvFeqH/UGq7fMSeLhK7xU/uUZt1rLEPn7PeuPwP3mL5
         JDTvzDLipadrTmaRmIPDgxbquBNf7KsPAdCM17aIRRdcmaNHVrj12ks2LUXMm5ZYeCXk
         bKnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DP3J2JuBU3T9MAWwBf4HRTTnujfrOzorngfqBIqN4YY=;
        fh=uBFKaN7xoqYp5+7QTDDY+4lIB32iyZnh6KtoEn8WCoE=;
        b=f0c3mk2xMyZNLBMlHLHIiXlZuN5DturZ6tUPCb6uuGBl14xKtjZZuXeWbhKmTH/+vl
         zF1aksbNKkUoTPAsrO1G9/uLPjhrpdn0n0D/GeEJVgx1xjqiu7FS659F8dUjzTYQPhVh
         Sjr7hpjBSsruVE+0VH/7CUBWT/a5zHj5uss1gSm3GqurhRETOXKZnGA6sse0ZJ9v8Dvy
         7KfWFh+aQhUs0beRvWBypX0u+RYGUnduoV++wBvm+VrxwqDXSuV0U671lNfKv0BL2ey/
         JbbRHO8VHIqmU1NB1FjoLQW9PKy0yyr++bRVwBa39Kb2uhfJ060v5ciT3wPaLtsQc8ap
         r1bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797965146; x=1798569946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DP3J2JuBU3T9MAWwBf4HRTTnujfrOzorngfqBIqN4YY=;
        b=XWnoE1GX6r69tuGqdBba5Ulb2pFiqW0hgjbvDpBEH9Y243N8ixoSWccaFGk+8MkfXm
         xFKRJ7xjm/WvmTwA70SbXE5mPV9MkX4Cm85j58+HReqE3b5G20vaOie8xtfciEt1VU6J
         apflMGO9DpDzBbKkpSKyOjTGDcboc+Y0PP2IkALdCiuKduZG5JEw5GkIaUB9c0MGLkqn
         IBTukfzj9BU78F9EYXoIMA/WHeM2GrbjCpyUYe3AiNwOl1y1J68VcEabZ0+4zQosSve/
         4zTCmwmGw2TMEr6WNyCpDzH3F7CCS7VKvk5LTDsy/oYXmNSEFnsr4P5tm/vWYTm+8bcq
         kTQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965146; x=1798569946;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DP3J2JuBU3T9MAWwBf4HRTTnujfrOzorngfqBIqN4YY=;
        b=KFJq15PYtXuaGl1Lk/SXEJTe/oOAZ+A9ubEH8QX5EqFxg7O8sTRHAEzWJ7s8fk/W0n
         Ri7YyQvjpMCBDlhHIkab6WUqs1QEzO0tf7QpSbzE6zuOVEQ8BOLphLArH17dOSNm0XZC
         fIB0N2yO+GUqjC20vH6nea1XPCv/nwBOryUr2TBhplFG65HqtJ2EMFcVhQXUOdrAw60R
         ciAMRcmI6NMW6BgMSQR9rSSTj6IUONnq5Fb5NwDa+w2X87xirwSKLwfDrEAkFIRsxHyy
         gmlz59elCKaYHJ6764JPwcjs2Gub8kIVUMXkKBStbCaNGUE8fQTL+yrmscj+EOYKM0Y6
         13Pg==
X-Forwarded-Encrypted: i=1; AL+hErEjp7eDCDXPcoqKys6XnDz5AkVSwJbxXHE733TcTNV9ghDE7JjGMTWc6rH+B/svK3zbVEPPBU5LH4zeiDk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv50tEqtTZE9sbXTzGF7X0RQXDfpIjZAJf+0lYhkNgWaqLbVjn
	EgtQJifthmw1VCaXe66aT4B6huHazqi3NZr0NRab7ShySyjkUIzvmf6RuP/vzWpUUXXrJzUnVXU
	xpK6gOpsp8ddAxWdA2SDIXoIVXZbcpdo+fChcEo2/
X-Gm-Gg: AZFdTZeZYD8gGi6cCZaFUixxFd04rT1f94DyGhNupz+b5N4YiAttTQdxKZpzQlWZz81
	ofa68dV29EahB2Id2SpT3HhJ3nDi+NLTs2dg+H3WR+yRcdvA2/fD5XctF9eDRUrxcVwYSt2/nMs
	wSLT85iBitraZkeHrzORh8gqQHbJpPPR25VzfuTOuXr2Wrni9dgKn6ku2BT4utr9rgEVSd2jw8d
	8pW0tFUACVUpDRON8TYnbharGcrPHuy/FF45kpwqtH5w5muuTORKZr/kG6f9i+cET0RzAGaJIbX
	zP46rOjfb/6DdlmzGoNnt/xlFe03Z7NOSXYLqVQ9VDBUM3ms6be45Qzu0b/mXz8WQ65YS4AuqOa
	Shalp//h3va1xttQm3A6t4vdhyXFfA/E0FWHC6o+LOxCrdpUT4Udbnz7Sq2o2razz2KyNHzzNYt
	dK+zgXXAhxy11iOiU8mPuPLVpn0eeoFxEiQQHQUSbCFmDcegWI
X-Received: by 2002:a05:6000:4555:b0:4ce:4963:cbe3 with SMTP id
 ffacd0b85a97d-4effbcc8e12mr4230579f8f.17.1797965144909; Tue, 22 Dec 2026
 10:45:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222001432.2966576-1-weihsu@google.com> <aynQ0gwcyI9qBzrD@google.com>
In-Reply-To: <aynQ0gwcyI9qBzrD@google.com>
From: Wei-chung Hsu <weihsu@google.com>
Date: Tue, 22 Dec 2026 10:45:32 -0800
X-Gm-Features: Aa3M54rKRitjS-pzfuyibAyKIyXeg5f1bEP8hLB3RcnJehEBBbOVOG2Y8bQtUEI
Message-ID: <CAAaw+0W9d4mU3iOVZYCCqcX9-8+3VTNGPLWygC0nrnWES8n6-A@mail.gmail.com>
Subject: Re: [PATCH bpf-next] bpf, arm32: Implement 32- and 64-bit BPF_ATOMIC JIT
To: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Russell King <linux@armlinux.org.uk>, 
	Puranjay Mohan <puranjay@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 5:22=E2=80=AFPM Kuan-Wei Chiu <visitorckw@gmail.com=
> wrote:
>
> Hi Wei-chung,
>
> On Tue, Dec 22, 2026 at 12:14:31AM +0000, Wei-chung Hsu wrote:
> > Implement BPF_STX | BPF_ATOMIC | BPF_W and BPF_STX | BPF_ATOMIC | BPF_D=
W
> > (BPF_ADD, BPF_AND, BPF_OR, BPF_XOR with and without BPF_FETCH, BPF_XCHG=
,
> > and BPF_CMPXCHG) in arch/arm/net/bpf_jit_32.c. Unhandled atomic opcodes
> > (such as BPF_LOAD_ACQ / BPF_STORE_REL) continue to fall through to
> > notyet.
> >
> > Use C atomic32/atomic64 wrapper helpers matching the existing
> > jit_udiv64 / jit_mod64 helper pattern in arch/arm/net/bpf_jit_32.c (and
> > similar to MIPS32's emit_atomic_r64() helper calls). Dispatching via C
> > helpers covers all 32-bit ARM sub-architectures uniformly (ARMv5/ARMv6
> > with CONFIG_GENERIC_ATOMIC64, ARMv6K/ARMv7-A ldrex/strex and
> > ldrexd/strexd, SMP/UP barriers, OABI/EABI, and Thumb-2 interworking)
> > without duplicating sub-arch assembly loops in the JIT.
>
> Hmm, I'm curious how much divergence there would actually be across
> sub-arches if we emitted native instructions directly. IIUC, jit_udiv64
> and MIPS32's emit_atomic_r64() use helpers because those 32 bit
> platforms don't have straightforward native 64 bit instructions for
> those operations.
>
> Regards,
> Kuan-Wei
>
> >
> > Non-fetching atomics (BPF_ADD/AND/OR/XOR without BPF_FETCH) dispatch to
> > atomic_*() / atomic64_*() instead of atomic*_fetch_*() to avoid
> > unnecessary full memory barriers (dmb ish) on counter updates.
> > jit_atomic64_cmpxchg() takes (u64 old, u64 new_val, atomic64_t *ptr) so
> > both 64-bit arguments occupy r0:r1 and r2:r3 and ptr sits at [sp+0]
> > identically under EABI and OABI while keeping sp 8-byte aligned.
> >
> > Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
> > CONFIG_BPF_JIT_ALWAYS_ON=3Dy:
> > - Verified all 20 32-bit and 64-bit BPF_ATOMIC operations, positive and
> >   negative imm8m offsets (+16, -8), non-imm8m offset (+1032), R0
> >   aliasing, and stacked registers on bpf-next via BPF_PROG_TEST_RUN
> >   (29/29 passed).
> > - Also verified all 148 BPF_ATOMIC vectors in Linux 7.3's test_bpf.ko
> >   (basic ops, side effects, 32-bit src zext preservation, all register
> >   combinations, and all operand magnitudes): 148/148 jited:1 PASS.
> > - Compile-tested arch/arm/net/bpf_jit_32.o with W=3D1 across ARMv7 (ARM=
,
> >   Thumb-2, UP, CONFIG_FRAME_POINTER) and ARMv5 (multi_v5_defconfig with
> >   CONFIG_GENERIC_ATOMIC64=3Dy).
> >
> > Signed-off-by: Wei-chung Hsu <weihsu@google.com>
> > ---
> >  arch/arm/net/bpf_jit_32.c | 245 +++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 244 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
> > index 16ae9c435..b728cf41c 100644
> > --- a/arch/arm/net/bpf_jit_32.c
> > +++ b/arch/arm/net/bpf_jit_32.c
> > @@ -7,6 +7,7 @@
> >   * Copyright (c) 2011 Mircea Gherzan <mgherzan@gmail.com>
> >   */
> >
> > +#include <linux/atomic.h>
> >  #include <linux/bpf.h>
> >  #include <linux/bitops.h>
> >  #include <linux/compiler.h>
> > @@ -256,6 +257,111 @@ static s64 jit_smod64(s64 dividend, s64 divisor)
> >       return dividend - q * divisor;
> >  }
> >
> > +/* Wrappers for 32-bit and 64-bit eBPF atomic operations */
> > +static void jit_atomic32_add(u32 val, atomic_t *ptr)
> > +{
> > +     atomic_add(val, ptr);
> > +}
> > +
> > +static void jit_atomic32_and(u32 val, atomic_t *ptr)
> > +{
> > +     atomic_and(val, ptr);
> > +}
> > +
> > +static void jit_atomic32_or(u32 val, atomic_t *ptr)
> > +{
> > +     atomic_or(val, ptr);
> > +}
> > +
> > +static void jit_atomic32_xor(u32 val, atomic_t *ptr)
> > +{
> > +     atomic_xor(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_fetch_add(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_fetch_add(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_fetch_and(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_fetch_and(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_fetch_or(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_fetch_or(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_fetch_xor(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_fetch_xor(val, ptr);
> > +}
> > +
> > +static u32 jit_atomic32_xchg(u32 val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_xchg(ptr, val);
> > +}
> > +
> > +static u32 jit_atomic32_cmpxchg(u32 old, u32 new_val, atomic_t *ptr)
> > +{
> > +     return (u32)atomic_cmpxchg(ptr, old, new_val);
> > +}
> > +
> > +static void jit_atomic64_add(u64 val, atomic64_t *ptr)
> > +{
> > +     atomic64_add(val, ptr);
> > +}
> > +
> > +static void jit_atomic64_and(u64 val, atomic64_t *ptr)
> > +{
> > +     atomic64_and(val, ptr);
> > +}
> > +
> > +static void jit_atomic64_or(u64 val, atomic64_t *ptr)
> > +{
> > +     atomic64_or(val, ptr);
> > +}
> > +
> > +static void jit_atomic64_xor(u64 val, atomic64_t *ptr)
> > +{
> > +     atomic64_xor(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_fetch_add(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_fetch_add(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_fetch_and(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_fetch_and(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_fetch_or(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_fetch_or(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_fetch_xor(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_fetch_xor(val, ptr);
> > +}
> > +
> > +static u64 jit_atomic64_xchg(u64 val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_xchg(ptr, val);
> > +}
> > +
> > +/*
> > + * Keep both u64 arguments first so old sits in r0:r1, new_val sits in
> > + * r2:r3, and ptr is passed at [sp+0] identically under both EABI and =
OABI.
> > + */
> > +static u64 jit_atomic64_cmpxchg(u64 old, u64 new_val, atomic64_t *ptr)
> > +{
> > +     return (u64)atomic64_cmpxchg(ptr, old, new_val);
> > +}
> > +
> >  static inline void _emit(int cond, u32 inst, struct jit_ctx *ctx)
> >  {
> >       inst |=3D (cond << 28);
> > @@ -1490,6 +1596,140 @@ static inline void emit_push_r64(const s8 src[]=
, struct jit_ctx *ctx)
> >       emit(ARM_PUSH(reg_set), ctx);
> >  }
> >
> > +static int emit_a32_atomic(const s8 dst[], const s8 src[], s16 off, s3=
2 imm,
> > +                        bool is_dw, struct jit_ctx *ctx)
> > +{
> > +     const s8 *tmp =3D bpf2a32[TMP_REG_1];
> > +     const s8 *tmp2 =3D bpf2a32[TMP_REG_2];
> > +     const s8 *rs;
> > +     s8 rd32;
> > +     u32 fn;
> > +
> > +     switch (imm) {
> > +     case BPF_ADD:
> > +             fn =3D is_dw ? (u32)jit_atomic64_add : (u32)jit_atomic32_=
add;
> > +             break;
> > +     case BPF_ADD | BPF_FETCH:
> > +             fn =3D is_dw ? (u32)jit_atomic64_fetch_add :
> > +                          (u32)jit_atomic32_fetch_add;
> > +             break;
> > +     case BPF_AND:
> > +             fn =3D is_dw ? (u32)jit_atomic64_and : (u32)jit_atomic32_=
and;
> > +             break;
> > +     case BPF_AND | BPF_FETCH:
> > +             fn =3D is_dw ? (u32)jit_atomic64_fetch_and :
> > +                          (u32)jit_atomic32_fetch_and;
> > +             break;
> > +     case BPF_OR:
> > +             fn =3D is_dw ? (u32)jit_atomic64_or : (u32)jit_atomic32_o=
r;
> > +             break;
> > +     case BPF_OR | BPF_FETCH:
> > +             fn =3D is_dw ? (u32)jit_atomic64_fetch_or :
> > +                          (u32)jit_atomic32_fetch_or;
> > +             break;
> > +     case BPF_XOR:
> > +             fn =3D is_dw ? (u32)jit_atomic64_xor : (u32)jit_atomic32_=
xor;
> > +             break;
> > +     case BPF_XOR | BPF_FETCH:
> > +             fn =3D is_dw ? (u32)jit_atomic64_fetch_xor :
> > +                          (u32)jit_atomic32_fetch_xor;
> > +             break;
> > +     case BPF_XCHG:
> > +             fn =3D is_dw ? (u32)jit_atomic64_xchg : (u32)jit_atomic32=
_xchg;
> > +             break;
> > +     case BPF_CMPXCHG:
> > +             fn =3D is_dw ? (u32)jit_atomic64_cmpxchg :
> > +                          (u32)jit_atomic32_cmpxchg;
> > +             break;
> > +     default:
> > +             return -EFAULT;
> > +     }
> > +
> > +     rd32 =3D arm_bpf_get_reg32(dst_lo, tmp[1], ctx);
> > +     if (off !=3D 0) {
> > +             int off_imm =3D off > 0 ? imm8m(off) : imm8m(-(s32)off);
> > +
> > +             if (off_imm >=3D 0) {
> > +                     emit(off > 0 ? ARM_ADD_I(tmp[1], rd32, off_imm) :
> > +                                    ARM_SUB_I(tmp[1], rd32, off_imm), =
ctx);
> > +             } else {
> > +                     emit_a32_mov_i(tmp[0], off, ctx);
> > +                     emit(ARM_ADD_R(tmp[1], rd32, tmp[0]), ctx);
> > +             }
> > +     } else if (rd32 !=3D tmp[1]) {
> > +             emit(ARM_MOV_R(tmp[1], rd32), ctx);
> > +     }
> > +
> > +     if (is_dw) {
> > +             rs =3D arm_bpf_get_reg64(src, tmp2, ctx);
> > +             if (rs !=3D tmp2) {
> > +                     emit(ARM_MOV_R(tmp2[1], rs[1]), ctx);
> > +                     emit(ARM_MOV_R(tmp2[0], rs[0]), ctx);
> > +             }
> > +     } else {
> > +             s8 rs32 =3D arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
> > +
> > +             if (rs32 !=3D tmp2[1])
> > +                     emit(ARM_MOV_R(tmp2[1], rs32), ctx);
> > +     }
> > +
> > +     emit(ARM_PUSH(CALLER_MASK), ctx);
> > +
> > +     if (imm =3D=3D BPF_CMPXCHG) {
> > +             if (is_dw) {
> > +                     emit(ARM_MOV_R(ARM_R2, tmp2[1]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R3, tmp2[0]), ctx);
> > +                     /*
> > +                      * tmp[1] (r6) < tmp[0] (r7), so pushing both pla=
ces
> > +                      * ptr at [sp+0] and keeps sp 8-byte aligned acro=
ss
> > +                      * EABI and OABI.
> > +                      */
> > +                     emit(ARM_PUSH(BIT(tmp[1]) | BIT(tmp[0])), ctx);
> > +             } else {
> > +                     emit(ARM_MOV_R(ARM_R1, tmp2[1]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R2, tmp[1]), ctx);
> > +             }
> > +     } else {
> > +             if (is_dw) {
> > +                     emit(ARM_MOV_R(ARM_R0, tmp2[1]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R1, tmp2[0]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R2, tmp[1]), ctx);
> > +             } else {
> > +                     emit(ARM_MOV_R(ARM_R0, tmp2[1]), ctx);
> > +                     emit(ARM_MOV_R(ARM_R1, tmp[1]), ctx);
> > +             }
> > +     }
> > +
> > +     emit_mov_i(ARM_IP, fn, ctx);
> > +     emit_blx_r(ARM_IP, ctx);
> > +     if (is_dw && imm =3D=3D BPF_CMPXCHG)
> > +             emit(ARM_ADD_I(ARM_SP, ARM_SP, 8), ctx);
> > +
> > +     if (imm & BPF_FETCH) {
> > +             emit(ARM_MOV_R(tmp2[1], ARM_R0), ctx);
> > +             if (is_dw)
> > +                     emit(ARM_MOV_R(tmp2[0], ARM_R1), ctx);
> > +             else if (!ctx->prog->aux->verifier_zext)
> > +                     emit(ARM_MOV_I(tmp2[0], 0), ctx);
> > +     }
> > +
> > +     emit(ARM_POP(CALLER_MASK), ctx);
> > +
> > +     if (imm & BPF_FETCH) {
> > +             const s8 *ret_reg =3D (imm =3D=3D BPF_CMPXCHG) ?
> > +                                 bpf2a32[BPF_REG_0] : src;
> > +             if (is_dw) {
> > +                     arm_bpf_put_reg64(ret_reg, tmp2, ctx);
> > +             } else {
> > +                     arm_bpf_put_reg32(ret_reg[1], tmp2[1], ctx);
> > +                     if (!ctx->prog->aux->verifier_zext)
> > +                             arm_bpf_put_reg32(ret_reg[0], tmp2[0], ct=
x);
> > +             }
> > +     }
> > +
> > +     return 0;
> > +}
> > +
> >  static void build_prologue(struct jit_ctx *ctx)
> >  {
> >       const s8 arm_r0 =3D bpf2a32[BPF_REG_0][1];
> > @@ -1866,7 +2106,10 @@ static int build_insn(const struct bpf_insn *ins=
n, struct jit_ctx *ctx)
> >       /* Atomic ops */
> >       case BPF_STX | BPF_ATOMIC | BPF_W:
> >       case BPF_STX | BPF_ATOMIC | BPF_DW:
> > -             goto notyet;
> > +             if (emit_a32_atomic(dst, src, off, imm,
> > +                                 BPF_SIZE(code) =3D=3D BPF_DW, ctx))
> > +                     goto notyet;
> > +             break;
> >       /* STX: *(size *)(dst + off) =3D src */
> >       case BPF_STX | BPF_MEM | BPF_W:
> >       case BPF_STX | BPF_MEM | BPF_H:
> > --
> > 2.98.0.rc2.307.g244b56dba8-goog
> >
> >

Hi Kuan-Wei,

On Mon, Dec 21, 2026 at 5:22 PM Kuan-Wei Chiu <visitorckw@gmail.com> wrote:
> Hmm, I'm curious how much divergence there would actually be across
> sub-arches if we emitted native instructions directly. IIUC, jit_udiv64
> and MIPS32's emit_atomic_r64() use helpers because those 32 bit
> platforms don't have straightforward native 64 bit instructions for
> those operations.

Good question. On 32-bit ARM there are three distinct sub-arch atomic
implementations in arch/arm/include/asm/atomic.h:

- ARMv5 (< v6): no ldrex/strex at all (uses raw_local_irq_save/restore
  for 32-bit and CONFIG_GENERIC_ATOMIC64 hashed spinlocks for 64-bit,
  similar to MIPS32's non-ll/sc fallback emit_atomic_r32()).
- Base ARMv6 (CPU_V6): 32-bit ldrex/strex with mcr p15 barriers, but no
  64-bit ldrexd/strexd (still CONFIG_GENERIC_ATOMIC64).
- ARMv6K / ARMv7+: 32-bit ldrex/strex and 64-bit ldrexd/strexd with
  dmb ish under CONFIG_SMP (or no barrier on UP / SMP_ON_UP).

In addition, arch/arm/net/bpf_jit_32.h currently has no ldrex/strex/
ldrexd/strexd/dmb/mcr encoders, and native 64-bit BPF_CMPXCHG needs
three 64-bit even/odd register pairs live simultaneously (old, new,
loaded) plus the address and strexd status register (8 GPRs), which
exceeds the two scratch pairs (TMP_REG_1/TMP_REG_2) without spilling
registers anyway.

That said, emitting native ldrex/strex inline for 32-bit BPF_W atomics
on ARMv7+ (keeping the C helpers as the fallback for ARMv5, ARMv6, and
64-bit ops, similar to MIPS32's cpu_has_llsc split) is definitely
feasible as a follow-up optimization if profiling warrants it. Starting
with uniform C helpers keeps initial BPF_ATOMIC support compact across
all ARM sub-architectures.

(I will also address the sashiko-bot finding on bpf_insn_maybe_misaligned()
for PTR_TO_MEM atomics in v2.)

Thanks,
Wei-chung
