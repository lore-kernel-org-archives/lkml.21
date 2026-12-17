Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512617;
	b=KpLW+UPSP6FLdTMY4wpOdHHduABABdXS5gAVa4exchkh4CTWPzmzHKOWc5EK6JAs+08F
	 wtesKUcLD297KKhFAN4j4iFci5kwvNKxUsgUkozxnnjUD9252livXFcx2xobXEsuw9D80
	 chHvUL7INFZhdV2DehPmvRvJKJAQ4/dssnNnJLVKyn4mxbzmEp+HPbgMq96jbNXKIS8hP
	 h8sx9ItcddsCqvuL6XALC8C5H4HySx0GFcEQgYp2szdC0CbTjEHaTfxTctKoQxxSe2k+M
	 SP1Px1POoHcfK5n41RxekBFhTyXRPUz7NNbIaLXh0AGpeHzOQBBdCGvcTaUV3ACFRvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=czsgLwVtgJcgiwNSdUwwcb/6J9x1TIEZ4CCmk0r1WuQ=;
	b=ZT9kCvSEqtev3tBupF81mW0pyF3gFjZGb3TzmctXqhTOTz2PwQfKCyV1mO7TCVeIBedt
	 p2F4yPns47/YJo+oSjIbXZHVeaMFHvQhcjdvbrRCFLeq0Toq0Ha/riO7FjZzxqDq6brQQ
	 /X1joYwC59Vw4c2Z3rBQuQmsBWOLPNEp3obEcy4EYuGRaZpAXpa1IRqVKX8nvC9Q6Zo4j
	 z9EyjQiXsRgjB0XamGX/FgDK9yR6N8GKxV3i41P/911FLVMmxZbGlW/FTB5snFKm4GMMV
	 4iGdiO75Zwuh+pfLaOFpYpX4jpwbvQ+kH4kJeP0De8OI/dkuUq3VPMl2gkQLCfAG8aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=p7MZ7EzW;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D86606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D86606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=p7MZ7EzW
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-843b6f8e2c7so460177a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797512615; x=1798117415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czsgLwVtgJcgiwNSdUwwcb/6J9x1TIEZ4CCmk0r1WuQ=;
        b=p7MZ7EzW49j2fBrXCg/q1W1//gY/kw+l/Cc8EiRQshrUM3CCWIMpqvLuWCbzvz07gE
         jN6BQQSarXSoHs0WHgNgHjYo6yQfRsgfNmzTwMJBI9jqI9y5XT/YsOO5KUjs3shwDD8E
         lnfFdKkWOsIDi8+JGoVXpBQD4p/9F2HtXd7iYGdobb/DmpIS1SdH2wJiDifxqg7ql22I
         EhWt01u1nmdae779k/OIIErkfI8gcanCaJ3EHfKm1uue12NYLjKSw+rSK+qWpET4S6Rp
         BihpFJxb3+8YEnPRB+F+XmupKzGWZajX4jTVTbpuu5NemElUlG3PHU1l6wx/4VYrd3Ew
         S9og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512615; x=1798117415;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=czsgLwVtgJcgiwNSdUwwcb/6J9x1TIEZ4CCmk0r1WuQ=;
        b=ab+mc0PXzovezEAbhzop9Do4xWiNmlL6+z5tf6/1P5v7Q4E6m1DFdoQbTOZg2WNPPQ
         M1Fu5NQ9lpVdSDx8CSwVsOzVSLfHecK92Z40T7a/sC29vc8lqnKLQYGUlonYyC9X38zS
         a+1HARzqekY/tG9r4ApuFtfdYKD7EfQdPSRnB+JGVZV77TTH26rmuuMC/hy5Wvx1SBeR
         NFgR2qAFuRcl2TiFmVONtGUr3qU+t6b38wxNt1EEp/SezwX4H+nwYwjJd49vNRblaYpj
         BKIO6jnnD/XQr41Pm+Q15fi5/7wWWDvdpvru8WOyVKzzhgDtbNcsAZqySvmLC/469m5K
         c/Rg==
X-Forwarded-Encrypted: i=1; AL+hErHpsHFSr5QJCF16EyQroig7t2sxy6OG8cAXL9tgEtR5w5so+E7bp9ofAg7XqwOvHpmhoJQb/Qdyiu6k5qM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXZD9NCh14a5LBguYXY6uAl/WNvJl/IiyN4YjrfhZ30HXM+O2e
	TlVhrA2Ji8HvUDcQQV4ddhwEMOkdY5Rqei2vV+z3n5DLX6NzlDsycQVDaKgRiY1t3tQ=
X-Gm-Gg: AZFdTZdgUH+F9rENfDoIyPvr/Fyeztjkzw+q2u8JQGqTYx8qI3xfwWJIoZnHxO+2eRl
	pJxL9hmxD/GASE/TCBjSt9xxJ5xf4ZVCDcCRywplHPrWXFATocOJ5YpQVXAfh6CUeAM0saKzR7A
	Tsmp0C+6VP4TCpMnjohXEMcKqM7HEBWjuOyQnnPMp3oZSdNhQpPAohgrSBW590nZUv1Fe9us7IF
	BTiroAwNNZugytRUXc6CT7N8nqa/686M8nh1/5kZD35HRUNKqGB79X9ZyKvw7eEzu5ftPiKggMj
	nw7shxHfkhGq85B3Zl3OmpAl5C+DsHYGcgVmJHST0LMzG9zskt/+fWQk/StTHMlZCJMQv74Dc2/
	Qimd6sPfXHzKN8aHsewL0jm+5XVhTeSLcLFE8ZFOITUq8Hlxh6zoeKZ9FZB/r2MSNHg3jRq3gEv
	AjLvglIlrdjOKpvfUQEcgB+ggztp+QRaIBoYdcvpqaDuK0ZTV4KK4WD1ktogxO/08TqdIPhJzm8
	HNrsznRw78V3nAzbIs8QKBtyCugkMxAsP64LLBeiT21bhojDKZGo4kK8Kda/DuuKc2rOBYNEH5Y
	csTBKFdWtzeVCCFnZE/OyNssIkzJnN2t1mF5oe+gK4bWnZqslhNyji8=
X-Received: by 2002:a05:6830:2708:b0:864:4c58:7c97 with SMTP id 46e09a7af769-866302e232fmr1291011a34.0.1797512615353;
        Thu, 17 Dec 2026 05:03:35 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c87esm8539880a34.11.2026.12.17.05.03.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:03:34 -0800 (PST)
Message-ID: <56330ef2-be6c-4aa9-aa54-81378dde10db@riscstar.com>
Date: Thu, 17 Dec 2026 07:03:33 -0600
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
Subject: Re: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator
 management
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hkallweit1@gmail.com, linux@armlinux.org.uk,
 Daniel Thompson <daniel@riscstar.com>, ansuelsmth@gmail.com,
 donggeunyoo.kernel@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
 devicetree@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Maxime Chevallier <maxime.chevallier@bootlin.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-3-elder@riscstar.com>
 <ayOGQ7+UwDTlsN6g@oss.qualcomm.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <ayOGQ7+UwDTlsN6g@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 12:50 AM, Mohd Ayaan Anwar wrote:
> On Wed, Dec 16, 2026 at 06:12:47PM -0600, Alex Elder wrote:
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
>> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Co-developed-by: Alex Elder <elder@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> v6: - Added Maxime's Reviewed-by tag
>>
>>   drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
>>   1 file changed, 29 insertions(+)
>>
>> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
>> index 59084c03e7a95..ec05b77b99542 100644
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
> Nit: should we just do fsleep(23000) here? Since "reset-assert-us" is
> not a required property in the binding.
I do like that better, because the number was derived
from information in the PHY's datasheet (so shouldn't
need to be variable).  The delay also is not what that
devicetree property represents.

I thought about making that change, but thought it might
mean I should drop Maxime's Reviewed-by tag and left it
the way it was, instead.

> I am fine with both approaches, so:

Thank you.  I'm going to give others some time to comment,
but unless someone else objects, I will implement your
suggestion.  Something like:

#define QCA808X_PHY_POST_RESET_DELAY	23000	/* usec */

	if (count)
		fsleep(QCA808X_PHY_POST_RESET_DELAY);

					-Alex

> Reviewed-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> 
> 	Ayaan

