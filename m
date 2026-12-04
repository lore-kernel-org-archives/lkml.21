Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370664;
	b=HGTTe8Sy7x28Sw/9y8WJokgsJ038kB9AMFLMn4Py2zbhoWJsSgKCMuYEbTVm1CPKHlX0
	 sSCY3thHgI8cUqwm+s6cdktYrp6AvgOQ+pbGc5yhgHE1Gl8DorbuEch/aDXwpMbUS64B4
	 +62XrBdZ3iNrPchBAwfHfp/3pYa+78qBUIK4j2eULOjpD7na6l+KA/NvTe4XCXt6jNkii
	 DehypyAUfaYgCU9BAR5VfANYSZ7WSpno3gil0SF03dM9JJ4rOtX/u02Q9h/XJEOyzrjth
	 fAuZG1tEqSP48Tzra1475XmgMeoGhfCEqUZh++sL8g+aPj++aEInNCIAfV8depgXj4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370664;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G9z7vQdtiilFal7euhzbX6rf6GLtn2E7YfFH8h/rCEo=;
	b=qyB1cG9hyc0Qws+eql6jORRowXUNi79d8wVySI1dAivPfOlMLmRV1WF4Ob5Qk6rIk8o5
	 Kr2nH0QVpsnvv7wv3gT9ocYkD6/SMfJiSJfrKz7IiI2Hk+/0dnSbh9y0hYCCu/+9YFxK3
	 il44ZFVDgnq0/EBE4fG+Hcbqzw2i4cP0xa2LUX8gRsmnYifB2e1kI1mcRBzfPVgmQSFev
	 G2mtIJVQh8sWaqM5X2WbIB4cdj+Y7WGIdS85Au2Y3Rz1wLlG9up3vxeaO4mu/UhIhL+1r
	 IVjZaiyuRbOM1dJv9wZc0Fu4Sbz07DJnNmqkl/CjltNXjKOFrVTdS3Rk2UCDUibuLMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fi+vzZQM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4769D606A330;
	Fri,  4 Dec 2026 07:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fi+vzZQM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03A831F000C2;
	Fri,  4 Dec 2026 07:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796370663;
	bh=G9z7vQdtiilFal7euhzbX6rf6GLtn2E7YfFH8h/rCEo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fi+vzZQMT9W8TdCaRNtJsWmLWDekrpJVmswkOxwqVXPXHSQ9Lp358OW4Q/YH7rYUA
	 vF5iNxaTUlp2HMIvYS/tmCupGQJ0CwUM5hOAqULWOy5dK9aO8XOP42QzDssPzdgkh2
	 bQRO61YRZxjEI0zOuqDTGk+MIeoRsVGFV4+hpB9iSIDT/uEHev2mel5SQAblJfOT+L
	 Lj6WyjPW57aLHxqymBkPmE/xL7xptKOgPVDz1a0w5AaivpQlIbT1X7y2vGu26LwTMv
	 wuvpudcuWsOnbQ+EyL1G3m4njPrd69dKX7e2zmXpXbg6H3TKFxdQthd0DxQQ5x8naD
	 G2RIkDuxy3cKg==
Subject: Re: [PATCH net-next v2 3/5] net: dsa: mt7530: register the GPIO
 controller last in setup
From: netdev-bot+sashiko@kernel.org
To: wanghr2026@mail.zgclab.edu.cn
Cc: chester.a.unal@arinc9.com, daniel@makrotopia.org, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 07:51:02 +0000
Message-ID: <179637066256.3146.15251240010012967643@kernel.org>
In-Reply-To: <179628050300.1224.1177004205751897262@mail.zgclab.edu.cn>
References: <179628050300.1224.1177004205751897262@mail.zgclab.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mt7530_setup_gpio() allocates the gpio_chip with
  devm_kzalloc_obj(priv->dev) and registers it with…
- [Medium] net: dsa: mt7530: GPIO controller registered before
  mt753x_setup() finishes

--

net: dsa: mt7530: register the GPIO controller last in setup

This patch moves the GPIO controller registration in mt7530_setup() after
the FDB flush. With that order the controller is not published when
mt7530_setup() itself fails. The commit message says this is needed for
the next patch, where a failed setup disables the regulators.

> diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
> index 17c62b53ca062..e784123fb79ce 100644
> --- a/drivers/net/dsa/mt7530.c
> +++ b/drivers/net/dsa/mt7530.c
> @@ -2594,6 +2594,11 @@ mt7530_setup(struct dsa_switch *ds)
>  		}
>  	}
>  
> +	/* Flush the FDB table */
> +	ret = mt7530_fdb_cmd(priv, MT7530_FDB_FLUSH, NULL);
> +	if (ret < 0)
> +		return ret;
> +
>  #ifdef CONFIG_GPIOLIB
>  	if (of_property_read_bool(priv->dev->of_node, "gpio-controller")) {
>  		ret = mt7530_setup_gpio(priv);

[Severity: Medium]
mt7530_setup() is only the priv->info->sw_setup() step of
mt753x_setup(). After sw_setup() returns 0, mt753x_setup() still runs
two fallible steps, mt7530_setup_irq() and mt7530_setup_mdio(), so the
GPIO controller is not actually registered last in setup.

If either of those fails, mt753x_setup() returns an error and
dsa_switch_setup() jumps to unregister_notifier without calling
ds->ops->teardown(). Nothing unregisters the gpiochip that
mt7530_setup_gpio() added with devm_gpiochip_add_data(), so
mt7530_gpio_get(), mt7530_gpio_set() and the direction callbacks stay
reachable from /dev/gpiochipN and from in-kernel consumers.

Once the later patch in this series sends the mt7530_setup_irq() and
mt7530_setup_mdio() failures to mt7530_disable_pwrs(), the core_pwr and
io_pwr regulators are switched off while that controller is still
published. mt7530_setup_irq() getting -EPROBE_DEFER from of_irq_get()
is a realistic way to get there.

With a single switch the probe failure eventually releases devres. In a
multi-switch tree, where mt7530_probe() has already returned 0, the
chip stays registered until unbind, and a retried dsa_tree_setup()
would call devm_gpiochip_add_data() a second time on the same device.

Doesn't this leave the guarantee described in the commit message only
half met? Would it make sense to register the GPIO controller from
mt753x_setup() after mt7530_setup_mdio() succeeds, or to remove it
explicitly on those error paths before the regulators are disabled?

[Severity: Medium]
Does this reordering fully meet the goal in the commit message, that "the
controller must not be registered across a failed setup"?

mt7530_setup_gpio() registers the chip through devres on priv->dev:

drivers/net/dsa/mt7530.c:mt7530_setup_gpio() {
    ...
	return devm_gpiochip_add_data(dev, gc, priv);
}

So the gpiochip lives until driver unbind, not until DSA teardown.
mt753x_teardown() powers the switch down but does not unregister the
gpiochip:

	mt7530_disable_pwrs(priv);

DSA can call ->teardown while the driver stays bound. One case is when a
step after ops->setup fails in dsa_switch_setup(), for example
dsa_switch_setup_tag_protocol() or the user_mii_bus allocation or
mdiobus_register():

net/dsa/dsa.c:dsa_switch_setup() {
    ...
teardown:
	if (ds->ops->teardown)
		ds->ops->teardown(ds);
    ...
}

Another case is when a sibling switch fails in dsa_tree_setup_switches().
Switches that already set up successfully are then unwound:

	err = dsa_switch_setup(dp->ds);
	if (err) {
		dsa_tree_teardown_switches(dst);

In both cases mt7530_setup() has returned 0 and the gpiochip is
registered. The switch is then powered off while the GPIO controller is
still published.

If the tree is set up again, would mt7530_setup() call
devm_gpiochip_add_data() a second time on the same device? That would
leave two "mt7530" gpiochips for the same fwnode, with the stale one held
until unbind.

Since the devm registration is tied to the device rather than to
setup/teardown, can reordering calls inside mt7530_setup() alone keep the
controller from staying registered across these failed DSA-level setups?

>  		if (ret)
> @@ -2602,11 +2607,6 @@ mt7530_setup(struct dsa_switch *ds)
>  	}
>  #endif /* CONFIG_GPIOLIB */
>  
> -	/* Flush the FDB table */
> -	ret = mt7530_fdb_cmd(priv, MT7530_FDB_FLUSH, NULL);
> -	if (ret < 0)
> -		return ret;
> -
>  	return 0;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179628050300.1224.11499384961750115678%40mail.zgclab.edu.cn
