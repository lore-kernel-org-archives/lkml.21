Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545433;
	b=OQ5/8Fg5ZoDreLjtcEfX/Irh7/aq7TPvAHB4nD6ej7nq+NmYF5JDKAjJRZ9rLHh9H2Cq
	 YOliBG77X76ASMWdgtYrwRY1yctq2jRyS3ieKcz7piEm3YUAduUFdNRIAZByAno/FXGf0
	 hOQJYZ9x8E7ICjkbXiYIHdfQmpSSDRG8vrT+l0cKeifK/9WW0pjzzHJwp97U8t03QYofB
	 v+OgknZ5jdzpnCBAh+efgUCbONcLowKYeekPcfjemmxKM+wD8AC13pCeqAo3O0veT/fif
	 kdICgrhNfcUHcSYCbVZF8fUNXNqQgavLuNm24iLRsSNnXuwN4NfWwWT7ORLD9K328zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z4Ra3o9EJVfXhaKmg3XXlKvX3dxL4CvVFZwEMWy20tI=;
	b=057yx+5HCtngyFPeqVhQhmpZA29vjJojZzTde1lEEpKtQvjbTJGHEvhxFXIWdbncds/6
	 3EveZAAHhUG9RwkLfLrQ5BNb24Idgp5qGIIHhi2jKJNCPqICep4QTVNNV6KRfixikpeYN
	 cbCA+zyokOuqsAp9DjQZfJDzEQ7mR6LEOA1wEraellLe4oBHxCImtqQjZQIbAfgMDOnCK
	 +R0Dm05SgDrKxkw4a6JccsF49tD0WSG63c/6PJ7yVaPKKq18Xbl3siNBZaSntPGxNxCPD
	 iGWngrLxXpZbdFU1gHQu9Vqs3fxOnLMwWJbLO0qOn1smo4SA/N4Zp91+GphX99u0ByA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=XvV57NGa;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BAA606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BAA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=XvV57NGa
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-57e4bd7fb1eso556089b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797545427; x=1798150227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z4Ra3o9EJVfXhaKmg3XXlKvX3dxL4CvVFZwEMWy20tI=;
        b=XvV57NGaqrtdCJ3eOInQ1pgm8ua1/UQTvmLQUMh9SqlyTKuTM72Eg964jWl8Lw9/XD
         ErpW2trXo9Dajj3mO2jFQN9I92z4E5R1Swl1Sim1R7sD+EZ+SHUpDzFkOkTdSakZ+57P
         bYupNh41zrlZOzeb2tSNlaT0Ikgn9VaZIZrC+5/Ajhe/DCBMc38dUSi6Zcthp9FM/UaT
         vRCakDDw15Cz4KaHu6dcB0iH1trXcSG15asaFb9mxoNUQJXW6ntNl0EYMCtPUSfc7xB+
         2aBwCUx6psvjHd0Qka0lfzD+5t7JOt/JoWXMraM3NEgwHGPxG4pfvnwJ7hVwNVDfPwRI
         k50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545427; x=1798150227;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z4Ra3o9EJVfXhaKmg3XXlKvX3dxL4CvVFZwEMWy20tI=;
        b=sl5xKOjYNYEq+LqfjAQD2NyjMRWM6PCC8DZX4gvdKHeuCqmmf2oqIUb3oAzZN2rL9E
         Uf5B6NuNF7IObk5iGh9Jj/PGRxpbcc5YKdIPpW6oLNrZvtiTPeNbGMfdG1yiX3GYHGSM
         4psy/UlnXuxUyq4clqqyjjvw1oo8fVSMg/e5fBFp8UxrXkK8K8x0inBX3nlH7rEUP4c3
         bkmcdePmyN3/NR5OT0jPinlBvm7H1b0Vk8z+snfigCvSBgSsCJ9D+GDYgag7efa0iQcG
         4hicwcEI/k0ajZMcHw51MLzd1kA4TUc6znpJTSbHir7bvzMqDfiTScf0ClKMW3wWK+ie
         FisA==
X-Forwarded-Encrypted: i=1; AL+hErHF7+VPVzsagyz9gqWY5ulJQ8zA6D410Cge4GKAUeeUiBJU20Wb8BfspobnsSo2VXQ5VUisK69pYdeZo9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+EYtC98B0UWrw70MVODP6QwIONvS/WQbf3hR08BgDuWqK+WAv
	jj83/ofwpykzenGRkbOwQJUDOq+N1uDFjvRml6MSqGuQ4LFXmXU7U5fpzf2aOTAPs5Y=
X-Gm-Gg: AZFdTZfYqRE6/2XBZief2Dw7ebMAFLkM13r3N6jbDtiwMx5E+UFlAFMr2gIQICE/kjl
	MgMjAuV687de5zwspZKCyELJUhi4JQqiKwe9o9RT4ube4hBtNRzNQbly0hzIvVrmQlMo1UfcTOF
	Uc1Dq07YNZV68gwKMnxnLQsPB4pGhb8WnLn8HH3nFLpmaHcoC6H1Id50PqEek4jX+sTNsnwFW+m
	WwjOR/zlXRhjW8AFnlXAMpqG7ZWaXvVDEiWPItsQscewMsQfrwkWTjXP6Irv6VGsFtOlhZDFi0c
	2Zmbjo4lSY846I6nX0CnsKmCb8W6ZZizDJqXDS1Rgc6mt97KTG7v9/LrrgWGBNwshcO0dH7FaZT
	bXMYICZxbRJFPgrf7ZXfkWzVxaQONOzbnbIhEvSJKTcLwvaSfy27960oaoaDG5BVS10e7WVR+Nw
	j7qObrlYrhk1HMDOQ+WXgdEHsqSNNeuanSjJhZqYqvuI8tPwlPQKeBEEvAeClS9Dle8PaaLorbt
	0663OGQ42RFTQSSkbPmet/8jStifaSAegRJrvnoqgcseHUqDq1Vzna4ujrniVIqzK9mzNmFYxD4
	sv/89AtvryNoeYo1ZO4iqe3BlnhpOUdReFHVmGHPe44YMM2X7GC6Vw==
X-Received: by 2002:a05:6808:152b:b0:4d6:90f3:74b4 with SMTP id 5614622812f47-5827265e743mr2205382b6e.52.1797545427354;
        Thu, 17 Dec 2026 14:10:27 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043ecd41dsm7637410b6e.17.2026.12.17.14.10.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:10:26 -0800 (PST)
Message-ID: <5738c671-c72c-4bbd-99b1-47369dfd2b73@riscstar.com>
Date: Thu, 17 Dec 2026 16:10:25 -0600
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
Subject: Re: [PATCH net-next 1/5] dt-bindings: net: add support for Toshiba
 TC9564
To: Andrew Lunn <andrew@lunn.ch>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, richardcochran@gmail.com,
 p.zabel@pengutronix.de, peppe.cavallaro@st.com, joabreu@synopsys.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 daniel@riscstar.com, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-2-elder@riscstar.com>
 <7ea35e21-aa5d-4ded-ae4d-fb88d072cdad@lunn.ch>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <7ea35e21-aa5d-4ded-ae4d-fb88d072cdad@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/19/26 7:41 AM, Andrew Lunn wrote:
>> +  snps,tso:
>> +    $ref: /schemas/types.yaml#/definitions/flag
>> +    description:
>> +      Enable TCP segmentation offload.
> 
> snps,dwmac.yaml
> 
>    snps,tso:
>      $ref: /schemas/types.yaml#/definitions/flag
>      description:
>        Enables the TSO feature otherwise it will be managed by MAC HW capability
>        register.

Yes, I needed to add "toshiba,tc9564-xgmac" to a list of
compatible strings to be able to use this.  I will do so and
will no longer define this within "toshiba,tc9564-xgmac.yaml"
in version 2 of this series.

>> +
>> +  snps,pbl:
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +    description:
>> +      Set the programmable burst length.
> 
>    snps,pbl:
>      description:
>        Programmable Burst Length (tx and rx)
>      $ref: /schemas/types.yaml#/definitions/uint32
>      enum: [1, 2, 4, 8, 16, 32]
> 
>> +  snps,force_sf_dma_mode:
>> +    $ref: /schemas/types.yaml#/definitions/flag
>> +    description:
>> +      Force store-and-forward mode for both TX and RX DMA.
> 
>    snps,force_sf_dma_mode:
>      $ref: /schemas/types.yaml#/definitions/flag
>      description:
>        Force DMA to use the Store and Forward mode for both tx and
>        rx. This flag is ignored if force_thresh_dma_mode is set.
> 
> 
> You should be using snps,dwmac.yaml to provide all of these.

Yes, agreed.  I knew I should inherit all these by reference,
but at the time I was working on resolving many, many warnings.

I no longer recall why these definitions remain, but they will
no longer be present unless strictly necessary in version 2.

> 
>> +  phy-mode:
>> +    const: sgmii
> 
> This device support 10GBase-R? So why in the binding only allow SGMII?

There are two Ethernet MACs, both 10 Gbps capable, but their
PHY interface options differ.  Port 0 supports XFI, USXGMII,
2500BASE-X, and SGMII.  Port 1 supports XFI, USXGMII, 2500BASE-X,
SGMII, and RGMII.

Each port attaches to its own PCI function.  We don't use RGMII,
but it is supported by one of the ports.

Anyway, should I simply omit specifying what's supported in *our*
binding and just inherit phy-mode from "snps,dwmac.yaml"?

Otherwise, I think something more like this:

     phy-mode:
       enum:
         - 10gbase-r
         - usxgmii
         - 2500base-x
         - sgmii
         - rgmii

(Should the rgmii option be constrained somehow?)


Thanks.

					-Alex

> 	Andrew

