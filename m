Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522142;
	b=FG186wQlVxs86YdR7XWe5KP+y+LT68XUGY0/EEMCfSw4cPnbYxKKUXhI5jq06NEC5tbh
	 FZ2gRF4fKhL1AcNfpEs/wL45DAYQOoiRyIxadpVqF/Ja4SCZsJ0U0Plve3l9EhW7zjMXq
	 D8KbroW+u/lZyNVC6s+NiSsyFI9f7+V3BdPjKi4yQ1ZUKwru5LyeYJDunSp5go5kv+KfV
	 6ZFEWkcnUs8EAq2ZyFQX6fZrcO/3Y+lxWmnzM53fRdmf7UNFJFS7IkudlHdUBw3r0ElEO
	 HeWKNm1Ht6WxC8NKN/p1yJbOH47yoyoRb2hu5XcO0nqCX+vWfVwZkPDREjrkhT2xZzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522142;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tf7G7LEjQxcVh22pmilB2FkBhK6PniKCMIf1O4WKSfo=;
	b=xrzFT3E8eUcmZQiEc09aj8tUCZagPUXRaaPAXdFKG16PyykHAevS1P/piVNmn9Q9rkM3
	 kKjWMEjee81uG6+v4w7K5giXkZXkIbF9SMwQo1+0uYyG3XfJWv5psIiFJCColAfY+YPdb
	 6Tg+vqFxPsyJhxIQaVMvcxfcYKghMajEwQdbTf7SLvp0NvtdYp8TpNAoGNnPq/R9gIcXT
	 fF4wPFsxAJkQqhQCzSwanmqOQoaEjDNqp18gdS6nDnmfStDqTqiNsQT5nXl4Ce0YPyR9M
	 vDEl47OWUIPL8qzgMoC9TNk+TmP5bz+2Ur/Q94CULhMZXW6oDhYH7rkPv8eZe2N62gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZVKlaZt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5891E606A31D;
	Thu, 17 Dec 2026 15:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZVKlaZt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72FF91F000D9;
	Thu, 17 Dec 2026 15:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522142;
	bh=tf7G7LEjQxcVh22pmilB2FkBhK6PniKCMIf1O4WKSfo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mZVKlaZtytNhQLygjoy5Qmpw+/cEQOhp2tO4KugFhT1X3B+tvxOcM9nPKeGQHfhl9
	 mlE3v7XKNxaPptV33x4v5oby8o+n/TjnS78L5Mv+SsW4C+RNW8gBhHYfGlzZBwnwOc
	 xoL7OIhhi3yorb4/Q4BQ4OHO27qtnU5mQkAoypShG/2DlSmtqGFxFE5hk/aeubhTmD
	 HMOZ/A4zmtlP3vR4mmrIlLrHNWisHI6hPqnjbqX71ViPn73hMt0xbzaG8j+HJo8zjp
	 FG0M3XnczkGNb+Ma3u3S3rXkWD9OzaoW9TgBQQHrXdxgbKamSVY7zdo+JZn7lpvvH+
	 kjt8k14L4LgiA==
Subject: Re: [PATCH net-next v8 1/4] net: ethtool: tsconfig: allow selecting a
 provider
From: netdev-bot+sashiko@kernel.org
To: javen_xu@realsil.com.cn
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 nb@tipi-net.de, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, daniel@makrotopia.org, vladimir.oltean@nxp.com
Date: Thu, 17 Dec 2026 15:42:20 +0000
Message-ID: <179752214098.3147.11837779462758854789@kernel.org>
In-Reply-To: <20261214064136.617-2-javen_xu@realsil.com.cn>
References: <20261214064136.617-2-javen_xu@realsil.com.cn>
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

- [Low] ethnl_set_tsconfig() (net/ethtool/tsconfig.c) now returns a
  different errno to userspace, and the commit message does not say so.

Pre-existing issues:
- [Medium] The provider selection code and the PHY TX timestamp datapath
  look at different PHYs.
- [Medium] ethnl_set_tsconfig() installs the new provider in dev->hwprov
  with rcu_replace_pointer() and frees the old one with kfree_rcu()…
- [Medium] A dev->hwprov object with source HWTSTAMP_SOURCE_NETDEV is
  never freed when the net_device is unregistered or freed.

--

net: ethtool: tsconfig: allow selecting a provider

This commit relaxes the early -EOPNOTSUPP check in ethnl_set_tsconfig(). A
hwtstamp provider can now be selected with ETHTOOL_MSG_TSCONFIG_SET even
when the device has no active time stamping source. If no source is
active, the step that disables the current time stamping before the switch
is skipped.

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

[Severity: Low]
Is the change in errno for devices with no time stamping source intended?
The commit message doesn't mention it.

Before this patch, such a device always got -EOPNOTSUPP from
TSCONFIG_SET. Now a request that carries a HWTSTAMP_PROVIDER nest skips
this check.

dev->hwprov is NULL, so __hwprov_desc.index starts at -1. The policy
limits the index to 0..INT_MAX, so hwprov_mod is always true and
tsconfig_set_hwprov_from_desc() is always reached. If no PHY matches, or
the qualifier isn't PRECISE, the PHY lookup fails:

net/ethtool/tsconfig.c:tsconfig_set_hwprov_from_desc() {
    ...
	ret = ethtool_net_get_ts_info_by_phc(dev, &ts_info, hwprov_desc);
	if (!ret && dev->netdev_ops->ndo_hwtstamp_set) {
		/* Found */
		source = HWTSTAMP_SOURCE_NETDEV;
	} else {
		phy = ethtool_phy_get_ts_info_by_phc(dev, &ts_info, hwprov_desc);
		if (IS_ERR(phy)) {
			if (PTR_ERR(phy) == -ENODEV)
				NL_SET_ERR_MSG_ATTR(info->extack,
						    tb[ETHTOOL_A_TSCONFIG_HWTSTAMP_PROVIDER],
						    "phc not in this net device topology");
			return ERR_CAST(phy);
		}
    ...
}

Userspace now gets ENODEV and "phc not in this net device topology" where
it used to get EOPNOTSUPP.

The extack text can also be wrong. Suppose the MAC's get_ts_info()
reports the requested PHC but the MAC has no ndo_hwtstamp_set().
ethtool_net_get_ts_info_by_phc() returns 0, but the NETDEV source is
rejected and control falls through to the PHY lookup. The message then
says the PHC is not in the topology, but the real cause is the missing
MAC hwtstamp ops.

[Severity: Medium]
This is a pre-existing issue and not introduced by this patch. The relaxed
check makes it reachable on MACs that have no time stamping of their own.
Can the PHY selected here differ from the PHY that the TX datapath checks?

ethtool_phy_get_ts_info_by_phc() walks dev->link_topo->phys. It can
return any topology PHY as hwprov->phydev, not just dev->phydev. On TX,
skb_clone_tx_timestamp() takes phydev from hwprov->phydev, then calls
classify(), which only looks at dev->phydev:

net/core/timestamping.c:classify() {
	if (likely(skb->dev && skb->dev->phydev &&
		   skb->dev->phydev->mii_ts))
		return ptp_classify_raw(skb);
	else
		return PTP_CLASS_NONE;
}

net/core/timestamping.c:skb_clone_tx_timestamp() {
    ...
	type = classify(skb);
	if (type == PTP_CLASS_NONE)
		return;
    ...
}

Suppose the selected PHY isn't dev->phydev and dev->phydev has no
mii_ts. Would TX hardware timestamps then never be requested, with no
error? TSCONFIG_SET would still report success, and TSCONFIG_GET would
still show the PHY as the provider.

skb_defer_rx_timestamp() calls ptp_classify_raw() directly, so the TX and
RX paths also disagree here.

[ ... ]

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
>
>  		/* Change the selected hwtstamp source */
>  		__hwprov = rcu_replace_pointer(dev->hwprov, hwprov,

[Severity: Medium]
This isn't a bug introduced by this patch, but should the previous
provider be restored when applying the config fails? The new provider is
installed, and the old one freed, before the requested config is applied:

	__hwprov = rcu_replace_pointer(dev->hwprov, hwprov,
				       netdev_is_locked_ops_compat(dev));
	if (__hwprov)
		kfree_rcu(__hwprov, rcu_head);
	}

	if (config_mod) {
		ret = dev_set_hwtstamp_phylib(dev, &hwtst_config,
					      info->extack);
		if (ret < 0)
			return ret;
	}

This second dev_set_hwtstamp_phylib() call can fail. For example, the PHY
may reject the requested RX filter or TX type. It can also return
-EOPNOTSUPP from the see_all_hwtstamp_requests path when ndo_hwtstamp_get
is missing. Userspace then gets an error, but the active time stamping
source has already changed.

With this patch, a MAC without ndo_hwtstamp_set and with a non-default PHY
timestamper can now reach this path. That takes a TSCONFIG_SET that
carries both a PROVIDER and RX_FILTERS or TX_TYPES.

[Severity: Medium]
This is also a pre-existing issue. Is a HWTSTAMP_SOURCE_NETDEV provider in
dev->hwprov ever freed when the net_device is unregistered?

The only frees seem to be the kfree_rcu() above, when the provider is
replaced, and the one in phy_detach():

drivers/net/phy/phy_device.c:phy_detach() {
    ...
		/* Disable timestamp if it is the one selected */
		if (hwprov && hwprov->phydev == phydev) {
			rcu_assign_pointer(dev->hwprov, NULL);
			kfree_rcu(hwprov, rcu_head);
		}
    ...
}

A NETDEV-source provider has phydev == NULL. The unregister and
free_netdev paths in net/core/dev.c don't touch dev->hwprov. So the
struct hwtstamp_provider looks like it leaks when userspace has selected a
MAC PHC and the device is then destroyed.

PHY-source providers, which this patch newly allows, are still freed in
phy_detach(), so this patch doesn't make the leak worse.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214064136.617-1-javen_xu%40realsil.com.cn
