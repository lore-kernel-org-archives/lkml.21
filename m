Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976947;
	b=Wog2ZKgu5tL6LvWq5hCQ+7C3AVwUzSp0vbckw31LPrb4N8l3Yt87hh+OgWxF2H5e1Tvp
	 KpiNMeLjOCnRohjrQHi/TIecm4KORJYWuw38CwezfhvL9pjktzOAutN3TDfCWWfSbEvTz
	 RqIMC1EeKGZCF88BHJvnYlbrgFYBQzEpJSCsEE32TMDiPMRDHf/9fBDq2IF9gFaZQIPqV
	 6QbMTiyRqvJ1sTO/fFE3HxTQA42YSa0izyzH8DBHU7oD+kEU5HGWW/ob2/EGrU+2KNTtN
	 7Th/iBJ0Axn3H+YDIgJnlIqXPkPVlEhv8ZSpG+IMc+E+33DEqJoXXNh/Jxzbstvmrjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ubNM5hKKsTdI119CODR1nUstTU1E+7lRmYY0cDC103k=;
	b=cn6QI3Uler58ahopjCDs1NZLOQN8e4saBaupGTH2KAApriYHLjrru+dLX/UlsAqK/n3F
	 BAzpfYJxEotcWSTg8WKvMvLl/8D6wgu/gOZk+JT78fhftkS3yOOKyLzM32FgMAPRcagmE
	 0dydq2Qy5WS0ylUOFilJVGAfn8gJ3H0pgE6o6K17l10QC1fw6zEHV6hMR2FbvV0PV4zrE
	 PHhx8aZkGCX4Psd9f5kMn1xvkMw9BDhQ5vyLP+aSZDhl9PocGwPiEvXCl/5qo1asmFxON
	 A5irAAAfPzx6xR3oyLscrz7N5HmNpW8D6Q1oFAGXowBrR/IYQwgTVCzjpoLDGjArnAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BOkSHd5N;
	arc=none smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02235606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02235606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BOkSHd5N
Received: by mail-oo2-f3.google.com with SMTP id 46e09a7af769-8459f7bc7c0so205017a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796976946; x=1797581746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ubNM5hKKsTdI119CODR1nUstTU1E+7lRmYY0cDC103k=;
        b=BOkSHd5Nim50UmMY0AMFLr6EtKkbC+CLvxgkfNhGt8z+IzuyvVhunmKss4gVa94ZYm
         CgUSxQqi9EnTvVdoIWaykl3o+ZpM9oRt5XcCtTP/I5Lly3OGFPbdELV40zUOZriveUVj
         KNgF6WXdbLOLbvR5LPjBPlWZfUrZBZ3CQM5cr7kT5LXJipf2xklfh8H+c13zBAzxwyvV
         cm2xKYc+gaNg7gP/Ff3n8cofB2WdHUso6Yn9ehW9wET9pCmFNQEsbZvxpFXUX/6VI0//
         6yhPORhoPqqEC7vnT4pSFUuXxJBtTXGnDtqIpRfS6Qs6pUOGfdXH0AibvZCVWkckLaY9
         bv2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976946; x=1797581746;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ubNM5hKKsTdI119CODR1nUstTU1E+7lRmYY0cDC103k=;
        b=gMTbKp8ALrJJnT70dqm26pQkSSBi3j9bmS7RaLJwoTevGuu6YWHz8zAnBgMFDsqekm
         G/XPpKyoq7kyYBSOSlBLZpoa93qKbatsKV7P7bUTQuSp0l68sDzyqBW8qDEueTLaoKX3
         lSCXhKdvf0xX8LcnQj61QIp9GvnX3qG9s7tUySuI4Q/lbsDuJnur0I8W6D2hYsPDjDvX
         Ta/6Ta0VyXrmT/HKxOjpOT4I3i1o7RIDFXRuDNfTQcaR9Cf9U0Z3Kq8i45qdbMVfpl/g
         3v8eyTnPMRVkGjeApwf8U0mBySR5lKZhits8E0bYwXv/BxQ/J1Ubk78pIiXLKN0V/LXJ
         Ev4w==
X-Forwarded-Encrypted: i=1; AL+hErH4PJhXqcZP38gkpTdVF+5q3VnIUVY2oZ/nH/fChI0XSpI4S9cLmzs9XhbB9zW+StRq6XsoNUcMZMz5Zhk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pFJapUukJ2jmVh8fb/G6uoVOfjOu+MAHJRwBg8BFqAcaqRxjD
	d/bvnAmXn2cfwNJ98xpsmHQ3n4PRkVsUazwkoflBg8bJPNXocJ/yayC1
X-Gm-Gg: AZFdTZc5zrMbykxJQE5Q6JgmCU2xXUPJQ0B8/9MUvwGebX3ivOCbW+cs61ijgY/6qWa
	8Pk8BUl7g/S81T8bCHaA0u4xZ+Jk0Fjsn4ANLySAS/ZRw7gus/zNUyBs3iLyak26ZawgcE7it9C
	6mIhR4eAfyN5EqmJK6fj8KZMN1AnXjO8kdiPJ76N+gAV6Kj5JaalE5OrMlSQQxxKDKYjuwlkoI6
	cegJNrVpapcaW/YWw+EROYM5/gN0Gc4Mmdb6ZzkEfWTJ5GgxvUr/BHUv1UQI71d/Nn5sMbQD5J+
	PpQrvJUSnHIbc7HhNiNxVYc9SE4Lb4GQc+9Xq1yAF/RqB0DJHMpEvhY2DXS15HsIym/XJFZwmUo
	P4MIL62T5c7YXkvqWl+Qf9Y+sRBAKE5KAVDh6eSUDZZQ0V3qTIU5jetOwPaIV8GZeZhqI4IcMDA
	AuhHdGlYlWMsdixRj72Kcrz46ZwAlpAkNLAxzXdTyBOxSH6jSsbAf7k4p4T24smxa3UxorTL/hz
	N8071FZw9r9rf/gCOenPxfQ+SqKo57eZhP4yiol5rIyNhwecbUHUm4MJ2pGAhaPznIY+o+SDNiQ
	0Sua6DIAammqIZZ4HydPHpQpibV1ovxt
X-Received: by 2002:a05:6820:221a:b0:6f4:9618:bada with SMTP id 006d021491bc7-71c4cc27390mr1365950eaf.0.1796976945780;
        Fri, 11 Dec 2026 00:15:45 -0800 (PST)
Received: from [198.18.0.1] ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507db1ffsm1120115eaf.13.2026.12.11.00.15.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:15:45 -0800 (PST)
Message-ID: <fbffb4c3-4980-4c7d-b57b-f9690a6d69fc@gmail.com>
Date: Fri, 11 Dec 2026 16:15:40 +0800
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
Subject: Re: [PATCH v2 0/5] gpiolib / reset: resolve GPIO specifiers via
 gpiolib
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Linus Walleij <linusw@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Krzysztof Kozlowski <krzk@kernel.org>, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261205064355.137581-1-cyan2254650260@gmail.com>
 <bzfl2kte6xd2jhxskzqwnfjzclkrarnjngfxilijusxjfba2eq@cve7m3udcghy>
Content-Language: en-US
From: Pufan Jin <cyan2254650260@gmail.com>
In-Reply-To: <bzfl2kte6xd2jhxskzqwnfjzclkrarnjngfxilijusxjfba2eq@cve7m3udcghy>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 10:49 PM, Bartosz Golaszewski wrote:

> On Sat, Dec 05, 2026 at 02:43:50PM +0800, Pufan Jin wrote:
>> As discussed on v1, drivers/reset/core.c should not call
>> gpio_device_get_chip() or chip->of_xlate() to parse reset-gpios
>> phandles.
>>
>> This series moves fwnode GPIO specifier lookup and translation into
>> gpiolib:
>>
>> - Patch 1 adds gpio_device_find_by_fwnode_args() for OF and software
>>    nodes, translating specifiers and flags in gpiolib.
>> - Patch 2 makes swnode_find_gpio() match a consumer's parent
>>    gpio_device when its fwnode matches, so multi-bank controllers sharing
>>    one fwnode resolve the bank selected by of_xlate().
>> - Patch 3 updates gpio_shared_dev_is_reset_gpio() to match the
>>    reset-gpio software node offset against entry->offset.
>> - Patch 4 makes reset-gpio read fwnode_reset_n_cells from platform_data.
>> - Patch 5 converts __reset_add_reset_gpio_device() to use
>>    gpio_device_find_by_fwnode_args(), removing the #gpio-cells == 2
>>    restriction for devicetree providers and the flag check in
>>    drivers/reset/core.c.
>>
>> Changes since v1:
>> - Moved specifier translation from drivers/reset/core.c into gpiolib.
>> - Added support for non-2-cell devicetree GPIO bindings, multi-bank
>>    single-fwnode controllers, and OF flag conversion.
>> - Updated gpiolib-shared reset-gpio matching to use entry->offset.
>> - Derived fwnode_reset_n_cells from platform_data in reset-gpio.c.
>>
> In general, I think this is a good direction. The fact you present two users
> for it is an additional argument in favor. Apart from sashiko comments: I
> would love to have the new API be a bit more high-level, something like:
>
> struct gpio_device *
> gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
> 			      const char *propname,
> 			      struct fwnode_reference_args *args,
> 			      unsigned int *offset, unsigned long *lflags);
>
> Where fwnode is the firmware node *referencing* the remote GPIO
> controller, propname is the name of the reference property (for
> instance: "reset-gpios")  and args is for storing the parsed reference
> arguments. This way we could move the parsing of the reference into GPIO
> core as well.
>
> I would appreciate if you could include kunit test cases covering the
> new API.
>
> I'm also Cc'ing Dmitry who at some point proposed something similar.
>
> Thanks,
> Bartosz

Hi Bartosz,

Sounds good. Moving reference parsing into gpiolib via
gpio_device_find_by_reference() also fixes the Sashiko comment about
dispatching on the consumer fwnode rather than args->fwnode.

For v3, I will rebase onto gpio/for-next, implement
gpio_device_find_by_reference(), address the Sashiko findings, and add
KUnit tests in drivers/gpio/gpiolib-kunit.c.

One quick question before I send v3: should the API also take an
unsigned int index parameter, or stay index 0 only? I will also wait a
bit in case Dmitry has input on the signature.

Regards,
Pufan Jin

