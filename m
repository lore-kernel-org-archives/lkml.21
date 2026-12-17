Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526502;
	b=AzUTD1IqR6CiIbxikkkv0oLvnsnSre1Tv8qWUJ6t0vsGTfcgnowsRd0Ja2MQEtS9Svid
	 SOJCU0gLYVIfd9VhOMx1hvd8/zBJWx02DQCTEum4wWp9QLd0ialiQCg4+YWJeKFiqKeLL
	 0rQC4DmgoBkZhqZ6+gjoSSnigR/zmmysNckxfu40Plag9xxuyJFVbymiXA/lTlqSHC/cz
	 JC9h81dy3qcFzCCLNaBwRTHj8uChWxiBivYdIf/U1vey9BKTadF8rPi3yND7qxobJhnEO
	 kCJYVtNzFX7tSXqP/o8UhP2m86wacyoRFg4z0B/Uh/rw6OY/nPXAZd9mYBxwuDzWDvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rsSzvXNDs/rpTfgI69EC3I6gZwxFc6nko8IVsRizKkU=;
	b=lEJtzbCmFGbcsd9lRy6FTG3+jamvNPEWS4PCROqlBHnep8Sx/qJWZTZwQELPWIp5mYWH
	 2XeCAWxNIUFGpKYQCf2RKDDEIPj3TA6zfiZJl6X8NcHwf6FMZwg/65SexQ0SJ4xzWSemL
	 ukAhEjog1caZLtvaZqwzJu3OaDol2krhLIzNjcR8aUuA3piV7oPNDuArmhTfUPlHiudhn
	 xj8vkvQ/V6fgtU+N/RU6W6djspAXDbXVwZl7h7NMTCQlCLnlERsWeybx8R+IYUhfbSpzA
	 151at0dQLWNJTPGvbzSW8PurDF9NOkHlTwwABdfB4hNzi1AMMu+WJvx/aSJ2US3tDJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="Hm/s3IrC";
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15011606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15011606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Hm/s3IrC
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-7255d0d41ccso545723eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797526500; x=1798131300; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rsSzvXNDs/rpTfgI69EC3I6gZwxFc6nko8IVsRizKkU=;
        b=Hm/s3IrC2Nz/S2reFk2wODwQEp7Kfijbe0fuv2UCgjzj2+Ezu1QQGugcLXPvTUzzrq
         GEhTIR2IHVunHIsBJcqmOa13IKXczN5HKQ2Y1+iDPgUKW7s8tsk9qfd9XPCP0X51RJub
         C0lSyVj2c5geMH5gtPekY/P2zt0l8t9UM2SFqSmJzUAxf4k1xn3oauUBLGfBFP37vanf
         p1C/SsFslqcrCUg6xTOO1DI+fBVZFY4hBm6pLoHjlc8xGDOlDzNRqT+suyNMDFmm+HUI
         NVxU8lZz3nSOTeTefmC4F0pFFAqysXUaMYA8OI75Zpa9xie0AhLknMjmo8ndeE7JKU0U
         RmDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526500; x=1798131300;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rsSzvXNDs/rpTfgI69EC3I6gZwxFc6nko8IVsRizKkU=;
        b=qVn7KCkficlqkpQCMWFoW5GiUM/1E7GWs3JLBr/oA6y6HxjXEDqMRtIepFlvWIex7j
         /KEJrU4jdpRaJA5Za1+B6MLQiSriFVkIMwYe9iHWBiqcOqCNVljE8BEX9hLntWzirfQ5
         +CkNzMvIijlas9tjzNVul5MryCEFi1x/YXYhzjuWzvLY4ufXolNzW+PlTU3FyCSisDep
         Goe0SPHWLuZ+INJ241WSzr50iySo2FMwZTlObKvLahS8e1FqBDrx6mINH7zPiEDFbE3u
         dpC/GY4HDuhXVDNMuj4L5Jw4QAY5YSImR3ZLqafm5osn1dd5SrKnCn64ce1E8KlqbUFw
         jyTQ==
X-Forwarded-Encrypted: i=1; AL+hErF1QXQmit38ZHJ+67/GY8Sf8XhlGEcmbSaUoCpacgCPcd3jIY8484RCwscm0h7oT1gPgXl5OxtcdUmKxPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYGgOLm1QLxOc9Y5QyhmM5CKUWaly6Aan6hqmclKbmdXYpkwrH
	M7yyz8Esus/B2hbjT5/rBbDb3hmjaAB4QWo2IuNNsAIputHFQqo7E9EVWtc4WJ+4k3o=
X-Gm-Gg: AZFdTZdVVV2u+pjPKIKayAX5kBvcs4NXuCQCBtE0TonNkw3To6KPJE4cN2fI0H5NMgO
	ZmU1vqP/nqsba5GUEzzmqb9YzZ37TftxcLtiIbBwY85mu1tWvZ44V5SMA3rk1LW/Dmz7dydqqzq
	z3OdBIWvRVy6kKHzwsB2rtVAjxBQSuWJLazO5uLjYiobe23tAuOqV2XHT+nBHAbSTbu/0p14TFO
	VP02akDdN87+DJEHpObxNdj0U/9zubloTTw763ixkCsyEmPy0m8hYP7rjb57otTICi20inDu9Q/
	q1/jZPceKoviiRjo28T3FGVEN96iJjUbDTqLzJqi4uH+djiI1LKcBTYPemvfoI+HWDP18M2s7Qr
	M6hFRRfCOaCPwLLPfU76jrvTj5w4TbG9SvFy34G50ORc4MOw5GQh/zz9ya3VCezFAw6ODDntFaX
	+pRprmUA5kA5+3sp8uGy7jD/QamV1c6j8dJCKRmDtGhnZiQDXz4N1X1Zo6QyEje9fauIn4aoYL1
	xMIbyUP8GHOoyHNl9Xx22QQt7DNGl8PzF5zAmLeRZQBc2xdloKgE3kpNSCm6+WO40TYf2t+9Rus
	h7iaSV3NHqXo90O+QYR2iSHLYujrzFpYfPf9z9UhvdTdO7Op2zKPx6J7ZBy6RkLSE8oUxf/BQxT
	2XEr/6Nc9Has5bwvPjaEDVX5NkKvBPomd6qYj4ASI6NWRx3ylrmmnDRZSGe/UKh/hkXP5
X-Received: by 2002:a05:6820:c8c:b0:71b:7bb4:bb70 with SMTP id 006d021491bc7-725e1d8d798mr1665743eaf.68.1797526500043;
        Thu, 17 Dec 2026 08:55:00 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71df9eb97b4sm8343916eaf.0.2026.12.17.08.54.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 08:54:59 -0800 (PST)
Message-ID: <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk>
Date: Thu, 17 Dec 2026 09:54:58 -0700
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
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
To: Jan Kara <jack@suse.cz>, Matteo Croce <technoboy85@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Ding Feng <dingf3ng@gmail.com>,
 Paul Eggert <eggert@cs.ucla.edu>, Benjamin LaHaise <bcrl@kvack.org>,
 linux-aio@kvack.org, io-uring@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
References: <20261216165236.49641-1-technoboy85@gmail.com>
 <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 9:49 AM, Jan Kara wrote:
> On Wed 16-12-26 17:52:36, Matteo Croce wrote:
>> rw_verify_area() fails with -EINVAL any read or write where
>> pos + count would exceed LLONG_MAX, even when pos itself is valid.
>> Such a request should not fail: a read should return the bytes that
>> are there up to the maximum offset, or 0 at end of file, and a write
>> should write what fits and return a short count.
>>
>> This breaks ordinary programs that read a file up to an end at or near
>> LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
>> the last block, where it should get a short read, and cat fails where
>> it should get end of file:
>>
>>   $ truncate -s $((2**63 - 1)) hugefile
>>   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
>>   dd: error reading 'hugefile': Invalid argument
>>   1+0 records in
>>   1+0 records out
>>   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
>>
>>   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
>>   cat: -: Invalid argument
> 
> Err, guys, is there a *real* usecase for this? It's hard to imagine some
> application just for fun accesses a file close to 2^64 boundary, has larger
> length and expects things to work... I understand that theoretically things
> should be working like what you write but IMHO it complicates the code for
> no practical benefit and only opens avenue for bugs where the shortening
> will surprise some other code in the kernel.

Agree, I feel the same way. If we could fold it in with existing checks
it'd be a lot better too, if it needs to happen. Also not convinced
that's the case.

-- 
Jens Axboe
