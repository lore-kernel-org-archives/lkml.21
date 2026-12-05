Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488905;
	b=R4F7AxC3Rg4/94PocE/iWfO5a7KVVzfJzdEBHC8ULDSDOg8KzE87ozouxgNXxxSSc0X1
	 eOykElVSuhLQ3w973i1C/UWtrMdNcDRNKDqv1ykS/lzemBJcWpRz8TLvbgxdftEOsHyjS
	 J/sIPd/g4CAsqTvVxOv9Iny4QhE2Xp6RY7vH0Dwseh4ZElfzM/ivp6qsnneJs0xDqkySd
	 OjIPDG1t/8fe/9mpQXn8pwBWWdAezHlvNyQoZou2FGDG/3jerRns4wDX+bfLVglavOYSI
	 wkmvFSwQ9Ox/iBs69qNQoB8S7z6vbad4iWwfIYXv72OCKNde9sTRiVyAm9eeahAA5jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
	b=DQA0sL12HCTCQk2DmEtWb2RpXRAyPRhjtorv6227Yd3LVhN/1TcIgQAqna3dlJpuGHY7
	 ki8iGhchP+PnYQu9hpOTdeZHXgjYA6vBOItUjwNKrr/Q1e1z/L60XE5VlY/KMSk++pkYW
	 1STmv4d3nzKCK9pm6jQerfHwRWn42bBREBJ2mtTG1YY5lduk9Ua10tRaRyegE8AM+ua8z
	 nsaDPSbT68tP25sb1pEav0Z+YGO7QuMoyDfOrjB4VO3SdZYOQRH4JqWG3SvbKOTLGnZEZ
	 8sWMEknJiRCJ8c3cxkXreaHATfFp/H82SYHINF27yb9fKZ3tpkxYPo2XBTFDvKlGmsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=CKNlskqI;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC74606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 16:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC74606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=CKNlskqI
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71ad5f20016so1139776eaf.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 08:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796488904; x=1797093704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
        b=CKNlskqIbzBllimnCYdLibBbKFECnxT0xbvbgmADmumzlgEmNdNmfpics4/b92hzkc
         noTGFqJHCvVTGOf/5PbVALAqqOKYsGfvLtHyVMzQ1ce1xp9AKsCStN9RwWmHQTeXpUCQ
         YoRBdiWet7ZkldRPba3O8LAtYWDODetinYvQI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488904; x=1797093704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
        b=Xujxa3q7q+it5G8rQo5cQ3Be6mq8adPcojEI/rFKTwmUDMq6N/dQJbxbxCznvSd7IG
         vfRmCrBHQczkuQlFq7jJAoKK6fxmV35vmng+TitVhbhl7uLi9VbyE9EEKeGbbvW0KQ23
         FnXqONrY+drBctzUq4Sr+XcqcNr928gNTg7XL2/ym57PG783l9VTaS+nURazRmLLwP7W
         I9MI2HqgDzbAXBZlafeYdagnPHh1vajRENdwVHvSc/pLOJqA7klB3SrWWRVhjOevyWl1
         Iozv88f4Dl2rckzkrqUe8+h/54HS7XaZZ2cAIqUEfKBqWv/zwDZ4szDYm3mDMTkxM2Y4
         XJnQ==
X-Forwarded-Encrypted: i=1; AL+hErEkaLZ5tKHf8UmogPDZs7Jy0t+2mo+Zqh4yrDh07EAXOOdNCTp13kDr0MJQ2Gyxufa2smsaQPOVarBYfAM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HTUTpRJGVdlLOsyqvxWmjGNq8DFuuBjAVDdZhHDrGQxc5HKNl
	JOECNfDUD39Pb7HLxprG+UuEbZpjkl21Tg5qXLmdVKkT2VqUOZXQgM0bUJSaP2vOwNc=
X-Gm-Gg: AZFdTZde6WFkXgGMXet2gP+TLZHGAROpKsYhyUUB1YDxqhYH9kfW40ngUIa0EDESwe8
	QzzDniNigeHph8PJ/MWH3lK1PSHM19lJ4+Sslz8qWQW1HDt9gRiluebGflZpJMlwMGq5bRC+Xcc
	iKpSXp+Cy+z/KSChCp3q5ehoX+02fXH8xRbWuelngRRn3LVGlYjPegWYQETnR5OPuXVe7gM40Lc
	mu/TBQ1905Y7Gz3ex/nmgFtQk2RK76S/b2h22DK561fPJ5qTGvDVd2eBF9FcPa2rEDvBqfEXe9V
	sm+1O4uQuKe8/gQxKgg2gVsWjsO9s9dW4HK65P5f5Ca/YGl0AYkLr9TiblXxZSIA5D2xDe7mTht
	HK4NfDU05IlGQomR1Rcxtm2L2uI2L/P7uwl9kOawiE5iTVdkUeLFhZqe3qynR9bQmlTvDhKqbfa
	7u3QinEK1JyTDqYvO/Tqs9W4NQSzA8CNw4tQuxvfDo+pnLcLNKzccY21SBpn43glEdaDGZIrzMU
	gJ0x50Ntr62qNwIvFqW666Cg+l2kquCGeqheEUVrd3OOvkPuwqbNk+/x5TnuXEktuKUfbb7ii/K
	sbMfQkAjd0At0/gxBl5yCidsxgurhVCBsMO7/A==
X-Received: by 2002:a05:6820:859a:20b0:71a:f259:6359 with SMTP id 006d021491bc7-71bf22e325cmr3323327eaf.90.1796488903855;
        Sat, 05 Dec 2026 08:41:43 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm3533847fac.12.2026.12.05.08.41.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:41:43 -0800 (PST)
Message-ID: <fdb18935-e5b3-465b-abb2-67a6770e2711@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:41:39 -0700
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
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 03:00, Greg Kroah-Hartman wrote:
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
> 
Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah
