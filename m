Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917215;
	b=XvhOdEqYwItF3mS5BL3st3nz4CDsCHXRnER4Ic91Ht1P0f4P4QrXnV8lEvkn39QEYgZD
	 5skrp2pfP3WL22SuThPg1+KPuybQ1pIho7XSiyf378zSu+6oyL2k2TgROMKkT70l1kFWc
	 1xBjBOKdznQ1iMwB/bKMbnB9xDDp1gFICC2Y2i8D6pYHgyNJpO8wcHa5lnfD9bvB4kJnS
	 MpPq9RhBfkUX8GXdS/oTrcObPcQFCkB29r2h4B+gCkfjklzw1NI6c5aHcmQLu37gR0vBW
	 1RU4hXPyk4zF5r5KXjFacQrByv1PJ8HoE3mmxJafCftLZRJC8X2taetl0TYvepIZQwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917215;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ggoHSLejfLKvy3SDiHurk6qbQyLdOjjNsU+6Rs57gII=;
	b=H3lougFCdKTlyyl4DAaqWbEcRJmOukSw0jKxf8Bsc/bc+qVbTK+K+ghI8hSSg60yBXE6
	 tG6pceiKr4Lpu7X2IvB5uM+cb6HHIyyVww/B4jmt/t6gzmlH7PIfBif2q20T3H5W3FuvP
	 pfepaJJvGquaUglOXfMaX723r23KLAQsX+YMoANsPbmdGpDh12RfsJyEMhX5j+Y5mBFXQ
	 4YeBUJERRzbEibbxqh9w2cpRzmjRSkOebmimAHG34mYbjfOZpmEGJRkwIklHN/JcsLZ57
	 dwsDwbNJkOEBaM7p/6OYQilNz9pTz41eSzuNva4L3WaR3zUkoGEmutzVkQ8RUO/CMtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bQVK/xJq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702DB60A260F;
	Thu, 10 Dec 2026 15:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQVK/xJq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FF6D1F00A04;
	Thu, 10 Dec 2026 15:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917215;
	bh=ggoHSLejfLKvy3SDiHurk6qbQyLdOjjNsU+6Rs57gII=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bQVK/xJqahiPyGpUr9HMy+rv651XFj5k+af0n3YNcBCAfKq78bmsNOQhL4WR2YnDE
	 Ev2C0dVdBdUfHV4LGkHekhrksaDsEFi0VpQmrtWZpTe6tkkI7M+1ntPyMtpq8IrVC5
	 FzRiiFBVZjlVe/opQ9Um1HYLyPSkhkHI/5hhHVEG9ZyfyxsVyQeZglQ0O1pXrinomD
	 C5cZaZXDN+uj/kGCztjM+rMLjle4zOq2aX+xxrj1UjjjoQ43GLVwi75A0/OcOgNmZh
	 zpx9uc+CXnT64p86zBeYPPg39ydTO3ymYeoKAggUG/vUoCQy9sicyQJT73yna+EwUu
	 BdMBIQ2Agdc6Q==
Subject: Re: [PATCH net] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
From: netdev-bot+sashiko@kernel.org
To: alexguo1023@gmail.com
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Thu, 10 Dec 2026 15:40:13 +0000
Message-ID: <179691721395.3148.2873725317237593294@kernel.org>
In-Reply-To: <179665778498.1183099.8246812044237467973@gmail.com>
References: <179665778498.1183099.8246812044237467973@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 2 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch now frees the net_devices of earlier MACs when a later
  mtk_add_mac() fails, for example on nvmem -EPROBE_DEFER.
- [High] The patch only unregisters the per-MAC netdevice notifiers when
  mtk_add_mac() fails.

--

net: ethernet: mtk_eth_soc: Free netdevs when mtk_add_mac() fails

This commit makes the -EPROBE_DEFER exit in mtk_add_mac() go through the
free_netdev label and clears eth->netdev[id] and eth->mac[id] there. It
also changes mtk_probe() to jump to err_unreg_netdev when mtk_add_mac()
fails. As a result, MACs added earlier have their notifiers unregistered
and their net_devices freed.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 6c8b039fad415..cfe75cfce5536 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -5294,7 +5296,7 @@ static int mtk_probe(struct platform_device *pdev)
>  		err = mtk_add_mac(eth, mac_np);
>  		if (err) {
>  			of_node_put(mac_np);
> -			goto err_deinit_hw;
> +			goto err_unreg_netdev;
>  		}
>  	}

[Severity: High]
Can the phylink instances of the earlier MACs still use their net_devices
after this path frees them?

Each successful mtk_add_mac() creates a phylink that points into the
net_device private area:

mtk_add_mac()
    phylink = phylink_create(&mac->phylink_config,
                             of_fwnode_handle(mac->of_node),
                             phy_mode, mac_ops);

phylink_create() stores pl->config = config and
pl->netdev = to_net_dev(config->dev). If the MAC node has an sfp phandle,
phylink_register_sfp()->sfp_bus_add_upstream() also registers pl as the
SFP bus upstream.

I couldn't find a phylink_destroy() call anywhere under
drivers/net/ethernet/mediatek/. Before this patch, the earlier net_devices
were leaked on this path, so the stale pl still pointed at valid memory.

Now take the case where MAC A is added and MAC B gets -EPROBE_DEFER from
of_get_ethdev_address():

mtk_probe()
  goto err_unreg_netdev
    mtk_unreg_dev()          /* only unregisters the notifier */
    mtk_free_dev()
      free_netdev(MAC A)     /* phylink_config freed, pl still live */

If the SFP cage binds after this, sfp_register_socket()->sfp_register_bus()
calls the upstream link_down and attach ops on the stale pl. Then
phylink_sfp_attach() does:

    pl->netdev->sfp_bus = bus;

That write lands in the freed net_device. If the cage is already
registered, the SFP state machine callbacks run asynchronously and would
also read pl->config and pl->netdev.

The commit message says the later cleanup steps on this path are no-ops,
but it doesn't mention phylink. Should each MAC's phylink be destroyed
with phylink_destroy(mac->phylink) before free_netdev()? That could go in
mtk_free_dev() or in the mtk_add_mac() unwind.

[ ... ]

> @@ -5397,7 +5399,6 @@ static int mtk_probe(struct platform_device *pdev)
>  	mtk_mdio_cleanup(eth);
>  err_free_dev:
>  	mtk_free_dev(eth);
> -err_deinit_hw:
>  	mtk_hw_deinit(eth);
>  err_wed_exit:
>  	mtk_wed_exit();

[Severity: High]
The commit message says the netdevice notifiers of earlier MACs are never
unregistered, even though their private area gets freed. Is the same
problem still reachable from the other gotos to err_free_dev in
mtk_probe()?

On MTK_QDMA SoCs, every MAC added by the loop has already done:

mtk_add_mac()
    register_netdevice_notifier(&mac->device_notifier);

These later failures jump straight to err_free_dev and skip
mtk_unreg_dev():

mtk_probe() {
    ...
		err = devm_request_irq(eth->dev, eth->irq[MTK_FE_IRQ_TX],
				       mtk_handle_irq_tx, 0,
				       dev_name(eth->dev), eth);
		if (err)
			goto err_free_dev;
    ...
	if (err)
		goto err_free_dev;

	/* No MT7628/88 support yet */
	if (!MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628)) {
		err = mtk_mdio_init(eth);
		if (err)
			goto err_free_dev;
	}
    ...
}

mtk_free_dev() then calls free_netdev() on each net_device while its
notifier_block is still on netdev_chain. The only
unregister_netdevice_notifier() call is in mtk_unreg_dev().

mtk_mdio_init() can return -EPROBE_DEFER from of_mdiobus_register(), for
example when a PHY reset GPIO or a reset controller isn't ready yet. So
this also looks reachable on an ordinary probe deferral. The next netdev
event or register_netdevice_notifier() call, including the one on
re-probe, would walk through the freed notifier_block.

mtk_unreg_dev() already skips unregister_netdev() for netdevs that are not
registered. Could these error paths also go through notifier
unregistration?

The mtk_mdio_init() failure case would need a label that skips
mtk_mdio_cleanup(), because mii_bus is allocated but not registered at
that point.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179665778498.1183099.8246812044237467973%40gmail.com
