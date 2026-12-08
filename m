Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766199;
	b=wdYT1PrHkD1/n5C9Mf4jrn8tbzQK5gCiazeCNj+NSauG3NFba0QdhD2rkGIepir6MH7l
	 xx7X1YMVs7x6oJZXPTuTzvAhnps5t3bdXagT0q2T8OwNDfSiwLI+DHbXjNidmgS36mAN7
	 bhoBNBOUNhB3s+5HlaXDZ01zNoLSecJ4G9uiui1Ic7IKpxSfL0n4YVGlqrdUai6y1Vp44
	 MqySE/QwaHIwoPMGSRIKO9T9t1v72prDGNxG6Erg9jwZhPUMPGSJQvlk8tvBIk9IdDzwh
	 sD3VXQft1AGaswTxHps1YK9GJ/o8fnLkLc+vSdmZkE8mxVD6T4PZQrVa7SeEGzGM0lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZNlq1uDai8QEs/bXueZVDLcwcj79UrUs6LHq1kyfjrU=;
	b=euFxzj/5Bpn9TRP9okO1T3zksO4ymwhvO9CshnVQmn0sOuiRsTrIxi+Dx4Dntpxi4aIY
	 PpCEgYrd7lgNf3DV6SMcT3rvJjAQPnY8dj5a/faz8WBAPo6yDimYUnpYZBAj57G67NCYx
	 vl9fZonWJyZk9sfVQpeV7eb52NiiKRv0rWTMbmENJSoYXfn3ESRmbsbB9GW3RzCbzbjck
	 RLi4Klo0z1x5QCN/FP1LZMqxKRnDql4rZdWq8zIQTIbIm955QPtzcdlqOImKacYJmVIc6
	 0FwkWuMtn0KgSYsUsiLCfamp6w7JxjtaPAW68K7wKJfIS4GC0zMclGT/aBky9nnqt0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VVhpuycn;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFEA606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFEA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VVhpuycn
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8629fc8ad64so158993a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796766197; x=1797370997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZNlq1uDai8QEs/bXueZVDLcwcj79UrUs6LHq1kyfjrU=;
        b=VVhpuycnJftBWuH+6s0wPi2BbVwhfWezUZF077X9kp8yGRQEQ/adaA7zP4kaZSoCRV
         HdCaOOsHppiugqiwwZDNde2kmC5MXIgY5AD2NVZrvvoNltwJC5MZ7PA9tIllxhPuqbPf
         zKYYTSObEEVF6sonCz2d6mndFhLekjPQlDikY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766197; x=1797370997;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZNlq1uDai8QEs/bXueZVDLcwcj79UrUs6LHq1kyfjrU=;
        b=xhCszTnH470UF/4fmd09CQq4qBIw1NeZSgJ7a9jAcdEFA8aSROXrgWNhAiWmpWHRth
         V1NlfEMCWjzZjbiV4z/B5pqb4NeyZPsbpQCWLAHM2btheZT1q9+AQXsmcZyjRYAnYK0/
         SKyCVzieB9JxqO10fayKQLV/9sxMVxmpX6VFBtHiNPpW2EzxSUDSE2ODBHDM+Uo8v3tm
         8cH1ILT9mJM+ks312PHlsdW748+ZC5POLWduzpKi7OuFeLcPKZ2yVebTfhKnd7YRHLOB
         onzWZqb9Aax1I6nsblwp5LEf7mNellswJLwoqduQimLaxSxFWVfGthw7SpSFoIAMTWzo
         zj0g==
X-Forwarded-Encrypted: i=1; AL+hErESFFBLSjEqZ6uD8/fhpPWclabZ71aaqhuNxFNoV/STtBjrdujgiU2eqwHGb6u2QSCsB6cP5KZs6wvSVgo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sEXLWgadVdzKMIX6gIwKBl8B69EheVb5Xz7DwiBY0Y1+ugxFa
	JvYlSGaipfVPzWKFuevcfEFudIirLzOHNYMZIzMmFA22kXF5G16OOWp7zecR/fG4mGHk0ZNjV/o
	c3/x1qyA=
X-Gm-Gg: AZFdTZfMLLyAEW1OuToCWOm7+8ROh2ArciY59L6Nhj/J8olP109IfDWl66kBpRKroP7
	k/JE8txVd92fq2eQLw95AZWqms7HKPvD6vlk9Xo5nBhHcUvG2nqVjg++YfZDvG3q6T4b0yVCRld
	JY9u5zFjMyc8Tq7LRdffcd3kyJchDf63SoRyH0C9WKOM0rJBRP9uJtj5h89yR3mrq1icUjsCiWz
	hGNAMpNN7SwIaLQe8eI4t3Sf161a6yu8vhXVhjJK4YURCu0qSadR1IeIHUIGdaI0elSaPWvped8
	4NPujFKm0FreIo6gRlGCWfcHcaioBpqF+5Gn5ykEMTWNiEp/hmdSPjoXuMVu7/Bsw7xyv2FU/4L
	dsz3MiKSj/GdGpM86HTevwQTQ91VtBo7IGsKqqr/Yt6Tu5blBbjEMybuhPI+QOHKJuPRKrw65ip
	DQ9IGl83LhQU36yt/mtQGv8Q7qAdewqUMipmFGcyskSqme3VUXID1ExdP9+coWJ2RGYWQtWaLaB
	xwTbCIodJr11nAnu01I9GdwhDaY7SsC+YRE/ViYgLy2C7Jmc1/BqQH9JphOzkqn0L9XPXLI2Cjl
	svrfKazkYWazyZLhucnIxhnK7S6l7ko1cw9pxA==
X-Received: by 2002:a05:6830:3499:b0:862:8364:7962 with SMTP id 46e09a7af769-8643c46c2a9mr524137a34.23.1796766197422;
        Tue, 08 Dec 2026 13:43:17 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55d5b2sm375750a34.1.2026.12.08.13.43.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:43:16 -0800 (PST)
Message-ID: <21fefc4f-ce71-4363-99fe-2f1a8fb6e03e@linuxfoundation.org>
Date: Tue, 8 Dec 2026 14:43:15 -0700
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
Subject: Re: [PATCH v3 0/2] usbip: usbip_host: remove legacy rebind_store in
 favor of drivers_probe
To: Lucas Pascal <lucas.pascal@pqshield.com>
Cc: jeffinphilip14@gmail.com, gregkh@linuxfoundation.org, i@zenithal.me,
 shuah@kernel.org, valentina.manea.m@gmail.com, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 syzbot+af76b01c9a0f0ab60fb0@syzkaller.appspotmail.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <eeb557fb-7ae5-42f6-8167-83c3828169ef@linuxfoundation.org>
 <20261127151513.356045-1-lucas.pascal@pqshield.com>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261127151513.356045-1-lucas.pascal@pqshield.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/27/26 08:15, Lucas Pascal wrote:
> On 9/26/26 13:49, Shuah Khan wrote:
>> I want to know your test setup. Can you reproduce this with usbip host and
>> running bind command from the tool?
>>
>> Also send me the error messages.

> 
> Hi Shuah, Jeffin,
> 
> We hit a crash in do_rebind() on production servers, with the usbip
> tool and no fuzzing involved. In our case the pointer is not NULL but
> dangling: stub_probe() saves the usb_device in busid_priv->udev without
> a reference, and nothing clears it when the device is disconnected.
> 
> Our servers export USB debug probes with usbip, each probe connected
> through external powered USB hubs. When a probe stops responding while
> exported, closing its usbip connection makes usbip-host reset it; the
> reset fails and the hub driver disconnects it. The "usbip unbind" that
> follows writes the busid to "rebind", and do_rebind() passes the freed
> usb_device to device_attach().
> 
> Kernel log, trimmed ("usbip detach", then "usbip unbind -b 1-3.3.4"
> started at 08:24:36.9; 3-2 is the vhci_hcd side, on the same host):

I no longer have your patches in my inbox. Please resend them describing
the problem and your proposed fix in your own words. Please include how
you found the problem, how to reproduce this.

thanks,
-- Shuah
