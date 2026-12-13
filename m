Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155251;
	b=MqwwBAWM7/9ZRc0yvgbHZf3x2soyeiERPzjbbSiKcJGuxAfNGpI9Y93FV5LyoBCrjmRh
	 EtVtzYq/uTvyPtqF4aJ8yHBnc5ad95uv4TgVEuzYRF9TLn6KbkhRzwn+dkxo/cxaAr/GF
	 gzIG5Bbymclaeg7XSm9jz+wHzlD3napfvTX+PkKijNsAoNwN1L+ysYNTMQQfEDRoMF3th
	 xzkDkAM01FeIIZrCtQ8bztfKrb3u2Dus/02XVoMMdfDs5qo1t7VHydCcgpEmCWsUb/QTO
	 mgAYozbNicrQI9m85IqKt9mabbR0ZAOi5Jfcb98s6S2osochcuzNX/nkcEWcE5hIltA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155251;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SPOm4HC8TfXqSr/r0bTChPkpz+DPXFL8KjDKC86yiI4=;
	b=jT0EBAkdqezw+VRzd+66V59hHHmiXgBEvF2w2J6EmX4dxpQ5hxjDUsWqWQjz1iip2NUD
	 2XbG5iE/Yt3YbnTs07gM/wDir1Xsa1MpChJsO4PGIEZ6oo9XcAfFTglNpfiIyZmt+Rv0J
	 jPG26CZF4CG2+v5siRT8e2sdv0nHL8LAZGii74zfOW0gtGpkfL3ksGUy7WY0d/dJUTm4x
	 /eyaMaK2cmFqfKoPIIB9Ulv5CRAOBqsFAO9TxxLUFjDcdfNDoHBTOJrS/bznYg0WDCPLd
	 RngKgA0cz3lxu11PuI3zIroXpBKIB7gKLIxQe3u42Gz9JtM+kkF0kzjtpbXhXwAGzGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYpAFJMN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADF9606A31D;
	Sun, 13 Dec 2026 09:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYpAFJMN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DC741F00936;
	Sun, 13 Dec 2026 09:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797155251;
	bh=SPOm4HC8TfXqSr/r0bTChPkpz+DPXFL8KjDKC86yiI4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WYpAFJMNMbUTLY+9m4S0K994UoMdwrh+1iaH7kUC3O2pT5GAyeKTuF+8+xESBIA6O
	 /dDuI0EyiSPH/8vKiVmhtnBum8un4RGCHT/xAU1DD5zSmgqH6eyRE0RDZfSYxRcU9h
	 TdfbZT2gD1XJwz2K54p//t0uBnDZn7Mpzp5aJ8vOQZILF1g1SnIuyuH8jCVoJ5iNp/
	 sNPtwm5k9xM+civt5x4VPdCo/TSZvHWiJjbb5IIMPrJC7XSUJg332sqXJ1FvkA3Itj
	 0fNT4phzZlc+DPImeJx2X1509EHUTyrw7+Rgtpr920+cf3AKnU6bqd5ipRS9Wpb9T2
	 fIYxhdSoRz82w==
Subject: Re: [PATCH net-next 4/5] bnge: split bnge_open_core() into phases
From: netdev-bot+sashiko@kernel.org
To: vikas.gupta@broadcom.com
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
Date: Sun, 13 Dec 2026 09:47:30 +0000
Message-ID: <179715525004.3136.8399850572785308758@kernel.org>
In-Reply-To: <20261212085541.500764-5-vikas.gupta@broadcom.com>
References: <20261212085541.500764-5-vikas.gupta@broadcom.com>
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

- [Medium] The new phy_retry guard in bnge_sp_task()
  (drivers/net/ethernet/broadcom/bnge/bnge_netdev.c) drops the…

--

bnge: split bnge_open_core() into phases

This splits bnge_open_core() into bnge_nq0_suspend()/bnge_nq0_resume(),
bnge_apply_hw_settings() (the renamed bnge_init_chip()),
bnge_enable_interface() and bnge_open_hw(). bnge_nq0_suspend() now clears
only the stats and PHY retry sp_event bits, and the remaining link events
are replayed after open. bnge_sp_task() no longer rewrites eth_link_info
while a PHY retry is pending.

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
> index 9845b294a53b7..06bd384e46160 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
> @@ -432,7 +432,9 @@ static void bnge_sp_task(struct work_struct *work)
>  			netdev_err(bn->netdev, "SP task cannot update link (rc: %d)\n",
>  				   rc);
>  
> -		if (speed_chng || cfg_chng)
> +		/* Keep the requested settings until the PHY retry completes. */
> +		if ((speed_chng || cfg_chng) &&
> +		    !READ_ONCE(bd->link_info.phy_retry))
>  			bnge_init_ethtool_link_settings(bn);
>  	}

[Severity: Medium]
The comment says the settings are kept until the retry completes. Does
the skipped refresh ever run once phy_retry goes false?

Earlier in bnge_sp_task(), the event bits have already been consumed
before phy_retry is checked:

    speed_chng = test_and_clear_bit(BNGE_LINK_SPEED_CHNG_SP_EVENT,
                                    &bn->sp_event);
    cfg_chng = test_and_clear_bit(BNGE_LINK_CFG_CHANGE_SP_EVENT,
                                  &bn->sp_event);

If phy_retry is true at this point, bnge_init_ethtool_link_settings() is
skipped. Nothing records that it was skipped.

The retry window ends in one of two places. The first is on expiry in
bnge_timer():

    if (time_after(jiffies, READ_ONCE(bd->link_info.phy_retry_expires))) {
        WRITE_ONCE(bd->link_info.phy_retry, false);
        netdev_warn(bn->netdev, "failed to update PHY settings after maximum retries.\n");

The second is on a successful retry in the BNGE_UPDATE_PHY_SP_EVENT
branch of bnge_sp_task(). Neither path re-syncs eth_link_info or sets
the consumed link event bits again.

Here is the sequence. The open-time bnge_update_phy_setting() in
bnge_enable_interface() fails, which sets phy_retry and
phy_retry_expires = jiffies + 5 * HZ. Then a LINK_SPEED_CHANGE,
PORT_PHY_CFG_CHANGE or LINK_SPEED_CFG_CHANGE event is either replayed
by the new __bnge_queue_sp_work() call at the end of
bnge_enable_interface() or arrives inside the window.

In that case, eth_link_info never picks up the firmware-side change. If
the retry then expires, eth_link_info keeps the requested settings that
were never applied, until some later firmware event arrives.

That would leave ethtool reporting stale autoneg, advertising, speed,
duplex and flow-control values. The next PHY_CFG would also push those
stale values. Before this patch, every such event re-synced
eth_link_info.

Could the deferred refresh be kept until the window closes? One option
is to leave the event bits set, or set them again, while phy_retry is
pending. Another is to call bnge_init_ethtool_link_settings() from the
paths that clear phy_retry.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212085541.500764-1-vikas.gupta%40broadcom.com
