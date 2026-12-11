Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008093;
	b=OLlCId4q1ozc0rR3pjpH6ZomKC0XODYxDIP7xhi2aoBGkb47jHh04jFC70rDhmr2VyGm
	 trnRMexn2fNub2dUf9w3gPH8fWYZj7lPpsIetaYqn0NJR8uryX6Qus9a8ba62v3v7h9eb
	 af0XLZcpBSScoSAdC8cqO1d5moqyNBYSZkx+lSgTz/D7BBa+te0M0RSlXEX7HKhB7kRbX
	 xalX1WzRAmU/RCTdr9G640Co5XKFehGQxc9bdC+lc12gY77dlqIxEkN3n6liypRH0PyKx
	 GfluBzAcTFuo1aNymOug5qKfMyeRaMtc7vp7eo6ClbU/Oka1FDoIbBCcY/bLhrXF/uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lTr23pHMxl7Rglc1r5bhYbHWbQKLhyX1V5xW/88lSgc=;
	b=F1UWSRtDCqFitdDCQogvSEOgiS0+ckgMTqYx9NMwaDDBcezbv/J+pOOUmR7AlXggGsBe
	 zV0AkGFjoFbJRAQQmdNP6TCBww/L/9zUm7N62lo8RVa95Zc4FXX8zTQtIye38ECmiPE2I
	 XlWTV+8gRWOnku1IskUlFiy7Zw9r1fre7chgpSpt6eQb1MsH7D5oLSoaI2Eoi8gfnE/IK
	 aqhShyivy4lwHIYP8mbhIpQbX9hm6/StjMK4sAoreDIqE0MgK8rahP7DEelsYOkYAsMOr
	 aDAxeAiwptUgyL8lRC5FWLGN6pwypA+kmJ21Bn6Bm3wBvlFkvu5M2FRmbMsDj9o/bDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=M6qgMmhx;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BA7606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94BA7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=M6qgMmhx
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so748088f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797008092; x=1797612892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lTr23pHMxl7Rglc1r5bhYbHWbQKLhyX1V5xW/88lSgc=;
        b=M6qgMmhxrWADYpSz1yiud0rTiSNDQA7/X+JPhpkctOUQ1HA9HbKADRfBrWS5e515bq
         K5tQbJM7CtY4PneJ+WvmvjN7OpJpuXDJmKwonEI8oQGEWROucWSzAozJq0ZwFsIAxrIp
         fu+5Adcnm6I+2Jyse64ZVWl/sGags0Rwm1B5o8yy8yAQQTTO4nyX9tvy2B8/CfMe0Oh7
         mwdfQMR1gT8FV7FK1tTmQYa2knUSPPje0yr5SEP1OHyp3Hg8TA+Qz53KNiNkfcLXQczH
         D6g3bL+QGqMI3Fmf42UuPi1bGTYOpbuCvVi7QiPkMPfe/rBNVc9DaWszALfxCk2T6uLo
         tUUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008092; x=1797612892;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lTr23pHMxl7Rglc1r5bhYbHWbQKLhyX1V5xW/88lSgc=;
        b=OXRKcfh48pdCqkJiLhjwi3E4uEl1Mg98wXjiZ6tZDeSl4xL4l97W0nTRiZTpIDa+qS
         W5V3+jsE9JfXv9TBPQPi1u3FDjPwU7PhQFLgu5PAhDOyA6Y4p888XGeiH+fZOwzHDSoF
         jHhuabzF1DGyz/DhkuvOu8s/a4bOtAhL99BpQFfulXaGFEjWWK+Wxp+gkWcX2y8wZV59
         X1TzfLxhEzeCvP/b4HEOP8OCSmbx06cxFozcX91dB3iEh0Gki8JGRsnoXwBKPeCzJKx3
         kZu+eVftyifVurKOz8V5YcOaG7sPocyRpiC/16cBrAO6iX7JQAKbOe95x/lp2rz35jxr
         pG4A==
X-Forwarded-Encrypted: i=1; AL+hErFkK8NSS4/jOm592q4L6RFijCXw4j+9Z0H++CU9p13eQUY3Tjn65/oBfPLiGudErPc8ZQbfpzCckFn4Ws8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPh9LL0MoIGSqLpDNTJBLcD6mPZKnGv6nsvUntQLvCzae9KWbJ
	U88gip2YbCEaKLIAbitNoKAaGVLTipM0cT4YzyUHS7dWlEm3FxeJgwM=
X-Gm-Gg: AZFdTZc61XniVVHa9n7GplfUBZhiVLrOrlMNzTbIUcHCQkw5LSgK9q89vTjjoYXUG1r
	FuMQIQ7XnrJ0luHuH1JYApiOf9+KlE4YgF2oUUULDl/M6P6SLsfVf21bOs1AVIFaTqRCGgrpPTf
	woq1gqiX3Y2MR9xVbznh98eRkXjpTkCalEPHLkqAcdTM/7T6Sbi6XfQYT5s6DEdCkViNpk6fDi6
	5+VPuv+86Go+Eqq1c6YH6GipZR0h7K1aih0VSKjk9r05Rso/a9eSOVztfb77dQkhqE0nOwadvr8
	S65X2SFfuf+KnaxJXUMjingVWpXIsrVFGAu5uE0BBj9qCdx2xo3yiPn7fSzbXF4O4TBRjFhzJc7
	D8uAp1gdhZwGhQawmmIWYNyPsKqUOytsU4yNtD6S0ld32DtazetFqfVHMVT6p51IZpHhS2Ts3VK
	J1dRI1sqpGr0u4A7W7L1C66bOJzTCXDmPWOfJVBWfGa4Ted2CABaWM4KGqnRzaW62jvsZIpf3OQ
	481jyHg89XFunsANHdxAgbfg6Dk/3V9M6T7aoUTquQXazJ9dramHpj0mOjiX8CFCgmu7lUTOB2G
	btZDEOlBtEI2E7q4nBWSgw2SHjXoHIQVsWgQd2qsuupM/1HgTLSAXTt6lCSfSjDKSSzpDtxsWga
	KGW32
X-Received: by 2002:a05:6000:984:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4e33f031f82mr6067906f8f.42.1797008091859;
        Fri, 11 Dec 2026 08:54:51 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm7198762f8f.51.2026.12.11.08.54.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:54:51 -0800 (PST)
Message-ID: <ef364fcf-0f0a-43d7-a140-02a19ec73be0@googlemail.com>
Date: Fri, 11 Dec 2026 17:54:50 +0100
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: de-DE
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 10.12.2026 um 14:32 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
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
