Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663767;
	b=nwSQon0uOg2xIaWNl4TMy+TIZi9dck6OgMcftJgQm0Sv6Ijk5ElhZPykPIKvjHv1VKBQ
	 luM5UR/fqx26NuF6T5aZkgDhDORnwa4Oc8oFuMcT9t5JXRZ8lhdlDnZ+yFaWSgYnqhN3K
	 q+yT5t9hmsLE4DNcrXtNH0Lxq3i9XFDJbn35X6WCQly0cKUU3FT7qafmaLpsxGTAKJI8D
	 5R/4MoMPdzz0kp2CoczMvNV7HxzQ7RDHdKBey1yWxDng2L8YiWIxXOrRNhCZ3AB2o6e9F
	 gYcY4g/SceYKxQaK3bYGnLsjZxY9601YvpaJyUYN2AmmzBtjfVhDRCJUvwArg+ezwRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663767;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=y2jOlSUMj5w8DOKdmYdMr4va+8Y9qiQhQvDZBiTZqgI=;
	b=QMB6PhYY5ajThNdtCXEkOKcrL6luXYrfPdxOj1WTcG7dJLBIyha8GBxJ1p4ybqyt3lkG
	 wsFnhVYv/DT/CKWYXl6LsBBO17YTiCuVfiEMFALd8gVfcC/r2jnCVyNtAoyAVepGeaXmk
	 jb32av+Mx1xoqV1WAyvqOqXrc6jSk0xtbwPvy5shxCmJc9Q3r7etfZ500O4Z/7BcFoq7O
	 IvVHfxMLs0W/amWcaSn1rCbWdiv9nonB5EwzbIoxYmThswRnnIb3nsocDkU3WTldopKqX
	 DZzjtnB5YVoYUd6G7oXgS64kHlOPZJ8GNnmpxLH5oCcUZ2V53C8W7j5j9vTlFzuBXKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UjkLd8Ph;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=S7pR2UQc;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC24606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CC24606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UjkLd8Ph;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=S7pR2UQc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796663765;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=y2jOlSUMj5w8DOKdmYdMr4va+8Y9qiQhQvDZBiTZqgI=;
	b=UjkLd8PhRjBb5LNZy65z+3RXovDEEUNjvlg+KwyqPpCOg+uInZZnE9xPmENgMG5CQogkPM
	wQJSTXkFBebT7xB009D//KNmH86moqtfQxo58dUOZoJ9Io20chIvaRHdX2sq2wcuwRgNPv
	gpH33X/96Xnshs+kXb4zbKQp7vKKTsA=
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-187-CI7lJzSJMc-jmgTa3_1-1A-1; Mon, 7 Dec 2026 17:16:03 +0000
X-MC-Unique: CI7lJzSJMc-jmgTa3_1-1A-1
X-Mimecast-MFC-AGG-ID: CI7lJzSJMc-jmgTa3_1-1A_1796663762
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99089f9591aso783241241.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796663762; x=1797268562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2jOlSUMj5w8DOKdmYdMr4va+8Y9qiQhQvDZBiTZqgI=;
        b=S7pR2UQc55J5wqoUMLioxUjBPD2CN/VU9xp5Kgq9sNinDjR85dW/zsn610jQpPDLr/
         ZTmZcr7a2D62PqwyrR4CNSmW+CYvIu0ZhzJE94m7nasjaI/ldG3TE6aQRIdVaWQoLCkG
         v2W8ZVHhK9fpqrK65ewRgUf72jq3sJfl1gfeWvuphd4rqFGfRvPzkYJaSym6CXDU6B7x
         ryKhmFwbxGGRDTuE4JqFwXIn2XPiPqWhI/MZE/PArOXRv4/jHleFwyQNIAJmJ+dX5bIm
         B2pj/HYJSL7sVxTtyPzNGBRq1NSPU6C14WYkZJMX04tiBaLuzGgMBhjN9jXTHA3xTiP9
         JRgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663762; x=1797268562;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y2jOlSUMj5w8DOKdmYdMr4va+8Y9qiQhQvDZBiTZqgI=;
        b=ocR2u7h774oqUXinb/vLwTydL7QXv16EV220hG8o5k2dbAYI0UMfb0s/YHusLID0w2
         n9SjW2ESTnMYv7dFMZ//RxlmU6am8pnPzjgKxpEJmIckOUOXjH0u/6twUIAgW8R04SFH
         6kEK+UZEwQpjKkaiweygCiyopVCoT6md/oeXeyhmuuILdECwndKzT4YhkAsMagXd64mU
         zuhrGicgigvb7vtM7hxZq2FO6LiKagA7EzjGI9Bpaj8sGRIGExGku/Lvm7PB7dTxDLIg
         GuszYd4ZdKg+S+FNVf970oY57eFLX9kpPwmU1uKulatk5Gzj3S5cAvRexeuenHcyLhFx
         IILQ==
X-Forwarded-Encrypted: i=1; AL+hErG/zBwlwJSNqXW1h3oz12S6t0Zn10yIaI2dUGqoSSjn7VR1EVhyfu7jzHY1VZ17A9dhKIZu8y6K6zlPAeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpjC1ho+x9GaE7BfqD/5R5u8BlnlG5rSW5HOov9fy5kDRZOuAP
	Se1KBYIYVy6TKlDGYJkq7Yqwj7MAFHmzfl1hnuGhc30ayWgnDqHWEfOJVkcSngCc/38fSQJrpL+
	E5bScuOr7j+KavLQwh3FGEY/rhqz174Q+FIxuY56N4tJJ2DDOozhEmQFeqd/B4LzL/g==
X-Gm-Gg: AZFdTZe4USt7cwxDA+kNegtYoczOOf3HQQVFD67edHz0Mlyq4RqLxy4uZsaLycKtJ/4
	k6qoaKa6Q7bwpNaTUD8Uuvo5fXkwXxLptuX/96u92QLjCIfKy7D76VzObFA9CuA7PhjXeLzT3lZ
	wgZo/YSf7lBHvMvrDm9828lsfheiafchgPtdwbk2IMdLOwnWxJbiYlQsuhijt4UPrvMW7tcmNy3
	0gtE0u/dBd4DaBBmkx48QZfa7NLoWZYPemTsXAZZWgMKgu6cXSfyL3C9ImvbWPk+FZeLsAzfj8d
	jBjkcG2FkXFNFfC2ypQcJzlMAFr4xH7Mdfv8VW8rgcApJPGlj8jNxiD96gtY/CS+oFgLw8t0ZgW
	YoyFvCMK4mAWLI9XS2wxwJA+WGYMlBkV9DEzNgo8ZCT/2AcYaEaDCdiIpk3YZyW93MgsHSTqvrN
	6KMmngHPjAHQwOyQFvyrA1d2b+hw80rPnTnsJ765LdQE4=
X-Received: by 2002:a05:6122:4d8b:b0:5f0:46f8:57db with SMTP id 71dfb90a1353d-5f046f8818cmr436762e0c.0.1796663762246;
        Mon, 07 Dec 2026 09:16:02 -0800 (PST)
X-Received: by 2002:a05:6122:4d8b:b0:5f0:46f8:57db with SMTP id 71dfb90a1353d-5f046f8818cmr436743e0c.0.1796663761781;
        Mon, 07 Dec 2026 09:16:01 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d39fcccsm6779789e0c.6.2026.12.07.09.15.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:16:01 -0800 (PST)
Message-ID: <67c3dc6d-d3a1-4668-bdcd-a99e09fd06dd@redhat.com>
Date: Mon, 7 Dec 2026 18:15:58 +0100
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
Subject: Re: [PATCH net] net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic
 power management
To: Jonas Jelonek <jonas@jonasjelonek.de>
Cc: o.rempel@pengutronix.de, kory.maincent@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 russell@personaltelco.net
References: <20261129234635.3357243-1-jonas@jonasjelonek.de>
 <20261207121314.51890-1-pabeni@redhat.com>
 <5d88d2d9-e642-4178-ac0c-43827160c1d4@jonasjelonek.de>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <5d88d2d9-e642-4178-ac0c-43827160c1d4@jonasjelonek.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 13:21, Jonas Jelonek wrote:
> Hi Paolo,
> 
> On 07.12.26 13:13, Paolo Abeni wrote:
>> This is an AI-generated review of your patch. The human sending this
>> email has considered the AI review valid, or at least plausible.
>> Full review at: https://netdev-ai.bots.linux.dev/sashiko/
>> ---
>> --- Patch [1]: [PATCH net] net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic power management ---
>> commit 7275aa2ad476a8b502987cb485c3135f0a78be13
>> Author: Russell Senior <russell@personaltelco.net>
>>
>> net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic power management
>>
>> This commit adds a SET_POWER_MGMT_MODE command to both dialects: 0x17
>> for Gen1 and 0x10 for Gen2. rtpse_mcu_register() issues it to put the
>> MCU into dynamic power management with port priority (mode 0x02). Probe
>> fails if the command fails, and the mode is selected before the
>> disable-ports GPIO is deasserted.
>>
>>> diff --git a/drivers/net/pse-pd/realtek-pse-mcu-core.c b/drivers/net/pse-pd/realtek-pse-mcu-core.c
>>> index c70b09ca20122..e382045932e9e 100644
>>> --- a/drivers/net/pse-pd/realtek-pse-mcu-core.c
>>> +++ b/drivers/net/pse-pd/realtek-pse-mcu-core.c
>> [ ... ]
>>
>>> @@ -369,6 +373,26 @@ static int rtpse_mcu_set_global_state(struct rtpse_mcu_ctrl *pse, bool enable)
>>>   	return (resp.payload[0] == 0x0) ? 0 : -EIO;
>>>   }
>>>   
>>> +static int rtpse_mcu_set_power_mgmt_mode(struct rtpse_mcu_ctrl *pse)
>>> +{
>>> +	struct rtpse_mcu_msg req, resp;
>>> +	const struct rtpse_mcu_opcode *opc;
>>> +	int ret;
>>> +
>>> +	opc = &pse->dialect->opcode[RTPSE_MCU_CMD_SET_POWER_MGMT_MODE];
>>> +	if (!opc->valid)
>>> +		return -EOPNOTSUPP;
>>> +
>>> +	rtpse_mcu_msg_init(&req, opc->op);
>>> +	req.payload[0] = RTPSE_MCU_POWER_MGMT_DYNAMIC_PRIO;
>> [Severity: Medium]
>> [Finding: main-7-1]
>> [Sources: opus-5-5]
>> Is the global power budget that this mode checks against ever set?
>>
>> This function writes only the mode byte. enum rtpse_mcu_cmd has no
>> budget command, and neither the Gen1 nor the Gen2 opcode table maps
>> one. In the Gen1 command family, 0x18 (next to 0x17) is the set global
>> power budget command.
>>
>> The only budget reference in the driver is in rtpse_mcu_register():
>>
>>      pse->pcdev.supp_budget_eval_strategies = PSE_BUDGET_EVAL_STRAT_DYNAMIC;
>>
>> pse.h says PSE_BUDGET_EVAL_STRAT_DYNAMIC compares "the current
>> consumption per ports compared to the total power budget". It also
>> says this mode "is managed by the PSE controller". pse_core does not do
>> its own budget accounting for this strategy.
>>
>> If a board's firmware defaults to a non-managed mode, the MCU used to
>> ignore its stored budget. With this patch, every probe makes the MCU
>> enforce whatever budget the firmware holds.
>>
>> If that budget is below the real supply, or zero, could PDs be refused
>> or shed? If it is above what the PSU can deliver, could the PSU be
>> over-committed?
>>
>> The commit message says the driver should "ensure that the MCU performs
>> dynamic power management with priorities as advertised". Should the
>> budget also be programmed here, or at least read back and logged, so
>> that the policy is actually established?
>>
>>> +
>>> +	ret = rtpse_mcu_do_xfer(pse, &req, &resp);
>>> +	if (ret)
>>> +		return ret;
>>> +
>>> +	return (resp.payload[0] == 0x0) ? 0 : -EIO;
>>> +}
>> [ ... ]
> 
> See my response to that in [1]. If you'd like this to be handled in
> a specific way, please suggest so.
> 
> [1] https://lore.kernel.org/all/502140fa-a266-432d-ab32-56c8ce898f49@jonasjelonek.de/
I think that the separate net-next series is ok.

Note that at this point of the cycle even this of fixes - H/W init issue
present from day 1 - should go via net-next, too.

No need to resubmit, I'll re-state the patch in PW.

/P
