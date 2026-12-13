Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187084;
	b=ZKnimbfBhhowFA1ercWbh5EQuqZMf8h85ptKxUIp4dni1OfMGuE1tCst48U11zXsUCGZ
	 zdkIMOZ7AcBhiVCKg7ctSLoVsr1D3c6+PW1598ykDvYCqEob9H7da174d4CwSTw2P+5f4
	 XD3qFPUwckEr/D2lHASk34gxBgQiKKFQV4bg6N2NI+WyI/3Jd7kRWtwyjRV9r6CaN/+Bo
	 CAQbw6jbz8sEmQ8oKI/f8WnhNgIENO3WKKt0Gm2ywCzDQZmqcw+cR5fZja1Sn1e1BNSh6
	 irgEmiFt2WhLO+7bGOkRuiv296q7DKdVp6L4YwDOhxpYTa1f6Kd1/pv8Cqu7ilYQiqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dnGhpF3SpOPfailfGnz7SUu1duVhXSSdyIJ4FoOuw/c=;
	b=mlXlNtU0TTAS5GNR5rWihACZcM2N9q7q3k65sQ4Jw8Y18BoPMvKXo3V0l3XiTmEFCiwW
	 YHMw6MZ/OFNidi4BhbX/7w4/qIOUaqNl9eYyExAxol36YOlvPZKUSEihfSiUiBhf2uy2/
	 gRXdXkeG/IttBT1QPInfNVwzpKT8Gxm50vzhIucmKqNclP6GbMwaeLCXJRJZgy4JHZXvG
	 4Fz9gtUHgXZQ0EodvvIMm2Csf4tJqIy2YOMIu+mTBtcAfIMohu626/UeiXi2Y2EJ1qwQS
	 Ji60aRHsKb5m49Z/h7zkZ5EQ3QT6UJe7wsGX42a8mHhhzd5oR4ZHDp2M0XSVVZKbuUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgHm3Agx;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E23606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00E23606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgHm3Agx
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so1451011f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797187081; x=1797791881; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dnGhpF3SpOPfailfGnz7SUu1duVhXSSdyIJ4FoOuw/c=;
        b=PgHm3AgxYOiRtYuljon0Xgkw9639hJZKawMZqal8TcmGxcLZt1yKI32eCOdUVL/L+Y
         TgqT5zKGFoxj/Ci3+lavSor5zNL+rjKtivIoHxGgyfcLiYIsPPrvn28dmu9OSYXWAfKK
         dYvwQssRjha+mu/iw+GJaFjX5/JzbPerqqSChjM3VwV0XQprZtS3pfKOfB7q/R1+ufgb
         W+tMKI8SXq6L2k6zIyr2VoJGWvdUyJWzJTBqziJjnNjXWmMgquBNV4g3Fa8ToHQ1kxvr
         LKfXI10DyWx48HZl1+/Eu1GvY+SEsfAjMBNMZPD7f1ZDuAIDnjO053diXCp9qTGGD4NM
         Pcnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797187081; x=1797791881;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dnGhpF3SpOPfailfGnz7SUu1duVhXSSdyIJ4FoOuw/c=;
        b=lWh2rB+fAPB58fKNEI6M+yASX+MfN3ws7HdvBTjOOdjteKXzUMzJAdfOS4FWuvJ3Do
         VwoDRAw4tr4C2Ve0uyyXxRNb5vniYebQEE7U+WwQNvl9qwM7jce7QQbDsGWp5Fa7oXPv
         g2pdd6PcXNGyme+Bvqf7KShX2vI8/Xvv3I4h53euh/oVBOf9zazH0cXheB8fObKiYGxh
         ZUNIGrTpWyjXqC7FwTbAIAGEp3sJXx6Jhg4P/pVu++KgUCtw1uNrSd2dbcAGBbnuQCoI
         MUspBObb89/u5dOq0WYGyqMSAnUN/Z/Zd+xZCXK1TcOHVS37PZhCKSldtphKNqbrx9cP
         xmtQ==
X-Forwarded-Encrypted: i=1; AL+hErEUrjyI+EZ52qskWWXcBcLupj/dQ4SfOxRbXA5AinKVtRvkGMawNgAkOEtIeRAWqe3ZQddXlwDxAZGui0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Yim+UTGddGYAsTroexU0d85WL0Qgab0bxyqET42lr4X8w2kMV
	pfJz2ZFYoWhmI2drnbt+oWto9SPXUA91sHW+fo5gP9F5ATomdLMMUHVA
X-Gm-Gg: AZFdTZdPhvLdB5F64dR1iwlO4ljRUPjzij6rvRlfKeCFof7XhsK339tziAGRbRgioJ+
	/825cS3An9vsvMRmrFjO5TF3SlJMEucGQobrqGD7lk1FhcRUz5/22saefN2EiptSTjo+yrP8eL/
	12xKht5KXtT+d4gGda3YMXv7SRZ7omLkX0I/xH0h/MWZoRo/BKqpBTmpuOHO+BmsDKuGs+t21uF
	L36ssz1LouSBLRcsg1e+Qikm5ioB/my7nEI4+0QlVngm8oWn8cGUyKjhn9umGrVk2NskFUxbwPZ
	EtW8R12PSMdoaKDhjPTbN3Ikzk0OMEGiwoNrq0eRHPnPRVjg9PnXkGM2YazVOdNxHfH0GDEPv0t
	y34S7ahNW0ltaC/7XHMTCxqlkR1HGlaQaeZtf3mS2XnccvAsysZD5NEArIyqZEJ1tw0pxCy4fzr
	L+dUDp/YNKMze90hD3m6Z5RfG2Ine2tLPTnBciCeKYuTNP+5miyq125TkDQ+HcKM6zfImI38oOk
	rVzZCNS/vqSHXyGklKvv4+yt1A2F1IMXzO6pdM1DBBZveByNUjsXR/i5S0Vg2jtmxkyqTdwZNLu
	djGOIoofX0QGnrNC+neOafpjOaTWsWuvwSCbR+dwtzBIv9vWHlJv27yXw/0+c7NuJg==
X-Received: by 2002:a05:600c:34cf:b0:4bc:2f60:29e3 with SMTP id 5b1f17b1804b1-4bc34d7b383mr84250305e9.21.1797187081139;
        Sun, 13 Dec 2026 10:38:01 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7824d4sm188858665e9.7.2026.12.13.10.38.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:38:00 -0800 (PST)
Date: Sun, 13 Dec 2026 18:37:55 +0000
From: David Laight <david.laight.linux@gmail.com>
To: kernel test robot <lkp@intel.com>
Cc: Florian Fuchs <fuchsfl@gmail.com>, oe-kbuild-all@lists.linux.dev,
 linux-kernel@vger.kernel.org, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>
Subject: Re: arch/sh/include/asm/uaccess_32.h:204:1: error: impossible
 constraint in 'asm'
Message-ID: <20261213183755.6dfcaf50@pumpkin>
In-Reply-To: <20261213143449.48b91d53@pumpkin>
References: <20261213142050.7oFDbKNU-lkp@intel.com>
	<20261213143449.48b91d53@pumpkin>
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

On Sun, 13 Dec 2026 14:34:49 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> On Sun, 13 Dec 2026 14:31:36 +0100
> kernel test robot <lkp@intel.com> wrote:
> 
> > Hi Florian,
> > 
> > FYI, the error/warning still remains.
> > 
> > tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> > head:   09a36f3815fa2b8b490d085bd52abe1817fe9b25
> > commit: 8b5dba9ea4a3f5ed994f03d6ca7686c49491b426 sh: uaccess: Require offsettable operands for 64-bit user access
> > date:   10 weeks ago
> > config: sh-randconfig-2002-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213142050.7oFDbKNU-lkp@intel.com/config)
> > compiler: sh4-linux-gcc (GCC) 16.2.0
> > reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213142050.7oFDbKNU-lkp@intel.com/reproduce)
> > 
> > If you fix the issue in a separate patch/commit (i.e. not just a new version of
> > the same patch/commit), kindly add following tags
> > | Fixes: 8b5dba9ea4a3 ("sh: uaccess: Require offsettable operands for 64-bit user access")
> > | Reported-by: kernel test robot <lkp@intel.com>
> > | Closes: https://lore.kernel.org/oe-kbuild-all/20261213142050.7oFDbKNU-lkp@intel.com/
> > 
> > All errors (new ones prefixed by >>):
> > 
> >    In file included from arch/sh/include/asm/uaccess.h:77,
> >                     from include/linux/uaccess.h:13,
> >                     from drivers/gpu/drm/drm_property.c:24:
> >    drivers/gpu/drm/drm_property.c: In function 'drm_mode_getproperty_ioctl':  
> > >> arch/sh/include/asm/uaccess_32.h:204:1: error: impossible constraint in 'asm'    
> >      203 | ({ \
> >          | ~~~~
> >      204 | __asm__ __volatile__( \
> >          | ^~~~~~~~~~~~~~~~~~~~~~~
> >      205 |         "1:\n\t" \
> >          |         ~~~~~~~~~~
> >      206 |         "mov.l  %S1,%2\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~~~~
> >      207 |         "mov.l  %R1,%T2\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~~~~~
> >      208 |         "2:\n" \
> >          |         ~~~~~~~~
> >      209 |         ".section       .fixup,\"ax\"\n" \
> >          |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >      210 |         "3:\n\t" \
> >          |         ~~~~~~~~~~
> >      211 |         "mov.l  4f,%0\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~~~
> >      212 |         "jmp    @%0\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~
> >      213 |         " mov   %3,%0\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~~~
> >      214 |         ".balign        4\n" \
> >          |         ~~~~~~~~~~~~~~~~~~~~~~
> >      215 |         "4:     .long   2b\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~~~~~~~~
> >      216 |         ".previous\n" \
> >          |         ~~~~~~~~~~~~~~~
> >      217 |         ".section       __ex_table,\"a\"\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >      218 |         ".long  1b, 3b\n\t" \
> >          |         ~~~~~~~~~~~~~~~~~~~~~
> >      219 |         ".previous" \
> >          |         ~~~~~~~~~~~~~
> >      220 |         : "=r" (retval) \
> >          |         ~~~~~~~~~~~~~~~~~
> >      221 |         : "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
> >          |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >      222 |         : "memory"); })
> >          |         ~~~~~~~~~~~~~~~
> >    arch/sh/include/asm/uaccess_32.h:136:17: note: in expansion of macro '__put_user_u64'
> >      136 |                 __put_user_u64(x, ptr, retval);         \
> >          |                 ^~~~~~~~~~~~~~
> >    arch/sh/include/asm/uaccess.h:72:17: note: in expansion of macro '__put_user_size'
> >       72 |                 __put_user_size(__pu_val, __pu_addr, (size),    \
> >          |                 ^~~~~~~~~~~~~~~
> >    arch/sh/include/asm/uaccess.h:20:33: note: in expansion of macro '__put_user_check'
> >       20 | #define put_user(x,ptr)         __put_user_check((x), (ptr), sizeof(*(ptr)))
> >          |                                 ^~~~~~~~~~~~~~~~
> >    drivers/gpu/drm/drm_property.c:485:21: note: in expansion of macro 'put_user'
> >      485 |                     put_user(property->values[i], values_ptr + i)) {
> >          |                     ^~~~~~~~
> > 
> > 
> > vim +/asm +204 arch/sh/include/asm/uaccess_32.h
> > 
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  178  
> > 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  179  #if defined(CONFIG_CPU_LITTLE_ENDIAN)
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  180  #define __put_user_u64(val,addr,retval) \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  181  ({ \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  182  __asm__ __volatile__( \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  183  	"1:\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  184  	"mov.l	%R1,%2\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  185  	"mov.l	%S1,%T2\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  186  	"2:\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  187  	".section	.fixup,\"ax\"\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  188  	"3:\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  189  	"mov.l	4f,%0\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  190  	"jmp	@%0\n\t" \
> > 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  191  	" mov	%3,%0\n\t" \
> > 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  192  	".balign	4\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  193  	"4:	.long	2b\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  194  	".previous\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  195  	".section	__ex_table,\"a\"\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  196  	".long	1b, 3b\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  197  	".previous" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  198  	: "=r" (retval) \
> > 8b5dba9ea4a3f5e arch/sh/include/asm/uaccess_32.h Florian Fuchs 2026-07-16  199  	: "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \  
> 
> That 'retval' is a label, badly named and I don't understand why it is both an
> output and input parameter.
> I'd guess it is historic.
> 
> It might be enough to assign the pointer to a local.
> 
> But I also think that the second user access can fault - the address might be
> n*PAGE_SIZE - 4 and the second page not mapped.
> 
> You are also likely to get better code if you don't force the 64bit value
> into a register pair. Pass the high and low 32bit as separate arguments.

I'll also point out that the get_user() code is likely broken
(and in a lot of other architectures as well).

gcc can copy the value of a variable to stack in order match a "m" constraint.
You can force it by 'stealing' the register that contains the pointer.

So for x86-64:
long f(long *p)
{
    register long v asm("rdi");
    asm ("mov %[p],%[v]" : [v] "=&r" (v) : [p] "m" (*p));
    return v;
}
generates:
f:
        movq    (%rdi), %rax
        movq    %rax, -8(%rsp)
        mov -8(%rsp),%rdi
        movq    %rdi, %rax
        ret
(see https://www.godbolt.org/z/9f9f7eo8h)

This is definitely not what the kernel wants for anything that might fault
or where some kind of atomic operation is being done.
I've not managed to get the equivalent done for an output parameter - but
that doesn't mean it can't happen.

The above isn't architecture specific, I found it in some s390 code that
needed to use explicit registers (an even/odd pair).

Without knowing the exact conditions under which gcc will generate that
code, I suspect you/we have to assume that it might do it at any time.

David

> 
> David
> 
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  200          : "memory"); })
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  201  #else
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  202  #define __put_user_u64(val,addr,retval) \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  203  ({ \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10 @204  __asm__ __volatile__( \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  205  	"1:\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  206  	"mov.l	%S1,%2\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  207  	"mov.l	%R1,%T2\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  208  	"2:\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  209  	".section	.fixup,\"ax\"\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  210  	"3:\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  211  	"mov.l	4f,%0\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  212  	"jmp	@%0\n\t" \
> > 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  213  	" mov	%3,%0\n\t" \
> > 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  214  	".balign	4\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  215  	"4:	.long	2b\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  216  	".previous\n" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  217  	".section	__ex_table,\"a\"\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  218  	".long	1b, 3b\n\t" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  219  	".previous" \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  220  	: "=r" (retval) \
> > 8b5dba9ea4a3f5e arch/sh/include/asm/uaccess_32.h Florian Fuchs 2026-07-16  221  	: "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  222          : "memory"); })
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  223  #endif
> > 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  224  
> > 
> > :::::: The code at line 204 was first introduced by commit
> > :::::: 9b01bd9ee6408846c0553c03fb4b864353a845c9 sh: Split out uaccess.h in to _32 and _64 variants.
> > 
> > :::::: TO: Paul Mundt <lethal@linux-sh.org>
> > :::::: CC: Paul Mundt <lethal@linux-sh.org>
> >   
> 
> 

