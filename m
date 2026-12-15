Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305987;
	b=exgI8FSAUu8VEMMdioJG0zkU37Hg3EgwtegkWmbJ11FnqtVDlSBIsirRQeanv54N8PGU
	 GfewQB/Cqtzt905WzdB2WCoAxRL/mxn9kVbS/pTcYSHaU3e1UmZGXRJFUOnPCInNEXc8e
	 lqd2EXqNmurzxLZWrkFx5dg268f3mXU7f3jQ7+RdCUaX+4Q0H6hNF5+f0F2HYfgBBoKav
	 /6zJqgjVkEtthqemfx5WD5C3l/+zgRRjeHy21YJh6A3fRwPv/Tph+2k2rJ3g0cFrLfiiE
	 ErBPnJC0cVGEjgMOsAsya+tzMyKBl/Y2BUlNuuN5p+ba7n0SmC3qCZNam/6RWd5iEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305987;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CAnsmdWZ1ZqveevxGQbLY9qJHB3T4gS2S3J06WHx8WY=;
	b=qtP6UxJd5aX9SnKcaqGp9VTBpA4AqOBYu3C3rmlEeGLCS0rXvtDxAWAtZJLlrCxC53Jn
	 XdjNTLYOGRDkR40+RzeiIen3yxFKKKMOSt08k3oMiSC1fzUufwMTOcO/QTanYV/f06HUe
	 sZzIdycJKli3LYZ7V6SWm8Cq65Nidgn2oNexUFRRahUL4kAl7L3sIJezWwB2pND+uASH7
	 qZSVsqwvEz6YFLTws9McIgc2dEvJyrLZJegEaffggT9qsajsJE89Osx82esjLdgVQoAZI
	 1qzAvML6toZv61/FzzAdF7I46OTddxR6bUXzHLhpmJNohhDiDFtnyqz5fLZ7Oz3ds/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9JB8NAe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED223606A31D;
	Tue, 15 Dec 2026 03:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9JB8NAe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4DCD1F00936;
	Tue, 15 Dec 2026 03:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797305986;
	bh=CAnsmdWZ1ZqveevxGQbLY9qJHB3T4gS2S3J06WHx8WY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=k9JB8NAeHCbSE0wLsDigK2GV5+R2tcKs8kF03sERzvKgnKdJzqgE/9rWZsqFgzfgN
	 2QQWrdz5rHs/jUDQT0cULoJeUBKLXLblp8qJ34UuMpqa0dzyHIrjitBsoyMw0ILkoT
	 vAOxthoWXyO5AzxQHIJTnEEQ94TfH1DHugK/Ws1Tg7G6ANIejMFdieHvFxdRRNy+cH
	 rCKcS6i+YVfpDyjE6V3kuFPMwD/2UJiqjGukWVQyRQdz7ryHw5mr6k2zMCBzkwGNey
	 VY+k4Ym76BnYB16VYxSf/Km9xWMu4kBimt0s48F8CmSLlNwibTMtti3N+1DtrVspxL
	 ZLznCkSpjj+OQ==
Subject: Re: [PATCH net] net: usb: lan78xx: Skip VLAN table programming when
 fixed link is used
From: netdev-bot+sashiko@kernel.org
To: Tristram.Ha@microchip.com
Cc: Thangaraj.S@microchip.com, nb@tipi-net.de, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 o.rempel@pengutronix.de, UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 03:39:45 +0000
Message-ID: <179730598531.3136.10089302359093036309@kernel.org>
In-Reply-To: <20261211025146.12851-1-Tristram.Ha@microchip.com>
References: <20261211025146.12851-1-Tristram.Ha@microchip.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Fixed-link LAN7801 devices can lose VLAN-tagged RX traffic
  after a USB reset-resume.
- [Low] The commit message does not name a concrete user-visible failure,
  even though the patch carries a Fixes: tag against 5c12248673c7, a…
- [Low] The new comment in lan78xx_mac_link_up() gives a justification
  the code does not enforce.
- [Low] net: usb: lan78xx: redundant fixed_link field duplicates phylink
  mode

Pre-existing issues:
- [Low] The kernel-doc for lan78xx_set_fixed_link() says 'Return: pointer
  to the registered fixed PHY, or ERR_PTR() on error.' The function is…

--

net: usb: lan78xx: Skip VLAN table programming when fixed link is used

When a LAN7801 has no PHY and runs with a fixed link, this commit stops
lan78xx_mac_link_up() from reprogramming the VLAN and multicast hash
tables. It adds a fixed_link flag to struct lan78xx_net, which
lan78xx_set_fixed_link() sets. The aim is to avoid up to 400 ms of
dataport writes when the device acts as a switch conduit.

> net: usb: lan78xx: Skip VLAN table programming when fixed link is used
>
> The driver needs to program the VLAN and multicast hash tables everytime
> the link is up after a link change.  However doing that takes a long time
> like up to 400 ms and will impact other driver operation when the device
> is connected to a switch and just acts as a conduit.  As that setup does
> not involve a PHY these programmings can be skipped.

[Severity: Low]
Could the commit message say which driver operation is affected by the
400 ms of programming, and how it fails? For example: timeouts, dropped
frames, or a switch probe failure.

This carries a Fixes: tag against 5c12248673c7, which was a reported and
tested correctness fix. Without a concrete failure, it is hard for
reviewers and stable backporters to weigh the gain against bringing back
the VLAN traffic loss.

The subject only mentions the VLAN table. lan78xx_mac_link_up() also skips
lan78xx_write_mchash_table(). Should the subject mention both tables?

The reasoning here and in the new code comment is hedged: "likely does
not happen", "Even if it exists", "not likely those functions are used".

Is it accurate that the VHF clear does not happen without a PHY? The Lite
Reset path described below does not involve a PHY.

> diff --git a/drivers/net/usb/lan78xx.c b/drivers/net/usb/lan78xx.c
> index f7126d802b4bc..39a8c8d9f8b43 100644
> --- a/drivers/net/usb/lan78xx.c
> +++ b/drivers/net/usb/lan78xx.c

[ ... ]

> @@ -2547,6 +2548,16 @@ static void lan78xx_mac_link_up(struct phylink_config *config,
>  	if (ret < 0)
>  		goto link_up_fail;
>  
> +	/* Programming the VLAN table and hash table will take up to 400 ms.
> +	 * This can affect other driver operation when this device is
> +	 * connected to a switch and just acts as a conduit.  As a PHY is not
> +	 * used the hardware problem fixed by below code likely does not
> +	 * happen.  Even if it exists it is not likely those functions are
> +	 * used as the device will be put in promiscuous mode.
> +	 */
> +	if (dev->fixed_link)
> +		goto done;

[Severity: Medium]
With this change, can fixed-link LAN7801 devices lose VLAN-tagged RX
traffic after a USB reset-resume?

For the VLAN half of the VHF, the lan78xx_write_vlan_table() call in
lan78xx_mac_link_up() looks like the only restore after a chip reset.
This is the reset_resume path:

lan78xx_reset_resume()
  lan78xx_reset()
    buf |= HW_CFG_LRST_;            Lite Reset, clears the VHF
    lan78xx_set_features()
      lan78xx_update_vlan_filter()  sets RFE_CTL_VLAN_FILTER_
    lan78xx_set_multicast()         restores only the mchash
  lan78xx_resume()
    phylink_resume()
      phylink_start()
        lan78xx_mac_link_up()
          if (dev->fixed_link)
                  goto done;        lan78xx_write_vlan_table() skipped

NETIF_F_HW_VLAN_CTAG_FILTER is on by default (DEFAULT_VLAN_FILTER_ENABLE).
On a device that is not promiscuous, VLAN filtering would then be enabled
against an empty hardware VLAN table. Meanwhile pdata->vlan_table still
holds the configured VIDs.

Would all VLAN-tagged RX frames then be dropped until a VID is added or
removed? That looks like the same failure that 5c12248673c7 fixed.

The claim that the Lite Reset clears the VHF rests on the datasheet text
quoted in 5c12248673c7. lan78xx_mac_link_down() also issues MAC_CR_RST_ on
every ifdown and suspend in fixed-link mode. It is not verified whether
that reset clears the VHF too.

dev->fixed_link is set for any LAN7801 without a PHY. The "will be put in
promiscuous mode" assumption only holds while a DSA switch driver has
bound the device as a conduit. It would not hold for:

- a MAC-to-MAC link to an SoC
- an unmanaged switch
- a KSZ switch whose DSA driver is not loaded yet or has been unbound

Would any of these avoid the regression?

- keying the skip on the actual filter state (IFF_PROMISC or
  RFE_CTL_VLAN_FILTER_)
- restoring the VLAN table in lan78xx_reset()
- making the dataport write cheaper

>  
>  	/* The RFE clears the VLAN/DA hash filter (VHF) on a link down/up
>  	 * cycle, so reprogram both tables from their shadow copies.
>  	 */

[Severity: Low]
The new comment says the tables are not used "as the device will be put
in promiscuous mode". The skip only tests dev->fixed_link, though.

Nothing in the driver forces IFF_PROMISC for fixed-link devices, and
lan78xx_update_vlan_filter() keeps VLAN filtering on when the device is
not promiscuous:

	if ((features & NETIF_F_HW_VLAN_CTAG_FILTER) &&
	    !(netdev->flags & IFF_PROMISC))
		pdata->rfe_ctl |= RFE_CTL_VLAN_FILTER_;

The only thing that forces promiscuous mode is
dsa_conduit_set_promiscuity() in net/dsa/conduit.c. It does so only while
the device is bound as a DSA conduit, because lan78xx does not set
IFF_UNICAST_FLT.

The new comment also sits right above this older one, and the two
disagree about when the VHF is cleared. The Lite Reset path clears the
VHF without any PHY involvement. Should the two comments be reconciled?

[ ... ]

> @@ -2645,6 +2657,7 @@ static int lan78xx_set_fixed_link(struct lan78xx_net *dev)
>  	netdev_info(dev->net,
>  		    "No PHY found on LAN7801 – using fixed link instead (e.g. EVB-KSZ9897-1)\n");
>  
> +	dev->fixed_link = true;
>  	return phylink_set_fixed_link(dev->phylink, &state);
>  }

[Severity: Low]
Is the new fixed_link field needed? phylink already tracks this state
and hands it to the callback.

phylink_link_up() calls mac_link_up() with pl->act_link_an_mode as the
mode argument and pl->phydev as phy. Once phylink_set_fixed_link() has
switched cfg_link_an_mode to MLO_AN_FIXED, lan78xx_mac_link_up() is
called with mode == MLO_AN_FIXED and phy == NULL.

lan78xx_mac_config() in this driver already checks mode against
MLO_AN_FIXED. Could lan78xx_mac_link_up() test mode == MLO_AN_FIXED
instead? That would let you drop the field from struct lan78xx_net and
the assignment in lan78xx_set_fixed_link().

A private copy gives two sources of truth that can diverge. In
lan78xx_set_fixed_link() the flag is set before phylink_set_fixed_link()
runs. It therefore stays true even if that call returns -EINVAL. It
would also miss a fixed link that phylink set up some other way, for
example from firmware description parsed in phylink_create().

[Severity: Low]
This isn't a bug introduced by this patch, but the kernel-doc above
lan78xx_set_fixed_link() still says:

 * Return: pointer to the registered fixed PHY, or ERR_PTR() on error.

The function is declared static int. It returns the result of
phylink_set_fixed_link(), which is 0 or -EINVAL, and lan78xx_phy_init()
checks ret < 0.

Could the Return: line be fixed while this function is being changed?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211025146.12851-1-Tristram.Ha%40microchip.com
