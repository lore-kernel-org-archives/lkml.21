Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442447;
	b=XSBc6OQaSN/UopT1rwsUsEc3e+Q8ZRFEo907swxshoUCCUc42OHOME62lmK0swlTEUmV
	 oBDpdTX9Fx5Yn4gQj4w7nXUm/NA83L2NPiGIFoo4oB6SkoZ6OBixrUmJsgWUKuSrfPt1q
	 kqIxVUiDkDNijWK/phPjjA9YXD9xfpLaJlePTfvAoPAFY3hsFCbDorRYxQKChZqofgypI
	 mq7zox/9VVHk3+REXCMxZACYCKA3wOCKvR/3AzpKDNn+mAf/ApliZV48UQYD1aU4v58K3
	 6vxjevmsSH6ZCNSBI0yISws1rw3U3K424Mh+IZnNK0U291jZzyU105tgbF/IMehvbfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YqpXe5DBeoXZrHs2Ixt1/q6DJaMygwyePD8K3tU5zXo=;
	b=c9U9cQZEzXB4gK+BHXjKy1FKwk/pc3ECLzYp+iB6aj8NEXFgyQfi+enEsZbnQLJ/7E1Q
	 xZjf2yR+O3nxY4btpiuoLeRJo0elS5YSqGs5AL1DSo/S8C50Ca7cv1n+j3ME/kVBiN6Zn
	 qN3ooz9IfxgSWhbKWhDJZjPowzS4dWiBOZlRcZdR40PBZ8s5tNbME/SrcNPEiHBpKZc60
	 EWJkbPkvWWuBQd0Sz2SK5foRVezxm8TlhdcMmHBzSyQElvtAptrRLnbH8GLnx0gpPphKt
	 SjZ3bC0cdKOCeyvaRFcIDdS842cM80K1SobsiHfXecmGX+gQqVWaUPF/zzcc9cT8YJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9JWSzre;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A6E606A68B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A6E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9JWSzre
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so4790335e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442445; x=1798047245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YqpXe5DBeoXZrHs2Ixt1/q6DJaMygwyePD8K3tU5zXo=;
        b=B9JWSzreNpomk49WHKKrJglsQGm/kvEfl76EVLkSqFoHDAg7lN/cMu9uoEHfeeKn0B
         NZwS4a6+CbQZuVTfgk7esoDIFQmPOtKpSq6m8uTu3G6M2Sl86qCnee50fO6UWlbSSclh
         vGnB8s5oRo9ZNcIyJsMI7zBLjcN513R4xcrPxkjANjLtEgDiBL6sD/TufFOG8czr5DI5
         BUdVmNKm1gw4XltPxO/RcsIGhDbuyu+cXIn77/DQIAGuXkH4PHEpu28dv1A71F7su4yE
         3PJO0Nw5x93BadOg3UVlgAaJhxRpjZ38oeYZRdafqn8oB4gubcr0PzwR6ngoumrLuyGZ
         tDLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442445; x=1798047245;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqpXe5DBeoXZrHs2Ixt1/q6DJaMygwyePD8K3tU5zXo=;
        b=HSoJcaUjlGPbfYQKLz7xQAVLLyXzLzCv6z007Gt8szX0I7wiwNQj183OC+oxdSnmTd
         u/3lRtUtcm18F85vcHxKyaMHLB0s7oAoDrpT6QjtexaNGhWUzNJ/Z5ETtuF5UmhrKO1I
         LU5Fs8c7bbIBPdiC5jHJTCUxqEvpywAZPr400mDBT+C6GH9jfz46n6FBg3Sya/PtgZGc
         V8fQv9CTb/iaVfcOY+SVchyX/J2OBeCYHlWsCJG3VXl372VoUgyCRmIoYSZjxzDHTIbr
         OU5gpbmdaFBxaX+V2mqLQ1ciOzwDxyXS5X2rTISW3GYQhzv5o25hSfir10EBgmEOjn3N
         0/Gg==
X-Forwarded-Encrypted: i=1; AL+hErFkBlH/wiOaRx8qZwocB2mIw9Fc08CojUkjrmh5tKywR3azrFyLpfHfArs/cSSlFLhBg7THxf8aYfKgZwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4/hEtd3NeawvEpPWU7NIdFcQwWWLDfUK73OZFHXXXPfmRBbGe
	sEfsq2W1aw2FSPaUvjjksKiWwfrvrHdHQJ2txQ8+o/IxnxCVyS/5BJ2p
X-Gm-Gg: AZFdTZfgi8/cAdMsBohaJUNd++hEeKo7U7hldMD18wbCeX3JB24NGMmc5x2MgKUAATb
	qXDiAEI7eBJP07kKM2DFs8w8Mnmuj2HRhFNc299nNjzuZEL+1Fg53Ozg0s3nnxqoXJbKbvlzefh
	b78FS8/5qrgWXQFizemTyIEwOC1pseV3/PC9XhBACdYGZlchgn8056zcTGEVlwzHo2Fy5K437bI
	07QrgBv4WMp9d1FpyFZ5jjDKN2fukuxWn4DGq9eP0DtfKEMNQQc75tZBMpXmcCBjv0KP57XI3oR
	FD8eaR/zJB12Z49uKFCj8LmGY8LNbXu9k0mBJ7vHuXT3T18hKg4tqq1i+qonD2kiplgErgwfdmn
	iBPXpe0UO6tz93ey28yxKLKGid52zy3i0WGukezS/3jcfJfhCgtI9+O+dkCnOSqCLO/xZaqImSm
	lqpniiie7JrovoIiJwr5ajVKGMplZW6nG34y1KpdzAId6+1zMfYJCM+FlhpBU3aeyG1SclrnXPP
	yhBhgkcdufuDILIyru4ClumXxeKaVCHC1mG7BOhHGv7DIFZvfh6zmItXziBILld6PuR6mnypVGm
	03B9+ElWw/wy0+nCQFbuT7U57w/H2Gv0KF05TvZmVmHJlFvAuF4j9xZYOXGazNaxX6WeUhspjKG
	3oS6s7JN3tRs=
X-Received: by 2002:a05:600c:4f86:b0:4bd:812a:57e with SMTP id 5b1f17b1804b1-4bd92d24735mr66507125e9.22.1797442445394;
        Wed, 16 Dec 2026 09:34:05 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7a7sm7063471f8f.17.2026.12.16.09.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:34:04 -0800 (PST)
Date: Wed, 16 Dec 2026 17:34:03 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, Jeevitha Palanisamy
 <jeevitha@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>,
 linux-mm@kvack.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael
 Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)"
 <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan
 Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Zi Yan <ziy@nvidia.com>, "Kiryl Shutsemau (Meta)"
 <kas@kernel.org>, Kevin Brodsky <kevin.brodsky@arm.com>, Usama Arif
 <usama.arif@linux.dev>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH v2 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261216173403.51a48f29@pumpkin>
In-Reply-To: <ayKmgwz0PDn4Bebs@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
	<20261210134202.1595683-2-nysal@linux.ibm.com>
	<20261210160557.3ffb5001@pumpkin>
	<ayKmgwz0PDn4Bebs@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 21:16:34 +0530
"Nysal Jan K.A." <nysal@linux.ibm.com> wrote:

> On Thu, Dec 10, 2026 at 04:05:57PM +0000, David Laight wrote:
> > On Thu, 10 Dec 2026 19:11:47 +0530
> > "Nysal Jan K.A." <nysal@linux.ibm.com> wrote:
> >   
> > > +	/*							\
> > > +	 * lqarx/stqcx. require a consecutive even/odd register \
> > > +	 * pair for the operand, where the most and least	\
> > > +	 * significant 64-bits are in the even and odd		\
> > > +	 * registers respectively (Big-endian register layout). \
> > > +	 * PTI mode attribute gets us a register pair that	\
> > > +	 * meets these conditions.  
> > 
> > That isn't really right. Maybe:
> > 	 * lqarx/stqcx require an even/odd register pair with
> > 	 * the least significant 64 bits in the odd register
> > 	 * (on both BE and LE).
> > 	 * So the hardware does the swap for you.
> > 	 * Gcc's PTI mode allocates an even/odd pair but, on LE,
> > 	 * with the low 64bits in the odd register.
> > 	 * This is backwards (from the hardware point of view).
> > 	 * Resolve by defining a union (that only ever exists
> > 	 * as a pair of registers) that has the u64 fields swapped.
> >   
> 
> Will add this description with some minor changes.
> 
> > >    The field names in the below	\
> > > +	 * union refer to the register pair view, not memory	\
> > > +	 * order.						\
> > > +	 */							\
> > > +	union {							\
> > > +		u128 full __mode(PTI);				\
> > > +		struct {					\
> > > +			u64 high, low;				\
> > > +		};						\
> > > +	} tmp, ret;						\
> > > +								\
> > > +	__asm__ __volatile__ (					\
> > > +	entry_mb						\
> > > +"1:     lqarx   %[ret],0,%[ptr]\n"				\
> > > +"       xor     %L[tmp],%L[ret],%[old]\n"			\
> > > +"       xor     %[tmp],%[ret],%L[old]\n"			\
> > > +"       or.     %[tmp],%[tmp],%L[tmp]\n"			\
> > > +"       bne-    2f\n"						\
> > > +"       mr      %L[tmp],%[new]\n"				\
> > > +"       mr      %[tmp],%L[new]\n"				\  
> > 
> > I think you'll get better code if the above are done in C.
> > (The compiler should be able to pick the correct registers earlier.)
> > So in the 'PTI' union definition add (say):
> > 	new_pti = {.high = new >> 64, .low = new }
> >   
> 
> Wouldn't that perhaps result in the register swap for new_pti happening
> always? It might be better like you say if the compiler allocates the
> appropriate register pair earlier, thus making the swap unnecessary.
> I'll run a quick test to see if it works in practice.

You can always hope that the compiler will delete register-register moves
by changing the register used for the result of the opcode that created
the value.
While I'd always do that when writing asm, I think the compiler tends
to do forwards allocation of real registers and ends up having to do
register-register moves more often than you'd expect/hope.
On cpu that do register renaming (eg recent x86) they can be zero cost,
but they still have to be decoded and fill the I-cache.

Here it is possible that the compiler has the value in (say) r9/10
(with the 64bit parts the other way around) so it can just move r9 to r11.
(But I bet it never does that.)

> 
> > Then 'tmp' doesn't need to be 'pti', not even adjacent registers.
> > Indeed reducing register pressure by using two cmp and two bne
> > instead of tmp may be overall faster.
> > I'm pretty sure you want the bne to be predicted not-taken.
> >   
> 
> Not sure which might be a better choice. As a test I tried using
> C11 atomic_compare_exchange_weak/strong() in a test program, both
> GCC and Clang seem to prefer the xor, xor, or. sequence.


Don't believe the compiler :-)
The "bne-" is statically predicted not taken (I just looked it up).
So in both cases you never take a branch if the values match and
always take one (mispredicted) if they don't match.
The code size is the same (4 instructions), the register dependency
chain length (effectively clock count) is 3 in both cases.
If you compare the word that has changed first (probably the LSW)
then you branch out earlier (slow path anyway).
The 'two branches' form needs two fewer register - helps code
generation in the surrounding code.


> 
> > > +"       stqcx.  %[tmp],0,%[ptr]\n"				\
> > > +"       bne-    1b\n"						\
> > > +	exit_mb							\
> > > +"2:\n"								\
> > > +	: [ret] "=&r" (ret.full),                               \
> > > +	  [tmp] "=&r" (tmp.full), "+m" (*p)                     \
> > > +	: [ptr] "r" (p),					\
> > > +	  [old] "r" (old),					\
> > > +	  [new] "r" (new)					\
> > > +	: "cc", "memory");					\
> > > +								\
> > > +	union __u128_halves retval = {				\
> > > +		.low  = ret.low,				\
> > > +		.high = ret.high				\
> > > +	};							\
> > > +	return retval.full;					\  
> > 
> > Just:
> > 	return (u128)ret.high << 64 | ret.low;
> > should work and may well generate better code.
> > (It is certainly smaller in the source file.)
> > I've had a feeling that 'hi << 64 | lo' can stay as two registers
> > rather than being converted to a 'register pair'.
> > In this case that might completely remove the register swap.
> > 
> > David
> >  
> 
> That does generate the same code. Thanks for the review.

You might find somewhere it is better.

Certainly when I was trying to get sane 64bit code for 32bit x86
You needed to avoid the "A" constraint (edx:eax as a pair) because
it pretty much always generated pessimal code.
(Even though a 64bit return value from a function would be in edx:eax
if it wasn't inlined.)
That is likely to be semi-generic for double-register values.

David

> 
> --Nysal
> 
> 
> > > +}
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
> > > +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> > > +	__cmpxchg_u128((ptr), (o), (n));			\
> > > +})
> > > +
> > > +#define arch_cmpxchg128_local(ptr, o, n)			\
> > > +({								\
> > > +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> > > +	__cmpxchg_u128_local((ptr), (o), (n));			\
> > > +})
> > > +#endif
> > > +
> > >  static __always_inline unsigned long
> > >  __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new,
> > >  	  unsigned int size)
> > > diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
> > > index f0adbf7ecb7f..f9b5e22dba36 100644
> > > --- a/arch/powerpc/platforms/Kconfig.cputype
> > > +++ b/arch/powerpc/platforms/Kconfig.cputype
> > > @@ -129,6 +129,7 @@ config POWERPC64_CPU
> > >  	select ARCH_HAS_FAST_MULTIPLIER if CPU_LITTLE_ENDIAN
> > >  	select PPC_64S_HASH_MMU
> > >  	select PPC_HAS_LBARX_LHARX if CPU_LITTLE_ENDIAN
> > > +	select PPC_HAS_LQARX if CPU_LITTLE_ENDIAN
> > >  
> > >  config POWERPC_CPU
> > >  	bool "Generic 32 bits powerpc"
> > > @@ -163,12 +164,14 @@ config POWER8_CPU
> > >  	select ARCH_HAS_FAST_MULTIPLIER
> > >  	select PPC_64S_HASH_MMU
> > >  	select PPC_HAS_LBARX_LHARX
> > > +	select PPC_HAS_LQARX
> > >  
> > >  config POWER9_CPU
> > >  	bool "POWER9"
> > >  	depends on PPC_BOOK3S_64
> > >  	select ARCH_HAS_FAST_MULTIPLIER
> > >  	select PPC_HAS_LBARX_LHARX
> > > +	select PPC_HAS_LQARX
> > >  
> > >  config POWER10_CPU
> > >  	bool "POWER10"
> > > @@ -176,6 +179,7 @@ config POWER10_CPU
> > >  	select ARCH_HAS_FAST_MULTIPLIER
> > >  	select PPC_HAVE_PREFIXED_SUPPORT
> > >  	select PPC_HAVE_PCREL_SUPPORT
> > > +	select PPC_HAS_LQARX
> > >  
> > >  config E5500_CPU
> > >  	bool "Freescale e5500"  
> >   
> 

