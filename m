Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012097;
	b=xcSmNShbl0ZckSTDklo/YrRSUb6PCP7y68TJWzqZLvoCHiu/INWnFMhU5lMA0nffRh/k
	 uh+8dkHmkgt10/ZgRZ6V3/VKuF+HuLF/T6Kdo0A+lCI8rzkgFOXbp7rAeevrpf0Ae9eqP
	 HMXKR5Tr+VJplxtPbuvZaC+cdzSOYTXLFmzX717bDRlZhoL72rCR2KpZSfI3U3uqgRXY9
	 c8jroATARcxC3T6wQdqIpXb4WhLDkaZu8Agsl8NaG6JGI4ExR4tjXLPiANVV8l4gmDZWI
	 voPkI0lOGhHv2ebzect74UfOTQtxs/GuEjTwh/mKTjp25p7c19jekl1AItoNseEI0PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012097;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tOvFmLT9101LKtCm802xIk6wg+bjLRDLL+MFKEn4iHM=;
	b=OmxqwT6oa7xJtQiHTVyrZcpVQE9iBd2sw9ZIJh2rLC4cd9T7j+ujZ03YtAQREaR9k8e1
	 Wjm0aSvqw8Z80yejGLHHdMeKD3mZcRw1aJ0jJnVhKrLlE1JOdl+lszjUh37OKEiCxuxMr
	 hmN/gHMEd3HyJZ5rLJwAEOyArblSzDzJ3PTAzPuCR+FechUH2v4ranGbosEu3OPky/lV6
	 hN+ihLx6sTXqauWsnEKvM7pgVJ3iG+A0c7PbtohEtcjA1waCzSnJhmfOUzfzEWP8/ZVoK
	 Sb6fPAMbFvqmHiF4Ilit9vPs/Qj8cStL38OjFotQTZPg/SPzRrNOSb1OY8y5+94NRKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGTZkCLx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931B3606A68A;
	Wed, 23 Dec 2026 07:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGTZkCLx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8EEE1F000DD;
	Wed, 23 Dec 2026 07:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012097;
	bh=tOvFmLT9101LKtCm802xIk6wg+bjLRDLL+MFKEn4iHM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mGTZkCLxZXt4WEXa9VuYWm1EAGOn/9I4Iw6r7qOepioIGCyqX36l/5ci+xRvZwOUb
	 89tytHwP/j0k0etmCS2HQH+UgC0vxp+NHJu75rXTFilxmca2m0S3yitknwcgMWxwWZ
	 pROb4MEg7jUO694n570J0X/9sYoZzugx4/3dlQ1txqk7L0uLM6LTIjEy7O0Zu99OGI
	 MS82UPlceNqmw62wJshkmSGLc+4ipY1UAEQmSLSsKgQXgGOuZuxkR4XdvusUQ4qhlj
	 nEvdZGuSS15eFrINV5qukouJ3FUVj/GH8jORT4f6ulF4bsS3klD7adOY0XUlJAiIrv
	 iHZ5/Kgl0lAXQ==
Subject: Re: [PATCH net v2 10/13] net: ftgmac100: Fix rtnl_lock deadlock and
 serialize reset paths
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, joel@jms.id.au,
 andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:48:16 +0000
Message-ID: <179801209627.179043.13553039818302921128@kernel.org>
In-Reply-To: <20261219070147.2228631-11-william@wkennington.com>
References: <20261219070147.2228631-11-william@wkennington.com>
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

- [Low] On a running interface, ftgmac100_set_features() now handles a
  NETIF_F_HW_VLAN_CTAG_RX toggle (`ethtool -K <dev> rxvlan on|off`) with…
- [Low] The commit message says the old ftgmac100_reset() took
  netdev->phydev->lock "even though it never touches phydev".
- [Low] Two comments no longer match the reset model this patch
  introduces, and both are still unchanged at the end of the series.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a use-
  after-free on driver removal.

--

net: ftgmac100: Fix rtnl_lock deadlock and serialize reset paths

This patch replaces the rtnl_lock()/phydev->lock "Lock the world" scheme in
the ftgmac100 reset path with a driver mutex, priv->reset_lock. It runs
set_ringparam() and set_features() resets synchronously, adds a shared
ftgmac100_teardown() used by stop() and the open() unwind path, and uses
netif_addr_lock_bh() to serialize rx_mode, VLAN and MAC restart state
against resets.

> Historically, commit 855944ce1cc4 ("ftgmac100: Add a reset task and use
> it for link changes") made ftgmac100_reset() acquire rtnl_lock() and
> netdev->phydev->lock ("Lock the world") even though it never touches
> phydev.

[Severity: Low]
Is "never touches phydev" accurate? The reset path goes through
ftgmac100_reset_and_config_mac(), which dereferences phydev:

ftgmac100_reset_and_config_mac() {
	/* Aspeed RMII needs SCU reset to clear status */
	if (priv->is_aspeed && priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
	...
}

The old phydev->lock also serialized the reset's reads of priv->cur_speed,
cur_duplex, rx_pause and tx_pause against ftgmac100_adjust_link(). That
function writes them while phylib holds phydev->lock.

The code keeps that protection, because priv->reset_lock is taken in
ftgmac100_adjust_link() and in every __ftgmac100_reset() caller. Could the
commit message say this instead, so it is clear why the new lock is
equivalent?

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 8922dda169a25..a11839fde1b7e 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c

[ ... ]

> @@ -1200,10 +1209,12 @@ ftgmac100_set_ringparam(struct net_device *netdev,
>  	    !is_power_of_2(ering->tx_pending))
>  		return -EINVAL;
>  
> +	mutex_lock(&priv->reset_lock);
>  	priv->new_rx_q_entries = ering->rx_pending;
>  	priv->new_tx_q_entries = ering->tx_pending;
> -	if (netif_running(netdev))
> -		schedule_work(&priv->reset_task);
> +	if (priv->opened)
> +		__ftgmac100_reset(priv);
> +	mutex_unlock(&priv->reset_lock);

[Severity: Low]
This isn't a bug, but two comments look stale after this change.

In struct ftgmac100, the comment above new_rx_q_entries/new_tx_q_entries
still says:

	/* Used to signal the reset task of ring change request */

set_ringparam no longer schedules reset_task. These fields now just hold
pending sizes that ftgmac100_init_rings() picks up on the next open or
reset.

ftgmac100_remove() also still says:

	/* There's a small chance the reset task will have been re-queued,
	 * during stop, make sure it's gone before we free the structure.
	 */

Now ftgmac100_stop()->ftgmac100_teardown() clears priv->opened, frees the
IRQ and calls cancel_work_sync(&priv->reset_task). That makes the cancel in
remove() a redundant safety net only.

Could both comments be updated? Neither one changes later in the series.

[ ... ]

> @@ -1688,40 +1744,15 @@ static int ftgmac100_stop(struct net_device *netdev)
>  {
>  	struct ftgmac100 *priv = netdev_priv(netdev);
>  

[ ... ]

>  	if (netdev->phydev)
>  		phy_stop(netdev->phydev);
> -	if (priv->use_ncsi) {
> +
> +	ftgmac100_teardown(priv);
> +
> +	if (!netdev->phydev || priv->use_ncsi)
>  		netif_carrier_off(netdev);
> +	if (priv->use_ncsi)
>  		ncsi_stop_dev(priv->ndev);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. Can
ncsi_stop_dev() here run on a freed ncsi_dev during driver removal?

ftgmac100_remove() unregisters NC-SI before it unregisters the netdev:

ftgmac100_remove() {
	...
	if (priv->ndev)
		ncsi_unregister_dev(priv->ndev);
	unregister_netdev(netdev);
	...
}

ncsi_unregister_dev() ends with kfree(ndp). That frees the struct ncsi_dev
that priv->ndev points to, and priv->ndev is not cleared.

Suppose the NC-SI interface is still up, which is normal on a BMC. Then a
sysfs unbind or rmmod runs this sequence:

ftgmac100_remove()
  ncsi_unregister_dev()            /* kfree(ndp) */
  unregister_netdev()
    ftgmac100_stop()
      ncsi_stop_dev(priv->ndev)
        ncsi_report_link(ndp, true)
          nd->state = ncsi_dev_state_functional;
          nd->link_up = 0;
          nd->handler(nd);

This writes to freed memory and calls through a function pointer loaded
from freed memory.

This patch already reworks the stop/teardown ordering for NC-SI. Could
ftgmac100_remove() call unregister_netdev() before ncsi_unregister_dev()?
Clearing priv->ndev so that ncsi_stop_dev() is skipped would also work.
The ordering is unchanged at the end of the series.

[ ... ]

> @@ -1740,19 +1771,17 @@ static int ftgmac100_set_features(struct net_device *netdev,
>  	struct ftgmac100 *priv = netdev_priv(netdev);
>  	netdev_features_t changed = netdev->features ^ features;
>  
> -	if (!netif_running(netdev))
> -		return 0;
> -
> -	/* Update the vlan filtering bit */
>  	if (changed & NETIF_F_HW_VLAN_CTAG_RX) {
> -		u32 maccr;
> -
> -		maccr = ioread32(priv->base + FTGMAC100_OFFSET_MACCR);
> -		if (priv->netdev->features & NETIF_F_HW_VLAN_CTAG_RX)
> -			maccr |= FTGMAC100_MACCR_RM_VLAN;
> -		else
> -			maccr &= ~FTGMAC100_MACCR_RM_VLAN;
> -		iowrite32(maccr, priv->base + FTGMAC100_OFFSET_MACCR);
> +		mutex_lock(&priv->reset_lock);
> +		priv->new_rx_vlan = !!(features & NETIF_F_HW_VLAN_CTAG_RX);
> +		if (priv->opened) {
> +			__ftgmac100_reset(priv);

[Severity: Low]
Does an rxvlan toggle need a full __ftgmac100_reset()? Before this patch,
"ethtool -K <dev> rxvlan on|off" was a single read-modify-write of the
MACCR RM_VLAN bit.

Now, whenever priv->opened is set, even with no link, it:

- quiesces IRQ, NAPI and TX
- stops the MAC and runs two MACCR SW_RST cycles
- frees all RX/TX buffers and rebuilds the rings

Any frames in flight are dropped.

On Aspeed RMII it also pulses the SCU reset line:

ftgmac100_reset_and_config_mac() {
	...
		err = reset_control_assert(priv->rst);
		...
		usleep_range(10000, 20000);
		err = reset_control_deassert(priv->rst);
	...
}

NC-SI configurations always take this path, because ftgmac100_probe_ncsi()
attaches the fixed PHY with PHY_INTERFACE_MODE_RMII. The NC-SI sideband to
the host NIC is down for the length of the pulse, so responses or AENs
that arrive in that window can be lost.

Fixing the stale features read seems to need only the features argument,
plus quiescing RX around a MACCR update through ftgmac100_start_hw() with
the new priv->rx_vlan.

The commit body only says these paths now run "synchronously under
rtnl_lock() + priv->reset_lock". The fact that a feature toggle now resets
the whole MAC is mentioned only in the v2 changelog below the "---", which
is dropped when the patch is applied.

The later commit "net: ftgmac100: Guard optional SCU reset and handle reset
failure safely" skips the SCU pulse only when priv->rst is NULL or an
embedded mii_bus exists (AST2400/2500). AST2600 RMII/NC-SI with a reset
line still pulses it, and every variant still does the full ring/MAC
re-init.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219070147.2228631-1-william%40wkennington.com
