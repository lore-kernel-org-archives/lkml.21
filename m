Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417465;
	b=3o/jpcjQfQzWahqD6j+CyuM62aDX4WnS+/LQs0JVOFORJlX27kFFEZ9iD4qjZODRRo98
	 8ucbgRoPbpzaKVKd+He5rKQ09pKA8JXZrNSSeRtFKIsgPk9ljGaEqaOG4UnTiMt404OVZ
	 FZW35ygn8FNoa52+UvUNnkTZS0MsBrk5amDUSmBPLLMJRdmbECZE2h0Y60P5FJ7uV+Bql
	 r9Z6YSyUF07o5Ih0yYoTBbDd+dOSTfQ0XlCRR9MtIYiOTMYgtT6Yn+gb0hI5DxuL397sp
	 P4K35hQa95n0cehpnZrt+3iTtmovN5AT6Q/E1AOt8kZizkLRN6EVTcXTr33viz5hyLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417465;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=a5euym/Vw+qA+lfmiJfc0KbTiuvMcWk+Y7iDfud1Z7k=;
	b=XRGIhv0gpdFFwCCn/y9bHrLEm59hnKc7rwlGUN9MaKMxBOK2ySXA39CH4d96/+qSRha3
	 iZWTFn/A/o93oWJboJSCnYD4nVqA6oO1bw8NK8vqjwt/5qBy5UuMS3HyChpEpi3P6IKys
	 Vwkse6z09+vr7woYxBQYjdH80mqN0sE3gopNdy2q2BFSq7f93NwsU3brPaXDjCUPPU1NC
	 9nPGzAUy8Z9ZQE48dfEbZWov0Pqsr3qtngM8YPFH7tIvoc3+Kf2X99nTPeFxhrpxwtJgS
	 KVIuLseX4juBLpPgJ8DDzAYLihx0ZJYRPnB18Caa80k2QQSn67a6beeC7RAvCDsAYMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OZYOsFkp;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF30606A31F;
	Wed, 16 Dec 2026 10:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OZYOsFkp
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BD73A1A1ADD;
	Wed, 16 Dec 2026 10:37:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 91E3960887;
	Wed, 16 Dec 2026 10:37:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0E4C8103C16ED;
	Wed, 16 Dec 2026 11:37:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797417458; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=a5euym/Vw+qA+lfmiJfc0KbTiuvMcWk+Y7iDfud1Z7k=;
	b=OZYOsFkp5hKyn3qID9aJcKr1oli4IZOOaMHTvSTDWnSq1ubewRVCV2ATGg2KDuTbhbci7Z
	0JEMiRFCOj+G2EKhINj/VkAZ2kuv3dS5pSWb1kt31NrsHRlxFhtX3SWNQlyyJBu1bZMOpW
	BqJRynLKFlANqnx33sBroM2AHZODwv5t9wNK2LmUBMbXbtaLCl+wLvnGo3Qhcn1hs1iMub
	wh/GrvXySpkPg6THaH2UlEVxdRF2tvAuD1f3BX5SF2FdNeRP45ukCIwQufbwPQg2EcZHkJ
	IHYsnvxov2PEj47/AqJC0/UhzwpeudzqXJ2xaiwfMkOLrzaMpCsYdM5IWF7Dfw==
Message-ID: <1e715d70-c2f4-4d68-aa2f-01f74b5110c4@bootlin.com>
Date: Wed, 16 Dec 2026 11:37:34 +0100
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
Subject: Re: [PATCH net-next v3 10/10] net: pse-pd: tps23881: Add support for
 Vdd and Vpwr power supply
To: netdev-bot+sashiko@kernel.org
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
References: <20261215-feat_tps23861-v3-10-a6c9edeaf9e8@bootlin.com>
 <179741669856.3136.3634894959186753412@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179741669856.3136.3634894959186753412@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/16/26 11:24, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] Without a reset GPIO, nothing turns the PIs off before the
>    controller's vdd/vpwr supplies are disabled on unbind.
> 
> --
> 
> net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply
> 
> This commit adds support for the vdd and vpwr supplies of the TPS23881.
> Both are enabled at probe time with devm_regulator_bulk_get_enable(). The
> commit also moves the 50ms post power-on delay out of the reset GPIO
> block, so the delay now runs whether or not a reset GPIO exists.
> 
>> diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
>> index 1b868e9aa3be3..de78cca508772 100644
>> --- a/drivers/net/pse-pd/tps23881.c
>> +++ b/drivers/net/pse-pd/tps23881.c
> 
> [ ... ]
> 
>> @@ -1469,6 +1471,12 @@ static int tps23881_i2c_probe(struct i2c_client *client)
>>   	if (!priv)
>>   		return -ENOMEM;
>>   
>> +	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(regulators),
>> +					     regulators);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret,
>> +				     "Failed to enable regulators\n");
>> +
>>   	reset = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
>>   	if (IS_ERR(reset))
>>   		return dev_err_probe(&client->dev, PTR_ERR(reset), "Failed to get reset GPIO\n");
> 
> [Severity: Medium]
> If there is no reset GPIO, what turns the PIs off before these supplies
> are disabled?

Same reply I made to sashiko.
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

