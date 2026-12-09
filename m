Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844589;
	b=s2+8FpdkHhgeL83mysxKbRK7J3rHLuo0KlB6y8k91gL0nqzcPMEodGZV30bzT+CnDYQi
	 p8M7iMjxixwx1mpf9cfxoowq6PVUWdosRhTmrcnOG27TvqvTvj561y8vjkcPzukLxo9fT
	 +ybSNaiCvhy6JHq0+2nNE7d7dxS82RV67rQm6gUXYPlDgpyC31XukWdGeZo7y/LU5nKdz
	 G/L1pNEbfbe32FcGadVJ/FPal244zaBIaSqx9W2o/6XYcpFh2e9MXNibxRgqkEf4iuQV5
	 tZP8Lgvd0/WF5/3c+dfA6u9vp+o1f0Blja6jWSpLMU9HrwgDcK+OQRVXgpPu+y3mqgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=b0U70M5uG3IFk6pIRw9n1gzoEZJ48h3WDb/WIRKRlsk=;
	b=o0eLezr2CEUlXyoM+uXVv07RvXsHihbaSssD/I90j32pi7E2gjlfmPuHZ1lBiKY9pkGX
	 0kKt03DnbPGz+N7I0JCqG7wBVoZRN4KbguctOiV5GOEuWNgFsc0cz7Dy1vdN9qS4LMzNG
	 vj9Fqc1rhB4ds0a0cjztg/EkP5APFfdiU2ffv1N/k9N+yh+0Rk0L8iiJ1bsAD6ynEyRMf
	 qAA7gRhR9O8INYg4wSIRXktu+UqVB8m13Z7EgLyGOLPbzeh+5rkEGC7XKwA77XxPtPgQA
	 AiSD0CWK/w/6Zwp+agXu+K2ndtlmJGsI2QBa/y9cgVu12AdpNCkthYYetTdcYUlmelw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7UHAXOiZ;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0FB606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7UHAXOiZ
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-48ed0b68895so831013fac.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796844588; x=1797449388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b0U70M5uG3IFk6pIRw9n1gzoEZJ48h3WDb/WIRKRlsk=;
        b=7UHAXOiZLWlUXp//abrEDaFrHzpYvavXtvnpFfhkH2IyAFHYWqKoYVY4RALweGmTN8
         sOI6qmAREYkXpGHwErXrwtLKcMwLIbWhHwKaW5AAkUjomm/LWJVQJw+00NyO6nnpxV7L
         1c6x8SnW8mQa75tRf4mZoCthUIDthqnr4h7kYg1ipGS9IA+gKsmh3EGhsGIDPXAjftl2
         5m6KKbxnuignBxX2Ty2IfLTptLV2p/XEVoDPsGVN2B1TsjdpHP3r8KRGyyXF9xOsEZ8m
         6iPNoOvE6B8sNR9zuQhi3CTD3d9ReLoWNqsTGXwE5KWnNc92dBpjGxhMLb3SB7fNIeUM
         eocg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844588; x=1797449388;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0U70M5uG3IFk6pIRw9n1gzoEZJ48h3WDb/WIRKRlsk=;
        b=jsqiZZHKpUb+u9AoiBNhyB038NIhaxtDxZNlTXutPh7rKQ9QwNPdb7oaL4mvnr75R6
         9X9NUcURozTEuv7v2SK0qpo5d1hWS+NNB+rK/unlUoHd7NJkJgGoYqWIl+3zdzzzjgzs
         Zs+w3kl4iSAkZrsjDieS7QoDDqDC32qv9Tixaqb2CZBn2DnZV8jFygic8rDT5w4Xw968
         9fgci9akqtrCrxa0jwkgk92G6PGDxbBMuQbCwMYHw1skFOIU1A7764+ewhDVSFelpPV1
         pKTZXD11EpYt1HOAuo3tVhef2SONk7As27snVQM1ybBt0pB/zv8NkmSEw6eWZ3crC3K4
         zeVw==
X-Forwarded-Encrypted: i=1; AL+hErGk4pkwTZOAGd+76iGKshPUl9H9Cn9Fm55haJ6slyzG29LnNZP7dkgEC688Ze0e9NMkdIUrPxTclxAZC2g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xME6rxnTVbfe8WPMc8o3RrDyOkam/BMXthaOxq6ghs26r2QKl
	kWWBtEM+S8A+/JhWRvTHTRSCJHl3kVGYHuLM/768dkxpkzlpsBRzThkwDEqL9dXcN7M=
X-Gm-Gg: AZFdTZc+torA6onBe8ySPjO2QevL2dUgb/yrdp9LgahagryNRlmRnF4pA9gV9aljgSA
	id0tR+qrxvcbkvwMrQwN3r6FhynCw9ffTKDvgSj7ojgzh/zYQX0+VXp0T4gCig0GK8HWqVVEEgA
	9yv0klFSnBOFu7IqPucRorYAfmGX5pa629oOrQ/p+Owtrb3cTp27aKYrtNS7ROjmlmJWPktoljC
	FsGrymMZooxFRZF3c742Kl2YC1gzxOm2Ahe1WYzBSCK6tmzgCOyTCGBVEQo3+MgRDuX6WexCHs8
	kCasYWlMt6H/y+QiuFqcdHD55GbBIsxKz/nAFfXMX1uC3xXmMEbrVHmMEMqgEpukYVv7v6w7/9g
	CktQskSgO6umxtx0d65DOCFBoYKQChEAbX41TTjZ7gdkoKYZyPpn8YRgBeyMQcj+P+IBsOK2AEj
	vDiboU7a9/crK97nEkhHI8KuYePuHv0l8XUolhxEgBjwfj22LToWJuvD22YuXc7nBtph2dgUrFf
	FY8QUGfvu2VblGHfQH5vW1/VE0rCksyLJQ/U0ZPIKRah9iOSiW2QGS9gmaBUFV5EagtGxZ6JFKC
	h7rXqjMFa6/3X4M1md/HehjpIGQmmAg=
X-Received: by 2002:a05:6808:5389:b0:576:4595:983a with SMTP id 5614622812f47-57f93e731d0mr3068904b6e.28.1796844588429;
        Wed, 09 Dec 2026 11:29:48 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960d1b27sm2281818b6e.16.2026.12.09.11.29.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 11:29:48 -0800 (PST)
Message-ID: <28ab04f1-8d0a-407b-b4b4-a472412c8654@riscstar.com>
Date: Wed, 9 Dec 2026 13:29:46 -0600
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
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
To: Bjorn Andersson <andersson@kernel.org>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, konradybcio@kernel.org, abelvesa@kernel.org,
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-4-elder@riscstar.com> <axmnPHSb35fUwQDH@zenbook>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <axmnPHSb35fUwQDH@zenbook>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:10 PM, Bjorn Andersson wrote:
> On Wed, Dec 09, 2026 at 08:18:36AM -0600, Alex Elder wrote:
> [..]
>> +static void reset_adev_id_free(void *data)
>> +{
>> +	unsigned int id = (unsigned int)data;
> 
> drivers/clk/clk-tc9564.c:233:27: error: cast from pointer to integer of different size [-Werror=pointer-to-int-cast]

Yes, Sashiko reported that as well and somehow I missed seeing
these in the log.

It's an easy fix, and I'm going to send it, but I already
sent v6 and v7 back-to-back today so I'm waiting until
tomorrow to try again...

Thanks.

					-Alex

> 
>> +
>> +	ida_free(&reset_ids, id);
>> +}
>> +
>> +/* Create the TC9564 reset auxiliary device; called by probe */
>> +static int tc9564_reset_auxdev_create(struct device *dev, void __iomem *regs)
>> +{
>> +	struct tc9564_aux_data *aux_data;
>> +	struct auxiliary_device *adev;
>> +	int ret;
>> +	int id;
>> +
>> +	aux_data = devm_kzalloc_obj(dev, *aux_data);
>> +	if (!aux_data)
>> +		return -ENOMEM;
>> +	aux_data->regs = regs;
>> +
>> +	id = ida_alloc(&reset_ids, GFP_KERNEL);
>> +	if (id < 0)
>> +		return dev_err_probe(dev, id, "failed to get reset id\n");
>> +
>> +	ret = devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);
> 
> drivers/clk/clk-tc9564.c:255:65: error: cast to pointer from integer of different size [-Werror=int-to-pointer-cast]
> 
> You're looking for "unsigned long" in both cases.
> 
> Regards,
> Bjorn

