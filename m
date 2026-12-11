Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013173;
	b=zirvSAQmYQvU1bFU9NFSdFqHXiny839UVLo3XypdxyaHV15wZx9HIAZrV+nZVHpr+l4w
	 xo+27hdPwlVWQTHSKcgg76EJo5uqX1H+SfBZFM6vd2sgMu8qkT00xvvAxhoFvY4BqVVU9
	 2Ygx2sfbHAguy64+/V1hTvCXCXW4XjEAlNJnWQn93a+iXVvqn4ZR9Nkvru1O45qxcVIdE
	 zllJU/BXx+VxbOXb7+bD/Vqd5lo5qPR2ARddCx8sGxUcx+DoPZd2me6bgYSYJx3NmtFa/
	 rnmmWFwnEQjcRr0BEqyoY1WBFzUt8cVOI60HGXRJxPxzgxGMF/UM/u///gZ0VbZjNTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Pkl+3Pa9Q4kmyjyGwxkRrNl7zicetxAtRFjttpfUnOU=;
	b=YeR1mo8gybbw5VsmNLWL5Ch4i+8TV/JC4/+M2PNLRbkbIiKMFWkBIfkVvoYTXzC0YQE/
	 rPYHP6ogNnyaCsEg+aBv0Bhusiy9wSqobrbMu482A42goBxx+ao1wzWHuIFVOh5VKxzHx
	 QEzQqGpkMzJit498vio9Bsxm6vzzFvD57aoQatPjyXei73/bBlo9VfKEnT4U4Gs7JRKHc
	 WXIyNfgwDDYovwq3MNHa32OKo9PF3py5Z1POQoG1dXxj7Qy4wdgqGwMlFbC2mHv288WSz
	 FivAz01QgO06wXlobkqTBPa05ydv38pTzYE/BcMoHUqZC6vy345rB/CNcmXpjSAsEkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0xvVN2m;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6BB606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0xvVN2m
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55e31e33b00so9511781cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013171; x=1797617971; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pkl+3Pa9Q4kmyjyGwxkRrNl7zicetxAtRFjttpfUnOU=;
        b=z0xvVN2mO7IZjUPtZA8ZXYoCVjb7peNq1SeIt0Vp4IGFQZJio4r6WpSMcM/h4CDz/X
         kz+OoldxQCILadAyS7DN7u0ZVNZldQ2Pu6KQCEAN7N9jbH/DCV7L2rlxUVMePuxWIQ4y
         CRY7enQqcmy7AlJ84iRCXudjObXqkQswjngcuTd4yhWxsijpEy9TPi+LGdnhEMcjE+P6
         +fFMvlrYcR3Ads3DZhId+sBqezT+SuIuWQcDHvaQCAwYe+qrqDT0MRgobSyfUCKnUNEz
         Pjghd60T9aHZU/QCA0GVkeC4yNLjWYCgFQaRLbSGHG4H7iKkyKADBTtM9vB90ZlnxSuH
         kmTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013171; x=1797617971;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pkl+3Pa9Q4kmyjyGwxkRrNl7zicetxAtRFjttpfUnOU=;
        b=uJ4DynYyKIjCbv321cQd8djt33HJsTzBkktgdLovUzUNAsasiJ2cf7/ZSDKMnLdcYu
         2nxss63OVNDYsmifu0tygs3wAdF0q8NynhhzvzU2HqfaTBBcndAR1dno5Ka9TrpyJ0Ft
         xSYYapFR1KNRDElgcfQmdM234IvuVFun9N4J1nXvmID2eeRx7iNsfFii/fWciaqcPT5Z
         QOeXUNgAXiJrlwtQ7uN634b0bkCVraVYEJ59z5IYJ7JY/GcNc56mcD9cq4C0VhRa/BN2
         iN9qUf55f91B7AEpmOb6JucZxVutm2M3xrYhOw38LywinXcmyc1xqtqXj5HXiWcPYYaq
         QZOA==
X-Forwarded-Encrypted: i=1; AL+hErGhaYJ1AELcX+LrT3V+g+dMjro7E6vLj+Q+OfBmFtHQeURf0HIzchDncaznonqWzNsKwm9toWfSL5mVVTQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DGmv7MeZMxmgjxnqlPkGdNgNY+GxrFoa6LlRYPrsMuE9k9SyG
	O1AzxHqeYNTw+LqyoKgWaxln2RARjfP3xjkOC307cYOoDTWoEZ4neT0p
X-Gm-Gg: AZFdTZflClZekjHn2rVNlNrhv0hPsuX8y8Fs3U4JgvdFgn+OeRdYBdwvUV51SzwMgt3
	eP3kgzIfgNvI+NhiegaF0/phj2BFOPqqw3z1ysCL1uKIPfxcqUUlEtj4Rv8C8pO8kFpje1Oqop9
	bJ/7NKcSD7JAUnOXbaZYmuMALRp/YZSnso+Gc/cNPjyu/4p04VPimm/sVxeJY6a8UrKmIKLalXT
	Z5bnEwA59x7F4SMhoDoUoY/FoRaTMsro+b7GhDay8//RUS+r71igE7375U5sfwmJmma4/KstlO6
	07jWMriYpt4dC4JkWypVXY1BFnTJbX2AqvOQtMFfil0IOOIjDYY/CdPkIG2bgu3vjdEtC71hoVJ
	HgNBef3Wl4FhdBmcJeOrG8CDgFcVhCD826eoD5ZvdYk4GFL7xqFlltAE/SBz4OivOCE13Xx1ziP
	R3HbIBHV+UIZbGMq8RkwUOsrT0C99ehog8PczSOFU3H/r6eMxzuF9sKoaYC8ThUGDGTdCf/RUDU
	MYg6UidY+r3xTiC47sZmCrlaOvOPdFJCp7qzGegFyu0pbA9NtunlVcYGATT6BKFWMzIxO+Hi6qc
	l3yn8W7QqsP9T0YDZXgWQXzvcwKZNJPWAVsNNngDytUMflstyabnz9Am
X-Received: by 2002:a05:622a:1ba4:b0:55b:b0a2:248b with SMTP id d75a77b69052e-55e99117b66mr65559511cf.34.1797013171338;
        Fri, 11 Dec 2026 10:19:31 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ee5613sm26926386d6.30.2026.12.11.10.19.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:19:30 -0800 (PST)
Message-ID: <6e4c0e15-ebcf-4310-be18-22e23dd573c0@gmail.com>
Date: Fri, 11 Dec 2026 10:19:27 -0800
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
Subject: Re: [PATCH 6.1 000/436] 6.1.195-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105151.464985274@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105151.464985274@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:05, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 436 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.195-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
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
