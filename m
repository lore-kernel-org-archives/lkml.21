Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860451;
	b=w9SMQsN1bE93P1QdNIyUDNTTCTPo6Ol0FFAuAqiKVgmx+A1GmYe8C01NOKdIyL47tkIf
	 x8n9/9icQVgUO1899LYjNKmAPsINpLWjUQ8oHvZN7RR+hoiEEREZ3Ht+LKIBldepEVdoa
	 RPoiVoeogzCFxflXssXfwC5JHXppAbxUyyIdbHfU9Uj+gTK8KyK4El0ekqv4epg57g4dM
	 DCDD7Puvx9KxttedXX/1s7mG2XzWzySHo65yv0WXb5qRAi3s4TSLhpMpb36DEAL7HPoh5
	 D4TCdoVj6e8dY7aAqqVNtgnyJ/FUyIxqD2RYzk2qt+xj/jRfom+Z5Z8NE6Ts2T0gITA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860451;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FMyBUzEOAsxMoEnOHwCricrNwkOaB/qK1cPoR/YdVr8=;
	b=1FNG0Iup5itrGfjeAEN5zR5XHJFhp2DOwq8F9YdATmRwvxkhcN+jekmJIjWQK6JtOYd2
	 ZJtDWdG0tOnCNaS/XzspesgLExLNEdcgdL7a0cn3fvJ8YWqQ3NAoKgGfIIvMKcvFiDHOG
	 h70skOSBHtEjKcH3qxayMyVzVtWFhMekD+cja9C0qzYtMykKQC6xvqeONRWfMUXRlh2V1
	 5kHE2i/kgpMOuBPt6RXE6LF8Cqi/hCgaIrHkyOt0xj2XwOFjWQ6T9U9Z+tBjk5RV5VZCF
	 Kx0tFdz2fcw1prHtD+CRkFQIYRmZNdwvBjPAadbDKL+KhnB8Oxk3O03gVe8XXdGYhyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Gy/ZghRL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9490606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gy/ZghRL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D63261F000D9;
	Mon, 21 Dec 2026 13:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860451;
	bh=FMyBUzEOAsxMoEnOHwCricrNwkOaB/qK1cPoR/YdVr8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Gy/ZghRLCTrEjWSeruXq7bUz1ItbMn9n5FwgTZtxFGN+6TUx5tGvNTkI8P7GZ9KL5
	 vIisAr9dGBZVdJnkkktjuyxwat+Xm4dp/44FZZH4B/io+P2QJ1GIPqoeyb9WDa4EB3
	 ZaB8AYnEwUZm/4H4PRPcYkzywsbmu+81cyF8FwJoYLZGQDIVDvN1HrFhUShIqQmksM
	 L/ZrsDffOOz2cIhSKhqj6+z/QBZHYshm1TD/8X/qOeWyZVBIwY5v+9sE0emKfanyvy
	 gcBv9OLLye232vj3zQDRqPvvY5NmQVW5j20nJGjrfNpdprcqJ9XYfbpyCdT8pytAh/
	 oId1/4GwYRbmQ==
Message-ID: <e62accdb-6961-467b-814b-85489df2b09d@kernel.org>
Date: Mon, 21 Dec 2026 14:40:48 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] powerpc/boot: add "memory" clobber to MMIO helpers in
 io.h
To: wangyang <wangyang25@otcaix.iscas.ac.cn>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin
 <npiggin@gmail.com>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <179784542786.438758.15642953234060751385@otcaix.iscas.ac.cn>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <179784542786.438758.15642953234060751385@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 21/12/2026 à 10:30, wangyang a écrit :
> [Vous ne recevez pas souvent de courriers de wangyang25@otcaix.iscas.ac.cn. Découvrez pourquoi ceci est important à https://aka.ms/LearnAboutSenderIdentification ]
> 
> The in_*() and out_*() MMIO helpers in arch/powerpc/boot/io.h execute
> hardware ordering instructions (twi/isync or sync), but omit "memory"
> from their inline assembly clobber lists. Without "memory", the compiler
> may reorder non-volatile memory accesses (such as DMA descriptor updates
> or ring buffers) across MMIO reads and writes.

I can't see why you want to enforce ordering of other surrounding 
accesses. The purpose of the twi/isync here is to ensure ordering in 
view of the current access. If your code has some logic which relies on 
ordering of other accesses, it has to use explicit memory barrier. 
in_*() and out_*() are not meant to be memory barrier I think.

In addition, it looks like those twi/isync are historical debug 
remainders that are overkill and not necessary. To be investigated.

Christophe

> 
> The kernel counterpart DEF_MMIO_IN_*/DEF_MMIO_OUT_* macros in
> arch/powerpc/include/asm/io.h, as well as sync()/eieio()/barrier() at
> the bottom of arch/powerpc/boot/io.h, already include "memory". Add it
> to all ten helpers to match.
> 
> Not build- or runtime-tested on PowerPC hardware (verified patch context
> against current mainline).
> 
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
> ---
> diff --git a/arch/powerpc/boot/io.h b/arch/powerpc/boot/io.h
> --- a/arch/powerpc/boot/io.h
> +++ b/arch/powerpc/boot/io.h
> @@ -14,14 +14,14 @@
>          int ret;
> 
>          __asm__ __volatile__("lbz%U1%X1 %0,%1; twi 0,%0,0; isync"
> -                            : "=r" (ret) : "m" (*addr));
> +                            : "=r" (ret) : "m" (*addr) : "memory");
>          return ret;
>   }
> 
>   static inline void out_8(volatile unsigned char *addr, int val)
>   {
>          __asm__ __volatile__("stb%U0%X0 %1,%0; sync"
> -                            : "=m" (*addr) : "r" (val));
> +                            : "=m" (*addr) : "r" (val) : "memory");
>   }
> 
>   static inline unsigned in_le16(const volatile u16 *addr)
> @@ -29,7 +29,7 @@
>          unsigned ret;
> 
>          __asm__ __volatile__("lhbrx %0,0,%1; twi 0,%0,0; isync"
> -                            : "=r" (ret) : "r" (addr), "m" (*addr));
> +                            : "=r" (ret) : "r" (addr), "m" (*addr) : "memory");
> 
>          return ret;
>   }
> @@ -39,20 +39,20 @@
>          unsigned ret;
> 
>          __asm__ __volatile__("lhz%U1%X1 %0,%1; twi 0,%0,0; isync"
> -                            : "=r" (ret) : "m" (*addr));
> +                            : "=r" (ret) : "m" (*addr) : "memory");
>          return ret;
>   }
> 
>   static inline void out_le16(volatile u16 *addr, int val)
>   {
>          __asm__ __volatile__("sthbrx %1,0,%2; sync" : "=m" (*addr)
> -                            : "r" (val), "r" (addr));
> +                            : "r" (val), "r" (addr) : "memory");
>   }
> 
>   static inline void out_be16(volatile u16 *addr, int val)
>   {
>          __asm__ __volatile__("sth%U0%X0 %1,%0; sync"
> -                            : "=m" (*addr) : "r" (val));
> +                            : "=m" (*addr) : "r" (val) : "memory");
>   }
> 
>   static inline unsigned in_le32(const volatile unsigned *addr)
> @@ -60,7 +60,7 @@
>          unsigned ret;
> 
>          __asm__ __volatile__("lwbrx %0,0,%1; twi 0,%0,0; isync"
> -                            : "=r" (ret) : "r" (addr), "m" (*addr));
> +                            : "=r" (ret) : "r" (addr), "m" (*addr) : "memory");
>          return ret;
>   }
> 
> @@ -69,20 +69,20 @@
>          unsigned ret;
> 
>          __asm__ __volatile__("lwz%U1%X1 %0,%1; twi 0,%0,0; isync"
> -                            : "=r" (ret) : "m" (*addr));
> +                            : "=r" (ret) : "m" (*addr) : "memory");
>          return ret;
>   }
> 
>   static inline void out_le32(volatile unsigned *addr, int val)
>   {
>          __asm__ __volatile__("stwbrx %1,0,%2; sync" : "=m" (*addr)
> -                            : "r" (val), "r" (addr));
> +                            : "r" (val), "r" (addr) : "memory");
>   }
> 
>   static inline void out_be32(volatile unsigned *addr, int val)
>   {
>          __asm__ __volatile__("stw%U0%X0 %1,%0; sync"
> -                            : "=m" (*addr) : "r" (val));
> +                            : "=m" (*addr) : "r" (val) : "memory");
>   }
> 
>   static inline void sync(void)
> 

