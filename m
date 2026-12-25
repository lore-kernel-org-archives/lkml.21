Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188117;
	b=gT2wMgENpP2AMrJkJJjxemPCdRyIJGMSPJc2B8cLbzE4uzw6U2EMM2WNEp9y3V8xkZgA
	 T0/7PKS9JTzutDpAHLvqva0XDdg8Elff0Py9cAJE5eSs2/uUq92CkWXvjgGMmkEius16S
	 WogRjljwSVlernF2KH4J6HGY7Fjm8AMxChCsUCDRb+WrwzLJw6D84AGG2w0/QXF0u8tZG
	 XU9i3BchzIEpZfnaM1YNBZHN5YFNhgpa0AiAf7BEak0WJDZVoqKcszg1HvL6KnbP9GwJT
	 WECQ9uyoSD4ItZh4FG8hF2HvZPGBz8hYaOjdozpoQY+WcPiU+LkGWV02qq84xS4aTtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188117;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NHTpcENf3pbOiRt/xG8rmZjMDKn62keaQKLaF6b0Io0=;
	b=RmcTY01GXP2IImF7xvjprJaIzefCG7xozc0ogprbeRmVx1DWLCfZgxwmofSERKulSKpU
	 opv1LhJsDkH7xwq7rocs2pe6T2Ota7hxlXPco+SEyQQnI7akuV45YJO64TMghP8um9bxd
	 6hy8b5MGhNX0QQhdb1nDZ9N/wiRDIyjms5pQyw01gmDiGXYDEXFIs/gq414S//Ap/Z+Db
	 0y0tFirOA8QAn1HOLxtNg6G47vrYn2vI6EW2QUlYgaLQTEYyH544KVI83VE5OoPxlbcAH
	 zUTeCuwFN5vZcFPA27z9WtTH2Dy4ipitIjM/+YJ5TkLcVpKFNMX5jsXoue8fMADfwjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XA/t/V3N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6F5606A336;
	Fri, 25 Dec 2026 08:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XA/t/V3N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C42C1F000D9;
	Fri, 25 Dec 2026 08:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798188116;
	bh=NHTpcENf3pbOiRt/xG8rmZjMDKn62keaQKLaF6b0Io0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XA/t/V3Ndv0DDwqQYIgp+4ZmnYi+1Bc1tlj5aHG1HE9M4I1mPcyH1jfIMgnulRlH2
	 PQB3UudKIpisXaNh512Ve3rV9aeeXGZdXk8qgJKSs/lA/lEKxNLGz9YRLuCkX6rG8u
	 VKt5tGjxzcsNUiwkkanwOCB+bvfhF46187OlIspmW228X4wprf0x6nP61j03CXeDNt
	 8RBmhjlzEyBX43LbaGNSpAYENoKabcGfjzAH4yGFqWsRovso6NkGYp61xjxGtvUrat
	 sa3AWb+weMgsOE5WEDTb4pns4GZYHiWazE+YFAfmaxoyZ4Uo1RRn/xStVfMkDXszW/
	 GHhlGY25aIN+Q==
Subject: Re: [PATCH net v8 06/12] net: au1000: restore receive filtering
 before enabling RX
From: netdev-bot+sashiko@kernel.org
To: f.fainelli@gmail.com
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com, sebastian.hesselbarth@gmail.com,
 linux-kernel@vger.kernel.org, manuel.lauss@gmail.com
Date: Fri, 25 Dec 2026 08:41:55 +0000
Message-ID: <179818811512.179043.15173953077303562078@kernel.org>
In-Reply-To: <20261222174133.2885567-7-f.fainelli@gmail.com>
References: <20261222174133.2885567-7-f.fainelli@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In drivers/net/ethernet/amd/au1000_eth.c this patch moves the RX-
  filter logic out of the ndo_set_rx_mode callback…

--

net: au1000: restore receive filtering before enabling RX

The patch moves the RX filter programming out of au1000_multicast_list()
and into a new helper, au1000_rx_mode(). au1000_init() now calls that
helper before the control write that enables RX, so promiscuous and
multicast settings survive a watchdog reset. au1000_init() takes the
address-list lock before aup->lock, and au1000_multicast_list() now
holds aup->lock while it updates the control register.

> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
> index 60631f0dce183..ea2766343d518 100644
> --- a/drivers/net/ethernet/amd/au1000_eth.c
> +++ b/drivers/net/ethernet/amd/au1000_eth.c

[ ... ]

> @@ -738,11 +741,14 @@ static int au1000_init(struct net_device *dev)
>  		control |= MAC_FULL_DUPLEX;
>  	}
>  
> +	control = au1000_rx_mode(dev, control);
> +

[Severity: Low]
This isn't a bug, but calling the shared helper from au1000_init() also
brings in the unconditional KERN_INFO message that au1000_rx_mode()
inherited from au1000_multicast_list():

drivers/net/ethernet/amd/au1000_eth.c:au1000_rx_mode() {
    ...
	} else if ((dev->flags & IFF_ALLMULTI)  ||
			   netdev_mc_count(dev) > MULTICAST_FILTER_LIMIT) {
		reg |= MAC_PASS_ALL_MULTI;
		reg &= ~MAC_PROMISCUOUS;
		netdev_info(dev, "Pass all multicast\n");
    ...
}

When IFF_ALLMULTI is set, or the multicast list is longer than
MULTICAST_FILTER_LIMIT, the message now appears on every TX watchdog
reset:

au1000_tx_timeout()->au1000_init()->au1000_rx_mode()

On every open it appears twice. It is printed once from
au1000_open()->au1000_init()->au1000_rx_mode(). It is printed again
when __dev_open() calls dev_set_rx_mode() right after ndo_open:

dev_set_rx_mode()->au1000_multicast_list()->au1000_rx_mode()

Before this patch, only the ndo_set_rx_mode path printed it. The commit
message does not mention this change. It is also still present at the end
of the series: au1000_init() still calls au1000_rx_mode(), and the
netdev_info() is still in the helper.

Would it make sense to move the netdev_info() back into
au1000_multicast_list(), or turn it into a netif_dbg()?

>  	writel(control, &aup->mac->control);
>  	writel(0x8100, &aup->mac->vlan1_tag); /* activate vlan support */
>  	wmb(); /* drain writebuffer */

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222174133.2885567-1-f.fainelli%40gmail.com
