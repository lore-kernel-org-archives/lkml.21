Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350489;
	b=sBgPsnAMBTxn0bLkXNb7nQigDRu1pdW3wxSMM7wfB1kGiaGcAonT0xWgJuMcsirlBxnt
	 wd+H0EXbGiFpEREQKSCz5/0SwinVJRf7oqQu+l3CbhjCP6Gg7mzl+dNbAX2b4VvwD3PGM
	 cv+nSOBXwoMRVZidLE/FbG3c7KtJCy8HMebTm58nCdPx1NqEyzK/VpPZRbBHpefIy/Lic
	 tjfxsGo1oELI2qiFu5kNtUYL2+HuJgwpRNJHDsR4Z38Ekp/a8/Vdmmd5BR9TlyduYtCzl
	 41n9BswCD48G3rsVwB6IV2J7EVwBTTIJNeVAK6GKwB2onSih4OFUpGjUUWpL5uV+f3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FeBjuTWXqxvi8yLHW1DyuMld6r/KYNXBTsfIKSJ0NA0=;
	b=Nj+2a09bNEvtmrcRGXPl7pDI7o79ZvMwPyg519DwiECZtdFONalVF/pd6Ig4zDGa1yMo
	 ddpi2N11kzKgC4+amUgnm/gdD+gMG3ks6UNh+0inmcPRdGkF3Ga5MqMl7LLcINFqIYt7/
	 QGvsJPJVT5Unm5E2R80RDKw8Uyy01darpsm3xZRo02BlZzoLpE1IVQDgZZcM57dtWVsbj
	 D4PNbnEv5VyHWE1asSYFAwuKFrClcgTFtr59oVHKIlTD9kzH/wgPjpqbHLLeUxAxSF3BV
	 lxvWfbpgTLZeNsG8i2YwxTK45wHbUXFkRBS8Alfo0YbwPya7XEd8gRbIOx5650bSzng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dcEmY3V5;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA70606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA70606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dcEmY3V5
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-864aea1604bso434079a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797350488; x=1797955288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeBjuTWXqxvi8yLHW1DyuMld6r/KYNXBTsfIKSJ0NA0=;
        b=dcEmY3V5Cb6M4u8kjn/UWlwiyJESPRTIqreCkEbLANMD4CEDinM1WHuJToJefmH8JH
         pEZhgHkE5rhEDXsdNuvT7aL1L5U7eoYGKIIZ+hQSsm9TiUdMZT7r0jPgnBjbdiZ6uDaz
         IthWiwHeZbenL+r4Zd7+i/53BR1sKHVMkvfaYrbjZ9e6wgLRpZqFIhzGwH33PzCQtguN
         Ns8cl7oqVRZtRUdDyauBZ1v00P54/ZshwIhzvR9CyJhh5za2dlMtNcC4JBuGwdm4vtTT
         uBuUGCo+U3rAfCLtPVbdSCu0HMfrRCvv8k/RcPoPTUZ1tZZZ4hMAUGxj9pwshB8seR2Z
         Ms0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350488; x=1797955288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeBjuTWXqxvi8yLHW1DyuMld6r/KYNXBTsfIKSJ0NA0=;
        b=2NKuTzPWKLJunDUFjfdR84fIkbhNG/Wi50GRO/2ljPbvyWOzbB9c2cKOFbwgDegH1l
         epjNKuUueUvktuuIesoNFfh0OdaTdjKIadKd3oqXsF1nfcKWacN0W+N9pxQwbIv1BaFs
         5pVhgalSwbTL8bjT71afQgrFvHQlBT9kD9a+Y7gnd2aLWZeZzC5eRzJgdnVYKv0ds0k1
         6AflPgzRGTmGo6AA3aDsGYtOEVzZXWmMlaNmjo4PidAjzS2b9SLxDeqpVtLFWa3VIGD3
         v4qLWoVZnsrwdTkW6IXD5acjpZkRmmmtCFD3v4UjB6DUzQ1adHQnKd6IlwI/UyRHgaKA
         vAnQ==
X-Forwarded-Encrypted: i=1; AL+hErHp9Ve0lAaEAhaPz0A1JZ7HhIHTAZodZCRcPT0eFmpe0LR6jCAgElDBK3yetPwELPtgPSgmMI6pIickt1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF3ZtexyH/eek9S7camRohCI43WhWCS5jwB6mA4+RKuiRR+4j7
	Rh2DiAnWjfL8JTZiRnD95Ou9ppYRp36WGF/JJrz7vLoVYS6EZrplIglk2GRwj5fnyiw=
X-Gm-Gg: AZFdTZes8At294AtWTfCNOJbltnvNzSuDc8TKk6f7h6ALbLfrId28iLvL8N0S7YoRby
	lKlWt/I+5HxZNlQhns6EkCuwtc7rbfHYjP8u9p+0wdbnrB4j8GMTKHzjNR5K6ZPf99ZwCSJ53hO
	rgpDW/6mD9UC7VE+xyY0Y2zURGa/iPAtQaTDqdvlbL3OWJ6eQfMyprIm/hpFhAyGnFcfdYFZFZE
	BmvqGDp7I5FMEXCpVmFVwmYUR0TrOu9ckrytQYiWHIPBh2+QqTCnEGk7BDNcm/E5fJN0WJkZR64
	nrnpuHef6EMyW3o3oSkIvegBzAWuxueK/pQlRKwhGEdmV9MRIfRFU588AIcvh8dxCE/KgVrp2rk
	mN0pZJRk/jbdTbgZ9Gni0hWIvnfdRN+IYGUWL149CPL7AdV/Lb56VBxIq7cadvDHyxfB1IT/yHq
	cX3amZp9IIsPyM9o/Dlz4um+x38Tf2axHrhGH+S/ECyOKsuoqFKLP8DT1fTOEu1zEZHx1YZioeR
	BGj3KcMv7DpZrmRgSw2P1B5YvOfT3tIoeW0eOmt5gTT5Wr2DfK9lXBPJrGszn1RohT1lE5aHVlk
	U83upEiyhefndicedBvW0XrnEbBsTk9NoDp+TtnbzlWuUCbDdhLmZdClc37jtrOA+tdWTIBALRG
	NQQ0WmKebABRUHlnGb3zd5xCne9HLLEBkn2bt0zmAmwSyQtE=
X-Received: by 2002:a05:6830:4387:b0:821:a94d:3b51 with SMTP id 46e09a7af769-8657991e62bmr2109859a34.25.1797350488003;
        Tue, 15 Dec 2026 08:01:28 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d8692sm2378867a34.3.2026.12.15.08.01.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:01:27 -0800 (PST)
Message-ID: <f7dd9113-b500-43ea-8543-0804d4f8bb81@kernel.dk>
Date: Tue, 15 Dec 2026 09:01:26 -0700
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
Subject: Re: [PATCH] io_uring/bpf-ops: serialize bpf_io_unreg() with ring
 teardown
To: Pavee <pavee.zheng@gmail.com>, Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-v1-1-d73c186f46b0@gmail.com>
 <8b826c08-a30b-40aa-983c-4acbd9ff61b0@kernel.dk>
 <CA+razEPsPw5YJ2M1WcVqbOW4eewuynZoCehrk1tNec8h+_RMnQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CA+razEPsPw5YJ2M1WcVqbOW4eewuynZoCehrk1tNec8h+_RMnQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 7:12 AM, Pavee wrote:
> On Sat, Dec 12, 2026 at 02:16:25PM -0700, Jens Axboe wrote:
>> I don't like this patch very much, how about something like the below
>> instead?
> 
> Yeah, your version is much cleaner -- no extra field in io_ring_ctx,
> and rings that already detached BPF ops skip io_bpf_ctrl_mutex too.
> 
> Just one small ordering thing on ->bpf_ops:
> 
>> +     scoped_guard(mutex, &ctx->uring_lock)
>> +             ctx->loop_step = NULL;
>> +
>>       ops->priv = NULL;
>>       ops->link = NULL;
>> -     ctx->bpf_ops = NULL;
>> -     ctx->loop_step = NULL;
>> +     WRITE_ONCE(ctx->bpf_ops, NULL);
> ...
>> +     if (!READ_ONCE(ctx->bpf_ops))
>> +             return;
> 
> Since mutex_unlock() is only a release, on arm64/weakly ordered archs
> WRITE_ONCE(ctx->bpf_ops, NULL) can still reorder ahead of the unlock,
> and READ_ONCE() won't order the rest of io_ring_ctx_free() after it.
> Swapping those two to smp_store_release() / smp_load_acquire() should
> make it airtight.

Agree

> Happy to spin a v2 with that and re-test, or feel free to just take it
> directly!

Please do! Thanks.

-- 
Jens Axboe

