Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507845;
	b=q4nqwx0P33eNPKL84r5D0zerQrCNfi83cIdrDHaQr4QtG9W26DCnE3If4D20vdCe+byh
	 pdX4db7joy0oKaW4I4mw3pWzfyb3bXRDWCCJSX3Y+TCZkWh0zr919wt5ONZvtYeO2jcSk
	 9geU2+SsFwsuDwsV8uNDPXJDAzfoPTRmc69B1mOXyrooHnn2aAFxwMLlpIAwjfkGWiTo2
	 gwZi2vuYAheHsZOCS2Qny/U9yQT0b12S1SugOI/Njx+QdeqEL2fWFyIg5Q4WydxDxrtdY
	 9lTVKAWvq/nKaIb/JLspTdE6Dl17o9W9OAz9UKcDmfWSJ0guZzh5Da1G5fvi0C3MLew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507845;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zP7dpl5irFNeuKrQXPS0biMr7c1I1Ndq2YpbRd+xXV8=;
	b=Ho2JdgKqaLFMRJk2MPDhWtHaiyq35jFdpVJHIe8gAF4RvY+1oM8w3TO9moU8vuHaW8MF
	 E9lwxTOQ4bBuaedTkRHp2MQylhtCAr32s2gDaGrXHHa6IQpn87gWJ+d7+8X89xlgDJo8k
	 AVfyb1Nbig2tka/+6w/bZYuyoYv4HHB70KqsC5ovCOJrgzBbB/ECdIBCYSMGpP2v6lEjP
	 JElSU8BbhuPpUkZezDpIhIqT7LwbJiX2SZ3yIX0aspPX0i6zMQAocPop0ZdIapZQ07n4R
	 pRd+fNGn1R3liAFlYTVFukOjqcZBsesY8jHo8dsfhbHj5+lKz+feX6ij0jxkq4JC/sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUdrriQG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9141606A338;
	Thu, 17 Dec 2026 11:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUdrriQG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F28E91F01564;
	Thu, 17 Dec 2026 11:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507845;
	bh=zP7dpl5irFNeuKrQXPS0biMr7c1I1Ndq2YpbRd+xXV8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PUdrriQG/xEXDr51Wgqe13kAH6fj6QRP2HYnva/03XDGewIzBXHdmWlKHEtoC5qS4
	 C+Srfo+Up4VT4JnMo/Ej0+q/OBEzR3LSaTKtnQxyXfxBwCKhvogNdrTnbrbjCE0NT7
	 BMZ3jIaLZyARrntcWNZKH5bYMeS5wSFLuSrydGLsB82SD4/lFmai4AS44gZXLMgou7
	 CDDuRvv9BD48d5znHhwBIlrrU+qaHJGHHFmB5mEq75axotC5pJUOOh12Jn4buXBBZJ
	 nkSh/UJGqZByPzyoR65G3Eiv9FDSstoUHyTYXj9akJaXRB1jpC+hXdrK05HaBYe9yr
	 vplSssi5U5yWw==
Date: Thu, 17 Dec 2026 11:44:00 +0000
From: Simon Horman <horms@kernel.org>
To: Alex Guo <alexguo1023@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Daniel Golle <daniel@makrotopia.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net v2] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
Message-ID: <20261217114400.GR192805@horms.kernel.org>
References: <179696477524.2232737.1081229942572447236@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179696477524.2232737.1081229942572447236@gmail.com>

On Fri, Dec 11, 2026 at 04:52:55AM +0000, Alex Guo wrote:
> mtk_add_mac() allocates a net_device and returns -EPROBE_DEFER from
> of_get_ethdev_address() without freeing it, unlike its other error exits,
> which go through the free_netdev label. In addition, mtk_probe() jumps to
> err_deinit_hw when mtk_add_mac() fails, which is below err_free_dev, so
> the net_devices of MACs added by earlier loop iterations are never freed.
> This happens on every probe deferral, for example when the nvmem cell
> with the MAC address is not ready yet.
> 
> Freeing those net_devices is not enough on its own:
> 
> - Each MAC registers a netdevice notifier embedded in its private area,
>   but only mtk_unreg_dev() unregisters it. The other probe failures that
>   jump to err_free_dev (IRQ requests, mtk_mdio_init(), which can also
>   return -EPROBE_DEFER) skip mtk_unreg_dev(), so mtk_free_dev() frees
>   net_devices whose notifier is still on the netdev chain.
> - Each MAC has a phylink that points into its net_device and may be
>   registered as the upstream of an SFP bus, but the driver never calls
>   phylink_destroy(). Once the net_device is freed, a later SFP event
>   would write to the freed memory through the stale phylink.
> 
> Make the -EPROBE_DEFER exit use the free_netdev label, and clear
> eth->netdev[id] and eth->mac[id] there so that the device is not freed a
> second time. Move the notifier unregistration from mtk_unreg_dev() into
> mtk_free_dev() and destroy the phylink there, so that every path that
> frees the net_devices, including mtk_remove() through mtk_cleanup(),
> does both first. In mtk_probe(), jump to err_free_dev when mtk_add_mac()
> fails.
> 
> Fixes: 1d6d537dc55d ("net: ethernet: mtk_eth_soc: handle probe deferral")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> ---
> 
>     Changes in v2:
>     - Destroy each MAC's phylink before freeing its net_device; v1 started
>       freeing the earlier net_devices while their phylink, possibly bound
>       to an SFP bus, stayed alive (Sashiko review).
>     - Unregister the netdevice notifiers in mtk_free_dev(), so the other
>       probe failures that jump to err_free_dev also drop them (Sashiko
>       review). mtk_add_mac() failures now jump to err_free_dev instead of
>       err_unreg_netdev.
>     - v1: https://lore.kernel.org/r/179665778498.1183099.8246812044237467973@gmail.com

Reviewed-by: Simon Horman <horms@kernel.org>

