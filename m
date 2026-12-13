Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200792;
	b=pz4oyFtSLmqrfi7+3dsp19NtO+sIsoeMTlY8iXM/xN8PUuSgwcVJkO2TXXeScMRfiGjY
	 F9FDPvo7RsI5SHwDxQJ7E1IcrzlZogpKGuh1nASQftzqj2KWJ6e/zbwlYLPYeTyh79J1S
	 dAN+uCzgKgYgYJmxDOfihsSSd5ZxHhFKTheFYDqbq52CpG9W1p2op8pGANA5W4MzxwIEL
	 dX+HsocctHwmA2i295fFQrKbrAhH2GP8ImsSqd3SS0GNJXHnoZ4qwLtlrd/UV98fkOoGE
	 eEupgmbx48l/fiVTOYq2nYorawNtHYAkJ+aQa2LvaPMCqAXmIryN+5HghhJ0xIqsQQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200792;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HmHr9/TnKrRfh8/wofOI12pAb0UJr6UOHaZCPtom5dY=;
	b=rirTkPLpPu9yrlZeeCqmseePeXLtLE0iqj1v85bKzMjygSnUKYp7JBM00BJ1hIMKlYoK
	 PB8uni1qxs/BpyBJe1c0WNxBp7GpkTrzT/QzJsnMDbOEdEcqQTJMtX2K/WBmN+2BonvT9
	 aB3lD3KG+6LJjZliKjjBi7idS0pZ+jmWhCE8/QmtuQ4aeztgcXOURfVuPBj1RCgF2rkmO
	 kELuxK3ImYgGwukJQ1LIAq8uz+tNf1ca0J1RXVo12wKqNcPuIyjQpmuDjXNH7Uff2PRBV
	 G8U0XeGYkZeva04g+xRa54PUJE3I50B5bispiXacW0LG0EUJ+UTFOgfdrEi4vf9EZ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvx2uVzZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40A3606A32F;
	Sun, 13 Dec 2026 22:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvx2uVzZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9C861F01567;
	Sun, 13 Dec 2026 22:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797200791;
	bh=HmHr9/TnKrRfh8/wofOI12pAb0UJr6UOHaZCPtom5dY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jvx2uVzZXCrvW7qUZRUgu2idnWiVZRRlc6255OzjNgwwF21G3W01j0PsiF8dAYxq6
	 gGxbhxXMyC9CRvgTceAnLIqky2Dznz6LuVvnPvxLVN47kb3dc2f5tPG1fbeWAU96cU
	 eGX/K1cbq3vn7MPzVTk62SpiOvVb9ufIbKagqDClwjWp39mqNTFizjKbKH7enDppOl
	 aQdApV28Npni+jSXU1hltxiUdiTLBJReonakbZLinrLriCBHtz1ge3AgG4jTQXjF50
	 HNYzKMdTZ6SaoBbKlBwt4E9XnhxC/S93B9LvuFApwdwLqcqZDDkgpnGI5/7zwjDyWI
	 KeZQXbir2U5JA==
Subject:
 Re: [PATCH net-next v2 3/4] net: dsa: b53: Allow 2.5G on BCM53134 IMP port
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, florian.fainelli@broadcom.com,
 jonas.gorski@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux@armlinux.org.uk, rafal@milecki.pl,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 22:26:30 +0000
Message-ID: <179720079024.3136.4513675757878101014@kernel.org>
In-Reply-To: <20261209213540.409737-4-wafgo01@gmail.com>
References: <20261209213540.409737-4-wafgo01@gmail.com>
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

- [Low] The commit message frames the change as specific to the BCM53134
  IMP port ("Allow 2.5G on BCM53134 IMP port").
- [Low] The commit message and the new code comment in
  b53_phylink_get_caps() ("/* BCM53134 IMP port: 2.5G SGMII to the SoC…

--

net: dsa: b53: Allow 2.5G on BCM53134 IMP port

This commit advertises 2500base-x and MAC_2500FD on the BCM53134 IMP port.
It also makes b53_force_port_config() treat SPEED_2500 like 2000, which
sets the 2000M override speed bit.

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index 4ba1b0dab1d15..5344071b2e2ac 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -1457,6 +1457,7 @@ static void b53_force_port_config(struct b53_device *dev, int port,
>  		reg &= ~speed2000;
>
>  	switch (speed) {
> +	case SPEED_2500:
>  	case 2000:
>  		if (is5301x(dev) || is58xx(dev))
>  			reg |= speed2000;

[Severity: Low]
The subject says this is for the BCM53134 IMP port. The new SPEED_2500
case in b53_force_port_config() has no chip or port check, though. Does it
also change how other b53 chips get programmed?

On SRAB-attached 5301x/58xx switches, port 5 in SGMII mode maps to SerDes
lane 0, and lane 0 already advertises 2.5G:

drivers/net/dsa/b53/b53_serdes.c:b53_serdes_phylink_get_caps() {
    ...
	case 0:
		/* It appears lane 0 supports 2500base-X and 1000base-X */
		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
			  config->supported_interfaces);
		config->mac_capabilities |= MAC_2500FD;
    ...
}

In fixed-link mode, b53_phylink_mac_link_up() only changes the speed to
2000 on 5301x/BCM58XX CPU ports:

	if ((is5301x(dev) || dev->chip_id == BCM58XX_DEVICE_ID) &&
	    dsa_is_cpu_port(ds, port)) {
		tx_pause = true;
		rx_pause = true;
		speed = 2000;
	}

	b53_force_port_config(dev, port, speed, duplex,
			      tx_pause, rx_pause);

So a non-CPU port 5 with a 2500 fixed-link passes SPEED_2500 to
b53_force_port_config().

Before this patch, that hit the default case. It logged "unknown speed:
2500" and returned without writing the override register. With this
patch, GMII_PO_EN, GMII_PO_SPEED_2000M and GMII_PO_SPEED_1000M get
written instead.

This may well be the intended 2.5G setting. Could the commit message
mention this change for other chips, or could the new case be limited to
the BCM53134 IMP port?

[ ... ]

> @@ -1635,6 +1636,13 @@ static void b53_phylink_get_caps(struct dsa_switch *ds, int port,
>  	if (!(is5325(dev) || is5365(dev)))
>  		config->mac_capabilities |= MAC_1000;
>
> +	/* BCM53134 IMP port: 2.5G SGMII to the SoC */
> +	if (dev->chip_id == BCM53134_DEVICE_ID && port == B53_CPU_PORT) {
> +		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
> +			  config->supported_interfaces);
> +		config->mac_capabilities |= MAC_2500FD;
> +	}

[Severity: Low]
This isn't a bug, but the comment here and the commit message ("can run
2.5G SGMII") both call the link SGMII. The code only advertises
PHY_INTERFACE_MODE_2500BASEX.

Phylink treats SGMII and 2500base-x as separate interface modes, and SGMII
is not in supported_interfaces for this port. A board that sets
phy-mode = "sgmii" on the BCM53134 CPU port would fail phylink
validation.

Could the comment and commit message say 2500base-x instead?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209213540.409737-1-wafgo01%40gmail.com
