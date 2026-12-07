Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655745;
	b=SBAAQduomeqYQRHPuj2YQKt6tf3REw2T8OZEbvSoyVxMcO9pLg9J3Au2pT/VjE1oR5u5
	 4idZt/1Fv0EvK5Oe2pvGWOkcxKXyak+rGDVbfut3F1hQCaCGv9L388VtKIUixMm7wclaE
	 4fQ7Vlp5OpSs0biWWWl2IVvCBOdfV0THD5f2n9JrZAM82ukCkIMqipLJYWyULzsKNKRD9
	 DZkEBrArj77no2y1LeT6cYKO29Bv0K1wvEZ2pOlQEc1BMHkx2peNTvE+EMU7o3GnGNSbw
	 CqjVSrer+rFEIB9Wx2d6s3p9oSAAYv08VHyqp/ZJovEqrEwJ0mTnSROGR/tWsOItybQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655745;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=YrszlhyQ1jDxsw45Ur5OXM2IHNKAFCff/gmE2Uap/RU=;
	b=C1RpqE6K35rdRYaGxIjZ6Uldtbjv/wFc5NrkeT5nLd2y2LaV8VfTECa637HnSYtYY7Me
	 /OPpAwgRQ5ImJQ/VrBmGmZrub2oBE6z4jLKad+8OZaS/I59aqrJ4vALx3QyXiv7I7f1xG
	 XuOxuSjkUp1lkQekYPMYT4o6zHCVaJ+RcWpjWT657HCPisZzhe+xiJP2IB30Zj/zq+9Ix
	 /8xsqbFDVXbcwYM7sg59tMyyqkQ/bUs3fRjf2RFeQdcCTPO+RoM6XP3WJyXmkmgY4POX9
	 Fre/ZunOhlNBVXdrqhNrmdxLCRaRxhrWfJcAZpUP1+6ggfRPU6784GT0WZWAdZ9M+0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aIyrbjTM;
	arc=none smtp.remote-ip=95.215.58.83
Received: from mta1.migadu.com (out-83.mta1.migadu.com [95.215.58.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62B560A2607
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C62B560A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aIyrbjTM
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=F67fS6YcfbOns+19kIKp6SRL24iYkLgIPDD6g8/iSFI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796655743; v=1; x=1797260543;
 b=aIyrbjTM77eSmMLzv2yiUyi0Dt2nI8grK8SuhnseZA8ZiL8lul9hM25zW8TqDEq7utoDEmd6
 2IHZc3qBKKXJJHYQhFG26shusSriRcUb4WEByN13jex3H8FDvA3HgBfFuDSs3C5ms9rBf6bvEt8
 H+UO8ENAvK24cK3ezLcv9Qf0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cd029574f0113954;
	Mon, 07 Dec 2026 15:02:22 +0000
X-Mizu-Trace-ID: cd029574f0113954
X-Migadu-Flow: FLOW_OUT
Message-ID: <d33b4764-b91e-4d7b-bbf2-8d3e2db408a9@linux.dev>
Date: Mon, 7 Dec 2026 16:02:22 +0100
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
Subject: Re: [PATCH v2 1/2] riscv: misaligned: Do not decode cm.push as
 c.fsdsp without Zcd
To: Zihui Guo <youzih27@gmail.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <69e7d0d7-d0c3-433d-bebb-c82eefdbfe38@linux.dev>
 <20261207102401.3998595-1-youzih27@gmail.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <20261207102401.3998595-1-youzih27@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/7/26 11:24, Zihui Guo wrote:
> Hi Clément,
> 
> Thanks for looking at it again.
> 
> Right, Zcmp and Zcmt are not exposed today, and I do not know of a
> Linux-capable core with Zcmp. This patch does not depend on that,
> though. c.fsdsp is a Zcd instruction, and the emulator should not
> emulate it on a hart without Zcd, whatever else the encoding means
> there. On such a hart the encoding can only reach the emulator as a
> misaligned store if it is a Zcmp cm.push, and today that silently
> corrupts the stack instead of sending SIGBUS. RISCV_ISA_EXT_ZCD is
> already detected, so the check needs nothing new.

Hi Zihui,

You are right, that's not directly tied to Zcmp but rather to the 
presence of Zcd. LGTM then :)

> 
> If you would like Zcmp and Zcmt described properly, I can send a
> separate series that adds them to cpufeature.c with validate callbacks
> (both need Zca and are incompatible with Zcd), exposes them through
> hwprobe, and lets the selftest use that instead of probing the
> instruction. Would that be useful, or would you rather keep Zcmp out
> of Linux?

I don't think it makes sense without any supported platform and 
emnbedded profile is not the one currently targeted.

Reviewed-by: Clément Léger <clement.leger@linux.dev>

Thanks !

Clément

> 
> Thanks,
> Zihui

