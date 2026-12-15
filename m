Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303718;
	b=vGof5DXfSG3lHKvG//5grCTcEY7kvuQD3HkuTNzJwiXsaiT0S1b51MUDw3kgJE/pHZQ0
	 7/ix5gKEhPYnW6+3fHHAq219MqJQZ629XqHN09LAY0FjhEAJUSPvu0/Hl8fNLtdXyYZAy
	 epDbpAD6M4qkq7iS2DqbUwW5tbGoQXoTEujbdmJBg7Qvg9Q5es88aNkls2UMPPyzUWwOR
	 n9wJ1Kx+grS66jrvD/Lk4N17cONfv7z2ita8W8++w3/yTl42HJ6eTr6c12IAExLTyC4cj
	 Uj9X0imjcGeMBN+UPF0AHxMagiHq4rbjBBO2J1qQSihWTES4pezleAN4f/HR71rnU+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303718;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S3Y01WcUTetDhQzxYyYuB7PFw5rfm+YdB2TTtkdMP88=;
	b=lUbQ0A5bEXylkhA5GoRGSG/QVQDKT/RKNkodkZaH+6gk2QsjA4KbRyfco7oaqw53g4Z3
	 /xgqhEAzhn0CekSun/O35yX4j7L5hXVWI1OAYJ+v0LXcJoiZMkX1R0PDxAiV0I7SGW/st
	 nm6fwgqpBVCOCGhEuhRM3Og7SUimTlffQ+DFwTmYsJioVQtMlctNaYNNHEmrht1aud67z
	 ZL0I/zv+yH5JkFscGwjkuqLiU2ICCyjRcjMBWq4RgLz0ZrEhL+szcg2nw8GAj6bNmxcAi
	 4t6qHN0rngkVNHp339y6O2iHBefOSxHlJRAzR2TuEUSnhaBcX6PQpnQ2kGmA+lYYiYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mrl04ACt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0F9606A31D;
	Tue, 15 Dec 2026 03:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mrl04ACt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DECB1F00936;
	Tue, 15 Dec 2026 03:01:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303717;
	bh=S3Y01WcUTetDhQzxYyYuB7PFw5rfm+YdB2TTtkdMP88=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Mrl04ACt9wU8Kd95YtvE7ynsYL8C3x+07cqsh7/tPmDt9ExZdQqNAs/drbbDSug9e
	 6VoGpzJRe0FjrjNbpB6YB2eT34SVBPCn2xVx1YuK/qIN1vS6yL014ZOxa4ZE5gU2vn
	 CgleGB+TQuVXt9r7oeM8SbxP3Vj8HptHaJfBWjAE0CPtfqNWbi+MCFO7Cs5U5lU3Do
	 C0O1JvIWuzIh3uDDFS7BIRlRbzS17Lrea3PAV+N78PrUVPz3ViOLfl4EybRJt66n1J
	 OBBSxWza7KqH9B+rkGhAOSbbR9yv1752kRq3SCXFF7TFGzpkhAjAAjsYp2T8nIVGgA
	 4aS5eCozjbUMA==
Subject:
 Re: [PATCH net] net: dsa: microchip: Fix kernel panic when driver is removed
From: netdev-bot+sashiko@kernel.org
To: Tristram.Ha@microchip.com
Cc: woojung.huh@microchip.com, andrew@lunn.ch, olteanv@gmail.com,
 arun.ramadoss@microchip.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, UNGLinuxDriver@microchip.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 03:01:56 +0000
Message-ID: <179730371675.3136.5479662198211158336@kernel.org>
In-Reply-To: <20261211025002.12718-1-Tristram.Ha@microchip.com>
References: <20261211025002.12718-1-Tristram.Ha@microchip.com>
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

Critical: 0 · High: 2 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix leaves out LAN937x, the chip family named in its own
  Fixes: tag (a50b35366c64 "net: dsa: microchip: lan937x: register mdio-…
- [High] Clearing ds->user_mii_bus only in ksz_switch_remove() covers
  just one path into dsa_switch_teardown().

--

net: dsa: microchip: Fix kernel panic when driver is removed

When the switch driver creates its own MDIO bus because MDIO devices are
in the device tree, the DSA core frees that bus during unregister. Devres
then frees it again on driver removal. This patch records the bus in
struct ksz_device and clears ds->user_mii_bus in ksz_switch_remove(), so
the DSA core no longer frees it.

> diff --git a/drivers/net/dsa/microchip/ksz_common.c b/drivers/net/dsa/microchip/ksz_common.c
> index 78af51c182b91..04bc934f8966c 100644
> --- a/drivers/net/dsa/microchip/ksz_common.c
> +++ b/drivers/net/dsa/microchip/ksz_common.c
> @@ -2468,6 +2468,8 @@ int ksz_mdio_register(struct ksz_device *dev)
>  	ds->phys_mii_mask = bus->phy_mask;
>  	bus->parent = ds->dev;
>  
> +	/* Indicate the bus is allocated by this driver. */
> +	dev->user_mii_bus = bus;
>  	ds->user_mii_bus = bus;

[Severity: High]

Does this change cover LAN937x? This is the only place that sets
dev->user_mii_bus, but lan937x_setup() does not call ksz_mdio_register().
It calls its own static copy in lan937x_main.c:

drivers/net/dsa/microchip/lan937x_main.c:lan937x_setup() {
    ...
	ret = lan937x_mdio_register(dev);
    ...
}

That copy stores the devm bus only in the DSA switch:

drivers/net/dsa/microchip/lan937x_main.c:lan937x_mdio_register() {
    ...
	ds->user_mii_bus = bus;
    ...
}

It never sets dev->user_mii_bus. Its error path does not reset
ds->user_mii_bus either.

lan937x_switch_ops sets .phy_read = lan937x_phy_read16, so on unbind the
sequence would be:

ksz_switch_remove()   /* dev->user_mii_bus is NULL, nothing cleared */
  dsa_unregister_switch()
    dsa_switch_remove()
      dsa_tree_teardown()
        dsa_tree_teardown_switches()
          dsa_switch_teardown()
            mdiobus_unregister(ds->user_mii_bus);
            mdiobus_free(ds->user_mii_bus);

After that, devres runs devm_mdiobus_unregister() and devm_mdiobus_free()
on the bus that has already been freed. Wouldn't this still be the same
use-after-free and double free, on the hardware named in the Fixes: tag?

The commit message also says:

  This code was implemented first in lan937x_main.c and later moved to
  ksz_common.c to be shared by all KSZ switches.

In this tree, lan937x_main.c still has its own lan937x_mdio_register().

Should lan937x_mdio_register() also set dev->user_mii_bus and clear
ds->user_mii_bus on error? Or should LAN937x switch over to
ksz_mdio_register()?

>  
>  	if (dev->irq > 0) {

[ ... ]

> @@ -4168,6 +4173,13 @@ void ksz_switch_remove(struct ksz_device *dev)
>  		cancel_delayed_work_sync(&dev->mib_read);
>  	}
>  
> +	/* If the bus is allocated by this driver because MDIO devices are
> +	 * defined in the device tree then remove the bus pointer as the DSA
> +	 * DSA core driver will free it if existed.  This will trigger a
> +	 * kernel panic as the bus is later freed during driver removal.
> +	 */
> +	if (dev->user_mii_bus)
> +		dev->ds->user_mii_bus = NULL;
>  	dsa_unregister_switch(dev->ds);

[Severity: High]

Clearing ds->user_mii_bus here only covers one path into
dsa_switch_teardown(). Are the other paths still exposed? The core frees
the bus whenever phy_read is set, no matter who allocated it:

net/dsa/dsa.c:dsa_switch_teardown() {
    ...
	if (ds->user_mii_bus && ds->ops->phy_read) {
		mdiobus_unregister(ds->user_mii_bus);
		mdiobus_free(ds->user_mii_bus);
		ds->user_mii_bus = NULL;
	}
    ...
}

The first path is the setup error unwind in dsa_tree_setup(). Suppose
dsa_tree_setup_switches() succeeds, so ops->setup has already stored the
devm bus through ksz_mdio_register(). If dsa_tree_setup_ports(),
dsa_tree_setup_conduit() or dsa_tree_setup_lags() then fails, the unwind
reaches:

teardown_switches:
	dsa_tree_teardown_switches(dst);

The same thing happens when ops->setup fails on a later switch inside
dsa_tree_setup_switches(). The core frees the bus, dsa_register_switch()
returns an error, the KSZ probe fails, and devres frees the bus a second
time.

The second path is a multi-switch tree. dsa_switch_remove() calls
dsa_tree_teardown(), and dsa_tree_teardown_switches() runs
dsa_switch_teardown() on every switch in the tree:

	list_for_each_entry(dp, &dst->ports, list)
		dsa_switch_teardown(dp->ds);

Unbinding a sibling switch would then free the devres bus of a KSZ switch
that is still bound. If that KSZ switch is later unbound, or the tree is
set up again, the stale devres actions would run on freed memory.

ksz_switch_remove() does not run before the teardown in either case, so
this workaround never takes effect.

The commit message notes the problem "can be fixed inside the core DSA
driver". Would it be better for dsa_switch_teardown() to free only the
bus the core allocated in dsa_switch_setup(), and drop this driver-side
workaround?

>  }
>  EXPORT_SYMBOL(ksz_switch_remove);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211025002.12718-1-Tristram.Ha%40microchip.com
