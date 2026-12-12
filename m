Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050144;
	b=xfCR4h7wjZaSUJUbhVrSyquwQhTbb7jsxF9w+NHJaq3QmOsm3MmbiRiUEmVXLxLBO9jb
	 IeBmmLm4xTZQ+1owAl6TP3AcUojR88jMYlifLPVL3W47LUCzLWVdB1Ts94he4+hOd2/Qz
	 2MScx2IhxwlsmkQnLtgSnyl9boYYQcATVEQJVgyhPj57/ncU9Y593peEsCsL021LBaNOM
	 bn+rX7+xx05xtnhAiRcO5wwgfdSFZdhjhoPbnMKqqx/hN0MVNu+PehqK/IMeQmWGdT3ji
	 ORFpdi94mSYORxE+gNIrqrCk2JTUC+YJTx6eXEF0UtUh+a1emMgWEbrG2iSCIRq1JDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050144;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+sbqODTZbGj8alyBIU6Wzm86F6/y4qCiEGInjXLUBtk=;
	b=LSzJPiuJst4PYsWUTgjgb3uPB2ezs57dCLZZLtbLG5GG36S5lGNUDR5iSSVa+WffkoMJ
	 vzo/8bmClH3hFsT85kpdHptVzV5cGmFvHAgyWcwQ4phFrxWcgsR1BR1ovpiRw56mc3wJO
	 JwJzxlGyf2pnjKRT5weOqy1ggFSDWTUGsUioclt8rWuBqiJfPiAXLt2N+QFYcoY4Gaidk
	 oyvpnTjN4E3RtbOCToZxi+0lIh8hQAKD//B3bq6rDa53ca449WP3aXnYssux+V1Vl3l4F
	 Q4SQtKreqCy+uUzDN1ubi+QmyYs+Xu4hvTRwB1nV1WEBV10VRk92jjSSRSgQSLfLwSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOAWpNMe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E24D606A6B1;
	Sat, 12 Dec 2026 04:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOAWpNMe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1D321F00936;
	Sat, 12 Dec 2026 04:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797050143;
	bh=+sbqODTZbGj8alyBIU6Wzm86F6/y4qCiEGInjXLUBtk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JOAWpNMeY9vTGwWAYU6W4yINnFuc0nCdsSjFDg5QtwG92Wide8n+x6Hb29M281k9V
	 rLym1reHJ6idF4MvFnNqS/QUAkWYC5EBjh2gzqIREd4HqGeIdSoozLJ4zkMFHUW98d
	 9qYLiMtcUhkciBp6coy2PrdyfoTqHuLCv6cItakObaUW23N4dAu3rESrBQwMGToGcB
	 JCoORekIQvYAs5N8gH7BEqr78LM+lIT4m4HnXeb6+sXiw6VCqxq5b9aLaSylIM3GZM
	 /dyQW43S/sDFqWTIYur4wYUnK4rhWTC2e+2q7Y43g9PLR0bKF/OVg+QvHU5ZVU4uDW
	 mlDa6cMgD0zVA==
Subject: Re: [PATCH RESEND net-next v7 4/7] net: ftgmac100: Enable AST2700
 RMII support
From: netdev-bot+sashiko@kernel.org
To: jacky_chou@aspeedtech.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 ratbert@faraday-tech.com, edumazet@kernel.org, hkallweit1@gmail.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, conor.dooley@microchip.com
Date: Sat, 12 Dec 2026 04:35:42 +0000
Message-ID: <179705014233.3148.8597994851229648841@kernel.org>
In-Reply-To: <20261208-support_ast2700-v7-4-02c08cf464e5@aspeedtech.com>
References: <20261208-support_ast2700-v7-4-02c08cf464e5@aspeedtech.com>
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

- [Medium] The commit message and the new comment in ftgmac100_start_hw()
  both say that an opened AST2700 netdev always has a phy_device…
- [Medium] On AST2700 RMII ports, the RMII interface-select bit
  (FTGMAC100_MACCR_RMII_ENABLE, MACCR bit 20) is never set in the MACCR…

--

net: ftgmac100: Enable AST2700 RMII support

This patch adds a quirks field to the ftgmac100 match data. A new
FTGMAC100_QUIRK_RMII_ENABLE quirk is set for AST2700. When the attached
PHY uses RMII, ftgmac100_start_hw() now sets the new MACCR RMII enable
bit (bit 20).

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 67b1fa464a421..9b7becb017262 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c

[ ... ]

> @@ -355,6 +359,12 @@ static void ftgmac100_init_hw(struct ftgmac100 *priv)
>  static void ftgmac100_start_hw(struct ftgmac100 *priv)
>  {
>  	u32 maccr = ioread32(priv->base + FTGMAC100_OFFSET_MACCR);
> +	/*
> +	 * Only reached once the device is open, so a phy_device is already
> +	 * attached: a discrete PHY via "phy-handle", a "fixed-link" node, or
> +	 * NC-SI's internal fixed 100M PHY.
> +	 */
> +	struct phy_device *phydev = priv->netdev->phydev;

[Severity: Medium]
Is the invariant in this comment and in the commit message accurate? The
commit message says:

  ftgmac100_probe_dt() always attaches a phy_device before
  register_netdev() can succeed -- via a discrete PHY ("phy-handle"), a
  "fixed-link" node, or NC-SI's internal fixed 100Mbit PHY

ftgmac100_probe_dt() appears to return success without connecting any
PHY in one case. That happens when the node has no "use-ncsi", no
"fixed-link" and no "phy-handle", but does have an "mdio" child:

ftgmac100_probe_dt() {
    ...
	if (!ftgmac100_has_child_node(np, "mdio")) {
		...
		err = ftgmac100_mii_probe(netdev);
		...
	}

	return 0;
}

On AST2700, ftgmac100_setup_mdio() is not called either.

The aspeed,ast2700-mac rule in faraday,ftgmac100.yaml only requires one
of phy-mode or use-ncsi. phy-handle is optional, and an mdio child is
allowed. So a node like this looks binding-valid:

  compatible = "aspeed,ast2700-mac";
  phy-mode = "rmii";
  mdio { ethernet-phy@0 { ... }; };

That node would register with netdev->phydev == NULL.

Bringing such an interface up would oops in
ftgmac100_open()->ftgmac100_reset_and_config_mac(), on the existing
unguarded dereference:

	if (priv->is_aspeed && priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {

That dereference predates this patch. However, the phydev->interface read
added below in ftgmac100_start_hw() makes the same assumption a second
time, and this comment documents it as an invariant.

Other parts of the driver treat phydev as optional. ftgmac100_open()
checks for it:

	if (netdev->phydev) {
		/* If we have a PHY, start polling */
		phy_start(netdev->phydev);
	}

ftgmac100_phy_disconnect() also checks for !phydev.

The later "net: ftgmac100: Require phy-mode for AST2700" patch in the
series only adds a check inside ftgmac100_mii_probe(). That function is
not reached when an "mdio" child exists.

Should ftgmac100_probe_dt() reject an AST2700 node that gives no way to
reach a PHY? Alternatively, the interface could be cached from
of_get_phy_mode() at probe and used in both ftgmac100_start_hw() and
ftgmac100_reset_and_config_mac().

>  
>  	/* Keep the original GMAC and FAST bits */
>  	maccr &= (FTGMAC100_MACCR_FAST_MODE | FTGMAC100_MACCR_GIGA_MODE);
> @@ -383,6 +393,11 @@ static void ftgmac100_start_hw(struct ftgmac100 *priv)
>  	if (priv->netdev->features & NETIF_F_HW_VLAN_CTAG_RX)
>  		maccr |= FTGMAC100_MACCR_RM_VLAN;
>  
> +	if ((priv->quirks & FTGMAC100_QUIRK_RMII_ENABLE) &&
> +	    phydev->interface == PHY_INTERFACE_MODE_RMII) {
> +		maccr |= FTGMAC100_MACCR_RMII_ENABLE;
> +	}
> +
>  	/* Hit the HW */
>  	iowrite32(maccr, priv->base + FTGMAC100_OFFSET_MACCR);
>  }

[Severity: Medium]
This is the first place FTGMAC100_MACCR_RMII_ENABLE is set. It happens
in the same write that enables TXDMA/RXDMA/TXMAC/RXMAC.

Earlier in the open path, ftgmac100_reset_and_config_mac() builds the
MACCR value used for both soft resets from the speed bits only:

	case SPEED_100:
		maccr |= FTGMAC100_MACCR_FAST_MODE;
		break;
	...
	/* The doc says reset twice with 10us interval */
	if (ftgmac100_reset_mac(priv, maccr))
		return -EIO;
	usleep_range(10, 1000);
	return ftgmac100_reset_mac(priv, maccr);

As a result, ftgmac100_reset_mac() asserts FTGMAC100_MACCR_SW_RST with
bit 20 clear on AST2700 RMII ports. That includes NC-SI, which connects
with PHY_INTERFACE_MODE_RMII.

Does the AST2700 MAC need the RMII select bit to match the board wiring
during SW_RST, or before the TX/RX engines are enabled? If it does, the
reset could fail to self-clear ("Hardware reset failed"), or the RMII
datapath could come up in a bad state.

This depends on hardware behaviour that the code alone does not show.
The AST2700 datasheet's required ordering would settle it.

If the ordering matters, the bit could be set next to the speed bits in
ftgmac100_reset_and_config_mac(). It could also be kept in the keep mask
in ftgmac100_start_hw().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-support_ast2700-v7-0-02c08cf464e5%40aspeedtech.com
