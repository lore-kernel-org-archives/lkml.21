Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172492;
	b=bfc7NMCtaM+z3N7Egb5G3w4JPgvau3PN7LZBbNZdUB0Mr3DDwnUlhn2yr5VZ0aaNj70P
	 i0W5u2a8yEN5V5Ib0K4+BBzAXQ69d8numtTs498wrNKRMx+Z7aDjP+RmBVE1jdXxcrfTH
	 IuYmZsgHZwq3h6KSRhiSjXEmKbin8NvZ9OoneZeMz94lSrKQ6FTUUnn0fGiiN291MJw/2
	 Y4o8szBM5gTGvrOxqyhFRewc+pB2NMIevs3N0Pinkn4NteHiATjxQMZnjWGyreQXS88jt
	 Xim5qd8K9vejCI9TEctsUqdSiE3l8mDeEqXemhg2Vf4h0WXvpilTpMHCALgiVFtN0lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=e4urEPorQVdqQ5cCJooGYhdwEOVTSX8tK7EPP0Rvc5M=;
	b=4Q5nnCzeXOCvyoaTMdWhialhawYv49IEAkODvAR89PDipbn9o9m4jmcSgcLPXwVtcYTa
	 7lctUsAA/+zP5BnMwjWusElgwH1VZmOxSDHXRppedjKVx7tgR7ni1ATWknZshwOGHZaOw
	 M8QErcep3v0Lc3P9PPTNIeO7p+gjarTJvjIdOjAvt+ZeF6yihXag0uH2YCJZZz955FV05
	 qdU59jI8J87Lw+IBKZTdCviLNTcMTewrf+/UFZpq7G4raCtHuhfAOPOmKc+dT5dj3lC1B
	 6MlqYKD/Fhx0xpVNlXbcQRnSN+NQyx0Q7oGlJ3NWEZN9fzaR/s89mC2WQNLdJ8sldCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N44LWjVg;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C30F606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C30F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N44LWjVg
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so18961655e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797172490; x=1797777290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e4urEPorQVdqQ5cCJooGYhdwEOVTSX8tK7EPP0Rvc5M=;
        b=N44LWjVgRSKAGkQ7esHp1uoreK0LxLjM3pIxC7C/3zKX0ZO0DwTv4DdZ3vbc3J5Of2
         kjZJEL7gj852ZGomoT+JwTqHgxodYyvso+tDH2LhR1usoApA6sc0aIqmtDKYZX7XXkWX
         k53wG1OAkOkEntxEP3EcXmZLfuQC8U9Mekn3lWFgbFxlI/MpSszvCXEN76FD/IrhLPQg
         WYiH00ikZqGvlYO+jrCVI+P7aWRrxRQ3tgqLU+3XTglKWpRikIwUZ40GlGZhRyMndEhO
         CKFi7HGjQ5Lcye9sMMujS/MVcMu111ugxt8csrUpunFLP8Udj83GWlBWVWnLbSZJiJHG
         Wmbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172490; x=1797777290;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e4urEPorQVdqQ5cCJooGYhdwEOVTSX8tK7EPP0Rvc5M=;
        b=K325+l4ug0TcEDnrFwvjyhcWOELtGhxJRbTQImXpCEohF87UBFiWamoBBs7SNQlzP2
         1ddQMXkEX/i58HAwdAPD0r7HMtJ18JsMD/fJpsnyZf0dixxYIBIC2MxEPu1xSsjm1+Cj
         nqbGpRDY0OTy49c2v38qYzoEVUYfZmW0L+mJCqdq7FngpvVDDKYL+M69mKsYga0f1bJA
         gChefdhZPuFQoJz15RtUGkDuukDm/td7sYl69QSuXJNIn88/suvNUCYq/EPLXszL8PRf
         hQcwa8Bf+tqUbY6WpDYKRZ3avz5J4uPeBPAr8s2R77b60aKmIOP98Q2MSv2STEuXpVMQ
         Gzqw==
X-Forwarded-Encrypted: i=1; AL+hErG+T3NrTiqsroJd7lZ7h+pTvMVnpVMhaJoSxZ3ADpWTTbIgSoZu6ukNQKEtDcEmCHIe8EA9S+WPEdYYAqw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/tUv3mP1T56KiDdXTpnlh/8AKY0f00RqQDxpLxvQTh2jn4dKB
	wPdPjxfkQUR2XRE47KjOoLxU6kRVdl08nE5BJOHB/AAfQEUM3tYsLPpm
X-Gm-Gg: AZFdTZeO0DzwlcKTVNCN9TdvadlSMO0seQ3aBos4kFLHAqrG/XJHFWdHhzZz7G5oTZU
	GvsNRX+YC86eNpapbOh9Xg7WUTj4g9CVf6XAfcl5BVTzh3g7Vz8g45kCOo5UDGTa2+VetcECDhS
	U3sMU/qkxyfXOoNODW1axMtCp6wTolCTZ9PO8uSHPu1wIrzUV3gjbAcszsnlT+44oUztU8Uir6b
	jx+EjhFHfh5KYh++ZZJ3RZXa5vhTLHpsobFnetauNgZzR78oBwIMRWy1YT3a6hZEuddMNfUs1FR
	/xp4ZTt7RyUByWqQPNSCzkJ6d/FHi5GJ5qskszHLy7tjKqbiALiBTtAoiKuQOCqZzXGJQA5hVXM
	k3F0bORI8103FWU71Zwre//5+IwO+5aQ9CRLWoK7n0OmCqE1jingK0ajRHE2X2oAuh8IhvyUUmn
	GcG1su2nHkExJ/NqtKwbXh0Fw3PScyknp7zF5sY+z7R2nUgSqnwWgTt1w5Ut3cVhR9eG/3O31Wy
	3DmaNkbSh7JWteDAlyYa+m6wpAebu0cDJNbwEIxzvdQO51TPflRSf0/wP/o6pjlKcA3sQIoi/o5
	fzx3EURf3NLWEgHoOGBTXo0iW1dzxPDUHzfqGD1U8RqpbhHCc2VSoqF/DxBMK2fNqQ==
X-Received: by 2002:a05:600c:8b86:b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bd46dde7a4mr27408575e9.1.1797172490289;
        Sun, 13 Dec 2026 06:34:50 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47d8e8sm173954725e9.7.2026.12.13.06.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:34:50 -0800 (PST)
Date: Sun, 13 Dec 2026 14:34:49 +0000
From: David Laight <david.laight.linux@gmail.com>
To: kernel test robot <lkp@intel.com>
Cc: Florian Fuchs <fuchsfl@gmail.com>, oe-kbuild-all@lists.linux.dev,
 linux-kernel@vger.kernel.org, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>
Subject: Re: arch/sh/include/asm/uaccess_32.h:204:1: error: impossible
 constraint in 'asm'
Message-ID: <20261213143449.48b91d53@pumpkin>
In-Reply-To: <20261213142050.7oFDbKNU-lkp@intel.com>
References: <20261213142050.7oFDbKNU-lkp@intel.com>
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

On Sun, 13 Dec 2026 14:31:36 +0100
kernel test robot <lkp@intel.com> wrote:

> Hi Florian,
> 
> FYI, the error/warning still remains.
> 
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   09a36f3815fa2b8b490d085bd52abe1817fe9b25
> commit: 8b5dba9ea4a3f5ed994f03d6ca7686c49491b426 sh: uaccess: Require offsettable operands for 64-bit user access
> date:   10 weeks ago
> config: sh-randconfig-2002-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213142050.7oFDbKNU-lkp@intel.com/config)
> compiler: sh4-linux-gcc (GCC) 16.2.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213142050.7oFDbKNU-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 8b5dba9ea4a3 ("sh: uaccess: Require offsettable operands for 64-bit user access")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261213142050.7oFDbKNU-lkp@intel.com/
> 
> All errors (new ones prefixed by >>):
> 
>    In file included from arch/sh/include/asm/uaccess.h:77,
>                     from include/linux/uaccess.h:13,
>                     from drivers/gpu/drm/drm_property.c:24:
>    drivers/gpu/drm/drm_property.c: In function 'drm_mode_getproperty_ioctl':
> >> arch/sh/include/asm/uaccess_32.h:204:1: error: impossible constraint in 'asm'  
>      203 | ({ \
>          | ~~~~
>      204 | __asm__ __volatile__( \
>          | ^~~~~~~~~~~~~~~~~~~~~~~
>      205 |         "1:\n\t" \
>          |         ~~~~~~~~~~
>      206 |         "mov.l  %S1,%2\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~~~~
>      207 |         "mov.l  %R1,%T2\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~~~~~
>      208 |         "2:\n" \
>          |         ~~~~~~~~
>      209 |         ".section       .fixup,\"ax\"\n" \
>          |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      210 |         "3:\n\t" \
>          |         ~~~~~~~~~~
>      211 |         "mov.l  4f,%0\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~~~
>      212 |         "jmp    @%0\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~
>      213 |         " mov   %3,%0\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~~~
>      214 |         ".balign        4\n" \
>          |         ~~~~~~~~~~~~~~~~~~~~~~
>      215 |         "4:     .long   2b\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~~~~~~~~
>      216 |         ".previous\n" \
>          |         ~~~~~~~~~~~~~~~
>      217 |         ".section       __ex_table,\"a\"\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      218 |         ".long  1b, 3b\n\t" \
>          |         ~~~~~~~~~~~~~~~~~~~~~
>      219 |         ".previous" \
>          |         ~~~~~~~~~~~~~
>      220 |         : "=r" (retval) \
>          |         ~~~~~~~~~~~~~~~~~
>      221 |         : "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
>          |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      222 |         : "memory"); })
>          |         ~~~~~~~~~~~~~~~
>    arch/sh/include/asm/uaccess_32.h:136:17: note: in expansion of macro '__put_user_u64'
>      136 |                 __put_user_u64(x, ptr, retval);         \
>          |                 ^~~~~~~~~~~~~~
>    arch/sh/include/asm/uaccess.h:72:17: note: in expansion of macro '__put_user_size'
>       72 |                 __put_user_size(__pu_val, __pu_addr, (size),    \
>          |                 ^~~~~~~~~~~~~~~
>    arch/sh/include/asm/uaccess.h:20:33: note: in expansion of macro '__put_user_check'
>       20 | #define put_user(x,ptr)         __put_user_check((x), (ptr), sizeof(*(ptr)))
>          |                                 ^~~~~~~~~~~~~~~~
>    drivers/gpu/drm/drm_property.c:485:21: note: in expansion of macro 'put_user'
>      485 |                     put_user(property->values[i], values_ptr + i)) {
>          |                     ^~~~~~~~
> 
> 
> vim +/asm +204 arch/sh/include/asm/uaccess_32.h
> 
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  178  
> 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  179  #if defined(CONFIG_CPU_LITTLE_ENDIAN)
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  180  #define __put_user_u64(val,addr,retval) \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  181  ({ \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  182  __asm__ __volatile__( \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  183  	"1:\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  184  	"mov.l	%R1,%2\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  185  	"mov.l	%S1,%T2\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  186  	"2:\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  187  	".section	.fixup,\"ax\"\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  188  	"3:\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  189  	"mov.l	4f,%0\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  190  	"jmp	@%0\n\t" \
> 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  191  	" mov	%3,%0\n\t" \
> 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  192  	".balign	4\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  193  	"4:	.long	2b\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  194  	".previous\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  195  	".section	__ex_table,\"a\"\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  196  	".long	1b, 3b\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  197  	".previous" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  198  	: "=r" (retval) \
> 8b5dba9ea4a3f5e arch/sh/include/asm/uaccess_32.h Florian Fuchs 2026-07-16  199  	: "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \

That 'retval' is a label, badly named and I don't understand why it is both an
output and input parameter.
I'd guess it is historic.

It might be enough to assign the pointer to a local.

But I also think that the second user access can fault - the address might be
n*PAGE_SIZE - 4 and the second page not mapped.

You are also likely to get better code if you don't force the 64bit value
into a register pair. Pass the high and low 32bit as separate arguments.

David

> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  200          : "memory"); })
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  201  #else
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  202  #define __put_user_u64(val,addr,retval) \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  203  ({ \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10 @204  __asm__ __volatile__( \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  205  	"1:\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  206  	"mov.l	%S1,%2\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  207  	"mov.l	%R1,%T2\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  208  	"2:\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  209  	".section	.fixup,\"ax\"\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  210  	"3:\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  211  	"mov.l	4f,%0\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  212  	"jmp	@%0\n\t" \
> 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  213  	" mov	%3,%0\n\t" \
> 0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  214  	".balign	4\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  215  	"4:	.long	2b\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  216  	".previous\n" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  217  	".section	__ex_table,\"a\"\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  218  	".long	1b, 3b\n\t" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  219  	".previous" \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  220  	: "=r" (retval) \
> 8b5dba9ea4a3f5e arch/sh/include/asm/uaccess_32.h Florian Fuchs 2026-07-16  221  	: "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  222          : "memory"); })
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  223  #endif
> 9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  224  
> 
> :::::: The code at line 204 was first introduced by commit
> :::::: 9b01bd9ee6408846c0553c03fb4b864353a845c9 sh: Split out uaccess.h in to _32 and _64 variants.
> 
> :::::: TO: Paul Mundt <lethal@linux-sh.org>
> :::::: CC: Paul Mundt <lethal@linux-sh.org>
> 

