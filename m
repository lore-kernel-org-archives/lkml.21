Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428950;
	b=vY/r+8qy+y6LB3hIkseYuprqb2uB8kz8hTw+deUOTcc9B5WmeLXsD6+udnpWJxo9pj40
	 qnTar8NoZozap8Qe0w1jAb00RRSslmTLZKOCokx4rL96GBbOeR3nslHbVWjfykB9tNAVX
	 kW21w6CkAiw996jLkjYNqSeVYAOZu7bvoAnd0kZMtAumdgB+8VxYfYjrUqEb5JF8XjgFT
	 gSGobWrltBFSWPtQEdEOHSmmLIvEpzeuDmzHTjyvjqN+GGZPo34rCxg9KxtrKW02a6seD
	 tFRFeh4/wOoRQVNWC6B08UAmb5QK87RGPuFvdJOvHgtMwDAolJjBpIJX6HxoH30VZ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jqk81DZAt94QDOslqjJze5Ch+UlCb+k0Prriv9umt1c=;
	b=Vlhse5Gmryigs5/u1AmOL5AUpFenQXedzBCEgHWuI4+3Oj2S7qb+gIoV2druhmZ55PFU
	 a9iQOIHQVkeywHlvZElk+bwKUnq7eiA0igvCY1vLRCJwNYJpqTuoc3jh9RZ1q7rXxldML
	 9kadw7L/K0y48ZM3HbXOWUxcgiiQfEKjoVXDianmWKF/HFEgE9kQUujv3k3ARFoKSqzml
	 T6HAvHwM1w22XxnrsoPWCCTdI++HXwPLtbcXNGHPzJPYR5v93NhnlLI5aEmY+DoEO9/iJ
	 TUcYx2xGSrL/hSBqzof6+2ftWgJY6STl265Xe2FknlE6mft0mgBhjTmyNOYAuAFYJqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfkxLiIt;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A22606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A22606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfkxLiIt
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55d3563e50eso22609621cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 16:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796428949; x=1797033749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jqk81DZAt94QDOslqjJze5Ch+UlCb+k0Prriv9umt1c=;
        b=YfkxLiIt402LcbSW8OcL8K8b+UbEzu6kiXv2BCSgMtOY1pFfXDo3CTWrdJnnwb84wR
         33IKF4b8etdjSwkyFtw1zJG8z5QELrRNEk8KDeG6L55+RByRHQRr+Wl+DDzN64r9VYxH
         K0MKg9hbagVVzdFTpFr3QjDpiaTCHeWi1CqY39qnnT2tibhgYZcglY8hliuKVH7zIxPv
         AGLaztsg8aDCumDMQ40UXxe0iLY2xTmere7+nKoMmVz1aJhAwfKncJtnhILL6WTRL9pq
         TuPNU3spbRJVbas1844jSx9ZxwwK3w4t0BCI/dgscwHKAs6y78t9Mo8+8JFxqEyoAwRX
         Y+pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428949; x=1797033749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jqk81DZAt94QDOslqjJze5Ch+UlCb+k0Prriv9umt1c=;
        b=CkSK0rT3N6XMveXdHmfAxAqgSgJMLVncytnUSPU8SaH4l7oKEZCcnJX96uxXyaUx4I
         EwVIJsRgCRGftKJ1XFAZY4V/yb3w7PenM1UkRHD46r3aiyeH/8vRn82ES9z/TnhKSL5O
         P8jR0k4wKjttXwrDZyNpUhixnrdV3lJQy8AR025F3qwNgdLd1O29LWSXtIzySBVPLAWF
         ny/q00cXdG1VAkaVhHUUV3POarV+EifL7hQehig0VhFaPiEoP3F8khzi5HreaRUGeljt
         MG3/mHo48bCX8nEs37ucHZBdfT9WSnVjWVLPzqyTWXq/ywHxfOPkxvHkRTJ1o96neRIy
         Kftw==
X-Forwarded-Encrypted: i=1; AL+hErEXor09PpFZYX3uXK6KICJcouBpdCcXfH4rlqEeCcYR5R+xd/RVAnsTO7QQ8lb35pD8Q4VCMTjKpf4A4/A=@vger.kernel.org
X-Gm-Message-State: APuU4Z99Y+gh7A9TW7YjeRYSkGd5bu7RtL8SBOb3O59k4em6jtqqFBgY
	PnxdMwi3+FSvRu/7VcyxjvYvUjU+J1IPS5Zi9VinkJ4jISMgQbwLI6I2
X-Gm-Gg: AZFdTZfwKDPPVzSZB0RkUzvcdC/j8jTGlRvYZkQcJLWNZQoCy0f4dwlFJR8ytDQWWRa
	zYWEqoSnjikStHp8FMrwX2o8WRns2b0Cr0AIJUKtVK4/V7B6ch3VRDYCGb1o6Y2gW4KdG1KyqkW
	KktW6yxLeRZG2So/RwLaG3qwKryRxPVqp/3P1EEw6h/6KgvDUMI7O34XEbF9fdaSwlr/it4vgOl
	6EWhx0TpZoq9v9iIOsDEwDG0IcjafhQON9umCk9ypdXE2OohIZamYM6iSnME70LOiPOJNC8as/6
	BA4povmk/ZPwZC5WNRBa51SB3s9qZBZSQaRr8PLutiOECnh6fIqoVAonIWDBWDOKx9JXMvYudT0
	KfVnTUk2LeXsPpHIsovcSixKG0gbZXOz3dBBBPWznadP3bui8vpZMBoNOzZt38ORNRG3WkqBiRY
	1+8nhS5WQP4+BCl0ieb+YdtMED3S1mpy7GxkncCjkwaLQ2K7Y/RXS4sbRNX2GKB8bGxmwXRRLHG
	Fj/U8jfSxOMSHVoZ2/YI/W6Bn3u8lL3LoLeIuYGECkcWfNG50zHhxo3orvXVHztLSpo5NLdRYYE
	ThtKCUfN0VtzXt7WlttMxIQYzxTqVdHGRTagD2gGnCMhJXEMoe8MFyE=
X-Received: by 2002:a05:622a:1f88:b0:536:8e69:8fe6 with SMTP id d75a77b69052e-55e38977300mr55911511cf.14.1796428948928;
        Fri, 04 Dec 2026 16:02:28 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a0d57sm34544516d6.32.2026.12.04.16.02.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 16:02:28 -0800 (PST)
Message-ID: <c0d5d96c-a2b8-4c75-8965-9afeff5fb07a@gmail.com>
Date: Fri, 4 Dec 2026 16:02:25 -0800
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
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261204100702.047403948@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 01:50, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:56 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.164-rc1.gz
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
