Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943942;
	b=ma5cYVIY+oAOYcv93M3uHHSelWHIqM5VQZFDHhsF5lfewMMknRfp3cXXqkf4K0MBvpNu
	 63Ebbsc4YxslTHMi8G+DFp/mUwnHJ297g4ufbox1forh20nVFdp3Z5TS7IDPw1srHFM3a
	 ocE2GrW8uSALO/hSmMbMY5QmxMwnflUbXsMOIUPD8rs8pWuZysLQ9/F4JnCiPZGqA5rrO
	 9xK3EXpNw7uhErFdqhxx4SA+igKcwTcCyTlCmKwAp4KMfY4d7NBmAfXYs2mmkRone+Z4l
	 ZRvNZFK8BufhwNAJZH0fOIm5ylK0R+/R8Lcyj2lHcvdDbrDETmzC2yB51q32dsOdGAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=X4HpJBkR8O+OurZaozSso6fd1i3xM7+NBDH/9fQxbNU=;
	b=OAgcL/ywTGGbEZnjb8fq4BXK64eeBVpLjlOWQwDeE0SKm959MeVPLDvatKeY5vDtXmBK
	 sh8DfHa0qq+qzbUdrhCQJBEzzzW6a3aaH6loT97kvC/ju+c6l1Tm4kXJaXrZi/kTCBW3s
	 uC6fYpGRXUvBcpNAwycypCnRnP0P8G5g5naDYx4cNzCK3iMzZjTLisZoNMWfLWgqbJwpj
	 AER/jSH+8tOqkXqTqBu7T3VfxBBaXynQZqZG1V1ZIX9yiIw31T+nKRSXQvDVIXRKuJZYD
	 Mayi/NYlJ2HG2DFCF2UEgRCKD6XPz3w5esOvLZS8FKTnCSrlE4mTzU5KhBen5Q8+sNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=FQsvDoUG;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DE6606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7DE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=FQsvDoUG
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-862df509ccbso44749a34.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943940; x=1797548740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X4HpJBkR8O+OurZaozSso6fd1i3xM7+NBDH/9fQxbNU=;
        b=FQsvDoUGiWav0Jx1YSXKcDjsP/7jgE3k7BcPF3lTXLVHeKL6ytdgRC2Td9kFCWdWo1
         k+Tm2rLLsWkOWr3j3evBDLFmjOettYiv51aG1/pkoaeiKV/kG8sSxUIViQkHRlogmjl0
         7Tare9SugyR+je4vSr06WNuzYCbDTPS7roq6Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943940; x=1797548740;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X4HpJBkR8O+OurZaozSso6fd1i3xM7+NBDH/9fQxbNU=;
        b=yr0GaqFDr01xWhQz9q0rJm71uZwAg2iGiQfkxsnhgxpezIDTW/JPPDWTzp/1p4hx0x
         eb0D85Y7DVaPAgAmBbN8FWZRQ/CBQZUUMvQiZv7UyTb7kxVMsQD45KChc2NkISjFM8fo
         iBbOcwItIhMSw0/hLZ+2kAFx+yZ1xTKDPlDcl26mwj/35fyv6/mmbIfOTqI8nwKv/WTp
         LM3PdWsM8tN2jFmnIWDEgyA0uweDbPz0O81hCrLcumyBgBOk4/+iHrjb9hdgTVRRSo4B
         mRrlmBnL2uqx9vcowT0fZaf2+w95AxDEfrC9cmrUcgmJ0U63DXbArtwp30yf0hOwSasX
         m6rw==
X-Forwarded-Encrypted: i=1; AL+hErGKCCGngVXrjf6i68eL4o6AsvnRnZ0/MKakoUUk/OQILkNCgVuE4DTEXnuLBtPfDUwD7yZh+URX59NYkeg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BFBKejtUq1rxY4YwrxshOTb6TT89NNgHbDWq3wIY4q8qV6Rfz
	8urV977B6tF7x0rEMqR+929ZDQ8XwhpepV+GJYzT9MUoTQP/3/3HhtsioRj6BNJwbm0=
X-Gm-Gg: AZFdTZenwWKQiTV2VBxfZ5bBC+Tj03tsTI/2w78jDF/XbWufnxOsG0kCWAPY/P//oFi
	j0iEQLCNCKZbeRa68hzIrD/1U4o1FLJxn0yG8LfuG7F7Jwxzl2zhWoDO04vdTfk+WPFNQHKWGyi
	kn6MLNP8V0cQjNSXLNFMfEbZiwQFN5TXTG+kjmL3NLdrTkBtaWAMsUfUkzlVr0PK1T1TOUnTF3P
	nMEVDKgeUmoItWuJ9AKF5sjMfAtQOYvwBjmHch01eqjT/0dslhWKAAY4nJKh/xRcQ58r21EGyvB
	59qms94kSJ/6J7ZHO65DAhmqkBfiTuoBEi/7Z20ym8v8BroDcIsQ6/cD4txw2ZfdcdSkHzgwUfB
	IsiluelaGSFG0RRKj8olvN2YFkc1kxmSIXJbruZ9UfSZT12aEW8hVryFPAvCw3ckDzY/L2Pg/B/
	rt/Z6RSuvhI53Sv4GBE/9Pj72qbAG8wlID8aZZENAxCWyUTskIXu4bw4h9WW2miTm90Dhghk1ZW
	v327+sRgwAnGzRFJfcHM8naA6sx769DZNRLm4Ek2R5lVftV6CAyu/owRP22h0X9gN/uncyL4EP4
	AesmjmdYld92P32je2g881vua3aLHIkjbnsC6Mg=
X-Received: by 2002:a05:6830:4488:b0:864:4c2b:1439 with SMTP id 46e09a7af769-8645bf95b07mr1159983a34.27.1796943939872;
        Thu, 10 Dec 2026 15:05:39 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db4b1ffsm320656a34.17.2026.12.10.15.05.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:05:39 -0800 (PST)
Message-ID: <5676e5c0-8550-4b80-bdd0-281f2291a813@linuxfoundation.org>
Date: Thu, 10 Dec 2026 16:05:36 -0700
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
Subject: Re: [PATCH 6.1 000/443] 6.1.195-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:33, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 443 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:30 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.195-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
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
