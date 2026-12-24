Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104002;
	b=YAUvZ3U0WmQAu6NlPjTTHp/joNXUn5xtsbyLumH5irfizkiNrhrZQV0uFgoxUNzmtnMO
	 oWRazloPp92ikZ1rtskIY1rfoWhvaeO4dqz+vbJoBGznNLBwB/dyvot4P5abA4LXZxSM/
	 jWPN1T3gSDC6mi2WBHM7yS/pO0HIW/eW8ajwTD1GUgOnbTTlCIODOnNyM8DywmxlwYhQI
	 5I4i7IqTJWb7Mw9E931aqDY2/7b25qB7lvcL3Qg7sGnXhlZPvIbfkkfs+6038/tZNblvV
	 Ll5jYDP9+wR0u/ELhWh2+QO2QjgKg4m3a4eLA1k3s/prOVpe6Hby94DzClYXwaXUolw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104002;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Vzlm/m76ELxRqMAmHnJGayq9wFB/o443Y4nZBT+6vLA=;
	b=T6msuKpQSkiUwLaZH9tekR/STFBn4xL548Pl1G3vHwKc+NiQRy2dwGcGhgzh9UdvVwKV
	 wF+/TT2DsokaCKnAHuH2BV9Cl32K1cb/OyDQtLOQkRmNlarSVfkYkYPQ/b4PI3MUhjLmm
	 HOZavaLnXS5WHpspcNpVA5jovDrvd8sJ63jLPXhfvsDW5z2khRtS9HV/poa4+sSwYOFDi
	 QU7Tt7xhgDhkMv7jaR+NTG1GKEdiazIjRaWo6V5qaNxJKZbrfxkpTmBQZuwlcAmqFw/no
	 uLfusMI2FJY+YkSmUhFzdIyc5RshmDHu6FdXve6K3mOf1W1iGKzCPbM709OXDSIWlwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mS5BEqi6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D227606A68A;
	Thu, 24 Dec 2026 09:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mS5BEqi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ABAF1F000DA;
	Thu, 24 Dec 2026 09:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104002;
	bh=Vzlm/m76ELxRqMAmHnJGayq9wFB/o443Y4nZBT+6vLA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mS5BEqi6Zgr4GtSO8PfMOwZht4rqdramcg0jt902kertggxcJXShO61a7XvJZzbkF
	 cGxqmLeia56furGgIZrjTv0QkCqrnXbHNUZKFrk4HQSX0JumrXM4VO1qvk2sxkOPMq
	 vo6Id3IxUqAiPkdnfEjoiCwjuRH+/xSvgNhWvnt5ApfXrenypKQMuUpIV+atks/NfV
	 scFg1cf5mkqTPRXkQXTmJxEKRgAMkaPWU6naKi13SV8TSase7TctjjZXPalUK8e+aU
	 QQETNWZGBrr+sV2G2DcC7BIVjwDuE/kcM/4BT62OGCb1qYiqTc0oVjUz5NZKmUqEQY
	 VpZMeIslU+pQQ==
Subject: Re: [PATCH net v3 10/11] net: ftgmac100: Guard optional reset control
 and phydev dereference
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 joel@jms.id.au, andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 09:20:00 +0000
Message-ID: <179810400099.179043.17558626794283462280@kernel.org>
In-Reply-To: <20261220083800.1-11-william@wkennington.com>
References: <20261220083800.1-11-william@wkennington.com>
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

- [Medium] In ftgmac100_reset_and_config_mac()
  (drivers/net/ethernet/faraday/ftgmac100.c, lines 171-173), the new…
- [Low] The commit message presents the NULL `priv->rst` case as a
  defect, but it never says how the one real crash (the NULL…

--

net: ftgmac100: Guard optional reset control and phydev dereference

This patch adds conditions to the Aspeed RMII SCU reset block in
ftgmac100_reset_and_config_mac(). The block now runs only when
priv->rst is set, priv->mii_bus is NULL and priv->netdev->phydev is
non-NULL. The patch is described as fixing a needless sleep, a NULL
phydev dereference and an unwanted reset pulse on AST2400/AST2500.

> ftgmac100_reset_and_config_mac() slept 10-20 ms and called
> reset_control_assert()/deassert() even when optional priv->rst was
> NULL, dereferenced priv->netdev->phydev without a NULL check, and

[Severity: Low]
Is the NULL priv->rst case really a defect? A NULL optional reset is a
successful no-op in reset_control_assert() and reset_control_deassert():

drivers/reset/core.c:reset_control_assert() {
    ...
	if (!rstc)
		return 0;
    ...
}

The !CONFIG_RESET_CONTROLLER stub in include/linux/reset.h also returns
0. With rst == NULL, the old code only added an extra
usleep_range(10000, 20000) on each open or reset. "skip the reset pulse
safely" suggests something was unsafe before.

The real crash looks like the NULL phydev dereference, but the commit
message doesn't say how it is triggered. ftgmac100_probe_dt() returns 0
without connecting a PHY when an Aspeed MAC node has an mdio child node
but no phy-handle, fixed-link or use-ncsi:

	if (!ftgmac100_has_child_node(np, "mdio")) {
		...
		err = ftgmac100_mii_probe(netdev);
		...
	}

	return 0;

After that, ftgmac100_open()->ftgmac100_reset_and_config_mac() reads
priv->netdev->phydev->interface while phydev is NULL.

Could the message describe this configuration? Could the phydev NULL
check also go in its own patch? Right now a single Fixes: tag covers
the oops fix, the sleep optimisation and the mii_bus policy change. A
stable backport can't take only the crash fix.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 565bda9328146..b0c74b3392a7f 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -164,8 +164,13 @@ static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
>  {
>  	u32 maccr = 0;
>  
> -	/* Aspeed RMII needs SCU reset to clear status */
> -	if (priv->is_aspeed && priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
> +	/* Aspeed RMII needs SCU reset to clear status; skip when no reset
> +	 * line exists or when this MAC hosts an embedded MDIO bus sharing
> +	 * the MAC reset domain.
> +	 */
> +	if (priv->is_aspeed && priv->rst && !priv->mii_bus &&

[Severity: Medium]
Does !priv->mii_bus actually detect a MAC that hosts an embedded MDIO
bus sharing the reset domain?

ftgmac100_probe() calls ftgmac100_setup_mdio() unconditionally for
FARADAY, AST2400 and AST2500. This happens before ftgmac100_probe_dt()
and before the NC-SI decision:

	if (priv->mac_id == FTGMAC100_FARADAY ||
	    priv->mac_id == FTGMAC100_AST2400 ||
	    priv->mac_id == FTGMAC100_AST2500) {
		err = ftgmac100_setup_mdio(netdev);

ftgmac100_setup_mdio() then always allocates the bus:

	priv->mii_bus = devm_mdiobus_alloc(priv->dev);

AST2600 never calls ftgmac100_setup_mdio(). So for Aspeed MACs, this
check seems to just mean mac_id == FTGMAC100_AST2600. An AST2500 MAC
using NC-SI with nothing on its MDIO bus is treated the same as one
with PHYs on the embedded bus.

The commit message says the old code "would pulse the external reset
control even when the MAC hosts an embedded MDIO bus sharing the MAC
reset domain (Aspeed AST2400/AST2500)". Can that happen with a
compliant DT?

Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml allows
resets only for aspeed,ast2600-mac:

    then:
      properties:
        resets: true
    else:
      properties:
        resets: false

The in-tree aspeed-g4 and aspeed-g5 MAC nodes have no resets property,
so priv->rst is already NULL there. ftgmac100_probe() calls
devm_reset_control_get_optional_exclusive() for every compatible, so
only a DT that violates the binding reaches the AST2400/AST2500 case.

In practice this check is an undocumented per-SoC filter. It would
silently disable the RMII SCU reset on every AST2400/AST2500 board if
resets were ever allowed there. af350ee72e9d says "On Aspeed SoCs, the
internal MAC reset is insufficient to fully reset the RMII interface".
That reason covers Aspeed SoCs in general, and this patch gives no
evidence for the shared reset domain claim.

Is the concern MAC-domain MDIO state being lost across the SCU reset,
such as the REVR NEW_MDIO_INTERFACE bit that ftgmac100_setup_mdio()
clears only once at probe? If so, would restoring that state after
reset_control_deassert() work better than skipping the reset?

> +	    priv->netdev->phydev &&
> +	    priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
>  		int err;
>  
>  		err = reset_control_assert(priv->rst);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220083800.1-1-william%40wkennington.com
