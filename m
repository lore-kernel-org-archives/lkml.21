Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033381;
	b=V/kKpJzn9mbI5anx93cd1Z/fJcJj05KQVcFxyRth74wYJZuyCUBBRZr2F8Dk4m+o6jYA
	 GksvRTrAafBI22ChPKDTexCNRjyCui4Be1lG1zovhbLlauJTXo3E3eR2EexCkIzBgXriL
	 JPi4NEwSb5kr9Etx1//3Albwhel61inpK4sIULM1/2Pg4T0fhOKpWMj8aIDjGG79afUhZ
	 0O0RO4ESPZFv2l1s4Yu6fp/IM/5VYIaact3SkgvZZVdi1v5ymvXbecJaYxVSxTOm1BPG6
	 X6+J6KwtoxlQMPl4gbO5Sy8N422QSTJRFIusNuNXNbRQX4b8YIE3JFXFJiGf48tf6mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Frx2PT4lwsfN92ZsNPmWuS75NO5hZpIAaNf0ZlucLmw=;
	b=q0yQAIWO35m/GWOYMgf5s4Tkxdl4J4gYnNyX8+q3K2Zb7hrigR1J7K21YQeaJFuaxnD1
	 Wt1ei3A7WbM7ywYflydP5yHwj+8+EOorOYbkw0XRmXP5PhQgaQEpEQC3aGtR4wZ4nfeeI
	 3rq0fFHUvTxBFZCNJ4Cfw9Iqzit/sS5Bbv336DWt4ZLQM/fGFlnnN4GpN6gPKKIjpNW0o
	 xGZjvtJH8Nmx/pRmGQx2Y7cD+ZbwmqajjiY8NwcD6VTaS4auQFDDbEBvAXIka9KXCE+qm
	 hlQ4LziU87Kbk/MWFEN28Sg7560AR/PAJWpoUFicLfkPgE1/EZ2s168GAoZdTgUQjAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AI1qnSxD;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737CF606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737CF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AI1qnSxD
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f02f04a426so13007925ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797033381; x=1797638181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Frx2PT4lwsfN92ZsNPmWuS75NO5hZpIAaNf0ZlucLmw=;
        b=AI1qnSxD7rGJjHuGRwJepTHxkNyz0aoVow3oeIHbYZe9I9r+MeZByXwIp62ainhJX3
         btjkG3jdjGO1Mhj2yzbdEKc2AtBB3bl71JQaGdklGcq5YEhB54r62XheOvC1/gEd0kHj
         UehxPXElpTaSCFDSJnDyNgpdbHTVoGDhc4G/fLmN84qUzgVjVJu56LB+V0sMIYe0BEjg
         B+TI1QpexlB5cETBYNGl8kYaZAq+WkN736G9Y5IeReOf3qkipE0P+NLKe4voLxxQoLj+
         eJySTUELit0IYnM2+Ow+lhFdlu88fM5rLuT5Lq603+7kd3TFnuenuKggPu706R8sn+1f
         L0LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033381; x=1797638181;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Frx2PT4lwsfN92ZsNPmWuS75NO5hZpIAaNf0ZlucLmw=;
        b=y21YV99ETSFVva3gMA+l2M/4UuRoljhU0ZgE8UX9jwt0HlGjuv/0Rr55EBAihj++JV
         aSRvEa7amXb+g1/bw+/CZg24ZbLrEMOXulH0eENLqnOXTO4Fs0D2LmpCOF2V7rQdooc5
         2s/TpKs6lonpPPFuRU3NIx0acVARa3wdyYX+nIVsYlH715h8//lmSvbbAO7liZjMo1Fj
         pPMLK64GdWWkHtvhJ30KelqwNW6g6WkKy1KA8SbDtUp2akNHrZhiPJY0pkUB8W2m7vF+
         GKW3udd+MbYbSXkn1nBPE4oNDwlDYxkMZ1x+ytlFrTj2qP6ExiXYeC02FT/aoGAiunVE
         t4lA==
X-Forwarded-Encrypted: i=1; AL+hErH7Q1c/R7UOMxnjah0c+fQP+66KA0Lm0h5iH0FjMIBaFdXuktESBD2RA+x/12HsKKoKOLdpI3ZajskjSLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFx/HNQ/mYpTd6GzDvXVmjMUbnv2hX3gEiNbqGYAbWTtlKdD9/s
	IvumNVBrUB8YsmKbBgyLHW6cpcdNEsmn1PeH56yo6je2jOIUBQ3eQ1iK
X-Gm-Gg: AZFdTZdbPPPLAvf7R71vGgFApSiQ+nMLz4XaZadO6et4/JVRkVdCKNVk64AFuLpVKPN
	fwH6QqqDgs6wr7/9VQnb1KoOsAGd9rJFDcZqdOK8TtEHpyTZDyPTUN3ZwUqgELT7RckvN5KrGy5
	s8nlkwmH425BbtFX1qCGn9UC/X8aVuq/wIiKJ7xrX9nwgTT/s70+aoTETAiS/tVBC1vE2b3/4CS
	xf/kC8RWlLDt4dK+VggN9VJ5tAxAhVNf/5XXp2FzMUMVfC0nl9bMAaNkDt5x6xVU6od+TYhy4Xq
	bTIXlgcxZPSMaM9xHVFOHvKFeLBQWoWNcv2hcMPmxL7TPOFL23CvjgLVVJiPf/oh6Vy/ziff4Mm
	6CaDN/TmXEhAtjQw6NB4VJlZfNU9Wr+24o6Vzph+kbGIP3ZiAa7snZduvWL7gpHDtvKw2vjkbER
	X/3mpe9wG1xTjLz8hOMffAswCLi+P2ARJjUeSpdoBepM2C9P90xTWB5NdtXZgc58CU1bbKu6IMt
	/JQYnxasngXh/JIquW0pEXwR3vYVz6vNbS3mnQku4dq0sj8763bjHnarEEB6P3X6GnUhxMgUOCK
	Rzn3x6rLFXJQVy7v+vRKuzziiVsTa6D9bw==
X-Received: by 2002:a17:903:985:b0:2f0:313b:3fa0 with SMTP id d9443c01a7336-2f49f55aa3amr1721585ad.45.1797033380685;
        Fri, 11 Dec 2026 15:56:20 -0800 (PST)
Received: from [192.168.100.6] ([121.144.254.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d803c4bsm28712525ad.0.2026.12.11.15.56.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 15:56:20 -0800 (PST)
Message-ID: <2ff44638-5d32-45d9-b981-cf9d2fac6197@gmail.com>
Date: Sat, 12 Dec 2026 08:56:15 +0900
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 20:06, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h


Hi, Greg:

6.18.68-rc2 successfully built and booted in my system without
notable dmesg regressions. However, an unexpected EFI stub warning 
appears from GRUB, which is not observed in 7.3.9-rc1.

EFI stub: WARNING: Failed to measure data for event 1: 0x000000000000000b

[    0.000000] Linux version 6.18.68-rc2-myllvm+ (user1@omv-zenbook) (OpenMandriva 23.1.7-1 clang version 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/clang 38624ca5ce5105706a6c3f4a4ed39f29638117d8), OpenMandriva 23.1.7-1 LLD 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/llvm 38624ca5ce5105706a6c3f4a4ed39f29638117d8)) #1 SMP PREEMPT_DYNAMIC Sat Dec 12 01:46:13 KST 2026
[    0.000000] Command line: BOOT_IMAGE=/vmlinuz-6.18.68-rc2-myllvm+ root=UUID=52b2b584-3bd2-46a3-8459-cb0cec71ef2c ro quiet splash logo.nologo audit=0 rd.timeout=120 dm_mod.use_blk_mq=1 rd.systemd.show_status=0 systemd.show_status=0

Distribution: OpenMandriva Lx (Cooker)
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin

