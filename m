Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943241;
	b=m8qV8J1FAEFIvAzN2p+M+gZNHWqtKMoQ5t+8h2w5gDoli5Wx/yDdNz/ibpD2JmcqNr63
	 m+SlK34OGdHspZbL1KSR/XPQFnqZjclH3y3pG+6GnogWPHTnfAQyvQNmrBTHFfI8fSvHr
	 APk4egLZorT+7euZ9UN4AVMuD03XqJq/SbxrW6/PQrYjO2Wa5eyvrdVAcixWROPG6zNhs
	 TlxGUNuT4as0opQkkE2dTAbIM1FWOMoNZwYehwq1P7Et/QV1UYZleRIgwYu4L71TApVMT
	 LauJgvH9+7BwcdXQORV2NpnuhRLL1X0/WIN2trtHHR+N6wB3ItUF4p1rGqwgCWC4bWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JftgdfscEX/9yxAnBjgQtN1peJ5eqpDL7fRTDeyBTvc=;
	b=cL+Y6iYvp0n5p38cUh1qoWnbyItbUD5UN3lqhzn4NY43+4e2Gq3G90OLtsXi45XF+fKR
	 tX7OY5y6UmG2WYXFcaD+3SGI0TB9tnDVF6W18ByDZ7PtQGzAPo9yCLgOa7l9LlgRcrgTP
	 Waflsdd+Vew4XSjeg1TDmRvz2d0ygrJITD2qIiAXeNKElqgRqTw3WZTj7GSMzq4FMnqyV
	 kxt3+Mjz9Fi/ronXOp9Kte9kvK6lTB6lBgdmk+xrrHXPsN3GkAJWde6rHZ1Xvyi0z//L+
	 vpCqriTMhpHCiqpZGI86LQN4EIFpfvGkl9mOZ+ATIFweIUaEU1mQ1poEfY7sZAktRsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=YHbro6C5;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89116606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89116606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=YHbro6C5
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-48eee44b908so115136fac.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943239; x=1797548039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JftgdfscEX/9yxAnBjgQtN1peJ5eqpDL7fRTDeyBTvc=;
        b=YHbro6C5zBotyPQr4gHDNRO7PEIQG2V86ik0eXqjGDDHielH0o5vb54IU+kVTx+0Hi
         k9sn4A5N3rd+5D4MSXC6dQipkMsplld843OWUQTR7pMT0MJDcdkjRZhs5pHV4jsKz9bn
         tAcMexDVn2Sn8XdQ4HgltZ9xC3fs30MAW+qJ8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943239; x=1797548039;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JftgdfscEX/9yxAnBjgQtN1peJ5eqpDL7fRTDeyBTvc=;
        b=1ZLBTz6ZNqk8m64M7PkJeqsVwClEabpQ/ax7G9BiA4jjCIr7vKBoxs8MUgEFvgL+CA
         ehEJ4ibY3kO1XIC+19D6F6jPTeaBYD4le2WFrAuTAmGUJjuMke79tvmgMJLHq6X0fJ7J
         mOZ1FbBFFcV+CuNDfiYCV3h8A3cYZjpKk3M1kn1FCcRbIwCYzfmJE+WbDLnX7o3GpObt
         tO7Q1Vzq8mnvjWmHQigW0zkaNKbW+sGR5sGphcUClNLEk8Y+ihRr3fp5+1dy+xsPwRZB
         379v/uaz657t/sjzAQQqT11hpimJYZdeh7OUba1ECvdYRBv9LT+mQ6FQa7LFoqiEAzag
         CQxA==
X-Forwarded-Encrypted: i=1; AL+hErGLGntelGsEbYap5vUFY0p8vOwjgo9VHZM+HPnuLB3Ys938niC7rsmuMOunHSAhpvIknm6z+OVffcZQpiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6KKQR/072Boksx5X/DLNRfEBenpPe5RWyoZ9HJzoRcHDmaeIQ
	IteK7UwX8TAqUg/N1LIAmB5e2e4eOPj9/XtQSo2y4EdaSQfSio/8nfO9cdj6QbLm/eM=
X-Gm-Gg: AZFdTZdSAzl9d4pqqK4CP+aGDbVu2BI4ZcJiovPaVsnYFt9eXwEutQa/uZYgL7HV8yJ
	2nBaTtDAuXc6Fxuj0PD8AyMGm+Lq9U63HTpCxfjGP/ViL5h/5FRRXAA+6Tw8/8VwW1D5Vm1wcHE
	LRx/qkeAA31lIPO0S38ioM+FeGdx33xWFLhuDlb6Idyx8eukeQmbx4jrFd4zP9PuUVSe1oSGbdx
	6FHqKIwZKAyiN61BaPWAkh+x8UvcisdwT+TPhFHaBz3tB9VcDkxJ6OPwWfVq6higMUSowfsXxmT
	fiNzqClshIhlQ/Avw6FLZykeCTw9MkUrLKaX4Pkjhwz9SVlMcuSKUcxMJtkdeibZHhN/3f4MVSo
	tbBlTIRG9Kbdc3BzAx77glT562JJHOWSrY6rJeiXjYXLtx1me/AHbLDKukaibbil3lIqBA2S5By
	R24OEcy5HF8MXAeLlcQm8kVXqAn9Va7EcDOQatpSaXuWIZ6AT0l/sOWqfJ6d8LXMf3lTrW7lpc3
	pq9q/ifvxpYi1Gnd+fl/l164uwZsZFpbqv2KptZOqr0oWPFFXK3S79pNEG8p1jLxGZEXhXAl6/G
	WzqvPHsR8oO7837Et+xJ79yD5H+vLbWxElNmPLU=
X-Received: by 2002:a05:6870:ac26:b0:4ae:6f8d:6260 with SMTP id 586e51a60fabf-4fac1ed7671mr624785fac.21.1796943239295;
        Thu, 10 Dec 2026 14:53:59 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fadf53dbcbsm376623fac.16.2026.12.10.14.53.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:53:58 -0800 (PST)
Message-ID: <918f5308-0517-449f-aa20-4e8bacfa5760@linuxfoundation.org>
Date: Thu, 10 Dec 2026 15:53:55 -0700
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
Subject: Re: [PATCH 6.18 000/588] 6.18.68-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:31, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:23 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah

