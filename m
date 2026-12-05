Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471864;
	b=eBm+JtB1JqLJVstfotFr/yJxr9x25r/c7UW8wn8Hbv7iFHUgb6DTi7fO7eJsdsPhRJmd
	 REA2RrzHJ6XuKpEN+dHfuQjP/9Qa0LOI6anog9o/xlYcjfmTQ6lfxTxzFRpVyr/MIrSrE
	 miauhv+RdHCrQFRxyYJYOHBK5MOA/UjO4qBl1zM9sqZOSLaxi3RkJ7VpBfT6GWvs0FKa3
	 sxE8MdVjIE3WoTTrPVuoE2JiWMFFIe8F7kxpBJScUkZb+1vLlJI1Etx4oRNQ9BwPxaBg+
	 2XDJOZu4Attm/GHnRc2t0ut452Oll9eZz5hl+19U81ckhRiuwK6lxXvyEKqcAhhH4hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iB7YXryeQkq4ikSqzpZwmSMlUrrtmP/bdfAg+U605nk=;
	b=r4H+8xw6qxzpRFEqs54OuDjbsOSPCC6ubcD5NaLPvI7GxD6DUitPyX2erXsS627XBiF/
	 yI1N1/GQehayVpJ6BdecB/8TyAPCknPrJXXvmf5EKjdcfHjVVHnV0b25V48niJrSiRTKT
	 5EuOc2OHAYhiSQOr75FQjPGgDqo09TjXK7TRSicqDcuT+QbqYn2Gut9wNSn9AQ3daG067
	 zqi/cg/pxGyub/LXMEOTY2FW1PGGe9FZeVgSBReqpk+t9/bijVgXYUnvUp93Sg966n3WL
	 pIMGuAGs9tFcWXUTMoAW5okOXDTC0njcveAEkA7epRM5zp8e3isRZH8oHnmqX1KRjjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCUfl2sB;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3758A606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 11:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3758A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCUfl2sB
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f03f3631b2so12501885ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 03:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796471862; x=1797076662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iB7YXryeQkq4ikSqzpZwmSMlUrrtmP/bdfAg+U605nk=;
        b=UCUfl2sB/pe4LuqULyWly01tLmN1J28Ee1a1XRjbqAvcoab/Y52nbiN9+kZV1zEsug
         I9IyqCkIfuSXQF//f9rjFaI3LLCSLOyEA/qVwxT96RvLRSFC9xddhBziElibsq9J8S6h
         pBxbPdl39NdFoOtvT7tMgv9CNtvK/MaKu4SXouAPQWFZWoWLzovUhb44rrvK0m8oknBX
         M2VfI2BK8TSupmGbf4/kdN932pcIA5qPeMMHVzhl5XX0B5nLKjikN6rfywxlqsivDtnU
         SftjzJjeW6otm70Gm5tc0NOtaJGD/JGbIAELCbziXgz2wzkNuponaJvJx4xyKiQBzo1v
         T1mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796471862; x=1797076662;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iB7YXryeQkq4ikSqzpZwmSMlUrrtmP/bdfAg+U605nk=;
        b=tI+DF+3KRjzzHWXq6cXluYlmBpQYv2UKw66ah4DI6lFdwqubpQuOcKewT6czUwSkfF
         AZxqJ4mFZ00n+sa+CwUnoNPQQE6LZtq5qgHtOHsdK1nOVjKXK7LOha1zVjkwNeOC2mgD
         MfN37nofb9nu9H4BB4zV7X64d9ZesP6tYbw6Eb0LtXTkWK347nI/jX0C6j/UfdXk4z2g
         hFO5L+X0FLK6ZKMUYmUUdD+Itj7ti36J5CVD1xxbgvTspmac9czmK+9cr0ChQYYrWcgj
         fTW3NuDm5CjIgNTeQb9u8g4S5llZWDV+6jmZJhu07GjIiKXQId9WSNoci8F/HrkKiJNm
         cUyA==
X-Forwarded-Encrypted: i=1; AL+hErG1SiamGcB7nnH+l6PE3UBwIqtGcq4MYZuAnllFU+Hbzy2uVtBdyP9ztSOAaBYibMecT0EvgI8fgmaeIY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhwbQgPzv1cU8YdpCZQrLVNUZwobgbSDE12s62xg64Pyhs3XpL
	8GipBAkjdVseAjn2CWE3waqjHTaeX9LlakvyBjjvmZg62T+qRhigf3mU
X-Gm-Gg: AZFdTZckZyTx7iq/wHeD2O+D3So8YnnaG4G8o42nCtiQXZ28pdFUB/CnP7aVExSUcFU
	YZAwKC6Teq8YymJtYR4x+1G3LK37J4Y1MGfch3yQkrVHPae15ivM5FlzHxn/SsdwgzJVd6BuMwU
	NkiCm6PJsUTWbPhqANV4jdH/SSjw3m0UNwqfANvrEDAKsyZybb/uNDYmYX2wbbfv2Zh4zwbYMaJ
	wxllTW29kjxfzuD6Nyx6CGS8f6Aly8/ZbMpfPAVIVoIYSbjcX6864/oBRObGS5lPwvlRIRtUuLN
	9Y7nSEu6jOh8gWpsduMR+MV1rzIWMqRKKcsNF3IJTj7C52W9sZcZFL/G8AMrbT2neELDmAGcBy3
	iUPp5T3K0UTNSbn5SOFZedJ5dMEg7hFwfOB+ipzkoO6+AzTIscASOhM3ya+wBQaJtol+LUQgn0Q
	uoNuwjEIynV7HLWbyKNAJYDhTxtPYEg9aKgdIOOwjn+Ms2FD1o+XiMlcFQ/zBJf2mlpol+7E9n7
	LBvwuOHDegB0bdgyjmm/8hShapABRTt5RXhAaQrbsm9D0F79/8AJXEM3sGnbpbG4+eWxSElYRC8
	m1DT7Mh7T0nfnaQGppYhM2IuSaZ1wlOt
X-Received: by 2002:a17:903:19f0:b0:2f0:4dea:d2b9 with SMTP id d9443c01a7336-2f1ba100270mr43382185ad.28.1796471862472;
        Sat, 05 Dec 2026 03:57:42 -0800 (PST)
Received: from [192.168.100.6] ([121.144.254.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm26281565ad.46.2026.12.05.03.57.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 03:57:42 -0800 (PST)
Message-ID: <c6a76b91-1a92-42b5-995b-67c56fab0e06@gmail.com>
Date: Sat, 5 Dec 2026 20:57:37 +0900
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100627.522266145@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 6:58 PM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:59 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.67-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 
> -------------

Hi, Greg:

6.18.67-rc1 successfully built and booted in my system without any
notable regressions.

[    0.000000] Linux version 6.18.67-rc1-myllvm-g9f3b1c30cd02
(user1@gentoo-zenbook) (clang version 23.1.7, LLD 23.1.7) #1 SMP
PREEMPT_DYNAMIC Sat Dec  5 20:34:32 KST 2026

Distribution: Gentoo Linux
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin
