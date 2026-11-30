Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063617;
	b=rV8G/riarmYTX6YTluMQEN7dobANcZ6JiBeYHqpWDZ09WoYZgZOE+RvVpqn5IfX7YEPK
	 jOaoPZXLXAcOu5RKCPnPW2aXcLBqxghSzQ9e1koNvMlTj0me49SHC+9eS9SQpCy67ZbHQ
	 TxSAilWpzRpyG2coooIfrlXFVV1u1Ch9eO8pbKMT0bxbWCCgcnwQCG/O40JsxxFfrqw2y
	 LbQsLnBk8t+i5i/BKfwtojDYUsYTDURviV3Prt/EfkR7qFttkzqsh+vk4wFpegITG7faK
	 +rwkWLfUxiMeoUoaiw9Hu+xWeTTZYdE1G/SK0u6sPOo/m5dRQF0Z95KbnBfHwE9MrfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cGUTJogktp0hHtJ0nIGm0Jl5/mEJLI6xYE9ee548S0s=;
	b=KmpMRnbMFOB+q2wPXBF6RYR2idUvLhuMKtcOrj1GytVMFB3eszxMl8atWK56427WsK4i
	 nrDfBLpBfh4vF6599gAx0QLW15FXBZqGIoXCON9+H38/NFlvubX4jPRyLA8aAuYPNCREW
	 GyZ3H+mD2/YXFVHB6/vQ4jCV++tA9OYFaC0EN08vxGKG31mmIQ0mWKKjGN9zIC3Ixsjdh
	 eK6SmdFGsvxsxxyhK10AONKhqagg8/XxBWAb1PBtF6hNNeyi3vkOw4XVfJ/xYQhlHgcza
	 SekVrWlGfMRFutsp/elh1xAzFguOInKi5jFGSHFx0OdrqKZjFvQb2dkjskXeqWkwakQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjbc9HkG;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5887E606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5887E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjbc9HkG
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso4757834a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063616; x=1796668416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cGUTJogktp0hHtJ0nIGm0Jl5/mEJLI6xYE9ee548S0s=;
        b=fjbc9HkGVEteTnYW1zCsoFfkh6DvW6ii54tVSXt+3gzGBkDScGlMgGKd6a7l0hXFaz
         WKudOxsHqkuWo3WprZmSOtkSnOTG6VOyN5AELXYUXuT33GtwchikYs5noncxZed/Dog6
         uWez4fMtl0mh9js/YaA7X8pRKnb3OAYMjw5hpsP5CVi2RT7U3k9A7EPZ6TMTsx0dyREW
         YgMAcitfR4j2feB0tA3p/oiKmErWFOcrPcbtTUxeCuQYI8Qsbbx2cXX7xT7tIhLfH53T
         SYguJJJ/YZjuODGkZGflQiAdGeJPlNP17jS/15tyDAPo0mPmu7FJlT38QZIicUagxkFD
         S5ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063616; x=1796668416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cGUTJogktp0hHtJ0nIGm0Jl5/mEJLI6xYE9ee548S0s=;
        b=KhFjekUxx+L06Drw67O840dkCEFJbPX1Ld6ASXtB2Y8xLJJdLdzqOSJj22OgjsEVSO
         kYV2jNY3XZrYgiEgjibZPhyTVvq8YWXM+hiIV2vG3NB0Gv6CDhiT/izCU2q/XSGf2rfg
         Nle2dfbvdM/eE/SzNaxnGhM+cDWF966VR7KXz9deygNNYMA+sX/uTxIgNG85kGTlrv26
         WS22mzsm78sFvBrCl1ytzfpKTqjExawjUK5ZB6mW+xRZLv3ulFOCET0/LBw1fYuqzECO
         B9i+cMF/va/ro8gUY+hEdv5++KOKnQJinOr1fzehSyrIFrx8nHvBQrzbPicXiQkGGmOC
         ByIA==
X-Forwarded-Encrypted: i=1; AL+hErE9lWH1ztkE6cd0EIfqNxhr7WOpEW9X1R9mWZW3oU8ZdSmPyid+w/OM+NBJljIGzN6y/7SGHQeuY1qXD/A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wvDXNwpBts8zw8qEaWphVGNYrMLqpt0SOQ7d3Hpv3nszmWT+e
	dntb7YJGj0ms1+ibG/cYtttujElxyPj8ktFF9VdNsadwoF9m9QtUnZOa
X-Gm-Gg: AZFdTZcyz5qP6+NVdDCB0spsMg/q2JW5XY3yhLO5zgvh4gY7biwm5MHJMwVnhLssCns
	TjzORGCGxwLJ7K+Xs2tCADaGmFPuCWx0vq4PhGnlDyFbDLvXYrq8WWlCYy7YRPm5abaB/n+1/vu
	uZtyRsxC/G9YCkU9OcwTXL+sfZRFUsVvbSSb22vZJO6mguVP9yYfklEFPD1GfRiys7z0g5ouRPi
	OEFOhIFfyG9mKydrYsbpfKcgLm6+RXGE7HwiA2XlW4YJ30JUnlhddtKLcZnPbJKWlViZlzZvYy6
	JqwRRovG0d0nY6noRSADv8Cyfsf42cgQ4pmcFB7EgDwZm5KlZPjNI+2xCv8Jlp14PeaQP6o5usY
	UinhYfbKgVjg99MGQbwlicJQqXsTGx2OyX+ygAHSlAUoPV09kD97Mn6QAAWcvgi2bN5c/01CpHp
	fylVHICe10XLNKBVgoxbIXXrC9ZCy30JJ9cJRkubl0t9V/cUCzp3vQTLrSoP1NXpH9wIktl0sf0
	5V0dg28mmoHLQLfXBuMF9jgddhhzRXW1fXen8/cGmgq8EVXzKPfAN7xRiACBX5zSLvMVbpLdrPN
	miKelMlRgHyDAgXvQN5kuvxQB9xW7ysP+mbEpFbrnYM3XHdUCTQFl7AH
X-Received: by 2002:a17:90b:4a47:b0:3b3:fc1f:a5c4 with SMTP id 98e67ed59e1d1-3b41c8dc821mr34605951a91.20.1796063616473;
        Mon, 30 Nov 2026 10:33:36 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm10101425a91.14.2026.11.30.10.33.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:33:35 -0800 (PST)
Message-ID: <bbb77db3-37b5-450a-834b-13fd0d10788c@gmail.com>
Date: Mon, 30 Nov 2026 10:33:33 -0800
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
Subject: Re: [PATCH 6.18 000/990] 6.18.66-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261126105725.767748294@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261126105725.767748294@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 02:58, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.66 release.
> There are 990 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 28 Nov 2026 10:55:59 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.66-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
