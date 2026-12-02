Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180747;
	b=JLx2zP40awLk3K0/p78p0zvCck76vu3RC+srakm2gJ7bpfyAGJ3XpCCAdn17ocQYg+yi
	 MVxn4TL1ZNKbGcRVgTjBilrDAYyRR64Na8Aju5l3gidh9ftjO6h731CWZ7wM6RJTq6ycg
	 Kc7023AzHN4d9cA0dY2pqsQe9GkLGQUJggQkRvq5hVIegUaVVAuIpMZm5Ka6nPQsyB4IW
	 2o4GiYWIpO2snutzdtToMH9sgJZLsqWegHd38XEw1N3bCaBcY+z9nnbWZnjddKcmLkEkf
	 4s9PWnM6/vqUSYZ74nQPsZdwSfH5y9zEhYnYWigNQsgwbTCHvojMeL6T+GDyWph+Eug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=reqEPGc9eeD5I/31zYKM3jdH+y0PTw0bjk0pxIfzsE0=;
	b=Sz1/t4BA4VdI2W2frZySoB8GrecYKpNzWIjWr09bIMqq5CpydsLDfu2Ho+0cWiFTCAdz
	 pFXoBm6gKtGyUwnx7+hioF9x4nfo6jW2kyXP8fogZeTcdvzWdnaEMS7m1HLD5bII3DOrG
	 jTPjN7UEIn0jVxNH9ZKqti97ASiju5HEoWx6doaVODmCYRCdOykKzdx515oLm+lnZlVLk
	 wxsIsInhYoOJ19i9P6eBJ9cJpgmHfZXunEXbgX5URe60K+d4hMFlvvILF1ssJtwP/2URj
	 F7wDRPYPKWTTK6vPK5WrwQeKMJbVPJMHS9qVHc8UPiEDXvAa7LhlF/ML3/1gPv2HItg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DwwpQkqD;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D461606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D461606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DwwpQkqD
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso5770230a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796180746; x=1796785546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reqEPGc9eeD5I/31zYKM3jdH+y0PTw0bjk0pxIfzsE0=;
        b=DwwpQkqDU2sDoCC6EsL593U7UNnemiCJA6UsXge3loT7S+aWuVxu9TMxoL17q/vqZV
         80ePDBhtfP+60WGIB7mJuR1WSZmc7ioo49xvxuosE/DD4awetpetUBiaHx/3NRpCBuKt
         gyQNZeRHk+2j1wp7uqy87BHPaoZeOQQRFoA0nL4gdbCoQoFn6XvKc9SMUGXXC8xz0tfq
         d0cpZnHdquZqhU2tWkaGV1CvWYE20FUrXQj+aqHMRSpu4oO2Z50kxw9MihUIoz8WyGLv
         gj5BaPgPhxuc5AH+FVRJEkKJWZw2ohXKCFwQcuitXSTh0bcPEBU7ID8CSBENVPuDGWVf
         T5Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180746; x=1796785546;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reqEPGc9eeD5I/31zYKM3jdH+y0PTw0bjk0pxIfzsE0=;
        b=X+YHZfToFVLpo/LBM4FO0LyQu97MWqpsozqZNlkxJFXVoYk3AtdvDwgxjRc2GIlR6v
         xgMopgPwlLqqfn/V/5C8UjFMdwCrNjai4KVwKZ5QL78GXXo+coMDLRBwjwBN8L78zhkO
         bMwd42j8dvINFIsKyt4i2tCmHQDBGvpWutM4+npCf8Z0/fw986K3neq1uJWnzWCFzY1v
         Ccp5NU8YFZ9gBJBvaAgkjQYkJKlRHtiCRoXPKamVG4ooHxVKT8L+ZK5C1MeTXbXuO+sj
         njtqrfy5lmBKQ8SDkSKD7Jy20UQLUhdsOs5aoY45xmfFc2jzy64T3H19jjTegNjecUNm
         8FqQ==
X-Forwarded-Encrypted: i=1; AL+hErFyHYq5utjrWUT1+Q4ZbVQ5DtFCvJT7e5yyeZXRx94BDymujXyXUHDi1cCWgyggqAFqe7BgfcKNYFsMYNU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/u1zQN2TkIlZxuE6qQDfVrqI3et0XwernQolPzE1xyyUO/UPEz
	pv82+rQhfO5qeaWVQSWS+JdWHY/oPyPYZdao9T8JwEtE2Sg3d5QyuFoJ
X-Gm-Gg: AZFdTZdnrQvXHXzRK/wl00HV4J1obKY2UVTmkunUHWu3JkF1tZrRM9KW1TKvsCNsxAR
	ZeY3lVQoFGuyN8nf8RqEZrssXxfKbdiFaU/dBTr6PLtbDttzEnP1T8QXgWlu0G1s+MPZ6XnJSkh
	FgDWI1OjXGkK+wPL61KWsQd2DPz+9hWNG1vhOHrzB/w1kzw2z6BvOEITFFGxErQBRn28+i/rNd4
	ov3Z65YS4zHaC3+PeR/iOdyEzi3VLz2B90TIAm471aYomk5P4tKUezphD7EW9yF8p0OTlEpNsBC
	W9Zx0ElwzlilW604PtVr/86aWc6bR+8WFZye+oDcu8RizkCmeXCjEAGRXrM0UbJ2J1+GZ0nktTe
	Gc/3rhkCC4cG4pRqBrMmaWYfgoq/omVIFZ2eufj/iXy7xuAU4qUwYXNYVc0DGBAAOyn3hp96ayf
	PKFez10Jn1Mg2hSm1gOWS+pRn+ZWlKR/4rwgp6QxOI468OWa+Q1BJro9spCOf14cKLECf35xJm2
	Qo5umEBn+susgbSxkndCHw9pDp28xGWTYZKSpIBVfuEXSF8VlPxGegk+kxyAUAtXZaCx47z+qkS
	NThj+k8Utw2wU5KSFlk9r+EiQEgdoj0M5/rxwZi2Wu+Les+OnAIV9/ifqV4nD6ma4cy7788mdzw
	=
X-Received: by 2002:a17:90b:390b:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b41c56f34amr27231967a91.0.1796180746425;
        Tue, 01 Dec 2026 19:05:46 -0800 (PST)
Received: from [172.19.1.48] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm61139445a91.2.2026.12.01.19.05.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:05:46 -0800 (PST)
Message-ID: <543b7682-b18a-4fe3-be3a-53639c95e43e@gmail.com>
Date: Wed, 2 Dec 2026 11:05:42 +0800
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
Subject: Re: [PATCH RESEND v12 2/3] i2c: ma35d1: Add Nuvoton MA35D1 I2C driver
 support
To: Philipp Zabel <p.zabel@pengutronix.de>, Andi Shyti
 <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Andrew Jeffery <andrew@codeconstruct.com.au>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
 <20261130032346.1720769-3-zychennvt@gmail.com>
 <bfa45b377cccdff79c4d739319c756dcf4b41a31.camel@pengutronix.de>
Content-Language: en-US
From: zychen <zychennvt@gmail.com>
In-Reply-To: <bfa45b377cccdff79c4d739319c756dcf4b41a31.camel@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



Philipp Zabel 於 2026/12/1 下午 06:25 寫道:
> On Mo, 2026-11-30 at 11:23 +0800, Zi-Yu Chen wrote:
>> Add I2C support for Nuvoton MA35D1 SoC.
>> The controller supports standard, fast and fast-plus modes,
>> and provides controller/target functionality.
>>
>> Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
>> ---
>>  drivers/i2c/busses/Kconfig      |  13 +
>>  drivers/i2c/busses/Makefile     |   1 +
>>  drivers/i2c/busses/i2c-ma35d1.c | 800 ++++++++++++++++++++++++++++++++
>>  3 files changed, 814 insertions(+)
>>  create mode 100644 drivers/i2c/busses/i2c-ma35d1.c
>>
> [...]
>> diff --git a/drivers/i2c/busses/i2c-ma35d1.c b/drivers/i2c/busses/i2c-ma35d1.c
>> new file mode 100644
>> index 000000000000..29bed9eb28f6
>> --- /dev/null
>> +++ b/drivers/i2c/busses/i2c-ma35d1.c
>> @@ -0,0 +1,800 @@
> [...]
>> +static int ma35d1_i2c_probe(struct platform_device *pdev)
>> +{
> [...]
>> +	i2c->rst = devm_reset_control_get_exclusive(&pdev->dev, NULL);
>> +	if (IS_ERR(i2c->rst))
>> +		return dev_err_probe(dev, PTR_ERR(i2c->rst),
>> +				     "failed to get reset control\n");
>> +
>> +	ret = reset_control_deassert(i2c->rst);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret, "failed to deassert reset line\n");
> 
> No reset_control_assert() probe errors after this, or in remove().
> Is this on purpose?
> 
Not really. I can switch to devm_reset_control_get_exclusive_deasserted().

Best regards,
Zi-Yu

> regards
> Philipp

