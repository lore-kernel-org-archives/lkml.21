Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888447;
	b=5BkVQixXZ+Yp95Bbc77fXtKVMXWH4detZHbcdHDi4KpaUVvbbAdNHXS1Zbsd4pz4ibSf
	 Ao2kFDXaZvC+5mbKLtBdlXmHOvywA3g2GbxuiyzLpgS2kXLP5sBqWCDwtN7LkuaWsdfh4
	 edHhinvq4bdMZKaPxNBZXWD1DQ6BObU4ZZH1Q/kJAstb8atOSCY4ihrU9J0mK+caBnrd0
	 ecxiL47aQgN+laB/KuvlfrKMxnYIsPaGXHJeZfmz2/vYjhHhZ6k+1wxhz7y7B99LxZMCj
	 +ylG9cf3dvsEPQQWLkmulReCTI4Bntsg9DaybhQS29Ti8/NqRvx9n9M66aydzoVZDCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
	b=SxAB0WLpK1pGPdSUCbZkZCCLo+DedFr3pF9NHAA6pk0Dc3xCDVghdE27A8SndZGijI5y
	 bhQUNasm14V4QO5y5sRlNFXuXuED9GNDQaisfL9eTzxryLBW13Jd63Sy6qZPKIsJuaGlS
	 0jxDOaHiC574HwNHu8zuxzehrPlTn8ZORFtfR2s+jY72sBW6udSfMFuXoW4hq6oJAHX8y
	 P9BJprH17nm3XD4/6F//FZ81VKRr9orbbQ+v43Es72QxEW6/l0v7zO3gSVbQHe3EiNx4t
	 fUIhSNc0nmEn2esyBkUBUVEPBv6eDREscFUA7Rk+JrdM++p57ZGmhfsWtjHIb0dFBWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=L2SIa5bD;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0C4606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0C4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=L2SIa5bD
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8633b750a12so98541a34.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:27:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797888445; x=1798493245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
        b=L2SIa5bDjQLxu3ats6z67arsX2eQos+tQ0hXDl+nphi/9H2SktioMMMXJMgiudq0Us
         lSyDFsbJGx5JPrDkctdWwFv90GdVo/I/6nPgCtmXiY5GICCUkkQK543XdzfKpbz92RSc
         BGA0VVh6FeVDsbOsGyhZsh4fwYXU33pCRkPVE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888445; x=1798493245;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
        b=Gv72vlJPpbIepab1kmrNCgSOc9hb16bj7zGp2YfTGmybWqQhnbarE6+uj/JtrSFmia
         Dtg9TiZd9mABpW9Y0Hxfs8ui1c2d51CbnbAtDtfEKxuAmDm2kB5tlcRED+83adeDVPyG
         fhBy9m+98UBz1c7XI7m0Bra2Wm5+zb7QDmXin8M+gCG0AGw4ujSmGhmm0ytk1tw/N8eU
         zpdYSQfzRWxTIEEsz3s40IhbETk9Opcj95StH0MqeJXg5DWPOUdMBn8d0g3s6A85b5pi
         8Qg+LPpTJJgAXiPZsIGhVgj9zYpHiO9Xvx0LEzV3p+O6His/dpbMQ0moKkqz1Isud3wF
         YVkg==
X-Forwarded-Encrypted: i=1; AL+hErEXdf1uOq0IDcTnkspXIBJDnJw8Rvqq6X5+AfXFYgdcKm6mm672OFWHoiBZRxPnfbKocYcQwFz65RmBDdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUXL5nk3F3rB9yymU2CR9Kvul716oAAE6YYbS1qlXXTe8b5pBL
	6Rr3VITxQ9oCN9dH2W34XSm3qtnGim/VUBNfB7lN8dr3wcbNm5kjT2H6xYrjU3LRT5w=
X-Gm-Gg: AZFdTZcZ9BwGIf0OOWyOKXZ+4EaCg4vrK+7ghyK+l/UfIlMm19dD8SPKOklIIbJBPXj
	6EBT6UIff9qOV4U4p6aLYZeYtp7L5/4rdVPkWMDVpTOALscudXzV7Wqa+DhbISyGVrLkEsxc8ju
	02OU6vAEYIz/r3P7CQzDv5jEY9FzptU3sn4KRxHc8/7hEfOMb6mvQ9TMb31FtKDy02fP2azD8ZZ
	XJL0NGHkBUVrx9LphNV7s1DIhpcaG5cGVy28x99jLPQNS3eUNJcypZLvEUM2haB3NEGa6SVja9P
	nRffEmQKQx80f2CjsP25zsS8H9bHaFT5YAse39OGhk/mFE+vA5B0NduAphxbrlz6/z/aBv9cMIU
	IKwxhLU3gQZILHYyQnLYd0ywZ0ahigZsir9dETw5rQ7WW6Y5kgEpDcOM9CIVLP5zWlXn8199+RR
	eqltP2P+h2WuTcMD7lwTE3fLZMjV+hzKPh7PRndObwB5k6/zPwuVJwfNJFYPjyjuu6z/wPutLjJ
	mX2AKp3QzosTjML/ZB3wOB/RyvvcRJ5MuC6Cx9YW8RXKPIZrBX5xxy7X4QKVYZFGvleTR2SMJIS
	QeUAk+9QKuuo15sZDCeC3Vq0dF67phkNFduVwBr3KQBLDAudvM/J0cZ4rqO2vw==
X-Received: by 2002:a05:6830:a253:20b0:866:58b0:e6bb with SMTP id 46e09a7af769-86658b0e96cmr4403702a34.27.1797888445566;
        Mon, 21 Dec 2026 13:27:25 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866569193f6sm7759930a34.8.2026.12.21.13.27.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:27:25 -0800 (PST)
Message-ID: <9351be14-97bc-461a-8dfe-2c435167477c@linuxfoundation.org>
Date: Mon, 21 Dec 2026 14:27:21 -0700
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
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 08:49, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.71-rc1.gz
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
