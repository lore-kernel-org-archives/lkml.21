Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022815;
	b=4/qPDkGZ7023FfRKDmY4FolbfgSHQEFZmdBErurPeTPyKZ2FNIltnjM3OKOLM79+M0lU
	 Ys8t/eBk9pEHbASNvu7TT3Akl/UUqb/na8J3eMhny+uMtxxRUgyE47mdXBWF5LXa7Hsso
	 GkaZpD4tKbgX3l1qdPLzcqtdc0Gw71WcGeGHCGIf8zcCyUuxwGX/TYQvCzhBi9Qhbnm2C
	 A9Ah8O1j02x0XUghCpleaZoO4V/fdRSZFXKFEy0cvaoJWNdrttVL1tXfbsM6KnrsZpNpW
	 Cz4E4d1fhthl94jhb+mNnWbiRQgNLtFj3kVjCpGG1AEKu6GE3HQYdljUGmm4k2pEWvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
	b=UB6m7c7VyanKvExg9WZnzs7uv7sdSf//62hjstQ289RaPVCOS0naNTNBoi2+SKrya//3
	 wLPebGYuwnrD5LsyjSvdzRVF+M0/+mFROR2wT7w78STWgnZSejH7qe47oNb+Dr75BBgOm
	 lK9JoBixTKj8P2raL7yOhHkkn3N7gva82hNuAttZDe7etUOV/VZmsM60cTuI6hkf+35iw
	 Vtw3syiiYH02Nlo0Xlv13ybbagtcbMmw5v1T/mYGOKB4r5OiJn/A7zIdiDT3j1sXWygFZ
	 2mqQrfEIwPuqZ4q8EQGiOvhyZfHJq3tK8UIKnTCfZvLtIqJmaruGiQCyTFh5+s/otAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mr1ZTbZU;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC87606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC87606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mr1ZTbZU
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55d2d380f6aso11897061cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022814; x=1797627614; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
        b=mr1ZTbZUzuTyyd8M+C0+t4I71y2TqaRY2yhs+a6HmCEunsOOyry7Sdc0vX2DiXi9Q1
         qJ/w01UDX7JknuTcDakFWpY+3qu5VpC9UbpF1uBgwU3Oy99MoKiHCI+F6HFWxD0JoCdl
         tYv0EHBC7b2c2KWNyr8ue5JZYu7QQehZ/ac2rDGU454IKK9xtsm0OGnPUUgrEMIIc4rE
         PSJgMDNY6dsgJJ2Wn/DxIgiqqpkSJzxeDjCc+D9NbuOMDvOQ0KcBHm6Cq3JI+zwqENUv
         f21mCncqDApKdPFVHN2t12nVSrXlncYaDh4yK6N58LYEXtQUh9j0pc4wsk4aCpsY4R15
         /vuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022814; x=1797627614;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
        b=F+jXi+szLKA7OZOEi83P2BthwhnAFK73YyuUFJUjGG8n988EO7myoVKR+fkpdac2U1
         +uHdEbtKt/oQu5bb3tWPFQOCM/mckuRBviWnmmoPLkYjpMgLRE/ckbaoaN5wXlALlFcG
         vDq1ytX09gqcdjbJyirO9z82ZNxwD8IB2Z7Gx+yc/uc6ILI8sktvdG/TEzmGJgIA9Dlr
         nKR6IYCOPkkJNbHuo37T/KLBXjY+r9CE3xtn+s+/fZVEmvrz9OryzP+eQzQyUaxqMzIA
         zA4pd98ijvDDPa0/BIGqEA/2GSrXcyVdMBLiNEPEN3U/rdnXBgV6wSgNcbbqccMFlcOL
         SE7w==
X-Forwarded-Encrypted: i=1; AL+hErGOdAmDbwTU8WUkJV4c5zLxmDANpSi76FYt8IIvngaFhNHfxa4fXMIMAoDvjjYf1I71By75Ty/71myG/yc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BPXLB/4h0VfsItrPMVMF+nHZT+WOhBGO/QrHhZ6OjlH2c9zPK
	sf3pBHevFbRdv6EiYlU2g8tKAkkyDSnb6M6iWef9ncxvKCcubSNnAEmT
X-Gm-Gg: AZFdTZeHr+7W3vG/WXqE6uRUpJXKigfvvrr1mhi/hjZd1TuX3Bt6mQrNEoKNpXvFowU
	ix/iGFp0UDAUqhaHGDeNJZV/8+gfDL5J5Lgk9B9Lxm6YhhL8L7Ug/AnG8adpqxuegVULfz3s4BL
	jdE/gtZSIkkOTXHA1JqD+zNarNBcAPlCDneHWrWrfSz74f6Q+eTrKdX+OhNJHg9gxrTWzL35qfv
	2/0zf7VikZqxMZwKMiBSSFDoHagvoJVy2a6l7h0gPMDbzYLvHMF+bHWu3CLiHsowap5vB2DorEL
	nOiJHzLf0Nziixok9dC4qSsFvo6LkxtiUyvL1kqXEcV4JreZ2eC+0vCE8S+G8mLqnFI1usX3tuP
	U2LklY+LwReeaU6ymbRn0PYuYe8OaK9KIsRPvSxG5y4coPc/5nmAunOrshPwZFXDKqcANkCRrRw
	VTBA26ioOHrixQYSQigNrdpoeIAXO9ymSEdFAwzab6ZLiqon6IYZ/PO55vFnhMj2hzVNLAV7YjO
	Ehz5loyjk2I2/YYNt9h03rt7epCzlwvOVm8a3ocaTXbO8as//upDTu8auTqo70MBsn1N15XJqHp
	wxwCy6WJeaEE7CjlmxmgEqa9XCRq8fT3eJfB8f9azIwexG5qphUj5i+j
X-Received: by 2002:a05:622a:507:b0:536:7bde:d29e with SMTP id d75a77b69052e-55e99114d0emr66487941cf.35.1797022813532;
        Fri, 11 Dec 2026 13:00:13 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a776d2esm24639461cf.20.2026.12.11.13.00.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:00:12 -0800 (PST)
Message-ID: <470b11b2-539f-47af-bdd4-6a7b770f55c7@gmail.com>
Date: Fri, 11 Dec 2026 13:00:09 -0800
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
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105158.476393655@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:05, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 497 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.165-rc2.gz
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
