Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428512;
	b=lYuYXCED+IAOGNHX3xeD5kEOSEtU0FUve1LXifG9ZPqzj+PQMX+ZLCaG2dlf3BGriRcb
	 bypJi5tDOfUgeorBfAi8fAZX3wbHVtS1GGsuKkMASAcBa7dMBAf9qa19O8qs7nMjXweOR
	 I0St6AcOuJLSjPw8qNlzmXgQji0A6NEpMWuFUvULME6K12fUXdItwV/qKI4CextFVdN7j
	 19VzEbPRM+hXC/NB50r5I2jvel3KFl4tN1kvC8du8o5sm2NYHftbdvqAx2RsKWbo/nxP4
	 rlnXhyhFmlqt6048GaHvU9IkMicxHJQzQ6ORKr6ysx2I3YYSwNZJjIZd25AXWwOyzWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428512;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=xIkLe5QZzL78279phR2wNsd4lMGBia/RmGetGDtUWAM=;
	b=I3gMYJDfRiF0jp7C0nebfoUvFJf2qgD475p8eseU635ffSVDT/DEgHQuwJPZ8AnvHlYT
	 GccHdzJh/wNxEPH0hovy8J8lwbwa89i3QNU1j5R10X/A8jpzue/wz6WDN8ot9XtHpfWvg
	 EcnjrF6PsadP7J5nOmMliTbQn5zYppBOZscqEJkX5VbB2D+QgocwTzaKqsQXBB9kRjTE0
	 LLt6Nh0ZQbpp1JoBgqb+eYn54bSDhP9mHvTkKq+63TOYAgsZai8Lc0524KQ45NILVez0/
	 vHJcB+sOUiUs+LtpBiWDPhMHyzayoBaKSj0IUpz4bgefA2Z0EGyj/Pamw+nqWXpUIlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RRijiPBt;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AE1606A31D;
	Wed, 16 Dec 2026 13:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3AE1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RRijiPBt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0053D4E419DF;
	Wed, 16 Dec 2026 13:41:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C619660887;
	Wed, 16 Dec 2026 13:41:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 88ABC103C1127;
	Wed, 16 Dec 2026 14:41:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797428504; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=xIkLe5QZzL78279phR2wNsd4lMGBia/RmGetGDtUWAM=;
	b=RRijiPBt/zuM6cnr0SpxbcrfSJO9k/SxNxG1YWFjzccQ/KM1lH9qy7sDN7kCXaH3gPzB+2
	vzxUWYvrxK7ihrkJVlhuciHdjy+wwjST4vBU9mL4jwwa+vRhMkcp9z5oeoV2seL/7gyjiu
	c/vkkNm6MPo3uJwgz/im1w0ATJTndlw/XqpSrHXxadnIXSFhdKfhkSXegQKlpOeoFBTMrp
	RCSSx3qN+9WKZx6HuP5xlAQZhedHb6DYo31GXu0hnlOy+fUyt3AOsMEPAiNhiG/+ajWBdq
	65TDnsyGHs6sOWhmB7YhSTo5j6dybdICL2bhwrcI7Tq9quJSMpcUYtq2oEPSKA==
Message-ID: <489c27e5-727a-4954-9224-908063c0dd35@bootlin.com>
Date: Wed, 16 Dec 2026 14:41:38 +0100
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
Subject: Re: [PATCH net-next v3 02/10] net: pse-pd: Add a voltage check to
 avoid integer overflow
To: David Laight <david.laight.linux@gmail.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, roman@damex.org,
 maxime.chevallier@bootlin.com,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com,
 devicetree@vger.kernel.org, Netdev Sashiko <netdev-bot+sashiko@kernel.org>
References: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
 <20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
 <20261216132833.54ac9775@pumpkin>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261216132833.54ac9775@pumpkin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/16/26 14:28, David Laight wrote:
> On Tue, 15 Dec 2026 10:49:57 +0100
> "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com> wrote:
> 
>> The calculation of uA in pse_pi_get/set_current_limit() can overflow an
>> int if the power is at its maximum of 99900 mW and the voltage is below
>> 46.5 mV. As the PoE standard specifies the operating voltage to be
>> between 44 V and 57 V, this overflow is highly theoretical. Let's still
>> fix it in the code to avoid such an issue.
>>
>> Reported-by: Netdev Sashiko <netdev-bot+sashiko@kernel.org>
>> Link: https://lore.kernel.org/all/179686506770.3148.2838849342671972061@kernel.org/
>> Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
>> ---
>>
>> Changes in v3:
>> - New patch
>> ---
>>   drivers/net/pse-pd/pse_core.c | 14 ++++++++++++++
>>   include/linux/pse-pd/pse.h    |  2 ++
>>   2 files changed, 16 insertions(+)
>>
>> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
>> index ae31175921a07..515a0e0026cb9 100644
>> --- a/drivers/net/pse-pd/pse_core.c
>> +++ b/drivers/net/pse-pd/pse_core.c
>> @@ -785,6 +785,11 @@ static int pse_pi_get_current_limit(struct regulator_dev *rdev)
>>   	}
>>   	if (ret < 0)
>>   		goto out;
>> +	if (ret < MIN_PI_UV) {
>> +		dev_err(pcdev->dev, "Voltage too low\n");
>> +		ret = -ERANGE;
>> +		goto out;
>> +	}
> 
> There is a check for 0 a bit higher up.
> Why not merge them?
> And put both the read value and the limit into the error message.
> 
> If the read voltage is a measured voltage then I'd also allow values
> that are 'a bit low'.
> It isn't entirely helpful to say 'error' when resistive losses have
> reduced the voltage to 43V.
Yes I know this wasn't the best idea. I will remove this patch and 
saturate the result of pse_mW_to_uA() to INT_MAX directly instead.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

