Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921277;
	b=fawksvrdqYuP9tcMvlq8D/oob10dbsHkIHRnwMaUUH6x+QdjW9BKvlKYhsiJbBjsnfZG
	 q4VPHn9DhGQXcsV0XEC1kQjYDRBvW/br+iszB3SNi/7KKDT9I+RQ5+c/0MbojZ3AuGFP6
	 oeODDVD+SUIVr8lUCLfCRBRnk7qjv8MCVnsjcZrUj9pY3h+S49M1jbjlV8aNB91bJ9bjV
	 yr6drEwf+ZZg8aYpkEwjVewmj9zzigW11egjDpK8N2oexHB78giReRtjXcnjrs43u4QVU
	 bkWbxFfw4NzofE3DeqyCAvIwOvI6hSCa/wNkWHfoG4kyeIO9lSquRNhuef8YgGyGS2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=m5IKlhkIbeVateqtPY8sNt38jajfQPCmsTE21NDim2Q=;
	b=lBWMvzaZ3ulAQTKQwAndzxoMIf9EVnPy5PuY8uTsHvl3iJwnapQ6Ui4J01Y5Jlnd7eHk
	 Q6cpwOYaZhluqDFmniKniO9GE3IHZBY9ylcw0whs0A+NnzKj+uvXkd7gbQ85E92c6C44R
	 goqChcdQroKnz1gJ2PxTOKui6MaZIj4G/iCg80kGytkVy1FBIXD0nvQxmqE3eUOx9N3Cb
	 mk6NuecP02UwKEYp/fMXmNryh3fJ3fz0K/YgVbI4kN5bDnH88K7coKIvsB1KwQC8zOmrE
	 msQt3+htj92OTZebXhDjOJExiK8IC9oq3/KHpIT/keyVRlKDuSYMLVe7SUUij717fsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BSX/04k1";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569AA606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 569AA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BSX/04k1
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so350993b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797921277; x=1798526077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5IKlhkIbeVateqtPY8sNt38jajfQPCmsTE21NDim2Q=;
        b=BSX/04k1EywJlJXAweKO/tVKa21UoeGI52jsfLxenicge3yxizxv8ltu09vq6M0FiQ
         6d+Q5USmjbualyGjf0MxnCoMJs1/vHwYOmvc4wWeCKU8NrxehNywxJDTiQfjjI18kfkY
         zjErjysj6jhVCquG5zMYCgJzbMzwE+YDm0tcD0GzBZ3Ic4EVkjNfA+fMLrxhjTz/w6cJ
         rM8XmNg4LzUrMrqwIThRySB+fbkR+4S2ekxmvYMH9u4ABeDolvz2LIDiOPAZh+ow7B1L
         n8W8yLTuGSkOAQy0yqWFX7TpkhSwSAD2Bh7b39+71Ng1xZXU4w55aKgrNUXfggchPJ1w
         HG+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921277; x=1798526077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5IKlhkIbeVateqtPY8sNt38jajfQPCmsTE21NDim2Q=;
        b=FmylaEL24fOeK7CA2knOpZURFCuY/HO4OjXinDBB51oajS3op5AEtz4nT28o4MItde
         Xrmm4+JuloLJmu4IoumTYIuxtoMBLhKFOUoVy7E9JfrlW8ohF9sx6683Hl9MAi9ckeom
         Ou+UxAr6DMwuxyE2Bz/oa0QK+7OUR6qGJvjhiKQXVhHuJVrV0Q6nAHnkJbrlJ7GbVTTe
         57g2yHyB/eLhXGve6k75/9RP9QTGTkuZpopdPDpk6NFGSf7yrhBwEN2JpFsw5uluithq
         IxeYqIblTY5RwxAawLkpZO4RHl0VLCjM+sry/KTosWS20sRCw9mGKndQKJ0KcnlhCADx
         XHZg==
X-Forwarded-Encrypted: i=1; AL+hErEoEoIU9+IXzcWUfPWw82lZ3JWlI+DSvv6fsTtpZ5q9b5CEzgUB76k1+er1QJrk+d2Ie7j3TBeQFZGfmlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKQhZEG2JrNIxz6dM9mUrTPMssJxLS9hQFfnZs2w/MpdC4HhQc
	4qjvgEdarjijHOIg41G6ulgNASfeSXtgPEp28IJHB6EDKrOhc7gbL2G9
X-Gm-Gg: AZFdTZfdTNaGN5QOYpDinR2zzEJ9PBiohdpBiZmyRM9J5B1hGUK+iRVjuHDf4T6fzgW
	/273cd6HgOmIFhq3r1ZnySGf9Am6gCLQ2maxA4iysk1rV3Xc2Jgbqjt7nfoTfpJzxbC2LSkWjzY
	vYfdph9aRO59iYl366uoWntrD8U1I4C7DwgZvKZQ+ly9/az4v+tVOLxsfFI/qw0J5Bd13s3r1JC
	Ufilf8M+3P00ZVgdxKdeDsgQ4VZShvFV3BQ1Jfkv9lDcTokEqAOEePZjV2MZhg6TR9+bQobHVr2
	qw8c+KM9rbIOMsAoschvlKKs3iwTLZnJYu3NN6ggiSLpvqMrA8UNENZkFEebdTWr4IvI/CgIlbD
	gUXoU6Xlho/ho0Ff4qgSpwPEIaK50h+uP4XnDgh7kvez9E955eQmNXVnbBWYZTKfn/iPdMEuZIp
	TZr6KbhVEHveY0YWSSNYHAkW9d6MQBXoGu0WEmLulMCXav5ZlPkwpJY8QXoGB091n9QF2jaB6cQ
	ldffKV/EdSWThjcOOiwJs6GNwogxNviaOqjbISsTGB11Mlvp4xLCL72xAb2I+V4NUzEw5vUJkfZ
	aFxVIursoOf040uLtGsHofcmCsclIicvYT1UXA3rJGoWTOYof+byyqeacjfD/xjOgu1p+RAt4So
	en4M+6RvwkQ==
X-Received: by 2002:a17:90b:4403:b0:3b9:c279:8b64 with SMTP id 98e67ed59e1d1-3bbbb7c79cbmr1116079a91.50.1797921276515;
        Mon, 21 Dec 2026 22:34:36 -0800 (PST)
Received: from [192.168.0.24] ([118.235.40.120])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm7325871b3a.30.2026.12.21.22.34.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:34:36 -0800 (PST)
Message-ID: <8ab77af0-0e4e-4c50-a188-d82a89eca0b2@gmail.com>
Date: Tue, 22 Dec 2026 15:34:30 +0900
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155105.993400613@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 00:48, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.11-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 

Hi, Greg:

7.3.11-rc1 was built and booted successfully on my system 
without any notable regressions.

Note that the dirty flag is due to the omv-specific kernel patches.
(in order to build with the LLVM toolchain)

Distribution: OpenMandriva LX (Cooker)
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

Tested-by: Joungmin Lee <leejm516@gmail.com>

[    0.000000] Linux version 7.3.11-rc1-myllvm-gf81e55b84457-dirty (user1@omv-zenbook) (OpenMandriva 23.1.8-2 clang version 23.1.8 (/builddir/build/BUILD/llvm-23.1.8-build/llvm-project-llvmorg-23.1.8/clang 4998b793c17ac742a8b30428c93d882c50fe7fce), OpenMandriva 23.1.8-2 LLD 23.1.8 (/builddir/build/BUILD/llvm-23.1.8-build/llvm-project-llvmorg-23.1.8/llvm 4998b793c17ac742a8b30428c93d882c50fe7fce)) #1 SMP PREEMPT_DYNAMIC Tue Dec 22 09:19:18 KST 2026


Best,
Joungmin


