Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188115;
	b=TDJVSnrcXxDkR0K8CHezW5RsMeGF2sD/1/ng+EtbAxZ6F15su+awFuhaHvI9CzAjoMdR
	 fNSbcFVKRuqrxBHyUx6DPrw5lfr9kNGIGV0czG9nexioKcYAdrQQZBEJOjjIFtlJi5LGm
	 sTB7U2//mfY2TSntAInJjNvGqwXkhT24ijjEJpQwWMKQBYJa5VW3tqbfW4xsI1BW3o5jn
	 A3wIufQDWUa016tvD3PMUO0kJ+TjbvKUxO8pdnrjNsVztFCYTS/M8DInPYLA/ffdLQHEi
	 800xJ7mnntgGgSNgVe2uBEo8QeGTbzFUAlq1R6c2U0+WXFS4DZvgDp6Bvf6WtmG7oDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188115;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KTMvKzMeF+R24Usf4HIV+kI034wRfAhKSzlqO1VLS2A=;
	b=HqyKA82AsukMNqCHJlqEj1UqUfjA75aif5LC8P8YrovRQu1bXwcopTMXKl7UDI+2Qmt+
	 EfZKcJc6jtaP6N11vaALjP6aEFu+ZUGuwbcZoKv/nmY/4y0dsOaNt5KRp8xpEyRShaHit
	 519n6P0R7NY6O6uK4QWZq2IJakujxU1Pi0BF/MzuwjBTFy7Fgq8Rl7NcaHKcaGx6NAIxt
	 5FoMQtNMQ5UlKm1NyhVgTbf8K4mop/bzfOGrLg8amPHHF0FDyXiBxfwktkCTyMVj8VbuY
	 86kyvSH9PcFX7M8uFMaNtopv6vF3Sln5XDIDPaA5BWeDhVJCPCYW7wVCVelHYpuCzKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQpRe7Ot;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305C4606A31A;
	Fri, 25 Dec 2026 08:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQpRe7Ot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07C631F000DA;
	Fri, 25 Dec 2026 08:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798188115;
	bh=KTMvKzMeF+R24Usf4HIV+kI034wRfAhKSzlqO1VLS2A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VQpRe7OtHeRNio/iO1pOadqSXcrcai8l9/v8LqGUirwfU1t841Z+nnE6AaAyNaLwL
	 FOrq1TBV0cBmeEkD3m4tPyqtgCzuv3B7SVmgpSW0PDzM59+jcbZea8QvlZMBrOYd5L
	 LhZjXcjOv0X7ba2xOtkhbBIMPcDAG7/EKsnCnhsjmduyv1EA3LGQ/OxNC2KHz4xGk6
	 FXorVy1ZaSELxwD93x7QhArRUmyanwdpaHLlXRKGBwezquMalhEZMMzocgtuheyJTY
	 yUBtU61vlZOdaY4UQY3HtVcdP5JJkILcJSlNPvFkYNh5T/l3IW50+l55JagfHQDa1f
	 277ol3zyM5LZA==
Subject:
 Re: [PATCH net v8 04/12] net: au1000: report MDIO transaction timeouts
From: netdev-bot+sashiko@kernel.org
To: f.fainelli@gmail.com
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com, sebastian.hesselbarth@gmail.com,
 linux-kernel@vger.kernel.org, manuel.lauss@gmail.com
Date: Fri, 25 Dec 2026 08:41:53 +0000
Message-ID: <179818811357.179043.17257632196572648132@kernel.org>
In-Reply-To: <20261222174133.2885567-5-f.fainelli@gmail.com>
References: <20261222174133.2885567-5-f.fainelli@gmail.com>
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

- [Medium] net: au1000: sleeping MDIO poll races with MAC clock gating
  and reset

--

> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
> --- a/drivers/net/ethernet/amd/au1000_eth.c
> +++ b/drivers/net/ethernet/amd/au1000_eth.c
> @@ -320,6 +322,13 @@ static void au1000_mdio_write(struct net_device *dev, int phy_addr,
>  
>  	writel(value, mii_data_reg);
>  	writel(mii_control, mii_control_reg);
> +
> +	ret = readl_poll_timeout(mii_control_reg, mii_control,
> +				 !(mii_control & MAC_MII_BUSY), 20, 20000);
> +	if (ret)
> +		netdev_err(dev, "mdio_write completion timeout\n");
> +
> +	return ret;
>  }
>  
>  static int au1000_mdiobus_read(struct mii_bus *bus, int phy_addr, int regnum)

[Severity: Medium]
Can this sleeping poll race with the MAC being reset and clock-gated?

au1000_mdiobus_write() runs under the mii_bus mdio_lock and calls
au1000_enable_mac(), which drops aup->lock before returning. The reset
paths, au1000_reset_mac() and au1000_reset_mac_unlocked(), take only
aup->lock, so nothing keeps the MAC enabled while au1000_mdio_write() is
polling.

Before this patch au1000_mdio_write() never slept, so on a uniprocessor
kernel without full preemption another task could not run in the middle
of it. readl_poll_timeout() now sleeps in usleep_range() whenever the
first read sees MAC_MII_BUSY, which opens this window:

  au1000_mdio_write()
    writel(mii_control, mii_control_reg)
    readl_poll_timeout()
      usleep_range()
                                au1000_close()
                                  au1000_reset_mac_unlocked()
                                    writel(0, aup->enable)
                                    aup->mac_enabled = 0
      readl(mii_control_reg)    <- MAC clock is gated

Reading a MAC register with the clock gated can hang the machine, as
described for MTX-1 in commit 68439047d1ae.

Holding RTNL in au1000_close() does not exclude every MDIO writer. For
example, phy_probe() calls phy_disable_interrupts() without RTNL, and
the marvell PHY hwmon callbacks hold only the MDIO bus lock and stay
reachable after phy_stop(). With phy_static_config, dev->phydev is NULL
and au1000_close() skips phy_stop() altogether.

There is a related problem with au1000_tx_timeout(), which dev_watchdog()
calls from timer softirq context. It resets and re-initializes the MAC
without regard to an MDIO transaction in flight. If that clears
MAC_MII_BUSY, readl_poll_timeout() returns 0 and the aborted write is
reported to phylib as a success, which is what this patch is trying to
prevent. The missing exclusion against au1000_tx_timeout() is not new,
but the completion poll widens the window and adds the false success.

How do you intend to serialize MDIO accesses against MAC reset? Taking
mdio_lock around the reset might work for au1000_close(), but it is a
mutex and cannot be taken from au1000_tx_timeout() in softirq context.
Would it make sense to move the timeout recovery to a work item so that
both paths can use the same lock?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222174133.2885567-1-f.fainelli%40gmail.com
