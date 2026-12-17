Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465894;
	b=FabqBKy90YJeiz1rsoVlCn+sJbqVryTfddQJ52CT9190u7J77dc0ls3z3Du9ApK12KTZ
	 NjZcU9Jf04CCsSnbUwm0D/X6AmHelmz3gAvMW+GM8S4sNF0jK7Vcjq6cVI4hGX/TuKlJw
	 qFCGsShXrkTX9txnK7wDGIsE6af5g9zLJhafGWfWc9VhqhGehJoHIAY7zVckiM9fQQdAA
	 cmgIxDAaEuCLFIDdc4BAJVkUYn3WRggQ6KAdq0owg728p8ayVmykxtMwXnp+lylJ6jmNO
	 lkDbKhsjdq+nKgil6GIE2f+0zn1DNUgnWzEn1Fl1pqf5IGVydqr7BTGHYO3WCk5SaAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kPorqdI4WqdzGe6NcpPuZ/4Yd3uaCjohm4dVWyj9vG4=;
	b=Nf+Tce9IRw1cV7yoTVqhaCeADIa2pnYfnO6ab7yS+VN6VVz609QLBNS8s95nZ9B8rrW1
	 xwigI+iH9mFcQx31puInxooe1FAZjhiizJGouwBiwYYCcNKY4iZx+bbgG07cc+3bGXUve
	 mZIWXAJW3kqVPiFiQhEvsfTenOds5OHW/9nvKkfoaVZHbcIzOan/c3xQiiASBJrgdP1O5
	 HtcdSBWcRO7Mku9qIvkRgzJubv2l4xUJ8fuyzNU12tKuYF8N6wl9P5T5goTKCsMer6KNB
	 Y9/GbzivEYkOonkbjFKz9d7WhVyTdPxylqwKyB3udDxtNRo9MoXfc8XBtVC9Q2fHJIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=ZboGY564;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0385606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0385606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=ZboGY564
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8633b750a12so60037a34.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797465893; x=1798070693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kPorqdI4WqdzGe6NcpPuZ/4Yd3uaCjohm4dVWyj9vG4=;
        b=ZboGY564/wcrVRZWDX0xTiNaHiwSq8uKwljeo4oG3xvXw/S1GP8BH4Uz1cGnrEplEt
         R7cwx7/62DF4qczOl4ZjQ9BJaYAp9IshK7BdmGLprkhE2vSDZlafI992x25rhrPOWCYx
         Al+wlGKBhqcFa0G8XieFecN6q18coLDIqCTOfpQfDPPD7HSmc7ZAKV9TjafwYfqj56UW
         OY0L40oL5oHOHPbtMvhAzzvusfQUCMF2S9AvMmvoADzGcqMsc3sPeutIUh/w5COKFVna
         QHM7qqY2R3VoG577Nl4EWfcPy9OK54xhQ/ARQxQ4jUv7T8Vcs4N/EA+Cf1COJ1d8zukx
         U1gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465893; x=1798070693;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kPorqdI4WqdzGe6NcpPuZ/4Yd3uaCjohm4dVWyj9vG4=;
        b=pGWJ683z5YQWMOVygkgcYNCB+sts4ToMvqUTaD/mN13MMuQ5nzICxbt1fYBrbHk6+c
         OQltwTfvcqFcyq21GYD/To2XIBiko1bKOqe/3TkaXOQvhPfy4WMW1uOlaUFGYNv3FamI
         1ZzdSVTGiuBmg1ZM4jxGMhHTBrXmzrXFMgAHlr29PfO3WSNh2VUaHcBI5w6pD7LZrqf0
         Nk+oo95BnI1XyIrylaVieGjXKuaLwqbOWNGpJmJuQx52YFxS1z9BZNKUsTcTwynVP/eG
         Xk+8Wuh9J2lDEOyO7NGWrIBIpnjDqKSEugzCSPfWB27O5/6fTQ6U2ijgesfjodq+hPu2
         7yVg==
X-Forwarded-Encrypted: i=1; AL+hErH3R0/hN8wh8LBg20YJio3XaEwqC50N8EImyPs9UQqJsBmo4nVduF+42YuwpbqNrYs8ow5cmyITyj6iySg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKYFR00MEcmiVzEY9Xoe0EbAwUZEaLv/xmhGiU2h22dVJdI9IJ
	wp3onoa2/1+L8MfbKhROh6id0GmsEhQzJZsQ5mvYxCXi5BaXYa3HgSBp8bWgCAttn5c=
X-Gm-Gg: AZFdTZcJZ60D0gOf2g/ko7cG9W+krfYy1ei7OO+oQqTeOWfgf33OwMyJvjIQ9iOzeVx
	sHRQ+6xRHAB1C/p1R4567x0lelDOcFHDkz99FHBYQfoaPVc7dDku7QWj4w69t86mALl9vPyDj7s
	2/YxWO4hihFtOwJddcjWueTZS7ukh007aIC9tvb4tUdDXkp17587dMVe03cQ3bmuj4qz7mYKvvQ
	nLIQ9CuQN/h4TqwCLT0pf+Y7GR9l3WmZQWlhDzPwBykSpqWIz3zddw+kkkp5FxMOaiEJc1axXMQ
	33qZYZ9ssC37eZOCNUi5kkYxOS6vOktuhyHf1bMA/Sy45DD0iius8+aq30N36/dZUD0pqhXyMv+
	5+SCSTtO4PQ7y/RHFn6znkQRwX0hUsRFJI9gOAiu59bN68nXwp8rirNMO3NiejA+i3vtbmpT1zX
	t6EcroQi3TYMrvyT4DRj9jrYHRmYOCG0HcoAGlTloziGrKk6xhJ6XSYSuf3haDZvfHzae4dZWW1
	f6KBmri7X4yaMIibSaF+s5uCzsnvDrCpeI2XJG64QsAJcZ/EbWm36LU9NxShPPqNM+ebO87oqev
	ePOz5jyXS9ijn5FZXRax0cZb0okVuRtTwsikafXMwFth0tSgh2B/0g==
X-Received: by 2002:a05:6830:719c:b0:829:2af1:a07d with SMTP id 46e09a7af769-86630491d5emr201088a34.5.1797465892739;
        Wed, 16 Dec 2026 16:04:52 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm7306289a34.18.2026.12.16.16.04.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 16:04:52 -0800 (PST)
Message-ID: <73e0a4e2-731d-4dff-970c-951ed8a9c790@riscstar.com>
Date: Wed, 16 Dec 2026 18:04:50 -0600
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
Subject: Re: [PATCH net-next v2 2/2] net: phy: qcom: qca808x: Add regulator
 management
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 hkallweit1@gmail.com, linux@armlinux.org.uk
Cc: Daniel Thompson <daniel@riscstar.com>, ansuelsmth@gmail.com,
 donggeunyoo.kernel@gmail.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, devicetree@vger.kernel.org,
 netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261015143849.483339-1-elder@riscstar.com>
 <20261015143849.483339-3-elder@riscstar.com>
 <e5be1492-d646-4233-8845-c0f1b4f2cbd5@bootlin.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <e5be1492-d646-4233-8845-c0f1b4f2cbd5@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/15/26 10:16 AM, Maxime Chevallier wrote:
> Hi,
> 
> On 10/15/26 16:38, Alex Elder wrote:
>> From: Daniel Thompson <daniel@riscstar.com>
>>
>> QCA8081 appears in embedded board designs paired with GPIO controlled
>> regulators for its power rails. Add logic to allow these regulators to
>> be turned on during a probe.
>>
>> In order to avoid the complexity of tracking state for suspend with and
>> without WoL we take a tremendously simple "always-on" approach to
>> regulator management, essentially relying on BMCR_PDOWN to conserve
>> power when the phy device exists.
>>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Co-developed-by: Alex Elder <elder@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>

It's been quite a while but I'll finally be sending v3 of
this series.  It's basically not going to change:
- Adding Krzysztof's Acked-by tag on the first patch
- Adding Maxime's Reviewed-by tag on the second patch

All of the discussion was about the delay that occurs
if any of the optional regulators was enabled:
     fsleep(phydev->mdio.reset_assert_delay);

Maxime thought that value "Kinda makes sense" even though
it might be too short.  I'm going to keep his Reviewed-by
tag, so will not change how the delay period is determined.

Ayaan provided a good summary of what the PHY's datasheet
says for its power-up sequence, and the worst case of
22.2 msec (we'll use 23) should be fine.

So while it won't show up in this series, the DTS file for
the MDIO's PHY node will include this:

     reset-assert-us = <23000>;

					-Alex
>> ---
>>   drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
>>   1 file changed, 29 insertions(+)
>>
>> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
>> index bab26e4c61408..4aba513b9a512 100644
>> --- a/drivers/net/phy/qcom/qca808x.c
>> +++ b/drivers/net/phy/qcom/qca808x.c
>> @@ -1,6 +1,7 @@
>>   // SPDX-License-Identifier: GPL-2.0+
>>   
>>   #include <linux/phy.h>
>> +#include <linux/regulator/consumer.h>
>>   #include <linux/module.h>
>>   
>>   #include "qcom.h"
>> @@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
>>   		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
>>   }
>>   
>> +static int qca808x_power_on(struct phy_device *phydev)
>> +{
>> +	static const char * const regulator_names[] = {
>> +		"avdd18", "vdd", "vdd18", "vdd125"
>> +	};
>> +	struct device *dev = &phydev->mdio.dev;
>> +	u32 count = 0;
>> +	int ret;
>> +
>> +	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
>> +		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
>> +		if (!ret)
>> +			count++;
>> +		else if (ret != -ENODEV)
>> +			return ret;
>> +	}
>> +
>> +	if (count)
>> +		fsleep(phydev->mdio.reset_assert_delay);
> 
> Kinda makes sense to use that delay as a basis, it may be too short in
> some odd cases but I guess it's good enough of an approximation here,
> 
>> +
>> +	return 0;
>> +}
>> +
>>   static int qca808x_probe(struct phy_device *phydev)
>>   {
>>   	struct device *dev = &phydev->mdio.dev;
>>   	struct qca808x_priv *priv;
>> +	int ret;
>>   
>>   	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
>>   	if (!priv)
>>   		return -ENOMEM;
>>   
>> +	ret = qca808x_power_on(phydev);
>> +	if (ret)
>> +		return ret;
>> +
>>   	priv->led_polarity_mode = QCA808X_PHY_LED_UNSET;
>>   
>>   	phydev->priv = priv;
> 
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> Maxime

