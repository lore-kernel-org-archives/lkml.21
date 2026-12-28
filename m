Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469076;
	b=xkhyA/hQDJzooxfwKyC+Iz5omg/FB/IQOtZ2LAhzHApAJzrX+jl4jpbi6UYUyyiLEt6e
	 MCWjCZZpcDQOZKbeSrRmvLduuSTCl0im+NA+QLlevNjNfpBYHa9/mXH9/UUyFRinLSLlZ
	 mem/6Bf5FI9lBGMdLKMY02UZhsOmvpSYdiwqYlt+1J7qNkvObQ+QBVULZFNXiDfCPA2Kw
	 fyqIWyEPcJ5Znrx33Z6aC2eIn8fvQypIIlbkuZVxWHDktb/fv0RU4N5utTvG3cRuzS+Mg
	 s/m7ZYgJakbcHFKsKvWAYegL0wZaHJeWFipcWPQTCZR4wCrIzg7g45XBZe5wwJX1/rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469076;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nwz3sll3XL6tllcg5ZqN2kxRvA4EM3cHWi4T0Jbjcjk=;
	b=BRr5OJ5m5fDEZ98lV16b1yihFoQjsQUMlCwP0+1nBXMV5PPHXUh0CM0Yb+z+yTZwiDLm
	 mbQXCFykywsoRJ5ChaSiSCpx5DGZEqnd9bCMq0FshQwksFDdQLnJdt+KyeQBmGypxPZKU
	 QRoWhjcOsguKPZkWqJAn3ESYP6sSo1UxtsprZ7Ir9DrZVUca8CWX/YzRqrV2NFr2es7u5
	 oU7weLqm0Cbm+CfcTTSLtRbmdT41FGFQCwZ/jkADqcRoWyPLscmJvxWp8YzFpO5XF92ls
	 uaa3905dGCZmRuny5QwX4oNLC3HqESd2tSZI1XOV3bfdmv9AzIyrmqN1bsfLvUIuQxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ogbnvX1S;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88C4606A686
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88C4606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ogbnvX1S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=nwz3sll3XL6tllcg5ZqN2kxRvA4EM3cHWi4T0Jbjcjk=; t=1798469075; x=2113829075; 
	b=ogbnvX1SoNHjm9zmFuwuVz/v3C1iA0oTC9i6aynQZ+arbudUccrIe5fu3pQoL1fKkf+an36Nkv9
	E45i5MSB1qR164Gq+GUkXcboO9MZLG/02GApBAGH5DP8PapINMg8Ti6e55/9gNlI1p39v1gpWSSpu
	IWucdwgr6/FCfArVviNChL7jZq0PDf+LXWFk1QPW6p5aFVGjOIM1JV8IWP8f3eK6qBX90wK2ph8SX
	QTkSpkmZ2VnxxlFYdo/yS8I9wZfct6dmghcnMI2Y990BVdGSJ0hL5ue5XcXRsHZn15zy0T3qF1Ct9
	iQZCsj8jtzo5yc98965x2h2NBqPVEqTL/wog==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xiBxd-0000000AktB-02wb;
	Mon, 28 Dec 2026 15:44:29 +0100
Message-ID: <75c72aeb-b658-4870-8b5e-856ff2cf8205@igalia.com>
Date: Mon, 28 Dec 2026 23:44:22 +0900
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
Subject: Re: [PATCH v7] sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <e82a9c7e76c6b9a004b4fe8d0773c7e1@kernel.org>
 <20261223130259.311038-1-changwoo@igalia.com>
 <22a54279ba705e0b247d864a25e7ca5f@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <22a54279ba705e0b247d864a25e7ca5f@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Tejun,

On 12/24/26 7:55 AM, Tejun Heo wrote:
> Hello, Changwoo.
> 
> On Wed, Dec 23, 2026 at 10:02:59PM +0900, Changwoo Min wrote:
> I'm worried that this is too easy to get wrong, and too subtle and difficult
> to reproduce to debug easily. I don't want to push it onto each scheduler
> implementation either. Would it make sense to have the kernel also keep the
> owning sched's id and a sequence count next to bpf_priv, updated whenever
> the owner changes, and have scx_bpf_task_priv() do the safe thing? It can
> read the sequence, the value, the owner id and the sequence again, and
> return 0 unless the sequence is stable and the id is the caller's, caching
> its own sched id on first use. A scheduler which knows better is still free
> to read the field directly.

I agree. It's worth spending a few extra bytes to rule out a misuse that
would make a nasty, hard-to-find bug. v8 does what you describe.
The id is the low 32 bits of the sched id, as with p->scx.slice_oob.
That squeezes the value, the id and the sequence into 16 bytes, so a
lookup can read all three from a single cacheline where the layout
allows.


> 
> The reads would need to be acquire loads for the weakly ordered archs. An
> acquire load of a task field written in inline asm loads fine here from the
> ops' task arguments and from a DSQ iterator's task.
I used plain loads with read barriers instead of acquire loads. In
qmap's lookup_task_ctx(), for example, the same load instruction gets a
trusted task on one call path and an RCU task on the other. The verifier
accepts that for a plain load but rejects it for load_acquire. The read
barrier is barrier() on x86 and s390, and a fetching atomic elsewhere.

I'll post v8 shortly.

Thanks,
Changwoo
