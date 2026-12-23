Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012100;
	b=am1UuaZp9Y5OH77LibpzqmUZPWpCSb+lWcP2LCrE9UoxTqsMLnp9EEHACwPwG/tnawaY
	 qR11eAwqkvW9YBGLxXafbJk/rJD6CXlmX5siMWENjWdwwfGBmppdF0oSCfb/ks75isuDh
	 fuxLZZyizt7vDt4llaiu0xZfXSZRqpCGzc+M0GS37wBqkxsFL7qqXEpgwr/3StCm9mLnm
	 EuAKQhfw6j+Oi8hTuYPmC4sIw9xdpHT0MvP9JGN9u5/Uwd1jS1IE3hUV03diwKiDg9a+v
	 JjwS/wOap3s/72U9gjFImpTtvukjZATKFFD/NmaBrAaN1KmTmKpzM5YnnANI46sSfuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012100;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bLn0n2xkwOo2CA0ovZaMUPLOJiFq0pfuCidwE9BwoRo=;
	b=q1CU7TiEHrIvC5I096LGgcvXyGxTCSuVt3YUZqh6ohTyFCOPsb80FBXR8CXQlwcW78Jw
	 3S9NuQq272L3ptdxyjHeDuNuecmRASj//tt9dqNCZCXCn9m94OSsi+6uBp1TSSiPMPsbp
	 4mMYkGa9qwPrdJ8Yk76jU45D3a4YRSyVJi/xKsc0PCbEw8nXulxOnJJIL5CZPghq3sWUP
	 +gFY8+QpCsdj2MnqkQgiDvno5V3W5sBGkZtHInLQurJBUdba1nby71ECAiFQCPzn26ap0
	 YYC5x2RunbLL/fWJ/WHuJWGplRuB5W1fdpOi5riclMIfTJKNTK6mSJ3/wCJno8bWE1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaGgnEN4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C21606A68C;
	Wed, 23 Dec 2026 07:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaGgnEN4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 578861F00AE7;
	Wed, 23 Dec 2026 07:48:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012100;
	bh=bLn0n2xkwOo2CA0ovZaMUPLOJiFq0pfuCidwE9BwoRo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QaGgnEN4QAqNZhrPYxVnbVFJzJqyWceqsQL00OR6HUq3yn9QScAiegzAUKrjShUqr
	 13sDqt/ArxZz8zHFMw2qHhq9qvMwhTExcNBM6A/XogGOp2JT43aBsoYsJy2rXotwRZ
	 vMw5Ee8u3st7Kv6Fja0XMYIrNKB2PpBeodgGOps4q9Zy9ZPsJG+uoqI1R6pvtO96X4
	 QaRdQ/KlWnBSrRm6nQG+EqU02suNqITx9+wQWoEg76OkurciOirD5qzItTmlOl5BHm
	 6a5Qz2JkK8zMHUBMy7dwLpqZgS5rs5nWhPJOc3NP9yh40Btcv3eLyNUyMSGcroHtM7
	 BlalZn4cii/GA==
Subject: Re: [PATCH net v2 12/13] net: ftgmac100: Guard optional SCU reset and
 handle reset failure safely
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, joel@jms.id.au,
 andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:48:18 +0000
Message-ID: <179801209888.179043.5797603132644172782@kernel.org>
In-Reply-To: <20261219070147.2228631-13-william@wkennington.com>
References: <20261219070147.2228631-13-william@wkennington.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In NC-SI mode, the new carrier handling in __ftgmac100_reset()
  leaves carrier up while the device is quiesced and dropping all…
- [Medium] ftgmac100_teardown() now skips the final MMIO cleanup whenever
  priv->hw_quiesced is set: IER mask, ftgmac100_stop_hw(),…

--

net: ftgmac100: Guard optional SCU reset and handle reset failure safely

This patch moves the Aspeed SCU reset into ftgmac100_pulse_scu_reset(),
guards the phydev dereference, and makes __ftgmac100_reset() propagate
failures. When a reset fails, the device stays quiesced (IRQ and NAPI off,
TX dropped) and the reset is retried from a delayed_work with exponential
backoff. Teardown, set_mac_addr and set_pauseparam skip MMIO while the
device is quiesced or the SCU reset is held.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 6e2ba3dc637ce..eea399d79048b 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c

[ ... ]

> @@ -1433,66 +1479,113 @@ static int ftgmac100_init_all(struct ftgmac100 *priv, bool ignore_alloc_err)

[ ... ]

>  	err = ftgmac100_reset_and_config_mac(priv);
> +
> +	/* Free all rx and tx buffers (host memory only) */
> +	ftgmac100_free_buffers(priv);
> +
>  	if (err) {
> -		/* Not much we can do ... it might come back... */
> -		netdev_err(netdev, "attempting to continue...\n");
> +		unsigned long delay = HZ << min_t(unsigned int,
> +						  priv->reset_retries, 5);

[ ... ]

> +		__netif_tx_lock_bh(txq);
> +		priv->hw_quiesced = true;
> +		netif_wake_queue(netdev);
> +		__netif_tx_unlock_bh(txq);
> +		/* Only driver-owned (PHY-less) links mutate carrier here;
> +		 * phylib owns carrier whenever netdev->phydev is attached.
> +		 */
> +		if (!netdev->phydev)
> +			netif_carrier_off(netdev);

[Severity: Medium]
Does this leave carrier up in NC-SI mode while the device is quiesced?

ftgmac100_probe_ncsi() always registers a fixed PHY and attaches it:

    err = phy_connect_direct(netdev, phydev, ftgmac100_adjust_link,
                             PHY_INTERFACE_MODE_RMII);

So netdev->phydev is never NULL with NC-SI. Even so, ftgmac100_open() and
ftgmac100_stop() treat carrier as driver-owned in NC-SI mode:

    if (!netdev->phydev || priv->use_ncsi)
        netif_carrier_on(netdev);
    ...
    if (!netdev->phydev || priv->use_ncsi)
        netif_carrier_off(netdev);

Also, the SCU reset branch in ftgmac100_reset_and_config_mac() requires
priv->netdev->phydev to be set the first time it is entered. So
scu_reset_failed can first be set only when phydev is non-NULL. For the
SCU reset failure this patch targets, the !netdev->phydev check here can
never lower carrier.

Take an AST2600 NC-SI port with a resets property where the reset fails:

- hw_quiesced is set.
- ftgmac100_hard_start_xmit() drops every packet.
- RX, IRQ and NAPI stay disabled, and dev_watchdog is silenced.
- Carrier stays up.

Would bonding, teamd or userspace link monitors be able to see this outage?

net/ncsi/ never calls netif_carrier_on() or netif_carrier_off(). The fixed
PHY's link never changes, so phylib does not touch carrier again after the
first link-up.

The recovery path further down has the same check:

    if (was_quiesced && !netdev->phydev) {
        netif_tx_lock_bh(netdev);
        netif_carrier_on(netdev);
        netif_tx_unlock_bh(netdev);
    }

Should both sites use !netdev->phydev || priv->use_ncsi to match open and
stop?

The commit message says carrier is changed:

    "only when !netdev->phydev ... never racing phylib on external,
    fixed-link, or NC-SI PHYs"

Is that accurate for NC-SI, given that open and stop already manage carrier
directly in that mode?

[ ... ]

> @@ -1627,27 +1728,33 @@ static void ftgmac100_teardown(struct ftgmac100 *priv)
>  	netif_addr_unlock_bh(netdev);
>  
>  	free_irq(netdev->irq, netdev);
> -	napi_disable(&priv->napi);
> +	if (!priv->hw_quiesced)
> +		napi_disable(&priv->napi);
>  	netif_napi_del(&priv->napi);
>  	netif_tx_disable(netdev);
>  	priv->need_mac_restart = false;
>  
>  	/* disable and flush all interrupts before stopping MAC */
> -	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
> -	ioread32(priv->base + FTGMAC100_OFFSET_IER);
> -	if (priv->mii_bus)
> -		mutex_lock(&priv->mii_bus->mdio_lock);
> -	ftgmac100_stop_hw(priv);
> -	ftgmac100_reset_mac(priv, 0);
> -	if (netdev->addr_assign_type != NET_ADDR_RANDOM)
> -		ftgmac100_write_mac_addr(priv, netdev->dev_addr);
> -	if (priv->mii_bus)
> -		mutex_unlock(&priv->mii_bus->mdio_lock);
> +	if (!priv->hw_quiesced && !priv->scu_reset_failed) {
> +		iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
> +		ioread32(priv->base + FTGMAC100_OFFSET_IER);
> +		if (priv->mii_bus)
> +			mutex_lock(&priv->mii_bus->mdio_lock);
> +		ftgmac100_stop_hw(priv);
> +		ftgmac100_reset_mac(priv, 0);
> +		if (netdev->addr_assign_type != NET_ADDR_RANDOM)
> +			ftgmac100_write_mac_addr(priv, netdev->dev_addr);
> +		if (priv->mii_bus)
> +			mutex_unlock(&priv->mii_bus->mdio_lock);
> +	}

[Severity: Medium]
Is hw_quiesced the right condition for skipping this block?

__ftgmac100_reset() sets hw_quiesced on any error from
ftgmac100_reset_and_config_mac(). That includes -EIO from
ftgmac100_reset_mac() when MACCR SW_RST does not self-clear within the
polling loop. In that case scu_reset_failed stays false and the register
block is still reachable.

ftgmac100_reset_mac() notes:

    /* NOTE: reset clears all registers */

So MADR/LADR may be zero after the failed reset sequence. Before this
patch, teardown always retried the MAC reset and wrote the non-random
address back.

Now, if the interface is closed while quiesced after a SW_RST timeout, the
address is not restored. On the next probe (unbind/rebind or module
reload), ftgmac100_initial_mac() reads the cleared registers. If DT does not
supply a MAC, it falls back to:

    eth_hw_addr_random(priv->netdev);

Can the chip-provided MAC address be lost this way? The MAC also misses its
final stop and reset on close in this case.

The later patch in the series, "net: ftgmac100: Restore MAC address after
probe clock enable", does not seem to cover this. Its write in
ftgmac100_setup_clk() only runs when addr_assign_type != NET_ADDR_RANDOM.
That check happens after ftgmac100_initial_mac() has already read the
registers.

Would gating this block only on scu_reset_failed be enough here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219070147.2228631-1-william%40wkennington.com
