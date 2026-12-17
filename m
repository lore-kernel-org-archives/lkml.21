Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546894;
	b=p/ZNXnsbWZRAUJ578wsJXK6vOtw+0Zw6tW5dSR6O63hLtE5IJ6nwtYsz+ET0OVLMdEbb
	 5gcbkJ1woez1h/1T6o7ILYMWbh8S5is+zpfqrZRMqCfFOIaWwtId/NQ4YDy8pM5hn8lsx
	 Mjfx6G9eOP0QhfszzOJ2+n4gZz/kBAfHMk2VdJtA35XuG5hrbDK7duzl7SVcYXWTDHzDj
	 VJM/vuC3TqydogqRoLw1WsFOpZmPgQ4DTTM8wH+XhTSUhmzLA9+061riy+rZAv/vScQmM
	 efwyJuP+JNs5LR7jWcCD+9BmgtXeoIy7tKNmagvR2D555DKUKyMwOtSdaGjcX4qWY5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZkmTAKaQUJ65N7M30B49sooWijhWSOLQJzcgqyIUuuk=;
	b=PygO3s13cPrWT3vDZJ4hww5KN6gzG55cr1YoeIZhZqhcAbaKiMXRy1/hG7+3P6KT0Exv
	 e2Al7HpNNkFzU6bKHf0+4V9eATyk6vQwsYBlikdwe9TIYL19lt2KwsKXv4Gn47HAstWlx
	 Ks4LEjfsbBDjncwQU3t/gFVFLrOihIlQikScgidrCAugcAW2IqtoF6el4DiuEAFD49gz+
	 DqgrsvPcq70NuC4l5l8Wa3s5iDWESE/XvWoeTxx4ku7H7YVuMx9jVYUgX/WwlH3Vzrfqo
	 lMWLmX+v5EisLBdDIKOipLPyPMXk3w0wxHYDnUA2bJQCjsISvy3HDXjMfB8fRFEFwQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zECuPmZs;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443E7606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443E7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zECuPmZs
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c93485068so109646085a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797546893; x=1798151693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZkmTAKaQUJ65N7M30B49sooWijhWSOLQJzcgqyIUuuk=;
        b=zECuPmZsNM91sMKLvPJOwY2Qc8xTL7lQrOMasXhsjHxqbwIspUhnHNZ6pb7gPSC1tG
         afAf/dH+BVgsDQ+Y+Wo9VJ/QGnBDZgkdxDEJcomxgJxjwyG0j2Df3lAvgN5SNdYUryea
         44r8/uGIsmrgc5Qz7j3VY+kGDiLte//Ieewv0oITmTdjgWl2Vc5LbdsvJG+bJed2Y4ko
         exsxTd7DNO2wSJ71xxWHn/aZdpBzbY+AIQuL3ahscdVbqOqKElQm4OGxavw07dXYGZS7
         A5xBj893p9F+qZsNTOU6CeQK3nMLjjxqK1xxCC1e07Kn0Yn/qZeVsloxbnWl6xPMF3a0
         wjeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546893; x=1798151693;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZkmTAKaQUJ65N7M30B49sooWijhWSOLQJzcgqyIUuuk=;
        b=mFypLUcPXCEAUfdO9+WiKLxG+fh9YtkC3d3aIRQDH/GSjMji6GEgtYgVkYv74szHML
         hEXaft+2m4pG9WbPAwvhw9dgtJQnOlVUvnRcPmBNxYtBJzKqBN0j8/DGa1qz1s2s0lOi
         7VtuaSRnhzo7ZLI5h44NXHtVgJ77/YcGAkQeeepUWNKcqRIOVhlVcfYSTn4BXyrhH5cy
         /nv1lPbRTxQXPd/6+b9fEXIgf4Ut24EJpaiWW68KlRjvRStI/EJ8aBagIApdADfmXjZT
         o6/eXSRaUrvnTHqN4OJ2+QGO1wq05uZX1RWJkuZ+RJF7BjeDBjhb27MljMYKDxo8afwb
         4U+w==
X-Forwarded-Encrypted: i=1; AL+hErGrtY5MhP0p38Mxkz5pyBLfULr5XT+f9rXlCRG6uTts5bvXSKRukDkTCzJw+/1QFIW25LG5JLhsq0Ta3Ds=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs2dG+vneknskqxuaUzEQ5E2rbdT6zPVgoqTG2Oop96GKszE3z
	ix+lPRxYVomM7Me+CK96UU66rTm0vYj1gBHaBf0oX6UNU7EQj7T3I4Em
X-Gm-Gg: AZFdTZcKmuEgfr3wuwu0GoD5s0qJ9V7Oy7XM/Rc9XpRdsmF3GUKpGez4fjFwYUyqPCQ
	Qwy647dU5pZ3nj8UClNB3glZ9BHfLM3Ei4dPWCBSoosOEMhsqZUBh0DnSUEvUHjaESYyw2tyeMb
	7Heh/o2hCt2ztqNZM1DdE13OMgSsiD28C+bO7b12PsgoPfJAGFjfpvo1H16jGt5ekad4f7GmGBi
	Tnxur69SdsfJlabtUWGR2phtayNSBLALQTLynfBhM4+ahso0mtI3MFSjESLNa5WmhRdLOlLL3Me
	OY0MdyeLZJZMMFNqiUdCEzjOpSw044IIY3kw7YrhSVW+hnK3gOWThTQ0tVA0C+7PaV9RZLKZlik
	UtkrAuhhgCTxeQN0jxbK9SxRltsYpZvhepxhAM4wAOBC/Zgmubqb4wysRgm/wDhBWSbm8KgykXu
	cLRTfcx2IqDeubGEkqXJWdPFYT7gmnz5sJUrDoC4YByegXwqtk+Vnhhqw5K5Seo/QFcR92lyBYJ
	ySnp6rGz/SFIxl7pKHWQr56wH8xDckejDNA54eOcltxyJu1QU/ZsmxlJ1bvZemOKXb6oWv1k5cu
	V/2R0pJ9JkyZ7Z6EAMDX5C+HrrEjiESbTWn/rdbIB7uaF++zpbgL6D+0AWk3e1L6EwIdgNhBT3P
	rRw==
X-Received: by 2002:a05:620a:a901:b0:947:1d0a:c8b2 with SMTP id af79cd13be357-94f11c101eemr480700185a.45.1797546893134;
        Thu, 17 Dec 2026 14:34:53 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e650327sm512769685a.24.2026.12.17.14.34.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:34:52 -0800 (PST)
Message-ID: <4411b398-cb7e-4c46-9093-a3e407a8dc18@gmail.com>
Date: Thu, 17 Dec 2026 14:34:49 -0800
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 06:35, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.10-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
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
