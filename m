Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022400;
	b=lnj6QLCwJfOrsWenEKldCnjtxCs+Hd+ur7j/0o3Ts5uL8jjr/sv3YAv4J5RWR5WG5oTC
	 pHnGZMXx9LKhw8J3sP9QCm0NY0aEdfnhFjqbvzG85apODR3KZC5YXvv1nqCmBreyFioQt
	 6xHgFYjC9E7B3HzQRNZMLOgYosxL3q2CXxeTGW6uk/Jyml4EgMwMYINM5SUxsRIY8RDub
	 KaTcmkQ26OqWZXUrEIar74AzCwyrl+857JjyBP+3kK63JEBYOk3VAvbnplUmpTYEa5uPO
	 Zo8HLundH86vStdh2HjDspMYkCefQ/tBov2ii6ECMC37CrDikZ3ByhCnzO1yBFQPvvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wUM7U4/rZXuWhYza4lJSbwNESwd0D/5EYQWHlueyUM0=;
	b=ZbfNdcM/++GDhrpXRllJehTUCJzudt8Vo+QoKdSLAxZT0JBFCjD2bRoQ6Iz/wAWMHz86
	 nJgD9y/rWvJnS+vXn5ymoM7Ef8wZSvwdI5GJwN0aLE7XjmaQLjyXa51dPYKQAz6Q0AaZj
	 mTMmY72qMY+ynUmYlnFGATFsKqHmjmD0CSFIHInn8eg4nmLqdRRirDI5qm9d+3CtOUSAu
	 r+VLIlZ4x/oAuLKVaUeVBNU5WVje2DftHQkR42d+gGESxt0gUEVhYgbwcgIALiyv+07Qy
	 hbhgvVqi3klj3owEkem40XoFeRKtz4F57LBr2QDKqlvWjGkSEr88zNtY7J/OVnUIyHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spnYhIfx;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820C7606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 820C7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spnYhIfx
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ae2fb3fe2fso94197431fa.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796022399; x=1796627199; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wUM7U4/rZXuWhYza4lJSbwNESwd0D/5EYQWHlueyUM0=;
        b=spnYhIfx++z8Mn9joWJm0677qAemQ3aZnPo0GsHQyKHRXNakma9XlycsROx6/o684y
         7FSSkdXtuPqy3R1loETrwrZ9sIdic38UwaM1E0lBNt81autMC/WSMh/gexYNAgmk9DS2
         57Gbzuy+MK2lQlaSrDznDgwkfMysfneWzyKukDheuAS6XBkJY99O6eF7QbVh0GiQphhZ
         BMVz+UjuGGIb1+zC/jd18tiyNPIYj+/Y6YC1yyl/Bu2umq/VrvTCSHRmIVyp+kqxx+Ij
         yZWJEJclToUDFOmlLcEXNhu6m+UvnTZOaoMZ1hTJwBKW4IxnXU/Kyx94ZTUfgo0nnjuf
         lYNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022399; x=1796627199;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wUM7U4/rZXuWhYza4lJSbwNESwd0D/5EYQWHlueyUM0=;
        b=bTBGrcRKAyXptgTBAttZov1diCS1Rolti289FvnXBK0FhZdvRLrguwimgmdGS6gKq7
         Km7myiGtUHgAxHV3297MHgcbn4qUqjEYYWRl8KxSjsC+Uqo4CYE635AELv9ghf5hVqk4
         svX/2MmysKj6SwI7X9H7Ya1RDy96t2F7y8olPlBCMpQ0mPGqfYZMRNftl1gVRWAJ3Bc2
         EH1HvAqwJC1VoAcUKd2ym61e8J6ZVDJjBCj1ng90dvyUhUhoICta+5DH1aPaEWIDfk4z
         ViqP+wuw+7ztTdMbdXsRvVxP7mq3SE4GuUodHd7PyOXdbdeQICIgIdn3u3XNjMU24rBF
         ZYIQ==
X-Forwarded-Encrypted: i=1; AL+hErHKQJ32Sp3DCj/8f/kBejQBwpcJSdFwpmoaPmdUZepzPGfdmgIUDZ7pceQ+ZgIO18PUFIDP1p0CQeNK4Gg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sczf6qdPxUM+I3vUB3OutLsHObXu9qHguOmEJlz70eLLsev/q
	VZElCfqVIiKr/JxVW+4keeFbWawbzThu1pW40o0MicrFRy+1I3aDPiZ7
X-Gm-Gg: AZFdTZeVuvGl+UOrUYBrt7G0vAm/srSXe6pH04BqB5LVdsExGI8gM3HSvB0Cgz8Qgex
	HIFwqK3Wna/kpiQTQ/dFixTcoC5bdxjFGPtNkDusS7eQYrkZvqLUitGWURuznWrbpwD/lwCjLHH
	SFAtaqnAr6I1nKC9QZFyN0x5d5u3M/yssus5IBWrnxcLWy0vMlTEjUupsHfrfOvUzU/r62CUysJ
	1D3cmGAlbFNUUu3aSriJNtfYs9bbriysBno/2wa0caztPsj5q83SkNQMX53zUR2GbpYe0gRIIzr
	ykx+dv/sstOTdma6NCcPEDPEuiyWOOg91Yw+zoAOl2E1fSbfos9S2RlnFFpVsZoh08yFByoV8Ab
	/MCnRdcd3SGcrWcKZynv4mN0IlZYtX+yx0rYqP+xt4unSJ7SoIyAQTbHLIG8IjCCZVb3pFpiEU0
	wPH+bFoRa7SHJ5St+6LhQOCdRxWaeIWcMfQeTIzbdWLuFpesw3uvqzIZVwDLcRdgZQlGlwnCMXK
	hWN/++MYoOyySx9ZSXZKz9HF0b75kw+bvjYxA4i5Emx9MfWxYjiLAZ45gUmjdlhk/zsDN9qzlLX
	AuieT4nOeD7rwnGSxyQmGpNtRMqs7GRnRQpYqR0t/dc2fKlClcqCFQfRXk/LPujSJlsjebMRCnb
	tYkoVhzTccQ==
X-Received: by 2002:a05:651c:54f:b0:3ac:e14b:4233 with SMTP id 38308e7fff4ca-3ae7fa6909dmr114780141fa.26.1796022398374;
        Sun, 29 Nov 2026 23:06:38 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8050fd5csm81800991fa.17.2026.11.29.23.06.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:06:36 -0800 (PST)
Message-ID: <8648a626-cfdf-4f6e-ada2-a3970934faa5@gmail.com>
Date: Mon, 30 Nov 2026 09:06:35 +0200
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
Subject: Re: [PATCH] iio: dac: rohm-bd79703: Fix full-scale voltages
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Joshua Crofts <crofts@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <0723d51fa973f0204e1c436c08a784b7b1cca795.1795699121.git.mazziesaccount@gmail.com>
 <3ec029d6-d53d-4cd9-8582-a15cfd3eb4d1@kernel.org>
 <036d044a-67ef-4716-aa0a-cdf3108c12e4@gmail.com>
 <awljZLpARRVUFqbI@ashevche-desk.local>
 <9291049f-987e-4402-b32c-12c33c7aaa33@gmail.com>
 <awly0_hYZ07aeRYV@ashevche-desk.local> <awmoX6cXt140LTDk@ashevche-desk.local>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <awmoX6cXt140LTDk@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/11/2026 17:57, Andy Shevchenko wrote:
> On Fri, Nov 27, 2026 at 02:08:51PM +0200, Andy Shevchenko wrote:
>> On Fri, Nov 27, 2026 at 01:46:12PM +0200, Matti Vaittinen wrote:
>>> On 27/11/2026 13:03, Andy Shevchenko wrote:
> 
> ...
> 
>>> No. There is zero reason to use capitals in variable/member names when
>>> intent is clear. It only hurts reading with zero real benefits.
>>
>> It's clear for *you* or somebody else who is not the first day in IIO
>> development, always put yourself into the position of unprepared reader.
>> SI is known for much longer than computer even exist.
> 
> Correction: SI as a modern system is known from 1960 (updated in 2019),
> but the early prototype was published in 1901 and extended in 1921. The
> whole idea began in 1875 on conference in Paris for the standard metre
> and kilogram.

Thanks for the history lesson :) I didn't know about this. While I 
consider the age of SI system being 100% irrelevant to the naming vcc_mv 
Vs vcc_mV - it is still interesting little fact.

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
