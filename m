Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798358794;
	b=XZ6FH9J4JumGYn+6LcXKLHjg/+lVZ9bh+mDxDHuR4IT19lDhLxaGGU2ku1fsVgw7rA3u
	 21/nCPWJom9/wJcwwQOmzAjk8fyM8Rwlr1jxtbV/kZGn7cBXTA0Zico14HSAmrK8lR1rk
	 kUsCclU8JIOdauQL2NbVTzfA8O7dMu20ACgMJtO0ojIut6C4GoKOoouuNpCWYZ92WwcEM
	 ulaAPZZuM9Sycz2dqK0WE+YOA1PFVvn0fkhM7bm6JshTulTu8c8imw366gGkIn/chghyr
	 OxBvH8NqSLzzclK3Qvrvw11+/Sdh/Dqhmpff0VWKMcUtDPrJKVxQ1xTULEw6cf3gMzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798358794;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Z0L0xFXsU2VuKkDYWvs/bW2PepSYmPPAMyAMI0xeyaU=;
	b=eECOqMJkqiS8DEMtliLWqwqEvo9fG1V/bomdbsIlqYu79qdbr5HtoCZc2JvKWhNzEexo
	 Q+hYykHFu07CzTHT2WYMFhdRfhRCfKl2j6F2T8naAWUDBrq5RvPs1/Vv/417EoEFtRKEK
	 yDFunbn2Y2pGAiXPTPn9yACLsxNMdbtxoKxrkyxu57MUlbakF0HI0spLcJ4m/L1zA53kM
	 1OS2+CotUzujaoyRB841aNesMxZXcN6aPq79f5Hl8dZSNpJFiznWtLnWvLDujsr68AymH
	 44EbdtJCsxkznMURNDetH3RsH8OYubDP1l2ueMeYlSWHKsgxoOnlLUFIALhumw97KfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOGU8nBA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A41F606A31A;
	Sun, 27 Dec 2026 08:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOGU8nBA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628641F000DA;
	Sun, 27 Dec 2026 08:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798358794;
	bh=Z0L0xFXsU2VuKkDYWvs/bW2PepSYmPPAMyAMI0xeyaU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oOGU8nBAG3ygqnN3TRXw11mORNwYC/+dLkaRNrtOmQaplEpTK+/fc94BWlLFqcGP2
	 cnj33iQSutgxSno4w6W83py3VlofyWGfE7oSk8GEHdhNQpUI/6O6RiSQOvXDKWTgaH
	 pZkquZ8nRjF14ggxZbF2jmjTNoBSI8LiE609I9DQIDoVKGlLrGXvW1SGTrKjYsPzPf
	 Yt4QwldhqZghFdpkO270yeT4h/U7j0ZwBnQ+F2gD+YZ/kFWtShnDPDlptr1/X3gQUA
	 K4uNK+vY3IL/wkgnJN5tf3vcdOukkaO5hl6LrmUQiWLLlknc0MKq7BBnAKYLWxF+mJ
	 D33Vs70HXgQpw==
Subject: Re: [PATCH net] net: systemport: Stop RDMA and UniMAC before freeing
 RX ring on resume
From: netdev-bot+sashiko@kernel.org
To: alexguo1023@gmail.com
Cc: florian.fainelli@broadcom.com, bcm-kernel-feedback-list@broadcom.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, f.fainelli@gmail.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 08:06:32 +0000
Message-ID: <179835879292.179043.8031360771899915888@kernel.org>
In-Reply-To: <179801227981.3131752.13658350696527818514@gmail.com>
References: <179801227981.3131752.13658350696527818514@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 2 (2) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new out_disable_rdma path in bcm_sysport_resume()
  (drivers/net/ethernet/broadcom/bcmsysport.c) calls…
- [Medium] In bcm_sysport_resume()
  (drivers/net/ethernet/broadcom/bcmsysport.c), a timeout from…
- [Medium] When tdma_enable_set(priv, 1) times out in
  bcm_sysport_resume() (drivers/net/ethernet/broadcom/bcmsysport.c),…
- [Low] The commit message says the new bcm_sysport_resume() error path
  disables UniMAC RX/TX and RDMA 'in the same order as…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but after any
  bcm_sysport_resume() failure, including the TDMA timeout path modified…
- [Medium] This problem wasn't introduced by this patch, but
  bcm_sysport_open() in drivers/net/ethernet/broadcom/bcmsysport.c has…
- [Medium] This problem wasn't introduced by this patch, but wol_clk is
  enabled and disabled under different conditions in…

--

net: systemport: Stop RDMA and UniMAC before freeing RX ring on resume

This commit adds an out_disable_rdma label to bcm_sysport_resume(). When
enabling TDMA times out, the UniMAC RX/TX and RDMA are now disabled before
the RX and TX rings are freed.

> Disable the UniMAC RX/TX and RDMA before freeing the rings on this error
> path, in the same order as bcm_sysport_suspend().

[Severity: Low]
This isn't a bug, but is the ordering statement accurate?

In drivers/net/ethernet/broadcom/bcmsysport.c, bcm_sysport_suspend() does:

	umac_enable_set(priv, CMD_RX_EN, 0);
	ret = rdma_enable_set(priv, 0);
	...
	ret = tdma_enable_set(priv, 0);
	...
	/* Wait for a packet boundary */
	usleep_range(2000, 3000);

	umac_enable_set(priv, CMD_TX_EN, 0);

The new path in bcm_sysport_resume() disables UniMAC RX and TX together
before RDMA, and has no TDMA disable step.

Could the wording be corrected, or the sequence changed to match suspend?

> diff --git a/drivers/net/ethernet/broadcom/bcmsysport.c b/drivers/net/ethernet/broadcom/bcmsysport.c
> index 0902dd0dd94bc..4b55406c8e09b 100644
> --- a/drivers/net/ethernet/broadcom/bcmsysport.c
> +++ b/drivers/net/ethernet/broadcom/bcmsysport.c
> @@ -2863,7 +2863,7 @@ static int __maybe_unused bcm_sysport_resume(struct device *d)
>  	ret = tdma_enable_set(priv, 1);
>  	if (ret) {
>  		netdev_err(dev, "TDMA timeout!\n");
> -		goto out_free_rx_ring;
> +		goto out_disable_rdma;

[Severity: Medium]
This isn't a bug introduced by this patch, but does bcm_sysport_open() in
drivers/net/ethernet/broadcom/bcmsysport.c need the same fix?

If tdma_enable_set(priv, 1) times out there after rdma_enable_set(priv, 1)
has succeeded, the unwind is:

out_clear_rx_int:
	intrl2_0_mask_set(priv, INTRL2_0_RDMA_MBDONE | INTRL2_0_TX_RING_FULL);
out_free_rx_ring:
	bcm_sysport_fini_rx_ring(priv);

This only masks interrupts, so the RX buffers are unmapped and freed while
RDMA is still enabled.

UniMAC RX has not been turned on yet at that point in open, so new frames
should not be arriving, but the "Caller should ensure RDMA is disabled"
requirement in bcm_sysport_fini_rx_ring() is still not met.

TDMA_EN also stays set in TDMA_CONTROL when the clock is released. On a
later open, bcm_sysport_init_tx_ring() updates TDMA_CONTROL with a
read-modify-write. Would that preserve the stale TDMA_EN while the TX rings
are being reprogrammed?

>  	}
>  
>  	phy_resume(dev->phydev);
> @@ -2874,6 +2874,9 @@ static int __maybe_unused bcm_sysport_resume(struct device *d)
>  
>  	return 0;
>  
> +out_disable_rdma:
> +	umac_enable_set(priv, CMD_RX_EN | CMD_TX_EN, 0);

[Severity: Medium]
Should this unwind in bcm_sysport_resume()
(drivers/net/ethernet/broadcom/bcmsysport.c) also call
tdma_enable_set(priv, 0) before UniMAC TX is disabled?

tdma_enable_set(priv, 1) writes TDMA_EN before polling and does not clear it
when it returns -ETIMEDOUT:

	tdma_writel(priv, reg, TDMA_CONTROL);

	/* Poll for TMDA disabling completion */
	do {
		...
	} while (timeout-- > 0);

The path then calls bcm_sysport_fini_tx_ring() for every queue and releases
the clock with TDMA_EN still set.

If the engine comes up after the poll window, the TX rings would be torn down
with TDMA running, while bcm_sysport_fini_tx_ring() says "Caller should stop
the TDMA engine".

> +	rdma_enable_set(priv, 0);

[Severity: High]
What happens if this rdma_enable_set(priv, 0) call in bcm_sysport_resume()
(drivers/net/ethernet/broadcom/bcmsysport.c) times out?

The return value is ignored. If RDMA_STATUS never reports RDMA_DISABLED
within the poll window, the helper returns -ETIMEDOUT and the code still
falls through to bcm_sysport_fini_rx_ring().

That function only warns, then unmaps and frees every RX buffer:

	reg = rdma_readl(priv, RDMA_STATUS);
	if (!(reg & RDMA_DISABLED))
		netdev_warn(priv->netdev, "RDMA not stopped!\n");

Can the RX DMA engine still write into the freed skbs in that case?

bcm_sysport_suspend() and bcm_sysport_stop() both check this result and
return without freeing the rings, for example in bcm_sysport_suspend():

	ret = rdma_enable_set(priv, 0);
	if (ret) {
		netdev_err(dev, "RDMA timeout!\n");
		return ret;
	}

Could this path skip bcm_sysport_fini_rx_ring() when RDMA does not stop?

>  out_free_rx_ring:

[Severity: Medium]
Should the earlier RDMA enable failure in bcm_sysport_resume()
(drivers/net/ethernet/broadcom/bcmsysport.c) also go through an RDMA disable
step? It still jumps to this label, below the new shutdown code:

	ret = rdma_enable_set(priv, 1);
	if (ret) {
		netdev_err(dev, "failed to enable RDMA\n");
		goto out_free_rx_ring;
	}

rdma_enable_set() writes RDMA_EN before polling and does not roll it back on
-ETIMEDOUT, so the RX buffers are unmapped and freed with the engine still
commanded on.

If the engine starts after the poll window and before the clock is released,
and there is data in the RX path, can it write into freed memory?

UniMAC RX is off at this point, but bcm_sysport_suspend() skips the RX flush
when priv->wolopts is set, so leftover frames may be possible after
Wake-on-LAN.

>  	bcm_sysport_fini_rx_ring(priv);
>  out_free_tx_rings:

[Severity: High]
This is a pre-existing issue, not introduced by this patch, but can a failed
bcm_sysport_resume() (drivers/net/ethernet/broadcom/bcmsysport.c) lead to a
permanent hang on the next ifdown, driver unbind or suspend?

After any resume failure, including the TDMA timeout handled here,
netif_running() is still true, but priv->napi was disabled in suspend and is
only re-enabled by bcm_sysport_netif_start() on success:

bcm_sysport_suspend()
  bcm_sysport_netif_stop()
    napi_disable(&priv->napi)

bcm_sysport_resume()
  fails, bcm_sysport_netif_start() is not reached

ifdown, unbind or the next suspend
  bcm_sysport_netif_stop()
    napi_disable(&priv->napi)

The second napi_disable() waits in napi_disable_locked() (net/core/dev.c)
with no timeout:

	while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {
		usleep_range(20, 200);
		val = READ_ONCE(n->state);
	}

Both bits are still set from the first disable, so would this loop ever
finish? On ifdown or unbind, RTNL is held while it waits.

If the hang were avoided, bcm_sysport_stop() would then access registers with
the clock off and call clk_disable_unprepare(priv->clk) a second time.

[Severity: Medium]
This is also a pre-existing issue, not introduced by this patch, but can
priv->wol_clk become unbalanced between bcm_sysport_suspend() and
bcm_sysport_resume() in drivers/net/ethernet/broadcom/bcmsysport.c?

bcm_sysport_suspend() enables it under two conditions:

	if (device_may_wakeup(d) && priv->wolopts) {
		clk_prepare_enable(priv->wol_clk);

while bcm_sysport_resume() only checks one:

	if (priv->wolopts)
		clk_disable_unprepare(priv->wol_clk);

If WoL is configured through ethtool and wakeup is then disabled through the
device's power/wakeup sysfs attribute, wakeup_store() clears the device wakeup
setting but leaves priv->wolopts set.

Would resume then call clk_disable_unprepare(priv->wol_clk) without a
matching enable?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179801227981.3131752.13658350696527818514%40gmail.com
