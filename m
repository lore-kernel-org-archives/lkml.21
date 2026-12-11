Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016201;
	b=DYO0ZeetVmH6E2468u/iRyFOz2gkDZERDN1q9CFsjwOs4QfULUsjboJ7+rni+ne2n2po
	 wnB2yD575z/cu2ATMJj/CYZ4bKoeROwbT6jEmcnsIYqat5UK8aNK8l+AAyENC6gyNAuu6
	 l/90APjfZnYB9s30DDHZFjPiksEWMq4H88MLNfQNY2QEt+q9oBcg/RqV2XLn188AnLl79
	 h7AxrZIKivDaSFxw6c3tHpR+EcCTm0vAMFIZhNVnmI3udHvYJpDv8r1cIUFt0UUbFJqwc
	 c03AFixPKDYGRxkpJPxWOwld/MPKUWb3nwJgTb28R0s0beaZAHDqnj+lx1MvgGRlJIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
	b=XC1nkLkDUZxFCn86MLBgOVzYMoxgJaq4BDkTp9EHz4RkZ4bA8F3X4rCbcOJdncLG1CwA
	 GtEMQIaE5KpZbB7Lo5IZt8OTq4yDM0dQZ8zpt2RKNf/S+Pj3S/5i7nVe9JMGnY5X9qbw5
	 /2fioEinLmp6lZwgJ1xcqTZSiygICsxKNFSQK60KffwKC0wrF9vETud8mYNqid1nuAF9k
	 9p9tRtFHp5mOeWetbQG6MKUJ0Sa7SSMfSwUE1XmAC/geM2OsgTHuoXKK4t2O9kwEuM10X
	 3T7qTT7ZLf3xfe44QQH3RyS4CLzeVpHMWE43mOk0iE2TbSsZdruqfznYbkIAhfmLGXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNj6lNO4;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774B3606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 774B3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNj6lNO4
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so914900b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:10:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797016201; x=1797621001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
        b=yNj6lNO4aFb/WHqITsHPlg9blqKHNW0/0ROcaB1kyJMoMwm5v/BBH09+17KzR55x3i
         8RsEdkSqQZMnBN44aTOPLccw1hFKKxEcXKpXQT7AmbgnbIZ4LTbI0Jeko3DKZuNiyoL0
         tbLxS65nsUvNXuzLJJpWNFbGv0sSgzV82i1B4oReFkhEExAa/DU9HBddm6+a79K22dDy
         dB6OeNFgGLfnBwLL0Gtmqua+NGe66c0Ni2bxC9OS4cAWNtv5SSJ1slhjBcBA72JJBRV5
         bBz42gnqSsD0iafTvxIdydazyM0E3CX6Y9bgRzZt6WGw38S2gVTHM3JCVji7EOPw/ep3
         Gk7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016201; x=1797621001;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
        b=cqxAHWFF1ChiLaSR4hU8Rt8LrIKMJ2YPWfsu3o5Tds/0jlwAdD77kG81GOSDfZIr7L
         W02H0c01bHYAbmbIVRqNC7ZBz/UPR5Z2XeG/iXk8pOE0ch4BJ7S1U9DcUgS/sfP5BTTa
         EOf2K0s1P9jtC+WSYmC/oczSMVg7H0JPdqS/qzER8X24L8XZ8M2SB0PAvjNdyo2s1WQe
         guO3GRNkjj1PPpSNItpbs7ybwP7Md/P2/ilZshxciJVLeM5Hf5jLEr6Gg1iGYz7E80U8
         3YCMRS7aPnOzeAuX7XXbOIeMlYNxj8rG7Ui9Ii3mJ2XghwBSOKgbXEbOSymxoUWOMbzs
         x9iQ==
X-Forwarded-Encrypted: i=1; AL+hErEApJ8mPQy0Pu0GGPtlrLSkhIezF2WQy2XOQcT13evdoegAT/OmSHWpivIM6UWgU5zo1KjvfNgAf2qg9QA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm/nPTausv6c/UEfYllEoVExaCaDj+tJlqI2/4ynOntUYrTFpM
	9LZGPfgsmA26YJQBTrUFB4w8ZDtnYAyaEpRLycSwdbXouLnC2hB3s1q6
X-Gm-Gg: AZFdTZfV87qIu9Yge1lNuNNC4GMFTvwn+Cmph+8+n7iLL6bAae9HuNVfp7eJiVUh3b7
	WFV7Hst4evFl1fmM1tIm8Wq2C9utVFbRQBFMByWf8k7xsHKyk6S9Qtv+knELU6HSa9z92eCbrNM
	AqovJfbPoRvuDvQX2QU2XIHRwg30a+ApaGgaFvkKdxzhDuvS0OWQd+x4kIiRQmT2WLpQLAcpsd/
	uxRsUm+3x2On/mDhI+MV7ip/KuCB/AyyvP8mzM37usMSZuvicZMCXfHeFHXOI8+5OHXPo2sbN3v
	3IFXA0U7EWkvNwlxm6h9CqlE9Xzk/f1+wUnyn0iJNaqYIpge1rNlVFN++W/r+WKTDA/oGyNi6sQ
	E3xn+NpvTjfsjAVy5aV+Jcl5NmtIKl6cL/uEhzTuogDmwoi07McaOj2arfTkp6kbip6QxHCTfDz
	1i3jQeCZa3aHeK3RpaTsOeM3qZ2bX+75HhT1L2sFU8d0ekUMavPEVBAQNRAT7mpTHIpEB6Naguj
	0q8RQwmWarzfb0zm9IUcPaNsqmX4EYFQg0nyF04Nl13ajng3zvjVRYOGx9GETzWJ5Ur46h8gOlY
	W9yO8SNfU7bmWr4zWsp0tlxuVEzJqa94cG0a9vRdbdSjrA4CNRwMiMf/
X-Received: by 2002:a05:6a00:2793:b0:8e4:d84f:643e with SMTP id d2e1a72fcca58-8e7c4895caemr3821792b3a.9.1797016200676;
        Fri, 11 Dec 2026 11:10:00 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2a35b3esm2366579b3a.55.2026.12.11.11.09.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:10:00 -0800 (PST)
Message-ID: <974899c0-cf2f-4860-9199-96d56c4f9380@gmail.com>
Date: Fri, 11 Dec 2026 11:09:58 -0800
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
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105158.476393655@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:05, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 497 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.165-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
