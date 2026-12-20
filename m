Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727303;
	b=gL2vMqR2ck7PMvPT/swe3nvoh9kHqx5XqkVYAXSYeKA4yJgkkfQIlvL4GgHPDTyR5+i/
	 lDxVADlx8yh3mIENoEa4JnfBdJ6QWCUJMwZmMXfM/qejFNXYK3QpETciXBZk8lu6BAUmd
	 hWMai2+2i3dj0VrYTUI1qUQbTb4csj4vyMWtmXcevQzoPJbqRe7q0aZkbe/AZzeRGZdGU
	 JEGfFinzuQpySSPhjFpQkHzMYvKXUQgVgM/VVl1F0PtiBgS/vOTMp+ksmCWWxJn62AYUo
	 7DPirdgRTJa8pRKPWn8pbEiXoWYw8dc96OkgklsxLj6XzIjuCMQS7PO+9zLwBPjDBBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727303;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OhAeegxB9ImXxvd/ZmasoIJlAv5qPERwNIYmZQhQQA4=;
	b=ZKCOeFEdomeIke31uvfJu4u4DgkIhnlAKviZXLPQQidtCNqQeWhcv3tsrqZmhSyrIhlp
	 dFn8+7kBKU/O60JYYGW/spwggxGzrn4hB2pjfvGmptD0NS8B8AB7pPjMCh4AkKpyTVVO4
	 kq3DsvWaiJOO5jYYUv1Tl9PwWPWlXGSr00APBnquL+HnoM+yQxdI88xcd6iaTwj3hUkMA
	 x4KqkXEYquoJgP1kOhR831WCAZA4n/NmPqI4FLe2qhPOdyqEylliOrr5LF9s1TaJQz5Mc
	 JaJLl7RKPHs6qR1FCJx4u11COWr//zmPnnMOJuZANNsSyO+ke1eNhKP/r/emvVhctmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fop2C5ga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA19D606A334;
	Sun, 20 Dec 2026 00:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fop2C5ga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8197B1F000D9;
	Sun, 20 Dec 2026 00:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727303;
	bh=OhAeegxB9ImXxvd/ZmasoIJlAv5qPERwNIYmZQhQQA4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Fop2C5ga3omY5EGQPBJuvNWL5z/cMxYYlE+TsYFUfPt/a0hUiIuT72K8y62EEUKp2
	 ItCZbFC7OzWPtkw1FWceuXr4CMLAVhJ84c9Fi80+DAtj3ttmHOpFcvHxfviV6SOszE
	 n2zXaNR+lak1fSBPfDunNU94jigiX4YF9+QeKBmWXhglOtsazVwZd3v4bYqnNQg1FV
	 5kVkuFg0ChpGHDiq/FJKb506793At3fJPC781fgn49cvrUF9OpJP+yQzf6iqfgA5OH
	 n4KS4a1rIt8u7A0l3TIiGPiBtq2HRUFffPU3WS3CjuJtrdQB7VXmAyIG4R4g/WM7pD
	 K7WPPNnM0UYjQ==
Subject: Re: [PATCH net-next 1/3] net: hibmcge: enable HW CRC stripping and
 add rx-fcs support
From: netdev-bot+sashiko@kernel.org
To: shaojijie@huawei.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, shenjian15@huawei.com,
 liuyonglong@huawei.com, chenhao418@huawei.com, yangshuaisong@h-partners.com,
 ningwei15@huawei.com, fengzheng6@huawei.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:41:42 +0000
Message-ID: <179772730207.3147.7494922094403768045@kernel.org>
In-Reply-To: <20261216032654.2892229-2-shaojijie@huawei.com>
References: <20261216032654.2892229-2-shaojijie@huawei.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch adds `hbg_hw_set_crc_strip(priv,
  !(priv->netdev->features & NETIF_F_RXFCS))` to…
- [Low] This patch fixes a user-visible bug but is presented as a new
  feature, with no Fixes: tag.
- [Low] hbg_net_set_features() changes the GMAC CF_CRC_STRIP register
  (HBG_REG_SGMII_BASE + 0x1B0, BIT(0)) with a read-modify-write while…
- [Low] hbg_hw_init_rx_control() always enables RECV_CTRL_STRIP_PAD_EN_B
  (HBG_REG_RECV_CTRL_ADDR BIT(3)).

--

net: hibmcge: enable HW CRC stripping and add rx-fcs support

This commit turns on HW CRC stripping by default in
hbg_hw_init_rx_control() and adds NETIF_F_RXFCS to hw_features. A new
ndo_set_features callback toggles the strip register, and
hbg_restore_user_def_settings() restores the setting after a reset.

> diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c
> index 7234618e8e818..9c08715527655 100644
> --- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c
> +++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c
> @@ -35,6 +35,7 @@ static void hbg_restore_user_def_settings(struct hbg_priv *priv)
>  	hbg_hw_set_pause_enable(priv, pause_param->tx_pause,
>  				pause_param->rx_pause);
>  	hbg_hw_set_rx_pause_mac_addr(priv, rx_pause_addr);
> +	hbg_hw_set_crc_strip(priv, !(priv->netdev->features & NETIF_F_RXFCS));

[Severity: Medium]

Can this race with ethtool -K rx-fcs on the FLR path?

hbg_pci_err_reset_done()->hbg_reset_done()->hbg_rebuild() reaches this
code without rtnl_lock(). hbg_err_reset() takes rtnl_lock() around
hbg_reset(), but this path does not.

On the feature side, __netdev_update_features() calls ndo_set_features()
first and stores dev->features = features only afterwards.
hbg_reset_prepare() calls netif_device_detach() without RTNL. FLR only
needs the interface to be down, and ethtool -K still works in that state.
hbg_net_set_features() also does not check HBG_NIC_STATE_RESETTING.

One possible interleaving:

CPU0 (ethtool -K rx-fcs on)      CPU1 (FLR reset_done)
hbg_net_set_features()
  hbg_hw_set_crc_strip(priv, 0)
                                 hbg_rebuild()
                                   hbg_hw_init_rx_control()
                                     hbg_hw_set_crc_strip(priv, 1)
                                   hbg_restore_user_def_settings()
                                     reads old dev->features (no RXFCS)
                                     hbg_hw_set_crc_strip(priv, 1)
dev->features |= NETIF_F_RXFCS

The hardware would then strip the FCS while the netdev reports rx-fcs on.
It stays that way until the feature is toggled again. The opposite
mismatch looks possible in the same way.

Both writes are also non-atomic read-modify-writes of
HBG_REG_CF_CRC_STRIP_ADDR, so they can interleave too.

The MTU and MAC address restore here already lack this serialization. This
patch adds one more case for the new feature.

>  }
>  
>  int hbg_rebuild(struct hbg_priv *priv)
> diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.c
> index 54ed1c17bc2df..4ec0c3189f17e 100644
> --- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.c
> +++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.c

[ ... ]

> @@ -368,8 +374,7 @@ static void hbg_hw_init_rx_control(struct hbg_priv *priv)
>  			    HBG_STATUS_ENABLE);
>  	hbg_reg_write_field(priv, HBG_REG_RX_BUF_SIZE_ADDR,
>  			    HBG_REG_RX_BUF_SIZE_M, priv->dev_specs.rx_buf_size);
> -	hbg_reg_write_field(priv, HBG_REG_CF_CRC_STRIP_ADDR,
> -			    HBG_REG_CF_CRC_STRIP_B, HBG_STATUS_DISABLE);
> +	hbg_hw_set_crc_strip(priv, HBG_STATUS_ENABLE);

[Severity: Low]

Should this default change be split out as a separate fix for net, with a
Fixes: tag?

The commit message says:

  The driver did not enable HW CRC stripping, so the 4-byte FCS
  remained in received packets.

The HBG_STATUS_DISABLE default comes from commit a239b2b1dee2 ("net:
hibmcge: Add mdio and hardware configuration supported in this module").
Since that commit, hbg_napi_rx_poll() has passed the FCS to the stack
through skb_put(buffer->skb, pkt_len). It has also counted the FCS in
rx_bytes through dev_sw_netstats_rx_add(priv->netdev, pkt_len).

Without a Fixes: a239b2b1dee2 tag, stable kernels won't pick up this fix.
It is also combined with the new NETIF_F_RXFCS / ndo_set_features feature,
which is net-next material.

Could the commit message also mention the visible behavior changes? The
rx_bytes accounting changes, and bridged, forwarded and AF_PACKET frames no
longer carry the trailing 4 bytes.

>  }
>  
>  int hbg_hw_init(struct hbg_priv *priv)

[ ... ]

> diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c
> index 4c8bd32166b43..536f74f0dd842 100644
> --- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c
> +++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c

[ ... ]

> @@ -235,6 +237,18 @@ static void hbg_net_tx_timeout(struct net_device *netdev, unsigned int txqueue)
>  	netdev_info(netdev, "%s", buf);
>  }
>  
> +static int hbg_net_set_features(struct net_device *netdev,
> +				netdev_features_t features)
> +{
> +	netdev_features_t changed = features ^ netdev->features;
> +	struct hbg_priv *priv = netdev_priv(netdev);
> +
> +	if (changed & NETIF_F_RXFCS)
> +		hbg_hw_set_crc_strip(priv, !(features & NETIF_F_RXFCS));

[Severity: Low]

Is it safe to change CF_CRC_STRIP while the port is up and MAC RX is
enabled?

Elsewhere the driver changes GMAC framing settings only while the port is
quiesced. hbg_hw_adjust_link() calls
hbg_hw_mac_enable(priv, HBG_STATUS_DISABLE) before it changes port mode
and duplex. hbg_net_change_mtu() does:

	if (netif_running(netdev))
		return -EBUSY;

hbg_net_set_features() does neither. Suppose the bit changes while a frame
is in the GMAC->PCU pipeline. Could the descriptor pkt_len that
hbg_napi_rx_poll() uses for skb_put() and the stats then disagree with the
buffer contents? The frame would carry 4 extra non-FCS bytes or be
truncated by 4 bytes.

Unless the hardware is known to apply this bit only at frame boundaries,
would it make sense to return -EBUSY while running, or to wrap the write in
hbg_hw_mac_enable(DISABLE/ENABLE)?

[Severity: Low]

With rx-fcs on, does the delivered FCS still match the delivered frame?

hbg_hw_init_rx_control() always enables pad stripping:

	hbg_reg_write_field(priv, HBG_REG_RECV_CTRL_ADDR,
			    HBG_REG_RECV_CTRL_STRIP_PAD_EN_B,
			    HBG_STATUS_ENABLE);

This function only clears CF_CRC_STRIP and leaves pad stripping on.

The Ethernet FCS covers everything from DA through the pad. Suppose the
GMAC removes the pad from short frames but keeps the FCS. The trailing 4
bytes would then be either an FCS over bytes that were removed, or not the
FCS at all.

Unless the hardware turns off pad stripping when CRC stripping is off,
should pad stripping be disabled whenever NETIF_F_RXFCS is set? It would
then need to be turned back on when the feature is cleared, and set
correctly again in hbg_restore_user_def_settings().

> +
> +	return 0;
> +}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216032654.2892229-1-shaojijie%40huawei.com
