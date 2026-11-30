Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079735;
	b=vld+/YPfSSSiz59nDqVSzW2f+mubygO/mV3o+xfUAXNpnvj+KnSvviKFvZVf2FYleQBR
	 JeCfSsFTs0KzgdB0YYAWdfs9hUQchMH6M/jnYDtkRu30HB7I88Gi7DzyhPyultPxRUTpf
	 oFrLkZ73y/yEgwuhs/2YJf6pnQCI+xVWPPNnOpgwqzLr8TNDIbn0W/tdU1ro1mlAnLvBZ
	 jgT4M96yHaQLYF++ecie53yeeV1nlZFmWajGAETScr2+Z6uW+sSevb9fkW6uWQPGvzRfI
	 5kw76Hrrzoic26nqYeKrGGv+/2g1YgxUfQFFDd1XnEI6ezhc8Y0Ge9kF8ZPHsLjRLyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079735;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=51Fu7bb4JaykEZBRIqWIjBGhzvQuyD1n4m3STTrbVPA=;
	b=3i2SWNasoO/VOauiLAUN0ZGFrI76U7Yk0pp4Fo6AYrWSj6reIGp1HcfuhxzhrHMvmSaQ
	 uEgSwDuLuR+3M2LTRlbA8vrml7KrFwgl9Lp+onTHr9EgrlYmrs6iwIgiuDXkixBJvGmnS
	 0IT2fDgaRV03rVOE0cKlsUGQQJVXLGv+Oaz4yN0fdlWiK2u4NnKvsIennfINL/AnMLcMh
	 da4y+BOwBgOej3bT7RZDM0R+/Cc0vveOAG+ldnDD+SBsZwGORpkoHLX7okVCSfb/lthsS
	 EJdlGgOG2LlExGI/eQvCcpbpsDA5xh5xmwlL18mMmO76QQ9PNBqorTrnEN4d9DqrJHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=M8oUjilX;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C283606A31A;
	Mon, 30 Nov 2026 23:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C283606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=M8oUjilX
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jdffq2x6zz8vbp;
	Tue, 01 Dec 2026 00:02:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796079731;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=51Fu7bb4JaykEZBRIqWIjBGhzvQuyD1n4m3STTrbVPA=;
	b=M8oUjilX+5qzXvArNYT9do1y11pzWRFPic+oR/46LhoIz2MoW3LTz1oqz1TxqVpk3VZlOl
	ScWw9duTQigvTvgqqMUc4l2zbebYWxS+Egv9DY3Q7dNRd3GyoNdR0okaccFPTytMMTLS9R
	pz3/+S0KKorO3Fi8aXbVstwik/XsfO2G4iQMltOJvuRZNra0BoBidR+ttpzCJrd+7s0fHe
	afXXqGbRQBBUA+TlYozX51IBAevBIgBNtZBZi2nOT9AiIcTt8n2T2lnjc9UGMka2eAXuaC
	QxGlIVx9VmVKU0gOraqlpYvxmjG6MnpXYR8C3ae4b+f7P3YatlHbwU5htSAhVw==
Message-ID: <76cc2ebc-9e5c-48eb-8219-4577045f01ac@mailbox.org>
Date: Tue, 1 Dec 2026 00:01:40 +0100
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
Subject: Re: [PATCH v2 2/3] phy: renesas: Add Renesas Multi-Protocol PHY
 driver for R-Car X5H
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Thanh Quan <thanh.quan.xn@renesas.com>,
 Phong Hoang <phong.hoang.wz@renesas.com>, Hai Pham
 <hai.pham.ud@renesas.com>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 Arnd Bergmann <arnd@arndb.de>, Biju Das <biju.das.jz@bp.renesas.com>,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Magnus Damm <magnus.damm@gmail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>,
 Tam Nguyen <tam.nguyen.xa@renesas.com>,
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Vinh Nguyen <vinh.nguyen.xz@renesas.com>, Vinod Koul <vkoul@kernel.org>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-phy@lists.infradead.org
References: <20261129173739.282027-1-marek.vasut+renesas@mailbox.org>
 <20261129173739.282027-2-marek.vasut+renesas@mailbox.org>
 <8e77b7aa-b5cb-4e60-9a01-a37bd6791b22@app.fastmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <8e77b7aa-b5cb-4e60-9a01-a37bd6791b22@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 55076f5fe042fec51f1
X-MBO-RS-META: sfijdxa6b565n4czofcdk4hs39xy1n9i

On 11/30/26 5:42 PM, Geert Uytterhoeven wrote:

Hello Geert,

>> +static void mp_phy_init_pcie4_ch_req(struct mp_phy_priv *priv, const int chs, const int chd,
> 
> unsigned int first, unsigned int last
> 
>> +				     const u32 cntxt2, const u32 txreq)
> 
> No need for all the consts
> 
>> +{
>> +	int ch;
>> +
>> +	for (ch = chs; ch <= chd; ch++) {
> 
> unsigned int ch = ...
> 
> Or perhaps drop ch and just increase first?

Can you please clarify this "Or perhaps ..." part ?

>> +		regmap_set_bits(priv->map, MPPHY_PXCNTXT1(ch), 0x2010002);
>> +		regmap_set_bits(priv->map, MPPHY_PXCNTXT2(ch), cntxt2);
>> +		regmap_set_bits(priv->map, MPPHY_PXTXREQ(ch), txreq);
>> +	}
>> +}

[...]

>> +static int mp_phy_init_pcie4(struct phy *phy)
>> +{
>> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
>> +
>> +	if (priv->num_lanes[phy->id] == 2) {
> 
> switch ()?
> 
> However, I am wondering if the below can be refactored / simplified.
> The loops seem to run from 0 to num_lanes / 2 - 1, with a.o. some
> special handling for the first iteration?

This is the refactored outcome already.

Yes, channel 0 is special. In case of x2/x4 mode, channels 0 or 2 / 0+1 
or 2+3 are used for PCIe0 or PCIe1 respectively ; in case of x8 mode, 
all four channels are used for PCIe0. But there are exceptions regarding 
the reset pulses and clock settings, please see comments in the code below.

>> +		if (phy->id == 0) {
>> +			mp_phy_init_pcie4_ch_req(priv, 0, 0, 0x2020201, 0x80004);
>> +			mp_phy_init_pcie4_ch_clk(priv, 0, 0);
>> +			mp_phy_init_pcie4_ch_rst(priv, 0, 0);
>> +		} else if (phy->id == 1) {
>> +			mp_phy_init_pcie4_ch_req(priv, 2, 2, 0x2020202, 0x8);
>> +			mp_phy_init_pcie4_ch_clk(priv, 2, 2);
>> +			mp_phy_init_pcie4_ch_rst(priv, 2, 2);
>> +		}
>> +	} else if (priv->num_lanes[phy->id] == 4) {
>> +		if (phy->id == 0) {
>> +			mp_phy_init_pcie4_ch_req(priv, 0, 1, 0x2020201, 0x80008);
>> +			mp_phy_init_pcie4_ch_clk(priv, 0, 1);
>> +			/* No reset pulse here. */
>> +		} else if (phy->id == 1) {
>> +			mp_phy_init_pcie4_ch_req(priv, 2, 3, 0x2020202, 0x8);
>> +			mp_phy_init_pcie4_ch_clk(priv, 2, 3);
>> +			mp_phy_init_pcie4_ch_rst(priv, 2, 3);
>> +		}
>> +	} else if (priv->num_lanes[phy->id] == 8) {
>> +		mp_phy_init_pcie4_ch_req(priv, 0, 0, 0x2020201, 0x8);
>> +		mp_phy_init_pcie4_ch_req(priv, 1, 3, 0x2020202, 0x8);
>> +		/* No clk settings here. */
>> +		mp_phy_init_pcie4_ch_rst(priv, 0, 3);
>> +	}
>> +
>> +	return 0;
>> +}
> 
>> +static int mp_phy_init(struct phy *phy)
>> +{
>> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
>> +	struct mp_phy_chan_priv *chan = &priv->chan[phy->id];
>> +	int ret;
>> +
>> +	if (chan->initialized)
>> +		return 0;
>> +
>> +	/*
>> +	 * Note: Current source code support for Ethernet, PCIe initialization
>> +	 * is based on the bare metal code shared by the board team.
>> +	 */
>> +	ret = pm_runtime_get_sync(priv->pd_list->pd_devs[phy->id]);
>> +	if (ret < 0) {
>> +		dev_err(priv->dev,
>> +			"Failed to power on domain for channel %d: %d\n",
>> +			phy->id, ret);
> 
> %pe and ERR_PTR(ret)?

pm_runtime_get_sync() does not return error pointer ?

[...]

>> +static int mp_phy_parse_dt(struct platform_device *pdev, struct mp_phy_priv *priv)
>> +{
>> +	u32 phy_type[2 * MPPHY_NUM_CHANNELS];
>> +	u32 ext_ref_clk[MPPHY_NUM_CHANNELS];
>> +	u32 out_ref_clk[MPPHY_NUM_CHANNELS];
>> +	struct device *dev = &pdev->dev;
>> +	int i, ret;
> 
> unsigned int i
> 
>> +
>> +	ret = device_property_read_u32_array(dev, "renesas,phy-type", phy_type, 8);
>> +	if (ret < 0)
>> +		return dev_err_probe(dev, -EINVAL, "Failed to read PHY configuration\n");
>> +
>> +	ret = device_property_read_u32_array(dev, "renesas,external-ref-clock",
>> +					     ext_ref_clk, 4);
>> +	if (ret < 0)
>> +		return dev_err_probe(dev, -EINVAL, "Failed to read PHY clock configuration\n");
>> +
>> +	ret = device_property_read_u32_array(dev, "renesas,output-repeat-ref-clock",
>> +					     out_ref_clk, 4);
>> +	if (ret < 0)
>> +		return dev_err_probe(dev, -EINVAL, "Failed to read PHY clock out configuration\n");
>> +
>> +	/* Test whether the supplied configuration is valid. */
>> +	for (i = 0; i < ARRAY_SIZE(mp_phy_valid_configs); i++) {
>> +		if (phy_type[0] == mp_phy_valid_configs[i].phy_type[0] &&
>> +		    phy_type[1] == mp_phy_valid_configs[i].phy_type[1] &&
>> +		    phy_type[2] == mp_phy_valid_configs[i].phy_type[2] &&
>> +		    phy_type[3] == mp_phy_valid_configs[i].phy_type[3] &&
>> +		    phy_type[4] == mp_phy_valid_configs[i].phy_type[4] &&
>> +		    phy_type[5] == mp_phy_valid_configs[i].phy_type[5] &&
>> +		    phy_type[6] == mp_phy_valid_configs[i].phy_type[6] &&
>> +		    phy_type[7] == mp_phy_valid_configs[i].phy_type[7])
> 
> memcmp()

The phy_type[] array on the left is u32[], but the 
mp_phy_valid_configs[i].phy_type array on the right is u8[] to conserve 
space, so memcmp() won't work here. I could convert the former into u8[] 
but I'm not convinced doing it only for the sake of using memcmp() is 
good. Then again, this conditional also does not look great.

[...]

-- 
Best regards,
Marek Vasut
