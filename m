Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943559;
	b=G3w8Fs/skAoWjeh4O7fxt6XCdlr8HHA9jo588dusY/omkmjdN0d4bOQjk2mzDLOfbHVe
	 iCLePyw07VnJJG9g3ax7GF7alGK2OUNVrFt4TUfqoTgqOdHsKLL6korXLHFwf6h6SPPAS
	 zEnxZ+N4VMbaJ0TLoKf/X2Gejtsp8eEXshbTy/36BW7yuUzYASpCWV8DyiD0nGheNXdmu
	 +rUWg+PKuqCxRxO77pKrbvmTPE8aME6Wwd5GTD3hir8TMLOKsjtfrrAMgLQgVKyC30quO
	 xsfuFgcuUxWTHz3XTIiW/EoUlHIFB+wRfiIq/CLmp5tHAQnxUmfN5KMv/KEbToyLPOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xTlAsfqglZS03c3XCI6pasg4F5ZeCCRXc6oXCf+XXzo=;
	b=248VzPi1ahLCIkm8VL1UzesrKkk+IAeiZsosypJAF+5wdt2zQmt1YyL2ljV3ZIQ8QQW8
	 muVAh/E3eC7jv6kyEOKQY999a2EOf+eZtiJWUJpm+3+23D1vO3Bc96KNdmPsQJ+x0/dDV
	 TpeycTpNPwqe0bS8i8P8P5fHcWgBMZdaSxWr8tF4LB6i1ylCJ2CZViZ3xtZIxBYF+yTf8
	 CI8W/jxjYEVBUQCc5FrC8OAUoPxKGvmfibkMlgOfC4UJmzUPY1PPFB+fiD3YgAT+NU32J
	 ryp0Qr80S1KHMkxZmP4xWo7RCbY19U5K3V4vLT/SDzLa6cYo6OqWkJypT034v+3yXAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Rz9svCvn;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A3A606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A3A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Rz9svCvn
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8629ef8613aso189413a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943557; x=1797548357; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xTlAsfqglZS03c3XCI6pasg4F5ZeCCRXc6oXCf+XXzo=;
        b=Rz9svCvnR9Tq3N8f5MPVl5xamCbzGpPbEUDJtT6/R6q/SCODzEVtZhTa99hkQgDpM5
         PDIKBLElAgFbCg+CIK+QVKow4pTIXZCxAl1ABACdhCwp+OTzn8qOgsEPCaBZecp4gchf
         2DxYnPdU5yLn6svve2fhuMIX/bgjAYxK6Ke+0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943557; x=1797548357;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xTlAsfqglZS03c3XCI6pasg4F5ZeCCRXc6oXCf+XXzo=;
        b=PzmbABrIJ6c/lzPQ6uPplHjsHZVXh2Hlq1JrYjavWZraDTMUkjePycekUDNEaSSZtK
         JZ9vapDWCK24fHrnruleIoJiXpKLAXWnlgm5gsp8lp6fOhteepqfQ2G0WjXdPDdsulOa
         TCgkh2FR4TV9/EO+3JZPR5Ccq7vxrwWFAfT0eEN8EEFVJxIuEUzwNI4ZGdqP0FKigtXq
         EeDkNexMK3IcLBvNuCVmZ1K289DGyDrtVgVL/I4heEszBK1dXjcN3KEazrGrYsEPj/df
         7z7FCX6DCUCwIHIt3qZj87LgLLBwvZwUxkAY1I+GkbEnwfvRGQRbICEey68O3z7ojt6h
         MHDw==
X-Forwarded-Encrypted: i=1; AL+hErFibrP9C+pL2pQ4/9NxjQ9vgv4C2qxTUxyZXCy8v/WRh3bDmSaC3FtwjEtt0ZhaRWdlRc1dkHOj9Gtow9s=@vger.kernel.org
X-Gm-Message-State: APuU4Z91w3hIfXdkAlrV2nOF3nQ+ORd5m1bw74mPevrJryOWpjw7CVZy
	z34sjEOvf7gJnUSSkRyT/sNSKHVgqNyiIR7I/tWvNhFV99R/LpMCXEbBJXWveFvjP5U=
X-Gm-Gg: AZFdTZdmzY70qaPTJCsWODOnKFRy9+DeP3iR/i0xy3CGoBNSL/SGevVP/qYcKbFEIwr
	hqfTghvsgTjebz4B+Ci1ObWeDdcnkvymEa4wcHFhxIeWgyNlrCM2hH1R5xt80biZTVUEUYOImSK
	ByjBEmV/3Og4xwmp9GCfxo+qMMPuKWg23bnzum4e626RnQZ3ZpMUaYQvkDtDMGjugfsuiYWDs9n
	prKbuDPExEnv8tfsGzlvRYAkjrCWvxi8UVfZq5EYooGFSjbrocv5eYKpXKep+Lfh3cuQdJIRU6r
	1MaKJItz1KNFzWoI5ApAHM+xQt2UJjAZF/zMute4oYqy96PzATsl/Y/r/0wTpmu32j2QT+vOLob
	fNz3aWQlN2MQDd12u5tqDAShGuV/9mjXPcDiLOHjXdhC0T8B5m7tSLqNakeQ4XycTIS1fH5h126
	3PPE5JjHhm7ohiUlO1XCEQBX72KayXzIADV8lEM51I0+8j/V4WhA6ghjFr1A13GIWWiraQHsrHF
	CCokZyJf8/AXJhHft/4mDCerEVCpoEIdpDSKhkOUmWdNW+OSWwqxBUekEMIzrGWgGeVIfm3N+O7
	G3i2qnMBvTirHetvvHLBDgvnX0cg5ZagQPEG0URYvqmZxNMa1Pqj1RanEB4v
X-Received: by 2002:a05:6830:2548:b0:864:4d41:1abe with SMTP id 46e09a7af769-8645baba606mr1493495a34.0.1796943557229;
        Thu, 10 Dec 2026 14:59:17 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db2932dsm261019a34.12.2026.12.10.14.59.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:59:16 -0800 (PST)
Message-ID: <487fb5a9-533c-42dc-937e-a2c3cf4309a6@linuxfoundation.org>
Date: Thu, 10 Dec 2026 15:59:14 -0700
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
Subject: Re: [PATCH 6.6 000/502] 6.6.165-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:32, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 502 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:27 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.165-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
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
