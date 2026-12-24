Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104004;
	b=iazBZ20IrY/yprtEub1pcf3uOvfGH4vTMGFfLDKnIZ7CpwAeSPyRpDt9B8Xy8RNbdWz/
	 kYHdpQ3wJmPzLW987174TJZ53BWcMDm9c9NiwIYuveYl3+kzPKxHwM+XNf+2/88YkvWds
	 tpXrlhAvH5T+XBBGXVFIXqtPozRdjESsJltNowRNhfDDXx0UeP4Yo9PmAThOHfj2KXgPi
	 6mrXtaafcOwNeLQ1XFfzPx2Suh9SDEx4Hhfad9yBBCw6dF3qrvnjiAANaC5KfVSpU1rwM
	 TmopdrmPQSbJpSDqTMqUV3OuIRUrYH8Ats8MLZ31Ebc2CJYFDqNtHzgBwX9OJr2FF/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104004;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iwM6yBuzE6nN8nYEf3Yijj0PrWb2QYuh82tJvTnUk4w=;
	b=muEOahyEEDjZFYXmrrTO3nnr6nnArH4jmeUGRgbgv/IUvWKFukePTvbqWL2sK0z2ksJS
	 Th1999uNy8VoQpybeXTYN3kr/ABBo/e/r19ZkAElSBRiQJpt+qL9gF6OnkOwpCenEJGb+
	 XJ4oDpVd9Vi0CyvpNa3n+ME261Lm0F4arxo0LrZQlLYpFZMfiZV1kvIiMPQRGcsyTXhTx
	 9HZaIkpWmUPXZeIOt26WG+ynPxs0ssr+QOg0zJU8AWci6ZE3Ji6aKK/gyZsFu9ve4VuCT
	 lJ6vAItnIh9MoGUKcvZ6dwD47STD+cN7vOOuFyCwtrojMaJQma5reZOREjqFIHL4Hfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5WTEV2U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AC5606A33A;
	Thu, 24 Dec 2026 09:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5WTEV2U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D03E11F000DC;
	Thu, 24 Dec 2026 09:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104003;
	bh=iwM6yBuzE6nN8nYEf3Yijj0PrWb2QYuh82tJvTnUk4w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H5WTEV2UVNeVe6kF4M5QW6em/kErAv7flRdx1zeK+eFPhgDRn2wZKq+vmM0N646Bl
	 Pza4zdOVn4/Hpuo1L/6DPTtolZpwShIyAKjnmFX63udx/j/gfmnz5E8VvbE5k+SXE6
	 kx7IxAdZelAikxmC56yoPpiKZv66c06x3lFJZ7iRqYGYf4e8Vk1fYox5IU2Smj6lmf
	 smNfR7komrEHzGyLe4sS51ET2U5LjKdUhk2kSv/jcajF10EG+I4ns/derlLjX5OFob
	 Zm249PiXZhaAyu1nqooBQcRvCAEPoXE61hCtYwXP0EDM4rNCsscbz92EhQP5FjN0Nv
	 bxkV7Pkib/r8A==
Subject: Re: [PATCH net v3 11/11] net: ftgmac100: Restore MAC address after
 probe clock enable
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 joel@jms.id.au, andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 09:20:02 +0000
Message-ID: <179810400240.179043.17791497043866355998@kernel.org>
In-Reply-To: <20261220083800.1-12-william@wkennington.com>
References: <20261220083800.1-12-william@wkennington.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch puts MAC_MADR/MAC_LADR back after one reset site
  only: the MACCLK enable in ftgmac100_setup_clk().

--

net: ftgmac100: Restore MAC address after probe clock enable

On Aspeed SoCs, enabling the MAC clock gate releases a coupled SCU reset
that zeroes MAC_MADR/MAC_LADR. This patch writes the non-random
dev_addr back to those registers right after MACCLK is enabled in
ftgmac100_setup_clk(). It also adds a readback in
ftgmac100_write_mac_addr() to flush the posted writes.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index b0c74b3392a7f..0163d95de2074 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c

[ ... ]

> @@ -1827,6 +1829,10 @@ static int ftgmac100_setup_clk(struct ftgmac100 *priv)
>  		return PTR_ERR(clk);
>  	priv->clk = clk;
>  
> +	/* Restore non-random MAC address cleared by clock-coupled reset */
> +	if (priv->netdev->addr_assign_type != NET_ADDR_RANDOM)
> +		ftgmac100_write_mac_addr(priv, priv->netdev->dev_addr);
> +

[Severity: Medium]
This restores MADR/LADR after the probe-time clock enable. Can the same
zeroed-register state still be reached through the resets in
ftgmac100_open()?

ftgmac100_open() calls ftgmac100_reset_and_config_mac(). On Aspeed RMII
without an embedded MDIO bus, that function pulses the same SCU MAC reset.
This is the usual AST2600 NC-SI setup:

ftgmac100_reset_and_config_mac() {
    ...
	if (priv->is_aspeed && priv->rst && !priv->mii_bus &&
	    priv->netdev->phydev &&
	    priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
		...
		err = reset_control_assert(priv->rst);
		...
		err = reset_control_deassert(priv->rst);
		if (err) {
			...
			return err;
		}
	}
    ...
}

It then always issues the MACCR soft reset through ftgmac100_reset_mac():

	/* NOTE: reset clears all registers */
	iowrite32(maccr, priv->base + FTGMAC100_OFFSET_MACCR);
	iowrite32(maccr | FTGMAC100_MACCR_SW_RST,

The address is only written back later, in
ftgmac100_init_all()->ftgmac100_init_hw()->ftgmac100_write_mac_addr().
Several failure points sit between the reset and init_hw.

The first is in ftgmac100_open():

	err = request_irq(netdev->irq, ftgmac100_interrupt, 0, netdev->name, netdev);
	if (err) {
		...
		goto err_irq;
	}

The second is in ftgmac100_init_all(priv, false):

	err = ftgmac100_alloc_rx_buffers(priv);
	if (err && !ignore_alloc_err)
		return err;

	/* Reinit and restart HW */
	ftgmac100_init_hw(priv);

The third is the reset_control_deassert() failure shown above.

In each of these cases ftgmac100_open() unwinds through err_alloc, err_irq
or err_hw without reprogramming MADR/LADR. Meanwhile netdev->dev_addr
still holds the real address.

Nothing on the close or remove path rewrites them either.
ftgmac100_stop_hw() only clears MACCR, and ftgmac100_remove() does not
touch them.

If a kexec or unbind/rebind with no DT MAC follows, ftgmac100_initial_mac()
would read zeros, fail is_valid_ether_addr() and fall back to
eth_hw_addr_random(). That is the same symptom this patch is fixing.

Would it make sense to restore the address after every reset that clears
it? For example, this could go at the end of
ftgmac100_reset_and_config_mac() or on the ftgmac100_open() error paths,
not only at the probe clock-enable site.

>  	/* Aspeed specifies a 100MHz clock is required for up to
>  	 * 1000Mbit link speeds. As NCSI is limited to 100Mbit, 25MHz
>  	 * is sufficient

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220083800.1-1-william%40wkennington.com
