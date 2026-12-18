Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631211;
	b=djIROnN8mod/saouaPrTPth7HHgguuOlvEOCa0joFT/sC3QXxjZcDFDW0n6grAcxYTiU
	 gVJJQiizhXlwv0wQ4/JTf7mmWM4Vmb9FLs8u9jum3JTxlOqENdt8xysncyK/i7ip4y+iC
	 uvsfpsZ6EAHadewVQP4Hii2keqtsOLqx/nTJrIncWfFbR+9Ao4vw4qRZo52zOLtxq3f3C
	 THwdun2YBl4WW3jnr3bzn/03UyToAmAP4P4cTDlqZIV7m9tTuTsgdmsQgbo1chlfPNsU2
	 PJ/jO7EvsfFIB46pAHQKFFGXKdziKxOB6nOFB3TGesTqbTvU+rzU+IvEHLuHLOy0h/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631211;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=zSyoUN3e9RFOC8TWjTbWVN6VqYIjKhsdrlp2GFG3aCs=;
	b=OdDYKCV8tmdgV1Z2CPt5IFQf9RQjTd+0gomBTPsgTrC7PTr10Vswgt2W3135Kz/p3h9m
	 DCyPbpS2v7TFcpvUoDW6Dnw2REgnEUEYU8bkgQGlPZ6ZQ7G2mKHPFSDPIe0ssy9MiVKYB
	 +G3M8MjW0Rti1TEEcQ/KTr/xLFKP3GBhnuirLE2qHurEa7XPTBcq12a0eow9Sf2NaBgNp
	 lRDTTXDxy42R+Fkc4+59UWbJ8hjEw3UPJiGJ0G9ksoXVR4rHPdnWq9AP0TXZ+bYghIHJD
	 fcNKS9vjSdUmdWKhis9V3YyCmG/hWVy38mB/TwTuiNciu6JvmX0His7qk+jfjaBj9vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=uH7FoUuU;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB558606A32D;
	Fri, 18 Dec 2026 22:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB558606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=uH7FoUuU
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jrhQm0GlBz8v1B;
	Fri, 18 Dec 2026 23:00:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797631200;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zSyoUN3e9RFOC8TWjTbWVN6VqYIjKhsdrlp2GFG3aCs=;
	b=uH7FoUuUAV2iE28BgBc8xHJG2B9DCPxIK/8ux5874nWdC1otsO6/z4sz3p0EmbFW3vBv1s
	DuocXERbkqPXwGU1fbo15XpFKLCW9DZiVI2630yKfv+HuvsevtvmXPAP7FjDon4QpKJpxs
	IPGyrP8jKb+4ll9yLi6PxwXeNb4aU97hc3sSyn9lp+izkuTDClHWCOOaaMdSLA5w8qlKJx
	4bCmnURKZ/bTn39Zakgl0mTpFLMoF1Tl6zYoz9VtPAf93foRP5SEUefBOVHFMuEZ0SrHvb
	NYPA+e8GJTOfekKyFbET7Z7Fxx5XF1Ag4bhmlkX0GWrLUBqtjC6aXcXHEVimhA==
Message-ID: <a0a86cbb-dabf-4671-b80d-6f15ed46ed69@mailbox.org>
Date: Fri, 18 Dec 2026 22:59:57 +0100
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
Subject: Re: [PATCH v4 2/3] phy: renesas: Add Renesas Multi-Protocol PHY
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
References: <20261215184723.332083-1-marek.vasut+renesas@mailbox.org>
 <20261215184723.332083-3-marek.vasut+renesas@mailbox.org>
 <793a85ae-d177-45ab-b27a-c9ef174ad8e1@app.fastmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <793a85ae-d177-45ab-b27a-c9ef174ad8e1@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 231608cd2fabe7f5aa1
X-MBO-RS-META: o5desi4xhbf548rnqh4x3o1thw9xp33b

On 12/18/26 2:58 PM, Geert Uytterhoeven wrote:

Hello Geert,

>> +struct mp_phy_priv {
>> +	void __iomem *base;
>> +	struct device *dev;
>> +	struct dev_pm_domain_list *pd_list;
>> +	struct reset_control *reset_core;
>> +	struct reset_control_bulk_data reset_phy[MPPHY_NUM_CHANNELS];
>> +	struct clk_bulk_data *clks;
>> +	int num_clks;
>> +	const struct firmware *fw;
>> +	struct regmap *map;
>> +	struct mp_phy_chan_priv chan[MPPHY_NUM_CHANNELS];
>> +	u32 num_lanes[MPPHY_NUM_PCIE];
> 
> num_lanes is only compared to literal numbers 2, 4, or 8, or divided
> by two to get the number of pairs.
> Perhaps replace it by num_pairs or num_lanepairs?

It is called lanes with PCIe, so let's keep that.

As for the rest, whatever was still applicable is applied, thanks !

[...]

-- 
Best regards,
Marek Vasut
