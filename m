Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022252;
	b=4jiGDQFo1k4EzaYssChsYeNNW5PTPQy5M2At6FUJOU5wXnOGPW1fsOEhfnIlF/gARYV7
	 ryDmDJRc0eCIXf8Y9QLI11iHJSvcBYU7zQwQdn+1JW8mhWDHGR66yX9NLYN+vFvbgsxFD
	 oCQm+fpkp8bmzGTvOFdw3AEC0VrootQ7EAZuqwsjFedeioYnk+fjCeRzOxstakFVQG3U0
	 jdCcWx3Ufk/rZKB3I/5yGWi57Pg+a0WEbJM89RQkfrzpJeLvxlXQLIC8/CsCKuCGNNMiu
	 vT4S5mLvoNVgJuZ2S4wQz1DGdaz/H51rqO00OY1zKdYqH+NMpQ7YKv+yWP/InSsMB2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9yP/B87pheVXEr2XCUwVK+u3Rq/84GGLcJk0H2KU/OM=;
	b=4pmhAqBN6qm6rhSpMjg27MhaUmYQ3w8iUFNBi8zu+FP1nnw17pf/2dyTb+DRT4uTnxGO
	 zE7BMBnuvA8VPsIO44fF3CHg5icAEB4Tsf0Xxt4qKIZz4aAtt+NoBefrdkqmP770RQ009
	 /QEpDzZf7uBQ+ih2niWZJzcZH4LqsEIXN2c76VIJfWao5eHDzU6eZexbVSkJwrJM7+muu
	 PSPeBCY3s0U5+oELG3vTKoE5ONtkAsQEzGvCMmpxGMBV0yUjdKn0Pvnw4pw/x5+b5jhVr
	 jo6Q7WyXf4inEqYwjfdzAzQn44Z4rE4h+5faanH5mGOQkq/oYaD2PsuFbyWmzxzjuMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6YvgGrT;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF40606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6YvgGrT
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55b8cd4e2abso12496421cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022251; x=1797627051; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9yP/B87pheVXEr2XCUwVK+u3Rq/84GGLcJk0H2KU/OM=;
        b=F6YvgGrTQsO9LxI4EBy/NjqdXPXEE6rg3E8a4IW9UoQsnV+xHfobWWuyeIDYV+0mK/
         sT1rKRq+Xh2ncTFZ5Eil3ngPkRDGaOFRi1Ea0ZRoSUXBfTmN3yT9XONotgOKolFcmaeP
         DujiptQGIf+i+C2d9XWtNabA4toEoZf9gTZEVouBgdPH9p4bG7/D4PuI8jMjsrEapoFG
         H1O0zRLE4i8JouvlpQ/0wwSiritBVV0IbWipCWxTVwZiMJ+yXGw+upw7XaqkFH/AcNQC
         nZHSJshgzFhpezLqm5f8Sp7l93leGP2CPi5UAlqI44KJ5MXuLmPwOFGLrduunL5I+7nR
         6NYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022251; x=1797627051;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yP/B87pheVXEr2XCUwVK+u3Rq/84GGLcJk0H2KU/OM=;
        b=zTt4U0CzX5Qy5c0IEwhyZ5jF+qdnpegKIa4iVbocew6TaOrLsFDvHPnmMW++aqeXou
         bn6pK1kGsfSdo7Zk2JsVKKJsaqXC9ycQ+G744o6O6MrOpPMtLRex9ia69YWNLnHWEs0z
         jBTGGBlEW8bRbOuTJ4as06QQv3JvKaIwbJOAuLUu0wiFsNeg922GBX9QVlYQN6ERHr6e
         ++1Nftl8MHYGWDk4HnaRmkc64fF0aj7iYba8dvXcE86dNdp+u/AEAwx76WSnBGGSNs3u
         myl3iX1UeOPCsUdwKNrm2DcXlPBdXD5TbhsfULg83Nvt7bs26L+yJZXfrPPdCxKktK4v
         IIJw==
X-Forwarded-Encrypted: i=1; AL+hErGwMlJPqpiibs48O1skUcRJdzJXc89Fdlku/ozxIwUe1nnmK6YeNyspB8+lb8KK1wSvGkSO9VCIKjOgyn4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tprbYKANzLWHjX1YJSPX7rIUKOFKvBUZDEbvO4LGvCUoqi9oL
	89MIvFatOJwkiXJ+UShZ5AXD75BLys625OKz07FIqRTPaVFdBNQ6tpxw
X-Gm-Gg: AZFdTZexDIu5sKvTX1YUXgCjNnFS1AQ9ja6IAH9Sl0Tw8hoN4DeGHxoK7QjemWbPPCn
	BFwNQnSZ6URPSOoQrcYbyRFJeKlknV/e52BdW0HiFAi/ErrCEKWPIY8sD/JBg8OWug2hWh2OVWh
	iOV9Dhh7cIqqtKG2NCb6bYv6X48F2HpkY9ci1RZbXfNVge8nxGWnRlQVFTJeRX4QJ2eNzhNdxBz
	i4oFLuBvoE+l/0fpkxinjUKj+wWtkiAjLfnZ7OhHnNHyym0p3jKzoOGlmMTtPBK+K35F7bkVjyg
	8vBxRkRUxWzEaUzD+CmQiNaBbgxJSHHmulhYEf2yBglkColJoLlIa+rqWQ98HnbQZ5razEToBUS
	CM6S5cqh1kRpe9SEG8V6iurOeD6hQXM8TJZNokOKeU64ZS8dcsx74K/S04aIN7tdmFDK3Ft4ip9
	zs2U9/FErrtMF4LMyP60O/fEH0L+15Kt+jQYBFOELhaRy5804giO2M4Vy7vfuGMcZr5K/aWYXY6
	BPatHcHADTv9wvzZUjBSnbWrU0DXf4zlYeh5dMmCEZxXT4n5GBvgeJLL51wsfsUCdDEJfNcgiyj
	mdsbfTfM4fTkaDTvErVHaM69EeEN/HuXinGdIYEf/TCc5/rZikGueUSJ
X-Received: by 2002:a05:622a:1a85:b0:55c:d707:5993 with SMTP id d75a77b69052e-55e991f058bmr62412721cf.55.1797022250779;
        Fri, 11 Dec 2026 12:50:50 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761e15sm24165781cf.13.2026.12.11.12.50.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:50:49 -0800 (PST)
Message-ID: <b169fa75-3862-4e63-9db5-703e8ce3d0ce@gmail.com>
Date: Fri, 11 Dec 2026 12:50:47 -0800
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
Subject: Re: [PATCH 6.12 000/588] 6.12.122-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105209.181041834@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105209.181041834@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:06, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.122-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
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
