Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129129;
	b=d2kz6TpGMVHC8EtIXhr/Y9tNjsn+nlNed4qnGL63L3KmCWYtdZXmd4C9f4TBLTpMrX1y
	 DRfEMxXhqrBBO+EDK8tqPXTqWBCPCktZk2ntGcDQr0w6/qE7RYb60gHe/nlB7O46NQFyX
	 SLp9RI/LKOWDnSf2rqF7xuYxErbOpARD1EpAJn2Hs0tlQNt+0xkfol6hY48VANlUCcXNn
	 LfxNX/m5UI6VnQtz+p0i8v82CgDVb5TbWxwrEPO1tj9S7tGyQzcZI8OKI52385j9K7vDY
	 nfnYSAik7JghF6Vof5m2UGM2VdMEQ7G4XFXIBWQ5Vunfwe+Sl0XxSEmaEXpMieoX9fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129129;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oZTB7yh2hXkf6rt4QiUm0JDTfgmWUacl6uB7nOYkPP4=;
	b=aApuD4Nn0nBqkJoNqmtYLpc/kk4jNDVQ53FAd0WRnP3YUfmxpNrE2CgA1L488qvrtX70
	 +JkeRBbf6run2YtcYC92tVHNIV2dMBrg/rEXQtj5WyySij5eYQShQj6yQ536DiGZZpMb4
	 V14YNQ4d77g2KJR6h3YNU8R/W0e5DqR8Y59eHvMku+Nom7ItKoke5yMTOG/uqQfX4BeFs
	 cVJVvQXX9rpyEKO82StyNqjOh3hmZTpVRAplZ6ms4V3wEw97UYiBCxIZeOIsRZs7X59oC
	 yj15ydysxTt5+yJhDWNpQ6npZ/j9trxC1/jnld0LnLpb4DVQzekxUZgQG2PD5f4aZZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZQhDgFTs;
	arc=none smtp.remote-ip=91.218.175.92
Received: from out-92.mta0.migadu.com (out-92.mta0.migadu.com [91.218.175.92])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A333606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A333606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZQhDgFTs
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cqTKWVnXgZCzKhFm13AKfWXTYjxDulMBMGZrNSVf5HI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798129126; v=1; x=1798733926;
 b=ZQhDgFTsybuIYwX3qxAItl6hCsAJAI3DQnI2alg/109LBeGXR1u9Bbdcz1H8W7uEQDhFrXl3
 c9YGxvnd5kFxnRpTSO5tFdA3BVVUksU0lb47imKVftDijJGpY7/IMipvSEO2oUBcdEkKZe0mc6n
 gkCT/RRcI4biKyw7jcQRE2pY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id be61db36e1e5f41f;
	Thu, 24 Dec 2026 16:18:46 +0000
X-Mizu-Trace-ID: be61db36e1e5f41f
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 16:18:44 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: visitorckw@gmail.com
CC: geert@linux-m68k.org, linux-kernel@vger.kernel.org,
 linux-m68k@lists.linux-m68k.org, wangyang25@otcaix.iscas.ac.cn
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_m68k=3A_add_=22memory=22_clobb?=
 =?US-ASCII?Q?er_to_arch=5Fatomic=5F*=5Freturn/fetch_asm?=
In-Reply-To: <ay1FMCgoOU9QkMaX@google.com>
Message-ID: <C45D07DA-4DF3-4FBA-B981-42287B50135F@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 24 December 2026 16:15:44 GMT, Kuan-Wei Chiu <visitorckw@gmail.com>
wrote:
>On Mon, Dec 21, 2026 at 09:30:27AM -0000, wangyang wrote:
>> Under CONFIG_RMW_INSNS, the CAS loops in arch_atomic_##op##_return() and
>> arch_atomic_fetch_##op() list "+m" (*v) but omit a "memory" clobber.
>> Because Linux's value-returning atomic RMW APIs act as full memory
>> barriers (including compiler ordering against unrelated memory accesses
>> observed from interrupt handlers), add "memory" to both clobber lists,
>> matching __arch_xchg() in arch/m68k/include/asm/cmpxchg.h.
>> 
>> Not build- or runtime-tested on m68k hardware (verified patch context
>> against current mainline).
>
>I believe maintainers expect all patches to be tested. At the very
>least, they should pass build testing, and ideally, they should be run
>verified in a real environment.

He pulled this stunt in powerPC u-boot too:

https://lore.kernel.org/all/8D5B5EB8-3CAC-47A5-A304-FB068645CE7C@linux.dev/

What a shock, same exact patch type, adding a memory clobber, also, tom
had a bit to say:

https://lore.kernel.org/all/20261222181921.GH7757@bill-the-cat/


So itll be your decision whether you take it or not.

>
>Regards,
>Kuan-Wei
>
>> 
>> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
>> ---
>> diff --git a/arch/m68k/include/asm/atomic.h
>b/arch/m68k/include/asm/atomic.h
>> --- a/arch/m68k/include/asm/atomic.h
>> +++ b/arch/m68k/include/asm/atomic.h
>> @@ -48,7 +48,8 @@
>>  			"	casl %2,%1,%0\n"			\
>>  			"	jne 1b"					\
>>  			: "+m" (*v), "=&d" (t), "=&d" (tmp)		\
>> -			: "di" (i), "2" (arch_atomic_read(v)));		\
>> +			: "di" (i), "2" (arch_atomic_read(v))		\
>> +			: "memory");					\
>>  	return t;							\
>>  }
>>  
>> @@ -63,7 +64,8 @@
>>  			"	casl %2,%1,%0\n"			\
>>  			"	jne 1b"					\
>>  			: "+m" (*v), "=&d" (t), "=&d" (tmp)		\
>> -			: "di" (i), "2" (arch_atomic_read(v)));		\
>> +			: "di" (i), "2" (arch_atomic_read(v))		\
>> +			: "memory");					\
>>  	return tmp;							\
>>  }
>>  
>> 
>> 
>
>

--- Thanks!
