Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396546;
	b=v9V1aASAOmK/GHhqLXVZTtssv/q18VmwpWh/66MOaDRTVxvXmk/36CbATXOq9lknw9sE
	 QtP/tMXH0N9qTQrMvR7g6zw9GW62wsg7hRlfLv45oHSAHiGjSanF/4rpfZFT2xOJ59Cub
	 6lFTh8BV6xjtz/f8f0vqzdekKoXeKv4kQ5bQ3dgPfHu86z8hCjNqMzFg5Cnp5JOXvmtfz
	 /UqX8qE6io1l/WeEuaUZOF7miX1mA2n+KmFj6SsFYGSC+ZX+ciP1x+UXV//uhI0fae+RS
	 N+xFLd4IHN8gFXTRgdRCYFcnunKR1Wdb0yYJgqakPG/sisC6zWFL07hei5WRh/I13Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396546;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=im+Xi/JkAz+Bj1lkrgwg6P4wyvYiL+I8UZGmgsicW7E=;
	b=3aO8YWCo7Z8nLQrX6L8aNvQKraBdne2pDZOHUdmbPK0gPIVNJBL3+zQYQZp7zFl25RMF
	 UrGAAYpGP8+856/bKeQukisbthgGbeVjoRs90SvfwV1Zk7HTC/sYZsvx6dSZ/HRYJpZj/
	 4wg31jlxBeVO28Qio+2ZnlU21xfUXEbT7lMc4cBHeqiyLP1b1lIo8W+oJy4X3ohiIB2SL
	 JkZETvhUo62XoSgKsRDiaNjU6U06q0jZ6GNyJ8xHtIHPhW9QMohJk+FhnrCNDoNyuRkvb
	 SbTJCW7QQudvIGBGOSsZkQbipH5gdX8/4Oz5Wv64RxGYi0m4oBAAoM7c0NnAMcaU/7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=BDw6a0j3;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE94606A332;
	Wed, 16 Dec 2026 04:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE94606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=BDw6a0j3
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jq1f64bJWzMlrm;
	Wed, 16 Dec 2026 05:49:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797396542;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=im+Xi/JkAz+Bj1lkrgwg6P4wyvYiL+I8UZGmgsicW7E=;
	b=BDw6a0j3OccSN9nTSA+n88Ex2zO1Fyz9Me+9oE6azyJSC/QdBvNiNZHkh1NO7a0UFQhHV9
	iw/KJqpkxxtWS9KcZ9wNAG9F17f5M1aixij+6HMazSVZJhreGCb2lrUdS1e3Fme+0U81mE
	p+lRKMVJsVxKRQSUiMLvyjT4uD5JFPPBAAjajmlLbS+yZOBJiZZSqFYISIQsQe8IB4dudq
	Jen1Po+8Avud0nOzr4zbSof8I8y1eR06cQE+TZkX1XE6gU5FcmBIqX7jLBcIOZ6MPzmsQQ
	eDcZgPmKDopXjzlaGN4Dysa3i6WW8oceNjCss+kO+wU/YfpL4Y+R6qNSX9mfsg==
Message-ID: <97b33612-e195-4839-8ef0-15c7e06aaca3@mailbox.org>
Date: Tue, 15 Dec 2026 19:23:39 +0100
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
Subject: Re: [PATCH v3 2/3] phy: renesas: Add Renesas Multi-Protocol PHY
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
References: <20261201002008.413380-1-marek.vasut+renesas@mailbox.org>
 <20261201002008.413380-2-marek.vasut+renesas@mailbox.org>
 <85a0ab38-1ff8-4fcc-bedf-2ce07caab5e0@app.fastmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <85a0ab38-1ff8-4fcc-bedf-2ce07caab5e0@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 077446e3e9cc8c43b00
X-MBO-RS-META: ecguccyp57d1j4t1aotqiahp4qaiz4a7

On 12/10/26 6:09 PM, Geert Uytterhoeven wrote:

[...]

>> +static int mp_phy_init_pcie4(struct phy *phy)
>> +{
>> +	struct mp_phy_priv *priv = phy_get_drvdata(phy);
>> +
>> +	if (phy->id != 0 && phy->id != 1) {
>> +		dev_err(priv->dev, "Invalid PHY ID for PCIe 0 or 1\n");
>> +		return -EINVAL;
>> +	}
>> +
>> +	switch (priv->num_lanes[phy->id]) {
>> +	case 2:
>> +		if (phy->id == 0) {
>> +			mp_phy_init_pcie4_ch_req(priv, 0, 0, 0x2020201, 0x80004);
>> +			mp_phy_init_pcie4_ch_clk(priv, 0, 0);
>> +			mp_phy_init_pcie4_ch_rst(priv, 0, 0);
>> +		} else {
>> +			mp_phy_init_pcie4_ch_req(priv, 2, 2, 0x2020202, 0x8);
>> +			mp_phy_init_pcie4_ch_clk(priv, 2, 2);
>> +			mp_phy_init_pcie4_ch_rst(priv, 2, 2);
> 
> "0, 0" and "2, 2" are actually "first, last", with
> 
>      first = phy->id * priv->num_lanes[phy->id]
>      last = first + priv->num_lanes[phy->id] / 4
> 
> right?
> 
>> +		}
>> +		break;
>> +	case 4:
>> +		if (phy->id == 0) {
>> +			mp_phy_init_pcie4_ch_req(priv, 0, 1, 0x2020201, 0x80008);
>> +			mp_phy_init_pcie4_ch_clk(priv, 0, 1);
> 
> Same rule for first and last?

Considering the slight differences between the various cases here, I 
don't think this is worth the extra complexity.

>> +			/* No reset pulse here. */
>> +		} else {
>> +			mp_phy_init_pcie4_ch_req(priv, 2, 3, 0x2020202, 0x8);
>> +			mp_phy_init_pcie4_ch_clk(priv, 2, 3);
>> +			mp_phy_init_pcie4_ch_rst(priv, 2, 3);
> 
> Same rule for first and last?

Same here, this one has a reset pulse for example.

>> +		}
>> +		break;
>> +	case 8:
>> +		mp_phy_init_pcie4_ch_req(priv, 0, 0, 0x2020201, 0x8);
>> +		mp_phy_init_pcie4_ch_req(priv, 1, 3, 0x2020202, 0x8);
>> +		/* No clk settings here. */
>> +		mp_phy_init_pcie4_ch_rst(priv, 0, 3);
>> +		break;
>> +	default:
>> +		dev_err(priv->dev, "Invalid lane count for PCIe 0 or 1\n");
>> +		return -EINVAL;
>> +	}
>> +
>> +	return 0;
>> +}

The rest is addressed in V4, thanks !

-- 
Best regards,
Marek Vasut
