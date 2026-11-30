Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075394;
	b=jUF+RNL9ZAHHxjVtu9lw7QSQOMxQXUIi257Yd2zT/h+MX8oX3ez4A40Yug9hPlUmZ/rT
	 1BzbYk6vMku/meTfkvD+86I4BS+afWlr5J4vcP/kVVT5mevhOwjCgIAAAN3gcAtN2WfXo
	 zSdHAH4CILnZGbF6xX2HcKDo2/Czty2pyFx8uMUCJVbTThUyie5Chuvp94XiCLiJAdflC
	 jkHQCmw3y3GQpGOJMdOdg/0Wi9rl2HSIRZINynTKd6MLXAQ3V37kuBVKCCVMOm48tnavr
	 S3HT7Qbf8Wd7Gh7JcRYdlORkGzDXps7uZkHyUI1sutwZWfXLc9mN+HNBYQ5fnusnzGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pg1osQ1RPVWXTIYL5ndaDRegII/Qi3uok3GKh2+zXgo=;
	b=EHXxQxt7lPbMDnC2mxlaZlgFMqRfSRMn/SjRHxQFcI73KGguXADXq/EESxfNgmCPko2O
	 nB79R5xqpNMuQn7sPL4Jnt/g7DPKVmb6wWKFwT18OQVinWGIQfyPq18Bf5oy7KpveEei8
	 EBVNGiQo3Y0D22fkZZejt7+2+G1wzgmocqW+gdYDogawUJaW/tcM4VQhsrrSuFLeRLoqj
	 TXhDUFluT8VFM85mtl7Iiph+hhkHogqsJwyCgZG0OE5PIOh7qvnc0Vh3nneRQtah0ignd
	 bksdbYQicAC+YcvnL7ngG9N3G2ob1stNOuMmUosfZk95qXjL8nhIux8kS/Wla8qDQEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EicqLrKE;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B25606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EicqLrKE
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f2f2edb19so911784985a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:49:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075392; x=1796680192; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pg1osQ1RPVWXTIYL5ndaDRegII/Qi3uok3GKh2+zXgo=;
        b=EicqLrKEaLv0WmKjSgzepiEWGTsAebS0Uk/ZuNiim9AeQXj7Afj2Oh8LJubsoP+Cdg
         jF+zZQkD6TbGDvRS//9VhTS7KSTyJ2GvSZv2iY5uE3bOFGHgVgd/bHa339u3cotkhxLq
         /GZfj8qorMnw0NlQshfum6km3E0C0TX2aJJmvjwCusJQaE8wfL/nfif9u3uIUzPQvDo2
         GtR7gkeJSwo1PIRjJ0dlbX1XshLg7g6/LMWjkRXLG+BQfQoifm2yMic6vJpkcfPzE9Bh
         cOrkYAtvzOAPbIKH748i62xfbCxaXQb3fdHaU6vnsmkCJlEynbRpfXBEuRa62Av8jV//
         eltw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075392; x=1796680192;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pg1osQ1RPVWXTIYL5ndaDRegII/Qi3uok3GKh2+zXgo=;
        b=1sq5kg4mchGC0oko3ZayyIiGuHg7oc7m2QpAOFRkeJ439gj1anGIbe+az0x2X//EZB
         qEa5S8cKA1RwIijLeNxfMdMCrORKcHmPTjcVT0Q5vZ80MdAedSeHE2wOukREP98Y5IEW
         gMbyEFesBQRBQidXlWO/DiM1MnioqoRxPOn67Kin2LC7KaCkDv3jfBwnZryX6NUVWH1X
         LuOeR1odNRSJyKjHQfvgpzw6z3056DyFfFvRZXt/qN3M0Cwx2m9A0qLyQ1rYCYZ1dgNJ
         xns2WQIGXbNlFae690hLmETgSfoaq0VecbDLAXDsbXfMpb9UaxPdEienbCvTByOzg0cE
         9ZBA==
X-Forwarded-Encrypted: i=1; AL+hErEfGtzEwPFS9xgb1ynAs1hc8jnbwzQzZc03YuLkY3B53on7aU/TElrWcCbreNLyoWgemYdtmmrT+kL+flk=@vger.kernel.org
X-Gm-Message-State: APuU4Z97+XQKe/FJHui41a+f+Ps4IavIyr+D/dIAiWPpUpNIe5PsN/0S
	aWRDv6wgmWIubsuSl9nve+2Gx4tsgU1qh7GjRInvaq6Gpalbscv8soin
X-Gm-Gg: AZFdTZdl5H32hyZlDQjywD1fI0oUxRAY7tysGujlYxr05xITTMmvIpDIjlRYue02Ef/
	Z6i0TYrPLQ3Kp+st669N0uPkOQ+O5h/lPehu+sQcm6pkC0KiFT6LHsg6bU5R1Rj23QYqW7m2NbQ
	2R88MBSpHKtTZ+BL5hMkuHqjo+sQ04QwEohXN2z4dhQPmoynL+/T36mSqH/Xo8fbQdPLJJRbY4e
	mqBRIrtnopARZPh4yaa65te5k/vZfU8ncjSq1erpaEth/VjhMhL4pm6lN1VGxiIxorX7q112Jqd
	Xi2OS2yEdgvvNxKQBVSheqIP8Q4WIY0yfe0lhOe5VP1LUUkBaoxsYr5hycyLF6EaUDIgyRrd1R3
	zckMyvFDf2rTYvV3jKoAU1JyqC3Pssb62Elr7eiu31cIWVQo0UdsgWvulBlLS6995A9vdwpVCg2
	liXxzgxyoegSPKXK/ixYfShEzeofkxZQqdHHu/EjF/D5NFp7VNnm7Zi0zbyOdio+0wFSlom4PHI
	hCt6/rsdEuO3bmxNr54jM+FSBVVOIsNt6kXA8jHSZQDzWUzbUIaDyiyjBVZqzS+L6BGNlT0pfPT
	5wdINVnfZFcCR9/w/atzrmJuRNpD1LP3jy8F5gA436Mq/toaqVnaOK3j
X-Received: by 2002:a05:620a:4625:b0:93e:c12c:43fa with SMTP id af79cd13be357-949bab78b0bmr6277510085a.71.1796075391168;
        Mon, 30 Nov 2026 13:49:51 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm2650032185a.36.2026.11.30.13.49.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 13:49:50 -0800 (PST)
Message-ID: <cfce362a-174d-4b5f-81e8-2106dd4fa97a@gmail.com>
Date: Mon, 30 Nov 2026 13:49:47 -0800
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
Subject: Re: [PATCH 5.10 000/264] 5.10.276-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261127052100.671985356@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261127052100.671985356@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 21:25, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 5.10.276 release.
> There are 264 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 29 Nov 2026 05:20:35 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v5.x/stable-review/patch-5.10.276-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-5.10.y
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
