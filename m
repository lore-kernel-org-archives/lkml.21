Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986965;
	b=mVaaKqrncFtu0I0pFiKgVh/JYYFSogH5Ll2ypzuNQLEssosIJK6/28L5wszRD5exx/ZK
	 4NIeAbknnxPK6Kbx7/ZusJQpaxN/+EwEQjev+jMAtHck/pURwM/NBYYpat0nfKR1dhuIb
	 Fq8MVwD6kW6tIUuW5ew+Erx/z0SpScJVmNfcENPSKc//vfzdpoJXXqhhpiCBK1+s9Ob4I
	 /zZYN5Jy6IHPtutt/lDqldZVfa88nCcwfoTvA0o6ixdspERxiuWpDiR913y5M0j8ulNNi
	 APWwD/xPRPX02IGc6O+X4i3tIS7pUHa/7A39DUyKWt6HP0onTmMFmnVaG6cwPSkjeaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986965;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZwOXBGS+vBDWa8zFmzXSqQU/ShinfLZ2ldfSDQKlVkc=;
	b=U2xIc3mFmlTCnMUmjEWDhPvLS+kU3LQMLsCZmw4XKPDnjRPuzCWzcXbCvbI0McsO9079
	 j6ZwPckDFrgXtO9WJ7zJF5tavohvzINPYiDfAy+kk4/fUQTH4AvuwgH7yCOT+D3SFPbQx
	 uWmTDFPbduyUPkIvCtJSIsvHelNqu6wwyec9dHNa3HZ3pyBmYAwKgGs0se7I14CqzwJTP
	 zWA1SzVO8/uGAo2JsLhxmh/1klYc3+bFNb4k9X5s8MKSkk11Nkm92LVvpGsmVauPOprff
	 oa9UtnojVKX9ZihPdEP7zbg8YV5wOLftFuDuT1SR6ly03ouaix6YXonqrTWIpUTCx3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXhnF29E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6AC606A31A;
	Wed, 23 Dec 2026 00:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXhnF29E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DB6F1F000D9;
	Wed, 23 Dec 2026 00:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986965;
	bh=ZwOXBGS+vBDWa8zFmzXSqQU/ShinfLZ2ldfSDQKlVkc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JXhnF29ESAIlwVIMIHvDILcFDdCGlTcwJ4qOIhCSmRLk3jrOwdRZnDgELVxb5V9gh
	 60+MvpTpcvqePcYn6j297X+nzJgExyrrdHeSoKg6eckC14EfjEbwXSh6lFBQJREdJQ
	 D7W/gNWDB2bVSoLqOGeTYdb3TsD+J82IkczaweWiqWeU6yk7Wn6cXJNWnsKu8k/6ld
	 NAEJL/qgysSE/GZSn0zAdtGVSFm6pr/7q254/B246EP/qbz6OT2s56XfYUZDUTekU6
	 NYRsmUWiOTlU7FMzYvyaKSG/vhQOZvRSrEshLr82qQPK0ZQt6EzGUEqM4Dkyh84p3F
	 p3Y8+URembveQ==
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated pause
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 joel@jms.id.au, andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 00:49:24 +0000
Message-ID: <179798696414.179043.4309114362920804744@kernel.org>
In-Reply-To: <20261220104733.891104-1-william@wkennington.com>
References: <20261220104733.891104-1-william@wkennington.com>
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

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message gives a reason for the new `&& new_speed`
  guard in ftgmac100_adjust_link() that does not hold for this tree.

Pre-existing issues:
- [Medium] ftgmac100 uses priv->rx_pause/tx_pause both for the user's
  ethtool pause configuration and for the negotiated MAC state.
- [Low] ftgmac100_set_pauseparam() runs under RTNL only.

--

net: ftgmac100: Use phy_get_pause() to resolve negotiated pause

This patch changes ftgmac100_adjust_link() to resolve rx/tx pause with
phy_get_pause(). The local advertisement is now taken into account
alongside the link partner's, per IEEE 802.3. It also updates the
negotiated pause state only when the link is up, to avoid a spurious MAC
reset on NC-SI reopen.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 6d2fe5c2f3903..85e7ca356022e 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -1447,10 +1447,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
>  		new_speed = phydev->speed;
>  
>  	/* Grab pause settings from PHY if configured to do so */
> -	if (priv->aneg_pause) {
> -		rx_pause = tx_pause = phydev->pause;
> -		if (phydev->asym_pause)
> -			tx_pause = !rx_pause;
> +	if (priv->aneg_pause && new_speed) {

[Severity: Medium]
The commit message says:

    Only update negotiated pause when the link is up (new_speed != 0) so
    link-down/phy_stop() does not clear priv->rx_pause/tx_pause to false
    and trigger a spurious MAC reset on NC-SI reopen.

Can that reset happen with the current code?

The NC-SI fixed PHY is registered from ncsi_phy_status:

static struct fixed_phy_status ncsi_phy_status = {
	...
	.pause = 0,
	.asym_pause = 0
};

The partner never advertises Pause or Asym_Pause. So in NC-SI mode the
resolved pause is false both before this patch (phydev->pause) and after
it (phy_get_pause()). Once the first link-up has stored false, a later
link-down has nothing to clear.

Without the guard, phy_get_pause() on link-down would also return false.
The PHY_HALTED handling in _phy_state_machine() sets duplex to
DUPLEX_UNKNOWN and zeroes lp_advertising, which matches the old
behaviour.

In NC-SI mode, the one sequence where the guard changes anything seems
to cause the reset it is meant to prevent:

1. The NC-SI interface is up.

2. The user runs "ethtool -A ethX autoneg on rx on tx on".
   ftgmac100_set_pauseparam() sets priv->rx_pause/tx_pause = true. It
   skips ftgmac100_config_pause() because phydev && priv->aneg_pause is
   true. The fixed link does not bounce, so adjust_link is not called
   again.

3. On ifdown, the guarded else branch copies priv (true) and keeps it.

4. On ifup, ftgmac100_open() sets cur_speed = SPEED_100 and the MAC is
   programmed with pause enabled from priv. Link-up then resolves to
   false, the comparison fails, and ftgmac100_reset() runs.

Before this patch, and with this patch minus the guard, link-down stored
false, so reopen did not reset.

For real PHYs, ftgmac100_open() and link-down both set cur_speed to 0,
so every link-up already fails the speed comparison and resets. The
visible change there is different: while the link is down,
ftgmac100_get_pauseparam() now reports the last negotiated tx/rx pause
instead of off.

Should the guard be dropped, or should the rationale in the commit
message be corrected?

> +		phy_get_pause(phydev, &tx_pause, &rx_pause);

[Severity: Medium]
This is a pre-existing issue, but it now affects the local resolution
because that depends on phydev->advertising. priv->rx_pause and
priv->tx_pause hold both the ethtool pause configuration and the
negotiated MAC state.

ftgmac100_adjust_link() stores the phy_get_pause() result there:

	priv->rx_pause = rx_pause;
	priv->tx_pause = tx_pause;

ftgmac100_get_pauseparam() reports those values as the configuration.
ethnl_set_pause() calls get_pauseparam(), updates only the attributes
the user passed, then calls set_pauseparam(). ftgmac100_set_pauseparam()
passes the values to phy_set_asym_pause(), which rewrites
phydev->advertising.

Can a partial ethtool -A turn a negotiated "no pause" into the local
advertisement?

For example, after linking to a partner without pause, false/false is
stored. "ethtool -A eth0 autoneg off" then clears Pause and Asym_Pause
from advertising, and they stay cleared after "autoneg on". With this
patch, a later pause-capable partner then resolves to no pause.

The same feedback loop cleared the advertisement before this patch too,
and the commit message does not claim to address it.

>  	} else {
>  		rx_pause = priv->rx_pause;
>  		tx_pause = priv->tx_pause;

[Severity: Low]
This isn't a bug introduced by this patch, but is anything serializing
ftgmac100_set_pauseparam() and ftgmac100_adjust_link() for these fields?

ftgmac100_set_pauseparam() runs under RTNL only. It writes
priv->aneg_pause, tx_pause and rx_pause, then calls
phy_set_asym_pause(), which modifies phydev->advertising without
phydev->lock.

ftgmac100_adjust_link() runs from the PHY state machine under
phydev->lock and without RTNL. It reads priv->aneg_pause, now also reads
phydev->advertising through phy_get_pause(), and writes
priv->rx_pause/tx_pause.

Could adjust_link resolve against a half-updated advertisement, or
overwrite priv between the user's write and the renegotiation? That
could briefly reset the MAC with pause settings that match neither the
user's request nor the final negotiated result.

The old code had the same race on the priv fields and phydev->pause.
This patch adds phydev->advertising as one more unsynchronized read.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220104733.891104-1-william%40wkennington.com
