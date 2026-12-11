Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026012;
	b=tgZdWlNJWV8gAFnTPv7HMS56iKrC6E/u2WhszLKQbV+C7EYZW+q8vyZUL91BVBJOO/wk
	 tN2lXw3v3HiX39mBajxpe6fDeE2i6Wl68/Atp11EdUcmHMA9OiaspjJim8YEj4/G9dTS5
	 T9jl9wwhqbPTOC77fIMA+iby16CXPiDJJKmSs16NuarHwT/VNCgycdWDLDSbQ+RWBzGIJ
	 e/4WgHZf4SQc4iLY4DqiEqhFQDeCC0l/nQWay4KY9n0ccot5Zk5Myg2+6zA+++1qrPJF9
	 xKouxAkcxc3THNOilKZxvS4uSw3yJzIXLXWkzbQSvZSBTCFDUHzSN0Jgippit6IEIOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HyZStF/fHKelhqFKHc8fnGRCUHxuy5CLFUKKN4GzdfI=;
	b=viq5jfGYJufslWtdgW6hsimNGOmonLuUkKbMS4pm/R4RYdedZeM3QxohpkZ4ljIuFdH5
	 WccLytFINhurTUwytCIM4ybyDfm1ZPciJdj3QtpNTV/M96QmTrWOTaorDPdHSqB03+8nM
	 sUwYXnPBtB9yzar/gyQsxqOYZSB+2djAiXA7siBjWzJBJWed/z8JyCzXc48EJPrwjAFih
	 dlnqcGHO66UoT8eKJAyjV9YWHJjMuOtiy6b3/Co6Lq3INknv8IkWWWYrl6VTUfnKsJhCw
	 DGw+aITL3DQCUjZ/1HLIU6Q8C0RoD/JKDrnmEdDM6+6kLqZGAboKLCluli/mgD7bfbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvSPxE6U;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1C7606A331
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF1C7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvSPxE6U
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2763717c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797026011; x=1797630811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HyZStF/fHKelhqFKHc8fnGRCUHxuy5CLFUKKN4GzdfI=;
        b=rvSPxE6Utn+Ic1vCLHUZmmv0IZOegeQPaxN7G0piGnmEdJMpWb/nOmPI+MSQb0uJjU
         +gH2GTvp5z95JodaW4M7QBAeZ62rVQO4JjxU82FJ0YbYzXYoXe9fwUX4K/2gcVszNZat
         s98d+LaqspL8oL9TDZ4nQYNGpZ+fRXLSyXcHwC2a4QeNa1oUb4pWRfPEo/YZSmL0X/RY
         oqzAR+2FtoW20YMJWJMPMz14mrsYRCCtUA8fsvOcqeEj7XCDB5j6xNgutxWyh0Ozu6x6
         ct5cXjO05jGxLLHRL5x8Vw3CpjGcdXwoZa3Le8tymLFd/ZIAfKZVZrVYVX9XrWVumrew
         5B8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026011; x=1797630811;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HyZStF/fHKelhqFKHc8fnGRCUHxuy5CLFUKKN4GzdfI=;
        b=ACbuDK3QuBUI8n1vupvOQ5BJRZIMaIG2VO4WTPZaGrxUEXIP65t7RLXpg5QBsZGjPn
         F2OSxEv/vWIIlKck0Mn1Sd2iDRtbEhpnWfi/XvETOzvRlefMqhYI0kwPDYPxZZky4m1M
         wFpMmn2UD8D10hVsYgM2wEr9LAs1K7aIrfnGxIdDMvN2fCe+mH24jOxVDFT1xUowt4HB
         mv80+nhjiCif0wIPX/gkrfxzvT2b1IToYJ5T6/Xd5EXsujMQ+vfDEwHYA4BJkAEUx6Ki
         AI8Zw5PU4HXo9mNO072S3Q2gYF4dYDQ7KOqQk6SUPNwib11SUzd6r377woXG2i0njE+c
         fQIw==
X-Forwarded-Encrypted: i=1; AL+hErE0pKB7EJkY7XYEiVXexlClrldUd4/40yZUivKiSyHU4HwdCL7qA9YBNnFQsbNwcO9rM/ztIXN1rUcNZYA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jI+SLoC3vIJBWlO2Psnn7u9we4TlDmu3oDsuixG1orYuv1Mjd
	7CEAsWkGO2Qd+0b7kZiPJBqAnF9x/F1yzRg+eJuBYwlo2JeAPbW9PzCr
X-Gm-Gg: AZFdTZcTSeWdYkUqTqKITOdUJAvrXsQVT7dRIVYafzWHSOK2lTQSLhacvgJu3+xyD7X
	rHKH39/+6LoBhkcs8a3N8Gc9Up45RtxNhJ0+oKF0ehxRaPV+6lcqNBzuzdXn0vTg2hQBQcfo7JU
	FFkRd8LlFreGzGhHU4qMgTb0wyrNSGPnxIekADpIFQqPMv7SXND5TMswOGchSk5FAH4JK2EbRId
	VlXYmPD2WeW1bMCDWCz+TLgyMaCbK5udlcMNxsUFOr0S5CJazRD1vv1RtQijKgVsGGtbQ+fJ+cF
	YsYr9VjIcu/4WtaNQGHRJHuZWccS1PWXoaSMsHcpMmRV3otHgzWz1nMLvJV/fjjx7FCP+PbGgfG
	N6Rnp+tSYh3K/snFSM+0HdAvYF8H2CwUrnBrxA9wJm4upJ3/buto95/6zMXBOyQQcZGRfC5W0hR
	9CWUOcvYAPvl+f3/qBSwiiS3Jwa6rd2gH9dJVfZOGpFUHbneTqCS1lvyRGG8HbzRgH7vup2jQT2
	hSMfMWLr7e78JGi6cW4bLIGtSp/WBrlZlt8UB8leyzZkVC8Iu9wIgWTqNtf8CIsPLnHiCa+KBhN
	n5Hrn+UJN+jX8e+QDVJn+zJ8Z7vngajd+Q0rWtJCxEQtd+ZBBgj6b6VA
X-Received: by 2002:a05:701b:5d:10b0:1b5:c3a5:3f1 with SMTP id a92af1059eb24-1b621c0aec8mr10370c88.38.1797026010827;
        Fri, 11 Dec 2026 13:53:30 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6204caaf5sm1191169c88.9.2026.12.11.13.53.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:53:30 -0800 (PST)
Message-ID: <288127e5-1f28-40c1-a867-573557012be9@gmail.com>
Date: Fri, 11 Dec 2026 13:53:28 -0800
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
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 05:32, Greg Kroah-Hartman wrote:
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

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
