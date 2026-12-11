Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011143;
	b=MVNUO1uvPu9O3PGCx7DJRGJKYX3G4OO1R2LVOs6mAEJK79hwoCsI1AH6pxhFRacn6pdw
	 ENqV0ExoQsWjb3tFeHaRykqJB9n8o5aXLZFg/GVpLCavcqjWceQnDvML6dlazLD66kjY7
	 1jkim1D8M7tErnqvdhJaf3YKE1R9UZMN5rRmN/O5CuEQzDJw/fP6hQOGpdZwihcR+WUj8
	 0018Rpj8d02b8zYGZVEJ2nTHNJhcUm6/bbfB+7UPKgjQk/Rvfulxzcub8KzDVuRt4Fwiz
	 R3AfcrrFa8zyTGEfHvYv2ByZDZbJvEqs/povva7VnuaW5NrNp9MSd6Zh7+QTR4HPSaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1phkJDGbr7rgyWmIRgmluPnLa6st5FvA9Li6ExjJx7E=;
	b=SIfXhZ9R2B8li4J3uITLF5YaMQVBCh126h3amCMpK6G8kyahFftNZyc6ZYCm1HetyUFZ
	 CFTv3fswLc9wCfSX3RPUXuNUSBhzCHoGut34CHJHqJIHeopTH0ehQyYlXlKnOkYOYzJHm
	 oBTodIczdF6E4YcwLN0hR36SKll9ypSvTgc6xx5Ra/G59YTjnkz/bcEKsRHEIbVTp/6hJ
	 Ky13RD65DZiHDBi3fTVV/5Yci3V3PCVe+ZFOoIwLkWpxnwlFukFnvWtJbBUepbjTRJtpt
	 XiNFwvhu3L8OwzLrxB44Wm4UqbDSsFxfvhfI9UXOq6daFs0wxCBhzTEtoP+JreGacLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=r75XZdwD;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058E7606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 058E7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=r75XZdwD
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so11733615e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797011141; x=1797615941; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1phkJDGbr7rgyWmIRgmluPnLa6st5FvA9Li6ExjJx7E=;
        b=r75XZdwDpnLWQ98131vvIwymtcbl4kICggfYHdFrNbD3zmtftcXdQLH974fDGTx9qM
         6N4vfRDVko6/NjQYUA38OHSVNgbD/vb7zYBLjP0FVUIfiIJacOfDylDEK4a+n+gaGE4k
         bx1EBa9nqVf9RcsVzaXMbfmvSAIsowhkKcYhtyYQWkgQotKlnpj7at0Yt245VufwLFy3
         I4u/hbuedDGTNgCEMS0SGzwNEL3iyyIj+CP6eZsCE+uGwazqq7C2vPoD8nXtsbaHXJN5
         UUpR2esAaLm/D5O8E4zgmHvM6rWPHa7lW1haRHzKqf4i8lmBAy+CKaNWJLIFZ6aahsQb
         eEFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011141; x=1797615941;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1phkJDGbr7rgyWmIRgmluPnLa6st5FvA9Li6ExjJx7E=;
        b=nc35agVo/e+8PvF+FidBa5/q1qjBHRvOXAq9gDD6t6SoK+8iD+qB+B3Q3TDPVM51FA
         GRUAP2ws0Nx4y70xaOay8RmdjSDVuNOCtSce0/uP2yFC1F9eGt3pq3PTIzdjRhv5Gxv1
         iavm7J1TRdvlfsDRzzqNjQAkdH8KOVeoDHjIjqa+qSOS6qWG7R6UrvOKWNuqm+YjoZEn
         qTWZzcR4PJ/XMtxbI9ma9IpAqC6pa2uH6ISpKVIznoVID7HBB1Wlqy3JpXug150lBx26
         OeTDHzHOz7d1SenyZxPERAmEKJCnAloFODch3SFV07JuqQF2sSLsakC3uZL8CRF436D/
         azCQ==
X-Forwarded-Encrypted: i=1; AL+hErEmlo2DHTi0B8JYrF0PAnGQb10cpwwDIEmUPgDhz2COPYrkq8Wiuje50YXlZKF2AOlj/CmO+do8XKmpdoE=@vger.kernel.org
X-Gm-Message-State: APuU4Z92TeTxsjQoUq3RQHf+O3oSRmaQB2sWwQIVYvvj4lgEXq7fqHFb
	Qe/eP3sEBTr3CSQM1N1gb7naSvKIdDfDnxqodDa1j5yob3fXT3rIbNs=
X-Gm-Gg: AZFdTZdGidyL4COo9TWYVOcfa88+ykvLkczgHNcJzaFk9zqkMwE0rJQyu5WTn6oS4uu
	7rxhuk7d+gnVuO2awHVwgLCkUlWGvgDd9riprWDuvziznHm0iUhkR66MrMeY/VmrvEfGYZJVNxT
	Px6BBNBJHrE/nXaNrXy1BiNIMiC3u5PXJl5ZwgB2bU+Ql0WadBE2UColvH5C9eVjagOoY93be1+
	7sYfoy+c+VQfoFlPSDy5PpX9UPSGGBp8QaC9iWl1EQ7wE+n5TSX5qlTgcI27YXv8GF1yBYK69Kc
	uQ0ydyGOA0NjWUqj+yCRuvlgOl9iT9opYOF/Y1HNEzV22o45KbZEqB+gpLmuynmf7e9anD4nL37
	2vTG2JxirHaBbWnaUrHRoqSg+l39m7Fmp4QJjysf0yTeGPgiht8eADFw6uki8aeIrsT/6Y9j394
	+2PWaWRuD0BEuPVgZ0X+A0kjuBMkCmqmtNXiEyVDsE9o7ckAglS12jIhrN/To1Efhcx1JpPBTwo
	QHw7m6/tyQ41iUlAQG8USnCyZJ/xGBR0UyhnAZXH81ZNkcdJaW3UgiG6fY0YxNHWHe18Qfb8ze9
	OsBpx015rDhv6UMg/7cLyHsdnvbLoDHsZ33vs9Wl5SQHnA4QbjFm7B+IMIQN2sS3jpYzapdOLit
	0ynul
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bc27a3f11emr70352365e9.28.1797011141327;
        Fri, 11 Dec 2026 09:45:41 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0e290sm49055845e9.0.2026.12.11.09.45.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:45:41 -0800 (PST)
Message-ID: <77824114-bc0e-4116-9eb3-87e97ab45c4e@googlemail.com>
Date: Fri, 11 Dec 2026 18:45:40 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.1 000/436] 6.1.195-rc2 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105151.464985274@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261211105151.464985274@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 11.12.2026 um 12:05 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 436 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
