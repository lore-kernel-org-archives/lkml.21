Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305042;
	b=D8H/W2NNF7bo81FEJxi+9D+Cz/0Fw8NAn4T23J/mxqN8jhhZJ9wKMVli6YnIedpnyK3p
	 Zlrl221xxwfc5zk1lNbcBwApB9Lgbkbu1EG1hYtF4WV3sxX4pnr+fUK0Lgfrg9ZpyMMU2
	 jcoyhvjPm0OH3HZZt5RObJ9r6TTdwtOs9eNiNWIqOcnL+4jtn/VKW8ZhDg52XNRfxmhTx
	 TTl9LarmB9fLvDpKOvqOoOVyZvvjiwbm0lIbFowfEWemMQsjpvsrIRZ8swIJj/xD997gn
	 MavSvB3vdpf0A1TyYYEWZM/iZWYoo5oxHY50PoK/C4/C8Yj20EtTsICIez9hoBjArnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305042;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yux4m3eWJBtPHdfRC8XLy9obyokKY5Ylm2cdBrWLZNk=;
	b=on0TUEKl5g5Lk5TuCCXU0S/eO/0D2XZfBb2xH1GjMJEyATrpdKMWNscDvBl/guFJgnQ8
	 1MCGzgIywjiYek/lH6lR0is8UmqyOJnaWUwZDn19iYY7TC9vGEHG2XQF0dxo7rtonV/ce
	 m4EmadagFU4c/9kTZqJZ1B9JkU+JGXgEhzzJiHN3+AWNHGEaUSvVc8gcJrO6qvlO/+Dbd
	 ML84v0vI/jU+x/GOwSkwGmR7nemA5MmS9eALLQh+YVmR1FMggcuisolxxDFSmHzpdtq0X
	 3yA0PHn9b36T00kgeJzG2MI9uvLJWNpfNI27JufHecbx2EURA54y1o2vo9W2P2+QFDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfcvU53z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38FE606A31D;
	Tue, 15 Dec 2026 03:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfcvU53z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5BB11F01564;
	Tue, 15 Dec 2026 03:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797305042;
	bh=yux4m3eWJBtPHdfRC8XLy9obyokKY5Ylm2cdBrWLZNk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KfcvU53zKaTFeRXKYkDt2/Cb6jWQ5ZUseeJI/tPdB7YsLYp5jYbEGQV7OyjcT7GOS
	 vG01s0pGqE4zWhVms+9rY1ucCabIdLwQ6sN4biBoTn3gXOk8yhJSZaD0NEn29gVAK/
	 pa/3cd+mAzD089GHBvl4z6Gb6K42sqhXOrTUkRn27+Jv+vtOkg01FXDb93kk0NndV5
	 pUpQKAJqP7wrkzKe3uPFLEPhgCDBXZSJEolC9Xz7xq1ON/pX/3hWjdL98tp9OEiKKc
	 Cw4OJeiuEg98gGC8hoicEAyGkOF6Yy9uoyHtU3Id7C1snAZEY03ogLHeaUJTO+Y8Ez
	 60LtYsljEpMqA==
Subject: Re: [PATCH net] net: usb: lan78xx: Avoid error message when device is
 forcefully disconnected
From: netdev-bot+sashiko@kernel.org
To: Tristram.Ha@microchip.com
Cc: Thangaraj.S@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 o.rempel@pengutronix.de, duoming@zju.edu.cn, UNGLinuxDriver@microchip.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 03:24:01 +0000
Message-ID: <179730504125.3136.7536265201597156516@kernel.org>
In-Reply-To: <20261211025108.12798-1-Tristram.Ha@microchip.com>
References: <20261211025108.12798-1-Tristram.Ha@microchip.com>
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

Critical: 0 · High: 1 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix does not do what its title says ("Avoid error message
  when device is forcefully disconnected").
- [Medium] lan78xx_disconnect() now sets EVENT_DEV_DISCONNECT before
  unregister_netdev() every time it runs, whether or not the USB device…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it can leak
  uninitialized kernel stack or heap memory to unprivileged userspace…

--

net: usb: lan78xx: Avoid error message when device is forcefully disconnected

This patch moves timer_shutdown_sync() and set_bit(EVENT_DEV_DISCONNECT)
in lan78xx_disconnect() so they run before unregister_netdev(). As a
result, lan78xx_stop() runs during unregister with the disconnect flag
already set, and lan78xx_read_reg() no longer prints warnings. The patch
fixes the ordering change from commit 1e7417c188d0.

> diff --git a/drivers/net/usb/lan78xx.c b/drivers/net/usb/lan78xx.c
> index f7126d802b4bc..bcf417ff14013 100644
> --- a/drivers/net/usb/lan78xx.c
> +++ b/drivers/net/usb/lan78xx.c
> @@ -4593,14 +4593,14 @@ static void lan78xx_disconnect(struct usb_interface *intf)
>  
>  	net = dev->net;
>  
> +	timer_shutdown_sync(&dev->stat_monitor);
> +	set_bit(EVENT_DEV_DISCONNECT, &dev->flags);
>  	unregister_netdev(net);

[Severity: High]
Does this actually remove the error message on a forced disconnect?

With EVENT_DEV_DISCONNECT set, lan78xx_read_reg() and lan78xx_write_reg()
return -ENODEV without printing. Their callers still log that error,
though.

On a physical unplug with the link up, the interrupt URB that would
report link down is already dead. Phylink still thinks the link is up,
so phylink_stop() calls mac_link_down() synchronously:

lan78xx_disconnect()
  unregister_netdev()
    lan78xx_stop()
      phylink_stop()
        lan78xx_mac_link_down()
          lan78xx_stop_tx_path()
            lan78xx_stop_hw()
              lan78xx_read_reg()   <- returns -ENODEV

lan78xx_mac_link_down() then does this:

	ret = lan78xx_stop_tx_path(dev);
	if (ret < 0)
		goto link_down_fail;
	...
link_down_fail:
	netdev_err(dev->net, "Failed to set MAC down with error %pe\n",
		   ERR_PTR(ret));

That netdev_err() is not rate limited. Doesn't this swap the
rate-limited warnings for a netdev_err() on every unplug?

Could callers like lan78xx_mac_link_down() treat -ENODEV as expected
after a disconnect? Another option is for the accessors to quiet only
the disconnect-type errors (-ENODEV, -EPROTO, -ESHUTDOWN) instead of
gating all I/O on the flag.

[Severity: Medium]
lan78xx_disconnect() also runs for soft unbinds, where the adapter stays
attached and powered: rmmod, a sysfs unbind or a configuration change.
Is the flag meant to be set in those cases too?

lan78xx_driver doesn't set soft_unbind, so usb_unbind_interface() only
disables the interface endpoints. Control transfers on ep0 still work:

drivers/usb/core/driver.c:usb_unbind_interface() {
    ...
	if (!driver->soft_unbind || udev->state == USB_STATE_NOTATTACHED)
		usb_disable_interface(udev, intf, false);

	driver->disconnect(intf);
    ...
}

Before this patch, lan78xx_stop()->phylink_stop() could still shut the
hardware down on a soft unbind:

- lan78xx_mac_link_down() stopped MAC TX/RX and the FCT FIFOs.
- phy_stop()->phy_suspend() powered down the PHY using MDIO writes.

Now the flag is set first, so every one of those register and MDIO
accesses returns -ENODEV before touching the bus.

After a normal rmmod, would the MAC and FIFOs stay enabled and the PHY
stay powered, with the link still up toward the partner? An rmmod with
the link up would also now print "Failed to set MAC down with error
-ENODEV" from lan78xx_mac_link_down().

Could the flag be set only when the device is really gone?
rtl_set_unplug() in r8152 does this:

	if (tp->udev->state == USB_STATE_NOTATTACHED)
		rtl_set_inaccessible(tp);

>  
>  	rtnl_lock();
>  	phylink_disconnect_phy(dev->phylink);
>  	rtnl_unlock();
>  
> -	timer_shutdown_sync(&dev->stat_monitor);
> -	set_bit(EVENT_DEV_DISCONNECT, &dev->flags);
>  	cancel_delayed_work_sync(&dev->wq);
>  
>  	phylink_destroy(dev->phylink);

[Severity: High]
This issue was not introduced by this patch, but there is a related
problem in the stats path. Can ethtool -S leak uninitialized kernel
memory to userspace?

lan78xx_read_stats() has no EVENT_DEV_DISCONNECT check, so its transfer
can fail around the disconnect window this patch touches. It can also
fail on any USB error, or because a misbehaving device sends a bad
reply.

In lan78xx_update_stats(), lan78xx_stats is an uninitialized stack
variable. It is folded into curr_stat even when the read fails:

drivers/net/usb/lan78xx.c:lan78xx_update_stats() {
    ...
	struct lan78xx_statstage lan78xx_stats;
    ...
	if (lan78xx_read_stats(dev, &lan78xx_stats) > 0)
		lan78xx_check_stat_rollover(dev, &lan78xx_stats);

	for (i = 0; i < (sizeof(lan78xx_stats) / (sizeof(u32))); i++)
		data[i] = (u64)p[i] + ((u64)count[i] * ((u64)max[i] + 1));
    ...
}

In lan78xx_read_stats(), the buffer comes from kmalloc_obj() and is not
zeroed. It is copied in full for any non-negative return, including a
short or zero-length transfer:

drivers/net/usb/lan78xx.c:lan78xx_read_stats() {
    ...
	if (likely(ret >= 0)) {
		src = (u32 *)stats;
		dst = (u32 *)data;
		for (i = 0; i < sizeof(*stats) / sizeof(u32); i++) {
    ...
}

lan78xx_get_stats() then copies curr_stat into the ETHTOOL_GSTATS
buffer, which does not need CAP_NET_ADMIN:

	memcpy(data, &dev->stats.curr_stat, sizeof(dev->stats.curr_stat));

For counters whose rollover_max is 0xFFFFFFFF, the low 32 bits of the
reported value are the raw stack or heap word.

Would it make sense to do the following?

- Zero-initialize lan78xx_stats.
- Skip the fold when the read fails.
- Treat ret != sizeof(*stats) as an error in lan78xx_read_stats().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211025108.12798-1-Tristram.Ha%40microchip.com
