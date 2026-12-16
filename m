Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463087;
	b=jvGPPB1r3NABJ7+mgr3ZCcqzctWwwyAjWV+CMr2+w47WH62H5y9sd/j3M38miIr4Qi9f
	 pOa+D72VtdqQmnYI36NvIC8KulZLZDljaeuFBBN0fLp0PoYJ/wXUuTP4dOabzU1oniGgT
	 Sx8qgvFrpNZDd+v2kkmsiHDb9WgmoLL4Lk/U2dfRpR753hEwiCt2Ol8++RLqf4i2fxYWO
	 FJK9++NZEwVhPxZx7pIUQBcOsw1Z6xEp+mX1oEN8JX1nNRq8pync9rQsdvHD/kdhBHipi
	 Y1gcTxy2Txi+U+fym7HWPB9SkcmlNZkDHuDlFX7OgMAclt0+Y+505/4eOJxBllAKhOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S18EUWedNz3e2+j20wplupWu2smMThhG9GtfueohUBk=;
	b=NW1NPME277F27nbpQsYi/tJ9+8xAyiEptqdXjS/RbuZeq9eY/HHGtvXh6dBunt2oeVcD
	 1WbRRezw4FMLWSLnpFbznTohlSHGHZaKlX1wJr9lXy8V86GXdcU9lkVzCL829Qd8xv147
	 ffZy0jGCX6zU4Reruqty5lS0BtS1hzn1q5S1AXTGtCvC+ukMqXkMP2LLUMh/Ch7jnpTrj
	 hRTRMD1m+iRe/KPUaKDR+9rHfgQ++0Ye5r2ybe/Eh9OO8m2ppgaBdw9P6L+ft3uSJxHp+
	 IGRoO+xZZeLXpp6blDWq5cvB3j7wHYFE02DGK8eoYoQmyZBDBAX00kQM6Xl2Arfjr0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=EBYHVFvs;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0B1606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0B1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=EBYHVFvs
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so124357b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463085; x=1798067885; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S18EUWedNz3e2+j20wplupWu2smMThhG9GtfueohUBk=;
        b=EBYHVFvs2+nbiJu/qWAir2Mc/rY4xIapTPPC4cpHzu8pDnLD+/vR7oyWGv7Dy382dk
         3YQuHK5ftGtXB6UMsraBw7ahG/1XTv+CVX4M02ErbMsbumsZ88rgBnCIbg8mM9fPFguo
         /+hA2bg5hAtlCmaQN32E1i1W3t7rhvBOHIYPg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463085; x=1798067885;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S18EUWedNz3e2+j20wplupWu2smMThhG9GtfueohUBk=;
        b=IilvLYboo1ehwMMbGBbUy8qCoW19EiVu370XFE3gvIacIOZHE4SH0NGchRNMav7YFc
         Zz4KtcXfwiCc9b3WAd7YCN5l1bbZZZdnAQFDSbbCV/9ph0D4tXwANejVHWHRmAnGbez5
         vqtM06RYL9dMM7YcBOlWJtUDi4ax2MFcVCiJUPcepWjt7EwdVGfw+wYztFZcg1RSvAX7
         /y8QY8+Gk/y4pDgyKVdfMDF4LuDkSmip8EY4ctU7xnOSmIMuHJUj1cNFKnRWKMtNjYZk
         TrZgM5Yj/H6SKntxyxj3alOCedJ4rcbSbLvkFi0lhxOzXbHwjkwo50rtI0i9Cw3xSwbT
         LdkA==
X-Forwarded-Encrypted: i=1; AL+hErG7YH+iPhZITyKHzOWaDefImuuHtueyMhXG0TdMVNNXQqfuDUj0da2T/EYA4rzSOqOiZ+p35IO96zTGRH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDmPtFOc+MaGkbnRZAH6QfAW7wvPkDN0Kg2fdcvbUg45zvCEXC
	eXHxJyoTVFDj/MVJ7YrE6sY7EhOPsQlojjzA2EcTk07u8Vi74D78oV+CAGn25RifSYA=
X-Gm-Gg: AZFdTZcPX1AG/OLCGSPSCKLSRsAvpF/T0AlMiqSglrRJko7/c7WI0jEAn4sv0agrFMr
	OlHGOanD73AjJRIsfpE/zZncK0ZPUCuzrb7yFMk88V6qbeB26qCusruRcIu7zX2bw4AVOM7bpPu
	Tx2msukdWTYS6DI4tuneqkvwWV5iuGXuaVdAPTY4OilcH87dnTVrrfdwb0fWvhCDhZujMG6mzqH
	7MNFvzTVFhcMz/zaOUTACqJbCq1sJ4P3bq8oePCmxOlDYCIfAJEAlWpW/fc+SZZezp5fJWsgdfm
	Iq8dECcBsfVEsWHjTASXEXwLyJGOMJLeaUXVRp3sVhebunyxgp//28d8ElN55WiCiVluTnZ/vBk
	V709L4jAZbLE8MUSPyGEIIaQTzh7LMxpMhPDXtBPSs5E1NVMayL5872Jtcs/aW4mGdIvYsRSuO/
	PRZfiDeSK6qw4P+tIe9TzzLQmlCrxmq3eZXK2biasFORHiaedhKjRxOeisOlY/axjPbgei70eMO
	JCyMYNGd8QUDOAsfPB1Xh6it7Rfv7E22pb/vzgFaohWT6PB/X7qfyEDETE0Ut/legfR8iKnEDEE
	oCQb1mo4XFaDsiORySjf/RdG3zXuTwS6mnxs+ykmSJTR8t5lD0z0HkGP6MaX
X-Received: by 2002:a05:6808:6410:b0:4f3:e98f:fa26 with SMTP id 5614622812f47-581f2227c8fmr4292867b6e.58.1797463085634;
        Wed, 16 Dec 2026 15:18:05 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm5362573b6e.12.2026.12.16.15.18.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:18:04 -0800 (PST)
Message-ID: <e5643c1a-d66a-4fcc-96ca-81e695696f2e@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:18:02 -0700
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
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:35, Greg Kroah-Hartman wrote:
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
Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah
