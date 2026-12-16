Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463169;
	b=gPieNz5VXRKtZJicr2TdTTtNrH3xWOH3VM3BacwHjzk8W6Xx++3fC3UFvHdBLIR4lAvP
	 z2Emrl21atcwFvgvlzXpRTnaWgFQYtunEr2WH2K3luq84Hg9pIBd4Tn0ptofMm5a2BIjz
	 AqcXIVS/aWynKgFT3OPngZ/abJKHmow4PZy5pocc/CaFx1iLbcWbvqfZ83f8yJb/LFPN1
	 vXSV88w+KUZnT1eKmPepVHPTgsT1vnQ9Gy7Hh5ySZSieVf1uwzSS1oDw4UAlk9AOCuy/J
	 HJhgJr9NyzQLbu6zTlzEmWV4uE80ekRBPP/RP9SQuBkQiI4nCBs4iHinp0v+6X3Ig5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JEsbg0yTRCFAKpb4Yt45ykzUA76uT8nmkmLh/U+nHEg=;
	b=07RzEdrRm9fPkvbQZfFrdK6h/QYwxMY6MDEVHwH5ILqWd3fAXcYvsvM07gD4cNXf3VZ3
	 DYj2NpfdPwGYRfccIrPZrmE+PnkbPzY/EJb1GDoMS5uyU5gdh/1PIQMQY9U5hOnXitV73
	 3YLWzVROXDRXVGG7+ACPF2HdHbQF2WAnz69nvoCLBO0y4SGrTkfuSg4NBf0uNCWavHl9U
	 L5KIdbsMqPTI8XhwdKZpUGq5cYqJ46uk3ZN1uV+blqoa3W71VUokANUaSifGXQe09tJWX
	 E5/MH6FSq8U+kusaF1ICzDjuKtSyZ9V9Y9uOj4MCN0EMBrlDQKSgcG00KlsoPR3aL6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b="H3vadMz/";
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D66D606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D66D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=H3vadMz/
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4af81963f35so108637b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463168; x=1798067968; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JEsbg0yTRCFAKpb4Yt45ykzUA76uT8nmkmLh/U+nHEg=;
        b=H3vadMz/cmrgxcCctqOpQ0OFNKGXcHQJpQUSc1pVvoYN/njueyzF9e0VJEhJgWzSvH
         GVsT+olGW3tZx2kZ0VXhRs/QgMnxoxi1gAMXo+VYnRZMDO9tex0mlQXbQzlqEi4PozBF
         33PvToZstG49vSVU1KJnMemBCQn9d9TXqFD8M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463168; x=1798067968;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JEsbg0yTRCFAKpb4Yt45ykzUA76uT8nmkmLh/U+nHEg=;
        b=mFMUoxACwRAczvtNz7xT3tbl933NSumLEj78T49/UJchNIsn9+Mje5RvYiOzLN5gml
         4YlStcNMTYwGc5wmclqEXGvyGzUySQQJMeLkCGsA5/8n0dbJ4tmULp7zVdN+hTnuaVRB
         RU4vwUMF9LrmFcAy11choL+w+7sBruaqSHxJe6yJGPQPjTSDpWy8ZML2k4SbVHXEc715
         a8nMhsT/Q8doodnTsWyXIjg38i2nBNYWiQaOStTEfaaY9MSm+YrDA2EMQAunYi9FkCvJ
         HjISgRhK4QNEtJETIjLw1XYDvynORBMUx31XfuMfGCjdIrAOYMfgM1iexgHzmqfqY9VQ
         v4/g==
X-Forwarded-Encrypted: i=1; AL+hErHGenj0F8xVRGwLKUWOcVC2PxALKSa7lmObkFtYPTWuuhApU+vUE54Is1+m1stnnS3M7T7KHr8N/vNLDDs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCxgZKiKq7s+4e6GbHpAAIaf78y0gf27n2LNtF9Ju2Rm8P8PJS
	rSIuxX4Tp6XOqALq7Ze25ZxZZlw8o72ES3V5JydhhR/YIaMrYX0ijt4Br9AVeQrgXh4=
X-Gm-Gg: AZFdTZfs4QDZb9E/CC5O7ImMrWqV/JfFf1+/pt4Y+1Keh61q+dNiDwQlblK6OBdYv/i
	UZ4y3VfmPf2Zq+NEj1D1YmfK0qMbrTlvlNBFbC2X714gOEk5EWdwiIQovOiU7IGsCRTeXxXkKFd
	dT2it/rCBZB9gJ+PYIcpX977P3K+Ze2ccUo7SQvWMQ9HDQzEDhZ4hDakmEgbrY8yFK+s3KrRdBk
	E5s5N6DXenWP0AJTF8SQ6GLcBYqawYpvMtUqVVIo5vcF8WY/27LvG1KNRd+/Jah/3bHIc+Vcs3A
	90MYoTjI1K10J219d/VIb8PAZMzQU+6NNFSQ8c7mH+rgCX2fQJqoj0hbSTMCeBvMUvhbVe5p0y1
	yNpz2Ij3knnNZmoPx5B1vcYs5gtR6kSshjcaV36rLDj50qU/80Nx11gQZl7u1c8jCYPkAcZb5JS
	gsaVrTJ0zB4Us9aeTKrLlc1XqBKTFyujC6+Dzy+Buu2LwH5ezw61FH1TRFbSyGt4Qze7lSxmUll
	wqYE1egvbLF0U227A+pUITauoivZpQskmNn7FlHXPjsJeqG+Pa7ycJHJdTQ8lZrU+85oADXBI4k
	wlI+EUdlxz5hc0dOa/JoE/nJMoXrwRnV01nAOc9dUCTzmNDdV29SWYeHUpPL
X-Received: by 2002:a05:6808:180e:b0:4d6:9252:48c9 with SMTP id 5614622812f47-581f1f6674fmr4099079b6e.53.1797463168146;
        Wed, 16 Dec 2026 15:19:28 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm5364641b6e.12.2026.12.16.15.19.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:19:27 -0800 (PST)
Message-ID: <82f65cce-b10d-4ec0-a3cb-897361d64227@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:19:25 -0700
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
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:41, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:45 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.123-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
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
