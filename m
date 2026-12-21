Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888419;
	b=bD2y04wN/EB0INx2q+WQVcbUloBzmpY4g51PcTyQaVgFpWgKfNosgd5QUhPzRFhPcIZ7
	 tQD+qlLPegFVCPsikZEXRv1AHh9yg27Ja7cQwoQtdDqMWFMbkwIuS/ilYKnCC0k8kqmYK
	 V+y3oChsaIY515YQpEor11ZpJLYtv8gFsbSenhB3+j/XPXs//7ghwVmHIt2SD4N0EZw88
	 FJH+zhH3rTSes5acLqQxME5XIpFqOsGo+FGR47mvN/US59Ix67APc219XosmxQRjgzrh4
	 GvRCXrpeG/L9v2BQOXD9vK0vhpEL/YGfAPNL3HHFn8S8wqr62E2Br5DJeedqzUPKERg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
	b=JmV28kny6M73aM//Eiz+5A7DRCnzqiqSPGoEMBTtSXW4CAVeV7oMqJnjJUV29v5H5v3L
	 cj70xR3IisBCkWQE5YIXqwTQuwEu32nr4mx59zsnGQUxBoIKxCaEVUnFZ/tcnXi0e6r/C
	 7uO6emjOAgUsS7W1ZBZ5c84oU7YqYUukpm5yOnvpkXqA1eSxg1AcbaWzl9j+10cdD9Rg8
	 uG6QQfok/ZA53kLo9hpMA+d/WDS2Yc49QnotsWrl4gpVixfJd1VQYzFCQ4H2IAwA77Sja
	 ZTw5mJLSUL3MGNRve7StEL6sPmz4L75OCT9YIZxbF+7ZUm3e+c1OPyf81XgXGvmzgYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b="SpHq/AQx";
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9736B606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9736B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=SpHq/AQx
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86649c37069so108558a34.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797888417; x=1798493217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
        b=SpHq/AQxzJPTsyycpRVEPbXHcmPzcydE2MYx8w81iMiedlmT5ZPHnY65TKZYZGeTiC
         q3Ylvx76LsqTAS1VN6EyU/hdWw1MjboT/OSW18WWoTXI4uKV/gpob9Gcu5GSRDKgVQex
         ITzVj+qOeUhvuIrSRlM/lPrcdeZhq1qjlJm2w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888417; x=1798493217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
        b=FxIBFpU/qbH2nZKFUL41KKtS/0bmDF9mI2eFFEbiTirbP4pMTiQSsFq9Jn/O0gu28d
         G+UhvRjm5PHr6Qxg/O3g2lMq76f0DXlX7P+AY80HjwoyDUhiJlpONCxN4dqDCIjOdaLd
         CWkAGS4PtxWpUQhTXw51lP6qcTbJGuxuKLlSZv0gRGAGeJbDegNkSTkrVSSizKagqIQz
         PYWTLVnVsHKw3DU7P9VaHgCt87neaY2/ukEx5j1pySBGi/H2MNov/WqodgT0JA75jXyX
         hgQOJ4En9R23M/5SkXjkMyTHbvtQUZ0Kw7ZLte9Q/CzFXtr16WSo2nyMyiXmDEXfL7Dw
         oSyw==
X-Forwarded-Encrypted: i=1; AL+hErHr0tpzDgmX18rQj39Y7k8XcAHoGSUbpF00aX0Tn3ayUxepzpJupxuTlH3+yY6gazlqBOH1r1XqI7VeSng=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE+Qwsjh9elk8wkfzw5ma1gPsxoCHbe68ZHVGni/1xdTR0iahW
	HKkqQy/2ahnH5klh4QlKbOl/IwIkWvslFB8dKViEfqkGR3j/gHWJm0e3vWyl4TiHz1E=
X-Gm-Gg: AZFdTZclaqcE6sVtZqoZOli8bfFMhPlzG9UkWbvJkP5ax7tjajZN9o2BvSxVQiL+IhB
	P8lcbqG25QTl5LfjtU+UwFN4QkkSKz8efHHJdaSG19VZshFWZ5/Oz23ehmGsYBsMqyKgv4/BKtJ
	tCPsJumuGdU3hgXLkC/H0kaXcQU8XEgUfrTfsJ0OGkRNznE6G9t1cz0QZcpwptLgMq5hS8ER6zs
	48ZwUuKZTjOkc9/I5ZS+MfG9rLLaDxfq36nAOIVGSs8MsGWXQWUOC9usMx5eMOv1IaOx5JjszHw
	GVLulCYH58mV/0JAJYd71fcfna/15Q//NFMwb02eTOln7PDT+Aafxw3gVfLPDkSNNmuyY23aIB9
	vXAcNF5tBuGzFD3cMAAjWBzZvF0cinrJKOTZESUrKURPtlDNnHjWHAMOAJm8noZlC0B9gvtdt5Y
	tqvMXmxiBvPoKGwbNeybx+oAbqJbEJzlJgUjv8I4uT9sf52wAbtJo15jWNffWzIIgQL2BeNY7O0
	/OdcJ2qtmpm8og07tv2aOsoybdNttKtlNsSrDFmerihhQE/O4yeG4NdbJ2tkA3wsE/u/0oGge8K
	xo/Hr2p6upQMHECekn2/3SvD3FCka6xtCUbEj6q9tE81eSnCMq1GLqQCsKJY
X-Received: by 2002:a05:6808:3084:b0:574:54c:4dfb with SMTP id 5614622812f47-5899d7b3ff0mr50600b6e.15.1797888417502;
        Mon, 21 Dec 2026 13:26:57 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm2181295b6e.16.2026.12.21.13.26.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:26:56 -0800 (PST)
Message-ID: <71a0e463-458d-499f-9c23-8b4c964c8da0@linuxfoundation.org>
Date: Mon, 21 Dec 2026 14:26:51 -0700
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
