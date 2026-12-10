Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911453;
	b=XRpQc/gFEu4Cu5aEpcgTt11bl5Ul3XC52fetUgYEiITTgfeyA8AA9au3nW9YHTbK8XI+
	 IfBTSLH9IWo6xYfHlmlNjfk/Qi1f/nt7LORfXiaSMjF+DB0/QiMREvy20PtAUkFZBktvM
	 5BC1/JNBe/ODm0P8Oc+fn2XO3Ld74Nzj4766aaeuIaYQABmaCQdUdgrCDDNMB7yPHLGHA
	 5cD0UBKVLelUfOm9ZXaWkQNN7ZYFjAkYShFeS2Jc9l7xE+0WfIeVgEmt6e7w3jew2L8Tn
	 Lt706FgUFMOmH8ARYAkbIFMjW9WxuYvS9buLasy6kfXat+a0qDkIwVCa2sKhCTQU5aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911453;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=go3z3hd3Kp6DPV/Aqw4jTlv+nrSHaMmCD2mSMYE30pI=;
	b=1jUYx2/ySAcc6tP+QqBVEBRgOT/pVSsEYb6AkL31ISezA9u0DemABIvyEzTC1v4Ne3T8
	 hUStvAsunKbHM63DyXh21A9rdHDUXSusFEszx35+nBRFr+dny2mB/I8mU92nad5Bfer3y
	 abL477i9e171/cKuo3oCIFhqUgRtBRyNkK4Gw2s3KFpRdfwDGk/oGKeZmWVcIUVWK7jGl
	 c6tzCzxkZztC7GreQ/Qqnt/8rs9TlDhO8bzKzXccOIBptQV/BTw/CuoPfOs/wKReOMPnV
	 xsUIff+YsbYlZO78tkRGbulCEAvmefPwR9+VW8PLW2xdlftTul1X5JgGrfxiX8o8KBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtCBookW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E2F606A688;
	Thu, 10 Dec 2026 14:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtCBookW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7230B1F0092B;
	Thu, 10 Dec 2026 14:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911453;
	bh=go3z3hd3Kp6DPV/Aqw4jTlv+nrSHaMmCD2mSMYE30pI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CtCBookWAGGwl1WF5AmVvoGo5rM+x2Khf29utJVx17W9c1gPqe813hesG3GHuCJSQ
	 OR8hXegXAoGva1B2X/G33si2Arvjt1mh1Ogq5usW6X8EwviDrS+Sea5ccENL5JHn9G
	 x/sOBAiPPkTM1tdrzLSl2pJICl0H3iirDVxUhqlN7y4dr2NsXsh3b0VbItFtWlcUnD
	 QirPRJVI81qXNeYPvzE8mg8HFutAL1Fvnm5vslXi7370GIN0WM+W++D0ebHrgL5vAg
	 msCkE4G0ejdTo2XmD/P1bvNy9TWdGM3H06rXJJPvzKsR/3v6Nx/w32fB1KHzet7N+Z
	 ChQv1AwwtfhnA==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v13 2/2] regulator: Add support for MediaTek MT6373
 SPMI PMIC Regulators
From: Mark Brown <broonie@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: lgirdwood@gmail.com, broonie@kernel.org, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, matthias.bgg@gmail.com, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
In-Reply-To: <20261210101219.9931-3-angelogioacchino.delregno@collabora.com>
References: <20261210101219.9931-1-angelogioacchino.delregno@collabora.com>
 <20261210101219.9931-3-angelogioacchino.delregno@collabora.com>
Date: Thu, 10 Dec 2026 14:04:06 +0000
Message-Id: <179691144690.176092.17471848872421729253.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3152; i=broonie@kernel.org;
 h=from:subject:message-id; bh=tZDHFmjBMkU15eQnDdrJwtwMcAgVoOg01QUUpb8dbQA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlNoZ/O6Z0SIXHxa41+Y521tNzpx49mxGuzX9e0zcji
 aFHZGJTRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACYyX4jhf7yhtL1Z6JzUz1tr
 1v562VDe99TGZM6Gkyx7vhttzuh+FcLwP06+5ZnfLObsI6LXUgvUstUi3V3ygucms8/bZBCzQVC
 NFwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Add a driver for the regulators found on the MediaTek MT6373 PMIC,
> fully controlled by SPMI interface.
> This PMIC regulates voltage with input range of 2.6-5.0V, and features
> 10 buck converters and 21 LDOs.
> 
> This PMIC is usually found on board designs using the MT6991 or
> MT8196 SoC, in combination with the MT6363 PMIC.
> 
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> ---
>  drivers/regulator/Kconfig                  |  10 +
>  drivers/regulator/Makefile                 |   1 +
>  drivers/regulator/mt6373-regulator.c       | 759 +++++++++++++++++++++
>  include/linux/regulator/mt6373-regulator.h | 155 +++++
>  4 files changed, 925 insertions(+)
>  create mode 100644 drivers/regulator/mt6373-regulator.c
>  create mode 100644 include/linux/regulator/mt6373-regulator.h
>
> diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
> index 390d109ad932..b5eef6aab6ef 100644
> --- a/drivers/regulator/Kconfig
> +++ b/drivers/regulator/Kconfig
> @@ -1014,6 +1014,16 @@ config REGULATOR_MT6370
>  	  This driver supports the control for DisplayBias voltages and one
>  	  general purpose LDO which is commonly used to drive the vibrator.
>  
> +config REGULATOR_MT6373
> +	tristate "MT6373 SPMI PMIC regulator driver"
> +	depends on SPMI
> +	select REGMAP_SPMI

You also need IRQ_DOMIN for irq_create_fwspec_mapping() and
irq_find_host().

> +static inline unsigned int mt6373_map_mode(unsigned int mode)
> +{
> +	switch (mode) {
> +	case MT6373_REGULATOR_MODE_NORMAL:
> +		return REGULATOR_MODE_NORMAL;
> +	case MT6373_REGULATOR_MODE_FCCM:
> +		return REGULATOR_MODE_FAST;
> +	case MT6373_REGULATOR_MODE_LP:
> +		return REGULATOR_MODE_IDLE;
> +	case MT6373_REGULATOR_MODE_ULP:
> +		return REGULATOR_MODE_STANDBY;

set_mode() doesn't implement _STANDBY?

> +static int mt6373_vmch_eint_enable(struct regulator_dev *rdev)
> +{
> +	const struct regulator_desc *rdesc = rdev->desc;
> +	int ret;
> +
> +	/* Handle pulldown/pullup here as this needs to be set before power enable */
> +	ret = regmap_update_bits(rdev->regmap,
> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_ADDR,
> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_POL_BIT,
> +				 rdev->constraints->pull_down ?
> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_POL_BIT : 0);

This looks like it's setting an interrupt polarity - why is that keyed
off a pull down?

> +static int mt6373_buck_write_secure(struct regmap *map, u16 reg, u16 mask, u16 val)
> +{
> +	u16 key;

This isn't used, it should warn and fail to build.

> +static int mt6373_set_ocp(struct regulator_dev *rdev, int lim, int severity, bool enable)
> +{
> +	struct mt6373_regulator_info *info = rdev_get_drvdata(rdev);
> +
> +	/* MT6373 supports only enabling protection and does not support limits */
> +	if (lim || severity != REGULATOR_SEVERITY_PROT || !enable)
> +		return -EINVAL;

-EOPNOTSUPP

> +static const struct of_device_id mt6373_regulator_match[] = {
> +	{ .compatible = "mediatek,mt6373-regulator" },
> +	{ /* sentinel */ }
> +};

MODULE_DEVICE_TABLE()

-- 
Mark Brown <broonie@kernel.org>
