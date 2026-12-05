Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489048;
	b=1J3zRYGt/dAv93IS9ZRkXhI7hDITPSjkTCeeDRQclxwYpZi1l5/EAs/QxHSThaTX74k8
	 /hsyD1ygQiYV2kj+R0Ki0RV+jcW/7O9+VGxq4tRLHdoJOOE16K+/KUrv1XhuBxi+2exRw
	 zrxd3ckFVn8/ZqVbfnyvrcRCgNxW26zvogL5QWTE/w4oFsO1Rcd1Uaj+2h+z35Bb2S3TJ
	 BsEh8eZGU8Dhsa6scValdwx1OLvDeDLIigXJG8d4pwfNszt+9d2RvsrDij2rue3v8+m2G
	 a3Lcc290wKuYesCu4HlhflPcFzy8qYVQmMWBHgg7prUzqzNdnCWydjQFuwfeXOo3IQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r7PcTm/dWdSBBwz65JWelXHowm//xd12EK+KaYLTEHM=;
	b=nMu35yYDhP2iwtamv3IIuzA8DmcPuGoKACyN/avOW//iLYtTXg+LlrNbgK43KdeORmam
	 BtXp0HgQSNKIy4texXrLy7zeJDeLiFCAhNQztxClf2JAAxTAaV3gfkBaRaAgHqwTRIcn+
	 5wcWVqN5zYnyUWao2Sorp/+FEUHrVkE0JMCa5/JUsSQvjeCybb5pWtxq1jAaXitNagI5S
	 C2QlZxnTxnpWPJWAmn/hr5dvUao5N3aCRwC3AuWcu6wDoFJ5ScHKoFuKDcfTSYnbhljmk
	 LxoBieivOz1f3y5vQWlQfLp9AyRZjPW6mnH5C58VkFhAJNKiPK0n8sMcZsiLyExvfSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=atxIOuQP;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D040606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 16:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D040606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=atxIOuQP
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-53dda625f63so1299440b6e.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 08:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796489046; x=1797093846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7PcTm/dWdSBBwz65JWelXHowm//xd12EK+KaYLTEHM=;
        b=atxIOuQPi6s0KTiVtQaPZ8eMrwzffme6yTlNi6EpwBTFSFVEtSlPNuzpgVllJEGgc3
         w0RGOYdMK3lXJzl3N3pNq3LCWD9KyxnK8oFfon5iFkPdKdT9+oy7agiZOMf+18LMIVLe
         jtz8MlZaDS1D1ut8VnEv+tzczmgEGDF94fhx0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489046; x=1797093846;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r7PcTm/dWdSBBwz65JWelXHowm//xd12EK+KaYLTEHM=;
        b=JTn39zGVcqC/jLeP6PSCKIytxkGUiYIEy4W3c6ZclulG5pjYE2VMox76Q1vss4XkE+
         zxDDT/dcwx8UQICGY8Q8sQHM+gX3h5pc/K9EjEQwkAlweKHFeerHMMhrcdi/CMU1/5EW
         smyfCiirbbsYRFna0VVaxy1GgtDB+CJqM32h98XVT/gHLDpSLLXMzDFVwOc9vw1RjkQo
         ATPCK2QBprQ75h8ViD1AAobn3UDSR/eq94DWde1puKn1lKBAetXu3c9uN6CspOhTp1ML
         pPJnjfudKC/erSCaF3L59oJ2KG5koY6/LS006Z9/T9VgN1Muata+SMCft7qH3zaSRrGT
         k6tw==
X-Forwarded-Encrypted: i=1; AL+hErFT7qxNoHgG3HBLPSCUO/tF/2Wg+Hb/uiNFOE/NiCIYO43DxDldjzz5jhfUUfPA88fy/02wa0hDwKbCizk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IqnCl96LVO0orbxS6PTF4WwQBhlczrYSYqi0JiCYaIIjBfF3Y
	i1sHB89whihoJDg+lqV5Qv6auXwB6vfbjFuSqLp3jY4QcMno51004+7zhahh9lmPgTk=
X-Gm-Gg: AZFdTZeJg39WY33Dnfs4oUunasVdW4QgSf6r8NHLVOgiikRldy0MUqltmU5JcXhXJbd
	gkHlA5XEnFyxeHQtQ+tdj7SOIwo6PxgIAjge3hU0roQTGNf7plyYWqY4JpcImFjbShN/ifoQPfl
	U353NZ6fZqoNJ6A09FeuXnSZfb0mZnZR5D27yvDEtr/gX+fMinxIEol9tzsuIXq6yAVVD5/eBGX
	E0GeXK/gkbgScOa/9RQ1LW98K0pgUV9/3KzUIny+cQHL1Q19uAsyRIXEXLLmrriDctHxTkauz+T
	50NXwtAnsfEoI+goZzgGBwaX6rSTMAsho9NPpzzdZGkpZzu6QU0BP9Dzpj3G/wqajjUUMqNl0cp
	VvGNKV7YzydfQOPkQI1pjqyX+tVO1Vw8djQOTrk1ho7fLndptyn+ivpeSZUeVkDI+0LqPtHbEPh
	dnGL08Dc03AlfvIjVZbOYwXkCZAgbdnhCLsyTmR133ccHEg/+A8Wfy48uzdKmWXnq5CwzVgEWFk
	LR1J2sf+zTWdxYmckjy6GkneJvmOHDYZRW5xl+mVLvmId0Sd8ELU+bNUEpoptw32Z+xHEZjTZdh
	Z2B7/G3lJlcOs3EDMAgLyC4yYRyqmx4+AzZfywU=
X-Received: by 2002:a05:6808:4f67:b0:525:184c:7952 with SMTP id 5614622812f47-57f20791140mr5254283b6e.16.1796489046093;
        Sat, 05 Dec 2026 08:44:06 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f758f48sm3855549b6e.17.2026.12.05.08.44.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:44:05 -0800 (PST)
Message-ID: <19478e98-caac-4ad3-80a7-f625967224b8@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:44:01 -0700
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
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:50, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:56 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.164-rc1.gz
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
