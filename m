Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252892;
	b=sRWbmpxxiLMkBkSpuqcnU8J+katXB3MA/v8O8/iF5QI7aqgwg9dt/K5d4zLw+QtBQcMt
	 KHOab/zfosXDpV5Ar8tM+VXCwmAXymRBxskViGKFXCEz2pb4a5veWIjFWfEBOtcFAMev1
	 ZwKRINcRcR59HTJV/0WaD38OJQqRV97jcjm/GzH6KPV2ZchpdVsRYh4yrdplvT3DpuiZx
	 nj4ES87jIYwqvtIIOCAkgmXvUOs/Ed8aUqpYuOQuGwh4KJfBBz1CNVdZSH0VWJEA2/hhw
	 Q8L3pqx54rzcm0LE16PM1mkPHeMXfTPTo5/oydAyLe1MVnrQyey78eHeRHiAu6Gm1cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252892;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=bSfiWHKvU0s/tTaLeeRDQC1YGn1V2tqTrG1vuwoyMgg=;
	b=WBY6P68YNNUxPSFTNkB1/sr7kq0HuBMU+GqQUFH0pYpkQSvftWD67ztBV/npG6LUQnS8
	 A/ISRZMhuLk6aQkPoQJHxRgN+8vY7yByM2XYC76Hh0BT22f2tYVaJgKqqcK0MLWNlfvkL
	 xbjOSg93dA0KtCvA2CZ8w5BJr6OPvoX6ZEW1fqXM1yZERNqCZE4OrpsNNnClOPBA9LCKU
	 M2/yM5ktfQHT7N+a8gv4woPCIcxdRSBgFBFffC8q7TVVrglJZHIOPJ6RxkPevm34QExm+
	 52x+C1YmeyshpsZjoiewlshWavKS9EFDxZhDn6YiLF/c9PIbtgNk8w0u2lIUF6m+Kaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=aCbbVtMc;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAE5606A31D;
	Mon, 14 Dec 2026 12:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FAE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=aCbbVtMc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797252889;
	bh=JoRaBq9a95phrnboD8rtOMU4ySink3Tk95tmc/r4oME=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=aCbbVtMcKArFTFQoMX3gzN2kQr7V/WbKZCgBfAM+lZCfO4n1B+Lv2hht6hbLbXYRS
	 lZ9gL80BKhYii8zUa9X/pFlMcnhz3jHdhMwr66OtACEeD24l/9JjaItStGkDXfG2n3
	 eRRv2nasGzmS0uJNEq0OOWPHIgsiiL3ebewTFTUrkLGNpctKBtdC92wpkeF2D9r4gv
	 JOkShIw/9HYOIrNXm1vuxAsRCvsmkLhaG2ULnjw7ppOdzhhjgwXCRy89SpTmM1/oYD
	 3WXQNOZvGOTiDulcC1KQ45Yn+ouO/TQrxp4vghjanL9OwwA7AH6AAAu3gUX7h4qlA0
	 Ugczmi9tApIFQ==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 632DE17E04C7;
	Mon, 14 Dec 2026 13:54:49 +0100 (CET)
Message-ID: <baa6f2ca-42ce-4356-b2cc-b446045fd7cf@collabora.com>
Date: Mon, 14 Dec 2026 13:54:48 +0100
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
Subject: Re: [PATCH v13 2/2] regulator: Add support for MediaTek MT6373 SPMI
 PMIC Regulators
To: Mark Brown <broonie@kernel.org>
Cc: lgirdwood@gmail.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, matthias.bgg@gmail.com, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261210101219.9931-1-angelogioacchino.delregno@collabora.com>
 <20261210101219.9931-3-angelogioacchino.delregno@collabora.com>
 <179691144690.176092.17471848872421729253.b4-review@b4>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <179691144690.176092.17471848872421729253.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 15:04, Mark Brown wrote:
>> Add a driver for the regulators found on the MediaTek MT6373 PMIC,
>> fully controlled by SPMI interface.
>> This PMIC regulates voltage with input range of 2.6-5.0V, and features
>> 10 buck converters and 21 LDOs.
>>
>> This PMIC is usually found on board designs using the MT6991 or
>> MT8196 SoC, in combination with the MT6363 PMIC.
>>
>> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
>> ---
>>   drivers/regulator/Kconfig                  |  10 +
>>   drivers/regulator/Makefile                 |   1 +
>>   drivers/regulator/mt6373-regulator.c       | 759 +++++++++++++++++++++
>>   include/linux/regulator/mt6373-regulator.h | 155 +++++
>>   4 files changed, 925 insertions(+)
>>   create mode 100644 drivers/regulator/mt6373-regulator.c
>>   create mode 100644 include/linux/regulator/mt6373-regulator.h
>>
>> diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
>> index 390d109ad932..b5eef6aab6ef 100644
>> --- a/drivers/regulator/Kconfig
>> +++ b/drivers/regulator/Kconfig
>> @@ -1014,6 +1014,16 @@ config REGULATOR_MT6370
>>   	  This driver supports the control for DisplayBias voltages and one
>>   	  general purpose LDO which is commonly used to drive the vibrator.
>>   
>> +config REGULATOR_MT6373
>> +	tristate "MT6373 SPMI PMIC regulator driver"
>> +	depends on SPMI
>> +	select REGMAP_SPMI
> 
> You also need IRQ_DOMIN for irq_create_fwspec_mapping() and
> irq_find_host().

Whoops. Right.

> 
>> +static inline unsigned int mt6373_map_mode(unsigned int mode)
>> +{
>> +	switch (mode) {
>> +	case MT6373_REGULATOR_MODE_NORMAL:
>> +		return REGULATOR_MODE_NORMAL;
>> +	case MT6373_REGULATOR_MODE_FCCM:
>> +		return REGULATOR_MODE_FAST;
>> +	case MT6373_REGULATOR_MODE_LP:
>> +		return REGULATOR_MODE_IDLE;
>> +	case MT6373_REGULATOR_MODE_ULP:
>> +		return REGULATOR_MODE_STANDBY;
> 
> set_mode() doesn't implement _STANDBY?
> 

I forgot to remove it, thanks - initial plan was to support that but then I
realized that I don't actually have enough information to confidently enable
support for that, so... removed in v14 - both here and in bindings.

>> +static int mt6373_vmch_eint_enable(struct regulator_dev *rdev)
>> +{
>> +	const struct regulator_desc *rdesc = rdev->desc;
>> +	int ret;
>> +
>> +	/* Handle pulldown/pullup here as this needs to be set before power enable */
>> +	ret = regmap_update_bits(rdev->regmap,
>> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_ADDR,
>> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_POL_BIT,
>> +				 rdev->constraints->pull_down ?
>> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_POL_BIT : 0);
> 
> This looks like it's setting an interrupt polarity - why is that keyed
> off a pull down?
> 

Because I genuinely thought that this was controlling regulator pull down, but
thanks for spotting that because, upon further inspection, that register write
was here to fixup a wrong register default value.

Besides, this regulator being documented in the datasheet as the one for vmmc
that also controls detection (internally to the pmic) and being used as such in
all of the smartphones, chromebook and genio boards makes it safe to apply the
correct default polarity bit unconditionally - and I'll do just that.

Sorry about the overlook.

>> +static int mt6373_buck_write_secure(struct regmap *map, u16 reg, u16 mask, u16 val)
>> +{
>> +	u16 key;
> 
> This isn't used, it should warn and fail to build.
> 

Yeah, locally it doesn't fail to build - but I missed that, fixed for v14.

>> +static int mt6373_set_ocp(struct regulator_dev *rdev, int lim, int severity, bool enable)
>> +{
>> +	struct mt6373_regulator_info *info = rdev_get_drvdata(rdev);
>> +
>> +	/* MT6373 supports only enabling protection and does not support limits */
>> +	if (lim || severity != REGULATOR_SEVERITY_PROT || !enable)
>> +		return -EINVAL;
> 
> -EOPNOTSUPP
> 
>> +static const struct of_device_id mt6373_regulator_match[] = {
>> +	{ .compatible = "mediatek,mt6373-regulator" },
>> +	{ /* sentinel */ }
>> +};
> 
> MODULE_DEVICE_TABLE()
> 

Both also fixed for v14.

Thanks,
Angelo
