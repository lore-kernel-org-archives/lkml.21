Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050145;
	b=nvkhBvjCyuOzXq3C3/AbXI9MP1aP/ikkJt/uRkwhC3i5wwnb7LYieOYhewORdceKn6GT
	 pmqfCvcs8r1bxOAiAUHh31r7tknGr/G7FMZjfl2ddtW8BbBZIdzgE17mo8kLibC1oZ/59
	 4PZegTpeR3eeN1vkbPtcXE6C3teXeiJYXtLMzI6BEiBl1h5mjezWd13uLJFatDPzAOlfF
	 IyYLbvFDD3xAVyRiBf8lknZ+bEohtki4YQ5c/Pj1l6IEW2rydM22Uvwveh0cQ4kZD1sxQ
	 To98wDEkUpKvYV43jmGPyY8TCCB/m/esiAtHkgQRVp7RNZs9bbpTxjqU0wnI4L4DL3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050145;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=//tmtCo2p54lzqgiSbbVWFwi1tzhcbEHSTuarVUMqmo=;
	b=BByxcDL3fIV5vsffuc175KJY6tR9BoxQnC5VdkNBLfTp6Vgsb9bN7iWWrZ1BNdUiouDE
	 79/SHLRH1Av4ky7+Dt5vPpZaSRoWahcfLMLwT49JxS35F/Cp0NUp5hB2BW/YWHHsw3EmJ
	 Accht8uMsJzNfNuOX311NGzOycY6tGVaD6OGBKw2A+jZhF+JaXB7DiwbYOtA+GfHNpFiO
	 SYCSgCl/OIWkE947OalHBjgbEujoivcyD9dGVaKzfC5pnvKmLUjz2PM2MYg/lrS6wXGdS
	 +pTKh1NQpeB5mWliDZuI4B+X5tRCWyjY9sDZihoLOD4yAPsrAG5+LDBcXi6E3CzB7qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gsa8sQAr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D76606A33A;
	Sat, 12 Dec 2026 04:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gsa8sQAr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 549C41F00936;
	Sat, 12 Dec 2026 04:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797050145;
	bh=//tmtCo2p54lzqgiSbbVWFwi1tzhcbEHSTuarVUMqmo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Gsa8sQArSpCcpyNm4CBoRwCR+wGdGrkKRMlHI2VsNmPDyzjb2f7xl7Bp6z8l/kd5q
	 l9vxsld/skEnf8wEeXioRBOvVxDvKnxLCkzNspXCFth7Z+cg/zhPQ1MEDw/0Sp2m/0
	 jjMY19kRfbGphIhcaN/c+sV4le8S2BjP4VDfyq8b12uDj3cJYHv243lFkracUoJ0L8
	 cOqh1KTSlkcCHLYg8spVjfFMZJBmRoqNuBJftwaorD8nYLrv6MDOPd1xiToz9AWiwH
	 BC1HQi08jdzREoH+woXwoJbUh8Z8IqyTMmc7e4XgB92Z+0bd+nEq+lUGRwbd6z1VHA
	 KnDSOV/CdgjMg==
Subject: Re: [PATCH RESEND net-next v7 5/7] net: ftgmac100: Require phy-mode
 for AST2700
From: netdev-bot+sashiko@kernel.org
To: jacky_chou@aspeedtech.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 ratbert@faraday-tech.com, edumazet@kernel.org, hkallweit1@gmail.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, conor.dooley@microchip.com
Date: Sat, 12 Dec 2026 04:35:43 +0000
Message-ID: <179705014385.3148.8407308033193706076@kernel.org>
In-Reply-To: <20261208-support_ast2700-v7-5-02c08cf464e5@aspeedtech.com>
References: <20261208-support_ast2700-v7-5-02c08cf464e5@aspeedtech.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The commit says AST2700 will 'fail probe with an error message
  if [phy-mode] is not specified'.
- [Medium] The new AST2700 check in ftgmac100_mii_probe()
  (drivers/net/ethernet/faraday/ftgmac100.c:1530-1533) can never run, so…

--

net: ftgmac100: Require phy-mode for AST2700

This patch changes ftgmac100_mii_probe() so that AST2700 returns -EINVAL
when the "phy-mode" property is missing. Before, it fell back to RGMII.
The goal is to make phy-mode a required property for AST2700, since that
SoC can also run in RMII mode.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 9b7becb017262..5a578a62df673 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -1526,8 +1526,13 @@ static int ftgmac100_mii_probe(struct net_device *netdev)
>  
>  	/* Default to RGMII. It's a gigabit part after all */
>  	err = of_get_phy_mode(np, &phy_intf);
> -	if (err)
> +	if (err) {
> +		if (priv->mac_id == FTGMAC100_AST2700) {
> +			dev_err(priv->dev, "phy-mode is required for this SoC\n");
> +			return -EINVAL;
> +		}

[Severity: Medium]
Can this check ever be reached on AST2700?

Earlier in ftgmac100_mii_probe() there is:

	if (!priv->mii_bus) {
		dev_err(priv->dev, "No MDIO bus available\n");
		return -ENODEV;
	}

priv->mii_bus is only set in ftgmac100_setup_mdio(). ftgmac100_probe()
only calls that function for the older parts:

	if (priv->mac_id == FTGMAC100_FARADAY ||
	    priv->mac_id == FTGMAC100_AST2400 ||
	    priv->mac_id == FTGMAC100_AST2500) {
		err = ftgmac100_setup_mdio(netdev);

On AST2700, priv->mii_bus therefore stays NULL. ftgmac100_mii_probe()
returns -ENODEV before it calls of_get_phy_mode(), so the "phy-mode is
required for this SoC" message is never printed.

The commit message also says:

  "The driver currently defaults to RGMII when the "phy-mode" property
  is missing from the device tree."

Is that accurate for AST2700? These are the paths in ftgmac100_probe_dt():

  - with use-ncsi, it goes to ftgmac100_probe_ncsi() and uses RMII
  - with fixed-link or phy-handle, of_phy_get_and_connect() already
    returns NULL when of_get_phy_mode() fails, so probe fails with
    "Failed to connect to phy"
  - with neither, the mii_bus check above fails first

The dt-binding commit in this series ("dt-bindings: net: ftgmac100: Add
AST2700 compatible") calls ftgmac100_mii_probe() the place where the
AST2700 phy-mode check lives. Does that check actually do anything?

Would it work better to put the check in ftgmac100_probe_dt(), after the
use-ncsi case and before the PHY attachment branches?

> +		phy_intf = PHY_INTERFACE_MODE_RGMII;
> +	}

[Severity: High]
A related question: what happens on AST2700 when the node has an "mdio"
child but no use-ncsi, fixed-link or phy-handle?

In ftgmac100_probe_dt():

	if (!ftgmac100_has_child_node(np, "mdio")) {
		...
		err = ftgmac100_mii_probe(netdev);
		...
	}

	return 0;

When an "mdio" child is present, both of_phy_get_and_connect() and
ftgmac100_mii_probe() are skipped. ftgmac100_probe_dt() then returns 0
without reading phy-mode and without attaching a PHY. Because
ftgmac100_setup_mdio() is not called on AST2700, this driver never
registers that child as an MDIO bus either.

ftgmac100_probe() then registers the netdev with netdev->phydev == NULL.
When the interface is brought up:

ftgmac100_open()
  ftgmac100_reset_and_config_mac()
    if (priv->is_aspeed && priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {

is_aspeed is true for AST2700, so won't this dereference a NULL phydev?

The RMII check added to ftgmac100_start_hw() earlier in this series makes
the same assumption:

	if ((priv->quirks & FTGMAC100_QUIRK_RMII_ENABLE) &&
	    phydev->interface == PHY_INTERFACE_MODE_RMII) {

The series commit "net: ftgmac100: Enable AST2700 RMII support" says
ftgmac100_probe_dt() always attaches a phy_device before
register_netdev(). That doesn't seem to hold on this path.

So on this path the missing phy-mode is not rejected. Probe succeeds, and
the netdev oopses the first time it is opened. The binding also allows
this DT layout when phy-mode is present, and then probe still succeeds
without a PHY.

The same NULL dereference has existed for AST2600 since commit
af350ee72e9dda. This series is what makes it reachable on AST2700.
Nothing later in the series seems to address it.

Could ftgmac100_probe_dt() instead fail probe when no PHY was attached,
outside the NC-SI case? That would cover this layout as well as the
missing phy-mode case.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-support_ast2700-v7-0-02c08cf464e5%40aspeedtech.com
