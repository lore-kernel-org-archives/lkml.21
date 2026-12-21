Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886053;
	b=MobrFd/Cq575eZPlED/C9exyajhCLuwr0Q0aGsXVtScx5KM8ycdqUDXHMLA00QiqsV/r
	 udLbfhjAgIWTKl6nTWbRehVh2H52oSAKmbL5nrrfettW5bk4zxTDlaRy1cKV68OFCuV87
	 iTucT8P9RHqrmS2sMl6sgh7a+Tzj2XewErBRHfmLbtLUeb0eVqNStjb4gvmsfTnIU0lDK
	 iq+qFbdw6EBeHcP98YW+RBZcYZ77yEhVD/u2sCo6Oas9zB6XQhDJEhkaCmJtcMn1/WXfx
	 zrVw/DU6N9a8i/GEsunZbacRzI/y12013H4vCjWyrObc4sneXwkhrEoKVbE0EyMBvSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886053;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=9zDkeSCCL+F6YdO769ZiRKvwPaIPDBs5QHsw2yxgUZw=;
	b=HjAkjY6Jya2Kzhavqiqbeytny9ZvKAQNwK6YxLGkH6M5pP+HbNE+PjTR2snA4ICes8Xy
	 wMt2oGgVWG0GE6BQJbsQavNwo30kilYJZhrAg49DPQGgZ4OxOWEH7mfV4Ym6wOol6YJtN
	 cELGQcuLagtarQXB0Y5QupAC8aNTFDTvj2AooJjOV9KrfBFmWrUsqS/a3VA/R/+D8ic7i
	 7IWM8evxR8WhUSWy3NyF6JO2IS1XAUydDcx2TOpyh95HYd/FoRBugpFt7RdQdMXMvNNDO
	 RqBtTaF2K6SGqfNQBnppYGNpVHMZSmZHHBF0SuN9IuDix2E/eN2FTR6Uz0PKl5GMbQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b="G/ktYk74";
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEF1606A31A;
	Mon, 21 Dec 2026 20:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=G/ktYk74
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A51991029B9;
	Mon, 21 Dec 2026 21:47:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797886040;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=9zDkeSCCL+F6YdO769ZiRKvwPaIPDBs5QHsw2yxgUZw=;
	b=G/ktYk74dLbKwX0Tlk32lxE9HrkdaTm/95tzf2uZmqTnE9G6nh+IoCYWpyIDVIDYMl2Zvo
	XlahyboAHHaQ/BnIMozf8tDq1hXkkBJaczo7a7idtKeLARs63HhJuLkPd1xnXIo6LMOtqF
	1H4HhR1h3BOLG17kAJgDrt7XPqnIezNgOJZKYMtsvslal76vsqAyFvigi7p7zWinYUkP2a
	NJnfLegIp4Qx1QUMIbzuB8PrLH0XoUToWlh7X4aX1TzJpfCYEcF6m5NZ1Qd3XJV25li5Cs
	Eeeh7yftViw4PiMcn113ptaJrhn8cN5GOyzU1iQGXIS970jhnYbBfbeQoSREYQ==
Message-ID: <030cc6cc-44ec-44e6-bf0e-b0f5a3197c4f@nabladev.com>
Date: Mon, 21 Dec 2026 21:47:17 +0100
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
Subject: Re: [PATCH v6] phy: stm32: Add support for ST STM32MP25 USB2-FEMTO
 PHY
To: Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 linux-phy@lists.infradead.org
Cc: Pankaj Dev <pankaj.dev@st.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Rahul Kumar <rahul.kumar05@st.com>,
 Christian Bruel <christian.bruel@foss.st.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Patrice Chotard <patrice.chotard@foss.st.com>, Rob Herring
 <robh@kernel.org>, Rosen Penev <rosenp@gmail.com>,
 Vinod Koul <vkoul@kernel.org>, devicetree@vger.kernel.org,
 kernel@dh-electronics.com, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
References: <20261212180851.160666-1-marex@nabladev.com>
 <456ec576-0322-4e4a-b9b7-c92c873275a2@foss.st.com>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <456ec576-0322-4e4a-b9b7-c92c873275a2@foss.st.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/14/26 6:52 PM, Fabrice Gasnier wrote:

[...]

>> +static int stm32_usb2phy_set_mode(struct phy *phy, enum phy_mode mode, int submode)
>> +{
>> +	struct stm32_usb2phy *phy_dev = phy_get_drvdata(phy);
>> +	u32 mask = SYSCFG_USB2PHY2CR_USB2PHY2CMN |
>> +		   SYSCFG_USB2PHY2CR_VBUSVALID |
>> +		   SYSCFG_USB2PHY2CR_VBUSVLDEXT;
>> +	u32 val = 0;
>> +	int ret;
>> +
>> +	if (mode == PHY_MODE_USB_HOST) {
>> +		if (submode != USB_ROLE_NONE)
>> +			val = SYSCFG_USB2PHY2CR_VBUSVALID;
>> +	} else if (mode == PHY_MODE_USB_DEVICE) {
>> +		val = SYSCFG_USB2PHY2CR_USB2PHY2CMN |
>> +		      SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL;
>> +		if (submode != USB_ROLE_NONE)
>> +			val |= SYSCFG_USB2PHY2CR_VBUSVLDEXT;
>> +		mask |= SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL;
>> +	} else {
>> +		return -EINVAL;
>> +	}
>> +
> 
> Hi Marek,

Hello Fabrice,

> I've seen some sashiko findings (as Dario I think). I'm not sure if Vinod is expecting them to be
> fixed ?
> 
> I'd have at least one proposal, see later in next comments;
> 
> Just here, as I had a look, there's one of the sashiko findings,
> " [Severity: High] Does checking submode != USB_ROLE_NONE break callers of phy_set_mode()?"
> 
> I've sent a separate patchset, could provide a bit of context in the commit message, so the use is
> clear also for sashiko bot ?
> https://lore.kernel.org/all/20261214-dwc3-phy-set-mode-ext-v2-v4-3-880608743dac@foss.st.com/

Do you expect me to change anything at this part of the patch ?

>> +	ret = regmap_update_bits(phy_dev->regmap, phy_dev->cr_offset, mask, val);
>> +	if (ret)
>> +		return ret;
>> +
>> +	phy_dev->mode = mode;
>> +	phy_dev->submode = submode;
>> +
>> +	return 0;
>> +}

[...]

>> +static int stm32_usb2phy_probe(struct platform_device *pdev)
>> +{
>> +	struct phy_provider *phy_provider;
>> +	struct device *dev = &pdev->dev;
>> +	struct stm32_usb2phy *phy_dev;
>> +	char *pllname, *cmnname;
>> +	const __be32 *offset;
>> +	struct phy *phy;
>> +	int ret;
>> +
>> +	phy_dev = devm_kzalloc(dev, struct_size(phy_dev, onecell.hws, USBH_NUM_CLK), GFP_KERNEL);
>> +	if (!phy_dev)
>> +		return -ENOMEM;
>> +
>> +	phy_dev->dev = dev;
>> +	phy_dev->submode = USB_ROLE_NONE;
>> +	dev_set_drvdata(dev, phy_dev);
>> +
>> +	phy_dev->rstc = devm_reset_control_get(dev, NULL);
>> +	if (IS_ERR(phy_dev->rstc))
>> +		return dev_err_probe(dev, PTR_ERR(phy_dev->rstc), "Failed to get USB2PHY reset\n");
>> +
>> +	phy_dev->phyref = devm_clk_get(dev, NULL);
>> +	if (IS_ERR(phy_dev->phyref))
>> +		return dev_err_probe(dev, PTR_ERR(phy_dev->phyref), "Failed to get phyref clk\n");
>> +
>> +	phy_dev->vdd33 = devm_regulator_get_optional(dev, "vdd33");
>> +	if (IS_ERR(phy_dev->vdd33))
>> +		return dev_err_probe(dev, PTR_ERR(phy_dev->vdd33), "Failed to get vdd3v3 supply\n");
>> +
>> +	phy_dev->regmap = syscon_node_to_regmap(dev->of_node->parent);
>> +	if (IS_ERR(phy_dev->regmap))
>> +		return dev_err_probe(dev, PTR_ERR(phy_dev->regmap), "Failed to get regmap\n");
>> +
>> +	offset = of_get_address(dev->of_node, 0, NULL, NULL);
>> +	if (!offset)
>> +		return dev_err_probe(dev, -EINVAL, "Failed to get regmap offset\n");
>> +
>> +	phy_dev->cr_offset = be32_to_cpu(*offset);
>> +
>> +	phy_dev->hw_data = device_get_match_data(dev);
>> +
>> +	phy = devm_phy_create(dev, NULL, phy_dev->hw_data->phy_ops);
>> +	if (IS_ERR(phy))
>> +		return dev_err_probe(dev, PTR_ERR(phy), "Failed to create PHY\n");
>> +
>> +	phy_dev->phy = phy;
>> +	phy_set_drvdata(phy, phy_dev);
> 
> 
> I had a closer look at this sashiko finding. In particular, I've hit an issue internally which is
> equivalent to:
> "[Medium] phy: stm32: missing reset_control_assert() before phyrefsel
>    programming"
> 
> During warm reboot (the CA35 gets restart), the sashiko findings is true regarding the no-op case.
> One case is when the cm33 reboot the CA35 with linux (cm33tdcid) due to a failure, for example by
> triggering a crash with echo c > /proc/sysrq-trigger. The PHY may remain in a frozen state on
> subsequent boot (due to same no-op).
> 
> I'd suggest to add here (for example, that's done in our downstream currently), it will address the
> sashiko finding, and avoid future fix for above case.
> 
> 	/*
> 	 * From cold boot, the PHY reset isn't asserted. Proper power-on reset operation assumes
> 	 * the reset to be asserted. So assert it, as it is necessary for warm reboot, before it
> 	 * can be enabled in stm32_usb2phy_enable().
> 	 */
> 	ret = reset_control_assert(phy_dev->rstc);
> 	if (ret)
> 		return dev_err_probe(dev, ret, "can't assert reset\n");

How about this , does this also fix your lock up ?

"
diff --git a/drivers/phy/st/phy-stm32-usb2phy.c 
b/drivers/phy/st/phy-stm32-usb2phy.c
index e173557a3cb59..191b4cb7d08bc 100644
--- a/drivers/phy/st/phy-stm32-usb2phy.c
+++ b/drivers/phy/st/phy-stm32-usb2phy.c
@@ -89,7 +89,7 @@ static int stm32_usb2phy_enable(struct stm32_usb2phy 
*phy_dev)
         if (ret)
                 goto error_regdis;

-       ret = reset_control_deassert(phy_dev->rstc);
+       ret = reset_control_reset(phy_dev->rstc);
         if (ret)
                 goto error_clkdis;
"

>> +
>> +	phy_provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
>> +	if (IS_ERR(phy_provider))
>> +		return PTR_ERR(phy_provider);
> 
> here also, sashiko propose to move above call at the end of the probe...
> 
> I'm not going to comment on all the findings, but probably could address some, when relevant ?
I've been completely flooded by AI generated content recently, I'll have 
a look at this wall of text next.
