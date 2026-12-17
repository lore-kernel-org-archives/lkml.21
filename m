Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500722;
	b=i1lCMpfPsmQOpwoFexMR013FT5a9zloW9VBILjSSh35VSovMblqk1x2kZ9nwx3TdxvFD
	 v1eCiAAWMoVoEiifB0+2NqK0oWHFCTN5j8E+ZEFxdNC541OZ1QAT56EsZ92kEVItsjNc0
	 NyIccmWwQMigbwltbPBhmDvN4psyeY7yTIJMAksA15pN08xO6/8wO2em6b0658NyaWv1k
	 9Nn/TX8sPiEJMOw6kxHkAhm46O2DMCfWHIL0zv0h9u+njLoxLZW5lqW7eN1SqU4vos6E1
	 mDuLyVfJ1YKfLDKw4XkvYddhCI1Ygs2xsWmACn0ceaLs0QAc8N/RsJhB45on8FCbUow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=diCSJLjckNQr7kuJJiBZf8Y+OBlv5Eu1GSxOejORq0U=;
	b=x+aH3clYdz4EkuOWqU9VssEFFLjv1nX3KOzOiQGy5buzvSxnAI2D7qNGTnnA5fQOyn2V
	 Vo9DdFE3YRAH3AewqYYcnsW5qfAdvRT04MFDmamRhit7UHBCw91fD9nJ5UDizVSvokslh
	 /CMUWxdg/W3qIUuWw4ftmzowfabGHijiH59DGmcxoMt6KC6CYgGfIx/kuFW57SPb9D9VQ
	 E18wcYPnWnf9wggLu/SgMZbXi3AySQbWjEN+VspOTgIk+S6tHyjQrTLzCtZ+ASnwCXv8D
	 lmobwVyHwS7VpnqBz+z1gnTcz+pf0B0X1HHUIckLLXApJ98xrTPdPZWfl41gbn1NbGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StQ7jB38;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEB1606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EEB1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StQ7jB38
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b877050391so302252a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500721; x=1798105521; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=diCSJLjckNQr7kuJJiBZf8Y+OBlv5Eu1GSxOejORq0U=;
        b=StQ7jB38fB/pf6GJHO8vXpPw4zJR6WwbI0o43B0Lq7wSSuIitTI0CpIPaER+qkQ16y
         8q2DY98lrMFUD4LdwoaJ1x9xG4SvKkpjtrh4rFrdNWzYR2JtZeohrHraK29G/sUGbW38
         GzkscnfHuieBaglvbzB0xrMf9XH8FkkHawbHzY6dGKN8YPh0wV8hKv+fj5fi+AqvP+9A
         KjLrJ0zG36RLPVjbNZSxqkYCp0mfHBwb1QN8qraf0tGxV2nXAJxiOwmKc4BYTpznKPLk
         cwCCsDlERkF4lbLVJXvGQaIz5g3h1fuEwkkxq0/kke1775VtIsENKlTuLRzaMzl6Zdx9
         Dlog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500721; x=1798105521;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=diCSJLjckNQr7kuJJiBZf8Y+OBlv5Eu1GSxOejORq0U=;
        b=uVnbW9LdqQnDoeGjSsnmEYBR/9CXhmUtt3qd7C8IAAZdvRuU9SGCv9Nv69P9E9H0H0
         iQyyACF/agQ+SE4kTZmHlle/QmUdaIXcOsKpJgE6btj866ro5tYLmtXzY7J7ZvtyBsf8
         vvBybYTyB/VrwOaQkyPVYsZmltGiLaIvqBYaGTK/pnQWjRDZdsBUvZn/qTzwLcfoMXna
         fBmVbh8PDAYJkg2MoWsZbILc5GyM4y0Q+KQicxmo4dHzYkG4zagoEoiMOmw8iQ3KztBf
         IJrxb1hwxKuPwDVZ9NJ6k74A8ZsZOrjzGVXqaQRlSOhFrltzJ6r2wxpelZU/i3jdlG0W
         mIjA==
X-Forwarded-Encrypted: i=1; AL+hErFH4Kx9lo6JmLMGjiwYrKHW7qD3v9jK6KfD+uaFXV4wpMu7MyGVtuRPq3mBWdIUYHJw/J+Iw5AP6jjkkmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiU438ecENj5+GC06aMaIN7jWGrygDruMiHfRz7Oa29cdCob1x
	DZw4JXfxzbNoAtVqjNra2tLRD6blX+f7Yn8hzwszY7R0zWPls+NrW5ap
X-Gm-Gg: AZFdTZcIAtwqXW1FWi8lBLlaaW+jN2xPkIBvvs/KDwY8zimI5ewO1kNwNXFKtkZLOsD
	n546ZfDAXARIVc0aKuhKGeEeMbbd1ApYDeEUK7jA1KlGlvegpqtQoCUA4Xbq57HgQB+ESLVhxZ/
	uysw4Z45+VuEza7L4ZKfmsM4N2eCZj7pnGvw6BDP8QY5SOqrDUgJ5puM/7YFYLj9RFhsMAXlDj8
	y/NujXcr65TubErosbs4YlrIJPnsckEOjp3713P9WY1DAimlGjcBZ7hOjqgYufuGx9Fx11gnQNl
	a1B+sJKsV5WQtbt8AteWQqlqKihQhWGhbVLlYUJXg21DfrbXzivLE30IXh3BbVIFoQ2zYwtwoDk
	KeH+vmzdSVmM6g/UiXyqy9WFl5mvKifcuVsjTe69/zBUPtbw+LUazeCwhUeNFPxhnTuUXhy22Pt
	dVwDv++qjD4N1z8s0pQ1eSiM6mxzLVmJdWd9FbbGiMxCcFQY6CMVmZr055q5X14IwBZWADoAXoR
	tDJUFsXZDFc+54dmXYUE4n7ifTK3XNXlcppUoO7D8OtX7JnAzPHQxl3gB1+1ZpVf2z3sKr2bUVH
	/vAHz20GVHoB5Mf38nr4JtmIP3qh2mmyyuFPT8IvnDkiTRq852D9W0UjjNZQcpnXrj4i9t67Bma
	IsRdfIXFCDQf2qoWJe69pFDmIlRcx9FK3tZkSCn2M0S7ESg==
X-Received: by 2002:a17:90b:4a87:b0:3b9:5105:634c with SMTP id 98e67ed59e1d1-3b970179edbmr699396a91.28.1797500721371;
        Thu, 17 Dec 2026 01:45:21 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm15499506a91.13.2026.12.17.01.45.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:45:20 -0800 (PST)
Message-ID: <f625f0f1-2d3c-4340-b4e4-4ca9dbefe860@gmail.com>
Date: Thu, 17 Dec 2026 16:45:15 +0700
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
Subject: Re: [PATCH 0/4] crypto: sun8i-ce - add hmac(sha1) and hmac(sha256)
 support on H6/H616
To: Eric Biggers <ebiggers@kernel.org>
Cc: Corentin Labbe <clabbe.montjoie@gmail.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, linux-crypto@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216195526.GD2008@quark>
 <d0a18e6a-f10a-442b-bf4f-fafd40d7e146@gmail.com>
 <20261217090627.GA166480@sol>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <20261217090627.GA166480@sol>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17/12/2569 BE 16:06, Eric Biggers wrote:
> On Thu, Dec 17, 2026 at 03:15:25PM +0700, Woradorn Laodhanadhaworn wrote:
>> On 17/12/2569 BE 02:55, Eric Biggers wrote:
>>> On Wed, Dec 16, 2026 at 06:34:24PM +0700, Woradorn Laodhanadhaworn wrote:
>>>> This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
>>>> Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.
>>>
>>> Has this been tested with any specific kernel feature, with benchmark
>>> results showing that it actually improves performance over the existing
>>> optimized CPU-based code?  In almost every case this style of offload
>>> driver has actually turned out to be slower, sometimes by a lot.
>>>
>>> Also note that SHA-1 is very outdated and rarely used anymore.
>>>
>>> - Eric
>>
>> Thank you for the review and feedback.
>>
>> I ran tcrypt (mode=400, klen=20/64/80) on H618 to compare 
>> hmac-sha1-sun8i-ce against hmac-sha1-lib and 
>> hmac-sha256-sun8i-ce against hmac-sha256-lib,
>> and as you expected, the hardware offload driver is slower across all
>> tested sizes.
>>
>> I also ran tcrypt (mode=400) to compare hashes offload driver that already 
>> exist on sun8i-ce against CPU-based lib, sha*-sun8i-ce against sha*-lib, 
>> and as expected, the offload driver can't outperform CPU-based.
>>
>> Given that, I'm curious about the longer term direction. Are we actively
>> trying to phase out this style of offload driver when it can't outperform
>> CPU-based code, and how should contributors think about existing hardware
>> crypto engine like sun8i-ce going forward?
> 
> Most of them are actively harmful if used (slow, buggy, etc.) and should
> just be deleted.  A lot of in-kernel code already opt outs of using
> them.  Some of them are never used anyway, even if enabled, due to their
> low cra_priority values, incompatible flags, or other reasons.
> 
> It's always been a bit of a mystery why so many drivers/crypto/ patches
> get sent (and then accepted) without a technical justification showing a
> benefit to an in-kernel user.
> 
> Perhaps you could elaborate on what led you to send these patches,
> including with a false claim that the new algorithms are "accelerated",
> despite them actually being slower than the pre-existing library code?
> Was it just the lack of benchmarking, or some other reason?
> 

Thank you for the reply and for pointing back to submitting-patches.rst.

My intent was that I saw HMAC-SHA1 and HMAC-SHA256 support in the hardware
user manual, noticed it wasn't implemented in sun8i-ce yet, and wanted to
fill that gap. I didn't benchmark against CPU *-lib upfront. I just 
assumed hardware support would be worth enabling, so I shouldn't have 
called it accelerated.

Best regards,
Woradorn


> It's probably time to add something to Documentation/ to steer people in
> the right direction regarding drivers/crypto/.
> 
> It should not even be necessary though.  I mean, "Describe your changes"
> in submitting-patches.rst already covers it:
> 
>     "... there must be an underlying problem that motivated you to do
>     this work.  Convince the reviewer that there is a problem worth
>     fixing and that it makes sense for them to read past the first
>     paragraph."
> 
>     "Describe user-visible impact."
> 
>     "Quantify optimizations and trade-offs.  If you claim improvements
>     in performance, memory consumption, stack footprint, or binary size,
>     include numbers that back them up.  But also describe non-obvious
>     costs."
> 
>     "When you submit or resubmit a patch or patch series, include the
>     complete patch description and justification for it."
> 
> Anything without that should not be accepted in the first place.
> 
> But clearly some extra explicit guidance/policy is needed here.
> 
> - Eric

