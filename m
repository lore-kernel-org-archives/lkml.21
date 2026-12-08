Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698674;
	b=hF2Nnrt7XZmKr8TYBaVAo2YnMKvk1ybwiHX9C/mvbe8+TDxMOfXyuBopgJ6rFvlUheiX
	 xMeAtOQpalvtJAviUHJAgt52bo5fXjnM++NzNv0Z1mrmytan1NyPw4iNSU1ONN581T3J2
	 kftgzKjp7vlvTKiRbc1N17k7olMvDPqYpZKWLpVJxuKH/AYmW5ZTUgOmsiNAUvZrjyvvm
	 d47KJZxU/ZrxFVOBDSWCvQiOIB2WTRPArigWWrXMJHqqo1mZxVoNZrwsq8jbakRTmz6cu
	 cXHD4af1ZIMg2Yc8Gi3VNcwdiF/gcWkAM1HrmxJuI5xevluIO7B1Ctw3rk2cPW204eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698674;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=clX5gC+0vEDf9c/aFlXwGzar5ThTyJEFWLfkW+mBEGc=;
	b=vl7j1HkoZ2CIuSBJDwKT5MLRKZ8ye+TJhcWpk6EJGGCEKR35N27wvZ7d7R5jo2biztuA
	 Eh6p0lQlcfUAboXJhBfna4Pqr2rsQG6pXE3lNm2hkt0Chai7A47WNO6kVKScLKraLnLx2
	 exYML/SgUQVsySd9wcn2WUsJz7+83VPB6u3JHkIwJQ6BOOhlmPsIQF6zcFZApgXJDpiE2
	 jreSIuvLgjEXiV6N6Vl6wVuxK5pOqjad56ATD0tgcTuOF0ro71Iy/amB7bi/U1F9v9WMV
	 9+dpqZq5OEwVF5+U1nxOcWikvffqZwj8HNCKV77tKhi9fLSYO8JBXizU4hL4dh7ba5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azgZXE36;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6BB606A334;
	Tue,  8 Dec 2026 02:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azgZXE36
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05A811F0092B;
	Tue,  8 Dec 2026 02:57:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698673;
	bh=clX5gC+0vEDf9c/aFlXwGzar5ThTyJEFWLfkW+mBEGc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=azgZXE36/aa+ZgfX/sqVvdbF71IOJZiwbGfkAl+h1y7Gl20Om52HGtmJV5PSOnWg9
	 MDa7mDbGVd7h0F+TrSsqCodhzHHFzTeOhhcE9KXFQPK/M9jMFvPDVWREYktuw6COpe
	 kXWthbEFcgJMHBsejpvIL3m8udI6ICQdgDs/ksPdh9+pB+nt+J7xCoOXyQtL1TAavi
	 n5zg9N0mpOUyrxG+//q0YrKUjed6vUOBoDbPzsj36Zg0mLN23RgvJdN1fkiUhRrknr
	 uYb9bDT6z08TlsSFuPocyRdpQq8GGakZeZyLl4jwxLbMElMmBcLkM02t+y2y/CFyZP
	 WV+56Vy6/PFdw==
Subject:
 Re: [PATCH net-next v4 2/5] net: rnpgbe: Report link settings through ethtool
From: netdev-bot+sashiko@kernel.org
To: dong100@mucse.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, vadim.fedorenko@linux.dev,
 u.kleine-koenig@baylibre.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, yaojun@mucse.com
Date: Tue, 08 Dec 2026 02:57:52 +0000
Message-ID: <179669867257.3148.1416196550668194304@kernel.org>
In-Reply-To: <99BAEBCE8E446AA4+20261207025112.2204720-1-dong100@mucse.com>
References: <99BAEBCE8E446AA4+20261207025112.2204720-1-dong100@mucse.com>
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

- [Low] In rnpgbe_setup_default_link()
  (drivers/net/ethernet/mucse/rnpgbe/rnpgbe_chip.c), this patch quietly…
- [Low] The commit message leaves out a user-visible feature the patch
  adds: MDI/MDI-X reporting.

--

net: rnpgbe: Report link settings through ethtool

This adds get_link_ksettings support to the rnpgbe driver. At probe the
driver now caches link capabilities from a new GET_LANE_STATUS firmware
query. It also changes the default link setup so TP ports autonegotiate
and fibre and backplane ports are forced to 1 Gb/s full duplex.

> diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_chip.c b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_chip.c
> index dcc8233e024e1..3a2f62f0630da 100644
> --- a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_chip.c
> +++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_chip.c
> @@ -64,12 +64,42 @@ int rnpgbe_reset_hw(struct mucse_hw *hw)

[ ... ]

>  int rnpgbe_setup_default_link(struct mucse_hw *hw)
>  {
> -	return mucse_mbx_set_link(hw, RNPGBE_DEFAULT_ADV, true, 0, 0,
> -				  ETH_TP_MDI_AUTO);
> +	u32 advertising = hw->link_config.supported & RNPGBE_DEFAULT_ADV;
> +	bool autoneg = hw->link_config.status & MUCSE_LINK_TP;
> +	u8 duplex = DUPLEX_UNKNOWN;
> +	u32 speed = SPEED_UNKNOWN;
> +	int err;
> +
> +	if (!autoneg) {
> +		advertising &= RNPGBE_FW_ADV_1000_FULL;
> +		speed = SPEED_1000;
> +		duplex = DUPLEX_FULL;
> +	}

[Severity: Low]
This changes how fibre and backplane ports are set up at probe. Before
this patch, rnpgbe_setup_default_link() asked every port to autonegotiate
using the copper advertisement mask:

    return mucse_mbx_set_link(hw, RNPGBE_DEFAULT_ADV, true, 0, 0,
                              ETH_TP_MDI_AUTO);

That code came from commit 92a671d510a8 ("net: rnpgbe: Add link status
handling support"), which has already been merged.

The commit message says:

    These devices support autonegotiation only on TP ports.

If that limit applied before this patch too, the current code sends an
unsupported autoneg request to every non-TP port. What happens on that
hardware with the old configuration? Do fibre or backplane ports fail to
link, or link at the wrong speed? Or does firmware just ignore the request?

Could this part be split out of the ethtool reporting patch as a separate
fix with a Fixes: 92a671d510a8 tag? As it stands, trees that carry
92a671d510a8 only get the corrected configuration if they also take the
get_link_ksettings feature. The later patches in the series keep this
logic here and don't split it out.

> +
> +	err = mucse_mbx_set_link(hw, advertising, autoneg,
> +				 autoneg ? 0 : speed, autoneg ? 0 : duplex,
> +				 ETH_TP_MDI_AUTO);

[ ... ]

> diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c
> index 506233f62698f..bebbfabe74e8d 100644
> --- a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c
> +++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c
> @@ -2,9 +2,127 @@

[ ... ]

> +static int rnpgbe_get_link_ksettings(struct net_device *netdev,
> +				     struct ethtool_link_ksettings *cmd)
> +{

[ ... ]

> +	spin_lock_irqsave(&mucse->link_lock, flags);
> +	if (netif_carrier_ok(netdev) && hw->link) {
> +		cmd->base.speed = hw->speed;
> +		cmd->base.duplex = hw->duplex ?
> +				   DUPLEX_FULL : DUPLEX_HALF;
> +		if (status & MUCSE_LINK_TP)
> +			cmd->base.eth_tp_mdix = hw->mdix;
> +	}
> +	spin_unlock_irqrestore(&mucse->link_lock, flags);
> +
> +	if (status & MUCSE_LINK_TP) {

[ ... ]

> +		cmd->base.port = PORT_TP;
> +		cmd->base.phy_address = hw->link_config.phy_addr;
> +		cmd->base.eth_tp_mdix_ctrl = hw->mdix_ctrl;

[Severity: Low]
This isn't a bug, but the commit message says the patch reports "supported
and advertised link modes, autonegotiation, port type and PHY address". It
doesn't mention MDI/MDI-X reporting.

The patch adds hw->mdix. mucse_mbx_fw_req_handler() decodes it from bits
11:10 of the LINK_CHANGE_EVT status word:

    hw->mdix = FIELD_GET(ST_STATUS_MDIX_MASK,
                         le16_to_cpu(req->link_stat.st.status));

It also adds hw->mdix_ctrl, which rnpgbe_sw_init() initialises to
ETH_TP_MDI_AUTO. Both values reach userspace here as eth_tp_mdix and
eth_tp_mdix_ctrl.

Could the commit message describe the new MDI-X output and the firmware
status bits it depends on?

There is a similar mismatch in the kernel-doc for
rnpgbe_init_link_config():

    Query before port-up: repeated GET_LANE_STATUS commands can prevent
    firmware from completing forced 10 Mb/s link setup.

This patch adds no set_link_ksettings, so forced 10 Mb/s can't be set up
yet. That mode only arrives with the later "net: rnpgbe: Support copper
link configuration" patch, where the comment becomes accurate.

Could that part of the comment move to that patch?

> +	} else {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/25EA837B857E65F1%2B20261207024924.2204574-1-dong100%40mucse.com
