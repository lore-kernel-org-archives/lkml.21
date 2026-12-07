Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686232;
	b=Ws7iK/5oElMFuGJtAHemb0+T/CsMYW9fScSbMq4ccn4Ir1bn93IzCVy2r8a3IlxaYmj9
	 XRm3/Fgn77MFML16npy4w9fIrnXx2k58kVitDRZml5n0hJ6YYzxaotoFRGmA2Q5zf3ZT5
	 TJ6Y99gn196NDo2jkVOzBb5OVfnTc+Z95kkLv3dbrMPDbmiGsaRWkDF0IdOLuxNecIGDa
	 CO2mE0jyc004PRbNQXmpWR7+vZuRsaEZMmd89OQN+X3No/71qaH4beh82qV2+BpImiImT
	 pTehNzcu0yS82CKy3w1vJCXvIy5+i9PNP2p7OVI4Xi4d4q5Eu7yL6Vcr9AyhepEKlYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=s38O2WHsL8wDM5GJrF+muzIvD72KRoCKhJD3dvaCeC0=;
	b=jFJBJD4Rn0i+bKUHf54T5Twz6D4OBL+lelISswGMxoa7HoA2gNOjszUP/9VZjxVlfYyI
	 SQnJZTfiMBSNoEXsYTpFFeN81SL4tD0m4X0egZiWRwE6EAbECJoSYY3HZCZyPvdpkvQhH
	 /GHlk3mXRnZY1hQQS68lM7XWe3hwJiRzt+5GTSSmQJ35SieWNOKmygPMkPKn7BmXPJZbQ
	 yS3YPuGnILGk4VwbL/x0HtWZ7S4JumqbIB5zz+7z3FThaKQ5R3xKHMROcC/aBzUy+Oef4
	 P+ePpwdB3d8aNhfsEv33tDHMtWULpM5ayE8aWVwlILOaWIc/y75uzJ3MOgSdba6gfSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=hg2titcc;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B8B606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B8B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=hg2titcc
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71ae5389c00so2417139eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796686231; x=1797291031; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s38O2WHsL8wDM5GJrF+muzIvD72KRoCKhJD3dvaCeC0=;
        b=hg2titcc0bIRSU77CLaWJQGzEmv1dSMGPPIB6cKdwDxixTpWs2C39Jsduwn2OxYmt6
         iVwZKAuxo/GXNdokPSAcYtHnEKBWpbdJqCxOiqTLjIRDaWbPVwAzbci5tOGTY9XUhOmo
         owlsf9piyP5KGuQvIPRd03sKptAL8soM7QoN0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796686231; x=1797291031;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s38O2WHsL8wDM5GJrF+muzIvD72KRoCKhJD3dvaCeC0=;
        b=BstT2UBHxUBcymjHRgYFKlcoMyQ0kC1XdFQHOCwj0rEKqzKFez+kt2u6+0TfcEIzTU
         qt91E6ojib8vwz6v+AwGfPCwW6Ns93+u7zeQRl8gs+UAve1OFQ2iwTKaVNaHnEijR+Cb
         ZHMtKbl3yz8T5SDWzy/EX8+jX8EZqbAhbSSYIRdbrAhAld3GPLqQPqNAP9yTJk2wcoF9
         G5dCnSoE9JGoKTZTsu3Br77XYIqZ1yNRKS92k2hWw4X1gM0Alf1YnMZlDn9xCpil2uNH
         7ms/m72kOYHUhZechQvMv4oZN1K1dZbO1GEuE5ly1l7ZR5FOds6oGiX9smCeU8JheqF3
         9Sqg==
X-Forwarded-Encrypted: i=1; AL+hErEnH8r+lqoQwA1svaAoaET5Ro2KoGaTdmGLLEJrV5PK1PXC7Z9t0ZO+IC8/kNAw0UvBqAJNFzAkkocSfBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VwNOyxxiiUAKGEZ4p07xsUmZfzVtEIFCGdVOqwOZ5OfKqvlzi
	lKiANQ8UpPSKWE9BvCSTrgXO+nPv+7RyINuqXKpUGWqwJooNsy924FVYPiv+Oxqukao=
X-Gm-Gg: AZFdTZeEE0l9tW/+cy/i+ZZ0b53aS3Vm2nwLpwenYaUuB/HjxC9vYlDlvXI6xkXsCLq
	jsOxpgFfdgapay1w2kmUh0D/0YsmW+5+0eKb8EZDJCFL25R2GeHC+YxC801EVHeuva1Ht6c3fGu
	cgLuT+30YYOJoQUqBXB1Gbf3iouEtGo1pnQhAfMOCrPlA04W8mB6ncfkSnW0zq5mB10dMVSV/5c
	8zGUfpSfZblIcuNr9x+24dBsuN5+5VqlJrRQ1ttBP+OaVUbPJys7k36444yQAlJYSaFHJDnhXpa
	/E1WlzSmQ6k14lHxHbI4HRiOD018mzTm9S77LnZb2cxJc8uKSerPT7/VTBpNvKe61Llxgtq8+FO
	vvV3GvGOfHbUl9NhloEZuUysi8h+8C6xKE9+sjRkiyBNQzeNhp/TiEg/WyGXCtSVDWpv+B3j2dU
	82mlMFG6368/6l6KCHlEFJUHr+Dxq+R4+4nAgFxOGHFGQwpVqb+rjnOIXDsmfWHQJJ3AzXnUHzG
	I3KjZBV5Mdg7nKRLnKDHLWmiMoMGAttiLsq8CiyTWKVP1o8EfCGLpsKrJ8BAoGv7F70a3JokeQW
	Yf9lnTftc6xA27V1KZ0FPj7eSFlcm73hqs1nHQ==
X-Received: by 2002:a05:6820:813:b0:719:1627:6c11 with SMTP id 006d021491bc7-71bf1acf20cmr10822587eaf.11.1796686230687;
        Mon, 07 Dec 2026 15:30:30 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ccbd5sm11255299eaf.5.2026.12.07.15.30.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 15:30:30 -0800 (PST)
Message-ID: <fefcc96a-2cfb-4362-8be0-4f60a6acb172@linuxfoundation.org>
Date: Mon, 7 Dec 2026 16:30:27 -0700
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
Subject: Re: [PATCH 0/2] usbip: stability changes
To: John Ernberg <john.ernberg@actia.se>,
 Michael Grzeschik <grzeschik@puzzle.ch>,
 Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan
 <shuah@kernel.org>, Hongren Zheng <i@zenithal.me>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261111-usbip-v1-0-da5217ac71d7@puzzle.ch>
 <131283b8-0d92-4277-9dc7-eebfe30de5ae@linuxfoundation.org>
 <d9cbecc5-3130-48f1-adfd-4483c1bb4031@actia.se>
 <5ffddf60-7549-45a8-8b7d-496967a4e91a@linuxfoundation.org>
 <f2bca889-4554-4daa-be61-635fc193a276@actia.se>
 <28270951-748d-4717-bb42-1e73e4847f71@linuxfoundation.org>
 <9734b263-1649-4d36-8910-b09085418437@actia.se>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <9734b263-1649-4d36-8910-b09085418437@actia.se>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 05:22, John Ernberg wrote:
> Hi Shuah,
> 
> On 20/11/2026 21:39, Shuah Khan wrote:
>> On 11/17/26 05:33, John Ernberg wrote:
>>> Hi Shuah,
>>>
>>> On 17/11/2026 00:16, Shuah Khan wrote:
>>>> On 11/13/26 04:34, John Ernberg wrote:
>>>>> Hi Shuah,
>>>>>
>>>>> On 12/11/2026 23:46, Shuah Khan wrote:
>>>>>> On 11/11/26 04:34, Michael Grzeschik wrote:
>>>>>>> While using usbip on kirkwood embedded machine, I came accross
>>>>>>> some stability issues. This series is addressing the reference counting
>>>>>>> on and usage of the event handler itself.
>>>>>>
>>>>>> Tell me more about the stability issues? What doesn't work
>>>>>> without these patches? Do you have reproducers for these
>>>>>> problems?
>>>>>>
>>>>>
>>>>> Since we also had the issue that 2/2 solves: The issue we have is that we see occasional CI failures with ghost USB devices remaining on the client side after our system (server side) had been suspended, even if the device was removed from the server.
>>>>>
>>>>> Applying a patch 2/2 (or our version of it sent earlier) solved the issue.
>>>>
>>>> Hi John,
>>>>
>>>> Can you send Tested-by for the 2/2 - did you also test patch 1/2?
>>>
>>> I have not tested patch 1/2 because we have not seen that problem in our use cases so far, so we do not have a measurement of "good" for that fix. Michael will have to comment on that one.
>>>
>>> Regarding patch 2/2, it seems Michael prefers our version [1].
>>> I can provide a tested-by if you rather want to pick this one.
>>
>> Can you please resend your patch? I don't see it in my Inbox.
> 
> It was re-sent about 2 weeks ago [1]. Did it make it to your inbox?

Hmm. I don't see it. Please resend.

thanks,
-- Shuah
