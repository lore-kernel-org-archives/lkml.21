Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427319;
	b=e94a8NrklwRRJv6Gq3ZTx0SbrgGTSISiyYckVYMaSBWyB1mT6+hZp274cdwFmUhVwFFv
	 ZTcqSl6Vmt4MTUv7xUMeMKn4+97SaUR1UDKKJLiSd6/kr5L4XtddxCIfmKlEnPDixN9k9
	 awa5XkMk9KqnT3gN7Hwyqv9ZOoPenrhQ8tYkPA1ONCHLWCkPt2zJZ3xY7ipGw+AGUUq5h
	 dX4ChXG5vzLS/PN7rVTCYzxQz2Nmzc66PhX7XGsqgtC5MpzdqoCiFYm2QtHNz2YyjQemL
	 bTOJctiDKXUb0WBQ85zuSt8lseHE5f23E5w1IR7wC2HHLYHjEGuycrfXaT6rdW+YdHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pE5HwXCcsvPWTv1J8mqEhn6mrTjHNBmI5xM/VkCOkaY=;
	b=n0pyOHEA5xI0zWRO7EMdeAyccxz7AnJD4hGK1nPtT4iw0XdmK4fh2vjB6gNXS/12dotx
	 nKR68LprqMNf1yPE2gWpUi78PLKzta0pAIE9L8NMOCQ2v0UGhnWQbd3gPoMFqZ2BF0tMe
	 d5Q8uXhBli8GBVvw7VsHOYcoL3YEL3KD4JNaOs6XQj8x0N6DnXNSfF+yyav+ufRGpgwFm
	 9ejml78Q6bepHMao9jVF5mW/TRaA4nEoJF3ys+G0Weu604reiGPzZwcqb6aKPqWeGT3ip
	 jPzTx+QTf7FerBwld4dJrcZbqrrktf3dz7VKIzxcc8ufbw8jpvjVVbGVeALNiyKD6rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdMaSSy7;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC5F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC5F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdMaSSy7
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-53664b4860bso15198621cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796427318; x=1797032118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pE5HwXCcsvPWTv1J8mqEhn6mrTjHNBmI5xM/VkCOkaY=;
        b=BdMaSSy7cppXxLOd3CnpvkgWhXP2Besi2XCYoJGOSS9H6O1yEM8EgRAUb7ZXswIbtR
         a6EeKA1KrujD3qTKiuYxggTzGKvmtiTz7w84CYfnoLwTttsnkdlSy6scYBmYqated6KA
         bvCd3H/R1d+9LV0wuFH1j9eIvWjwr2Bho24tOd3sfh2HS2srQIvuYhzB3u0y87INCqOH
         e2mKlUe80xwbI9LFpVMULnL77hhev37NW2L+/hn97cALqSmiopQVulvpbP4zyZfIXHEr
         R+3CWcUPwXdHO7sKAlCfZ2YGLXNWIp0AD6BMEdmR3k9g9884H6Auoy1bFItRwmponCki
         BXZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427318; x=1797032118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pE5HwXCcsvPWTv1J8mqEhn6mrTjHNBmI5xM/VkCOkaY=;
        b=nVBYIotRgM6uGGl1yaU8yXkaDaTBBltelIDK27Dfg+0ps0a4Ek6gOo4hPk5TU8zSx+
         YmcvCF141Sh6u65FL0Un3NBpTsvqUMdJzMY51NEAZLE6MWbtVoDcBGsS+xCMSPiVgZ+R
         9LJgf0/O3KOInPE3WjQPudf4wmpekWDPsMny6N8AufwJM2DsX12aISHEPCYcknh0rHtz
         yEh4lZ4G+/Fjq++KCXm8VUGx8X2336JGyfhplOcivNsGdtX9+H6e5fnokKlPb014i+8k
         5Lo9S8+LZtLNaI7L4Kyxl6K8pU6zi7ULF/V0/vZJDTHXPPrwLcemMS0EnbYI7zcxqi9+
         fftQ==
X-Forwarded-Encrypted: i=1; AL+hErEtluDvmUloidtrtHmOi+dK/7wSd1L29gmnLuF2AY1LJCeyJDhMUxsw7/ClLxA99XYp4ikWpv3j+UkqoPY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+m4beZWBKfGuvLdVRV20Rh4CWqyp6tCZdkv+ijD5cxDK2jZLQY
	w6IzOCedZjZqm98mTVCgLBnZ8v1vAHklwk4YH5Gpa0bwhYB988RhZh30
X-Gm-Gg: AZFdTZd0/J5+SoGcJWaV/Pb57yf5hvbogiWV3jmGw/9opezjEkadBkdgI713C5D4Guv
	JH+p3UgHz1uIrer0WngJMIXu7UTeN8f/+KcRzsTu+ItwercqWqoH/mSA7PwFHhoQLXUcpdMGhlw
	Nb4nB+4mVV1bIyQb5685Kz9YcAsLoeCjy3Ok5VYwucM1q02MLUj0ZnPu5m16l0i2jzI91JSubnB
	NNpfBEW0QPwZZD6HAcSQrKc0SOepz8tOhnbBQJlbaQGeWQokmv3xKprRfkdBhKoThML40Uh6U6l
	y4eiv2lkzLAaAKSrtVg+GZ0YGZaj6aSmc3CRjxH7JWgYFGTbFaNhoz6aX50HmccK7vLWqh6Sd7p
	8K0UU7yLYY6yHi36NqA4CpLip4iGaPLFX9jI1ClJM8yA4mdnzFvRkBaREC0YSp1iIhBfPkT0uK5
	GzYEvDjAZCi6FrfVizNVH2a7b42LTpeNu2p4/Ev5/R6MassR+ymV2egSS2PqJE+wMOe7rYEOUGe
	unm0uQCtg4ii9hX5CAcSKb+y3HODQ+urQK/QXvYjjgwReK7xF/nCNgGEPiN5z+UZ19tdQPQPGkx
	K7MBrTJrQv6z6ZTvi0ouzuRN/SN6FI3fusEAkBV5WWcO9DgLV931eVBsBTw+WAxrDD3VWHw5PT3
	g
X-Received: by 2002:a05:622a:1b0e:b0:54f:783a:f8d2 with SMTP id d75a77b69052e-55e38d80486mr56661761cf.62.1796427317495;
        Fri, 04 Dec 2026 15:35:17 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366238f3sm31462071cf.9.2026.12.04.15.35.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:35:16 -0800 (PST)
Message-ID: <f904c4c3-e0d4-4cd5-a829-4203ed27e1d1@gmail.com>
Date: Fri, 4 Dec 2026 15:35:13 -0800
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
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261204100643.980430235@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 01:52, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.194 release.
> There are 1059 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:52 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.194-rc1.gz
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
