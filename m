Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943076;
	b=hS9ygymmBlRsxE0X88Ic0FukXv/6OEfE1FJnSoUPmvotHi9Qn509wulxLytc9Bl0Cvo9
	 g5cieuUSRA3SMTepKAKWeLQl5lvRiHq2L7IQNFgTrBJGf6ynoeG3MQWwO48Ht7ZCqvMUl
	 N9Mc2Pi8m259/srxRUnIa7zKjxvr48eyynrDRxeL8iy8apMlezeZ7L6cng/lybBFIEqFF
	 YKMGX1aPJMYf6n2TF8n7d9OQ72EtToZSbrMnD9K/5ZVd3Hu88nkRWBgD2zVhbkdJSTTzU
	 wHkeXC4mq2Db16N80LjH7O4Nu61AidQcXBJzVhIhJdBiB0cyX2A+54dhS2dnh9WaD4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UnddXCBosBEsoUvaUpK4rtw16U6YldgT1qlON6RiHL8=;
	b=MG9Ow6Tg5LG1BlIng7fMYx56SNNtv4RjJsyRtnu+X9egGV9v+uBO1zLMe3IOMpL9HU80
	 LsGA/4aWuImIX0lvqJAae1eusX1lN1YojS/7YKg55mt8yJ6wPi+kOoT3kGcVyo5IGAoql
	 KH5fAxjyUuMzJS1DbeZoxTWbCyr4Wx0nTmqiPBA1oqr/aXZPtmAd1eBn7X9B8qCxTPIPd
	 daSY4UW4wT5LgCV0ssFt6Qp5Fs9QPz3oJO2/CWxDOPUDd3ZaVl185pzk5LCoCFw/YNtwI
	 BTQ0CWjqSiiCOXq4A5Baul9+X8giK/qf4+WYOR8EECgoZjZHnbIB/8DdSGcRgdc6zlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=fYqh19ud;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCF6606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FCF6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=fYqh19ud
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4c5d8c7f326so156236b6e.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:51:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943074; x=1797547874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UnddXCBosBEsoUvaUpK4rtw16U6YldgT1qlON6RiHL8=;
        b=fYqh19udnpa+lCovqfuVNexjChtjP+7ckY4DTT3Z2MEVgwOATznuIFMifBmLCj84Mm
         0yUvTt9wuJdQQoX9dfLZ4WHpzXKsDZCqqEF/jofCP6J/8fD7kxBKH/wE+zrrqn4J4spO
         f0sfqXrsmfQ17SKLBEm3nEG8FvEefdFr2o87Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943074; x=1797547874;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnddXCBosBEsoUvaUpK4rtw16U6YldgT1qlON6RiHL8=;
        b=FzVjFZHn+c08BvmtFfBNhI5R2oJ12ZZyFgyH+gFgChBHT6fyzFnFzE/Ul+nLCnd0yN
         BrqcQ0F6sFnP0YoFhz0tV/DaeunyeGZHDbD6dHUUVqTuB1BCGxujk0YTqIhieUNL6oxc
         CfErVoICoZHhboVWaWqVnk1boPeVMzIFN53E3WuciPYBf35r2bhXd5xStr2386lUnM/F
         S3zXWlf+TZUyWbU7CsdeITeNZzdV5RaiSt+LE+FDTnraY7BTSGPCKEH318WYV9wbf44D
         SLhBOOJQtdi7yQQYh0R3rZrGDDkhAlxe4GSCQfM/swuyb86G1ZIxF4JRd5r1FuHmTIhc
         SUrA==
X-Forwarded-Encrypted: i=1; AL+hErEt30ImKuIBOw4dKMveo15/J8vXn9cfzb+Wu19ZdthT9QkqUAwBjmUBCvk2MwsCLfHiSgmHuSa5yLQ+75c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yyKmdTNHmvJjUkDacpnxhp/tyRRKJhNVzilv+iFl7RN3AMhK2
	UOmMayjwjBal+16R/aOzDgNKhvynn7htfWJ8uBM9uVzhYPKTP9q+9052L5CQ6NMNnT4=
X-Gm-Gg: AZFdTZeemZFM6JC4lf/u4yiYAUg93wr9UftF5fxgLgDY5+QouS+M6MJijt3HF/tzbLF
	Uy14mUYsALMU7b5HSmj4FH4IyjxCOi3rLyjSq/PLnaJtX+5TQWUSWA4w519qr0r9FIXZNZ97SmS
	WFZz6VVq2fM++LCK7i67pVlQQLUe9TE5tB6pPMuuUMb8AIoMs+700d8oGjRHpLt+SsyjzYfjmWP
	nLuwEN8qxUGUuzEYHx5L4mYdMCvxxYebySrcez5Y+HhEE7YC4o1gG5PTutLB+4Sa7g8hIX/Hc0z
	CzHi3YjB3jAcqXUMmsokTtKA5ElY54sstsAaBcU4Nw96CvDMX/AgM5pXj3/dSptVpa2dhZHgt8Q
	ICErhspCyp83hsHdB/8itH88rfCWbd8OhTCEd4nO/zd6ixKeXLbBmMcCbIZ+LD2qyDGZWppUk6N
	0Auh/kkWSM6p22X615Hub8WB65atgqVpkKB5WEOp0KbpZ94C/msGomfkm3k9uAk19mvjyzBRkHy
	D8YUCiftQ0ogNYf4uWKaITOEKR4dGIz+ctr1KWNSGbPCeD2gPy6ofgkop1JXiZpaVupTpVcYMKg
	/99aT/w/zNn+/lBukydu3G0P0urPtBMo2FdGzX7tLB7XXL+iTYyaQq8rVKPp
X-Received: by 2002:a05:6808:1a28:b0:571:b166:3d76 with SMTP id 5614622812f47-57fc62cfda9mr907501b6e.29.1796943074005;
        Thu, 10 Dec 2026 14:51:14 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fc9415b0csm237214b6e.3.2026.12.10.14.51.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:51:13 -0800 (PST)
Message-ID: <e1f8c425-1e32-4b7b-8750-8ca92c909507@linuxfoundation.org>
Date: Thu, 10 Dec 2026 15:51:05 -0700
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:32, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9-rc1.gz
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
