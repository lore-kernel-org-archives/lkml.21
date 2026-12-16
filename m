Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417396;
	b=CdxQH7sGltsHxbDi7Y3UI5DFQr5cZG8ar7bKeau5oApDeasQqpytWaiwLiAKz2jC8Lwd
	 T+JWCeNFEX6xHXU39nzyRdDN/Fv+NLqcb+xhN73r33THvsxOdZYzwpOd62sSOo87KetZr
	 OTaQDjB4QrKigbhlFmBZ1fwMNUSJkdKQNeuHQX7mQW4QOT6AZSOzqUW5IhQyDvuEcKtgb
	 3l8iJKAHoEsn35U+uPpKMJE8/ZFuSNwd8hTlr6C9cPUNPfM1169NWLKvoIQeurMaroR4T
	 hZdBXpfpSJ/X86HOtDp+N7OdKYOh0BnnTcMT1UQpDAurduiDKvTYbr5rfS2blgcjvqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417396;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=6M93RHjCdDFdTVJD4LR/oaH40qRlSSJ7cDZM2khhp14=;
	b=FkJ+t/Iw32lnSzlG6tbadSHPoKCN6S5xfW+6rPGIwx2CXY+8Kwh7KG9LeQddQL2m9bBM
	 X+IXlVkdx4WyFmkC9gu5OiicmhB2io0aRim+bCkETjl7vMkh5vSxOH+Z3OUZhwI+rk4Ou
	 RSWd7iHS+d4MrEh3n29Gi9oCANmN7A5f80wDuMCFNll4hGgeuWydLdi7mJS0YzRFhNUe2
	 ySp6Yip4qmkHwbNQxNTwQ+ecWJUbb1ZYcDqjBYvFqBS65DTE5kV55G29gJup8mM/3SJgM
	 tysIAwxA4H4JwEYhM9suuhLMFVoaJvsM+AoZ26cCGSohTspzphvZRuGAC8WUvcmk+Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F24lLiVY;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE9E606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE9E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F24lLiVY
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 6E8F21A1ADE;
	Wed, 16 Dec 2026 10:36:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 305B16088C;
	Wed, 16 Dec 2026 10:36:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AF20E103C1E93;
	Wed, 16 Dec 2026 11:36:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797417388; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=6M93RHjCdDFdTVJD4LR/oaH40qRlSSJ7cDZM2khhp14=;
	b=F24lLiVY8Iv0s5s5PymTx8PcBpcukSBjb/0a46EonEpoBJoaGYbTkfWAbQYp1efyCr0G8R
	hcTX6aW2XiM0R3y2b8b3zehAneMBxsj9zGte9ake2HSyHFyyuauYHScWvQNkSHMtKZZv3t
	fxRET+uGfB6oGE7nmT9rFXVvAx0Ra2KzrgZfZ29/0LoObXWRNwPdAq7VHNSOplUudP01lm
	O3+ThYi21wNLcVCbLDeiU4Rc6PzuuhTWNu0N256GHqR1rQEAYl8CfZcj3OAL4xY0+SENCV
	1Ttkp+kuY6JzdqUeVYAdqm2KyVltkBCValSnc8JLw0lCYrdicZiRVEFbSr0Rhg==
Message-ID: <0a0a5e01-4f7f-4029-8a3e-5fb353ab77f9@bootlin.com>
Date: Wed, 16 Dec 2026 11:36:22 +0100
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
Subject: Re: [PATCH net-next v3 09/10] net: pse-pd: tps23881: Add reset assert
 action on unregister
To: netdev-bot+sashiko@kernel.org
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
References: <20261215-feat_tps23861-v3-9-a6c9edeaf9e8@bootlin.com>
 <179741669685.3136.10508386293296976840@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179741669685.3136.10508386293296976840@kernel.org>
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
> - [Medium] This patch exists to make sure the TPS23881 PIs are turned off
>    before the controller loses power, so that back-powering cannot happen.
> 
> --
> 
> net: pse-pd: tps23881: Add reset assert action on unregister
> 
> This commit adds a devm action that asserts the TPS23881 reset GPIO on
> unregister. The goal is to turn the PIs off before the controller loses
> power, so that back-powering cannot happen. It prepares for a later patch
> in the series that adds Vdd and Vpwr supply handling.
> 
>> diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
>> index 4fb8f72ba49c5..1b868e9aa3be3 100644
>> --- a/drivers/net/pse-pd/tps23881.c
>> +++ b/drivers/net/pse-pd/tps23881.c
> 
> [ ... ]
> 
>> @@ -1470,6 +1477,10 @@ static int tps23881_i2c_probe(struct i2c_client *client)
>>   		/* TPS23880 datasheet (Rev G) indicates minimum reset pulse is 5us */
>>   		usleep_range(5, 10);
>>   		gpiod_set_value_cansleep(reset, 0); /* De-assert reset */
>> +		ret = devm_add_action_or_reset(dev, tps23881_reset_assert,
>> +					       reset);
>> +		if (ret)
>> +			return ret;
> 
> [Severity: Medium]
> The commit message says:
> 
>    "The reset must be asserted to turn off the PIs before powering off the
>    controller, to avoid possible back-powering."
> 
> What turns the PIs off when the board has no reset GPIO?

Nothing, and this is intended as explain in my sashiko reply.
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

