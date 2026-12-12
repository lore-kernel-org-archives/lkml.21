Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070260;
	b=g682haJXGNeAdiCZzDmXqT2jEBbp3vxAiM9DnkXNS4BsrnYtvnS+MABL7YUrX6MnpT3Z
	 bfDCX5M0zAkR/9l183uV3LD9Em5YIkXcSPnpzcGPpRNyEPjqoPkzO1y9MdolwjNvCRoJw
	 HMwqPg+oV0ylWJyTXKO7ypOEnSkk4bSCYN0vk9YdKWxuULpKpqHV2tM3YiG/FC/8YUjX6
	 TG1/aXy9vxHsKaPJQZuVD1L090M5kvjHSxScHBjyf8DYx9HMKrN+np+AdSq/CfRYgiDb3
	 U1V2UCnPzEb0wR5qQNoyqtFLjNyp0KG5/3YM7i7VQix896+ZR4rr+28KoZKNelaDfGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070260;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MMZo3nuRq1fNHuJksLQJwxEmDaAgLmjYoo7tCQUCoPg=;
	b=awdjbq42ZPJw60UELyVAR9SEr/S3uvTfPGs6d86sdPVZmCUa5PEF0Tk9CW1lCmLAF7aO
	 xbzEZCn+w9XvAkEfZb16bDUS2Jfwhisy/XJI4NFb0xVciK2c+EMi2mI75bHAy7sw1Nmls
	 0tj2hrwlHpecY9J3htgu/IVq/UFn/fo6MYbzKag2wvvNdVhlu7QvTrrFBYmO83NbvC7a9
	 DPabzNx7i61WmlhhWxtIAuO/IakFEmyDoAUyA+s0VYy1y7chny1vyWIA0KxIgjL63aps8
	 RiC8FJ0eKROR3w2gSJVsYDbnevSGOB9Hl673li3rtN5+8Qsy3dwmFUGy6htigCSLJBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaMmQaCn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963B4606A31A;
	Sat, 12 Dec 2026 10:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaMmQaCn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8131F00936;
	Sat, 12 Dec 2026 10:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797070260;
	bh=MMZo3nuRq1fNHuJksLQJwxEmDaAgLmjYoo7tCQUCoPg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kaMmQaCno3DothrEe9H2XCdX+g/LBeT+QgIK9owImQFP3SYZtw6sn/wLrZ2Fbsxqv
	 eSFvo8N/8VHsvWykT61hYRmHaQf3OPRegwNCo2AUWJ4MikH8wHIi6Mo6mWtgQOlCy+
	 b7S8bUxM7jWSpUsizwzebEz6W02Bwfbejbl9PL+OW6qduvtaTgSxiSUcsh3/5lSkbL
	 mxsoF4/ASPIeAlzkLEXmsZ8K+2UmbdAluYAp8Br+dAyUAwMo4ghmhpL+RzKPzlkIDg
	 of6pIWudfDaoJSKerBlx0mmLfHFyaqN0s1X2PsKq7BP++jOnHn4pK+SVW9Mv5qOefX
	 9hzYWL+QyifDg==
Subject: Re: [PATCH net-next v7 1/4] net: ethtool: tsconfig: allow selecting a
 provider
From: netdev-bot+sashiko@kernel.org
To: javen_xu@realsil.com.cn
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 nb@tipi-net.de, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, daniel@makrotopia.org, vladimir.oltean@nxp.com
Date: Sat, 12 Dec 2026 10:10:58 +0000
Message-ID: <179707025875.3148.7534191208381283419@kernel.org>
In-Reply-To: <20261208092343.778-2-javen_xu@realsil.com.cn>
References: <20261208092343.778-2-javen_xu@realsil.com.cn>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After this patch, a PHY timestamper on a MAC that cannot
  timestamp works only through a dev->hwprov selection made over ethtool…
- [Medium] ethnl_set_tsconfig() decides has_hwts from whether the
  ndo_hwtstamp_set pointer exists, not from whether the MAC can actually…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  widens who can reach it.

--

net: ethtool: tsconfig: allow selecting a provider

This patch relaxes the check in ethnl_set_tsconfig(). A hwtstamp provider
can now be selected through ETHTOOL_MSG_TSCONFIG_SET even when the device
has no active time stamping source, and the "disable current time
stamping" step is skipped in that case. The commit message also states
that new PHY drivers should rely on dev->hwprov rather than
default_timestamp.

> diff --git a/net/ethtool/tsconfig.c b/net/ethtool/tsconfig.c
> index 2db0e7ba8b9f5..9c983666a1b02 100644
> --- a/net/ethtool/tsconfig.c
> +++ b/net/ethtool/tsconfig.c
> @@ -300,14 +300,16 @@ static int ethnl_set_tsconfig(struct ethnl_req_info *req_base,
>  	struct hwtstamp_provider *hwprov = NULL;
>  	struct net_device *dev = req_base->dev;
>  	struct nlattr **tb = info->attrs;
> +	bool has_hwts;
>  	int ret;
>  
>  	if (!netif_device_present(dev))
>  		return -ENODEV;
>  
> -	if (!dev->netdev_ops->ndo_hwtstamp_set &&
> -	    !phy_is_default_hwtstamp(dev->phydev) &&
> -	    !netdev_ops_lock_dereference(dev->hwprov, dev))
> +	has_hwts = dev->netdev_ops->ndo_hwtstamp_set ||
> +		   phy_is_default_hwtstamp(dev->phydev) ||
> +		   netdev_ops_lock_dereference(dev->hwprov, dev);
> +	if (!has_hwts && !tb[ETHTOOL_A_TSCONFIG_HWTSTAMP_PROVIDER])
>  		return -EOPNOTSUPP;

[Severity: Medium]

After this change, a PHY timestamper behind a MAC without timestamping
only works through a dev->hwprov selection made over ethtool netlink.
Does that selection survive an interface down/up?

The commit message says new PHY drivers should rely on dev->hwprov rather
than default_timestamp. The RTL8127a driver later in this series does
that: rtl8127a_ptp_probe() sets phydev->mii_ts but never sets
default_timestamp.

r8169 connects the PHY in rtl_open() and disconnects it on close:

rtl8169_close()
  phylink_disconnect_phy()
    phy_disconnect()
      phy_detach()
        phy_detach_internal()

phy_detach_internal() then drops the selection:

	if (hwprov && hwprov->phydev == phydev) {
		rcu_assign_pointer(dev->hwprov, NULL);
		kfree_rcu(hwprov, rcu_head);
	}

When the interface comes back up:

- dev_set_hwtstamp_phylib() computes phy_ts = false, because
  phy_is_default_hwtstamp() fails. It then returns -EOPNOTSUPP, because
  r8169 has no ndo_hwtstamp_set.
- __ethtool_get_ts_info() falls back to the MAC get_ts_info and reports
  no PHC.
- skb_clone_tx_timestamp() and skb_defer_rx_timestamp() return early.

Tools that only use SIOCSHWTSTAMP and ETHTOOL_GET_TS_INFO, such as ptp4l,
cannot find or enable the PHY timestamper on their own. The selection
also can't be made in advance while the interface is down, because the
PHY is not attached or in the link topology at that point.

The clearing in phy_detach_internal() predates this patch. Is it intended
that the PHY timestamp source is silently lost on every down/up?

If so, should this be documented somewhere, for example in the
default_timestamp kernel-doc in phy.h, the phy_is_default_hwtstamp()
comment, or Documentation/networking?

[Severity: High]

This is a pre-existing issue and was not introduced by this patch, but
the relaxed check here makes it reachable on more devices.

hwprov->phydev is a raw pointer, and no reference is held on the PHY. The
only place that clears dev->hwprov when its PHY goes away is
phy_detach_internal().

phy_sfp_connect_phy() adds an SFP-module PHY behind a PHY-driven SFP cage
to dev->link_topo via phy_link_topo_add_phy(). That PHY is never attached
to the netdev with phy_attach_direct().

ethtool_phy_get_ts_info_by_phc() walks dev->link_topo->phys, so
tsconfig_set_hwprov_from_desc() can store that module PHY in
hwprov->phydev.

When the module is unplugged:

sfp_sm_phy_detach()
  sfp_remove_phy()
    phy_sfp_disconnect_phy()
      phy_link_topo_del_phy()
      phy_set_upstream_port(phy, NULL)
  phy_device_remove()
  phy_device_free()

phy_sfp_disconnect_phy() never checks dev->hwprov. Can
dev->hwprov->phydev then be left pointing at the freed phy_device?

These paths would dereference it afterwards:

- skb_defer_rx_timestamp() and skb_clone_tx_timestamp() on the RX/TX
  path, through phydev->mii_ts
- dev_get_hwtstamp_phylib() and dev_set_hwtstamp_phylib()

Before this patch, the same path was reachable only when the MAC had
ndo_hwtstamp_set. With this patch it is also reachable on MACs with no
timestamping source at all.

>  
>  	if (tb[ETHTOOL_A_TSCONFIG_HWTSTAMP_PROVIDER]) {
> @@ -411,9 +413,12 @@ static int ethnl_set_tsconfig(struct ethnl_req_info *req_base,
>  		/* Disable current time stamping if we try to enable
>  		 * another one
>  		 */
> -		ret = dev_set_hwtstamp_phylib(dev, &zero_config, info->extack);
> -		if (ret < 0)
> -			goto err_free_hwprov;
> +		if (has_hwts) {
> +			ret = dev_set_hwtstamp_phylib(dev, &zero_config,
> +						      info->extack);
> +			if (ret < 0)
> +				goto err_free_hwprov;
> +		}

[Severity: Medium]

has_hwts depends on whether the ndo_hwtstamp_set pointer exists, not on
whether the MAC can actually timestamp. Will provider selection still
fail on MACs whose driver has the ndo but whose hardware has no
timestamping?

For example, tg3_hwtstamp_set() does:

	if (!tg3_flag(tp, PTP_CAPABLE))
		return -EOPNOTSUPP;

stmmac_hwtstamp_set() also rejects every config before validating it,
including the all-zero config:

	if (!priv->plat->clk_ptp_rate ||
	    !(priv->dma_cap.time_stamp || priv->adv_ts)) {
		NL_SET_ERR_MSG_MOD(extack, "No support for HW time stamping");
		...
		return -EOPNOTSUPP;

Take such a device with a PHY timestamper that is not default_timestamp.
Examples are a DT mii_timestamper set up by
fwnode_mdiobus_register_phy(), or a new PHY driver that follows this
commit's guidance. Here has_hwts is true.

dev_set_hwtstamp_phylib() with zero_config then sees hwprov == NULL and a
non-default PHY, so it takes the NETDEV path. ndo_hwtstamp_set() returns
-EOPNOTSUPP, the code jumps to err_free_hwprov, and the PHY provider is
never installed.

This behaves the same as before the patch, so nothing regresses. Still,
the commit message says:

  This patch makes it possible to select a PHY time stamper on a MAC
  without time stamping support.

Could -EOPNOTSUPP from the zeroing call be treated as "nothing to
disable"? That would cover both the missing-ndo case and this one.

>  
>  		/* Change the selected hwtstamp source */
>  		__hwprov = rcu_replace_pointer(dev->hwprov, hwprov,

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208092343.778-1-javen_xu%40realsil.com.cn
