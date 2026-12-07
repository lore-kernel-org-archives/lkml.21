Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646556;
	b=RGh5e0sGhC31bQk12gwn2bZn/sGskEIKMVi51LyibllGeaussURV77WAeXviAziJl1n2
	 YnNubSsloHLRf2lkHK01M/RcOlpDGQGPTq86vxrEsM7Jw9QG2B4Gi80BB7zIsfTNjS/YE
	 sNyREqXtnz0R9uVfaGWL3hqya1Lk2AIawqR/BYIIUEWHTDZCF0xJJWzveWMUSWrIg4P1W
	 1z7zeJyvoqw1EvJe9sXqz6DwQLRpXIzYs+r5bSb4WesOc8inSArKXbGBlY5cUHfSnchEA
	 IwOMlMz7eiOusHZRjnrE7K8O0/KDwlKd7Ezw/+lwqEsh08dtvmJPj9BCTXoacjd6yiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q8WFwRFkh/tqQvwJHHln1vePGop6SbMBAfgQW0UcCDc=;
	b=hsrubEts7pgJ4KOQa4jKBk3emf5NJdhCztN37QL/pQZ87fjMWcHEzgPErgwSTJ00PPhy
	 8Yv7Ws1RmO0/PWadZk8RrirAtIFmCM5gGR+uyurmX2NlCqWMO2RzQEd/Xh+JZIL1a4eHo
	 LuXpb7ua+fAi8X5hk74wiktioiw7uQBPX6v1nEo+AxX6TIqZBjrMNiwGopTWIL8t1rgel
	 7tzLHAzc9o/canwSb8iriHpAz1c94LMJF1kd10ITLWlHhjnNZCM3r0RlFYoErdfa9Yq5u
	 4WHqof/RmYV6UviTIu7OG3GxZnn6rRbrM2vjEWQftiCo5bW4i70sl5O03cgQebDO4OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFTcvyFX;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E28606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E28606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFTcvyFX
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso3422716e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796646554; x=1797251354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8WFwRFkh/tqQvwJHHln1vePGop6SbMBAfgQW0UcCDc=;
        b=lFTcvyFXUJ2gYo4hA3JPyCDUFoCA+1JrOhQFFV4Cwz4cWlHNhX3k6gV4AJn5Ozv2EA
         Ty7BOD+QuS1tOsrcFOdWjYvRMxekqe67d+hJa6JPkW5cInfDDePHDFm1mamB4tLgF7zm
         JtOLKa0rI3u19q4r7396cKWgWlDC49p03bzheMpARWhwFmNWgEMoA/vIs3dFBkbgfwqR
         XfIOsMbzpRtafnCPDjdX+OZxlXUlhyzHWFXL1RIhZQa75XYS6DWS53PjpmUkqNJ8BaLu
         93jK1EbR1K9pk+N+c+Bu6jgbHylAVcWOz0k1bQbg8ASGzE23IQwga80BhfAV1ViD920m
         E7SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646554; x=1797251354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8WFwRFkh/tqQvwJHHln1vePGop6SbMBAfgQW0UcCDc=;
        b=YD7nD6Wj7cp7TSvJpOUZffKpGvwP3LkGFNnf3kjWut5+mTLR13/tWWiVeftXURMaSI
         fiNYzBthDmKyBYfZPSnEo24mLSSxai6M8fW//dPtEQVHx7PL5T2r1WL/cIzCrHZ2yAH2
         dlK1AvrZy6LlfkcXD4T6aUBZhYKjIIV0sciR3PgSV0jQAOYodXpZyu5D2BXBKH24PYgk
         0b+I7cBFp17ObB/pywSeXKv3HrRCJPen8uaH5q+07NRE82DBbjsZSKPcRv7Bl9eae1gh
         biIJ/Ad6aDkJjViSYGNes/Q+Yle/a7LQOUPxvKAOnu3vj6iXtW6yhk7dwYGucG1MMuUd
         0e4g==
X-Forwarded-Encrypted: i=1; AL+hErEB//fEYPl/Z5rRgyZY25f62/Z4ckYm3hOjOSA+BOp/cQ69l1JCAJNTWrs1uuM7w+XQy8HvxqoG1e99IuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7I7g2TvxN4NSMf5EwOdKC9DyM7dDV8mpgyFQYuHFjki18b/So
	xWQUI37VVxWRbsXHBWlyko0x7IRCKuXGfGeE1gGSqKm6E51NVQ4IijHb
X-Gm-Gg: AZFdTZepNR7nKfFDg2bwSWsJX4zwrmknrzsJ3sE+iSs7m+68Q2vFoylfHCDAw6iVGS1
	QnEpjRxhxs2P6hjZZvboeaoEbMg6ZwVrak0STTuZzYZgh6+7P6+NF0rD0z0qPi800VXF3SXXkB6
	he/11dm1K3e7uh2SK5f8KuyVphDF/nef3iH7kICiVdra4okY3FVbEbrwJCV5FLgHBh2SFo0c69C
	+pyuzsC/1BSI6pi4Hn3l6gD+uqJgA3L8CJRVkkfemWQvBgJkoJqDtgmeNLhz6ZsH6qy4KtL0y/9
	cjZIBQhVaRO8OMDN5yya7NtgFoF8sJTdgsd9OaamgZynG5LmGswlq5ZqHK1B1RsYEdZ7nDxiAxs
	ARPUkR7Bg5+wDngNRRhU+S8l+Hum2wg/AYDzRH4QNq/vtyQGWu0sXQTcTrEPCVCn10F5Y/ChV1S
	9WIHHXCUdaeZ7et8aGhgF2qyFP7ghZH3Tun4QFZxuWA3juNwas9aW/tmn2InNiGZFuptQIV0uy/
	n0TM6wb3CXNugcFumO3iKAkmybbUU01XFzPGLVKX1toEh3WklwElvQz1S2yXHZRl02RxDzuTdPT
	DslU1XWXTiEC1pKg5RvsYxkfTeo/h0B9C0SvwFRilWLuP0eHQmKz6OrrPrwFqpeRqbKtEeozZfo
	lVh6bUMg/
X-Received: by 2002:a05:6512:224d:b0:5c1:5bf9:83fa with SMTP id 2adb3069b0e04-5c38616f224mr2566909e87.35.1796646554365;
        Mon, 07 Dec 2026 04:29:14 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a223e439sm450876e87.0.2026.12.07.04.29.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:29:13 -0800 (PST)
Message-ID: <e6077e77-1fce-4316-8704-06fb04a84071@gmail.com>
Date: Mon, 7 Dec 2026 14:29:12 +0200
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
 <297b742b-3a91-4733-ad27-9e1321195bca@gmail.com>
 <axahl_Ad1Ren2Ytz@ashevche-desk.local>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <axahl_Ad1Ren2Ytz@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 14:07, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 01:48:08PM +0200, Matti Vaittinen wrote:
>> On 07/12/2026 13:14, Andy Shevchenko wrote:
>>> On Mon, Dec 07, 2026 at 11:34:10AM +0200, Matti Vaittinen wrote:
> 
> ...
> 
>>>>    config BD79703
>>>> -	tristate "ROHM Semiconductor BD79703 DAC driver"
>>>> +	tristate "ROHM Semiconductor BD797xx DAC driver"
>>>
>>> This...
>>>
>>>> - * BD79703 ROHM Digital to Analog converter
>>>> + * Driver for the ROHM BD79703 and similar Digital to Analog converters.
>>>
>>> ...this...
>>>
>>>> -MODULE_DESCRIPTION("ROHM BD79703 DAC driver");
>>>> +MODULE_DESCRIPTION("Driver for ROHM BD79703 DAC et al.");
>>>
>>> ...and this have three (!) different texts. Please, unify to have
>>> the same or very similar one.
>>
>> I suppose I can do this, although my personal opinion is that this is again
>> a _very_ silly requirement. I am wondering what artificial problem this
>> solves...
> 
> It solves these:
> - whenever we change one text, we may see that there is another that most
> likely needs an update
> - grep on the tristate makes it easier to find the driver without parsing
> Makefile
> - the same information in the `modinfo` makes user easily to see if the
> module at the config is the same that is mentioned in the module description.

Thanks for the explanation. I don't think I agree with the first bullet 
though.

For the second one, I think it is valid to some extent. I am not at all 
worried that people seeing:

tristate "ROHM Semiconductor BD797xx DAC driver"

and

Driver for the ROHM BD79703 and similar Digital to Analog converters.

or

Driver for ROHM BD79703 DAC et al.

couldn't very easily see they are a match. I still think same part 
number should be usable for grep. For example doing:

grep -RIn tristate |grep <part-from-source-or-modinfo>

would ideally produce a match. So, while I don't agree with the "should 
be very similar" -requirement, I do agree that it'd be nice to have 
similar part number in all of these.

> I do not (obbiously) consider this "_very_ silly" requirement.
> I would refrain from using 'silly' too often, I think you implied
> 'insignificant' which I even *might* agree with (to some extent).

I really meant that _I_ consider this silly. I also explained why I 
think so below.

>> Furthermore and in general, the requirements for a first line of a header
>> comment is completely different from the requirements for a single line of
>> help-text, that is also baked into a binary. Also, requirements for the
>> first line of a config text is different from the above mentioned
>> requirements. Finally, even if the text serve same type of purpose, the
>> purpose is still different for each of them. Hence, it is just natural they
>> _can_ be different, and it would be better if we didn't invent yet another
>> "general rule of thumb", just for the sake of inventing it. That'll actually
>> degrade the outcome.

TLDR; I will do some rewording so that same part-number can be found 
from the KConfig tristate, file header and modinfo. I'll wait for a 
couple of days to see if others have anything to add before respinning. 
I'll add a dt-binding fix-up patch to next version as well (to reject 
the vfs-supply on parts not having the VFS-pin).

Oh, thanks for the review.

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
