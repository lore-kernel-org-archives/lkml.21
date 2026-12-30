Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652491;
	b=KRBcsDOQXtFptGRnaKCiM41Y0CJ3M1TS+ZSPJKOqxFHdghBMk4h6uLk/HZKY6G2+o7d9
	 g3tyPOdyvpPxGjWzjJoY/gHWsnYOx0S3ZD+x9ZAbwMFXbWDWUdeSrz0UZcyQEm2Lhm8ZJ
	 K/nifJNRbTS9Ma0gz//QkxqmEEpFun+0KbA0YGLhrLjtEiV/OHoPaZlgcpkUzUApKlfra
	 pN+y+3lcX6PBtxq5SNsI/xtEArO3zifyrN/LxfTqope3XNnRG8KlQaNlwk64NeqobQUrI
	 4Syk40xYPo53zZsskf4ZxHM8Fji3D2qb3j3DUKv6fqj2UxfHonzl2iDj9wdIHtedDqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=h/a/py9NVKLEYwuBRJ1jIN9m8ChQDOPEy4phf948g6o=;
	b=NKFsbrQvMP688TN7O6gRQL09OBGdAEF5NIQj453/a9QRYJ+0u3jR1+EMhB2+/Po+nB0F
	 HUh60VOThXQpqVfF3no5XXVw4Ott5V8sgB72fnUVOP9n5kTXWQ4984b8glRRl1gRHb6v2
	 mHkrZyCS58Y4XWSdgh4S8ucCn4nbh0u/LZb1RR4Z5u8JyD7JL3j4Fhowz0+PZ+9NKtsj5
	 HUxDroYHjHteYEROYpjv7Jqys64AcwueI5Fa+hcmQIoRCOkGKFkP7iTVU6Blm3vAPj4yO
	 3EUdhluoa6OS6k+QFikJB2tH361Zq1HEAA3m+YZS6sJ3agngkjOoiJwxFVUEVyNuQqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QV8fG0zM;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D46A606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D46A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QV8fG0zM
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso7337287c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798652489; x=1799257289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/a/py9NVKLEYwuBRJ1jIN9m8ChQDOPEy4phf948g6o=;
        b=QV8fG0zMFjaXQSsfpa7DZOvelOvrZ9H4GV6MaACgg8viYzS1XT77TKqe1S/TSkxunw
         tjhKsWVp55FXUL6XBmvu6fYa+COItqIAHAGJcXgx/BcWVq2NrXKWnlHNLJn/2wZ5Mr7i
         U4QH6yJFe4FA1lDybsfQfmfPuYWsI6iPUkfKRVtGVF/MMdi9P+c9PHWDXJjjPGWyH4ui
         Zcybm9vBQhJ4Lv5pt1MzV/WBdYSje6toLJtyjpVIFC/I7tWmbrvkmHpqmRu4QkBAHbrQ
         5tMDos739HEDZEl/B0se+3nGi4iNZY1ftOPj/RTmTcponT0HX6/X5tyigGoW5nyYc0/F
         fwZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652489; x=1799257289;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h/a/py9NVKLEYwuBRJ1jIN9m8ChQDOPEy4phf948g6o=;
        b=Zpg/lDU83fT4WqDlzbyTAiyV0QgjfTWuCLFsp/VqMtIJFaeVS9LkhTqJtC9UCZzTdk
         fcw3kGulE8yQqBMdGhWoI4asxyo/8UBG8vKyNiV/+/DcQvnBfseL97v2q1GWMfPHU5+z
         bHv5se+3ITx2RNnpMo/Xgpy6KqoRHXkk+M1hXUeG91PtBjLzckVF3Efw0ltLcm+p1MLD
         8glomJ2x+oAFTFFhiIdj0eva2PSW2dgfGzBNkZ41EQ2LaOKCbgrQpWx0U25XQv/WhTpY
         4h8VqAesxBAmZ+hzWC1rjMA7DpyI83Jtmw1nhwaxdkrZaLC+/mLetAoUN3lSEv3TrIBb
         kYEg==
X-Forwarded-Encrypted: i=1; AL+hErEDjSvMAvXEUcS7OrGs79bcTck1UzCzO7uja9mBFQ+Dv/otOQ1NK35huYpolfMYAA8hGcaVaEL3ugzdir4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnWD3T0fZIX+t6ZUMqLQu/fS2w/QPucztYN2QIeP8U6uGjZqNQ
	3HY53oPnW3uZjIcwC8O5eokclWRURyOt9e6pIUwZoHJZ/fyoabAZs7pS
X-Gm-Gg: AZFdTZfwdqgBK6qSYolimSmL/4wNGl7+vvrXXaKVbhi6PoFbzedahT/7eOZpXHwFabH
	7Up5orhy0faBEUYjjLxBU0eQbbrz5kbKRQMrz/BaQMxHponpC/vZS2k6GWkL51sypKxVQo2rzxm
	BQnQbFEe8fuOQN//yCCgCuV8ff3MojrdpFXKnJJSN0rfzTfAX3hAHcK7SYk/jUNU0M9m/X2ePGs
	Yyn6QIgKKdkLr9sZv35ACll6iOv54S3bWAVOX9BBUrePVZofnfapY3DLyEwT4AU5ZZj3l4YSEqm
	CnWo2ZHZnLWVzGGzqtbq7+nlFLM1SQHgxbJCWJP9gMTL1T12cIrfsxBZz2or+IZTKJ5ASF1jC3m
	1hBj9uqPPpofqkWTQG8+o54/UAx5Xjkx7Quy4HZ8ujIieQqnxALCOipS4oijm+NWPNwGzwXKN7D
	UAHSL24NSZKu0s+bROSKJlcOibq5NCQp54VAVHT7fwCBOOlkshLsJsAOcARwzOWrizXFgqt8dOr
	ou1ZW2HLhOigGuhIa1yIkQhw766j1U8S7q1+Vmjs/q8gJcSl2vDDceboyClNfl6jLR0WCG9zVWJ
	RDIC1aOiiPcphTkQYbXGZEEGg1jaVUciL+Ehk7S0ZIsQagk1Br/klpuNlZH6r3hNo2fM7xKAOR0
	6wOU88xmvxznW5oqeu8YyPg==
X-Received: by 2002:a05:7022:b18b:10b0:1b5:ff72:bf58 with SMTP id a92af1059eb24-1c9b8753fb9mr26248653c88.28.1798652489277;
        Wed, 30 Dec 2026 09:41:29 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm98507316c88.9.2026.12.30.09.41.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 09:41:28 -0800 (PST)
Message-ID: <bd3c3bae-5330-4640-b96b-b677ff321c01@gmail.com>
Date: Wed, 30 Dec 2026 09:41:28 -0800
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
Subject: Re: [PATCH] MIPS: Speed up the IRQ-masked bitops fallback
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-mips@vger.kernel.org, kaloz@openwrt.org,
 Yury Norov <yury.norov@gmail.com>,
 Rasmus Villemoes <linux@rasmusvillemoes.dk>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 open list <linux-kernel@vger.kernel.org>
References: <20261217191531.1298617-1-f.fainelli@gmail.com>
 <azPwLddZW9KYJLPc@yury>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <azPwLddZW9KYJLPc@yury>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/29/2026 9:38 AM, Yury Norov wrote:
> On Thu, Dec 17, 2026 at 11:15:24AM -0800, Florian Fainelli wrote:
>> Without LL/SC, the MIPS test-and-modify bitops read the same volatile
>> word twice. Use generic non-atomic bitops under the existing IRQ
>> protection to test and update the word with a single load.
>>
>> Only the read-modify-write needs IRQ protection. Compute the target
>> word address (addr) and bit offset (nr) before raw_local_irq_save()
>> so the compiler can keep this work outside the critical section
>> whenever possible and shorten the time spent with IRQs disabled.
>>
>> Move the fallbacks into mips-atomic.c so the compiler can inline the
>> IRQ save and restore helpers. On the 64-bit Cobalt Qube 2 build,
>> GCC 15.3 eliminates two calls per operation.
>>
>> A kernel initcall timed the old and new fallbacks directly with
>> ktime_get_ns() in the same boot, rotating the order each round.
>> After a warm-up, it ran 12 rounds of 50,000 iterations per sequence
>> on a private two-word bitmap. Times are medians in ns per sequence.
>> The first sequence runs test-and-set-lock, test-and-change and
>> test-and-clear.
>>
>>                      Test and modify         Set, change, clear
>> Kernel              Old     New  Change       Old     New  Change
>> Qube 2 64-bit    795.41  498.66 -37.31%    674.82  473.91 -29.77%
>> Qube 2 32-bit    766.13  494.55 -35.45%    656.90  446.20 -32.08%
>> SiByte 64-bit    172.89  146.58 -15.22%    154.06  136.58 -11.35%
>> SiByte 32-bit    172.84  150.34 -13.02%    154.06  136.57 -11.35%
>> MTX-1            508.42  449.22 -11.64%    453.49  414.43  -8.61%
>> CI20             143.31  140.84  -1.72%    130.61  130.75  +0.11%
>>
>> QEMU MIPS32r2   1208.91 1159.32  -4.10%   1044.84 1044.82   0.00%
>> QEMU MIPS64r2   1234.29 1186.25  -3.89%   1120.65 1088.65  -2.86%
>> QEMU Nevada     2528.48 1648.08 -34.82%   2169.38 1500.05 -30.85%
>>
>> Only the 64-bit Qube 2 kernel normally uses this fallback among the
>> boards tested. The others use LL/SC, which is unchanged. The CI20
>> set/change/clear difference is within run-to-run variation.
>> QEMU timings use virtual time (-icount). The Nevada kernel ran on
>> an emulated 24Kf.
> 
> Can you submit that test as well? We've got lib/test_bitops.c, but it
> only benchmarks fns(). Would be nice to add your tests in there.

Yes, will do!

> 
>> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
>> ---
>>   arch/mips/include/asm/bitops.h |   5 +-
>>   arch/mips/lib/Makefile         |   2 +-
>>   arch/mips/lib/bitops.c         | 162 ---------------------------------
>>   arch/mips/lib/mips-atomic.c    | 144 ++++++++++++++++++++++++++++-
>>   4 files changed, 144 insertions(+), 169 deletions(-)
>>   delete mode 100644 arch/mips/lib/bitops.c
>>
>> diff --git a/arch/mips/include/asm/bitops.h b/arch/mips/include/asm/bitops.h
>> index 42f88452c920..c3e54e93fd3d 100644
>> --- a/arch/mips/include/asm/bitops.h
>> +++ b/arch/mips/include/asm/bitops.h
>> @@ -60,10 +60,7 @@
>>   	__orig;							\
>>   })
>>   
>> -/*
>> - * These are the "slower" versions of the functions and are in bitops.c.
>> - * These functions call raw_local_irq_{save,restore}().
>> - */
>> +/* IRQ-masked fallbacks for CPUs without usable LL/SC. */
>>   void __mips_set_bit(unsigned long nr, volatile unsigned long *addr);
>>   void __mips_clear_bit(unsigned long nr, volatile unsigned long *addr);
>>   void __mips_change_bit(unsigned long nr, volatile unsigned long *addr);
>> diff --git a/arch/mips/lib/Makefile b/arch/mips/lib/Makefile
>> index 5d5b993cbc2b..03f21ebb3b8b 100644
>> --- a/arch/mips/lib/Makefile
>> +++ b/arch/mips/lib/Makefile
>> @@ -3,7 +3,7 @@
>>   # Makefile for MIPS-specific library files..
>>   #
>>   
>> -lib-y	+= bitops.o csum_partial.o delay.o memcpy.o memset.o \
>> +lib-y	+= csum_partial.o delay.o memcpy.o memset.o \
>>   	   mips-atomic.o strncpy_user.o \
>>   	   strnlen_user.o uncached.o
>>   
>> diff --git a/arch/mips/lib/bitops.c b/arch/mips/lib/bitops.c
>> deleted file mode 100644
>> index 00aee98e9d54..000000000000
>> --- a/arch/mips/lib/bitops.c
>> +++ /dev/null
>> @@ -1,162 +0,0 @@
>> -/*
>> - * This file is subject to the terms and conditions of the GNU General Public
>> - * License.  See the file "COPYING" in the main directory of this archive
>> - * for more details.
>> - *
>> - * Copyright (c) 1994-1997, 99, 2000, 06, 07 Ralf Baechle (ralf@linux-mips.org)
>> - * Copyright (c) 1999, 2000  Silicon Graphics, Inc.
>> - */
>> -#include <linux/bitops.h>
>> -#include <linux/bits.h>
>> -#include <linux/irqflags.h>
>> -#include <linux/export.h>
>> -
>> -
>> -/**
>> - * __mips_set_bit - Atomically set a bit in memory.  This is called by
>> - * set_bit() if it cannot find a faster solution.
>> - * @nr: the bit to set
>> - * @addr: the address to start counting from
>> - */
>> -void __mips_set_bit(unsigned long nr, volatile unsigned long *addr)
>> -{
>> -	volatile unsigned long *a = &addr[BIT_WORD(nr)];
>> -	unsigned int bit = nr % BITS_PER_LONG;
>> -	unsigned long mask;
>> -	unsigned long flags;
>> -
>> -	mask = 1UL << bit;
>> -	raw_local_irq_save(flags);
>> -	*a |= mask;
>> -	raw_local_irq_restore(flags);
>> -}
>> -EXPORT_SYMBOL(__mips_set_bit);
>> -
>> -
>> -/**
>> - * __mips_clear_bit - Clears a bit in memory.  This is called by clear_bit() if
>> - * it cannot find a faster solution.
>> - * @nr: Bit to clear
>> - * @addr: Address to start counting from
>> - */
>> -void __mips_clear_bit(unsigned long nr, volatile unsigned long *addr)
>> -{
>> -	volatile unsigned long *a = &addr[BIT_WORD(nr)];
>> -	unsigned int bit = nr % BITS_PER_LONG;
>> -	unsigned long mask;
>> -	unsigned long flags;
>> -
>> -	mask = 1UL << bit;
>> -	raw_local_irq_save(flags);
>> -	*a &= ~mask;
>> -	raw_local_irq_restore(flags);
>> -}
>> -EXPORT_SYMBOL(__mips_clear_bit);
>> -
>> -
>> -/**
>> - * __mips_change_bit - Toggle a bit in memory.	This is called by change_bit()
>> - * if it cannot find a faster solution.
>> - * @nr: Bit to change
>> - * @addr: Address to start counting from
>> - */
>> -void __mips_change_bit(unsigned long nr, volatile unsigned long *addr)
>> -{
>> -	volatile unsigned long *a = &addr[BIT_WORD(nr)];
>> -	unsigned int bit = nr % BITS_PER_LONG;
>> -	unsigned long mask;
>> -	unsigned long flags;
>> -
>> -	mask = 1UL << bit;
>> -	raw_local_irq_save(flags);
>> -	*a ^= mask;
>> -	raw_local_irq_restore(flags);
>> -}
>> -EXPORT_SYMBOL(__mips_change_bit);
>> -
>> -
>> -/**
>> - * __mips_test_and_set_bit_lock - Set a bit and return its old value.  This is
>> - * called by test_and_set_bit_lock() if it cannot find a faster solution.
>> - * @nr: Bit to set
>> - * @addr: Address to count from
>> - */
>> -int __mips_test_and_set_bit_lock(unsigned long nr,
>> -				 volatile unsigned long *addr)
>> -{
>> -	volatile unsigned long *a = &addr[BIT_WORD(nr)];
>> -	unsigned int bit = nr % BITS_PER_LONG;
>> -	unsigned long mask;
>> -	unsigned long flags;
>> -	int res;
>> -
>> -	mask = 1UL << bit;
>> -	raw_local_irq_save(flags);
>> -	res = (mask & *a) != 0;
>> -	*a |= mask;
>> -	raw_local_irq_restore(flags);
>> -	return res;
>> -}
>> -EXPORT_SYMBOL(__mips_test_and_set_bit_lock);
>> -
>> -
>> -/**
>> - * __mips_test_and_clear_bit - Clear a bit and return its old value.  This is
>> - * called by test_and_clear_bit() if it cannot find a faster solution.
>> - * @nr: Bit to clear
>> - * @addr: Address to count from
>> - */
>> -int __mips_test_and_clear_bit(unsigned long nr, volatile unsigned long *addr)
>> -{
>> -	volatile unsigned long *a = &addr[BIT_WORD(nr)];
>> -	unsigned int bit = nr % BITS_PER_LONG;
>> -	unsigned long mask;
>> -	unsigned long flags;
>> -	int res;
>> -
>> -	mask = 1UL << bit;
>> -	raw_local_irq_save(flags);
>> -	res = (mask & *a) != 0;
>> -	*a &= ~mask;
>> -	raw_local_irq_restore(flags);
>> -	return res;
>> -}
>> -EXPORT_SYMBOL(__mips_test_and_clear_bit);
>> -
>> -
>> -/**
>> - * __mips_test_and_change_bit - Change a bit and return its old value.	This is
>> - * called by test_and_change_bit() if it cannot find a faster solution.
>> - * @nr: Bit to change
>> - * @addr: Address to count from
>> - */
>> -int __mips_test_and_change_bit(unsigned long nr, volatile unsigned long *addr)
>> -{
>> -	volatile unsigned long *a = &addr[BIT_WORD(nr)];
>> -	unsigned int bit = nr % BITS_PER_LONG;
>> -	unsigned long mask;
>> -	unsigned long flags;
>> -	int res;
>> -
>> -	mask = 1UL << bit;
>> -	raw_local_irq_save(flags);
>> -	res = (mask & *a) != 0;
>> -	*a ^= mask;
>> -	raw_local_irq_restore(flags);
>> -	return res;
>> -}
>> -EXPORT_SYMBOL(__mips_test_and_change_bit);
>> -
>> -bool __mips_xor_is_negative_byte(unsigned long mask,
>> -		volatile unsigned long *addr)
>> -{
>> -	unsigned long flags;
>> -	unsigned long data;
>> -
>> -	raw_local_irq_save(flags);
>> -	data = *addr;
>> -	*addr = data ^ mask;
>> -	raw_local_irq_restore(flags);
>> -
>> -	return (data & BIT(7)) != 0;
>> -}
>> diff --git a/arch/mips/lib/mips-atomic.c b/arch/mips/lib/mips-atomic.c
>> index a9b72eacfc0b..d68e8afe04ab 100644
>> --- a/arch/mips/lib/mips-atomic.c
>> +++ b/arch/mips/lib/mips-atomic.c
>> @@ -3,14 +3,16 @@
>>    * License.  See the file "COPYING" in the main directory of this archive
>>    * for more details.
>>    *
>> - * Copyright (C) 1994, 95, 96, 97, 98, 99, 2003 by Ralf Baechle
>> + * Copyright (C) 1994-2000, 2003, 2006, 2007 Ralf Baechle (ralf@linux-mips.org)
>>    * Copyright (C) 1996 by Paul M. Antoine
>> - * Copyright (C) 1999 Silicon Graphics
>> + * Copyright (C) 1999, 2000 Silicon Graphics, Inc.
>>    * Copyright (C) 2000 MIPS Technologies, Inc.
> 
> Not sure about this copyright section. But at least, please add Ralf
> in CC for it.

This is basically merging the copyright from the now removed 
arch/mips/lib/bitops.c to arch/mips/lib/mips-atomic.c, I will CC Ralf in 
the next iteration though we have not heard from him in a long time.

> 
>>    */
>>   #include <asm/irqflags.h>
>>   #include <asm/hazards.h>
>> +#include <linux/bitops.h>
>>   #include <linux/compiler.h>
>> +#include <linux/irqflags.h>
>>   #include <linux/preempt.h>
>>   #include <linux/export.h>
>>   #include <linux/stringify.h>
>> @@ -111,3 +113,141 @@ notrace void arch_local_irq_restore(unsigned long flags)
>>   EXPORT_SYMBOL(arch_local_irq_restore);
>>   
>>   #endif /* !CONFIG_CPU_HAS_DIEI */
>> +
>> +/*
>> + * Keep the non-LL/SC bit operations here so the compiler can inline the
>> + * IRQ helpers above. Split the bit number before masking interrupts to
>> + * keep the word address calculation out of the critical section.
>> + */
>> +
>> +/**
>> + * __mips_set_bit - Atomically set a bit in memory.  This is called by
>> + * set_bit() if it cannot find a faster solution.
>> + * @nr: the bit to set
>> + * @addr: the address to start counting from
>> + */
>> +void __mips_set_bit(unsigned long nr, volatile unsigned long *addr)
>> +{
>> +	unsigned long flags;
>> +
>> +	addr += BIT_WORD(nr);
>> +	nr %= BITS_PER_LONG;
> 
> set_bit() already does this math, so you don't have to. With that, this
> function may be as simple as:
> 
>   DEFINE_LOCK_GUARD_0(raw_irqsave,
>   		    raw_local_irq_save(_T->flags),
>   		    raw_local_irq_restore(_T->flags),
>   		    unsigned long flags)
>   
>   void __mips_set_bit(unsigned long nr, volatile unsigned long *addr)
>   {
>   	guard(raw_irqsave)();
>   	__set_bit(nr, addr);
>   }
> 
> And with that, maybe it's worth to inline those 2 lines straight into
> set_bit(), and get rid of the outline calls entirely? That would need
> to have inline versions of arch_local_irq_save(), though, to keep your
> optimization alive. But it might worth it for ops like set_bit()...

I tried the two-line version. set_bit() computes m and bit for the LL/SC 
path, but the fallback call is __mips_set_bit(nr, addr). GCC drops the 
unused calculations on that path. With just the guard and __set_bit(nr, 
addr), GCC 15.3 puts the three address instructions (dsrl, dsll and 
daddu) after disabling interrupts on a 64-bit Qube 2.

Keeping the split before the guard moves all three ahead of the IRQ 
save. The same applies to the other five operations.

I also tried inlining the IRQ sequences at the bitop call sites on that 
build. Inlining set_bit() alone grew .text by 53,952 bytes, and inlining 
all six grew it by 120,720 bytes. Keeping the helpers out of line and 
letting GCC inline the IRQ save and restore inside them costs 96 bytes. 
That also keeps the preemption handling out of asm/bitops.h.

So v2 uses your raw_irqsave guard and keeps the split and out-of-line 
helpers. The seven helpers match v1 instruction for instruction on the 
nine original configurations.
-- 
Florian

