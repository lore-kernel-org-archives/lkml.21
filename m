Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004123;
	b=hWC9NjU8pNoYJfTkxgVf+JOGa3G7oj7zg7aKNDk+I7WK2zTCu7MQvEoyrvLFIfpkCXFB
	 xWcMu0zaEHZerCLCuRvyRwy9DxWJKvRSAn/zWtMOtKIi700bsDX/6xs7SyS7/ZN1BQoB1
	 vB/xBQMQxVZ+7ovCaGWQCUYGg94Uwam56H4TlKUO3bsyLmHRGho25AjcMVEso0TKM1NgZ
	 tmKCbcxvM7G5ZXqxGlXecmC2+ndF9WeJCjvXfVb3RHOLeiLGpeYzF48rMRJeCEXPuaSO6
	 W0suD1Ixa6tq5lF2VapoAPRUFb8lq1inO32PPnfgj6joLQZuJ0FeN/mS2esI/JUPRgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=P8Uch3UUKZNP2ZR03JoAzxNXQmMXACKE0caY7c1XRoU=;
	b=eI1ZP2hqRXOATWowgTS7A9DmytysA0hPy37Jfkx+7ahw4siJbXQuE44eQ1viKo/BGrqf
	 JSMEO8EvlDTcGYwrEnLditQ6rj8jvT5eO2eD3JrGfe9Wf89kf6dLKTfxFe10zZnWGoAxO
	 ujL6pBkkb9AWxit7OvzxLNZiRy2U75LzRSUecKKD+RP43vceE9i2GM5oZcp46Qo+g11Cr
	 jvRLm5Hg79eOYPQnrRlUXJLPs/405nbK7fdN9R8SuBI78EDrPRGb9baH1sCxGIiifeykd
	 SCYB+gC4dGBdQpSOYJJrZsQ786l1dIb6uMznPoj5a4S/4SyUS4EDUg3Qk/aXhllGRvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmRdTInm;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DF2606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2DF2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmRdTInm
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f045b921caso55911175ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796004122; x=1796608922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P8Uch3UUKZNP2ZR03JoAzxNXQmMXACKE0caY7c1XRoU=;
        b=gmRdTInmAma7oXeV/WjQU6y25S8SkLVUEOyeLFPdd3LbYPKsQRnVh9pG34aKU1cpci
         v1lViOYB0XhcU2rY98FeWLL8CDoTjaXXQiM7vC0AFtkCnj56X61SB7KQZ7ebScecdY2O
         aCkreQEcoOCPWyke13XYzL7LA9VhiA8QIhbvmaQ5GsGVwmsQNCCzOT94yp5DrOI4Zjzi
         cx6pVxSpCoEp5T/7FX+VdJRsZN20AsPTz0Z/9qOgQs9Js7D11lW7IzV21dY+3h6uriNT
         Hp983mTCGJoGqK2GFRFzuLO7YTyq6OmolXg3IYEHReixGN3ORzIkF6/eZMcQ7EPLi2vj
         hjKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796004122; x=1796608922;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P8Uch3UUKZNP2ZR03JoAzxNXQmMXACKE0caY7c1XRoU=;
        b=kc7xEQt7tx7+Iylj+eKy4HOT9Edh7UloD05uHBrDmpQg3+A6f1c7zF2n5mgZrZs2wy
         vN1JWvK2kL6mgoOwRyIN6u727L9QzvoYP0P6ktJ2drWQCHgK4tqvWe2K/Co7okv+KBdX
         NdnHLLskbfujeHtvXpBpOUW0kRc9dgm2OhMhvFuthLuJyptjynuNCc82S2gH6b+TApFm
         UFF73wcaKsJ7vYJpQnn3b0beppQl+4O2ndBmUk5506JcoS0k6BL//OfK6tJ/dcz8QGZ8
         vmMuqtlSEuMQU5DZ/qcd6jg6XasOorliTxDqbg/E9i5x935fve5K/PaJALqsHQzUz/pl
         CO1Q==
X-Forwarded-Encrypted: i=1; AL+hErEf7pdeCrJzTfA64+HIJmB38T4BCCRrAJIsfvAR0E5Gi9mc6WyJKct5r87ksAEBvHQB3WSaGy2AXzUN/Tc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8ejXS8aP2oGQFfquDqAZcq3jD6rtDIanzboOe5MbPqQkfi15/
	AKojKYQqm4mbdSoBgH4BHQRm44ulYKu5RsYFchQhzAU3CBmhARs2Ro2D
X-Gm-Gg: AZFdTZca8YLO2v4RaG6xbAJEk0wgVSDBxf9YrdKC2VGpxfUJ2q3Yqz9DG+YFPy7QCSr
	MldpYN/08Gh3cjBR0QhQtvtxWKd2quJKT9SpjVS7k1y3KKvqxqZ0r8pW5wcLklbFQPVd0hv3Ocf
	epSbRYs3NT8oPJIxsEYIB6ACuZx/rl2oXbVSozfSm9JgsC9/TpDH1ndUJCSXtrdDXr4xe3KMfZS
	llO9IeTyInQi8fwF+mSWI39kG8fisIdW5EuPa2BpxxQPvTZGL9sSXuzFnpaw37nTXY9w1tWnSVY
	jMyGeV9QBpxAKDvMf+QIk+z6UpMgQl8aT+LEvGrasrwwr81k2a8ZzRLlOTpXu9tiMv2uH4GQV7/
	XmwKKs8citM58qY+FkN0G3ykMn19pXjjXobsqh/pRpTUTf2ARtHXcl6IcpFEKdXF9oteqq/6uDj
	1K6wGtG/xWDBddlmeZxThw++EtcpJpBemxfoGyxMTzGPXxPNurGQUXK1OhmXe1XUDnnStsCVDHy
	kMLoU1saMynAKhDe/DvlzrOebYLwNE8tXVItAeOtMg+EOz9nio7lOgUMCnvoSbHOw02COvdnQnB
	F2xqUq57g+fdsiYr14XvVZr0CIdHbzxe1+ztNcji+hPjZV59wLQFZmmbFz+St3r/KqJqaEWMo6P
	pZMuOFqJ+Ug==
X-Received: by 2002:a17:90b:5109:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b41c95afa2mr32574007a91.38.1796004121933;
        Sun, 29 Nov 2026 18:02:01 -0800 (PST)
Received: from [192.168.0.100] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm53107495a91.10.2026.11.29.18.01.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 18:02:00 -0800 (PST)
Message-ID: <fc0f61f4-cad1-464b-9bea-b520e9cf7e2c@gmail.com>
Date: Mon, 30 Nov 2026 10:01:56 +0800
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
Subject: Re: [PATCH v9 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to dual-port
 with OTG support
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Catalin Marinas <catalin.marinas@arm.com>, Jacky Huang
 <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Hui-Ping Chen <hpchen0nvt@gmail.com>, Joey Lu <yclu4@nuvoton.com>,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261111073137.381966-1-a0987203069@gmail.com>
 <20261111073137.381966-5-a0987203069@gmail.com>
 <179578192017.13164.17032072234431650540.b4-reply@b4>
Content-Language: en-US
From: Joey Lu <a0987203069@gmail.com>
In-Reply-To: <179578192017.13164.17032072234431650540.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 11/27/2026 8:18 PM, Manivannan Sadhasivam wrote:
> On 2026-11-11 15:31 +0800, Joey Lu wrote:
>> PHY0 and PHY1 use the same power-on/reset sequence in USBPMISCR, with
>> PHY1 control bits shifted 16 positions relative to PHY0.  A separate
>> driver for PHY1 would duplicate this logic, so the existing driver is
>> extended to manage both ports.
>>
>> The original driver polled only DEVCKSTB after releasing PHY0 from
>> reset.  When USB0 operates in host mode (USB ID pin floating or tied
>> high) only HSTCKSTB and CK12MSTB assert; DEVCKSTB never sets.  Polling
>> exclusively for DEVCKSTB in host mode causes a 1 ms timeout on every
>> phy_init() call from the EHCI driver.  The init callback is changed to
>> accept either host-mode or device-mode clock stability, whichever
>> asserts first.
>>
>> The init callback handles PHY reset and clock-stable polling.  The
>> power_on and power_off callbacks only gate the HUSBH0_GATE clock shared
>> by both ports, so it stays off when neither port is in use.  If a PHY
>> already in operation mode does not report stable clocks, it is reset
>> before failing.
>>
>> A read-only USB role switch is registered for PHY0 to expose the USB0
>> role to userspace via the standard role-switch sysfs interface.  The
>> .set callback returns -EOPNOTSUPP because the hardware mux is fully
>> automatic with no software override path.  When CONFIG_USB_ROLE_SWITCH
>> is not enabled, the registration returns -ENODEV and the driver skips
>> the role switch gracefully without failing probe.
>>
>> Two new optional device-tree properties are implemented:
>>    - nuvoton,rcalcode: writes per-port 4-bit resistor calibration trim
>>      codes to the RCALCODE field in USBPMISCR.
>>    - nuvoton,oc-active-high: sets the UHOVRCURH bit in MISCFCR0 to treat
>>      the over-current detect input as active-high.  When absent, the bit
>>      is cleared (active-low) regardless of the bootloader setting.
>>
>> Signed-off-by: Joey Lu <a0987203069@gmail.com>
>> ---
>>   drivers/phy/nuvoton/Kconfig           |   2 +
>>   drivers/phy/nuvoton/phy-ma35d1-usb2.c | 312 ++++++++++++++++++++------
>>   2 files changed, 241 insertions(+), 73 deletions(-)
>>
>> diff --git a/drivers/phy/nuvoton/Kconfig b/drivers/phy/nuvoton/Kconfig
>> index d02cae2db315..573acd03e6c5 100644
>> --- a/drivers/phy/nuvoton/Kconfig
>> +++ b/drivers/phy/nuvoton/Kconfig
>> @@ -6,7 +6,9 @@ config PHY_MA35_USB
>>   	tristate "Nuvoton MA35 USB2.0 PHY driver"
>>   	depends on ARCH_MA35 || COMPILE_TEST
>>   	depends on OF
>> +	depends on USB_ROLE_SWITCH || !USB_ROLE_SWITCH
>>   	select GENERIC_PHY
>> +	select MFD_SYSCON
>>   	help
>>   	  Enable this to support the USB2.0 PHY on the Nuvoton MA35
>>   	  series SoCs.
>> diff --git a/drivers/phy/nuvoton/phy-ma35d1-usb2.c b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
>> index 0b9976fb15c1..bc706356c434 100644
>> --- a/drivers/phy/nuvoton/phy-ma35d1-usb2.c
>> +++ b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
>> @@ -1,6 +1,12 @@
>>   // SPDX-License-Identifier: GPL-2.0
>>   /*
>> - * Copyright (C) 2024 Nuvoton Technology Corp.
>> + * Nuvoton MA35D1 USB 2.0 PHY driver
>> + *
>> + * Supports PHY0 (USB0 OTG port, shared between DWC2 gadget and EHCI0/OHCI0)
>> + * and PHY1 (USB1 host-only port, used by EHCI1/OHCI1). The hardware mux on
>> + * PHY0 switches automatically via the USB ID pin.
>> + *
>> + * Copyright (C) 2024-2026 Nuvoton Technology Corp.
> Are you affiliated with Nuvoton? Your email doesn't say so. So you do not have
> the authority to change the copyright (not even extend it).
Sorry about that. I'll restore the original line and keep it unchanged.
>>    */
>>   #include <linux/bitfield.h>
>>   #include <linux/clk.h>
>> @@ -12,131 +18,291 @@
>>   #include <linux/phy/phy.h>
>>   #include <linux/platform_device.h>
>>   #include <linux/regmap.h>
>> +#include <linux/usb/role.h>
>>   
>> -/* USB PHY Miscellaneous Control Register */
>> -#define MA35_SYS_REG_USBPMISCR	0x60
>> -#define PHY0POR			BIT(0)  /* PHY Power-On Reset Control Bit */
>> -#define PHY0SUSPEND			BIT(1)  /* PHY Suspend; 0: suspend, 1: operaion */
>> -#define PHY0COMN			BIT(2)  /* PHY Common Block Power-Down Control */
>> -#define PHY0DEVCKSTB			BIT(10) /* PHY 60 MHz UTMI clock stable bit */
>> +#define MA35_SYS_PWRONOTP		0x04
>> +#define PWRONOTP_USBP0ID		BIT(16)
>> +
>> +#define MA35_SYS_USBPMISCR		0x60
>> +#define USBPMISCR_PHY_POR(n)		BIT(0  + (n) * 16)
>> +#define USBPMISCR_PHY_SUSPEND(n)	BIT(1  + (n) * 16)
>> +#define USBPMISCR_PHY_COMN(n)		BIT(2  + (n) * 16)
>> +#define USBPMISCR_PHY_HSTCKSTB(n)	BIT(8  + (n) * 16)
>> +#define USBPMISCR_PHY_CK12MSTB(n)	BIT(9  + (n) * 16)
>> +#define USBPMISCR_PHY_DEVCKSTB(n)	BIT(10 + (n) * 16)
>> +/* Mask for control bits (POR, SUSPEND, COMN) */
>> +#define USBPMISCR_PHY_CTL_MASK(n)	(0x7u << ((n) * 16))
>> +/* Host-mode ready */
>> +#define USBPMISCR_PHY_HOST_READY(n)	(USBPMISCR_PHY_SUSPEND(n)  | \
>> +					 USBPMISCR_PHY_HSTCKSTB(n) | \
>> +					 USBPMISCR_PHY_CK12MSTB(n))
>> +/* Device-mode ready */
>> +#define USBPMISCR_PHY_DEV_READY(n)	(USBPMISCR_PHY_SUSPEND(n)  | \
>> +					 USBPMISCR_PHY_DEVCKSTB(n))
>> +/* RCALCODE: 4-bit resistor trim */
>> +#define USBPMISCR_RCAL_SHIFT(n)		(12 + (n) * 16)
>> +#define USBPMISCR_RCAL_MASK(n)		GENMASK(USBPMISCR_RCAL_SHIFT(n) + 3, \
>> +						USBPMISCR_RCAL_SHIFT(n))
>> +
>> +#define MA35_SYS_MISCFCR0		0x70
>> +/* USB host over-current detect polarity (shared, both ports) */
>> +#define MISCFCR0_UHOVRCURH		BIT(12)
>> +
>> +#define MA35_PHY_NUM			2
>> +
>> +struct ma35_phy_port {
>> +	struct phy *phy;
>> +	unsigned int idx;
> u32
I'll change it to u32.
>> +};
>>   
>>   struct ma35_usb_phy {
>> -	struct clk *clk;
>>   	struct device *dev;
>>   	struct regmap *sysreg;
>> +	struct clk *clk;
>> +	struct ma35_phy_port port[MA35_PHY_NUM];
>> +	struct usb_role_switch *role_sw;
>>   };
>>   
>> -static int ma35_usb_phy_power_on(struct phy *phy)
>> +static int ma35_usb_phy_wait_ready(struct ma35_usb_phy *p, unsigned int n,
>> +				   unsigned int *val)
> u32 instead of 'unsigned int' wherever applicable.
I'll convert all of them to u32.
>>   {
>> -	struct ma35_usb_phy *p_phy = phy_get_drvdata(phy);
>> +	if (n == 0)
>> +		return regmap_read_poll_timeout(p->sysreg, MA35_SYS_USBPMISCR,
>> +						*val,
>> +						((*val & USBPMISCR_PHY_HOST_READY(0)) ==
>> +						 USBPMISCR_PHY_HOST_READY(0)) ||
>> +						((*val & USBPMISCR_PHY_DEV_READY(0)) ==
>> +						 USBPMISCR_PHY_DEV_READY(0)),
>> +						10, 1000);
>> +
>> +	return regmap_read_poll_timeout(p->sysreg, MA35_SYS_USBPMISCR, *val,
>> +					(*val & USBPMISCR_PHY_HOST_READY(n)) ==
>> +					USBPMISCR_PHY_HOST_READY(n),
>> +					10, 1000);
>> +}
>> +
>> +static int ma35_usb_phy_init(struct phy *phy)
>> +{
>> +	struct ma35_phy_port *port = phy_get_drvdata(phy);
>> +	struct ma35_usb_phy *p = container_of(port - port->idx,
>> +					      struct ma35_usb_phy, port[0]);
>> +	unsigned int n = port->idx;
>>   	unsigned int val;
>>   	int ret;
>>   
>> -	ret = clk_prepare_enable(p_phy->clk);
>> -	if (ret < 0) {
>> -		dev_err(p_phy->dev, "Failed to enable PHY clock: %d\n", ret);
>> -		return ret;
>> -	}
>> +	ret = clk_prepare_enable(p->clk);
>> +	if (ret)
>> +		return dev_err_probe(p->dev, ret, "failed to enable clock\n");
> Please do not use dev_err_probe() outside of probe(). It is meant to be used in
> probe() where the driver probe can fail with probe deferrals.
I'll use plain dev_err() with the error code and return ret in init().
>>   
>> -	regmap_read(p_phy->sysreg, MA35_SYS_REG_USBPMISCR, &val);
>> -	if (val & PHY0SUSPEND) {
>> -		/*
>> -		 * USB PHY0 is in operation mode already
>> -		 * make sure USB PHY 60 MHz UTMI Interface Clock ready
>> -		 */
>> -		ret = regmap_read_poll_timeout(p_phy->sysreg, MA35_SYS_REG_USBPMISCR, val,
>> -						val & PHY0DEVCKSTB, 10, 1000);
>> -		if (ret == 0)
>> -			return 0;
>> -	}
>> +	regmap_read(p->sysreg, MA35_SYS_USBPMISCR, &val);
>>   
>> -	/*
>> -	 * reset USB PHY0.
>> -	 * wait until USB PHY0 60 MHz UTMI Interface Clock ready
>> -	 */
>> -	regmap_update_bits(p_phy->sysreg, MA35_SYS_REG_USBPMISCR, 0x7, (PHY0POR | PHY0SUSPEND));
>> +	if ((val & USBPMISCR_PHY_SUSPEND(n)) &&
>> +	    !ma35_usb_phy_wait_ready(p, n, &val))
>> +		goto out;
>> +
>> +	regmap_update_bits(p->sysreg, MA35_SYS_USBPMISCR,
>> +			   USBPMISCR_PHY_CTL_MASK(n),
>> +			   USBPMISCR_PHY_POR(n) | USBPMISCR_PHY_SUSPEND(n));
>>   	udelay(20);
>>   
>> -	/* make USB PHY0 enter operation mode */
>> -	regmap_update_bits(p_phy->sysreg, MA35_SYS_REG_USBPMISCR, 0x7, PHY0SUSPEND);
>> +	regmap_update_bits(p->sysreg, MA35_SYS_USBPMISCR,
>> +			   USBPMISCR_PHY_CTL_MASK(n),
>> +			   USBPMISCR_PHY_SUSPEND(n));
>>   
>> -	/* make sure USB PHY 60 MHz UTMI Interface Clock ready */
>> -	ret = regmap_read_poll_timeout(p_phy->sysreg, MA35_SYS_REG_USBPMISCR, val,
>> -					val & PHY0DEVCKSTB, 10, 1000);
>> -	if (ret == -ETIMEDOUT) {
>> -		dev_err(p_phy->dev, "Check PHY clock, Timeout: %d\n", ret);
>> -		clk_disable_unprepare(p_phy->clk);
>> -		return ret;
>> -	}
>> +	ret = ma35_usb_phy_wait_ready(p, n, &val);
>> +	if (ret)
>> +		dev_err(p->dev, "USB PHY%u clock not stable (USBPMISCR=0x%08x)\n",
>> +			n, val);
>> +out:
>> +	clk_disable_unprepare(p->clk);
>> +	return ret;
>> +}
>>   
>> -	return 0;
>> +static int ma35_usb_phy_power_on(struct phy *phy)
>> +{
>> +	struct ma35_phy_port *port = phy_get_drvdata(phy);
>> +	struct ma35_usb_phy *p = container_of(port - port->idx,
>> +					      struct ma35_usb_phy, port[0]);
>> +
>> +	return clk_prepare_enable(p->clk);
>>   }
>>   
>>   static int ma35_usb_phy_power_off(struct phy *phy)
>>   {
>> -	struct ma35_usb_phy *p_phy = phy_get_drvdata(phy);
>> +	struct ma35_phy_port *port = phy_get_drvdata(phy);
>> +	struct ma35_usb_phy *p = container_of(port - port->idx,
>> +					      struct ma35_usb_phy, port[0]);
>>   
>> -	clk_disable_unprepare(p_phy->clk);
>> +	clk_disable_unprepare(p->clk);
>>   	return 0;
>>   }
>>   
>>   static const struct phy_ops ma35_usb_phy_ops = {
>> -	.power_on = ma35_usb_phy_power_on,
>> -	.power_off = ma35_usb_phy_power_off,
>> -	.owner = THIS_MODULE,
>> +	.init		= ma35_usb_phy_init,
>> +	.power_on	= ma35_usb_phy_power_on,
>> +	.power_off	= ma35_usb_phy_power_off,
>> +	.owner		= THIS_MODULE,
> Just keep a single space before =
I'll use a single space before = .
>>   };
>>   
> [...]
>
>> +static void ma35_usb_phy_remove(struct platform_device *pdev)
>> +{
>> +	struct ma35_usb_phy *p = platform_get_drvdata(pdev);
>> +
>> +	ma35_role_switch_exit(p);
>> +}
>> +
>>   static const struct of_device_id ma35_usb_phy_of_match[] = {
>> -	{ .compatible = "nuvoton,ma35d1-usb2-phy", },
>> -	{ },
>> +	{ .compatible = "nuvoton,ma35d1-usb2-phy" },
>> +	{ /* sentinel */ }
> Not necessary.
I'll drop it.
>>   };
>>   MODULE_DEVICE_TABLE(of, ma35_usb_phy_of_match);
>>   
>>   static struct platform_driver ma35_usb_phy_driver = {
>>   	.probe		= ma35_usb_phy_probe,
>> -	.driver	= {
>> -		.name	= "ma35d1-usb2-phy",
>> -		.of_match_table = ma35_usb_phy_of_match,
>> +	.remove		= ma35_usb_phy_remove,
>> +	.driver		= {
> I'd argue that you should just leave a single space before =.
I'll use a single space before =
Thanks.
> - Mani
