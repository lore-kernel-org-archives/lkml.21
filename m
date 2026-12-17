Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469220;
	b=rWoPzmkr39yLZggbd1FilkyLHAn/k8JSJTm/zkXupsay7mDteBrOq8kygkhLzYjm/Ugd
	 jU+Bx63Xc4V4IljinTfUDabD+ZUMOalDImZ5OQTjAX8Prpl5cFgkFERp1c3/J7vm5J6Wg
	 D5KwD5hZlKoqE14PoXzrfRVVazLz3zbj8MEjWmD+sFjONV7zuGZ9vDmRZCtFvcptbDAUs
	 NFPEE2VmMgVZGPtCqeS8lDQpHHA6Gu48beLwsA2BzxTxECBB9W8+7DzurGWiCeu3Ww8uY
	 lK5GNo1eIvWndRZdOMjYWapd1fSyZA46L9stDQZWHZqKYqSSelAcSZVuWb7M4LYS00g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UALle6isivNfQ9G/L36XlTnpI6w5RtAMmwWibWA7RHM=;
	b=4GefDEHlwDry+ttGyE5IhYcn9lQub27vVCbzM5iPXLMOmeqkCDT+j7ZCuqTv0nd8C5Sr
	 bEDnCKHRD1dsczLRw/BbV7dm1i4ia7GdscVAB1kO8uoScuSJd0lZ+k4Syk9M2s+8R9VCt
	 VdHwk+a+KKeVl0LR1NWxbHKPreIzhU/x+JptvGaB9NcNJKIHKA8couRkNnv/InKOHi6O7
	 Hy+pgoIWnShvwiZOUu24EYvZQyWMHnMu/5tbMGN1T/8GPIXX2Hhb21fXvVU3BJqogGrpa
	 NpnOQh5JS7cUrSL5k+U7O4b4TyEc/ShjBHgWzl+kPhzIVTEwOKsEPILbtSWMm5dwn8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2NGuDDm;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF17606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF17606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2NGuDDm
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so328504eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797469219; x=1798074019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UALle6isivNfQ9G/L36XlTnpI6w5RtAMmwWibWA7RHM=;
        b=Z2NGuDDmdo492b/CyY4fciAAxadrPXIIMzKDGuXNbjNhr+cuRFA597ntSx3xSvYiCI
         bTK0qrb1PmPIep1gK/3w2a7ZPt4YCTjnKEiryDcqfh/GEmHwaSmnGyQdeQzGDuNAxguQ
         W/Q0YV/Ecj07+2P5CdeHk1PnRPozOJcWNqevcfiaOwY8J5auzI4hu5VE4SV68dPsbilO
         ZYWuwNCzi300rU2kp2lmFxcQHOGWanPdoRFSrpCNK/P/+dYgUclZOas+qpd9tSk/xLp/
         72cfe9Ii/TE8B9F7IgQme1RDxB0vk+tlRc+2k4x61VfGpOLmootEC04xzfYy0lxoopia
         Yukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797469219; x=1798074019;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UALle6isivNfQ9G/L36XlTnpI6w5RtAMmwWibWA7RHM=;
        b=AGAhNwDWyadtVkR/upO7fvgHCr4rwnz6sJuzkZ6LybJOiQMKE5THoc8e8ppgNA/xzP
         8rmq+mWw/QKEfg5sqOXnl0d44f9UL7qCavkGaeorlo7cW5nZE+RgX3cXmtSwXrYG2ygp
         xKLj4RKQcCPTE1wFhQV4TJ7APen13oU9OTHAZo/SP+FTfnYgUaJvGTP7gb/pzMgXXDZ/
         aTHlJsmYQPW5o2FtV07jTWNrAnE/0eVqIBii8zlfWin+CXLlrdtIOUKRKsfqY6MGRTxf
         /gPP82s+bL00ryZ88E7Fa1nm66Xv8YstchMoZfAvOUntyScPGNbJ3H1f0fVyERlja6Mt
         vuBA==
X-Forwarded-Encrypted: i=1; AL+hErEFvkvwYFuaTlLlJil8GjnHhlKFRVbixG3Agc8otlszquFC1JnjAZtDzTYgFshRfnUXc97EJnFeW8t7N9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCRsSc9NCpKqu3MxZ/HC5w/tdZSoFlwshm96RFtpxdbi7MPUN6
	fEoX78bRUmb06PTGUgiLPmmid0DZg6fZtlx/GWpAHrTdnpwxk7aP1Cgpd/lYt6Gp
X-Gm-Gg: AZFdTZf37ln7u1DrSD9hVYUvnsY05r7p+V3IPVyG+5mbqOhpfEqCFe69SNnnarOIKXl
	Fylr45K0fSgw0uiUec23D26o4s30pkxA5y7lip31F3upo3ss4NZD58VzIDm4sBZDc3oiDzesbKi
	R2fphwOo0nWHNV8qolnnWFo0/IpRkdb3fv+SxL/Z8a/PAmmpZPlvCDqepnGZdRZ01puu7Bi/UPK
	7g+/jKarkMqrgBMLJ1oz5smKQgVXCkGcPMVtt3kSwYbMNyrnuVIgO1j6bDRe8Z8ks9c1ZWhyJl7
	4XsfqxAZRylAXppwZC747ZdxjmG67/JSOcb5zPdyVHADs5AS+vypwplARRl3N7UXH69ezdjm/Mv
	NjxHjrkzRZ3cZZLwZC2dcVA7qWjyS//M4z51iJ8IDu9uVv3gA4EIpwrTlq5KJodAMXSPo4nC1ve
	8VjVGlbJ9h0+9sbA56ERqeVPnI2EHXcxZW65hbhJ36CuN1QHXny+rU40tZ1r52sYQJSDjQMVtvK
	L2JG2rWS6CMyB3B60g0m9keozteyzKNfjjVEkMio/WXDsPt7wSJrSKxYptcXGQRRdu0UOPv+tOP
	lD0utnOpnLaPU70ZYzyVAEVXyrkDH1EpsqAGRXOkncNajA0Zpx0nGVyKA3W33Mvw3Q7SXpOy06H
	CwlGSMOo=
X-Received: by 2002:a05:7301:4593:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a721ec931mr155278eec.3.1797469218363;
        Wed, 16 Dec 2026 17:00:18 -0800 (PST)
Received: from [10.222.2.168] ([59.20.222.203])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm14202743c88.8.2026.12.16.17.00.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:00:17 -0800 (PST)
Message-ID: <21c9efa9-2e55-441a-a6c9-246effe96c74@gmail.com>
Date: Thu, 17 Dec 2026 10:00:13 +0900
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
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 23:35, Greg Kroah-Hartman wrote:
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
> 
> -------------

Hi, Greg:

7.3.10-rc1 was built and booted successfully on my system 
without any notable regressions.

Distribution: Arch Linux
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

[    0.000000] Linux version 7.3.10-rc1-myllvm-g8542642e70b9 (user1@arch-zenbook) (clang version 23.1.7, LLD 23.1.7) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 08:22:57 KST 2026

Best,
Joungmin
