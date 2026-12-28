Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459360;
	b=5YRDI9nDglXlpAz6Y89iMi++rU3PnrtFVrkXVcfyYlQjg1kseCoc9eSh6i8+hwY5BJKk
	 Q/2APbQ5mvQssqQYPI+wCEndQ8YxkEpIB+BxRgdcCgweY+0QjWsdRLlpY3RA6qIW0N9cD
	 6xEUgeBIqI+uavm5n4NcF9jN09w0VmruYK4z+8ox6DMYP9gT9wTpfhjmEZgUtlNXXxvkR
	 IR99qr8orwGHynvTSFSAFA98V5gRFgkLoyg3CvNLFNSH69mdS5uST10TOaq4T2EaACCPJ
	 IJ21PUePzOdQrkw6F5GgUGKd9byJZD4i6lQ5Mr4qvZgTnvgNTI6NCq5QyoZl3O53Cqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459360;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=e5fMfIo0p+Grorr9jAhyn1yUdZKJlCl2+L5eeECw980=;
	b=D3cJ12zAIAvXbmXjVK+ZzbjqyHSLZFLYhr9tJpvOrj6Znx+L5/7AulKIuTOIAAF7Lv1J
	 0fnMHfqN86ncBopfyuYWbqtvs4qaYuEN+GHD+XOTCb9QpXleVXENuQ23jJx8XQOrKL8wL
	 NrsbyfjmZHq75xc6CQE8D4NlwsPj613YyIGEBYnFkxTSxv855sz4LsEMBlAXJEweFLI/2
	 fBqntuh89krpnlO10cgmBwOnIVF6l38CwnwUWqfDa4ITZeqGplEpEkOJ64OyEpY37vZ86
	 D5cpfkbLW+wRYGxTPKDpShrkPfLSe29Vif5z7AA42ycn+d7zVa/Y6Y8rhBUJTCMfIiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=UkfXi6d2;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED84606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED84606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=UkfXi6d2
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261228120230euoutp02669a502786af4869c78c0a086f98b933~1aUA1JVl62003020030euoutp02I
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:02:30 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261228120230euoutp02669a502786af4869c78c0a086f98b933~1aUA1JVl62003020030euoutp02I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798459350;
	bh=e5fMfIo0p+Grorr9jAhyn1yUdZKJlCl2+L5eeECw980=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=UkfXi6d2mbpDFuGzFI2i68yC5dcLMN4d2n3Wwx5iJ4Jlua9SF1U/wi2RjldEWdvok
	 LyPi4nHCmRL82osfkWh8jp9wb0536L5fXLEan+paz8If4OMF21m68EbCWvmAyPSHra
	 u+ORdmoCvGhB8iTqtdKGJZfwHOBEpQLqYlvnDfP0=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261228120230eucas1p20f5f135bcf76dd909dcae51e57e98ca0~1aUAaekgZ2738827388eucas1p2M;
	Mon, 28 Dec 2026 12:02:30 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261228120229eusmtip1d3832ffeb6c6d6e5af25ab918455c506~1aT-bf0rM0306203062eusmtip1K;
	Mon, 28 Dec 2026 12:02:29 +0000 (GMT)
Message-ID: <8c18b015-75e5-4cc1-855b-65c5d65519e7@samsung.com>
Date: Mon, 28 Dec 2026 13:02:28 +0100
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
Subject: Re: [PATCH v8 4/5] phy: starfive: Add jh7110-inno-hdmi-phy driver
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
	<neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, Krzysztof
	Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Heiko
	Stuebner <heiko@sntech.de>, Emil Renner Berthing <kernel@esmil.dk>, Hal Feng
	<hal.feng@starfivetech.com>, Dominique Belhachemi <db@domibel.de>, Andy Yan
	<andyshrk@163.com>, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
	linux-riscv@lists.infradead.org, Marek Szyprowski
	<m.szyprowski@samsung.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>, Chaoyi
	Chen <chaoyi.chen@rock-chips.com>, Joshua Peisach <jpeisach@ubuntu.com>,
	Byron Stanoszek <gandalf@winds.org>, OOHehir <oo.hehir@gmail.com>
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <ayukJZks8nbSOcoB@debian>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261228120230eucas1p20f5f135bcf76dd909dcae51e57e98ca0
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261124095558eucas1p1db26c8f9a467aaeb76446dd73ecaab70
X-EPHeader: CA
X-CMS-RootMailID: 20261124095558eucas1p1db26c8f9a467aaeb76446dd73ecaab70
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
	<CGME20261124095558eucas1p1db26c8f9a467aaeb76446dd73ecaab70@eucas1p1.samsung.com>
	<20261124-jh7110-inno-hdmi-phy-v8-4-5e3008122cba@samsung.com>
	<ayukJZks8nbSOcoB@debian>


Hi Mani,
On 12/23/26 11:49, Manivannan Sadhasivam wrote:
> On Tue, Nov 24, 2026 at 10:54:01AM +0100, Michal Wilczynski wrote:
>> Add the HDMI PHY driver for the StarFive JH7110.
>>
> These details are not relevant in the Kconfig helper text. Please drop them.
> 
>> +	  It is responsible for two main functions:
>> +	  1. PHY Provider: It provides standard PHY operations (.power_on,
>> +	     .power_off) for the HDMI controller (bridge) driver. This
>> +	     involves configuring the Post-PLL and analog TMDS blocks.
>> +	  2. Clock Provider: It registers as a clock provider to supply the
>> +	     variable pixel clock (hdmi_pclk) to the HDMI controller and
>> +	     the VOUT subsystem, which it generates using the Pre-PLL.
>> +
> 
> Same here, but just shorten the text instead of dropping.

Will do

> 
>>  config PHY_STARFIVE_JH7110_PCIE
>>  	tristate "Starfive JH7110 PCIE 2.0/USB 3.0 PHY support"
>>  	depends on HAS_IOMEM
>> diff --git a/drivers/phy/starfive/Makefile b/drivers/phy/starfive/Makefile
>> index eedc4a6fec156320c99ac0a0da609083b6a6a695..e7b13f00880b500f933f21b6037384d5c6884e3e 100644
>> --- a/drivers/phy/starfive/Makefile
>> +++ b/drivers/phy/starfive/Makefile
>> @@ -1,5 +1,6 @@
>>  # SPDX-License-Identifier: GPL-2.0
>>  obj-$(CONFIG_PHY_STARFIVE_JH7110_DPHY_RX)	+= phy-jh7110-dphy-rx.o
>>  obj-$(CONFIG_PHY_STARFIVE_JH7110_DPHY_TX)	+= phy-jh7110-dphy-tx.o
>> +obj-$(CONFIG_PHY_STARFIVE_JH7110_INNO_HDMI)	+= phy-jh7110-inno-hdmi.o
>>  obj-$(CONFIG_PHY_STARFIVE_JH7110_PCIE)		+= phy-jh7110-pcie.o
>>  obj-$(CONFIG_PHY_STARFIVE_JH7110_USB)		+= phy-jh7110-usb.o
>> diff --git a/drivers/phy/starfive/phy-jh7110-inno-hdmi.c b/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
>> new file mode 100644
>> index 0000000000000000000000000000000000000000..dced35c5c884b5348c575799f64ec349901ef371
>> --- /dev/null
>> +++ b/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
>> @@ -0,0 +1,561 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Copyright (c) 2017 Rockchip Electronics Co. Ltd.
>> + * Copyright (c) 2025 Samsung Electronics Co., Ltd.
> 
> Don't you need to update the year to 2026? I think by the time this series gets
> merged it will be 2027.

I think so, this series has been worked on for some time.

> 
>> + *
>> + * Author: Zheng Yang <zhengyang@rock-chips.com>
>> + * Author: Michal Wilczynski <m.wilczynski@samsung.com>
>> + *
>> + * The register layout and programming sequence derive from
>> + * drivers/phy/rockchip/phy-rockchip-inno-hdmi.c; the JH7110 places the
>> + * same Innosilicon PHY block at a 0x100 register offset.
>> + *
>> + * This driver handles the PHY portion of the StarFive Innosilicon HDMI IP,
>> + * which is part of a monolithic HDMI block. It provides the variable pixel
>> + * clock (from the Pre-PLL) and the PHY operations (for the Post-PLL/analog).
>> + */
>> +
>> +#include <linux/array_size.h>
>> +#include <linux/bitfield.h>
>> +#include <linux/bits.h>
>> +#include <linux/clk.h>
>> +#include <linux/clk-provider.h>
>> +#include <linux/delay.h>
>> +#include <linux/io.h>
>> +#include <linux/iopoll.h>
>> +#include <linux/math64.h>
>> +#include <linux/module.h>
>> +#include <linux/of.h>
>> +#include <linux/platform_device.h>
>> +#include <linux/regmap.h>
>> +#include <linux/phy/inno-hdmi-phy.h>
>> +#include <linux/phy/phy.h>
>> +#include <linux/slab.h>
>> +
>> +/*
>> + * StarFive (JH7110) Innosilicon HDMI PHY Register Definitions
>> + */
>> +
>> +/* REG: 0x1aa */
> 
> If you do not have definite register names, then there is no need to duplicate
> the register address in comment.

ok

> 
>> +
>> +struct starfive_hdmi_phy {
>> +	struct device *dev;
>> +	struct regmap *regmap;
>> +	struct phy *phy;
>> +	struct clk *refoclk;
> 
> refclk?

sure

> 
>> +
>> +	struct inno_hdmi_phy_pre_pll pre_pll;
>> +
>> +	struct clk_hw hw;
>> +	/* Last rate programmed into the pre-PLL, protected by the clk core. */
>> +	unsigned long pixclock;
>> +};
>> +
>> +static inline void inno_write(struct starfive_hdmi_phy *inno, u32 reg, u8 val)
>> +{
> 
> No inline keyword in .c file please. Compiler will inline the function on its
> own.

ok

> 
>> +	regmap_write(inno->regmap, reg * 4, val);
> 
> Is this 4 byte a register stride? Wondering why it is not computed directly in
> the offset.

Yes. The PHY registers are 8 bits wide, but each one occupies its own
32-bit word, so register N is at byte offset N * 4 in the parent's
regmap (e.g. 0x1a2 is at 0x688).

I kept the defines as register indices to match the Rockchip Innosilicon
PHY driver and the common helper which both take indices and do the
same conversion. Using byte offsets here would mix two numbering schemes
in one PHY.

> 
>> +}
>> +
>> +static inline void inno_update_bits(struct starfive_hdmi_phy *inno, u16 reg,
>> +				    u8 mask, u8 val)
>> +{
>> +	regmap_update_bits(inno->regmap, reg * 4, mask, val);
>> +}
>> +
>> +#define inno_poll(inno, reg, val, cond, sleep_us, timeout_us) \
>> +	regmap_read_poll_timeout((inno)->regmap, (reg) * 4, val, cond, \
>> +				 sleep_us, timeout_us)
> 
> Drop the macro please. It adds no value.

ok

> 

>> +		dev_err(inno->dev, "Failed to find Post-PLL config\n");
>> +		ret = -EINVAL;
>> +		goto err_power_down;
>> +	}
>> +	dev_dbg(inno->dev, "Inno HDMI PHY Power On: tmdsclk %lu\n", tmdsclock);
> 
> Driver name should get printed with 'dev' name.

yeah

> 
>> +
>> +	/* The post divider value is written to the register as-is. */
>> +	reg_1ad_value = cfg->post_div_en ? cfg->postdiv : 0x00;

>> +
>> +	inno->dev = dev;
>> +
>> +	/* Get the regmap from the parent device */
>> +	regmap = dev_get_regmap(parent, NULL);
>> +	if (!regmap) {
>> +		dev_err(dev, "Failed to get parent regmap\n");
> 
> Use dev_err_probe() throughout probe.
> 
> - Mani
> 

Thank you very much for your review. The changes will be applied, and I
think I will send the v9 in early January after the holiday season and
merge window closes.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>
