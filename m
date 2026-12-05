Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488814;
	b=3ZGAcA5LAlhG+uz2EPnOYR+TrJcT5Y6VMYG0KCkNu0MP0CMW2Me/m9xJb5+6uF7xhbVm
	 pZTYCzxmEkFoH7HxFwovsNCp+N98V2TJbk81a+Q3FRtaft0ZAHFMwWJc9WxjaR+o2wjxH
	 ChqUa5jQPQZQXt+O0DkFapjoprl8AszCapQGYalB59tbmv1VoA4VKjLk0s3mayC7xmJDG
	 6/Ce+Wj+NwxFAYFXe3Yhxmc6k1864XCVaGlNWKHHJHp8Zc7WWpyuvQ867K5r7V55SAjSA
	 mJLf7A6lR+yDtzT/VJawQgRy5rJhwh4THc01p3VDxQ/PpG4KDsg8H7ulU8L3Zvgf5Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yVXVWyDOPFjbgy4SHMo5bvc6cQkPl6ihvXW4fNT7s4w=;
	b=Rn28wA+mMJwmZ+ZGj1MY7f6ihRIob2Eqi0T73h+XPTcJNk3fDk/0aUwEc5g+EgM6D9Ew
	 dORxTs7LctddUiOkbAFv8dpNB6qJH9Aj+Eu2vqC6yvL+BO7g6xuoEbrMwpXaaYhHTvZib
	 x3VjDRkgiK6eJ0kPtV2Ni6kumCu4C9smfCp0kl4Gg/oiZreXcQdl2oUWWTVovYd9JAWYH
	 ipoIoyRzsRFCtLMJ1QDrpl17sFzWlCy0lnOqNxocWh6IjiAGG27jkU+OkwX9NEzQDF3A/
	 bvgaRUhisX49c0plivjq6SR69hx0SGDihc3721/r3CL6BuYuxzCfDqeUaAuXcUwHwkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=KOxqm0Af;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D07606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 16:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D07606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=KOxqm0Af
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-499f20c7054so1005934fac.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 08:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796488812; x=1797093612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yVXVWyDOPFjbgy4SHMo5bvc6cQkPl6ihvXW4fNT7s4w=;
        b=KOxqm0Afs1e8e3Tz3tj+nlfH8+mo3W/RgAVxKd2AOYNHbosA3psS0zSlwHkzu6KmHg
         lAHC01gJLdqB1KXBsdlytnrXscphQGgf/ooECLNl1jYQ8jrkiTGSpBN6nULyMi9rmtxx
         fI9P7ko4N2dcdIjGEtJOI9HN6eSXEygrVGfD4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488812; x=1797093612;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVXVWyDOPFjbgy4SHMo5bvc6cQkPl6ihvXW4fNT7s4w=;
        b=BO0e7b8EkKZ8LIQ0Me1CbMarBoUQgZqjBHOAFTk5MpcDxomw2RYtI3fzlV+S4KGpt4
         thyZVYUjl4VWVYGSDsXuaXaTidahHL1K2RkjQuo6OgsVl67YnF9pGb/XmmgM/PCIVDm2
         UxFJmQQzOnXg2MOJbeY6Uc2aN+oyGgedAYim5W8ymp15ikwdJM4qcHh9zAp1aXMSm7E2
         xrx3C7Q2tjiSvjpNn9S+4bT+vwWQ/UXCi3zuk3cajqMfPCXp0jl7GnIbjwA0hO0KvJXt
         bb2hEbM8ut2djXSetXzuRiYQBFfhXgQOw8tlwwhKb5yKCEdgy4IOPbmOgO7r107SAlLs
         LMcA==
X-Forwarded-Encrypted: i=1; AL+hErHiwWFTn5Qu16lLbUIDimIs6uKsfTVYe53PKa5JDQYyA3jF5OAEvlq7B2nRifCw+Hlzu6hShWqr6huPfPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uESyVhfPVryqPnrQGgIhWtAaJJ3gHCJ5DE+9rJYKdaAjvANo1Vi
	yeZy825aJFksEzMzMFvfVWPN+/+7zYHVD7KVFOnfP+zte7c9kJT54P+jRMxW+FVLgoo=
X-Gm-Gg: AZFdTZfmICTXSFFCSVEutFP5dWduOJLj9Hm56Dzb7RIYzmMtOEPg/f0gSmZQ9092olX
	E2HhdCJhJChIuIc+c+35v4CZsMqQYvo+Zd2D0mI9gb3kj/KFv4FTz7WdE4m2KH23OzWPPol1du0
	S7631HDNxqYD5TkCZaFnLwYAIn84h7OL6jn+qdathSu9wyAKrFJWAn6UDFy3+wVnVBDA6kpOE6L
	4BvLxzqrNYYrzjXXsenwUB5C1pUT4qRDs1mOK1yd6lkOsBkoufk0SwmCAfyZp3/A+5XhUjWUpM/
	oFVB57xwoCEf1cpUSq76MND5acwRod/TsLk7V3d9FtQgC5xORM0IgqSqKAMYTui0j24QRCy54q9
	CcsAgHw6uZrtFDKPpAjhi1hnohkM6s42KxTxN1hNHQjOY0Td/5IBGgO2iIzGC3rMPFK1pTHYvOH
	l4E/PFAHws0Q0GXPwOiA6x3CLhaqJeoHXn+MHrf3RWXs0M5CBKoXVFv0Dro6bl5BeV5RHn112Is
	cBcB9E/5R6LXHT5FoLn/si/i4WQ6prBmmzthpwyRsnBozBG90/rmUWCUoAR/HwoIdDAqh7XWF/U
	0hFSOgY+LOgFAMcltA7y1NbW9FkJX1bNpLSG
X-Received: by 2002:a05:6870:24b:b0:4d3:7b1a:896f with SMTP id 586e51a60fabf-4e3d5a41038mr4939192fac.19.1796488812127;
        Sat, 05 Dec 2026 08:40:12 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f0edsm4102646fac.5.2026.12.05.08.40.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:40:11 -0800 (PST)
Message-ID: <32253da4-e344-4a73-8602-a45ca32e08e0@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:40:07 -0700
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
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:57, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:05:01 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.8-rc1.gz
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
