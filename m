Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644093;
	b=BHBb635VAsNMUl411AaSpO1onN6hVuxd4PSy2jg7A2ABrCtOpEGU9o+BShY6kTpy76oG
	 aG/nzQmk6tN0SamM8fqujkganPP54Wh1qUAJGfd1yBHYPCC3CRdbcvQDaNYzcq5sqUF3T
	 capFnsEx9qjsRJecvItAQuP2bGLOMm5usLiv3kfb91b0hES87IKWITVFu1jxdM0T5K4ha
	 9UUnZty9dV4FmfaHRECC5yos/2+1gWXD1y8mkr7iIqCO8njZyHr8w7Uc/+BZzarlghLyH
	 J99pBBVU2pLytiOvj/0YWmkDgquauIFRjm8bUbm9ru0BeQ4Fs0RMiPWS3WsBJkUcOJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+aTuU4gK/s1ZcaT/Rym1Lv2i9MnThe4StM0D3aDCfGU=;
	b=uOFUoVOljqgKiX9md41tNlgtYIxFPHiMX379U5T381IsJUka3o+kS/d1ksWTrkJFOjv4
	 zFgU7kV0RzqS/usTdtSEdBnDeIC2dut1CCyOblQ+PKR8b/rItCYd9rusz73FnZrjzXtis
	 KT+/pPhKotp2mNmR/GZL3JREWAuiSdo2p8sz7z94vRi7DwcH2CohDh8FXri03fJMxwSFk
	 +FDkZ6usCQEOcAPoAjXamjszAovsZP7XZg6DW8NfrxOpNCgarpOvekfYkJKNMPA0wzO2N
	 +q9O/g+44+uJGVY5z3ZQJTCV/TW5YqV5F3OxC+oENQd53ZlX6bVzId2UWN6zaXtCvZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyzAK0YI;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD331606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD331606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyzAK0YI
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so32214e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644091; x=1797248891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+aTuU4gK/s1ZcaT/Rym1Lv2i9MnThe4StM0D3aDCfGU=;
        b=VyzAK0YIoT1apt+toCAl2TBeJPlRGMXcVPIHhIMYZV9q26rbPv/kZCJOGslfLm0ihF
         +VwxN/QtCdJiBAfQ6n4f75gasgUS5425NiO98cPTwTcvUNojFtHZnuo3MjIctqTyiXLZ
         mHQopMM5mlW3ymvX/tnQoeH59ou5yz7f1kw96q+iqKsREfxtmqWrKHzAZDCSL/aBsuEx
         DRak8M8BIYGx1+SRh9sYA8Nv2r1aFGhsW08PWlK1mJm/L4sq41ZsCjKGH/RGnKBqRHza
         W6vav+Gh91ZwXDYkIorUCpmbdGH8uxOGq/g1svxWjNamp53IPLASABorMiSbo22lPJd3
         aU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644091; x=1797248891;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+aTuU4gK/s1ZcaT/Rym1Lv2i9MnThe4StM0D3aDCfGU=;
        b=enY96AtK6aU5J0qja3G6jWaj8eI2LrWiT94tv1X9IjEaPmswdHG98UfdYAdbFFWm5O
         l6Qn+X7kEeaFMMFp2PoPo6Eax6yTKJixe0WuVypntJ2/wUrNXYrvcC44QEOGDyflC2lg
         ov6HF6ZSC3GhFyfjA50gzW4CHNMKAAchW68JwbVhrpWqkpHLLDSlKWyOZkbY3p9V4BDV
         EtQpxIfPhexVlV+kMYMoX1UwTlz0rK3DJxD/h3SY8vizTk267gKvkvge5F2mTeKdRvqX
         e2WTJHvBH0hWqKIZx+qMbzelffi+3kZOk6kcf61GYMRYK0ZqTyUSiKMo0BVwiIYdpcfa
         v/QQ==
X-Forwarded-Encrypted: i=1; AL+hErFrdclNX/tpR1b7h9sK6mkwYT21gkZMACkoOlT7ktJI55Myauhiu4U/AA5fVwV/bOkd+ZXBt4LWZ/y569M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwQ+uXfj6EOklp3OIREQGZNvId/5pPwT0/j+q1avsdjuI5SOVc
	1Iuu9CP0M4Fol7yYbjM3uBNGUJCdpXk2phE7yDzNo9Mk/1C3iHe7/Yla
X-Gm-Gg: AZFdTZdEi/2CR8G7Ad95vhivGznyaKMOdjqzgdf+QIX4/RHLJeAD7OdZn0FrUkJDz3G
	fEhW5zp/voPsZza13Uz6OajoaRGmiHcYsV03NZRSJ9m2VJNYI/vzTulsTALUgtRvfxfGVA7FgYW
	OujBgeCuu1ymKQ01NtgJa6JLo941w8TkSIrVbkZ24nIbIcGZcVlEIKZ4IkbKp0SvZRhR67NTfNi
	wZZT8+UUwGNN1wFq8PslhltkcN9PVjaCN4TJf+OBCnEJYYr9TeJD//ab7nfJMwq+zUJmwyFSUF3
	71fu1o/y8RpWaL/BouTvC6RiLPhIDRq5U9h4nq0p9zidqwWhHpPa5Fl+v6lZWKKxDp81Qpe/Pzv
	8r3oj06ePxuQWl/iLYPOjBYeY1a/dy32oMtVB/lhPrRf1397U7jybHEO0V4ryWxS5Zcgz5SWzNC
	l2sy/YHYrzJZuHCo8AuGJlSuh+EVzAPnsR3zwkIsa/Mov3z5JCPFa2IzQZKEB+/lOLE4IGIlui+
	LtT1aAIYeSHnLPiLFkeMnELc0D4L3fwd0gCKtIIQp2SOVKBrQCqdRfjYxeSc9ICS8e1dIvYyCS2
	lj2M+x3OfTFtbQ0FtwWhUrTTL+krL6fFkiZkDg2tOSWkKHt7ezxrggElHTK55D7Q/GB7T46JzBH
	XstCitLDu
X-Received: by 2002:a05:6512:ad5:b0:5bf:d653:ff04 with SMTP id 2adb3069b0e04-5c3861cc211mr2252563e87.60.1796644090636;
        Mon, 07 Dec 2026 03:48:10 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b01e08ec4dsm16871131fa.26.2026.12.07.03.48.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:48:10 -0800 (PST)
Message-ID: <297b742b-3a91-4733-ad27-9e1321195bca@gmail.com>
Date: Mon, 7 Dec 2026 13:48:08 +0200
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
Subject: Re: [PATCH v2 4/4] iio: dac: bd79703: Support ROHM BD7971x DACs
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
 Matti Vaittinen <matti.vaittinen@linux.dev>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kim Seer Paller <kimseer.paller@analog.com>,
 Ariana Lazar <ariana.lazar@microchip.com>,
 Rodrigo Alencar <rodrigo.alencar@analog.com>,
 Joshua Crofts <joshua.crofts1@gmail.com>,
 Janani Sunil <janani.sunil@analog.com>,
 Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1796635514.git.mazziesaccount@gmail.com>
 <02a34b309cc7a7276d5abe3793e329e030f31f32.1796635514.git.mazziesaccount@gmail.com>
 <axaU_7h35oD_UNG_@ashevche-desk.local>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <axaU_7h35oD_UNG_@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 13:14, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 11:34:10AM +0200, Matti Vaittinen wrote:
>>
>> The BD7971x are logically similar to BD7970x. Main difference is the
>> amount of bits in DAC-word. The BD7970x had 8-bit DAC whereas the
>> BD7971x use 10-bit DAC word.
>>
>> The SPI data format differs. The BD7971x requires two least significant
>> bits to be zeroes, and carries the DAC word in following 10 bits. The
>> channel number is in highest 4 bits.
>>
>> Add support for the BD7971x family of DACs.
> 
> ...
> 
>>   config BD79703
>> -	tristate "ROHM Semiconductor BD79703 DAC driver"
>> +	tristate "ROHM Semiconductor BD797xx DAC driver"
> 
> This...
> 
>>   	depends on SPI
>>   	select REGMAP_SPI
>>   	help
>> -	  Say yes here to build support for ROHM Semiconductor BD79703 Digital
>> -	  to Analog Converter (DAC).
>> +	  Say yes here to build support for a few ROHM Semiconductor Digital to
>> +	  Analog Converters (DAC).
>> +
>> +	  | 8-bit   |  10-bit | channels | voltage ranges |
>> +	  | BD79700 | BD79710 |    2     |  1 (VCC)       |
>> +	  | BD79701 | BD79711 |    3     |  1 (VCC)       |
>> +	  | BD79702 | BD79712 |    4     |  2 (VFS, VCC)  |
>> +	  | BD79703 | BD79713 |    6     |  2 (VFS, VCC)  |
> 
> This is an interesting approach, does it look like a table in the help? What if

Yes. I see it as a table, (but I am biased). If you ask whether the help 
is actually rendered as a table in same way as markdown:

| col 1 | col2 |
----------------
| foo   | bar  |
| baz   | baf  |


might be rendered by a viewer - then no. It is displayed as monospace 
text. (Tested only with `make menuconf` from a terminal, which I tend to 
use anyways).

> the screen terminal is narrow, does it look okay? Also it's not how we have it's

It looks okay to me. I mean, rows aren't messed up. The rightmost side 
of the help is just not visible if it doesn't fit. And, since most of 
the other lines are longer than the table (which is less than 60 chars 
wide), the problem of end of the lines not being visible hits other 
parts of the text long before reaching this table. So, if one is 
interested in the help text, he needs anyways widen the terminal to read 
the help.

> done in the many other drivers that support number of chips. Not that I insist
> to follow the style, but just questioning the chosen approach.

I tried a few other approaches, but the table was finally the cleanest 
way to explain the differences while having the part-IDs properly visible.

> 
> ...
> 
>> - * BD79703 ROHM Digital to Analog converter
>> + * Driver for the ROHM BD79703 and similar Digital to Analog converters.
> 
> ...this...
> 
> ...
> 
>> -MODULE_DESCRIPTION("ROHM BD79703 DAC driver");
>> +MODULE_DESCRIPTION("Driver for ROHM BD79703 DAC et al.");
> 
> ...and this have three (!) different texts. Please, unify to have
> the same or very similar one.

I suppose I can do this, although my personal opinion is that this is 
again a _very_ silly requirement. I am wondering what artificial problem 
this solves...

Furthermore and in general, the requirements for a first line of a 
header comment is completely different from the requirements for a 
single line of help-text, that is also baked into a binary. Also, 
requirements for the first line of a config text is different from the 
above mentioned requirements. Finally, even if the text serve same type 
of purpose, the purpose is still different for each of them. Hence, it 
is just natural they _can_ be different, and it would be better if we 
didn't invent yet another "general rule of thumb", just for the sake of 
inventing it. That'll actually degrade the outcome.

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
