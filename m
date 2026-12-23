Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027489;
	b=mL6MDN7bj1cyXxWhB5QTaNERpAEL7pOxLO/WTXEn07gWIrl6jsWPF/Jn6bmj+56XlBmt
	 07k/50lp4H9R7+gn9QwPqwkACAH4oMtznv13uhAf3gv8hvlYPdPbpvtWRGBgufnNCEW8Y
	 EYmxKONNPq6qlxFUmuDqrU/47yDd8HaTPOulsVy5IR5YZYS/XwyC3NhJDa5kVs6CYwIT5
	 Ti7mNs8xEwM3T1UK19Vda7f5kiozYV6Ervi5Hc+q3uxvkRDpajUQ1Y7nUy5GJg/ZpY2Vs
	 BK5NLl+gKcW32uGYW2GqBrwvfUAsYGZwfGPcJ8ZEcjgXanEWFpRKxfloJnFQo2fO6nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027489;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kwhWz/tUBLYqWeL1FOVXoSb7UvU1XzmyGogvykiFXZY=;
	b=urdfGp9HjOITcsd8RgbhfJ953xePn9AOQV84hOkR/dmNiTTU0q8CWQ6DljqCaoi87VvC
	 nX/Z+twMmkwDt5UwLG1lwszgNuZXfFfmDP7NH3M/LijEojKQ6u9FrqWxQcIWTUQoh2kb+
	 bi1BECkiyrkWlZq/3K0ksr/USLOIEW5HtS+vIKVTTCS+Kvt6hnj0AguV5nAVVAKPgQIvO
	 aSf6rCclNDgrIyIhoJPHlpWPLNVMaEHV040VYF5kjGE+szJHS8g/ahPQ44VnqvAKg8SIX
	 xP+y/zYMdsAd1pjgm+1yGtiXaDyx1nJcS+l19M+J8S92O8tjgOX0XwjqctQ2LvhmVYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zqj07rRg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C57A606A31A;
	Wed, 23 Dec 2026 12:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zqj07rRg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C38011F000D9;
	Wed, 23 Dec 2026 12:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027489;
	bh=kwhWz/tUBLYqWeL1FOVXoSb7UvU1XzmyGogvykiFXZY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zqj07rRgRegWQGome9KENoQk8j1xTcOEKnp6T0ohddIX2Zvd6FoAOj5oVAEhw+WRK
	 VFwuZtoex64UQc11QDF9h8NiWnPBwbk2eUEUbgnruyuVgpeiNGIiuUfkks7Lon/cEt
	 ZADINhyz7bO8t/+4rKgjYyCN4RvNSvMaVbIJGp0O2iYCFk5fDSPZ8V5ZVh7Y1fzx1w
	 K3UtmaxNoPy6Fk35oLkBdyC/8TDOwQwAygLZRbi8q+yY4lOpYZDNeEIldPTGFrQag4
	 NYpApaKPffrU16ttjo5GGaJnSzZAIIVfdStYl3Gn53qLId63BCijesQ6nC5NWJVyQ8
	 KO1wNhCE627GA==
Date: Wed, 23 Dec 2026 17:34:40 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, John Crispin <john@phrozen.org>, 
	Robert Marko <robert.marko@sartura.hr>
Subject: Re: [PATCH v5 3/3] phy: airoha: Add support for Airoha AN7583 USB PHY
Message-ID: <ayu2fEyKOmwVYbM-@debian>
References: <20261124222452.219832-1-ansuelsmth@gmail.com>
 <20261124222452.219832-4-ansuelsmth@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261124222452.219832-4-ansuelsmth@gmail.com>

On Tue, Nov 24, 2026 at 11:24:33PM +0100, Christian Marangi wrote:
> Add support for USB PHY for Airoha AN7583 SoC, this share some U2 init
> from AN7581 but use a totally different init phase for PLL and
> calibration for U3. Also on AN7583 there is a single USB PHY that init 2
> U2 port and one U3 port. (the USB controller expose 2 hub, one with 2
> usb 2.0 port and one with one 3.0 port)
> 
> A second USB PHY is used for PCIe Gen2 controller and follow the same
> calibration and setup logic of USB.
> 
> Tested-by: Robert Marko <robert.marko@sartura.hr>
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>

Just a couple of comments inline. With those addressed,

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

> ---
>  drivers/phy/airoha/Kconfig          |   11 +
>  drivers/phy/airoha/Makefile         |    1 +
>  drivers/phy/airoha/phy-an7583-usb.c | 2023 +++++++++++++++++++++++++++
>  3 files changed, 2035 insertions(+)
>  create mode 100644 drivers/phy/airoha/phy-an7583-usb.c
> 
> diff --git a/drivers/phy/airoha/Kconfig b/drivers/phy/airoha/Kconfig
> index 634448ee39b5..3e613730e43f 100644
> --- a/drivers/phy/airoha/Kconfig
> +++ b/drivers/phy/airoha/Kconfig
> @@ -22,3 +22,14 @@ config PHY_AIROHA_AN7581_USB
>  	  Say 'Y' here to add support for Airoha AN7581 USB PHY driver.
>  	  This driver create the basic PHY instance and provides initialize
>  	  callback for USB port.
> +
> +config PHY_AIROHA_AN7583_USB
> +	tristate "Airoha AN7583 USB PHY Driver"
> +	depends on ARCH_AIROHA || COMPILE_TEST
> +	depends on OF
> +	select GENERIC_PHY
> +	select REGMAP_MMIO
> +	help
> +	  Say 'Y' here to add support for Airoha AN7583 USB PHY driver.
> + 	  This driver create the basic PHY instance and provides initialize
> + 	  callback for USB port.
> diff --git a/drivers/phy/airoha/Makefile b/drivers/phy/airoha/Makefile
> index 944bf842deba..cbfa5bca98c9 100644
> --- a/drivers/phy/airoha/Makefile
> +++ b/drivers/phy/airoha/Makefile
> @@ -2,3 +2,4 @@
>  
>  obj-$(CONFIG_PHY_AIROHA_AN7581_PCIE)	+= phy-an7581-pcie.o
>  obj-$(CONFIG_PHY_AIROHA_AN7581_USB)	+= phy-an7581-usb.o
> +obj-$(CONFIG_PHY_AIROHA_AN7583_USB)	+= phy-an7583-usb.o
> diff --git a/drivers/phy/airoha/phy-an7583-usb.c b/drivers/phy/airoha/phy-an7583-usb.c

[...]

> +static int airoha_pcie_phy_parse_ports(struct device *dev,
> +				       struct an7583_usb_phy_priv *priv,
> +				       int index, struct device_node *subnode)
> +{
> +	const struct an7583_usb_phy_match_data *data;
> +	struct an7583_usb_phy_instance  *instance;
> +	struct phy *phy;
> +
> +	data = of_device_get_match_data(dev);
> +
> +	if (index >= data->max_instance)
> +		return -EINVAL;

DTB is the source of truth, no need to validate it in the driver. Just parse the
instances directly.

> +
> +	if (!of_device_is_available(subnode))
> +		return 0;
> +
> +	instance = devm_kzalloc(dev, sizeof(*instance), GFP_KERNEL);
> +	if (!instance)
> +		return -ENOMEM;
> +
> +	instance->serdes_phy = devm_phy_get(dev, NULL);
> +	if (IS_ERR(instance->serdes_phy))
> +		return dev_err_probe(dev, PTR_ERR(instance->serdes_phy), "error on serdes phy for PCIe PHY\n");
> +
> +	instance->type = PHY_TYPE_PCIE;
> +
> +	phy = devm_phy_create(dev, subnode, &airoha_phy);
> +	if (IS_ERR(phy))
> +		return dev_err_probe(dev, PTR_ERR(phy), "failed to create phy\n");
> +
> +	priv->phys[index] = phy;
> +	phy_set_drvdata(phy, instance);
> +
> +	return 0;
> +}
> +
> +static int an7583_usb_phy_probe(struct platform_device *pdev)
> +{
> +	const struct an7583_usb_phy_match_data *data;
> +	struct phy_provider *phy_provider;
> +	struct an7583_usb_phy_priv *priv;
> +	struct device *dev = &pdev->dev;
> +	struct device_node *child_np;
> +	int i, ret;
> +
> +	data = of_device_get_match_data(dev);
> +
> +	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
> +	if (!priv)
> +		return -ENOMEM;
> +
> +	for (i = 0; i < AIROHA_USB_PHY_REGS_MAX; i++) {
> +		struct regmap_config conf = {
> +			.reg_bits = 32,
> +			.val_bits = 32,
> +			.reg_stride = 4,
> +		};
> +		void *base;
> +
> +		if (!data->regs_name[i])
> +			continue;
> +
> +		conf.name = data->regs_name[i];
> +		base = devm_platform_ioremap_resource_byname(pdev,
> +							     data->regs_name[i]);
> +		if (IS_ERR(base))
> +			return PTR_ERR(base);
> +
> +		priv->regs[i] = devm_regmap_init_mmio(dev, base, &conf);
> +		if (IS_ERR(priv->regs[i]))
> +			return PTR_ERR(priv->regs[i]);
> +	}
> +
> +	platform_set_drvdata(pdev, priv);
> +
> +	if (device_is_compatible(dev, "airoha,an7583-usb-phy")) {
> +		u8 port;

u8 port = 0;

> +
> +		port = 0;
> +		for_each_child_of_node(dev->of_node, child_np) {

Use for_each_child_of_node_scoped() and you can drop of_node_put().

- Mani

-- 
மணிவண்ணன் சதாசிவம்
