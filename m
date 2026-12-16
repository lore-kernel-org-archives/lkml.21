Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463270;
	b=a3tT9tGW+frqfd0c8yl5dUMGySm6gDNWavIHg5YNx4/TP/BB1pblyWaFmqIIvsfC5cmv
	 CJVicUCIj+tY8781fbPJkz9YeP+6Ma3d3QsvivqmjONU5mNhCB15NsqN6D8iw+kjANf1L
	 GzU+fiTwkNaZmrJgVg6/zrWzRSFFddH0jIjPp7IBGwWegZRGoppMjXagwZB46g/EIZc5j
	 e6Yw2rlKz1oO86RteQw7YTsLtbUlDwN8XPffD3tJApVnMiudWJKDF2YVBUvXzzZoH198D
	 XsQfciixL2J9ffKVoCeM5g5F3wsblspWFrdQ0kaILD4QrmTEURY8eM6wpPXI4Jk0P6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bnCk0FUglfkPKT/H/DSiqHtJFO9OT1AptUITJPAiQpM=;
	b=yYxcWVZBxzLOmpH0e1Be42YEXW9vOrWDW90k45zTzwIk2Z555DIUKfDoO2Hbhr7H04qi
	 YZd9ICH34drCWvlAuMVxhrOrptaM9bhI6u3kO2J/HOVvKtzM+jsKEAj9QQNPfs9exPTnc
	 f5SIUEg8Hzyu6rJh0iLk9KVsPCZ4+JIxIn6uSFOVZgRBQiE6PyFRgbqi3jym//vS51uPU
	 ehEdBBj/j6SYbpjpRFS5fNFjqcPprVEhM3/4Mw+uJuoic6lLr72p2GP7codAO4zNGwErc
	 EPRwz9APnCmRtQPIsadytA3Tl6IoiDqXXR9tcFrj+pfbAui6m33tqJO0VltiEc70+kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGnKzAFU;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281AC606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 281AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGnKzAFU
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so104891c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797463269; x=1798068069; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bnCk0FUglfkPKT/H/DSiqHtJFO9OT1AptUITJPAiQpM=;
        b=DGnKzAFUTCzQ6krjiFd+OmQNQTuHcSZ2aP7PineA7lAco2Ymzywo0jn0hZd2ZVsadA
         KOF0P2Qp/2Flnb7Z7io4aVzuUZDjYA+gvPBcUWLGC/uxi9ba/Q2Q6SC93Ep9WoBaMj4y
         meyIySrpYhnGgF9eRGaZ6NH/6r5nu6fjpTikqP9zteVTVahbzR6z2Zy+5+Z7C/a4X34r
         b92gAR8oiR67Yju0NhmAk6++126I21Jyjvn8sXRXCfS6DdH1Py2bi86J91gvY7SaRSp4
         MgGbG8iGjZvs5pri+wUQxl6dG2Wnwif+3C08PdERS9hL5Fot2Emp9owOmlar4WZ8P/tu
         bB9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463269; x=1798068069;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bnCk0FUglfkPKT/H/DSiqHtJFO9OT1AptUITJPAiQpM=;
        b=kxL0r4Q2LUKMakDPViH80jOTvlwH3QzDi8vj4JM4CCwKrfI7sh1/JoH0Gf0p1eZFF/
         LkGgv0RBXFQn5k+4NbBvyOslCuDcZiWQiblI3yUOlaDuMVUZm01aCjNchmerNCBh1wnK
         xpAemCnC4/qVjcVq5PIRLKMPwFGECjgrPfpiT3lnwjfo0HmzDYoBgFFBzSVB8XOk+rZ1
         I/zb/kLQrQl3O6TAnebDZ7brqmDd0EK7hFYhnsdVHWOGpC0oawS1dHYO6YjiLT1nJmGt
         U5lAU3UmotRGE49FXeaQqc1nSKZdDR8PDc0EnUPsDVPgBPkF8c3TXl96/rmNYv2Fz1Jh
         YNOg==
X-Forwarded-Encrypted: i=1; AL+hErG1pMNRUugJefnIZopjKD2bf86VOQDHRUGTM1K477cwzN1K/2NamYhaStKoE2g9SmJT0QJCBFi4oQY/A94=@vger.kernel.org
X-Gm-Message-State: AB4q+uGml1p9IbfZpMv8S6Jd5EJF7zbJCyOLIMeyyp25OXzC+9aOApYZ
	O0mP5tkURPA8atp3K6P7flNcDbxOQ7x0nEe8Hm6V0L4UNwsnaHNM7+y8
X-Gm-Gg: AZFdTZe4HAffVp+NNnC5eLovGymCaYmvBsvcnU+jN4oYj4avB31WcFIqOE3u9tqmK9o
	p/VPibYahOFioE0bioAzypTRY60vzs6IxWQ9S3tdKgj6aY+W3Bp7A4eG11AdqdR80fMlQbnc7Su
	t7FcqrIAa7lqN/8eBC009g+In+r/OvFs/5Cs+WSxO48L+kzEH7JW2Ws5oGmfqkwzJMBi4Cg1nHQ
	TNq/GwyLsjBTY7IParUyc7Xmrg+m3aS3wnCO68Z0Mo/5QociRsR/Uryex392Bs7qmGegiOQ7nIr
	NCSDw3t6gAxnMi4RUFdpVUQKUwRDwHjzKTdVCRen+FGOvYhPCZrj3gmOgAUl/7NrHlAD8MOqgaY
	DvB5iNMsTXZvp/OIlliQwGKk0CwQCh+hkzLpGJfq4SJnDyVOta8GRMzHGSZXZ4/GLzuMuuqspPX
	Ajteu2sKyimqlsT6hZf2HOsQsfVtoU//AJDs9d4gMAGHt0xfgqeij+WLPpV1RWwzHzumDBoVbDN
	E/TkQWoXHjS47nVOEJ5Q+BfN6PCYSFzPkKJg0wjdn1T3iCE2Dq/JPH2xlzlriiMLoYq9D67i24t
	XUnBZvUk/lt03+X6YAOvegk9/OJGsDd1TUuhjFsgnI6GVSuWCUOyexbR90ZNQj+F9eERnv8XZQm
	JIw==
X-Received: by 2002:a05:701b:2095:20b0:1b1:251f:d732 with SMTP id a92af1059eb24-1b8ee7aa91bmr3615913c88.31.1797463269081;
        Wed, 16 Dec 2026 15:21:09 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841f8cb3sm13546702c88.15.2026.12.16.15.21.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:21:08 -0800 (PST)
Message-ID: <d35ba3cf-2f1d-478a-b367-9af30209f4e3@gmail.com>
Date: Wed, 16 Dec 2026 15:21:07 -0800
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
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261216145253.832805489@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 06:42, Greg Kroah-Hartman wrote:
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

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>

-- 
Florian
