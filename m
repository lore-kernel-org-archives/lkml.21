Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525552;
	b=uILcoAAAVO1SMhb3b69oZXhNyP5ir9l3OU73NKRRTEjFi2rVVgOWTNMQHR28b3I+QChV
	 zGbvdjhvncuJi2Pgl50tg9fIpV30fSBTEuVZmLRtsjDbgbtsaB7U+qdlA/hfVQQ35q0Gj
	 y/JubFPfMPyvxOSd47RVkTZasH/pEEIZhcXuhlwNq0g6iYH4r0EiB6+2ZPVuas8pthjU/
	 Mn5nYMHoSKBKN/adLcULW7PXBfpbKVfWonPYUbDVJ6ggXBaBukFKoR7cItE5gZ0u5qBev
	 tng6Po1S5f3AldrhZJmYWejyWnrHUGWlA0j1pKVBITGc1YJ8g4jE345wHlPu7CYyFow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525552;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lryvn81Do43TTLIOqRJ06EvPrfc+j8c7mMiUen6kl1k=;
	b=Hx7qvaFVHKBbB+UvYdcK1quoErbHHpkDCEvZo520ivgjqNwN0Wi3gAFzVhFJA1DcAk0q
	 MRJsvjPqQF1p6C1Rj2YyK9GxNtGGAXMY7uvvSsgyRSh47G3gwm1LUmqQ5nyXgYX52q4vK
	 WMQJ3H86d8g0YkqfTeAhBNc09JkGTFTR8AdgT67DaEQ8V7C+H4sJIwbFuNwvhUpbY1FA/
	 oyVV2El32fgTq8E1uolq8B3Wronu+YWbWOzEaUl2htg71WbuLp5Bi1TK/DOg/MoiD/Vg1
	 8jVd466FEN1Ek2VBPjX/+WsU3qpeX6hN7WvJLjZ/Kl7TXJkVMnO2Ebe6k9CtTm14MLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xjA3ylnP;
	arc=none smtp.remote-ip=91.218.175.123
Received: from out-123.mta0.migadu.com (out-123.mta0.migadu.com [91.218.175.123])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FEE606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91FEE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xjA3ylnP
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vn1fF2ItRBReKdoAtsM0G7Ai0rm7B3NeEZWxGiK/YVY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798525549; v=1; x=1799130349;
 b=xjA3ylnPXF91PYtnTk3PTQfmPQxvs/asHQ6JgIAFORx8UsqwmrIylA9gV0ItIDKEdyN1i3A5
 kxV/XOJcuT9HimU2nTjcmXibMjCGUOg+NYizv4J+uVTN5wyIZAKa9R21ZxYkXPPkTi8si4eo4Sp
 xvNGmtjhbYptXkmHUGebISgc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 79a6a10b3a57ad88;
	Tue, 29 Dec 2026 06:25:29 +0000
X-Mizu-Trace-ID: 79a6a10b3a57ad88
X-Migadu-Flow: FLOW_OUT
Message-ID: <dc376eba-fdf4-4323-9279-3b13dc5b41fc@linux.dev>
Date: Tue, 29 Dec 2026 14:25:21 +0800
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
Subject: Re: [PATCH v4] riscv: errata: use the T-Head cache operations on the
 SF21H8898
To: =?UTF-8?Q?Mateusz_Trzesi=C5=84ski?= <matjss3346@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
 conor@kernel.org, rabenda.cn@gmail.com, alex@ghiti.fr, guoren@kernel.org,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261229035237.69657-1-matjss3346@gmail.com>
 <136c91dd-87eb-4041-b58a-91f5586be5f0@linux.dev>
 <20261229055331.381073-1-matjss3346@gmail.com>
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <20261229055331.381073-1-matjss3346@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026/12/29 13:53, Mateusz Trzesiński wrote:
> Hi Qingfang,
>
> On Tue, Dec 29, 2026 at 01:35:57PM +0800, Qingfang Deng wrote:
>> C908 does not have the H extension required by KVM, so is this necessary?
> You are right, KVM does not matter on the C908, I should not have
> mentioned it. Hiding Zicbom is still needed for user space: the kernel
> sets CBCFE and hwprobe reports Zicbom, and cbo.clean from user space
> has the same problem. If there is a v5, I will drop KVM from the commit
> message.

Without KVM, what's the intended use case of cbo.clean/cbo.flush in 
userspace you're going to fix?

Self-modifying code should use the baseline riscv_flush_icache() 
syscall. For user-managed non-coherent DMA, your patch just breaks it. 
If the goal is to enforce the memory ordering in userspace, it's better 
to trap and emulate them - by clearing senvcfg.CBCFE while still 
advertising Zicbom. ARM Cortex-A53 errata 819472, 824069, 826319, and 
827319 already use this path for its `dc cvau` instruction.

