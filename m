Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446331;
	b=N2AkHH1t37oYzUzCIBVsuWgckUEgE24qk+/paFpvrUT6ok7dLLTwmQXHGJS8C2G5gD1+
	 VQ5dgYPugkZ+K+DBoX/VWlFpji37Aq8q/vC+eVvdy2vMS4CLLOPdq2EEvYaGugnNHlMfa
	 AcbtOflYPzU/lzMKt86DBye4UJmL9N5sefcOrerrAitN4ibnuIor9m+Cd/qmJD9QP8pvr
	 IJLD+QCgIaRauhqTRfSJTwvTQg4KJWT7b4BiQg8bd2WGr+SlVwYnV+2FcDeac6zsEdj+Y
	 z2T+6NNmKoQIqyE18GMUyf2J4XL5U0OZgu4XoEJhOiO4JYtJsHNim7BbirD1YNaeAgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MxPI+nXNqy3nTLBjF2v0LbXfU9GpVI59sEsL/J5J7t8=;
	b=z81or84/Ub88gVvsTZR67f8x7k+tPFrHJi6xHjSzmwP9hUGuHTzQy99Mz0+iRcKmzUju
	 lFC2IStsWaer7gPUQKGjAS0Cyp/N5QPnahYuYsExNet61v07InjU0ssraTUYxzq85Aeos
	 E6uyZGbMW1s388GTIerYVqPgRHYr38MDAel5D8AZFmofx/bM+7GzLKJbc3KTTWcZKF2jN
	 m65cH6xy9AifUpxWQwq+1ZLOFb7rHQrIjj1UhkOekxmtTfWdINhTrruXwzl5Pr+1hfvp9
	 BcyTpktJpoh/iGeBbjZLkDl08XTIWgZ/q8+Gx+BEyueWGDd2zpyxNkjpzDuKTa29wIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C55FzbRK;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7DD606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B7DD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C55FzbRK
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so2174810c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 20:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796446330; x=1797051130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MxPI+nXNqy3nTLBjF2v0LbXfU9GpVI59sEsL/J5J7t8=;
        b=C55FzbRKUZPtA/QddY9SVHP/fn2JhitMO5S6v8/g+NO/MEeuUTh+CparA8ky2Oi7zQ
         EORV5w0Gi91PlAVf+1j6dRC3rA1zTj9x7Vrbwya9fs8YiT0bawUSM9qdYfna+zjX2nvz
         S40RWKUqBJHIP67KA1aZXif0OTIQY8EqFpdR3/ZckIX3cOg9+vkQWnk/eBkiZkhaFQDB
         IgzSfbV8Ft8proVW8Lzd4YN/Bdwo4xPZiV7z78mJikUKiFGlsD5SO8DncTrQIlC9NSjc
         ndkxDn43hcvnN0RE632xHF7J0wklVEa/64PXZiI/iEasoUldgY5If15nI6Fw14hYmZjw
         6eAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796446330; x=1797051130;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MxPI+nXNqy3nTLBjF2v0LbXfU9GpVI59sEsL/J5J7t8=;
        b=1RDJKpQIE2soSN84Ym1feYjo385vGHPrrDqgDXIDOZ459eVBy/DFQW3wQMRj6YRQk9
         9VaISh0N1PW2ZBpFja+z7yNOXVCph2oevnLCt6J3EsCkh3iKxHp/CPf3fZrDcoAnNszI
         LthWFCaIdya99WnO8TWUQxho4yCuZiW9pjIT5go7h5CFTz0gmZ8J9SPSjyYRYsQbiR6g
         NGwaZ+dWVSrJHjYfwSivItWGOPPGMl5wrBX4JPxy66e+TzwJtnsDN1ghVtrSyEe6kB/f
         Tg7NQo7MX/SDXHJ72JwHbFhotic4O3U1sXwDtuSYSgoO9Vdoh1XgH0Nr+CDVQ4kLYnYE
         mRUQ==
X-Forwarded-Encrypted: i=1; AL+hErH7/YePj2aBVtNql1ui9Q0cXAXJsBF2Jwp3qb6N8f7GPb0weZDwgdAX6vN9zZbcjPRWh7OE+Xx9bW4Ryn0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+t2yduZTB4LQmLE+40yd35xk/i4YEoDLqdbDv9KhpPCwXTQT4s
	aSamrDDp7tlNyZIj9cYlGX+mPLu4RhbnrfA0kLJf5FmAVsHnccSthkm8
X-Gm-Gg: AZFdTZcJIgusp+JSd+S721w2UGWnvQ+6gdmCR5n1pmB81G0nYuPy9is2w+pnEGC5CO8
	55d02sLyQR1uavLD3E6fW/s3JwEHsP1y4xcTF0abYemgNVa1RFzkGd7Im4mZTQvIr3beZQOomvp
	+SRkb90jCFV8XPcjNq5Y3cGrNWjSt7Xg7oUzamVMcO5XJuIZBVZ+fmHHEdZrKvW9bC1A+c8h/C8
	WNg627qVMwSKlWps7ra1Ie00n0FQQANwzCCIvYknqFjn+s6Vsspr1y2lnR0r8h3xEZwayUCMRA5
	nl/ijwDhSK0nhEVBlboSdH835Gcn+oQuye0pQwuJqL6freCM7NaC2grOxi3Aik3RkYQb03LfSY0
	WthAHXNhTEcnuQzNjeinmXkV35RvZnNS9KZ/e//MnSfNUW2MnObzPtc1WfQZnnh/9E4DX5L3gPK
	Zo2jD/UwbvEShvkk8E5EyAN9vBqiKNyVo9u2vUVZ5q/b6naDCxPrS9PkXlO+LxyH5oMWl0PvToX
	H0XJsCISNekG2hWzN5xkF2XvrB8kPvElSdCqP4Q7aJmxTfgnpRhZZ+Ffk2o4rRDfpOqrD5MYNZ3
	Ce39r6N3CdwcL4ge5HYAYOCz2jK728vBwL7zOvAx5gHFH2ObQ/GKs73ePTwgXpkl9rKVHSKyOI/
	bbqpXHqBg81nxH28XKYu6
X-Received: by 2002:a05:701b:4213:20b0:1b5:888a:a1a4 with SMTP id a92af1059eb24-1b5d70e42b3mr3846233c88.19.1796446329977;
        Fri, 04 Dec 2026 20:52:09 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm21803863eec.18.2026.12.04.20.52.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:52:09 -0800 (PST)
Message-ID: <baa6ecee-6574-4a48-9a25-152bd060dae1@gmail.com>
Date: Fri, 4 Dec 2026 20:52:09 -0800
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
From: Florian Fainelli <f.fainelli@gmail.com>
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261204100627.522266145@linuxfoundation.org>
Content-Language: en-US
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 01:58, Greg Kroah-Hartman wrote:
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

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
