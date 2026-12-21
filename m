Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888373;
	b=wsPB0cloVDZNPEQ2p8axBoQXggPso3J/3IkTQxuX4jMPgJudVrNxqsQLd7JSkIyoZjoB
	 gB6rc4swQt5ouXn4QDkEjRng7LSB5VBC3BJDo7GoxIQq+3DdLATRJuo1DAAeDKpNgku/q
	 mughe3icZ39BfurIDZZok+pty3KCXTbuOgop0Wg/VnzJXULizoMR4tI83X7jFf5SZlsSa
	 KMtR6fHy6jEj2ksG7g5wDzds2VXM6L0d1oyts+ptv4UzjoGQqxhABQYADcYbK0JFMfRdu
	 lnhwbEyxMparaKH5zIfqG3WuBX9BIXa6koDEnjhC5vF1XWIfsMFJhCd6qX5JPIdVwrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=x1vZxXopxa6ew5A6TtRq2mWRu4FLI1LV86uRX7jMofo=;
	b=5O69gt9DHejYgGex3aTrzK+5gCkbN8yHCABJWQqk25uGoGTxTSnDLlsIptK7XUPpjT1i
	 982Jti6PJaFdkvtV9P+vVHPOZAYD/JyeeOxcuaodHldVhBSqO1UnwO02DEvq/ttn3AbxP
	 JL2/aXnCJvyUTD22OhAkJAAb/iIKsCakEGDOzG6jFpyendti6DkPkmldKYkqcBWNYMzSr
	 zpFKLbkKoQcTR7RC6maR7dSu3bLKmDhk7epGfjJbgtlxnnjzmAaGmCKff9ceFn6jxhrys
	 9qXLQKbf25HswAM7AboQoYkl3kV8F9zLPNF18EglHCTXQqTP0xNOsvjer95p0kI9/sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=JyZbdDvd;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07AEE606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07AEE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=JyZbdDvd
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8654b652538so100040a34.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797888371; x=1798493171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x1vZxXopxa6ew5A6TtRq2mWRu4FLI1LV86uRX7jMofo=;
        b=JyZbdDvd3VTRa7qPy1Si6qPI1tRm6pPmRAjGOElTr2zcUk6ybkQr7dh6DMkLoY7bzf
         PqSCRdYZGswNF7Q3TYaOgTx4Sjg7jJI12smhqOExJaQmaHFfOlETIzBIvyfCxaK5fPsp
         Ds7p0hchkyw2Nj9NDhtI7+ENRCyJ7sfkKXFgM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888371; x=1798493171;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1vZxXopxa6ew5A6TtRq2mWRu4FLI1LV86uRX7jMofo=;
        b=AVyeYnMpCQxZFPAcyliPSKyvnwgLOQcNPhBzv92eyhA5lPlUvHHGWBFGs5LdKPRTWp
         sqPbXsQnirfepVzcZJ3XYlZKJ89Og0R6vvTCswNE/BJnvAMh5shzy6MZfF1xHzfTcIHz
         dHQv73rpZKKaba/YKxB5bz9SdbGNwis0NJOzDzuxi9aMBaNahezu+jNQH19u64/7Ofs9
         DUV+x6vk0oLiP2EUTu02LaALeC1vUhc3xDcXLnZ/luDcj7K/0k4INqDHOzP/2bz1PQHD
         SOVrF8/IwNdYTOCQHF7JlXrmGOubTng+xW2nEQmRSzuHosFowZ+MqOgsqQgwJpZ1yAmK
         BApQ==
X-Forwarded-Encrypted: i=1; AL+hErFEJnbrJnOOz0zy56yoYorno8iHz0ZMzB4EeIwDPlErNVvNrQnzCqL1AwU6Y9qRpAyRB099H5V7Qk/ThYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG09vrr8wa1oLtKDOEBjkjDMBZXtja+5CMyyy/J2UTTJilbryBG
	tlgbB/53R7H5QREbO4UoChxIdgCRkGjT+l536sLLPDbf+2uUFhLtIBtZ/y1bEmy5M1s=
X-Gm-Gg: AZFdTZfeFfVMB3THcDxlxEL4ie5CsQnB38IF6T40jMjefYxqMQpctsMbPLA3TI2kgDs
	IKYqzkU7eALiuQkBjgueQ/4U33xRL3jwE43RPT+LQ6yURg6JBw07dS2PhLeettKwBu4Z+N/Ggxu
	gBG4mqVhTrMI3bFwBwgLQE8X/rFKNxCdm1grefXIu9iDqoUXmiMBNUVwhomVIf4dk8RMmHM9wuv
	Rza6kIe04ZIrqYh9rey5iLj3eAs0FDc7c0kGjicxtjG65G2lR8QBg/W0p657x3ZMjcZh+mKng3u
	NGXV0+/sy9JA0vPlLGpGkJu7yAnv5JdqmatKtA4/jecJlOd6YLI3c/iqJpeM4P1swJSlANKFGd0
	RldzZ/KtUsktk1gKlRR4YtZ4GEdSz57o1u9ILdrsEuLIfPVTgsveMuUKSb5EiHSE1JEghKZYNTy
	iHzTJ7WwmKHr7DVd1c8zPlxvMk6P9hAooQZ1UAhFlv0AD+eTa/PVDLapoIc6t9wWDo4hf6ceFxo
	E8/L/KxJcz5MWATKqT3bGM9FtdNL2RX1FeE28aFzpzunnXwOajVFpObIeu0VJUdJLhHKMLerpCg
	gSIC59077IZUoT5osTWEGFxYAtJc/B6pzFUJUEuP0KLlgUU3laZg3jGHAe4GxLU0FgNRU5TmvCf
	s6s47
X-Received: by 2002:a05:6808:c2cc:b0:4d6:90d3:e183 with SMTP id 5614622812f47-5899d3b2341mr45944b6e.44.1797888370801;
        Mon, 21 Dec 2026 13:26:10 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669e8674sm5495030b6e.13.2026.12.21.13.26.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:26:09 -0800 (PST)
Message-ID: <6770015a-d992-4928-b79c-c83b3ef46109@linuxfoundation.org>
Date: Mon, 21 Dec 2026 14:26:04 -0700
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 08:48, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.11-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 
Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah
