Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=ZciyDCtZXJ0ciVSoSJig9vz9K7Hv4wH655qrXxptfcjav6jVRtX5JmSBO0OAddsVCK4Z
	 wAYAlls+V3xbI9mSwwRRlHgY84GrklksmoWU8AeGsVbU10SJdeEX08by+1ydc5iNaW1wa
	 HYqDNm+9tYUF/ksaa4Dl/zoHm6XUU3ET680NASkSwtQF/+4myVc+eDClSF5pWMp4zVQM6
	 qED5dyYi5mj7WDyCrgzo4CMxcOdxShMjpwFp3j8WG1nkYyryJvlD1JUk08Sk31FrC7uBF
	 2DIsC5klUzNrb437/hwlD96RXpLvIW1TEnPjy6o69bfu49WpV1xPOY9bUH1XQfbIU5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=s++1u0Tw8ZWxmOY39g9qyQDRLypsUhzlvgY328C8yXQ=;
	b=K9weKZftX/Ev3d0rcYhfYf/D+DULKIQgsuYRBJcvbT78uCnhck/V0z19xWZoP0aVjjck
	 4CJ4Y723WsqaCcP8LH6Q6SvcLLyxR7cv8oMPul67jfunymEWnZnsPtSX+bo5CDsnWn6eY
	 pgqAX9wEYDf8+rJpxpHNizurXThiz3Mk/P1s+ykLdruQAYM7XO2VT/6MK3RzQq2oHSpk4
	 Gha+1r+V8EJehY2axKK8tOagMkcHSZ/RCjr0rLMCerKY/y66tYVnB4ww0FrWFuOnTbKFa
	 FpfF8fUIaP+ei8GkscIC5M3PciWcBYvfDJ+NA1gQZ5ecvoKBXv+yj8IAMcE29O0CSQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bV5d7gGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBA760A6F5A;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bV5d7gGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE5741F01D5D;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239274;
	bh=s++1u0Tw8ZWxmOY39g9qyQDRLypsUhzlvgY328C8yXQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bV5d7gGE2PT9CjFM9hLy2FHLHJqZV6wbkp7UlbVBJmWWwAhw4qUh7E75V/tEF4I0k
	 zy7zublo7Y/65La9vbenPDAmjFguuaYmWxXsHoLwssyk+i0/HYEOSfU0KgCjGxzkV/
	 PQMow+0dA58EO6Q92PApdXD3HeqfXFb8AXAr8L/JVkMNZ1kv9iHk0vfiIm/uFh/cdK
	 bs43dfCOZ5FTUqvBcYL2w4JTGNPwXhsKOkKoYlx7Kpx/xbYEgF+jqwGDKLeefiHDBf
	 rsvQx2lEQkZ/Wrdi93YDNsdtkmsq8XVA4YMzY0tBLshLUw/+B4WnCjbyqmQDHjaEYj
	 jheCsjPDcvkHA==
Date: Mon, 14 Dec 2026 10:07:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Paolo Abeni <pabeni@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH net] net: enc28j60: cancel work queues before freeing the
 netdev
Message-ID: <20261214-adventurous-loris-of-forgiveness-ff7ca9@quoll>
References: <20261212093123.2754510-1-haojiang@stu.pku.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212093123.2754510-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:31:23 +0800, Hao Jiang wrote:
> enc28j60_remove() frees the net device while the driver's own work items can
> still be pending or running.  It calls unregister_netdev(), free_irq() and
> then free_netdev() (enc28j60.c:1603-1605), and free_netdev() releases the
> netdev private area that holds struct enc28j60_net.  Three works are queued
> from paths that are not synchronised against removal: priv->tx_work from
> enc28j60_send_packet() (:1298, the ndo_start_xmit path), whose handler reads
> priv->tx_skb, priv->msg_enable and priv->netdev through enc28j60_hw_tx();
> priv->restart_work from enc28j60_tx_timeout() (:1321), whose handler
> dereferences priv->netdev and re-opens the device; and priv->setrx_work from
> enc28j60_set_multicast_list() (:1402, the ndo_set_rx_mode path), whose
> handler reads priv->rxfilter, priv->spi and priv->msg_enable and then writes
> the receive filter registers.  A transmit, a tx timeout or a multicast filter
> update that is still pending when the SPI device is unbound therefore runs
> after free_netdev() and reads freed memory.
> 
> Found by a static analysis of device removal ordering in network drivers,
> and validated by reproducing it in QEMU on 7.4.0-rc6 with the unmodified
> driver bound to a fake SPI controller.  The same KASAN report still
> reproduces on origin/master (07aa4b02beee), and enc28j60.c is unchanged
> between 7.4-rc6 and that commit.
> 
> Fix this by cancelling all three works with cancel_work_sync() after
> free_irq() and before free_netdev().  The cancels sit in the removal window
> where priv is still valid, so they only wait for a handler that is already
> running; unregister_netdev() has taken the device out of the transmit path,
> deactivated the tx watchdog and removed it from the ndo_set_rx_mode path, and
> free_irq() is ahead of the cancels, so nothing can queue any of the works
> again afterwards.  No lock is added and the change is three lines.
> 
> Fixes: 3ec9c11da033 ("add driver for enc28j60 ethernet chip")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4.0-rc6 (x86_64, CONFIG_KASAN=y) with a fake SPI
> controller standing in for the ENC28J60 chip; no real hardware was
> available and the driver itself was not modified in either case.  Without
> the patch, 3 out of 3 runs report the KASAN report below; with the patch,
> 3 out of 3 runs report no KASAN report and the unbind completes normally.
> No kernel selftest covers this driver, so the fix was tested against the
> reproducer only.  A reproducer is available privately on request.
> 
> [    8.515411] ==================================================================
> [    8.515418] BUG: KASAN: slab-use-after-free in enc28j60_tx_work_handler+0x22b/0x4e0 [enc28j60]
> [    8.515449] Read of size 4 at addr ffff88800c0e8f88 by task kworker/1:0/27
> [    8.515582] Workqueue: events enc28j60_tx_work_handler [enc28j60]
> [    8.515631] Call Trace:
> [    8.515640]  <TASK>
> [    8.515814]  enc28j60_tx_work_handler+0x22b/0x4e0 [enc28j60]
> [    8.515841]  process_one_work+0x5a2/0xcf0
> [    8.515944]  worker_thread+0x30a/0x5a0
>  ...
> [    8.516121] Allocated by task 80:
> [    8.516179]  alloc_netdev_mqs+0x78/0x8b0
> [    8.516192]  enc28j60_probe+0x87/0x550 [enc28j60]
>  ...
> [    8.516509]  kfree+0x31f/0x500
> [    8.516521]  device_release+0x70/0x100
> [    8.516535]  kobject_put+0xad/0x120
> [    8.516548]  device_release_driver_internal+0x21b/0x2e0
> 
> [    8.516656] Last potentially related work creation:
> [    8.516712]  queue_work_on+0x77/0x80
> [    8.516722]  enc28j60_send_packet+0x93/0xa0 [enc28j60]
> 
>  drivers/net/ethernet/microchip/enc28j60.c | 3 +++
>  1 file changed, 3 insertions(+)

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




