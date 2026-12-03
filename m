Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280903;
	b=YM6hX7LtJNUB2rDfeq44wjL6iZgmXwfRncabQj1Y7yXHi0qXRrxakKYo5K87ZAZGeF6r
	 AXQtoCUH8wH2YX5msVZzolFj7bxEVtf7+Q7vyLgPzMwroMrwdYn8a2BC1qHn3wLCx80lM
	 mFTOoR4ssuI5i9M3Wu60sIoecSmtaWR3ElhmUC+EWlfItmz80WWpjrObOC39n6EbzgRYG
	 nXRFRoEqodVVkUH3igRKMt2cw1PjDDtya3aCs7c846CngxUI/whz2z5hCazJpas/lmVGb
	 a7l54NCihpWX1T9HTlMnWBRbCQ/c94Wpk6CD/KEpyNrAeUYx5vMxJXOowGJeZiZMrcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LSa3ZPalZUNTDD4TocONtp9bgK0w3CuqBWjTn7cBiD4=;
	b=rk/6vDkk28gWYP/TosBVm4vJECX5jaMk7cIU3Y+svyz/wLdqq1QjWG79e9ihwd2lxKkc
	 KzynidcPJHchEDzmqwgYxUDHvG1w0bpZaDA0Jwtv5jYXCS6e7FgZMul2gf87PE+3r7c6Z
	 6kpIO/x3wI+IzqIjvw557UV+Dgt9bIbVhMttbWeUwwmqUwvbi/h54vBJ8wnWM47SHi7er
	 06jSX/F8FmrdlcVn185DS6038YeXKUrBr8c9sron010DM7Tfy5mm/kQ/hhurV1QfcWanj
	 SJUrSOSrrutxfdVhx1lmVgtkS6s1jsRfrzT3ho6TTcqPTrcVm+7uYW2qnxAXnoNFIpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B/yZv3x6";
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B56606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B56606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B/yZv3x6
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3adef977ad9so103924841fa.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280901; x=1796885701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LSa3ZPalZUNTDD4TocONtp9bgK0w3CuqBWjTn7cBiD4=;
        b=B/yZv3x6txkwv+qVcp15ObTy8SppoG6RpTXs1lqZkR7qm7P+XivPRvd+Jt+B4f961d
         4ViwhBzGB28BsWCJSiabyI6MR27GKrN7JHWtbDcHIefj6mD2xiBDVTwrf1/NPprhQb9p
         Vy5p0PWt21+GicHPGFYVGP3SBoirAdIb4XuLyr/jVzrCuJ4RNu5E2V2SDAICRvteWBXk
         Ee48kAO0yW29MlP4efsilA7wFNhyFUTpIBHwHBrQsfk6o+5bxiX4M//pZuzlFub9TTrr
         l5gYAxBWCA+gPO8+wstyUu1WF1Xr86qpVT+kUZsdLvV+dS59UFg0jOl0uK/2cmBH34Lz
         51Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280901; x=1796885701;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LSa3ZPalZUNTDD4TocONtp9bgK0w3CuqBWjTn7cBiD4=;
        b=iq4w1fZUnbu05XxfEQU7r64SH/GVyHx9bYOwkgIwN8EF3owqt/zLY3Im+w+N00fECQ
         V4TLDiP6OMUHQCyA+y7+JESu51PhMgr5/2S70T5IHCX2vbRZAj9vFGjUebVJl21IHMqV
         ikEXD5DoQODwP7PsGLl1LJqsefzJ2sx4zQidUFYd3hyWSC8917cPaDG66ksWNW21qsQJ
         2r2EKw3/sywJHsBb6jatwairpNcFDnC+1sX5XQfqnnHH1y+aCn+CQ6hXG4TygloMD/Cj
         TXJueVFUGwm39cJfSoGzPy4VbCGaxw2K7tGqInp61Ebku9Hg3RKwXwd7GWzyebT2WI67
         u29g==
X-Forwarded-Encrypted: i=1; AL+hErH9KbGlmYTYKKAffzDpo7GaRktdcMoaKeoSJ5K6Y8csEXEC11OiWopCwzMD27lfp+yU0JYPsIO8Lc+ntwQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z99sLLBMBIa7UYISQMerCHY/b4eJlL5l5zgXzHDzl4/EHThnFcX
	/Iv11L30qCnG5bTnD5GrD/u2X2zmR3vwoD9avNqBoBngk3v7f6WN7HVN
X-Gm-Gg: AZFdTZf7YqfWPACWra3n2WZivfhHuWXEbNM0CXP23czKJwGHLo2j6bCKVHk/aF8jiEB
	vpwFzGu31lrxJl6XrHwAlmu5IrtQGt4e5c1zv1o43e+32X53IniVZAZJxy+gsGUiLtnIlnD/Wyu
	8HwgYdLmLTavjL/tYBu5ETaZPyUPL64ARC20rsDkD52uHoZCOs4cvyQ7fIK7prrWEUdhzEorQxB
	L+tbwdkaLGiZPFgN9BjU4tOb1mtSPOEncFeiXpsa/pRm+feHxr8flVeZ4C1C2R7wPl6xuypqDyS
	WlgYX43f0W9CNUC99KEJf+w8bmA08kvmCFMS7iPuH6K+Ep2nHSFPZanlFmmVF0wQMuUaHUTswnE
	KPNnu2TI1wD1JeWIJBAPHjF7gPiRi3yFYhsDkXZCdid33BZIdCjdnwXphg+SCtOCCSYD1g4EBwa
	xLttG5RFMUspXWpny6o+r5h/LN/oJHc5ylI99JI5WhCPGwKqE8d5z7fm2gBGrF6BRMruqIcv9gB
	+lAiO3/ZUcixHrqwmvWNZOKValkA9OBxDzLfmp7Vpa6pBmKUrYm/czsWu33O2Ug0kd69GG2hESI
	qe8jL2G/TaeXT6BspUpvJsiqezWFHpeurCU+lRF/zrgHyIgYVM6JFsFIgDnLPf0BJhWl/s/Wgji
	WnbrRJBLo
X-Received: by 2002:a05:6512:114d:b0:5bf:d653:ff30 with SMTP id 2adb3069b0e04-5c1bc6f6ca8mr13957104e87.7.1796280900636;
        Wed, 02 Dec 2026 22:55:00 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c335ff46f4sm5135912e87.19.2026.12.02.22.54.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 22:54:58 -0800 (PST)
Message-ID: <5d4fa0ce-3804-438e-ae07-8418ad00256f@gmail.com>
Date: Thu, 3 Dec 2026 08:54:56 +0200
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
Subject: Re: [PATCH 2/4] dt-bindings: iio: dac: Add ROHM BD7971x
To: Conor Dooley <conor@kernel.org>
Cc: Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
 Matti Vaittinen <matti.vaittinen@linux.dev>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796049052.git.mazziesaccount@gmail.com>
 <003d2b6ccbf816cee396698808555a62cb3068bc.1796049052.git.mazziesaccount@gmail.com>
 <20261202-stingy-hungry-8fe162c0d9d4@spud>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261202-stingy-hungry-8fe162c0d9d4@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02/12/2026 20:05, Conor Dooley wrote:
> On Wed, Dec 02, 2026 at 03:38:53PM +0200, Matti Vaittinen wrote:
>> From: Matti Vaittinen <mazziesaccount@gmail.com>
>>
>> The ROHM BD7971[0-3] are very similar to the ROHM BD7970[0-3]. Main
>> difference is the amount of bits in the DAC word, BD7970x having 8-bit
>> DAC and BD7971x having 10-bit DAC.
> 
>  From the driver there's more differences than this, and that's what
> justifies the devices not being comatible with one another.

Thanks for the review (once again) Conor!

I think the compatibility breaking changes are actually resulting from 
the DAC-word size change. The bd7970x (previous, 8-bit DAC IC family) 
SPI-protocol had only 8 bits reserved for the DAC-word. The SPI command 
was placed in the 4 bits directly after the 8 DAC bits. Hence, the 
10-bit DAC word we have on BD7971x family, required SPI protocol to be 
changed. Furthermore, the size of the DAC-word needs any ways to be 
visible to the users so they can use the full range. Hence, the DAC-word 
change from 8-bit to 10-bit really broke the compatibility.

But yes, from the driver side the changes look following: The SPI 
command was moved to the first 4 bits of the transfer, DAC word was 
increased to 10-bits and it was also moved 2 bits left, while remaining 
last 2 bits are now required to be zero.

I can mention above to clarify things if you feel it is important, but 
this really was required (well, DAC word shifting and zeroing the last 2 
bits was not) because the DAC size changed. Hence, from hardware 
description point of view, the DAC change was the big thing.

> Please note
> that here.
> With an explanation,
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> 
> pw-bot: changes-requested
> 
> Thanks,
> Conor.
>>
>> Support BD7971x by adding compatibles:
>>   - rohm,bd79710
>>   - rohm,bd79711
>>   - rohm,bd79712
>>   - rohm,bd79713
>>
>> Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>
>> ---
>>   .../bindings/iio/dac/rohm,bd79703.yaml        | 34 +++++++++++++------
>>   1 file changed, 23 insertions(+), 11 deletions(-)
>>
>> diff --git a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
>> index 1ec44e62f50b..4a37c7c39789 100644
>> --- a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
>> +++ b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
>> @@ -5,18 +5,24 @@
>>   $id: http://devicetree.org/schemas/iio/dac/rohm,bd79703.yaml#
>>   $schema: http://devicetree.org/meta-schemas/core.yaml#
>>   
>> -title: ROHM BD79700, BD79701, BD79702 and BD79703 DACs
>> +title: ROHM BD7970x, and BD7971x DACs
>>   
>>   maintainers:
>>     - Matti Vaittinen <mazziesaccount@gmail.com>
>>   
>>   description: |
>> -  The ROHM BD7970[0,1,2,3] are 8-bit DACs. The BD79700 has 2 channels,
>> -  BD79701 3 channels, BD79702 4 channels and BD79703 has 6 channels.
>> -  Datasheets for BD79702 and BD79703 can be found from
>> -  https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_converter/dac/bd79702fv-lb_bd79703fv-lb-e.pdf
>> -  and for the BD79700 and the BD79701 from
>> -  https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_converter/dac/bd79700fvm-lb_bd79701fvm-lb-e.pdf
>> +  The ROHM BD7970[0-3] are 8-bit DACs and BD7971[0-3] are 10-bit DACs. The
>> +  BD797x0 has 2 channels, BD797x1 3 channels, BD797x2 4 channels and BD797x3
>> +  has 6 channels.
>> +  Datasheets:
>> +   - BD79702 and BD79703
>> +     https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_converter/dac/bd79702fv-lb_bd79703fv-lb-e.pdf
>> +   - BD79700 and BD79701
>> +     https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_converter/dac/bd79700fvm-lb_bd79701fvm-lb-e.pdf
>> +   - BD79710 and BD79711
>> +     https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_converter/dac/bd7971xfvm-lb-e.pdf
>> +   - BD79712 and BD79713
>> +     https://fscdn.rohm.com/en/products/databook/datasheet/ic/data_converter/dac/bd7971xfv-lb-e.pdf
>>   
>>   properties:
>>     compatible:
>> @@ -25,6 +31,10 @@ properties:
>>         - rohm,bd79701
>>         - rohm,bd79702
>>         - rohm,bd79703
>> +      - rohm,bd79710
>> +      - rohm,bd79711
>> +      - rohm,bd79712
>> +      - rohm,bd79713
>>   
>>     reg:
>>       maxItems: 1
>> @@ -35,14 +45,14 @@ properties:
>>     vfs-supply:
>>       description:
>>         The regulator to use as a full scale voltage for outputs AO1 and AO2
>> -      on BD79702, and for AO1, AO2, and AO3 on the BD79703. The voltage
>> -      should be between 2.7V .. VCC. Not present on BD79700 and BD79701.
>> +      on BD797x2, and for AO1, AO2, and AO3 on the BD797x3. The voltage
>> +      should be between 2.7V .. VCC. Not present on BD797x0 and BD797x1.
>>   
>>     vcc-supply:
>>       description:
>>         The regulator supplying the operating voltage. Should be between
>> -      2.7V ... 5.5V. Is used also as a Vfs for all outputs on BD79700 and
>> -      BD79701, for AO3 and AO4 on BD79702, and AO4, AO5, and AO6 on BD79703.
>> +      2.7V ... 5.5V. Is used also as a Vfs for all outputs on BD797x0 and
>> +      BD797x1, for AO3 and AO4 on BD797x2, and AO4, AO5, and AO6 on BD797x3.
>>   
>>   required:
>>     - compatible
>> @@ -57,6 +67,8 @@ if:
>>           enum:
>>             - rohm,bd79702
>>             - rohm,bd79703
>> +          - rohm,bd79712
>> +          - rohm,bd79713
>>   then:
>>     required:
>>       - vfs-supply
>> -- 
>> 2.56.1
>>
> 


-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
