Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957568;
	b=QY0CxinJ2E2lKfHGyol+UyrKCo6BItD61ZdaoD2CMnEjKkmCRKJq5NokGFcMuG2fiDKq
	 vVKjnpDdg+/u0BBR0768BTiTIWy95gP2D+20Tk2Wfoa/TGWYV8WACD4BmH7lo2MgWwLgm
	 Q2LeD/56xXwDuMs70f2FuD6qdzxmnP7tUv08ZyzJvjaugz9M7Yrrch8wk2G4icr8Mz95R
	 nWraLyobKrrJkqy82/qUtOkjhb2FdJF98S0XV2vsPebokfuw/DHHJjvYL3+iYL2DWalZS
	 6B8Yg8IN7ZuhGN5QEl7yjBmhb55WUS7LkVDhzqLuEDbqPIh1Lg25NNhUrhzA/ZgXvNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CXsM9zpBjwuF591ECmclrGEU5XGobMlVVfZUMI0cu4w=;
	b=MHy5xdgIuU19llFN/k8fpKpvDQTgSOjAEWpfkU7fX+UKuSGgnDuBOUF6spL7nkx45ERu
	 4NzDaamUnQABCPopdoPQPFzJguAJHTVwzFMkVSkWEOE9GLgA2jxECpVA8sX6LJ6brMZ6J
	 wpWQCS0Cm4n5oawc0AQeX1JsRWk3Vqis5j5MzxR0JeGquuSGx5s+DIKWneYiqVm2krhIE
	 hYzX+ZzPUkmns4kGedEOUlmrOlWC7HOpGrCrVFoSPsUUO5zxMvTtboqf1plIGEbV4LOgu
	 aIuPuNhC6/fu1PCIkXyw6tLUH1897qzn63/9sZg8AEiouILqt0ZPcvu44OctLrGi4Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbiAb+Di;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E64606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E64606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbiAb+Di
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso89580b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957567; x=1797562367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CXsM9zpBjwuF591ECmclrGEU5XGobMlVVfZUMI0cu4w=;
        b=FbiAb+Dig4nh2SEfc8RtJeDp0FrUNpAH557qqCekOc4J5GgWBXZuy6d0ug3SJecVDi
         G9gP5GB+GeyXT8SkC0UQFSrTjXfd2yDM3IZMEoukt0dGgK+5LE6mDf22WOoXwm7HwykQ
         fWmqYhI0z1pq7f+J6xQslesqAP9MF+J5hAl86whKnDcTmFwfhlcdDph00dVmz5gdn4xb
         kfFXYIncrM2YD6IcqUyXHvbrlMGf1ynbwmW04k0w8NXmt0Q358mt9xJzATjDeQU7xEPn
         6JU6alV4N25cIAIph10IxJc4hILLSTZxNpPIz5hIgMszk1L2GscaNGf3U7bMa1MnH+7m
         MvLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957567; x=1797562367;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CXsM9zpBjwuF591ECmclrGEU5XGobMlVVfZUMI0cu4w=;
        b=jvAINlg+culLkUFGE96jZi3swqjvAda+g4ZX+o6B7ngGmtFVb7B2hHrM1GVrGHi+x3
         O3Vjoxvl4ONJx8v/Ym5YJ3UUeYxuMPyG10Y6Zo132kNpKfaCB/9rDywSB2Xc99XFViZa
         mrfI5Kgs1NiafNzox93E+KvSQdDEAV2VxZSB1n6tXac41ASZvDjG2h2PXWEKXstxYC9I
         gWvdgbKNmxkyycpVmVelgolIY/FRryhPTLGw1jeF0XfrDlJAPR4s7YdcrtV9zBTflMwH
         4KUX2HfiVqdFYm4XDFIj5xd0SK/HGMCsZoI0FWTsRvFj54gw6nNHTkHPY/GwhFKUtKfO
         J0dQ==
X-Forwarded-Encrypted: i=1; AL+hErFUTGp2e66Ypv40VYsUfDUbiZzhDOTAjDbzofADMWf39zB+mMZVYpHm4b72gtrFJ9jrYxQC/IXpqi1X+lg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4FXX1OqIPfa8ja8te92gTL+0BFMenLqHqPiEjDWppaDwBmery
	WRugKWJ4J6JnNsXbJsW85/XaexlWRi7BF2uKhR8NRq/GMPLYmTzPV1jE
X-Gm-Gg: AZFdTZez9TaXcNSE/J5RLb+VURhczhlwTlPxc1WqNLfpCHnZ4PTo8SFpbUY0l0KqP9E
	6AzYKHlHK1bQfWiW7OIgDI0LHJrz79xYgGBd8RytM6SQXOQn9vAe1Wg7NJ4/a1jCo1zE6SE9juM
	hKP6pYmoeIVHgkScWCVDy8Cgfara57ctiEnmaHZENZ61CLDVD5Con5fLJjo4caT6ERKN9NTfTsx
	AGh6cvPpiDBMHc3fJEcktu4bB21eIC/2ZsLqNgvx4wa0y25S8BtfvDbxpKw2Fd6jTBPtoq7zObp
	oAHtx39WpE/vAYUoPEaNykwH2SBigmaQmrf3PVeRjP+fnesDlrdF/LiE+htsLI9v7xx4Pp5e7qa
	cnPVRNomrl08VvPyi3LUCYLZSl43HHpK6eMCwZB6KiEYzuFsaLnpFzmjEPToU35916qJso7Ug0H
	g7E/J1BCtqOwimujX2BbRfxSO0RGje6MiVB2vT7nJxFsVeVaHiO/VnIc/fA5BegmNmg98zuYdkz
	jJF9uIifi85EiSorNth5C30T1nZ/7QLlHtbWQHt4o+pYkddOjlSTPjpaDhrKLSXkcVW4tUe4iEp
	qEMkhoeTq1Gh7T/moYXmLPaNcT3qbA==
X-Received: by 2002:a05:6a00:138a:b0:89e:9560:fc7a with SMTP id d2e1a72fcca58-8e7c79c3cdcmr1307843b3a.29.1796957567063;
        Thu, 10 Dec 2026 18:52:47 -0800 (PST)
Received: from [10.222.0.150] ([59.20.222.201])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a2308sm535798b3a.17.2026.12.10.18.52.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:52:46 -0800 (PST)
Message-ID: <c12e02ad-8642-49e2-974b-13d4605ac02d@gmail.com>
Date: Fri, 11 Dec 2026 11:52:42 +0900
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 22:32, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Hi, Greg:

7.3.9-rc1 was built and booted successfully on my system 
without any notable regressions.

Distribution: OpenMandriva LX (Cooker)
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

[    0.000000] Linux version 7.3.9-rc1-900-myllvm+ (user1@omv-zenbook) (OpenMandriva 23.1.7-1 clang version 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/clang 38624ca5ce5105706a6c3f4a4ed39f29638117d8), OpenMandriva 23.1.7-1 LLD 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/llvm 38624ca5ce5105706a6c3f4a4ed39f29638117d8)) #1 SMP PREEMPT_DYNAMIC Fri Dec 11 11:36:03 KST 2026

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin
