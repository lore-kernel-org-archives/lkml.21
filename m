Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489253;
	b=E8XCf4OLwOLXVBHUlfnMQ81FaKu5fU28RgCrivKfKt2jl+ozCpSNfLbooAj7oO4CBHvN
	 8/53aUmIx11+uhWz+zeakIeasigy0dCxqeV/jFBdeVjYOmiHGoMfzoG0/++WzxxCHUmRG
	 U+Dnxf51L6VdTE8YHFBYr+goqy1ngqna3TalWsg0GW7b8fEVrDKiByoI1jjSbkO9I0GS+
	 5YuBCnOW+6MimTnovZggOWI2HbYJflAEix0LfwcvVFvkay/Lpa0hsaqht6QqZswE0k4/o
	 0RXsYp6cS0V+IKgxk7Ww1dCqtC2ynbevfwskv/3/ej22XI7BQV26IEA/zJf/hISjOEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mz+54WPNmcWipfZRBbSY4keLaX2z6vbtjeTSqL+RlK0=;
	b=zZere4uTAvVOoXdj4O4fy06YY3A4MHzQ2YQzAfXyptdGvP/xY3Tjo8oean6AgHUYqqd3
	 gZxlkdROWx+sEFRbdSDipp3CStPk0C88GiK/PE7Txi6zU7D9DRhYYGMV8ucUS+W3kUa8s
	 FhMWNQbF7Li8zgp66KYJ7xmWJJK9QsrijV0RnwcHoolhHQKRFpajQCwc4TvhgD0CGgH6q
	 5j3XrmTEW8W4rIjrLL32eeWfjolvzOpCQOnPzX5Y/woCFyUxC8GVOJeI8anaEazPfo422
	 X5BJmomFQP9WxfMwFtbKMtgctM14eDl7WRn1VHcrP+L8PgmB7w+mVH9pQ+vaPN8NC9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Rr47doz3;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C62B606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 16:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C62B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Rr47doz3
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-57ed36fe509so1151508b6e.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 08:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796489251; x=1797094051; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mz+54WPNmcWipfZRBbSY4keLaX2z6vbtjeTSqL+RlK0=;
        b=Rr47doz3yUWbc1VmYeG2GvcGAmMdi9s6V9LaCrsAEBe1XFNfZHXhCADxKG5kF/ddaS
         YSmX2pBGmtaNiYLxyXRQ2YFKV2/i9wO6t38fZvqoO+FJw5iVn+QedpGGAnAU8wMofOlX
         xpM+2q2ibwYjGpEOLYwbCjBgv9+nbSW8el0so=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489251; x=1797094051;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mz+54WPNmcWipfZRBbSY4keLaX2z6vbtjeTSqL+RlK0=;
        b=OKQ5dOtsqNEtm1mUwPrVSdV6gBy11JwuRYfQmh5G63E3cx3YRR0k2bRDVYOO5TBjtY
         ty8Rl273jEqyd+YXti5rDfDgcvQv9JHIdFb1yJOarhkDWOTa24gGTqhuutteQHBXcwZd
         IyHC0/8ZR4sIf6ZrbclFI6B3foTgQlNgcEVPVV3K/s4GCeZWmaSB/Kkhe8D2FROFTDOu
         xoRmvI+lt2Sud6toTl4fJQGc9m/EAlpT2wdEZVrqSPvCkG45N+TzNwDN22SzLDECGlv6
         Mok/JPEKKjk81WwTrlbUHSUHGkI6vCCcyQOK71159QAQd77aKCD4wv14vclZyOjQaKPc
         O6gw==
X-Forwarded-Encrypted: i=1; AL+hErFHZh/Ndr3nb2eGxj6BVdqt5ihc6IJ6wmVq2Y61jKnhkYWVPYX4v0CKwYweOFOnFhs/NlFGRm6f+PBntC4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+L2uXVn4ZprXTWyW9Xhf9sQ0HtWE3rytz2EbstGPIgIilAPJD7
	HFU++ErzzL/R6dLxnpSQ1mFfKUfXyiK1ME6Gj1RHW5diJfcbO+oVu/QGmGe2p/N3KZfDPbqkhlE
	0rRJHh5I=
X-Gm-Gg: AZFdTZenHdmcD83yFuLn+gETIXNjEnq/Y7nKSvoRSw2qLQx1c+h5z2sFfkE0omJdMq+
	KsrlrRdcj3CaZAELqWgMtDg33B6yERT6y9bwEdRzZo8SgdzJNuz0Ku+14/x+yRk9zAdOVHzxSJa
	zwdEHh4Kkc7P6yo3fKtoWjdCMyQ3UsZ8QaT8hgN8LlKyKssdmcY3bmn6l/uilBe7pH0F9P7RKZi
	0x42tk9ST+cbtFol3Fi06FEOq84lPCWqmqdWlC67NeVm81dHN55DQu0b85xzgUPVZJa7Tjqbm5+
	CunZ08/oNrgr28QaZG/3XQAQTfsUp4e8ZorKRuUjj+FSGUeJ1KTYaIbJif00Hhg8u0WikCkdiT3
	B2O7V2lVkVF6zI0FuqnhkJjM9E4TJX+olNH/VJ307UzbLtuzijcfoRhoVj2smXzAryQwsCkdm/K
	QK63SiAHFoIfePNarc0SGo2N+LjtJF74IkKtKuapSdJR4QW1oTb+bAiaP5c36CB8mSM+gG9So5F
	sMlBiVePV0QPjQ3+jdo35exOoOCY+HXClS+Zg5VhOQEIbFDD4Uo8SDbbINClSWmULqB9+S1hIns
	+gdI/pNDsRsrlut9sMyx2MEywRcB9zBIBisW
X-Received: by 2002:a05:6808:1998:b0:4b5:5bfd:518f with SMTP id 5614622812f47-57f20791135mr6428277b6e.21.1796489251051;
        Sat, 05 Dec 2026 08:47:31 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c00ab0e7sm3578676fac.10.2026.12.05.08.47.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:47:30 -0800 (PST)
Message-ID: <60c045d8-e4bc-460f-a665-8c6a495a0562@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:47:26 -0700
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
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:52, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.194 release.
> There are 1059 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:52 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.194-rc1.gz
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
