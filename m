Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897826;
	b=RmijbZWn8jpaq1vJa7qzB9SzivxumYxlzE5aAtE+19DTiqF6xslEuZKZ5kET513nx3BM
	 odUpl2lBdXjLDviJHVdT/fo9LRCUcf+4UcYS7WLyDiQiTLU+f4d9WP70BsOomMSN42sFF
	 S3+q6NaQKZ0nQjqieiVsqROjfZpsRKTI2DFa7APYiqre+pTPSchdnXKad7jBKyHClYwNG
	 FMArevFzn6Tg6VEQdboH2kNv1/DvavQdv6OISIZYNrLe+7CgKIrKNi2YmfJ61iJqjufCF
	 dpZKuT4VsPf9QxSDlsKUsOu/OPFsE6dq4Ez0xmLARp2yCtHAm1K9wcu7VYxzf3FpuUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897826;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=ieS9O6fSs357iZ1jxeLUfgoc3g3uR6nh8CHVUm1ejXg=;
	b=r6TQIwZgCExqEkY5Ouvk47noaHeA9NI7EQMKlHC9T9LRKgEdzGoyCtk46twa8Mwhopnk
	 oRG+MzMZaexRVEjyEp1+ONqilzfoVxLn3evBYGVtafcZ/Pl4RRKLG7KIk9TeR7Px4RFKk
	 ZHqWqW/MBDAIX9oSnetWHE1sx0plDFwsfqKxkqrlSzag8ozff3F5Pwo4YX5GByVH0H6UH
	 8T5xf3MhhX5Qmyq4tv7diXd6rKy5moacFaNfA5US1zHfbAEIdZ5WPM0bWfMMc9pwFdY0X
	 IL363uVow40B6VRfVlcojGsBmuyt4Y7uSxGZ+g9fCd00ZsEpVe+6zKJbh5gjcVjdPdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=s5dYSCCm;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CFD606A687
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58CFD606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=s5dYSCCm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 7D86AC08CB7;
	Thu, 10 Dec 2026 10:17:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E3475604ED;
	Thu, 10 Dec 2026 10:17:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 842FA11ED1B57;
	Thu, 10 Dec 2026 11:16:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796897822; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=ieS9O6fSs357iZ1jxeLUfgoc3g3uR6nh8CHVUm1ejXg=;
	b=s5dYSCCmfSSM4J9U5ioy9EtBlFFLKiOKeivn45PKM8Jl+by2jLoMvbem1L57VvDBJQUzvN
	bEGoYk/t1QyvPrjgjLQ8AlrXYztEKfm7l61esvZIRV5LdUXUg+bbXfm11KEIT8zZe9CnaF
	HbmNV1d4O4zRuZRcVUtALcpUQ1gNPZl0VwWtiyDZ/dDf22r06lg7vLP2cGuUUqPhSJLjMK
	3upHYPEA/WxK0HhoRUfcszQytQCd8uiy7ppruUTK/QbbVwdb93aoPQl4JIpFh0IrWcOAIb
	uKeoyRFZ80M7GQzkYzsNsJTuhsuTl2U24W1++JKRtpn0vTTvZjqO0Vdyxg+hsQ==
Message-ID: <e6586ba2-dd3e-4167-a6ef-ebc803209685@bootlin.com>
Date: Thu, 10 Dec 2026 11:16:58 +0100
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
Subject: Re: [PATCH net-next v2 8/8] net: pse-pd: tps23881: Add support for
 Vdd and Vpwr power supply
To: netdev-bot+sashiko@kernel.org
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
References: <20261207-feat_tps23861-v2-8-56cd36af4767@bootlin.com>
 <179686506930.3148.9071867293891350714@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179686506930.3148.9071867293891350714@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/10/26 02:11, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] In drivers/net/pse-pd/tps23881.c, tps23881_i2c_probe() now
>    uses devm_regulator_bulk_get_enable() for the "vdd" (3.3V logic) and…
> - [Low] net: pse-pd: tps23881: missing direct linux/regulator/consumer.h
>    include
> 
> --
> 
> net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply
> 
> This commit adds devm-managed enabling of the vdd and vpwr supplies in
> tps23881_i2c_probe(). It also moves the 50ms post-reset delay out of the
> reset GPIO branch, so the delay now also applies after the supplies are
> powered up.
> 
>> diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
>> index 8348545dc7ad0..be65bdf7b5467 100644
>> --- a/drivers/net/pse-pd/tps23881.c
>> +++ b/drivers/net/pse-pd/tps23881.c
> 
> [ ... ]
> 
>> @@ -1462,6 +1463,12 @@ static int tps23881_i2c_probe(struct i2c_client *client)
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
>> @@ -1470,17 +1477,17 @@ static int tps23881_i2c_probe(struct i2c_client *client)
>>   		/* TPS23880 datasheet (Rev G) indicates minimum reset pulse is 5us */
>>   		usleep_range(5, 10);
>>   		gpiod_set_value_cansleep(reset, 0); /* De-assert reset */
> 
> [Severity: Low]
> This adds the first regulator consumer API call to tps23881.c, but
> the file does not include linux/regulator/consumer.h. It only builds
> today through a transitive chain: linux/pse-pd/pse.h includes
> linux/regulator/driver.h, which in turn includes consumer.h.

Ok I will update it in the next version.

> [Severity: Medium]
> Because this uses devm_regulator_bulk_get_enable(), devres will now turn
> off vpwr and then vdd on driver unbind and on every probe failure after
> this point. Is the chip put into a defined state before that happens?
> 
> The reset GPIO is requested after the regulators and de-asserted here.
> Nothing asserts it again before teardown, so the devres release order
> would be roughly:
> 
>    pse_controller_unregister()
>    reset GPIO put (line keeps its last, de-asserted value)
>    regulator_bulk_disable()   (vpwr off, then vdd off)
> 
> pse_controller_unregister() in pse_core.c only disables the IRQ, cancels
> ntf_work, flushes the power domains and frees the kfifo. It does not power
> down the PIs through the chip either.
> 
> Could this leave the host driving the active-low RESET input high after
> VDD has been removed, and back-power the chip through its I/O pins? Could
> VPWR also be cut while the port registers still show ports powering their
> PDs?
> 
> This path runs on unbind. It also runs on any probe error after the
> regulators are enabled: -EPROBE_DEFER on the reset GPIO, a wrong DEVID, a
> tps23881_flash_sram_fw() failure, safe mode (FWREV 0xFF), a
> devm_pse_controller_register() failure, or a tps23881_setup_irq()
> failure. It only affects boards whose DT describes real switchable
> vdd/vpwr supplies. DTs without these properties get dummy regulators.
> 
> Would it make sense to register a devm action right after the reset GPIO
> is acquired? The action would assert reset, and ideally also turn the
> ports off. Devres runs in reverse order, so it would run before the GPIO
> is released and before the supplies are disabled.

I have already replied that the RESET input is fail safe in last version 
but well, I can implement this devm action anyway to force the port to 
be turned off.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

