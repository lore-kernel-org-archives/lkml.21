Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945999;
	b=gLpt0WfJSBNmzGCZzq4CXkyMDcbHkRbRUUhSIJtDZv3MxvCoh6VuaoSwA53wJbUhBOLw
	 LYPAAqQoiN8Q+BjAHTANmIpMFMCkMwFSqaGNtkJCmSyrY0NZsgOoJZy5xQuBpSXrVbl0p
	 q66azybY3jfhnWENg1Mn/yhTNuMrZjgt133EOHgQ3EiWu0X4s4RP2pCmBSZNPTDwe6EO+
	 /AJov9OHJI5nj/HbeI69revA3EqVy8sifPZNhOni7sg122j+2SYeTS9Q7SkMkk3WnHMhp
	 MW/UFIhsLoULQyg5guGolhA1izz0Vk+4pNZWy/XhptsAakoHIc1Q2msJZKiqFo7Z3XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945999;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fpWjMSIjMwwkFpJCVmbKYIQgpqNt7A9kfdOd+luGKPA=;
	b=I+JU1DwLzlEGhGA8X9TNzNhhsY20xMI27688rlKBTYMEUlfFqwNb6tCGa+Nkbhxv6/Pe
	 xRayQPv9SHKaYU3blhnqxRZv7YSLL4CGXHincwZ0Vk9TuDWQTlnLaHgyvVvkH9QLsRzAY
	 FqPuuKlJZqSi43+O5EvSVhN0WX17Q5HK9RwfzrWdd4DBm/X8n6cIR6EAIJ/iH4GUwu45l
	 lg4smtRd2kL5rwe6zw5DpU97DqRiMLe8TMMFtNP2Aqez6/mokjVsnUo469kDKt7/6S4iU
	 +Pdt3veUA4GVDxYzmrzFP6Md2KHcZNIbl3+QB+/sFhRratpb7SNKI/xzZ12anMrtbTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxxFJ13D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA07606A68C;
	Thu, 10 Dec 2026 23:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxxFJ13D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED7681F00A12;
	Thu, 10 Dec 2026 23:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796945999;
	bh=fpWjMSIjMwwkFpJCVmbKYIQgpqNt7A9kfdOd+luGKPA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KxxFJ13DjgJzFG34aalrLWVeyLpmudIhWAkrrefyw3s3tVSMuASfWIncceegGzBGD
	 C1KJ1vtBbrjuFL3dTGSPv2uQYVC08BZcg3NOspD3OH0dlcmlU5Db1iCtSJ/jfzOwjl
	 OZA87PofEuVuiRcNa/I6qXpv03ESpMjVioT8xhK9Z+5q9KsUm1HY8L/SjuxEOaE8O+
	 YanxczBB2/cfLsaPdYQ/wOQVv6XY8twEwOe/NzsuPdW4uhP9QNhu9bw2eBNI2S4NdE
	 knHwu7GaAzCkt6DUXFMd8zi5h5KNdezK7aWj+mnMu/hyOe+uCg6U6ms/tzyrww72jT
	 OkSY/QxoFioFw==
Subject: Re: [PATCH net-next v21 05/15] net: dsa: realtek: rtl8365mb: set
 RGMII mode for family D
From: netdev-bot+sashiko@kernel.org
To: namiltd@yahoo.com
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
Date: Thu, 10 Dec 2026 23:39:57 +0000
Message-ID: <179694599745.3148.10734508273201364801@kernel.org>
In-Reply-To: <7139c249-3974-4ea7-bb7b-bd6e9e15c356@yahoo.com>
References: <7139c249-3974-4ea7-bb7b-bd6e9e15c356@yahoo.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message describes the CHIP_DEBUG0 writes in
  rtl8365mb_ext_config_rgmii()…

--

net: dsa: realtek: rtl8365mb: set RGMII mode for family D

This patch configures RGMII on extension interface 1 for family D. It
programs the EXT1 pad controls and clears the EXT1 RGMII TX clock delay
field. It also disables SerDes 1 and muxes the shared pins to MAC7. If
MAC4 already owns EXT1, rtl8365mb_phylink_get_caps() no longer advertises
RGMII for port 7.

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
> index 5c2e47074de4b..ccf20d43b2cba 100644
> --- a/drivers/net/dsa/realtek/rtl8365mb_main.c
> +++ b/drivers/net/dsa/realtek/rtl8365mb_main.c

[ ... ]

> +/* EXT1 pad controls used by the vendor RGMII configuration sequence. */
> +#define RTL8365MB_D_REG_CHIP_DEBUG0				0x1303
> +#define   RTL8365MB_D_SEL33_EXT1_MASK				BIT(9)
> +#define   RTL8365MB_D_DRI_EXT1_RG_MASK				BIT(6)
> +#define   RTL8365MB_D_DRI_EXT1_MASK				BIT(4)
> +#define   RTL8365MB_D_SLR_EXT1_MASK				BIT(1)

[ ... ]

> @@ -1279,6 +1310,55 @@ static int rtl8365mb_ext_config_rgmii(struct realtek_priv *priv, int port,
>  	if (ret)
>  		return ret;
>  
> +	if (rtl8365mb_is_d(priv) && extint->id == 1) {
> +		ret = regmap_update_bits(priv->map,
> +					 RTL8365MB_D_REG_CHIP_DEBUG0,
> +					 RTL8365MB_D_SEL33_EXT1_MASK |
> +					 RTL8365MB_D_DRI_EXT1_RG_MASK |
> +					 RTL8365MB_D_DRI_EXT1_MASK |
> +					 RTL8365MB_D_SLR_EXT1_MASK,
> +					 RTL8365MB_D_SEL33_EXT1_MASK |
> +					 RTL8365MB_D_DRI_EXT1_RG_MASK |
> +					 RTL8365MB_D_DRI_EXT1_MASK |
> +					 RTL8365MB_D_SLR_EXT1_MASK);
> +		if (ret)
> +			return ret;

[Severity: Low]
This isn't a bug, but is the commit message complete about what this
write does? It says:

    On family D, RGMII on extension interface 1 needs additional pin drive
    and slew controls, ...

DRI_EXT1_RG and DRI_EXT1 look like drive controls and SLR_EXT1 looks like
the slew control. This same regmap_update_bits() call in
rtl8365mb_ext_config_rgmii() also sets RTL8365MB_D_SEL33_EXT1_MASK (BIT(9)
of 0x1303) every time RGMII is selected on family D EXT1.

>From its name, SEL33 looks like a 3.3 V pad I/O level select rather than
a drive or slew control. If so, this write sets the EXT1 pad voltage mode
on every family D board and overrides whatever the strap, EEPROM or
bootloader configured. The tree has no register documentation for this
bit, so that reading comes from the name alone.

Could the commit message, and the "EXT1 pad controls used by the vendor
RGMII configuration sequence" comment above the defines, say what SEL33
selects and that it is forced to 1 here?

> +
> +		ret = regmap_update_bits(priv->map,
> +					 RTL8365MB_D_REG_CHIP_DEBUG1,

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/7e21a9eb-14f5-40b1-ab9b-c88434d294e9%40yahoo.com
