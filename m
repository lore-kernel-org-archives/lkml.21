Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411515;
	b=wAldI3a6FOn/EGAUyvz4Aupaqq8WIQuvoGTtZoTh/d9PFCjA0FQPp3Ev7fO14cKNZYGU
	 kQYm09YmJxlgnPtaZrz4Ih3KbrCqguDAAQdIgBJJEVdsmavUafl3fKwYma+X8hahzJ3nR
	 f985SdOB04kneYuAwcGjAuP9p7oPh65CfRGlJYAmHsiJMicIy6GxJr81fpE3p8aTHqrZd
	 LUbgYGc6/Npo8h2ig5CJJ0DJRhEapS+jSbh3nE4cfZ1PDto8OmAO1eav9g616Ny7NPlqi
	 WSqYB3tTa7y7Povgg6wn4NnT38b+I1wlsIgspzoIMTLk+JKwgJ7bPloZtJ+MTJMrWEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KF8oz+FEC5OmZOhc15f62+SSCSQd/AZHvjcBNI//S9s=;
	b=TIsu4A++ABhBgu7vvxYBz0eRArsrw2X7fSRRbvSNxQRB16NoCZq9quu06O4ZuB1Q+7oU
	 vamHjYe8JdM1UGCYksT4gLcBR75xjd4EgRg8PyvAafxiwSBLm0/RRwtvRnPY1z5m7Jw6U
	 5ch5TEfHm2qrz+x+DMcMQos5OOvGSB0AdO12xLyZTDWA2B2xEbZZ6EFWfT0umFa7Ywaht
	 +0V19OEiH+ZQzBhznt7A5SJbnsk0QXvXXwJlBrrTZSplbGnrrGXjR3KJT/wLbW0sIuTlN
	 EAd9+eUEuR9NhIVT11O2KGA/G+XchbB/UeamVZqr1ovVuuA4/u3ya7dIqApNRCzk6XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Af+9pJAX;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE45606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE45606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Af+9pJAX
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so9681845e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796411513; x=1797016313; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KF8oz+FEC5OmZOhc15f62+SSCSQd/AZHvjcBNI//S9s=;
        b=Af+9pJAX8qZ+/exQYfOzYWtAe4qxve3ACxdA/uvbUzkrSX44bbbrXpoM+Vp93Hipji
         T0DsJSVOxPufPzeHGfeDWf3L7e55zLhnrX8BweVUAxOYUgKwEC42nxjhIOT2jOpq+S3t
         EQzyMzSP78cnq38iJXG+eqRbtIqV3EMyK9D0Nvjs2hsRWvYXrYzcCNEnCU98j4PBWnfL
         ingpBk97a+PNvY16rFV8qEagwllc86ZvYcSGEWUXriZ92/Ng9CxIjHFmDMQlSnG4PbfO
         NLQyjjj8Dc+VIvKIKTy/vnvcCC7g2At6hBSMlDhTkdmw+1ar+WCpODf7JVD3+Sxt5iHQ
         rdSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411513; x=1797016313;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KF8oz+FEC5OmZOhc15f62+SSCSQd/AZHvjcBNI//S9s=;
        b=BcoOi9vXs7kS6YRRft4/i7QNgNYouOMVItTvSt3JmQHRUrTbtGHjN3ut9epMQNs6V2
         tTK+osPUCwZiZmv/tXLfeiO52AEm4OSEjnA4MZ/ldfhaZW7OjhISvupAUHPY0Ya2fy+d
         w3ZLfHmbjosxAgnLzzTLyk/rPvavgWj7MuQL969HDbq05o7IRh2Vc5qQ0Z8bdEaDeRyP
         3goCH7tOu46b4Znxplrgaf1NsXyoxVP4XGs/To4/cIsiJo1WUgQaXZLpgK2/2qSu5YeG
         dQxoJevlhMmw6MF4iNcdxgkxIczz40doHjxWSudJ9HELNHzha2kzXJDPQNEikNSIbxas
         5DwA==
X-Forwarded-Encrypted: i=1; AL+hErElKVXtZ65gheNhZTp831U5+0t/xnXIiEJntlGczdyNm9yNE3fAdnGdUibnpynodCRNL5DoTDnMtyMEkqU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2HUrxl0irq1QuQ5cJR763B+Gk0+n9CyP/Wuld1FEq+yutVQ1v
	1WurBzcDRGL2TTBEl1qzSdDEqty994Y+wq33DYzkTvCpLmfgWzNkL90=
X-Gm-Gg: AZFdTZfNEblfm4zrVV0vIqomWzpGujAYl+nKGY5RKeE9rqH7ysRzLWe6uRgTvOwX+Wo
	ZWK84uveZGBlOPQiuR13KD6epFf6KacVAgPFFH45svpjSyNcC40S7ynIGj1ar9pGcAY0PQukyFO
	lcae1oNvaZQU499gBQ1WNKDpQSFd5GMOwBcnk0AGXzNb9SWUf6ELP63n+dLX0EQwQfNaL7/NklA
	A8/Z1GAzGySaMy2IeRpnL/6gKvbpQNeYD0f3mIyFTVj7KJLYq3NztoZg89FGKMlKF6geB/+v1cl
	af2Mug/Ti72r1kwg0C7AdtRuQ5LWRQoHsxPSjE1TFqrJKt1LsPRMegdssrkzuHQPZZHlVtpO/dK
	ALfs8Sl50HnLaMaQymyR+k8SCLQKf3swWucbIRImJCFigHf9L0UF0ByqEvKJ7XistgsuOI9RmKo
	JnqTOBfXvdb2xCKpcM39SsDojfZh92WFkyWeulDEScYE758xybI03TNMnBhi32WCBA4ZAKXuacF
	5LumVw1oJs/2NUVipqqGa8+CCs7t87+oP5csOO513gLWCEdhZ9MTwJbSWCihMFwPWzXiO5NXh2s
	L8/j3AgYPv83hZAqtTT2IOdkcvJQ2R/q5E/fhyjrCGR1UWOTkuHHudhAsrHyKycJ2cB0lhbvp56
	Xj7pN
X-Received: by 2002:a05:600c:6219:b0:4bb:d58e:eaa8 with SMTP id 5b1f17b1804b1-4bbeb6fced4mr57528045e9.1.1796411512881;
        Fri, 04 Dec 2026 11:11:52 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm184488715e9.3.2026.12.04.11.11.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:11:52 -0800 (PST)
Message-ID: <b74874e2-55a0-45a7-8e8d-9c3452c58068@googlemail.com>
Date: Fri, 4 Dec 2026 20:11:51 +0100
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100627.522266145@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 10:58 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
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
