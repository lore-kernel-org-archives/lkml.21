Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050143;
	b=ZChg+BMWmCSZkupYwg8nXJvZL/DTngdoL7VWhOccdT6+pTSJOFAApbey3Dg3cWi9Vnwz
	 FymhqbqnI2XEujN+DzzAVuv/f4blumBf6ZYUgbekFRa3pGKIcu9etDY1dXLC5zWqq91jK
	 QHf8zmWvpzoeMXvzFlD0aX2Ar8ujM3C9dddiEvEHdaiONi5Ew0y/jpvlHQNxYIpSk+clE
	 8OQV/nB6VIjOi5sel4hyasW1n1q3sgn5DzLnNXWeJ3rs5jBB3ncU2nmog6EWkNaqWbLUj
	 8DRVascEXPBe8/c9PNAB8vfk2zU7l6KNyS39PNiM7C++MKs8If5MxH0nTPJgd2KClbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050143;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Vcx7A3+q5Ffro12QT4EfCnLTyTyWjwgqrjVn5dPpXj0=;
	b=I0VPywTUq7AOwNP++awU1s/YNr99G4vwmHd+ofceYNttf6+EOk46JLbkZxtNE/jWPb5J
	 CZoiA2Mw2KVf1q9FlC1a/IWhlL4te/p6mdVNfFYWa/yt9usi67pUKgIMCz/qW05UZHv2X
	 +WwnwhZJ+TD+/x1pcEdnCfuXLwOtg+aeUkqtCpGBYEKyrQDMgjtE0sQ2fsJAZ/fJqz+4Y
	 vaBxu//2AdCb+UamodDwH1Zz9mQVpwKzBOndR/Ca9jzUJ+EkXiLe0OeZrhv8jSmWH+DZN
	 WMzhtM1XV9dbfVnVPOBtgh6UDFxF/+BZMETV1lJn3aU6Uh+/6JDGAfiwVUEyQhQEzzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNTQrj8w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0905606A6A9;
	Sat, 12 Dec 2026 04:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNTQrj8w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39D4C1F01562;
	Sat, 12 Dec 2026 04:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797050142;
	bh=Vcx7A3+q5Ffro12QT4EfCnLTyTyWjwgqrjVn5dPpXj0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XNTQrj8wdYVBkgt6+obmZoqraatwxkRczT5vkCSF1fuwK65wdp6pYCtRiW31ZtpGd
	 Vy4kRuvFH0al8EMxgHnibw/qe4Dh4YNNiRVO16tEf2HzJyxK+v/OJBl2F56mX6IvYe
	 hLbMGgMPe3swmYLumgtouQbQOpyzxUwt2PxLYH8ob83pRXTDCUThD2onqY3Dol9rrd
	 vLXNc/jIIKJQYZzv2y9hh16D6RW17KicLUjFpHbj2NdU00XhOn1T1KMBthsoz3gadA
	 qnlH5SuT4xjJi0RZmaUyDJDAE2D/YSiRVGOdmUhyd1roCcaIv2bROXZBqau2L9afWh
	 SvbN20xHSI6oQ==
Subject: Re: [PATCH RESEND net-next v7 3/7] net: ftgmac100: Add AST2700
 compatible support
From: netdev-bot+sashiko@kernel.org
To: jacky_chou@aspeedtech.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 ratbert@faraday-tech.com, edumazet@kernel.org, hkallweit1@gmail.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, conor.dooley@microchip.com
Date: Sat, 12 Dec 2026 04:35:40 +0000
Message-ID: <179705014076.3148.5472713914929225327@kernel.org>
In-Reply-To: <20261208-support_ast2700-v7-3-02c08cf464e5@aspeedtech.com>
References: <20261208-support_ast2700-v7-3-02c08cf464e5@aspeedtech.com>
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

Critical: 0 · High: 0 (1) · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch adds FTGMAC100_AST2700 only to the is_aspeed
  conditional in ftgmac100_probe().
- [Medium] An AST2700 node that passes schema validation can probe with
  no PHY attached, and ndo_open then dereferences a NULL netdev->phydev.
- [Medium] AST2700 gets the AST2600 probe/open flow, which assumes
  enabling the MAC clock also releases the MAC reset.
- [Low] The comment on the rclk field in struct ftgmac100 (line 117)
  still says '/* AST2500/AST2600 RMII ref clock gate */'.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but this patch
  exposes AST2700 NC-SI users to it.

--

net: ftgmac100: Add AST2700 compatible support

This patch adds an FTGMAC100_AST2700 mac_id and match data, so that
aspeed,ast2700-mac device tree nodes bind to the ftgmac100 driver.
AST2700 joins the is_aspeed group in ftgmac100_probe(). That gives it the
BIT(30) ring-end masks and the Aspeed clock and reset handling.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 6d2fe5c2f3903..67b1fa464a421 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c

[ ... ]

> @@ -2017,7 +2018,8 @@ static int ftgmac100_probe(struct platform_device *pdev)
>  
>  	if (priv->mac_id == FTGMAC100_AST2400 ||
>  	    priv->mac_id == FTGMAC100_AST2500 ||
> -	    priv->mac_id == FTGMAC100_AST2600) {
> +	    priv->mac_id == FTGMAC100_AST2600 ||
> +	    priv->mac_id == FTGMAC100_AST2700) {
>  		priv->rxdes0_edorr_mask = BIT(30);
>  		priv->txdes0_edotr_mask = BIT(30);
>  		priv->is_aspeed = true;

[Severity: Medium]
This is the only mac_id check in ftgmac100_probe() that is extended to
AST2700. Two AST2600 erratum workarounds later in the same function still
match only FTGMAC100_AST2600:

drivers/net/ethernet/faraday/ftgmac100.c:ftgmac100_probe() {
    ...
	/* Disable ast2600 problematic HW arbitration */
	if (priv->mac_id == FTGMAC100_AST2600)
		iowrite32(FTGMAC100_TM_DEFAULT,
			  priv->base + FTGMAC100_OFFSET_TM);
    ...
	/* AST2600 tx checksum with NCSI is broken */
	if (priv->use_ncsi && priv->mac_id == FTGMAC100_AST2600)
		netdev->hw_features &= ~NETIF_F_HW_CSUM;
    ...
}

Elsewhere AST2700 follows the AST2600 path: a separate MDIO controller,
a reset line, the RCLK gate and the BIT(30) ring-end masks.

Does the AST2700 MAC have the same TX arbitration logic and NC-SI TX
checksum defect as the AST2600? If so, it runs without either fix. That
could cause TX hangs and bad TX checksums on NC-SI links.

If the workarounds aren't needed, could the commit message or a comment
say why? Both checks are unchanged at the end of the series.

[Severity: Medium]
Setting is_aspeed for AST2700 also sends it through this check in
ftgmac100_reset_and_config_mac():

	/* Aspeed RMII needs SCU reset to clear status */
	if (priv->is_aspeed && priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {

Can netdev->phydev be NULL here for an AST2700 node?

Take a node that has phy-mode and an mdio child, but no phy-handle,
fixed-link or use-ncsi. For aspeed,ast2700-mac, the binding added in this
series only requires one of phy-mode or use-ncsi, and it allows an mdio
child. So the schema accepts this node.

AST2700 never calls ftgmac100_setup_mdio(), so priv->mii_bus stays NULL.
ftgmac100_probe_dt() skips the phy-handle/fixed-link branch and reaches
this code:

	if (!ftgmac100_has_child_node(np, "mdio")) {
		...
		err = ftgmac100_mii_probe(netdev);
		...
	}

	return 0;

Because the mdio child exists, it returns 0 with no PHY connected, and
register_netdev() succeeds. Bringing the interface up then runs:

ftgmac100_open()
  ftgmac100_reset_and_config_mac()
    priv->netdev->phydev->interface   <-- phydev == NULL

The other Aspeed variants have had this dereference since commit
af350ee72e9dda. This patch makes AST2700 reach it too.

A later patch in the series, "net: ftgmac100: Enable AST2700 RMII
support", adds a second unconditional phydev->interface dereference in
ftgmac100_start_hw(). Its commit message says:

  ftgmac100_probe_dt() always attaches a phy_device before
  register_netdev() can succeed

Doesn't the mdio child branch above contradict that?

[Severity: Medium]
Does AST2700 depend on the clock driver to bring the MAC out of reset, as
AST2600 does?

On AST2600, the MAC gates in drivers/clk/aspeed/clk-ast2600.c have reset
indexes. Enabling the gate asserts reset, enables the clock and releases
reset, so devm_clk_get_enabled() in ftgmac100_setup_clk() releases the
MAC reset as a side effect.

On AST2700, drivers/clk/aspeed/clk-ast2700.c registers the MAC gates
without a reset:

	GATE_CLK(SCU1_CLK_GATE_MAC0CLK, CLK_GATE_ASPEED, "mac0clk-gate", -1,
		 SCU1_CLK_STOP, 8, 0),

ast2700_clk_enable() only clears the clock-stop bit. The MAC resets are
separate signals (SCU1_RESET_MAC0/1 in drivers/reset/reset-aspeed.c).

ftgmac100 toggles reset in one place only, ftgmac100_reset_and_config_mac(),
and only for PHY_INTERFACE_MODE_RMII. For RGMII ports, or non-RMII
fixed-link ports, nothing in Linux deasserts the AST2700 MAC reset. Those
ports work only if the boot firmware has already released it.

If the firmware leaves the MAC in reset, would the SW_RST poll in
ftgmac100_reset_mac() fail with "Hardware reset failed" and make open
return -EIO?

The series binding allows resets for AST2700 but doesn't require it. If
the property is left out, devm_reset_control_get_optional_exclusive()
returns NULL, and even the RMII toggle does nothing. Nothing later in the
series changes the reset handling.

[Severity: Low]
This isn't a bug, but the comment on the rclk field in struct ftgmac100 is
now stale:

	/* AST2500/AST2600 RMII ref clock gate */
	struct clk *rclk;

With is_aspeed set for AST2700, ftgmac100_setup_clk() also requests the
optional RCLK clock for it. The series binding describes this clock as
"RMII RCLK gate for AST2500/2600/2700". The comment is unchanged at the
end of the series.

[ ... ]

> @@ -2142,6 +2148,8 @@ static const struct of_device_id ftgmac100_of_match[] = {
>  	  .data = &ftgmac100_match_data_ast2500 },
>  	{ .compatible = "aspeed,ast2600-mac",
>  	  .data = &ftgmac100_match_data_ast2600 },
> +	{ .compatible = "aspeed,ast2700-mac",
> +	  .data = &ftgmac100_match_data_ast2700 },
>  	{ .compatible = "faraday,ftgmac100",
>  	  .data = &ftgmac100_match_data_faraday },
>  	{ }

[Severity: High]
This isn't a bug introduced by this patch, but AST2700 NC-SI users can now
bind to this driver and hit it. ftgmac100_remove() does:

	if (priv->ndev)
		ncsi_unregister_dev(priv->ndev);
	unregister_netdev(netdev);

ncsi_unregister_dev() ends with kfree(ndp), and priv->ndev is never
cleared. If the NC-SI interface is still up at unbind or rmmod,
unregister_netdev() closes it and calls ndo_stop:

ftgmac100_remove()
  ncsi_unregister_dev()          <-- kfree(ndp)
  unregister_netdev()
    ftgmac100_stop()
      ncsi_stop_dev(priv->ndev)
        ncsi_report_link(ndp, true)

priv->use_ncsi is still true, so ftgmac100_stop() calls ncsi_stop_dev()
on the freed ndp. ncsi_stop_dev() walks NCSI_FOR_EACH_PACKAGE() over that
memory. ncsi_report_link() then writes nd->state and nd->link_up and calls
nd->handler() through the freed structure.

Is this a use-after-free? Would calling unregister_netdev() before
ncsi_unregister_dev() avoid it, since ndo_stop would then run while ndp is
still allocated?

This ordering dates from commit 3d5179458d22dc and is unchanged at the end
of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-support_ast2700-v7-0-02c08cf464e5%40aspeedtech.com
