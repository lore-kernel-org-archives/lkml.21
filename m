Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463211;
	b=1jRyObsN8bjz7R41ZnIsL+R+H6ifpjR3zfuHfa/DrxJpl9zp+kPzQrN4GATBSqDkHvk5
	 lm7nss1Nq2VNgMkbQhak9KydhgytoNRVI8676cR2Bizfnbw0R2dLv82xzAKNQUvpr8yF5
	 IdjOCX+B11QY8+vgXQdBkMRHeACLgvD8xUlkV/VAjKwWX3s/kU/TINrl6FhGKY+HVl0DP
	 QMF6Y3dA+n0zixzyUYM/SED36VW4F/QtjeAhnqUf1DGZmctJ6TEU6T/2iPfQNuZSo5pm/
	 UKIszp5hLChce5CrpyLxOAy2buIgOEheoUaqTREVCz2ybADgnusmJc2kYpiK8EacIzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iyNUcEnMctwbUpmmBQismjw1s4PjUVZz99q2GhES8Gw=;
	b=hZ/pEtxaIobJZxqUmB6NUQNLS1rxdkK7HNy6ipwXMti+umTQfJg2K+N+ThQSpRVDLZDK
	 oUoc9xKc1CNf+7fYjHn+GaKC90ZE0FzxxQHHjof7kV+EFECueumUTjhXUaSC4TyXFxeyh
	 nCbJm46SVn2pSEIO6t6QqfiHqmauZ1BL6FBt88bOmffK9Eioip1o3Dt6YnX9CywM+f0Ap
	 z0vKhOEV3kascbQ+cYxDdfLU4asPURflIZ3t3tVO+ksJYOUviynphgsAbM4yzlr/wZItF
	 LbFXfO2h8fJhV+LPw2zCq304aJEbzCovD5oIfN3cjLGg6qGEP5dUE8yXHtjM7/gD5dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Ex3mb7M6;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEFC606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AEFC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Ex3mb7M6
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-865799869e1so50836a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463210; x=1798068010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iyNUcEnMctwbUpmmBQismjw1s4PjUVZz99q2GhES8Gw=;
        b=Ex3mb7M6BSngNeuMeNljKHOUZPoacr0ztAgmCtUzoAF5MGF3xF/lDF+tVFos1SODjB
         Rtj5/hTo6qy6qTeCfg/ZRTfScMaAhASBm9mOcBJp1xSm5aPTV9wA1vd4zhPQ4q/T+DWj
         NKN5LLb1uUyl32CYD08f+eUEESE+AZpAU4wK4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463210; x=1798068010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iyNUcEnMctwbUpmmBQismjw1s4PjUVZz99q2GhES8Gw=;
        b=Cse/fBv2rQDaE6Xz5UXExol/nAto4tV+nbtnho78N5hxS4r3ZJY5EjwaTDLJHXxEtv
         xdIWHRdAYONUhUsX9ofH0K6A70X/0zPrIG/t9oovZIx1uDDGgFRa9idKrt2xd4UnPU14
         e1Zt6s/AVNwipbkKTA45GhbeBCYHjf2MDSzs+3a77w0j9FN9i3v49GjsifxyIl6/f/FT
         eRtCak5dlDYde58oBbiuxS9ypvdl2XryaJCBYSYtWgb9WdKTDAjLbW0EPJtOTgVLKb40
         KdCDYjDOzdslJKbN6LkpiGX4w4cHgDub7pIPYEKezZ2Ai+CNcVwGP1hQV0DnF21sj20O
         aKcw==
X-Forwarded-Encrypted: i=1; AL+hErGgFYg0dU6JBNIHf+HfTFs5xjLbl+E9DvJClbchJgxs8xLWCAgIhnFFtggt/LjWpUZKfMFqMysFc8SQfFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNVHfDA6NtM7Oc2cVEPeTa2z10rPB1tBhV0vqOed+eN/1DP0ff
	H+sfR7GyAUrYmbFRv+7VIP62QTl+JJJsDpEopKakfZzN5wC1qTV2hBmmEGv8+ttevVo=
X-Gm-Gg: AZFdTZfYPM7eDexEMiimNQYzf5MppYviI+TWxebO8wRSVUPD8Lhnwz3l9QhfVZAbVGq
	Wd8/vJjGvSZMJ3TS7HSwfBUHTgxJJerpAd1Y8UlUahVEMjoFRKhJf1jkHfWY13KItq8x6H7UqjJ
	aVTJHfBQ8oFjyWoZg57VCTykt7GwZtPNuxpzERX4z+yG9zZBO/DMxTEkNccQTBjKUBM+dyIRknu
	BNh4dY4RL1KgYC77OMlyv7e5neLHXBXLDTKyTLKEziftI+BaZGez0bJj93ch8S1+nLbnmnx9z6V
	Oixn+c8zIR41cwX3QdE2QhDOB1VUcicBgynGsZq6B3I7Tt3xebqpt2efwyk3HuKy4SrGrB+078B
	R7xPmgEoSzp973ZpkGECI2lNtRMf/sZWg1QUF5gQHlgmFZwImgWNoNOLZiOE3LQj5aUggTiaRkM
	cEnmyS9yI+o7ILTDTgHkzEwo5pFlJ+AOk7KhNVJNC8P8vD5pIXg2QKtTTqxjl8yUEDqD9CCD6oD
	a+pSvhcb/wItgaVpayPFhmk45zqirpMIK6hBGd83c7/NaC1NCsxnhYE1FIcmqhIK2RipoTYMN1n
	HovnNm9ikCX6XdmQHH5VhWj5h9ENUYG13GYlPVp9nwHTebGGIFp0XaOyilDo
X-Received: by 2002:a05:6830:2e12:b0:866:fc1:58a2 with SMTP id 46e09a7af769-866304bc8e8mr106013a34.20.1797463210385;
        Wed, 16 Dec 2026 15:20:10 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961a9568sm6824380a34.16.2026.12.16.15.20.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:20:09 -0800 (PST)
Message-ID: <684f7a72-60f7-455d-bf4f-50e13c5a0bce@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:20:04 -0700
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
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:42, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:47 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.166-rc1.gz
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
