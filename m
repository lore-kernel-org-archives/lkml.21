Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674392;
	b=opuriLZmfUFnrvh5MLqc0c1Eo8doAOX1i2BqbWR3eMGc3r0u6DHVJ3wsLVIGwLou5Bqm
	 WgpaMrkmYqD/nFuDZnGn7CadJK8bgHnAkiU5Dgt6/fQ4CRj2od4O/oIaOw4vwrjKkXh26
	 mfwz5z9fp8GklfMuSXDpERh2dqUIkKfQ7h1ZLoemvLtwqeo3qDR2BMWJn14MrYkh1iU5i
	 EsMx2iyf+mrhzhSdPVjX0vA0Sk3gQQ+WYZPH9QdMVZPs6AnJ4CJ74xpbsHdOrephclh73
	 9Mpd2DOcaQ/d9zyGa7yRLWH4PM3Ko/YYQfftjYJq353GQA7a/+ritsTXWLS6nUwX0RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tJ5UuFxUMLB2XArg9yTybVgfHVSWm47bDoDb1cdPkMU=;
	b=Oh05mDE7wr3njw6Gdd3AsLCLnULeWckJ9dcSEnTC9q8mb2LmMWRN3Hx2S1zfmlsvd8fA
	 vEsLq9llmsQrriFbELlc87ZXMGGbq9ENR4LpqZUUZUIsMF4WMWZemp66fSTsDC33Z+eXr
	 UTiSOcSYUS6oCvqgFBSsxqBn4ubbuLAWSROQjV3E1lcXuuZQ316IAO8DemfHegWUOx/CI
	 fHWvkOmPm5BjVreB0XuX4UmgCZRxfP6Bo5LbWInB2f7R+fG+h0Dd8Z0gllu5KOTHA3Bs3
	 scPtzJqCj2fad7iDJHEiYHuACX5JPjqQVI5E6nfmsi/npoFjT0rg3MuecNtZ8voJ6MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=QQCO3+wv;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECEA606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECEA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=QQCO3+wv
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa5103so2455325f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1796674390; x=1797279190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tJ5UuFxUMLB2XArg9yTybVgfHVSWm47bDoDb1cdPkMU=;
        b=QQCO3+wvsEASWt/m5XI67fShalRU4EeA4lTWP+R8QSEXEAVKBwN1fZRWwaFt0eKh/v
         59zkDXnEk9w2BNwVgRLhpt6YXmS8w13TVHJac9QX6Bn6a2Nqj0xzTiHu1ysS6Fit0ORU
         kzdrCiK84bI7vlxhTLNFfAbLaGf2lCXmGMFgrLZIb5oxPnSyKJu4+8oLmNlWxnvtTw14
         jOenVbKCEKDS9hHYFSpKn66WApd46N018xyS/MJA/LqyYHKenMe2Peo6R+leFM41pcWg
         25Bq4x92uWHv41HaLnYZVKmXI/kD4EfXpvta1ou0f+/QQushGjkTLdVczAyqxUI3CxDi
         KflA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674390; x=1797279190;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJ5UuFxUMLB2XArg9yTybVgfHVSWm47bDoDb1cdPkMU=;
        b=xmAJWz8WaKZ4klxR9s7GsrpEIhSgfjPEFS3GGeZAGUCNPczGL0+Bmv33XWxagDgntJ
         QJd5AKrBhVzxvA3ux1E1jHvtSeUTgchV1k02o9K7QTR1GYTcGsMgTRKbXCJI1r0T8oBl
         NHNEZXXoP119G6boVPDzC1jl8vB2mZ6wguMjpAcwVbgWbIFML4Y6Imu6UB9jrtj6TF1k
         DAxQ9S05/vj6Cjpv/8cFlDv4I1qNDC5iXn/Bpk3/edo/wF074hYdxu16RN8y4FCwI2qv
         OgKmNbX5EiecBkySXYw/yHe5GmeTj28YzmVDbdTXexs2CFduhpfnYe0RhbIfgaEY/j68
         oZrQ==
X-Forwarded-Encrypted: i=1; AL+hErG51sjRNAAqvVrlRgASFrVvLUIVB2HK9mrTvAswAUSl2VIceLtyx+RFyOmPYGrqJ4GKRFv3FQmfsJG8NEg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SdaB1qURlRK52P26rBqc1NtEwFWD5tNe79mgbQ/ui7e6kXF+W
	Ib1WoSMfAvboaYBEkRuhSDCbq5q9wIzSE1CcfP1ltLSFyDnenmK3KgFC4j1uyFF0sPM=
X-Gm-Gg: AZFdTZeg96O5luc3/QS027t4yQ4zrBMIznbG56Twp4RlHLCtvfbSPlBAyrMUdYxKxnU
	fFwY5vnHmwyExhTjz5k+NKPtAP1lND87ssxrslpmqGZE6kT5hnQiPbZH7IEuuGzaW6QG6yzWx+Z
	WXex+pDIqC6QL9HJN3Tb8QuwJb5mi39HLg5NOPkAll8VSPSSvZW4P+1JbmOyoPeoGJOZh9e7e/T
	3upbgH9EF69nYqhYNWwvZ7kcl7UO6ojp76QIW7tpUzIAmuYKyA+pbcuF3HQRBgLPj0Til0IU0jL
	wiNjyl8HbJlSzSIlTUhA2dI9e4PCs5rtNd7fCSK37S8Pu5oLVAnDYknYqZdaW9JVttyhnvbDaMO
	put7A8vkABURHfJAQrWQKK6Ds9JnBYioKMDADb9sXLKwQ9fDEKDy7coG17qzuqJ4EfiW9p+499p
	O7NUxQRXvnJDidj8Hcp32HveiHCn8Dhy2nx5PVBRjPYLKulBXgeHlA1KZhvPmACjWsWO7d77wN/
	vW2TiyuAPVBEnSU4fKxaU4pBY0CyhIEsfwWRTav5uqGZRrVJ4tuyQ7CnM7juNEkoKgMkpuGMbeB
	bPg1pUg17cgQlvxgZ3h2b+cH84UnwEVC3Ao=
X-Received: by 2002:a05:600c:3543:b0:4a2:a9:ed5a with SMTP id 5b1f17b1804b1-4bbeb8cf033mr229142835e9.8.1796674389808;
        Mon, 07 Dec 2026 12:13:09 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.35])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm25323467f8f.55.2026.12.07.12.13.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 12:13:09 -0800 (PST)
Message-ID: <59c8a7d6-0a8b-40b2-910b-493c913493f2@tuxon.dev>
Date: Mon, 7 Dec 2026 22:13:06 +0200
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
Subject: Re: [PATCH v7 10/18] nvmem: microchip-otpc: add tag-based packet
 lookup
To: Varshini Rajendran <varshini.rajendran@microchip.com>,
 Jonathan Cameron <jic23@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Eugen Hristev <ehristev@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
 <20261202070458.87970-11-varshini.rajendran@microchip.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261202070458.87970-11-varshini.rajendran@microchip.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/2/26 09:04, Varshini Rajendran wrote:
> Add support for accessing OTP packets by their tag which is a FourCC
> while preserving backward compatibility with the existing ID-based
> lookup.
> 
> The OTP memory layout can vary across devices and may change over time,
> making the packet ID approach unreliable when the memory map is not
> known in advance. The packet tag provides a reliable way to identify
> and access packets without prior knowledge of the OTP memory layout.
> 
> Two offset encodings are now supported:
>    1. Legacy ID-based: offset = OTP_PKT(id) = id * 4
>       Used in DT as: reg = <OTP_PKT(1) 76>;
>    2. TAG-based: offset = 4-byte ASCII packet tag (FourCC)
>       Used in DT as: reg = <0x41435354 0x4c>; (tag "ACST")
> 
> The driver resolves offsets matching valid legacy selectors (multiples
> of 4 within the packet count) through ID lookup, falling back to tag
> lookup for other valid values. This ensures existing device trees
> continue to work while enabling new tag-based access. During probe,
> packet meta data including the tag is read and cached.
> 
> The stride of the nvmem memory is set to 1 in order to support tag based
> offsets, comment in the header file is updated accordingly.
> 
> Signed-off-by: Varshini Rajendran<varshini.rajendran@microchip.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>
