Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323619;
	b=M/MSkAWTdUbTe3iTcPAmU+NsA6WilvkCMlldGc5hwwoV0YLunZKR2w2syrVEx+KtUnRM
	 9H4fjvxgOd4d2QZszbI4xWOsjSRS1crrnuNUeT1SdXX0dv3fDNQylcGv/8KG/Z3vP2VHE
	 wL/miHPEDKzD6saFFvNjS5zR7pzGO0rA6ji3hUzhU/Ml2hYrjNetANtLsdBT6mXqQkR1W
	 XbxqKB5WPntkZSrUBakBzVgjUle4OAeEgEl/7VomsQzsYb7GtiDGtTZ8lfPB07w/zuDBt
	 9GePLBHkgPPxPrSC2HghmCQ6Za9utdMK+T55pkPFgm1nnwehSu3p9XWaLbkSQ5S2vhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323619;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=+hbuevjNEirLxr04udMQ3lfE5mIrxPkuc+VMQ7lmgb0=;
	b=S+WV96WLxjg6GpB8ztjvD+E86OSgxGhKLBc4QTmAGTiZ9/jcd7lgJzLIvV1Q7qasM76t
	 5pXaBQAMOn7bCGRfnAL4hMdEFNSnMaB46AU70J5kbATtm5ETF/TC+ESgTyQMccQJdgMsw
	 ARqd7KD5Q0wNhWOdvvE5VqKhx2DuNVBSqPuUKZ9RWICdNOJD+07nyM0b9fFDPUQf8nT+S
	 e60Uf0mQPRfQtqzSs35DtLBMWmXw9mwtfvvqiFCu2oPq3XSJFfEbZFQugiQ8qIpmc6V51
	 SUQ5hMzJ3vBIIOS4jafWYEblw4WckjKVX72qU3h4LLUWfG2O+FxZ1yzfJ7UAOh3VRhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=FcEo0GCo;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F601606A31D;
	Tue, 15 Dec 2026 08:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F601606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=FcEo0GCo
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9BDCFA1632;
	Tue, 15 Dec 2026 09:33:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797323616; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+hbuevjNEirLxr04udMQ3lfE5mIrxPkuc+VMQ7lmgb0=;
	b=FcEo0GCohzcmhrQWt9bH20bgC3sDF1R7aP/psxClvB+13krWzLWIO7hGX7Wni5qW9iHkKm
	uK6GqY6eaBNhpo9xC0ZxIvOC7KCCYI9yo5slSdyTOCdrOjlSdAnh8NXgQHVn5HOMNOBiRB
	vJTtYxEb/2J/eT5HNYoGsHmm8Ywl/U0/fsBylwJ7UXSpzneaprp7fjg2OWuvr/9arNGgs/
	QNuZiYeU7ERLxTb4G7HgYWRI414FPp4KOZwWhdX6ktqfjFjL/LPhc/8HjJvqQfP6vjE6pO
	uas+TGqSXtTHIb4WwhBrVyOwRvjHle9HgaHk52JBcqDlWldhJuX/depdVN+f3Q==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 09:33:34 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: "Maxime Chevallier (Netdev Foundation)" <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 davem@davemloft.net, Willem de Bruijn <willemb@google.com>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
 <horms@kernel.org>, Russell King <linux@armlinux.org.uk>, Heiner Kallweit
 <hkallweit1@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Oleksij Rempel <o.rempel@pengutronix.de>,
 Vladimir Oltean <vladimir.oltean@nxp.com>, Florian Fainelli
 <f.fainelli@gmail.com>, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next 2/2] selftests: drv-net: Introduce a selftest for
 ethtool EEE
In-Reply-To: <20261210155631.149671-3-maxime.chevallier@bootlin.com>
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
 <20261210155631.149671-3-maxime.chevallier@bootlin.com>
Message-ID: <4fd30e114c87de6bc72945c68ff237cb@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Maxime

On 10.12.2026 16:56, Maxime Chevallier (Netdev Foundation) wrote:
> Implement EEE kselftests to validate driver's EEE behaviour. It
> validates how they report their EEE settings, react to configuration,
> and that the HW negotiates and advertises EEE as expected and 
> documented
> in 802.3 C78.
> 
> No traffic tests are implemented, we only validate the ethtool 
> behaviour
> and not that we actually enter LPI.
> 
> Signed-off-by: Maxime Chevallier (Netdev Foundation) 
> <maxime.chevallier@bootlin.com>

> [...]

> +def set_local_eee(cfg, eee=None, tx_lpi=None, advertise=None):
> +    """ set eee : ethtool --set-eee """
> +    params = ""
> +    if eee is not None:
> +        params += f" eee {onoff(eee)}"
> +    if tx_lpi is not None:
> +        params += f" tx-lpi {onoff(tx_lpi)}"
> +    if advertise is not None:
> +        # The modes we don't want have to be turned off explicitly
> +        _, cur = get_local_eee(cfg)
> +        modes = sorted(cur["supported"] | advertise)
> +        params += " advertise " + " ".join(f"{m} {onoff(m in 
> advertise)}"
> +                                           for m in modes)
> +
> +    cfg.lp_carrier_changes = peer_carrier_changes(cfg)
> +    ret, _ = ethtool_ret(f"--set-eee {cfg.ifname}{params}", 
> is_get=False)
> +    if ret not in (0, errno.EOPNOTSUPP, errno.EINVAL):
> +        raise KsftFailEx(f"EEE set on {cfg.ifname} failed: {ret}")

nit: print error name?

> [...]

> +def wait_for_eee_aneg(cfg):
> +    """ Wait for a renegotiation to complete, on both ends """
> +    wait_for_aneg(cfg)
> +
> +    # An EEE change doesn't always renegotiate the link, so it's fine 
> if the
> +    # peer doesn't see a link change.
> +    wait_for_peer_link_change(cfg, cfg.lp_carrier_changes)

nit: This waits 7 seconds if there aren't any changes.

> [...]

> +def link_setup(cfg):
> +    """ Local interface admin up, link aneg on, carrier on """
> +    link = ethtool(f"{cfg.ifname}", json=True)[0]
> +    if "auto-negotiation" not in link:
> +        raise KsftSkipEx(f"{cfg.ifname} doesn't report its link 
> modes")

nit: Message doesn't match check?

> [...]

> +def eee_setup(cfg):
> +    """ The starting conditions every test counts on, restored on 
> exit:
> +        - local device supports EEE
> +        - local port admin up, link autoneg on if supported
> +        - carrier on
> +
> +    Returns the local EEE parameters
> +    """
> +    ret, eee = get_local_eee(cfg)
> +    if ret == errno.EOPNOTSUPP:
> +        raise KsftSkipEx(f"{cfg.ifname} doesn't allow getting EEE")
> +    if ret != 0:
> +        raise KsftFailEx(f"EEE get on {cfg.ifname} failed: {ret}")
> +    if not eee["supported"]:
> +        raise KsftSkipEx(f"{cfg.ifname} doesn't support EEE")
> +
> +    defer(restore_local_eee, cfg, eee)
> +    link_setup(cfg)

If EEE starts off, does this flaps the link in tests 1-3?

> [...]

Thanks,
Nicolai
