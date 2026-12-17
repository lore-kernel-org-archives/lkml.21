Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499754;
	b=b7j5BZlL7vYQ1XboXp6TNoVAj8mdxUvNfgnhscTH3KZh12BcyU37Cft3tzi/7HxcfgeX
	 o6ooNys8WR2KOnNwQPEJVxM4A17cdB8Ox0aX7MTIvk0gDsGx+uzUcO3UT/hLXwUFGw8vd
	 JtFTE2lzdhM/aVEke9D/JaLuXMbLpdzxeyrDX6+KE+NqFkw8Zqkyj+HMZc/EvyUbqMM1S
	 TcqM58CjSz0sMqxoVCfSr2tjGbs8RS7OB4tpzqWlmmMazK3wLS3U7RNVQXymX2Mg6vtcQ
	 edMlFb9LHzX0QjXgp9Q4VJwPf8VQs4zjy2LcSK/0cMG4EfDCxi/MtmrUlquEpaJw+gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499754;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yMhq3/EGMA45wjZT2alxBP8evw6zYxXcYPfUTm/6uk4=;
	b=VIuATRvJUNJJU8vwLH/xrsRMmu0766pIFWff8bSl9M50x7QIsYpXGn8sOekZPXzrK0iB
	 S9Zk9SfC9/NeeAGFCpn6VrYTa0g2RZYIk9e1fykVb3ATMkfwQYHDPZCDZIGvNo05PAz+l
	 dOW9quafCVla/8kahH4K1NIo6RmlxTW6s3gZo3+rhDUozt1I22tsGL/m0EC9IP1/B6riU
	 Ypnzym0e23xZq/mWMTKz+UEvQ4lwnH9qV1JK9bKNG/utB4pyxO8Yxcytu4NzEESfLF17D
	 Zr+eP2vSfJgUHezcbzl3/0U5Y3lBBtHV3kkaZUITIC8bAHUJOFmMcuGgX6NY9OHc0/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaNo2NJ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD74A606A69A;
	Thu, 17 Dec 2026 09:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaNo2NJ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07061F01569;
	Thu, 17 Dec 2026 09:29:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499754;
	bh=yMhq3/EGMA45wjZT2alxBP8evw6zYxXcYPfUTm/6uk4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QaNo2NJ91x/5dncLbs91DpaaKk8T5TRO4lir1XAbkGzhHBikff4KAxAGa0wpJhCFf
	 j7gNRr/0rAZXdEGK4jiTunOiexEKS2SLWMeaY4s11YpH82nCe7EKYqSxxUNyJ6KQiu
	 ujhDeuV3GxSl6E/1OCyhYvVu1KIcsHrCPBPU4lVUGQg8G7PYeUvjCJt2Cv9uqWWhkj
	 2vVXDQkpSCZfRkgCgBPYLyGANya15Zb14vzruPK9i2EQI88214kxC088u0pNElwpE1
	 ghT0aozeVfspsKVST57GSvuzQxgiYCPcNdcstj15UGD+oS5NeRJiq/TQ91XyfAF71/
	 tmWuUI2+96JqQ==
Subject: Re: [net-next v3 6/7] net: z87: add ethtool support
From: netdev-bot+sashiko@kernel.org
To: dev-josejavier.rodriguez@duagon.com
Cc: netdev@vger.kernel.org, dev-Felipe.Jensen@duagon.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mohsin.bashr@gmail.com,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 09:29:13 +0000
Message-ID: <179749975353.3147.1824479059450365787@kernel.org>
In-Reply-To: <20261214152855.68066-7-dev-josejavier.rodriguez@duagon.com>
References: <20261214152855.68066-7-dev-josejavier.rodriguez@duagon.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] [Baseline decision: false positive.
- [Low] The patch adds ETHTOOL_GMSGLVL/ETHTOOL_SMSGLVL handlers
  (z87_ethtool_get_msglevel() and z87_ethtool_set_msglevel() in…

--

net: z87: add ethtool support

This commit adds ethtool operations to the MEN Z87 ethernet driver.
Link settings and autonegotiation restart go through phylink. Driver
info and the message level are handled locally in the driver.

> diff --git a/drivers/net/ethernet/men/z87/men_z87_ethtool.c b/drivers/net/ethernet/men/z87/men_z87_ethtool.c
> new file mode 100644
> index 0000000000000..fbb1d0fd44a0d
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_ethtool.c

[ ... ]

> +static u32 z87_ethtool_get_msglevel(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	return READ_ONCE(np->msg_enable);
> +}
> +
> +static void z87_ethtool_set_msglevel(struct net_device *dev, u32 v)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	WRITE_ONCE(np->msg_enable, v);
> +}

[Severity: Low]
Does anything in the driver read np->msg_enable to decide what to log?

Up to the end of the series, msg_enable in drivers/net/ethernet/men/
appears in only three places:

  - the field declaration in struct z87_private
  - these two handlers
  - the initialisation in z87_probe():

    np->msg_enable = netif_msg_init(-1, Z87_DEF_MSG_ENABLE);

The driver doesn't call netif_msg_*(), netif_dbg(), netif_err(),
netif_info() or netif_warn().

Its diagnostics use netdev_err(), netdev_warn() and netdev_info(). These
print whatever the message level is set to. One example is in
z87_wait_status_busy_change() in men_z87_phy.c:

    netdev_err(dev, "*** MII Read timeout!\n");

So "ethtool -s ethX msglvl N" succeeds, but it doesn't change what the
driver prints.

The commit message also says:

    Driver information and message level are handled by the driver.

However, the driver only stores the level and never acts on it.

Could the .get_msglevel and .set_msglevel callbacks be dropped? The other
option is to convert the diagnostics to netif_*() so that msg_enable
filters them.

> +static int z87_get_link_ksettings(struct net_device *dev,
> +				  struct ethtool_link_ksettings *cmd)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	return phylink_ethtool_ksettings_get(np->phy.phylink, cmd);
> +}
> +
> +static int z87_set_link_ksettings(struct net_device *dev,
> +				  const struct ethtool_link_ksettings *cmd)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	return phylink_ethtool_ksettings_set(np->phy.phylink, cmd);
> +}
> +
> +static int z87_nway_reset(struct net_device *dev)
> +{
> +	struct z87_private *np = netdev_priv(dev);
> +
> +	return phylink_ethtool_nway_reset(np->phy.phylink);
> +}

[Severity: Medium]
Can z87_get_link_ksettings(), z87_set_link_ksettings() or z87_nway_reset()
ever see a NULL or already destroyed np->phy.phylink? They pass the
pointer to phylink without checking it.

>From the rest of the series, the ordering seems to rule this out.

z87_probe() calls z87_phy_register() before z87_dev_register(). If
register_netdev() fails, z87_phy_unregister() runs only after that
failure.

z87_remove() does:

	unregister_netdev(dev);
	z87_phy_unregister(dev);

The ethtool ops run under RTNL, so unregister_netdev() cannot complete
while one of them is still running. Also, at this commit
men_z87_ethtool_ops is not attached to any netdev yet.

Is the design that the phylink always outlives the registered netdev? If
so, nothing needs to change here.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214152855.68066-1-dev-josejavier.rodriguez%40duagon.com
