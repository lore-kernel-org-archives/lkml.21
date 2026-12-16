Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463253;
	b=thnnZqJGdvsjTSu9ZoNrywv/Pe6i8BJ3nQ2D0N4GsU75q1RnNoXNltEhPh/D4hOgPCfw
	 9HZdoB3AQVshPiekxQh1d4WsqH/FVIx/CUO8Ak+mXoZGEnmFFtN2LJKb0t6r9eFfAha2T
	 fq2gtxheU08GmwNiMEAUJ7frk/Gu9R47l2WC77I7hMRBabZHJf8a1OCUQN3ooQAic/CnH
	 tO2TL1Sbp1mVI7pd3KCq0BwbKXLvM/3VoZic3rPuJW6Ki44QwXxqts82/vwcu3EAzJRO7
	 z6dDyUjdff+XN9EMmQ6+JQaW1upVbkcG9JqBfFZiJDhi3od0VLQmVdF45cil/ie7qWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=J89quf+rJSC65Z8YbJnv7nIDVeDUW9+pExruzfAG38w=;
	b=iMlCsJ+9QAJGsxKVV+c5wQy01TRwrc6RyqVXm3wZZadi6tgHas3R367T6IFryeKxMEDB
	 PTLCd6ppyBmGyF5nAlmdNVzVxix4njPWUBvCT5+wwaT+TGdIdAK8eqQroVnTZIFoM57hK
	 P9eucwP62ESuolp/1me4FnZ6dYOHtYNhqq34DB4DjbziuiUlLCO7GGmOjM27YN+OWK0z3
	 YQ0gVRVUqytmE0l95X01GdZ3u80outbkO9PP9tunmDvVoPLxi5m4ZNVHzX5umyYVW4QBp
	 v0XfyQcHUoCKQc2uUbS+U/4u6bEFs5mI6LVmUO8udJDg2Ox5527nEcYFgoaBDULlo3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=I4IuCcxi;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2AA606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D2AA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=I4IuCcxi
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ec031ae62so133545eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:20:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463252; x=1798068052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J89quf+rJSC65Z8YbJnv7nIDVeDUW9+pExruzfAG38w=;
        b=I4IuCcxi2pKLj8m4ysDwmP1yhTk1X6X5ifGEQl0RdA5zjXXCrTibXRT1YjL71yL92I
         QLYS7v3oK3+ne65jwkvTbh05bO3hbt33DvimWvyI2azHu/DhmqXopucwSS7josqgI6+Y
         BfW8lXBncJUAMro7S/fOkiYqLQZkQ29eJ1FCs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463252; x=1798068052;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J89quf+rJSC65Z8YbJnv7nIDVeDUW9+pExruzfAG38w=;
        b=Cp4qCj/y1GUWME2B/QHdGNyS5L5Vyttnz/7A7UmJdVIR63bwIlPB0QsJIiCrgKm7I3
         n7bSu0YIJ67e9gZ8esztssjbNyUbbuuL2vLQ8J5EFK458OZQRaFQk2qAW8tlsyu0l8Sk
         jNJGY1gKYoSzu2jvfTaUhn1M0QX/mJ/qcK5+337grfAs8lvzo2BX7nvYXgD2qPWKjCNw
         gtTh/Wi9GbOlfUVw2GKomnlycaYgby9l/a4FcnlxLT9vYERS3HMJlqJ5Fo6MZytGyk8a
         sWn7Ler12twMwT23Mjcxc5r9MQHwZr5NHmhudixUpH0TaS8HV2mEYT2rWol+rIrFZlPf
         TnmQ==
X-Forwarded-Encrypted: i=1; AL+hErFztG+SQbKzo9Z+U6u4iAB/X5JxfB8TYc23jxvPIaprMe+Km+mHuaA35Lj6N94iIP3LhBn8zjKUUh/Riq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDp8lNL0mydr20dA/f1dvzx5S7HVDWkuems/QroCX260V9Q7dy
	z9BcLzMD+Wf3iIVaBK4FOfjPwiz78hsJCxz2yR5piGPN165sJlwDN/VBjasTqS1kZmo=
X-Gm-Gg: AZFdTZe5kuNauaY8DOSsBCbyEJg9X8ZVpr+vozvXYLC2hfWTugbzekR+5H5kPqkgvM5
	MPr/lJ6qirgYBTC5N8yN8eRAopJClj4e2OwA3TzXBx9nEINq/r5ggXvUZtW84M+La+ffRQ5KbwL
	3e+fVrcl6IqUIbFXsUtZDL6boSUYrvCQe1/uBl3uoXbb5d+QA7jHxQGbSo6fWJaz+K+F19iSXkh
	LkfxGmIf5Z7WS4WT5aIORo1q65UslZcGlFbpcq7sjKZ89IGP4fvG82NcffltZvuMOrsw+CFUlsF
	QiOjJObguY6vWnyulIkZM3xEeYx1+Uw/qds/7s8uQg+aPRVk8E/8dM1ZYUop56/0gjyu9wgbE+p
	pnmfKkYfrbY+p5lwt5zi/VfK2NNhsbIZ6YxhkxamK7ZEQNEUjI1CbD3rBpVm59GiT9YT6Da8BpH
	2tHcKbCoEIyFCy15t2RjedSlrSk7RCiy4hV6KAI+p95y+1f2uNLKwRliroUqWzySrbIVt1BQ7Cf
	7iQA4ItiaN6ugU46iOZFAEH1UH1EqjMX1T4vUW08ygo7ZL2iNR5kNYcm2d9oIgxf+Pz8wgrbpNV
	j5Y9KhMIEPyAtrNrFodiXPn1lTGl+1gbm9Z7ubaZWUV1SkCwGEtQ0Tt8ag2v
X-Received: by 2002:a05:6820:612:b0:71a:ee95:bfcb with SMTP id 006d021491bc7-725da69d69cmr68585eaf.69.1797463251858;
        Wed, 16 Dec 2026 15:20:51 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865962017b2sm7182534a34.25.2026.12.16.15.20.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:20:50 -0800 (PST)
Message-ID: <915b2f91-65d2-4164-aba8-b9d52435f8bf@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:20:48 -0700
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
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:44, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:49 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.196-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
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

