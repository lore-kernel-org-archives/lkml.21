Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650332;
	b=sQBb4LhgIzgAUqLgITod+fKHz3ZyCiqxp7r1TC2GIsVXFkZ+Qt9AdWLmg/DcI2/D39UL
	 H4OX3JGyuzTYwy/HecgpZhBco2D43Zkj4HI6KTUTOSlDxZz9/pfd1bfAeumO03hoYYKWh
	 TN+r+gHZRSsJbRNol4aeQiLsBpF+1cWJYFOIwm8mf9r5VPD2gMgNTon9jpEBPseQj3nMa
	 /ibzstLb/3TXxv7By64Ds/0QtL4hKABmKMWXeITwsNf0qkCO2aBuOKVUDEBeOCg7Yf1nY
	 6bq4m6MFycjqd9ICMCtNLob2p+/oQYOmZFseQ2xjBIFv0D6ZAO7vhNa3b9d4VL28tbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fhYPT+TS8E0Kn51gzaNEvv13nwuJW7uyXR/dCu5mn0g=;
	b=VCvkAP7TSpZPd01EvloY+nSAfkc3A2nXhyuTFLqjGIRjOfGEabtqrkVQndlgVFrINZ1a
	 6R08VAb3RM//LNOo+tntUS3eNF2jB5d6TpJ9NciSmpqdFjXmr9KHn1cV4F0NXjCL3x5E6
	 cQe9/mzrlDl/09TfOSz/HkHJ/2m7BNPi1NnKCJKgDfdK+8GMAMn8Wdid5QFk29ez8chxE
	 chIKXgB4beDBAV7rWGVFxFVpw987YjklclOy9w8+Mc835y8sMU5VglD1U74GHfCPCt4Xi
	 KOfMmAamPO3oBKtjudQpzjhgKsm2KuPOE653rEdvgzt9ZwbfeBMxEIdDIUDXOA0e5eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNRMkV20;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE08606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNRMkV20
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3adef977ad9so25902071fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650330; x=1797255130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fhYPT+TS8E0Kn51gzaNEvv13nwuJW7uyXR/dCu5mn0g=;
        b=yNRMkV205orzH2Lr9xJQdb0bcnHWzURzXG0hu3CPqMvcUIOVLFPnPHza6q4kNykCN5
         /q5MvLc3Z1BAXiFaObwRmYxb2Coh6ylx/1Hw0Bd0YVQnCJ0t5eiy6jvgmrdyS6Kx0914
         v2+EoDOYahQvJA9VBtxofkJ1V6oE4ucBeKWBDx8nvA4+pB1pwDu07Og1NHzt72IdtvLI
         +vMPMZb47Vk3F2YIiw1fffb4S1hw/DyuD+WqqH3Mwaelce6sZxp6S0z0fg72Mmtkv+39
         qBfobMU0R0AGzifPXLyqAMkZGWdTaOGGH4wbSvoCSba/zd8R1qEBU9gUCm4Qh+/SV62D
         55wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650330; x=1797255130;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhYPT+TS8E0Kn51gzaNEvv13nwuJW7uyXR/dCu5mn0g=;
        b=CyuHylKLfxxuDEAAFkNGaXeve717lfPoLgv1528HDnG0QDjpg+CDFxiJ9cEH2LAEQw
         nUarrYkRqgUp5pmhxlaKyPRnI8KrhCusVaQnNrUl/F9Vus5pUkYWp+UCdhWiBJTS8VHY
         O4M9cYx6QC1qQHMXwSq99qdj4PXBNL7Kar6rWdS6iH3LNEJSUSzaL0eCtIQijgwcjzqY
         hVW65XCYJtzxPDPFMU2VIuKOigZgnGzi2dgs3bXjapfYoKS+gEpbV065wyAwWmVQlCdH
         QW8eC8QfrulY3EXR/Bw3xkS9NjIN6bW4Fu7BAf/9GU1U568rfxQ1UjohWdF6qKhNffSC
         ayHQ==
X-Forwarded-Encrypted: i=1; AL+hErECq7RKGdxcx1B0c5l7dx2TGBMIvYelTpsT+7LPXa7gmVYO+04HYJUQQip0DTxKDLa9YKMbsq4wqXIFtwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIVrqvjkKUSCZEPeWnbjxmdA287MCJXmwmL0+d8YdC+t7WoCWX
	twTL477S+GLAinxxdcSWCdU82AiH183tDM6JKltamWfDvwbYyy82qpjf
X-Gm-Gg: AZFdTZeQ9dcukMK7sTXb6ApGlE2nfq2Qd7M8wCTCUPLoKfN/00nk6QrEQ737rKEBM3B
	zhWIIl2KQ8elGs213AFaz5DYIC8seDW2CBF5sk/rMqXbP9RYo057Xr3gyu0fjmafSTx0Ptw9rdL
	2qTpF0Rw58Oo6QOIylczR5kTc2cB8dvVSIH+eUgI5k6CfFXOaP1ZQo+bGbu3/2IRwOfMfqa2c9G
	f/fA7d0XxVM7AXVR0SuGTYw1ph+ymEpZnWEYf+vyAMVAuuQT/g3AW6q5YZezSNSbla2ZLm/fENl
	v5WpSrC1rJGATonm+u32j7BAgHkRr7AgNvZSgHYmCQDgS4WBAwEDKm6s64eAO55RU+/NxXd6aR3
	XqM4yKvYVu4o14sRZUwx+SBUtl4e68wN1mHDZiGJnsh0ZQbnwms1EyXA3lpOpt28bKSUMjNDWfw
	NDF3vl6sO4RQWbI4MAbjsELl327n/p7H0Y1AMWVcgfwERGC1ehwDbC3cySpmxGlFkipqJNSSNcp
	WsTJMO8FhxBt/rbiqLxlxHVYVQl7KuT+6Mtg1l9a2z0ASaoEE1N4r5ZG7R8DHg8yE9khv1/Ksna
	VQibJEgnGnyqLDUD+2+mRPgn1f72V9q4NaFQYnYqVTQbOEygV0pOHNRz7xHyDP8w3NljARJCFHS
	0UOv5xzRi
X-Received: by 2002:a05:651c:4207:b0:3ac:df51:9c2a with SMTP id 38308e7fff4ca-3b0045177cfmr18485301fa.25.1796650329927;
        Mon, 07 Dec 2026 05:32:09 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b02561aab5sm9734601fa.19.2026.12.07.05.32.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:32:09 -0800 (PST)
Message-ID: <3f531a2a-2a8d-401c-9bc2-a277bdac6da2@gmail.com>
Date: Mon, 7 Dec 2026 15:32:08 +0200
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
Subject: Re: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
To: Robert IJtsma <robertijtsma@gmail.com>,
 Andy Shevchenko <andriy.shevchenko@intel.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
 <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
 <axafvRaD8vIEnxzP@ashevche-desk.local>
 <CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 15:18, Robert IJtsma wrote:
> On Mon, Dec 07, 2026 at 01:59:57PM +0200, Andy Shevchenko wrote:
>>> +struct tcs3430_scale_spec {
>>> +	int max_scale_int;
>>> +	int max_scale_nano;
>>> +};
>>
>> Useless. Just use 2D int array directly.
> 
> Will do in v6.
> 
>>> +	ret = iio_gts_find_new_gain_by_gain_time_min(gts, prev_gain,
>>> +						     prev_time, val2,
>>> +						     &new_gain, &gain_in_range);
>>> +	if (ret)
>>> +		return ret;
>>> +	if (!gain_in_range)
>>> +		dev_dbg(dev, "optimal gain out of range for integration time %d\n", val2);
>>
>> Why is it not a problem? new_gain is still supplied below...
> 
> When the ideal gain needed to keep the scale constant at a longer
> integration time falls below 1x, iio_gts_find_new_gain_by_gain_time_min()
> sets gain_in_range = false and clamps new_gain to the minimum supported
> hardware gain (1x) so the integration-time change still succeeds without
> saturating. I'll add a brief comment and clarify the dev_dbg() message in
> v6 (and move 'i' into the for-loop header in probe).

I think you're using this API for the exact purpose it was written for. 
I see this exactly same usage pattern in all drivers using it. I don't 
think there is anything exceptional here. Hence, I am not sure it 
warrants a comment. (Not against one though, assuming people see it 
worthy. It's just a bit 'meh' to me, if we end up replicating the same 
comment in all drivers using this API. Especially so, because it seems 
to me this is the sole purpose it exists.)

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
