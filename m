Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463135;
	b=0tKiiJrSYs0DqIfJ0jMWtHogJFPTM0C41Wb2IFUmgWV6MZwkadiUYlBecTBdGHdhXy8g
	 ExFdgAeSfFxQRQsSTvfgJ7ahZ13eopeGZC/G4vFCzhTeoHqkjYyGrds1B94QYKwkHmkCF
	 3xi1/7bnbBIXIYpbr728118WQdfaQQHgkMGXRpNuQmoBEmOsWvhP+h7B2oVfwn7AN0RHx
	 1iaooff2DnHpWJ8jdDU2BRimatLge1H/LRW3XVr4/zE52dJuz972IBUkpJCJN6I4MT18h
	 /csQwXvb9jxvhw3rgJ0Xgni1b3U9FdrRp7i2hglh+CnLr/9tWm1qAmYIE6eoLi0daIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fiCQmzwzTqVYUocPhL3jnql0jtqja63GZxmK0WSFwHM=;
	b=d57i/TgpCIOaLbzowRgwGcGtrBheQl7BVRKZgD8109KfwUua/CHDR0w/zGQGGKvDI8As
	 jyWuO3xk96bqBjwyTe+Oibrw7o/LqS5dDGAJIZEXl9XWxrT+TjtnRWIQKQb1+BB+X26be
	 u00xY5PMY+9cWwuvsLownc7Kv9Yx0+CUq9mPoowmuxB2VBCo9PRbMAeGe/sNxt0C+E48E
	 TIgKeeGVV/MMwNjybQqPztsOJaEob4SoI1jUGdXH+9UJ66Ev3KJleIiB9It4EI5a44N62
	 yCddpc5uhA5TwDCtD2sYlYpZ3pe7cAIliqNwqGRj11k24w8sLORSn4IPEjs7Dx6K3PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=WhYIkiJd;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E52606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=WhYIkiJd
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8629ef8613aso23539a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463133; x=1798067933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fiCQmzwzTqVYUocPhL3jnql0jtqja63GZxmK0WSFwHM=;
        b=WhYIkiJd+SUz1tkql+7h6DcSAnSBTNTbKFk1DjB64q3Zxec0XkfvmVkC4bshmj9S/G
         /2LJDdY0PYINfVgLNHCRGilTP5PFNKIPYGRINYvtyRimz9pGTkom0NxRhvhUe/+SqS0h
         Xz806zSKH+det8n7pvO+n212KMyroxiaiGBI0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463133; x=1798067933;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fiCQmzwzTqVYUocPhL3jnql0jtqja63GZxmK0WSFwHM=;
        b=NcgpKw4ASppnlsuwnkgxCesmRZlJwiJdNgtgYQygrNT5/ouMbR9kZl50e2tfw65emC
         n8qSJAoKBFmZ6Scp3wov0X3niMyeudBFYKFL3oy6CYYIsFweUfqCBXoAbz2mCuWva0pg
         nco7ALoiZdQUdmKr4N5vSY/xE7m9WrAh0nLHq5g7q8onqSXQIwY+JE2M0OvkGGL3z96y
         eL4uQBJD2qoVg4YwV+/RMQkoieWxu4f6z4mupNgWEHegPstyiYsOgK5ipogpu6h2zOo5
         RknRR00TXwG0UaEsd46HuVlIUGCEO+svFFxwI8ljq0tw4JRjgwVaA7DGalTdl10jNPdN
         OhKg==
X-Forwarded-Encrypted: i=1; AL+hErFzIhmzQwwwfNSn5QFCy1oabT0Lvg5oDkthljrLqPeUENNpc7pqvxSemUp4z0ENb630xxc6eQWI66MDvCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHODHVCkhiXSriQLj2dikZab0BohudlNtMsLLJhJe/5IdGUzED+
	+wgBwwFGrXdZ17/LqQ7UtrI0zwOAX4OY/AbUY/EZBAiedHxI0Z3zXk4M0nwFDb6gybF2D0x568R
	Amj5oULs=
X-Gm-Gg: AZFdTZew1Mdf6113kt9oczSSQ1UmcOYs7MtROIAwpWhyvcc7W0HPi07H1t4mAEmKQY3
	HyjT8EsSt6MaPW6TVixcrP36QV18+fp4D4DimWlM56nVaW+WO0OIzp9JnGLhmUTJegUYqZRFaep
	J+l1Trur4OQ63w6gdL9ftdAQXEj7CsD7RTToxbwxSqokzjY6aqLijZanAxYfbmjLKltE7hwpcqs
	1vOUXBFI1Jg9xwkMwRyYWYE3oC8QcEzoEeRyA0qiZ1gZEMjVAwg7qpaiM8UNOI84zHsDMFLrxjf
	TU74JGjARQKiwrAYwDz3DqiU/vmS3llDUnqnffa0oUuYVBW2KtGqdGFJueyY4XantgosrXxICsY
	7EljtOSc/rp0Lz7yx8Bz2wZU1/UnaOoamb2JTed2pxfPS/vOWdEHl5RmcJ69IOHFs5I84hn9/AY
	H7WR6VssPsv1diE5ptWYgiYjrc99suCj2GIM16dRXCpAWuWR7LU8+kj/ttHkpIHa+k4uqONTstG
	K9ewJ0wGVOs1vdKSgiqCyuxmIgDfRUXtkGmuG+/MSw+Qy1CyHY9rtj8ddibdx3qxzcQKY2gnVQq
	SOFusrot6gS2wL9/HxlE+8orj/6vIrNHmQZ+Sb2Yslj3TXc1pkx7ihDA/Ipx
X-Received: by 2002:a05:6830:4387:b0:804:d4b0:a36 with SMTP id 46e09a7af769-8663043d6femr109986a34.27.1797463133500;
        Wed, 16 Dec 2026 15:18:53 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm7231685a34.12.2026.12.16.15.18.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:18:53 -0800 (PST)
Message-ID: <890c63a0-1bba-4b2e-8a37-fe3e015a42fd@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:18:50 -0700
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:37, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:43 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.69-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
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



