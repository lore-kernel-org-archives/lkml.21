Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480904;
	b=eU6dh4GVRRQQr+GnBzfHzMATfVP7yCYVb+s5Ui/Z1gm1GeKWFtTbH9fJzS1EK5lL8g96
	 LVn4MHV4WegLWX7WwzsnPpCsaN1PSg35WTPDuFD0O8q7q+NZFkrJNhjitbpPxPrpNXFmb
	 uaJVIbPlpZ7NM1zqN8qlrT7zVjRK4y30xHZWVnw2cYTyVDFEPrXxki5XQLubhqfN+5mon
	 8K+fvhvtdbSJrlJ3nb7IrEY+ksIDpA0c90bIJmNacNBbNQy1UTssvkkgzAmR7EnUKMm1I
	 WFGFphbZ+wUuKagW3DgYVOefx2lSkICpQCfSAvziEsHyY+f9tH7tmJnMbFy3d1/OTzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/8gorbsVU+UUqT4QCQYBBhrWXoFvswEDDiO5NEKHh6I=;
	b=ggnMwh2GaB9igO4GT8fnBvK3IPbd0ju6LeCbR62hLraB59U2vzSx+vjSNM101EUFNuyx
	 Aw2Us8MoRamZ30i/Alw3mVS/3HqltX7q8dNrpo5vhy1KsmoTZS/ELdFR+0W7J6UmvhTuv
	 06uy+5KIXqsyNC62zYdaSvQbFB+OkWG6bk8MQsVS0EQDZZLe/cR2vfklirMYZvTaWJhZC
	 5RRe5Qllef7KxFzBQ/NS8ktFueIg2lHjKnaBqxdN2LPMrkzu1Gfuemg1w9+BRPKzmMsnj
	 o7EZFQPJeT/OVmEiUOFQcD/LbPw0x4YtMQ/qzrhYs0SZhphbDOMdN5kADCtlHmLr88w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKIQt01g;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD7E606A322
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD7E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKIQt01g
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso139269a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480904; x=1798085704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/8gorbsVU+UUqT4QCQYBBhrWXoFvswEDDiO5NEKHh6I=;
        b=gKIQt01gnU1prJWkwavSvhYtA1AtHvbm1DCH7Kl4mnZVWy8CZkCxuAp7Y20naVPqzp
         R7zTEkHZJi8YOcAZ6xCV/tSBttFavpMC3kVTjh/gIWmVX3J3kLRQoDU5ZfWmqHPK8ZN0
         oFMdTtmHiIMMuyfLSfmbD1onozvifpdeR4EHFygqH6vZkC62m7zl3aMxxCoE/QPYu1f7
         z58NhOwGFLSR/NwWYIdAqUQyEEViyF5bX1zXgXzyyA+MTejwveouMx/Ss0ncS0T1dqBL
         S2l0BTfVv8oVFi7qv0g1K/n1B7nF9AvVWMOilJquarQhPLslWDlWp8ZkJdLPEoYmH7cW
         5G4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480904; x=1798085704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/8gorbsVU+UUqT4QCQYBBhrWXoFvswEDDiO5NEKHh6I=;
        b=iGgxqTL2aZUiQrbO9O6sm0v1TRBEta6Cj//EXJWpQZiBmVlvcw1GQc4zPkqxJ9A8Hb
         ddW6HPk5u1NKkwQRC+YNj8eTnPPmDj3qD/ugqBkkJjZhumIsQZqeXQp2FmpKVOfBF63e
         JqlxanBV28QUc7rpy7pqLM6Pp0dFGwOoPhIYGgfcBxiN/C3YOYbDE+l097j4OABACjYm
         IUQvxn8GsxH8/OeYa3aP61ztNHnYaDp8ePAyNHgXPTYmrT6H6q/LumPQU3QA5SjyomXA
         VQtH51IN+99Ve+n+P5/XtUNEjlxCq9NjdwgaW9cRmhb6GV4xeE6OW4Qv8o/gCH2GaOqA
         z2VA==
X-Forwarded-Encrypted: i=1; AL+hErEbdfsbzJbuqJbMvoUg+90o7JGM96W2gitWOzkEro3OgN6kri03H1TFM40zWBXGc3AUXGrnXmlY8pYPtSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIAaiZKbZMlcpVwvYJj4GUocBHqE42LFH+7aa+VH0mHv+X0nwX
	5QyKyQhEHeUDmJviOq0kKQDfmUY9nDhmOFg4Hx4jaAvzstRbGPjXDY6Y
X-Gm-Gg: AZFdTZe0Bw65/VjPTJyDKQCqf80Md7EpEkYecpbYWvhEEOwsx13xcylpawItpSNUjA1
	qnU5LG0nWjF0shja9Xy4Tx7LifWTxYv5ZEP1ALJhmFghCGKFs/AbdNozkpmCuv/BNjQp4fsKD8X
	MEJ+oyWiN3Qh509ogV7ic9fSwUJUp6O1t0VUudbRvbTVUxS34zrSv0BICVCQ/xHiRxaTWvEU3k6
	cJfynNPTOcRabFy1yPOe4R4FueTFW+enDQEhIvPP8Q06NQQomSSfoDbNjXCXirgpPS4srufsiKm
	j+OqsPQoKDFNxuc55gkG8Rg0e7FL3symcyPCA7Q2snJp3a3J0OKSxBB3FHNdagohYJtcyzqjE2G
	wgEhOXP2w+9QJKU7kxD2cSL1hvCGityFVIeApBFjgJlF4DUmGSR78S75v51DYHLMJfoNz/sMWcU
	qJc6MN6f67BRkSlVIDyiCzAv2cuOpAvuIbHmfcHr3aSE0PngbfGYrh7G9uenf4VO+kg6z2vpcfA
	WCOND/D+SrpujVydNak20QQM1l1nJpFXJD9dVAVtJhRJFHIg9J3T9IPkU3/pfrShzYWKrQ16nQ9
	aNHlbhza6ug3ThOk4iSuqq8KaYTg5skbSDkKWOwF5wy0Q30mfAzq0R1KwDaC2zjtwV2XbO8FX/v
	3QyRGoSQ=
X-Received: by 2002:a17:90b:4c87:b0:3b9:59e5:47c with SMTP id 98e67ed59e1d1-3b9701a473dmr398126a91.44.1797480903655;
        Wed, 16 Dec 2026 20:15:03 -0800 (PST)
Received: from [10.222.2.168] ([59.20.222.203])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm14083996a91.6.2026.12.16.20.14.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:15:03 -0800 (PST)
Message-ID: <d2dbbe44-e481-4980-9905-8dca2124b20d@gmail.com>
Date: Thu, 17 Dec 2026 13:14:58 +0900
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145329.350441726@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 23:37, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:43 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.69-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 
> -------------


Hi, Greg:

6.18.69-rc1 was built and booted successfully on my system 
without any notable regressions.

Distribution: Arch Linux
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

[    0.000000] Linux version 6.18.69-rc1-myllvm-gbf93d52fcb62 (user1@arch-zenbook) (clang version 23.1.7, LLD 23.1.7) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 11:57:32 KST 2026

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin

