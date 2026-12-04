Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363916;
	b=4/uBfLTseQv0Zc+JGHQL8DVUqE/wdLXRzi/dn39l5+eEwwLDMIy5UhqQcjXO0X9/CjAs
	 QK43KfS2s4ha4QD3vZLDXFGi1Ugbhv28ycEQyLdYaFsWSXHHTRnoNbVzUQZxdld6HydnG
	 OmJ/YLUQk2345xREK3Hc1erBZ2vkXpKopAviG2tf/YSdi/jzlE2BIIcMYm4KNHHpaASAw
	 PA+jNqwcSPYBUPxQrt545sOiMXAjPFKu53XZHJgQkMjzI6l2ABhg2LVoLB2brsvqHvVBY
	 Q6/fiS2GEPe01bkBY9LC/+NPEHbCSqzu4hzY91N/56czhaUPedTQt1cjuwr169vsopQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=60iDqJyfmcOvT2rglRRRI0RPjqtax3udNgCfrJGnBjs=;
	b=h+q3F2+mDK3mtpA8zLec0zvMBVWbz5Tp7MgO15JJjjMxzh1owoNo6Sy4q6V00Sg3KfH/
	 avX4L4migv6SY8LJ9gCKIqc3wQP4s2CJEYkjIe3NlcDMiNFxvnytVLO+G3xrku/OCoKtw
	 /OVVLW+mXMm+p8wv8/WkmF+NQizsaw+h9yls468thfvjyxZqxzjWtiXHqY+9N2NZhtW4w
	 YqSzCSN0yg6HhxOCT6K9dJ7hMZFuqmmo1zsM/A2zcPtcKUzROPR471C5/L/R+/Fy0sYPr
	 ILnyAjAEUFaFbH50TKfvOqLfLjLck3G5fBMfzoBU6ta46khrBMN0ACdgBMUb5MMQS2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+qdvGEw;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F5A606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F5A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+qdvGEw
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c1a3374400so258731e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363915; x=1796968715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=60iDqJyfmcOvT2rglRRRI0RPjqtax3udNgCfrJGnBjs=;
        b=W+qdvGEwrZ9tU4SakqVGSB+McW/8rJM6J4CR0O84mawIaz0xzZI4XEs2mPrHAyu4UT
         YjL/00QTnOJ4ATKiaiJj+jj61jpAWDE3k9Vunx88RdASCxBdxuL5I5wNqLma5eUlmsI9
         8Bm/TjuLvMi0uyDi2ynOe8692JIg45QTNsxY/1SH3KigItFZO55QPTSnRohtZOiGV4NR
         b3KWfjGNM+qsmZLuBTpVSuej3U+A2wXabRLq7DeAFfoZEQjGGUmaxAnlPKLj7MYpsmb/
         tN0M1ZDrtAaUz2GuZnyDmcxY7uQN2N+m3TRqM9x9pnU7SYqJDR4krr5MF4jQWbW73Gb+
         W01g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363915; x=1796968715;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=60iDqJyfmcOvT2rglRRRI0RPjqtax3udNgCfrJGnBjs=;
        b=DcjwZAX5kmKD8wWhBE3uUIELv30V6IiuLnty9UGsqLhHppA2RRFfmmZsdBWNbppRM5
         jncHkKeAThlS/C4XNxTmxL2TNHite1YFEY3o8SOZSYX8iZGwTkT9kVMRKofXbfFUgUFY
         aBrS7QoOBpyPRY8ysDnHtgZi7wZwY1TXpk88PWkWogcYv/VFbz6tJ5RYQ1TinrlKUKvb
         xHTvfQatDw5JGV9etABm7vZCAjPIFCxgC7ZPjkQ+NslUw2C8Bm4Nv5qWaLAjvZd9xl7o
         XmJMREOS6dDPvj6Tma4uqHsoCLnIEiKdKb7l209mmt27x3vQejpTtkIEcNW64l6E/fnS
         CQbA==
X-Forwarded-Encrypted: i=1; AL+hErGOrcAdm7yPCtB3KzGGfpt/D2f/J7ZOg5EZUQKHtg5Q8lQwJ9WzUKSPvtnD0V87rILqVvDl47b5P+a+hWk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aT+lJdImwFpDvgSrmdQgR9oWer4DVWd096Sn7LXSRDzjWYkqn
	yMa3OZfqC2Kwoq+AMEHOV/cs79HBVE612zR6s3GfEmnxAJuOLY9hs+ZD
X-Gm-Gg: AZFdTZc8czY0zdhEkNgIux9TalGOn7xqiQDVWhucZliHGGNGZdIJRt4mgR0QEpZtyVK
	NTLHyUEh3PdqC14pcH+gVC192wscGBt6TLyAQMtwIC1HWAexK3LfbyJM5rW5D6NVuJ9XIXepUNU
	vcRvDV1btIgmxXK/ddrXB5SBZeyoJSndY97EFkYFUq/CGBj8UVUGu07EY1WM6QpYwY/eiazNeE6
	hsqjR4aVL/vy3UJ0EyLRM6RndX9pTfzo8imUcTKivnx+rJQGZGR7FJtF9zWuYQQ5GquuC81XWNg
	1ah7B5bWjU5HS7smXkQVRv2frS1/xp7qNrXOJ109ken4UtGil+39vN7VxdrJHoPck2kPp45s/Di
	85Hk9l12EzZq8wfkG75xi+D0KkAHBJPK2H/aV8CflbStLQ9I7j4aZEade6GvV19K2KaQv1iyMsD
	RmEqNs3WPIxKukyix7WNZqXPB6zhLWuMECAro5ICb4ygu+v6/XrqqTAD6A7FaueqFXZjljfCpKt
	g6yYwLgZa6cSzp+fNDujPxmWcQMty7imPbBXQCbysjbHDrpXcJa2d4TyjP/fHZy9hdXZl9gTTjx
	qK2EF3DieZi8ZqhQMyZ7eUJUFdf2XgHoyQC47qVMgtQmMr+ox1Pg4RPGo6hRb5KXJP1+ewKekwz
	8RKbTnEfh
X-Received: by 2002:a05:6512:1044:b0:5c0:b5c:4052 with SMTP id 2adb3069b0e04-5c385f420b3mr182906e87.2.1796363914612;
        Thu, 03 Dec 2026 21:58:34 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037d8608sm3921801fa.30.2026.12.03.21.58.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 21:58:32 -0800 (PST)
Message-ID: <5a147154-c37e-4438-86b6-2e4639781f4e@gmail.com>
Date: Fri, 4 Dec 2026 07:58:30 +0200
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
Subject: Re: [PATCH 4/4] bd79703: Support ROHM BD7971x DACs
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
 Matti Vaittinen <matti.vaittinen@linux.dev>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796049052.git.mazziesaccount@gmail.com>
 <dad8730304665b9a8bed56c3b7b5eaf3d58c78fb.1796049052.git.mazziesaccount@gmail.com>
 <axGiSc4pD_tm0lv-@ashevche-desk.local>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <axGiSc4pD_tm0lv-@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 19:09, Andy Shevchenko wrote:
> On Wed, Dec 02, 2026 at 03:39:21PM +0200, Matti Vaittinen wrote:
> 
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
> Subject went wrong (w/o required prefix).
> 
> ...
> 
>> +/* The BD7971X uses 16-bit data transfers. Four high bits define the channel
>> + * and following 10 bits define the DAC word. Two last bits must be zero.
>> + *
>> + * Let's try having the 4 channel-bits as an address and following bits as data
>> + */
> 
> /*
>   * The multi-line comment style should follow this
>   * example. It's even inconsistent to the one used
>   * in the driver.
>   */
> 
> ...
> 
>>   	struct bd79703_data *data = iio_priv(idev);
>> +	unsigned int tmp = val;
> 
> This signed->unsigned trick begs for a comment. It's quite easy to miss and
> someone might introduce some issues due to that.

I was a bit unsure whether to do this or not. With the data-sizes these 
DACs use, this assignment shouldn't really be needed. Still, leaving 
shifting to be done with signed int felt a bit error prone, in case 
things change. If you agree the assignment to unsigned makes sense, then 
I suppose adding a comment is good idea.


Very valid points. Thanks Andy!

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
