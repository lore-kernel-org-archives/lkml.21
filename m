Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440535;
	b=FrRWQZutYL+nuK26MUjH2uRdMCZgkdNbJiGEgtE/MzGlDzorCk2dpjVsrIfDDMMa9K0L
	 toKkGKyH+xjjQjw31ewlvHE0Wyl30XIE+MdAAin5eAfdN/OFHgTG2b+iO0C8T7H4GVNo+
	 bESdvRP9Q8+G2vR1zIXqAZo9pyLy9YmMepQXeJSqSuM740t6EZEE4cHOqkulC2PUCeosG
	 kz0jWhWUiASO9/08Ynv7I/sP8/5RZIsGOx5YEpfXh/I2EWoMNXpZUlwr8vit0rTor3A+E
	 7gQAzfuIKN9RizT5enZekyHxFdpOtB0sxCYPybsYoRsrx2SHtyjYCPuVrZq2tio5ueg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440535;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=l3GEm9F9fN9cvirZv/0FaihGORUKR3BhpmnlgZ26RkE=;
	b=HN8JJSu4ytcg3MuWuMBHOMt7WL680LbCYkcinx01P7vILnURfk8cToqftColKZYStpAw
	 OFWClcchOFr9VpKTXch7kMN9xeyvvE9m7JltJvpi8lfY+zUu5LSydycS7F2HPERMXhx4X
	 RaMj1LTqSrz2go8ssrz/k2WOHUw5Zpl9Rkx1KhO1E/x54eDz9N1weopcjT1N1rnnpVZaW
	 OsdmRTyfo9OIuzvHdjGaPlDiUCY/JS2JM+cUnTO6zHliZphY6XUZB8N/gDnYiuFQx2nTj
	 0+ua0MstOQ2R0C+Lpii6eLivowdM12nlnjLQHchkXia2ZJPmSCctF96OAhepkc3QEjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEQv5nnG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE0B606A321;
	Wed, 16 Dec 2026 17:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEQv5nnG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFF7E1F01565;
	Wed, 16 Dec 2026 17:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440535;
	bh=l3GEm9F9fN9cvirZv/0FaihGORUKR3BhpmnlgZ26RkE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CEQv5nnGq5tDGLin70zt1mui7URT5orSmu/Hp/dDlNUAUx7j1z0TTEK7v+yj5+Xby
	 SR7ei68JFH+UQWDHZyHZeXlzjtu4CvIrBd8Vn8yA5xzcoikl2ocOSJa5Q+fcysRXOp
	 B3VtWUsADqR++eKNwxeLGPi+RxwqPO//u4ehAalgaCRM8mMNWpcCL0t5dWS/MmcNAG
	 KKr2O2fOcX413A6Cwl0q7CnWXxp3nybfOd3I1vdpRYWI8EbvHD0p0FbbtaSF38JuQU
	 b8XAQFSXieIY1uQgNfyKlvX/3n+NrX50tQqza4HXiuXw77qDj+5R9HJpuyKZfDClah
	 776KqSER0xPkA==
Subject: Re: [PATCH net-next 2/2] net: phy: air_en8811h: add surge protection
 5R option for AN8811HB
From: netdev-bot+sashiko@kernel.org
To: weiting.lee@airoha.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 bjorn@mork.no, ericwouds@gmail.com, frank-w@public-files.de,
 joseph.lin@airoha.com, wenshin.chung@airoha.com, lucien.jheng@airoha.com,
 albert-al.lee@airoha.com
Date: Wed, 16 Dec 2026 17:02:13 +0000
Message-ID: <179744053338.3136.8384931952582553884@kernel.org>
In-Reply-To: <20261214015912.4000720-3-weiting.lee@airoha.com>
References: <20261214015912.4000720-3-weiting.lee@airoha.com>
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

- [Low] The patch puts the AN8811HB surge-protection setup inside
  en8811h_wait_mcu_ready() in drivers/net/phy/air_en8811h.c (lines…
- [Low] The new debug message in an8811hb_surge_protect_cfg()
  (drivers/net/phy/air_en8811h.c:361), phydev_dbg(phydev, "Surge…
- [Low] an8811hb_surge_protect_cfg()
  (drivers/net/phy/air_en8811h.c:347-363) can only set…

--

net: phy: air_en8811h: add surge protection 5R option for AN8811HB

This patch adds an optional "airoha,surge-5r" property for the AN8811HB.
When the property is present, the driver sets BIT(3) of the BUCKPBUS
register AIR_PHY_CONTROL to enable 5R surge protection mode. The setup
runs from en8811h_wait_mcu_ready().

> diff --git a/drivers/net/phy/air_en8811h.c b/drivers/net/phy/air_en8811h.c
> index 01a8ce85acb97..c60fb60123801 100644
> --- a/drivers/net/phy/air_en8811h.c
> +++ b/drivers/net/phy/air_en8811h.c

[ ... ]

> @@ -343,10 +344,34 @@ static int air_write_buf(struct phy_device *phydev, u32 address,
>  	return phy_restore_page(phydev, saved_page, ret);
>  }
>  
> +static int an8811hb_surge_protect_cfg(struct phy_device *phydev)
> +{
> +	struct device *dev = &phydev->mdio.dev;
> +	int ret;
> +
> +	if (!device_property_read_bool(dev, "airoha,surge-5r"))
> +		return 0;
> +
> +	ret = air_phy_buckpbus_reg_modify(phydev, AIR_PHY_CONTROL,
> +					  AIR_PHY_CONTROL_SURGE_5R,
> +					  AIR_PHY_CONTROL_SURGE_5R);

[Severity: Low]
Can AIR_PHY_CONTROL_SURGE_5R stay set when the DT doesn't have
"airoha,surge-5r"?

When the property is absent, this returns early and the register is not
touched. When it is present, mask and set are both BIT(3). So the 0R
state is never written.

On AN8811HB, the only reset before this point is the MCU soft reset in
an8811hb_mcu_assert() and an8811hb_mcu_deassert():

    ret = __air_pbus_reg_write(priv->pbusdev, AN8811HB_MCU_SW_RST,
                               AN8811HB_MCU_SW_RST_HOLD);

Nothing in the driver shows that this reset puts 0x3a9c back to its
power-on value. BIT(3) could already be set by a bootloader, by a
previous kernel through kexec, or by an earlier bind with a DT that had
the property. In that case the PHY would keep running in 5R mode even
though the current DT describes 0R.

The driver never touched this bit before this patch, so this is not a
regression in that scenario. Would it make sense to write the bit in
both directions, for example mask = BIT(3) and set = present ? BIT(3) :
0, so the hardware matches the DT on every MCU start?

> +	if (ret < 0)
> +		return ret;
> +
> +	phydev_dbg(phydev, "Surge protection mode: 5R");

[Severity: Low]
This isn't a bug, but this format string has no trailing "\n". The other
phydev_dbg() calls in this driver end with one, for example "CRC Check
%s!\n", "MCU asserted\n" and "MCU deasserted\n".

> +	return 0;
> +}
> +
>  static int en8811h_wait_mcu_ready(struct phy_device *phydev)
>  {
>  	int ret, reg_value;
>  
> +	if (phy_id_compare_model(phydev->phy_id, AN8811HB_PHY_ID)) {
> +		ret = an8811hb_surge_protect_cfg(phydev);
> +		if (ret < 0)
> +			return ret;
> +	}
> +

[Severity: Low]
This isn't a bug, but is en8811h_wait_mcu_ready() the right place for
this configuration? With this change, a helper whose job is waiting for
the MCU also writes a register, depending on the PHY model.

It has three callers: an8811hb_load_firmware(), en8811h_load_firmware()
and en8811h_restart_mcu(). The EN8811H-only en8811h_load_firmware() now
runs a model check it never needs. On AN8811HB, the bit is re-applied on
every MCU start or restart, always before EN8811H_FW_CTRL_1_FINISH is
written.

Is it a hardware requirement that the bit is set before
EN8811H_FW_CTRL_1_FINISH, and that it is set again on every MCU restart?
If so, could the commit message or a comment say so? If not, would it be
clearer to call an8811hb_surge_protect_cfg() from the AN8811HB-specific
firmware load and restart paths? Otherwise any future caller of
en8811h_wait_mcu_ready() will also do this register write.

>  	ret = air_phy_buckpbus_reg_write(phydev, EN8811H_FW_CTRL_1,
>  					 EN8811H_FW_CTRL_1_FINISH);
>  	if (ret)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214015912.4000720-1-weiting.lee%40airoha.com
