Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432789;
	b=S0rvZWk5om4yvIrC4WGObvkmoUGShj4VljF+77QgvaoqNJD5IOaxnuC0MTaVmlgAN6rt
	 a/b9IWMBvnKeF1dXEdE9Ej4gj9fr0roJ/Ev3Qaa8ZxMrocGtahVY+i8ZSiKw4A55C5+oQ
	 VPWdCZkI8Aa5IM32+1FofhoX2Yu3b88ExG2oMXF/+SRZq1mK2t68aiA1MEspRy5ZhKhji
	 0rD7VOXra0j3RZpvu2ZPiLgOe7srC1S4XtgJCXAHVY9CKAhB28FIOYZNpaK/S9tjXrmeM
	 eaCv2MlT3Vo2TfSoSj0Jm/dqg4R3nECp5fN6c7InhfVDEuaI4ZB44hYObE14lOOeKBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xwt5BJig0com8/i+3wrbMgwRxRTbzcFtlA7CPiJrIOM=;
	b=W7AB2cPtTUHtI2qahj3xKkn5HwM6IvOdmoUKnRMQ8qYvLvhCT83V4ym0FDeWTlo0p7Fg
	 65LgKbOtwzfy6CG4b32pLD5adws9yOUyn1G8uP8BhPB9zi5DOCFboXcS3gDuxmBsvKB64
	 1JNaAXAuPS5k9QJ7gx0DrR/BlvHHeup6Vw87L3dCHP4/q5SYh5N1fZprSDgGc2PG3EYDQ
	 /Urjr1+UsE/zWCCDCgE0cNnaaCA3IVu1jAsL0PZ1mYXHeBd95VkJ4FXAJYMRLnxvfk3z3
	 nIRVQW3eJdO6UmlOa0FLRXi388PXoLs2z9Y0Gxew2QjSaxAdZXGH1QpYKSs0fLQ0idQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=znW6XPxU;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B457606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 01:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B457606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=znW6XPxU
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55d03bfd477so14485221cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 17:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796432788; x=1797037588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwt5BJig0com8/i+3wrbMgwRxRTbzcFtlA7CPiJrIOM=;
        b=znW6XPxUKET0VGuXcIc+gKLHZvK8SJHJpQ1u3ltgfpLgZdpAnm4Idcpt6+IchiPQ6f
         3bsB0H5TChasDamiMxIVHvOecukFBu5up3wBgkmZveYbnKzcVPQv3ZNlLG25Waj4n1JN
         yIMdQlESSjAa2ddf+PYnx1CO31d4AFaLALuoOVrROWdXRNk1wga6J829PpMvUXMdd+kq
         TFAVdSoimlIMs34DGwbtNipHM7Uh2kiEisFBILr+BtuYdouGBL0gvqBAcQZFRmu9IwcG
         gqT2jeo8MUPEE0zkEX1AWjdP51Bc/oxkPZ/HEZu+3hS8Txf0i7zmHnpACzPeEIWk7Lgq
         ZhJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432788; x=1797037588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwt5BJig0com8/i+3wrbMgwRxRTbzcFtlA7CPiJrIOM=;
        b=jMqlk/6FqWTs4VKlYzPyIAECHSzgnFx35z74Wr1rtI7zgA6bG0SkaaU5LFkZqph7FD
         ILDiZh4URzVTJYnE1Y9tvD2RV7nX8GtfhvYOhZFB8laL7+f4rrC/t0bzYRi/oB1lyV3+
         aH+WcJs0annoP0wQFCCGIFTzYn0xQBp31TrQeaoHC5B1dmCTfsOJCJ/AVK3zIP0fMLKN
         T8/D4bT3TVgPb7/9xn6u/ohpTkpZXXv2Efuu6tkRSLFH2eb9j+E1PJk0NgGw+n6xY8ea
         AdYN8wcnX++dFf+4C3OtvOJwQG/iAHULG3CzVg9nId0G3Zy0s+tSOT6ON1zSTb3qZ65L
         Mt5A==
X-Forwarded-Encrypted: i=1; AL+hErG82PqsSaBmWNimGHnc/sFvNJDhm/2AgjQZ6BX3L/rARyvQKlg1faKhalWGyoCviYwrqHz91hs1kMCUVys=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GxZaTtgCaY6BCrqpOqG1vSWr1zlENaI7xjTZ/nZXcDGlNcilU
	vNWTW5+UrDwZOBvm9TQYX0a2FoRs7C1uyjFGF7fC9hk3rDKAqXnezlDp
X-Gm-Gg: AZFdTZcS1Y0QjNwkdcwmkdHM87qYbm1UUNZBcKqKnv8eo+ymcmJ2njh2+wqvmWtkP1Q
	wo70/i+EpsErP9DWfLrvSMgOjfsFtTYWVkfO1GulAXdXkNmfVw9Q9i5wzz+Fj+grQQSh7bpatkw
	TzK9DhzadfOo2HMgZPg6DkUIYOClMStAlH5fkUJDo8Vv0YluasSAaLqDl/o4JwyEBTLN+xg66bG
	F3mHQq/H5R/go4kChIyvvJpn5hq9OvcBuGtujZnb41u5rdpmKhuOegJouQZZQhTts58oa+c6GTy
	Z280+LWQfNCtlcObedHrfKXht4J/wtsZ3/F5bECz0i8UWbvdPhrozwqnu8zRGAG2C2FjPprZpsG
	z4WBfr6rl6RO3LwNSDjGRS4UKjsHpAAY5gujMjUoiWsFdjVReqpxjrsm6NMLY1lIda5USRcL4ok
	CTPyjxRPOvaNwCHQt6hLUbzfpg4nV/fPVw+Tsb5uRjv7S0KNLOZdd5VrcbK8f04oYMEyYE2MEnr
	1IA68E58sA6qFEaTc2gnEizzlRXVozt8NalbGvNnIYpts0xJQRyGZh+a0s5o72qxHTj+wKJi7sM
	syJjpizvt/LqqEbHW3GBMgRvy/943Aje2jyPvZtI4lOTwxjlBYTP2aE=
X-Received: by 2002:a05:622a:64b:b0:533:3d48:37ff with SMTP id d75a77b69052e-55e38d63d20mr68560861cf.49.1796432787601;
        Fri, 04 Dec 2026 17:06:27 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3666ee05sm33539071cf.20.2026.12.04.17.06.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 17:06:26 -0800 (PST)
Message-ID: <de4bfcb4-ecab-459b-8846-81c94ced00ef@gmail.com>
Date: Fri, 4 Dec 2026 17:06:23 -0800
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
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261204100603.988357525@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:00, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:57 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.121-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Seeing a regression with suspend to DRAM that is not present on 
6.12.120, I will bisect and report later tonight whether this is a local 
merge resolution gone wrong or a real bug.
-- 
Florian
