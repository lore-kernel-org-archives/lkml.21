Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922757;
	b=OrovJsYyvXddANh4nAsG5jjAfKMCQG2Rvv3f/iLSf5SWpdJdoeeMqLXaHGuzR2T3FhGz
	 OvAUsDk9VV3ocZPUiudaVB62/mxZ9J0xklMmNQnnQQnwFeinHG09B+mQ+s4yeISSedjRF
	 6NugpHvwJuFZ41EZu7gi+cIW2evj0zgaiwDYMSJPDL5cHYis9a85YNKuD+kaApz8S/myY
	 yruwkqbg6Z/+r3DK2AwHIrRpumW0j4J7iIEujYSKZsq9awPnf/K+WJTdJMAWWNJJUJWuo
	 KMR/Ha+nEwcSQ+Bhla3sQAgbwRwGbf4pMpymJJYVm6Vw6am0Fl89C7tLonwjc1gLw8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922757;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=WCrv/gXbympXRevot1O2GCYRF5226YccqQxsLFNxkhg=;
	b=lekv1/AjFtuEtoeW/+XSTkZ/Yf5GVNYQWxO0S17OLA1w07ZHrSOUAvBd5xqIwVi3Q0ZW
	 qCG2UiArwG8HUH5TIu0FausTnSoeFbN92up1n4jbcvaDCMp2sY77RmP+DM9OXg1lz+wgh
	 gPcDBUS6/QqASYz4suQGv6BsD5FfSfJ2SU5fNDwjMUqJwDXytfnBPe/MEcHvYdaj5rE7i
	 47vecKynhRtbLq4Sa++pNaeOS+8uG3AP8LvUFKsGHeXYH+4cxPTbM+h7rWVUpo4Bzddc7
	 scAtthGEvUhIwDFabjfaYpHYpXvwWrxX9BPLtG8bk0ZNVwz89CpSQvkSA5Uek2wx1Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nUURKY6A;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF2D606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF2D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nUURKY6A
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BDD524E418F9;
	Thu, 10 Dec 2026 17:12:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 720FB60861;
	Thu, 10 Dec 2026 17:12:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 06E2711ED1307;
	Thu, 10 Dec 2026 18:12:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796922749; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=WCrv/gXbympXRevot1O2GCYRF5226YccqQxsLFNxkhg=;
	b=nUURKY6AaBnw1eop/6nqUknPksfDFfS/pEBEmmzHHA5oETCoih9amsiNtkiI0wj+VT0sbg
	r118zyqqmvowA7NkmNRPzTWgoUYfRWeoRbBVNpaniNCW9FZOtvJ8F/Nb/g1UBQQ43v7hoX
	aUH9OUMTzz+0hCC3MC4q2V7r1tU4eKKC/3jwsVTw9t2p9PI9wP4MaOfaFDDAQEXWTLpDc1
	94lIPflWmoUjDdXWGwEzy3m/PB+Bk1gXJUULKii2+hRyWjcYYV+M5a+OJFEa9c90G6Rluj
	vDUgEea2SpnVTacyaW9f6yL74zhJhZJ7vtYOJwCIPhACHacC6+zaWskU3uilLQ==
Message-ID: <c13bed0e-4684-4401-a292-f710de933804@bootlin.com>
Date: Thu, 10 Dec 2026 18:12:23 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net-next v2 2/8] net: pse-pd: Add helpers to convert
 between mW and uA
To: Roman Kuzmitskii <roman@damex.org>
Cc: netdev-bot+sashiko@kernel.org, o.rempel@pengutronix.de,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, maxime.chevallier@bootlin.com,
 thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com,
 devicetree@vger.kernel.org
References: <11b112a8-eb8f-4e6e-a1c0-ca4cafc2297d@bootlin.com>
 <0654487A-D8CC-4CCF-A018-104BD84E6D3E@damex.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <0654487A-D8CC-4CCF-A018-104BD84E6D3E@damex.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/10/26 18:03, Roman Kuzmitskii wrote:
> Hi,
> 
> Many devices can function at 44v or lower
> 
> There are also 24v devices

Are you talking about passive PoE devices?
On these devices there are no standard at all and no negotiation.
Theses devices are not supported with the current PSE framework.
Or are you talking about active PD devices with hardware design out of 
the standard?
If they are out of the standard how can the PSE controller detect them?

>> On Dec 10, 2026, at 21:14, Kory Maincent <kory.maincent@bootlin.com> wrote:
>>
>> ﻿
>>
>>> On 12/10/26 02:11, netdev-bot+sashiko@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found more severe
>>> issue(s) in other patches of this series. This mail is only an FYI, in case
>>> you want to address the nit picks below when you respin.
>>> Low priority / nit picks for your consideration:
>>> - [Low] The commit message names helpers that are not in the patch.
>>> - [Low] Baseline decision: false positive, resolved later in the series.
>>> Pre-existing issues:
>>> - [Medium] Baseline decision: false (pre-existing, speculative, not
>>>    introduced by this patch).
>>> --
>>> net: pse-pd: Add helpers to convert between mW and uA
>>> This commit adds two inline helpers to include/linux/pse-pd/pse.h:
>>> pse_uA_to_mW() and pse_mW_to_uA(). The open-coded mW/uA conversions in
>>> pse_pi_get_current_limit(), pse_pi_set_current_limit() and
>>> pse_ethtool_set_pw_limit() now use these helpers.
>>>> The conversion between power in mW and current in uA for a given
>>>> voltage in uV is done several times in the PSE core and drivers.
>>> [Severity: Low]
>>> This isn't a bug, but this patch only converts pse_core.c.
>>> The driver sites in si3474_pi_get_actual_pw() and
>>> tps23881_pi_get_actual_pw() are converted by later patches in this
>>> series:
>>>    net: pse-pd: si3474: Use new mW/uA conversion helpers
>>>    net: pse-pd: tps23881: Use new mW/uA conversion helpers
>>> By the end of the series no open-coded conversion is left in
>>> drivers/net/pse-pd/. Would it help to say in the commit message that the
>>> drivers are converted in follow-up patches?
>>>> Add pse_to_mW() and pse_to_uA() helpers to avoid duplicating the
>>>> conversion code.
>>> [Severity: Low]
>>> This isn't a bug, but the patch actually adds pse_uA_to_mW() and
>>> pse_mW_to_uA(), not pse_to_mW() and pse_to_uA(). The commit message seems
>>> to still use the names from before the v2 "Rename helpers" change. Could
>>> it be updated to match?
>>
>> Yes will fix it.
>>
>>>> -    tmp_64 = pw_limit;
>>>> -    tmp_64 *= 1000000000ull;
>>>> -    /* uA = mW * 1000000000 / uV */
>>>> -    uA = DIV_ROUND_CLOSEST_ULL(tmp_64, uV);
>>>> +    uA = pse_mW_to_uA(pw_limit, ret);
>>> [Severity: Medium]
>>> This is a pre-existing issue, and this patch didn't introduce it. Can the
>>> result of pse_mW_to_uA() overflow the int uA here?
>>> pw_limit can be as large as MAX_PI_PW (99900 mW). The only voltages
>>> rejected above are 0 and negative values. If the voltage is non-zero but
>>> below about 46.5 mV, pw_limit * 1000000000 / uV doesn't fit in an int,
>>> and the truncated value can be negative.
>>> For example, tps23881_pi_get_voltage() reports voltage in steps of
>>> TPS23881_UV_STEP (3662 uV), so raw readings from 1 to 12 fall in that
>>> range.
>>
>> The voltage can't be lower than 44V according to the standard. If it's lower than that it shouldn't be able to function properly.
>> I will add a check on the voltage read by the pi_get_voltage ops in the core to prevent such overflow case. I thinks this a theoretical bug.
>>
>> Regards,
>> --
>> Köry Maincent, Bootlin
>> Embedded Linux and kernel engineering
>> https://bootlin.com
>>

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

