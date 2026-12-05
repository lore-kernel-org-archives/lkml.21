Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488844;
	b=QjNZzYZAtt5EWCWH2mmTTGV6MlV/1CTlhHSesmnXddi+0dSE5nvpkWsvopsEpKrfg9kr
	 uLMY59VFQ/dVZAoK+nLMg8tcr/Kagpi2Pp7gnkQrbkCdn3hb2rKWUi5qfXE35xEqhPggD
	 qSEZJjiTrd+sqE/USSP/6/IE7+e7yoAK+TJvD9Ni+XnxqouleP+FKh4Gx/eE/pjEjNLq2
	 0pDlfKJyKcTSBlOnb9xdSgSPgW/ZYGcKAzxLIn+L5rsBbY78apXLU+SXqfNEd/ZGpVFfu
	 HXWnwUF5mq20XqnwM+G3GegVO98M9cloNo2xilAot6vpnqXBXyc7VLttX8iYPD0POkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IRt/ni8rbgj+ZmR3KlOhym5atwVmvPzHELnTZTrW8G0=;
	b=YClr6opI+L/q0Mzppswy4abLuV83QrtrP6EHR5OT/IS3TTlYTld4EvZtb6wEid+LP+O9
	 nhgxNc6lrYev3peB7mPpF1uF1Rz2QTColBdIFWv70YFX4ZjnWY1AFfeywwv9fRuzpbOnL
	 QLM+TChTqpcfto8YAmvFMnpr5g9M4iecFPwC5U+Q/l/LpWNnOIrXbr9ZJN8LPqUb87rcM
	 jx7ICek9fe1iVbK7Sn/XNiv6rNWUAGQUNyfeQp+GYDAMo7wFlGDJhmlZxaRofBF+PhS8G
	 WvBmIKdk6MwK1gX8L8gAJ1np09CZMID4DYktbRnSxzZTZnlpgfZAPwODYWtR8KYUUTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=fi7yB1qv;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232FD606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 16:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 232FD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=fi7yB1qv
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4c5d8c7f326so837691b6e.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 08:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796488843; x=1797093643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IRt/ni8rbgj+ZmR3KlOhym5atwVmvPzHELnTZTrW8G0=;
        b=fi7yB1qvA89wtgpjaVSWig++xB0kI29iAM+xtRphvSODVw4g1A0W9E7Bi0891kjmv8
         11Psq3MqA7Wd7oqPaeThyhTprCfQSzHOxZZGXJesvoOYAJ97Vp2giSjqWJ/IaQCgelF8
         zeytRrrqID0HlHZqHJYkTD7KxVqZ4mreTgS2s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488843; x=1797093643;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IRt/ni8rbgj+ZmR3KlOhym5atwVmvPzHELnTZTrW8G0=;
        b=KBMLNTS1udidWD7Z91OTOPlPcWWzcX5jCaw/32M+felEVJFlrERescLZXY1hE4xQUi
         xvZjRfdB+scsr8MhyPRxnJK1tvHYUAirq8YBa/nX5mK+68GNU/mE87K+oVh8kGx4YDXm
         OCdwCSqx5vOM9EOoTFkhnNAVxS35mMbvnSfPXuUpB7VMsaJ3so5Rc3kA6Sde5E5DH39l
         HsyUTMSgmUfNWWRJZfiobdQnkaMlQx91/OXcm0iBWh9oie5CcJGzlF22BK9ebE9b3X7T
         3SmoEBkWshCdLDhtvOYOTyvAtQMqScTzWJGCPt8OOXa9CNr8iti01NxnoFl1/QpVvm+q
         HSFw==
X-Forwarded-Encrypted: i=1; AL+hErFjvfeMx7qqH0OR+rkV1l3WkcvaPcO9NcJF6eDHj/kRF9wg/TCc/uzjaIvAzHRMyBJJGiWZiODd9rNXuk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zJ3cA20G4e/+xKua6q/yy1EP/8aLILRnuvW3VHQ3hKLz+fhdX
	e82o+S/rUKQ6UcQiKLlfujBUHMBdrNtifkHYtzJevZQ9zr/UpTTdeqQIK8Kaig8uUOIf0dF1E6W
	3aaGy/w4=
X-Gm-Gg: AZFdTZdh2nOU8Chk5doYFsr19gnbSZu2/knmtZNVFfM3/XqitpOfE0gbEd8MmwQezl9
	WmsJD/W3na+WOe/eo6lqSA/gDArfM2ygo4/blXbsvkbXcjdNxI/dS7nW+hsUOdIIBGZUfe5AZQ1
	9NpR9u0X2HAAigIkTykjh+droccsAOozKM8DfM2PsKd+DcpEvjY7z/q67RnRlNL7VCbkG8TK7Od
	EKcYMCvaIDE1xKCqyhG/dleW8DD7+sNYUQ8f0S/NcCdWupPCWdyI4XKte+R4yrKxN4BmX6GQ9U9
	1ti5gVF3kdf+2hLb+iwDT4AgQ0ROMOgfgwl3vng7h720epkjbztq9PYTzj7ftF3i3sL6QWSkkUd
	kvl4dhSUCwe9kmLVTz2WdNbRQ+5soy3ZwAtlUiTNizhd6lXUTKtQ2AK9abktA00gN037t9zX+o2
	IhDni3ZMlVMBFrLljc2UQYzKgCbHli07L/bkn/+vC5KXJUpJjyfKpl7Xwmyo3YVLulfAzR3/NP9
	7eXb2TMK8bi/Urj8quAje7z6lloUWT2i0oiJL6uwobDpCQswgKAQbnUL3GvGZY8UPn3a3tfeOo/
	ezjpKXJQZi9Lxr6HGRLbNfVo2E/u/Rx///Y7zA==
X-Received: by 2002:a05:6808:309a:b0:4c3:d087:4446 with SMTP id 5614622812f47-57f207bbfe5mr5421295b6e.42.1796488843117;
        Sat, 05 Dec 2026 08:40:43 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm3705832b6e.10.2026.12.05.08.40.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:40:42 -0800 (PST)
Message-ID: <5368723e-ea4b-4e5d-b288-e985ff2d61d5@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:40:38 -0700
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:58, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:59 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.67-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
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
