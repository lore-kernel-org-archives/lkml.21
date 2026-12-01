Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121301;
	b=Itl0MutFMCix80zY/ue9JeY+y2gEPqyHGQTDrP6xKyA1uU3JKnPZMqGDeIKkyc1GZHpF
	 VxQY0wodYp7aCuhYDI88N5mByZoSZ8m9C6LBr0SdHHGzDtaochmHk0H0m4hgYjSmlIvm7
	 mAOJ33xsf3gSF/VYyy8rXLjgXnlA4EkZ/yro2CzNUeMKkvMl5ydPzmsPezYzhU5tPdsdI
	 F57H/Xk3X1AuQ50tyn4P1V7Uz8QItf4dcUKIcXP2u1g9tn1PaZ1SQEeoBXf5tEmokrMro
	 x5cCmbD8e1guWp7WVHj+2549XXnOWjRo7WsdmF2wFcoBRzS3VU2aze0xajUYQ8UflYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ELk3vSt+82dHwi2Y8un4aJk8hHOKfWlmWdGmtw4G1H8=;
	b=AemRYL3DSHivBsmHBmFkJ933IAXCDI8wkG7iQBvaa0dN5FNxyhLyAGFe5hSqpVN/P0RY
	 8jjT2iQs6Id/PccKFqkrzvV/z+h2IlzVZB232/yr3X4GX4r3x16k0E8mZUbhdmHnz/dpM
	 pXs2q9DNIpcgX08CDJ1Kw2DujXXdU1LFuPOgbdo8Ygv4VmIDvKtvFyQ5Tdy8P68g2UFXp
	 XfZ8pCL83g3ggZdt75qBp6BEAYjdidJ38Z3BSktZ43aQAz4hq/vHdbPeIbgN0M0WhUuqx
	 oqYCavFPZKys4kbyI3Wnm/C0iT2u32pk+fBo8yMkF6YN9FYD1Fhn2Q2wKg08txu2wJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cT/J6XdJ";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17064606A680
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17064606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cT/J6XdJ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso82293305e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796121298; x=1796726098; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ELk3vSt+82dHwi2Y8un4aJk8hHOKfWlmWdGmtw4G1H8=;
        b=cT/J6XdJnPFWF+MiN9SHeH6OVt4efJPoo4DgxNVY6VVl0E2cZmkXcrAK1g5ZIO3x9z
         gduPXI5P1WezKUEdWcDQJbfoZHksWt2PJq67DXpr1+jdw+cp1PwFdRiLLzo/REe3K2S6
         EdZYvc7pejf6rU2OkYAA/Ix53RzqbPmFB/o/nBTi2sS3vuXzEA6vHeSx/3jwOVEQgPGX
         e86JwRdjVobqF2wA79fO+3t1NpVvt638vH+bvWWWrXgoFrWps4YtFacA8CyRYOa8mqBg
         KhWYXnEl5pvYJuqkAcFDdn7/4PWiFIyFgU5l4NYOeiJDiGpatTawtp4/nMpJWGwMqHVp
         l2TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121298; x=1796726098;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ELk3vSt+82dHwi2Y8un4aJk8hHOKfWlmWdGmtw4G1H8=;
        b=FhewT0JRppbEpDaoPQVneJ5sY7AfefVG7jTMcOovaP6tIn4IOPlyZ4JnYfx/iGd4q3
         rEErifZKAPGwPctCgWtqDgQEi1KwkOFLqcS/RD2hiFf0xJ3Fd9fjqG2t4dtdhx1jNoTa
         unxs9VfyLK0yar8BJgGyP5QK7fEOVR1ZZ40WVxm7vtwT1+FVwZe77DvZFq4ZRONJDIdc
         B+tU7JXrM502ZJHUqZmBBBwA+49rn/thf72UL2G1LaGd5ma/IXAxKy0bgnOichvSk0os
         KUrly6iQ1VHaW5D5tEvEcHITG/vtpGqQ8DgudK4pUVG7HkgOicOVg58w6byb7sIAtLWU
         V+cQ==
X-Forwarded-Encrypted: i=1; AL+hErF6Zr7s7OkFS0Owr8Blul5pgyvEWpjAjAQTcpOBNAjeygxmLFrIDCb+7wfXcodrjgvqjWk/jWxPxKMwt6A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RB5YSz57HXY6sOcl52GlKRAOJ5T4ECrxik5Z8+YOUV6jO+e3l
	tl2D6TVIuhQLir2DJ4fYMPMa8wK5dBbCpaEXf7lN9KoyV1IUx0ZSHXsy
X-Gm-Gg: AZFdTZeDL3lU5LH6DH6NyfDQJrg2uHbGZDl/zSg8NrHTkdwvvNxf3EOLxbHKjqkT5xg
	WK9eZOm1P/2RgurKLwHVrdMjSDC/qmEUfIR06Pw/tSJtJbl2taL7tU2/qk7bSn8RPeEZfPUpZ9p
	gYtc9vV/I2aV2v3ZyVZp0oPh2SO0Yp7lCPICEU/aM/FltWCJnP7TY/Z/XmdOn9ibWdgeh3FpFrl
	/om5tu7pMm0b1Ul3RfqUfcBBf/eY3WjPGsDKkXUygIWVulBdSioSmsjV0fuv2VEv7PHUAAwGXiF
	9+tyxkt4Rkpls3qcmlDScFfbqmV0I+QJMjEBEwbAT9VjLNgeskUnOjfHTW+Gw0vTQdWg5CoCMv4
	3ULwvT+r8pXDILHAkGs3GZt8wNw1cPI8Q1Y+MrWE8ocOe95NbVBZNSwFFWisYdxwmonGDRyIBAY
	3t2RpfPgQJ3s82QPt4MD55MDWokfzrJSmfTAaG1cS3qPeGd/WKpD77x6oZIbnkc38cMwROZxdBW
	G3/iVtl0bsjjGbotS73svfwcq/YYTh1GXdj0hQrAPsjqJIQlTyKPlJ8PdJ304OohY8lqmPJ8Pq5
	s0hWGxWnVmLp8dBf+EmAPcNL2lSAOGIc5mp+3UcS9F1WnQXSefQfykBz815j8z6Z
X-Received: by 2002:a05:600c:483:b0:4bb:a9f7:681 with SMTP id 5b1f17b1804b1-4bba9f70685mr252792045e9.3.1796121298284;
        Tue, 01 Dec 2026 02:34:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm72101474f8f.16.2026.12.01.02.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:34:57 -0800 (PST)
Date: Tue, 1 Dec 2026 10:34:56 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "Nysal Jan K.A." <nysal@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
 Jeevitha Palanisamy <jeevitha@linux.ibm.com>, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas
 Piggin <npiggin@gmail.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan Chancellor
 <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill
 Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Andrew
 Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Andreas Larsson
 <andreas@gaisler.com>, Usama Arif <usama.arif@linux.dev>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261201103456.57c4a5ab@pumpkin>
In-Reply-To: <20261130220123.1cb380db@pumpkin>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
	<20261130220123.1cb380db@pumpkin>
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

On Mon, 30 Nov 2026 22:01:23 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> On Mon, 30 Nov 2026 18:58:11 +0100
> "Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:
>=20
> > Le 25/11/2026 =C3=A0 18:40, Nysal Jan K.A. a =C3=A9crit=C2=A0: =20
> > > Implement arch_cmpxchg128() and arch_cmpxchg128_local() for 64-bit
> > > little-endian PowerPC (POWER8 and later) using the lqarx and stqcx.
> > > instructions.
> > >=20
> > > This enables HAVE_CMPXCHG_DOUBLE, which allows SLUB to use the lockle=
ss
> > > __update_freelist_fast() path and provides kmalloc_nolock() required =
by
> > > BPF task-local storage and arena allocations.
> > > Select HAVE_ALIGNED_STRUCT_PAGE to ensure 16-byte alignment for struct
> > > page as required by quadword load/store instructions.
> > >=20
> > > The lqarx and stqcx. instructions require a consecutive even/odd
> > > register pair, with the most significant 64 bits in the even register
> > > and the least significant 64 bits in the odd register. Leverage GCC's
> > > PTI mode variable attribute to allow the compiler to allocate suitable
> > > register pairs. On little-endian, the halves are swapped to match the
> > > memory layout.
> > >=20
> > > Link: https://github.com/linuxppc/issues/issues/463
> > > Link: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D106895
> > > Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
> > > ---
> > >   arch/powerpc/Kconfig                   |  8 ++++
> > >   arch/powerpc/include/asm/cmpxchg.h     | 60 +++++++++++++++++++++++=
+++
> > >   arch/powerpc/platforms/Kconfig.cputype |  3 ++
> > >   3 files changed, 71 insertions(+)
> > >=20
> > > diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> > > index c3b6cd655606..79cda056dfc4 100644
> > > --- a/arch/powerpc/Kconfig
> > > +++ b/arch/powerpc/Kconfig
> > > @@ -15,6 +15,9 @@ config CC_HAS_PCREL
> > >   	# do pcrel yet.
> > >   	def_bool PPC64 && CC_IS_GCC && $(cc-option, -mcpu=3Dpower10 -mpcre=
l)
> > >  =20
> > > +config CC_HAS_PTI_MODE_VAR_ATTR
> > > +	def_bool $(success,echo 'void foo(void) { unsigned __int128 u128 __=
attribute__((__mode__(PTI))); }' | $(CC) -x c - -c -o /dev/null)
> > > +
> > >   config 32BIT
> > >   	bool
> > >   	default y if PPC32
> > > @@ -214,6 +217,7 @@ config PPC
> > >   	select GENERIC_PCI_IOMAP		if PCI
> > >   	select GENERIC_SMP_IDLE_THREAD
> > >   	select HAS_IOPORT			if PCI
> > > +	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_END=
IAN && CC_HAS_PTI_MODE_VAR_ATTR
> > >   	select HAVE_ARCH_AUDITSYSCALL
> > >   	select HAVE_ARCH_HUGE_VMALLOC		if HAVE_ARCH_HUGE_VMAP
> > >   	select HAVE_ARCH_HUGE_VMAP		if PPC_RADIX_MMU || PPC_8xx
> > > @@ -234,6 +238,7 @@ config PPC
> > >   	select HAVE_ARCH_SECCOMP_FILTER
> > >   	select HAVE_ARCH_TRACEHOOK
> > >   	select HAVE_ASM_MODVERSIONS
> > > +	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN &=
& CC_HAS_PTI_MODE_VAR_ATTR
> > >   	select HAVE_CONTEXT_TRACKING_USER
> > >   	select HAVE_C_RECORDMCOUNT
> > >   	select HAVE_DEBUG_KMEMLEAK
> > > @@ -341,6 +346,9 @@ config PPC_BARRIER_NOSPEC
> > >   config PPC_HAS_LBARX_LHARX
> > >   	bool
> > >  =20
> > > +config PPC_HAS_LQARX
> > > +	bool
> > > +
> > >   config EARLY_PRINTK
> > >   	bool
> > >   	default y
> > > diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/includ=
e/asm/cmpxchg.h
> > > index dbb50c06f0bf..b3164c3c0b81 100644
> > > --- a/arch/powerpc/include/asm/cmpxchg.h
> > > +++ b/arch/powerpc/include/asm/cmpxchg.h
> > > @@ -6,6 +6,7 @@
> > >   #include <linux/compiler.h>
> > >   #include <asm/synch.h>
> > >   #include <linux/bug.h>
> > > +#include <linux/types.h>
> > >  =20
> > >   #ifdef __BIG_ENDIAN
> > >   #define BITOFF_CAL(size, off)	((sizeof(u32) - size - off) * BITS_PE=
R_BYTE)
> > > @@ -617,6 +618,65 @@ __cmpxchg_u64_acquire(u64 *p, unsigned long old,=
 unsigned long new)
> > >   }
> > >   #endif
> > >  =20
> > > +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> > > +union __u128_halves {
> > > +	u128 full __mode(PTI);
> > > +	struct {
> > > +		u64 low, high;
> > > +	};
> > > +};
> > > +
> > > +#define __CMPXCHG128(name, entry_mb, exit_mb)			\
> > > +static __always_inline u128					\
> > > +__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> > > +{								\
> > > +	union __u128_halves tmp, r, o =3D { .full =3D (old) };	\
> > > +								\
> > > +	__asm__ __volatile__ (					\
> > > +	entry_mb						\
> > > +"1:     lqarx   %[r],0,%[ptr]\n"				\
> > > +"       xor     %L[t],%L[r],%[ol]\n"				\
> > > +"       xor     %[t],%[r],%[oh]\n"				\
> > > +"       or.     %[t],%[t],%L[t]\n"				\
> > > +"       bne-    2f\n"						\
> > > +"       mr      %L[t],%[n]\n"					\
> > > +"       mr      %[t],%L[n]\n"					\
> > > +"       stqcx.  %[t],0,%[ptr]\n"				\
> > > +"       bne-    1b\n"						\
> > > +	exit_mb							\
> > > +"2:     mr      %[t],%[r]\n"					\
> > > +"       mr      %[r],%L[r]\n"					\
> > > +"       mr      %L[r],%[t]\n"					\
> > > +	: [r] "=3D&r" (r.full),					\
> > > +	  [t] "=3D&r" (tmp.full), "+m" (*p)			\
> > > +	: [ptr] "r" (p),					\
> > > +	  [ol] "r" (o.low), [oh] "r" (o.high),			\
> > > +	  [n] "r" (new)						\
> > > +	: "cc", "memory");					\   =20
> >=20
> > Why a memory clobber ? Is it to get a barrier ? Otherwise I see no=20
> > direct hidden memory modification in the sequence.
> >  =20
> > > +								\
> > > +	return r.full;						\
> > > +}   =20
> >=20
> > You get much better code if you leave the last three 'mr' to the=20
> > compiler, something like the following IIUC:
> >=20
> > diff --git a/arch/powerpc/include/asm/cmpxchg.h=20
> > b/arch/powerpc/include/asm/cmpxchg.h
> > index efd7261a4a53..1770d48a11b9 100644
> > --- a/arch/powerpc/include/asm/cmpxchg.h
> > +++ b/arch/powerpc/include/asm/cmpxchg.h
> > @@ -651,9 +651,7 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old,=20
> > u128 new)	\
> >   "       stqcx.  %[t],0,%[ptr]\n"				\
> >   "       bne-    1b\n"						\
> >   	exit_mb							\
> > -"2:     mr      %[t],%[r]\n"					\
> > -"       mr      %[r],%L[r]\n"					\
> > -"       mr      %L[r],%[t]\n"					\
> > +"2:\n"								\
> >   	: [r] "=3D&r" (r.full),					\
> >   	  [t] "=3D&r" (tmp.full), "+m" (*p)			\
> >   	: [ptr] "r" (p),					\
> > @@ -661,6 +659,10 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old,=20
> > u128 new)	\
> >   	  [n] "r" (new)						\
> >   	: "cc", "memory");					\
> >   								\
> > +	tmp.low =3D r.low;					\
> > +	r.low =3D r.high;						\
> > +	r.high =3D tmp.low;					\
> > +								\
> >   	return r.full;						\ =20
>=20
> Or even just:
> 	return (u128)r.low << 64 | r.high;
>=20
> I missed it earlier, but you don't need the instructions to
> word-swap [n] (aka new) either.
> Just get the compiler to allocate them the correct way around (aka swappe=
d).
>=20
> It does look as though your struct/union naming is wrong.
> I think the first u64 is the low numbered register and the high 64 bits
> (so doesn't really match a u128 for LE).
> So you need to do o =3D { .low =3D old, .high =3D old >> 64 }
>=20
> This is also a real function: u128 f(void *p, u128 old, u128 new).
> It looks like that uses r3 for p, r4 for old.lo, r5 for old.hi and r6/r7 =
for new.
> That doesn't help code generation, I think you need new.hi in an even num=
bered
> register.
> Actually is using _PTI here even worth the effort at all.
> Since it is a real function you know where the values start and which
> registers can be used - so just use asm to define register numbers that
> minimise the number of register-register moves and sort out an order
> for the arguments that makes life easy.
> It might mean you need a C wrapper that swaps things around.
> Something like:
> u128 _cmpxchg(u64 o_hi, u64 o_lo, u64 n_hi, u64 n_lo, u128 *p);
> #define cmpxchg128(p, old, new) ({ \
> 	u128 _old =3D old, _new =3D new; \
> 	_cmpxchg(old >> 64, old, new >> 64, new, p);})
>=20
> But maybe that isn't quite right.

I wrote that while falling asleep last night...

Let me think some more while awake.

David

>=20
>=20
> David
>=20
> >   }
> >   #else
> >=20
> >  =20
> > > +
> > > +__CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
> > > +__CMPXCHG128(_local, ,)
> > > +
> > > +#undef __CMPXCHG128
> > > +
> > > +#define system_has_cmpxchg128() 1
> > > +
> > > +#define arch_cmpxchg128(ptr, o, n)				\
> > > +({								\
> > > +	BUILD_BUG_ON(sizeof(*(ptr)) !=3D 16);			\
> > > +	__cmpxchg_u128((ptr), (o), (n));			\
> > > +})
> > > +
> > > +#define arch_cmpxchg128_local(ptr, o, n)			\
> > > +({								\
> > > +	BUILD_BUG_ON(sizeof(*(ptr)) !=3D 16);			\
> > > +	__cmpxchg_u128_local((ptr), (o), (n));			\
> > > +})
> > > +#endif
> > > +
> > >   static __always_inline unsigned long
> > >   __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new,
> > >   	  unsigned int size)
> > > diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/pl=
atforms/Kconfig.cputype
> > > index f0adbf7ecb7f..a42fd4c64159 100644
> > > --- a/arch/powerpc/platforms/Kconfig.cputype
> > > +++ b/arch/powerpc/platforms/Kconfig.cputype
> > > @@ -163,12 +163,14 @@ config POWER8_CPU
> > >   	select ARCH_HAS_FAST_MULTIPLIER
> > >   	select PPC_64S_HASH_MMU
> > >   	select PPC_HAS_LBARX_LHARX
> > > +	select PPC_HAS_LQARX
> > >  =20
> > >   config POWER9_CPU
> > >   	bool "POWER9"
> > >   	depends on PPC_BOOK3S_64
> > >   	select ARCH_HAS_FAST_MULTIPLIER
> > >   	select PPC_HAS_LBARX_LHARX
> > > +	select PPC_HAS_LQARX
> > >  =20
> > >   config POWER10_CPU
> > >   	bool "POWER10"
> > > @@ -176,6 +178,7 @@ config POWER10_CPU
> > >   	select ARCH_HAS_FAST_MULTIPLIER
> > >   	select PPC_HAVE_PREFIXED_SUPPORT
> > >   	select PPC_HAVE_PCREL_SUPPORT
> > > +	select PPC_HAS_LQARX
> > >  =20
> > >   config E5500_CPU
> > >   	bool "Freescale e5500"   =20
> >=20
> >  =20
>=20
>=20

