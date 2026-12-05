Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472373;
	b=ktnW5xPlyb8FQ8UBlzDaOqWBxzDSfRTFBoA7NNbgTUFqERU3YEETdurXMW0dSvGX38cK
	 67dh120GgokWNHZN5ahWQXgWmu4M5iF8B48i3g8RfQYw6CgKAoWPGSnYRpgsDimQCqFIS
	 BshQ1ba1bEjnKp5PsviMWW5DBOCzXUryPbfA/WYd5d0j3a806Sl8/bIbOcJukHehVfWIC
	 L+RGt/PLNrPPKyKNCKZbACYzm88YaVs56OIcUPE/Jf7dMOjMuP/xc33dGPprlvSayMe4N
	 BTY+S9KjHX/qG5pF/sC3bYayRYXNGoqfkvG/IY3K5zgKQYJhGVCalYfq07i3Ux2cwww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/4sVxNle9Uvw0t9bO9Opw8XDobi/y5kagzMT8jJMyNw=;
	b=i6RYPz9DxncE9GKplND+1wtKCCapan0U6k60JT/4Zk+z9WSbqsEtNDuoOQ2wM4qItFL0
	 GuwrokLODD70EeBmB4j7x2KooxrYM5JPnGsyxbe2Uc0oKpFjvW8LNcZLYh9KsRDcFzrDQ
	 +3QOH6RJwUoLtF0FhNXO0+8abrs0Ox4nMYSkL4qfMb0+dqtonFkC2BmbR3TTvZJDXPJ1y
	 X0Up2Xn6FGau9gM9W8VETldmovog7dTuR9vijJMuKCyuFmLmPB+0GL2LZtFz472cgQhAG
	 1Lt4tn25hrH762pN/IQjGiLl4LObURwa8KeapV9Ro7a8wIGCkfcrH5TYsGJnoAIE/fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWWrZWJt;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A176606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A176606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWWrZWJt
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1076982a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 04:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472372; x=1797077172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4sVxNle9Uvw0t9bO9Opw8XDobi/y5kagzMT8jJMyNw=;
        b=EWWrZWJt6SGrJI+E/ze+OCF0QaticsHvTRC4jCcRHHUDJuG6Pb3E7McJgS5+9qzFTh
         9xVtayUuVh4WgzW5xzhms+bQZBEpWmkz4Dtbiv3cZiYq6dsuH9c1woQWK0UJRES2htOY
         P7LX2XZ5co6+LUcRW33b/QU6wzvu5dahLejQ/0LRiZoitXIS8Im1Aqe3K31ObNP69mXT
         UwYUokab/69DDUqJ0mCS0ZWzglCUNUfR9JhriCamfOI6KLkbCQSYkWuTjGOPnbQ173Wv
         G/M0LFfFen/sNMHQnomvC+THiBPuxHcRFZP4nR2W6gbfxZHOWsf3CMzslJ2oISKoKF5i
         xJQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472372; x=1797077172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4sVxNle9Uvw0t9bO9Opw8XDobi/y5kagzMT8jJMyNw=;
        b=m3Cu8FeGHuHTduYIKvC/PVFzHwY2pBPBWOw/HQHPSj7/uG5YJ+4OLsU8w6ORk7/D2r
         1kT0fn5kXzs3w5kugFMeQpqzqIIV3sDkJ61xAddKIcMBIKcJYXYl2O3btqRbE5UJJqPP
         xPJjR2aCUd9G0GQ4w1BYOCLgGDoh0sftc/s3RsfNAVd1cR5RG3snL12GAXhZQLKIDAYs
         mCUTUBjWDLi/5/Lwunr4lb82HzbhLkUG7zD+CtzPdcEDnw/+aMOB+i3EySCPFk+TaJoM
         cFh4GCaG1bMIWyfJGqJINUrfzEAvIFZ+7Y9BQBjom/g0VVMLkM/IBQT6MtsSo3P91sfy
         ekKw==
X-Forwarded-Encrypted: i=1; AL+hErEFDczlsFG1adI3ysmpmJgrScy2c64ker1wNP4CtCiTc5hlAnTnE78tcQf59UUIsIG1YJm6N1CZDNuFHLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/468O49ymcrwz2P3x7YJSClxpF3KDAzK3mTlS0ywA3sPtcUGE
	06BAMLe1fLiUZCj5QCeE7HHLWsDI95hLKK/hS0edlxSZfHzQwQKcMDBD
X-Gm-Gg: AZFdTZegvuXZhFh/WbVQh2096kw3Y6DCK55UHCnwKHI+DWueJyH7dOUmK1rKfaXp4NX
	TdGQkd/QRZDCuDR5E30AtsgFt3NGX7BIiWlKEQYyoj619HBVGYMv74Q/GsBa7emwI/NTG9FZpbi
	733vh6+T32heRwyxjWCgKpYhYtVQitxU6x8TnOw/PD0BikL7JBnR/4STJekzX3+h6112wy6uhh1
	V/zkrTtgFr2J3fhEu5iwtx/BRJo1hgGeoMdTtM3PZ+ylgsyE/Zn6Om65jpGVPbmnA/+9WMwRFLo
	Kv2Duu/VqXbBZ46AYu1NsidT/Ew8/4c42jeDJcEznIP5rrN3ICX7elSL9E8oQAaOrPKBkIu2qR8
	ZBFeGjFfyEvs1JBSczE0Zt1y6vtihurUzCtHzeFfdMGuivCrbtB+96avQRyLWakESLe9PE5XMKb
	vAYC02kBOzqe5mcgwbVK/J/gA/mwlqXIh8H8c/jXM0lQKNpCrLY8vnqthfLJNpg/jXbWhwOji8Y
	9uJJk2y2/RoVjNxhCegtqRGaFYmABTqen3uCBm227NOccWm3jaRBaxhAqiFH3yyiZgC0A45+CVm
	YcaMD/VQUbAsk2/zRhmQhBPq4GxwXmQj
X-Received: by 2002:a17:90b:28d0:b0:3a5:147a:3b63 with SMTP id 98e67ed59e1d1-3b5e0549095mr4205243a91.8.1796472372401;
        Sat, 05 Dec 2026 04:06:12 -0800 (PST)
Received: from [192.168.100.6] ([121.144.254.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm8529265a91.16.2026.12.05.04.06.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 04:06:12 -0800 (PST)
Message-ID: <b8e50538-b484-40ef-afd7-7f17eaccfa96@gmail.com>
Date: Sat, 5 Dec 2026 21:06:07 +0900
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
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100635.034361255@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 6:57 PM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:05:01 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.8-rc1.gz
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

7.3.8-rc1 was built and booted successfully in my system without any
notable regressions.

Distribution: Gentoo Linux
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

[    0.000000] Linux version 7.3.8-rc1-myllvm-gc85c34bac7e3
(user1@gentoo-zenbook) (clang version 23.1.7, LLD 23.1.7) #2 SMP
PREEMPT_DYNAMIC Sat Dec  5 20:13:22 KST 2026

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin
