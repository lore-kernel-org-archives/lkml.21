Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306565;
	b=FPrmgggThiXw40zXXM+fmmWltiSGyohUoJyxcF9KDePX0dkSGKyk893AMCa6qg8qhHLh
	 21HpcoHg8E5V8KNg7bMTHsWnGoAEZMGg9cY0zJXR4h3f5Brmiuf+eMmq5grkytVv03w/X
	 OluWgXi1T18gd937I/Osym4j6NrBhmx/XwTAqBJ8N6WL6DOlKs9lHFCzuytPFdAwpO4TJ
	 /bOaiJLpRm8P6iu3j6f+L1s6uYh0dBBYnCiyau8XxjDKSxjXNrzwkRtnR3TZgHX02MqzC
	 M1z+8kcOiAGSene26e4ZH6A9MP1IKOZdiH43Ly0o/0ViA3DrWxp3yvVPodK8AmYVn/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306565;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/yQlNLeTo/mFJ/n2tab/rFZVQBMf2Azl6NvKiAQZmnM=;
	b=c9GuGZE8sBsrECkRBn+MzTfW4SCwQmMxt3y0EXHQ5WuoAT1dqzfNKb6AHMpL6WZsBrsA
	 Bb+NI4ugJuP6fwTSbXtD3SZCXtAKVa7HXLHdumPTp1zxuQ18jPlmeXpl992x9jc7ym1nS
	 FEo+g+aJG31vkke7N3K4chhZtCWytbG72SA0Uod0PYyXHPg1eHTS3rn09c/Yzz3N8M8To
	 dGFvmfkSBaZApXRonC2HUaDpg4p83pYwVDE2egkLNzYPT6WBzI82UZRFovDSnqsGEpyr6
	 pLdIe+E5UyI1AAEke72Zc3ElLxay0VlgcSGm6ZtYaTZM+XRKv/jdq6uEPH8TuaNM/aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krEkc1xD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6CB606A338;
	Tue, 15 Dec 2026 03:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krEkc1xD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EABA1F00936;
	Tue, 15 Dec 2026 03:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306565;
	bh=/yQlNLeTo/mFJ/n2tab/rFZVQBMf2Azl6NvKiAQZmnM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=krEkc1xD+AmkTOFs7EpmbNjBC21hEbZvJlI8n5RdaG+gP3r2+Nt3cr9siOABPZn2t
	 GAQwc8Dvm/FpofpTnX1cL96NdN40P3B+Bs3rcrH+LFyeO0TllZzh/KFxa/hJOrDNkH
	 qxWm8f9q3mmr1r3gaP0EZuvgk+y8YV9b/Hp6ktbjxDesD4XQS1dI8q0JnprGqRU5Y/
	 vKg6viPDTCElf6l6I32iqB0O3h4QGoV1RdwG7SXaotwq/h0pml96p3pYPwFNwqPphG
	 nHSZIAnNeZsYTd+vfUVi5DjROQgqXNb9pqn+0Z3eFWV5RMKx4c8g4ba5KCbG6/WUyf
	 jumlBu2b/f8CQ==
Subject: Re: [PATCH net-next v22 12/15] net: dsa: realtek: rtl8365mb: make
 L2/LUT access work on family D
From: netdev-bot+sashiko@kernel.org
To: namiltd@yahoo.com
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
Date: Tue, 15 Dec 2026 03:49:23 +0000
Message-ID: <179730656367.3136.17532104424221996405@kernel.org>
In-Reply-To: <82860bab-fe8c-4ca6-b070-3bab0fee1a44@yahoo.com>
References: <82860bab-fe8c-4ca6-b070-3bab0fee1a44@yahoo.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch says it will 'Treat every reported register write
  failure as potentially committed' and keep 'bridge join/leave fail-…
- [Low] Commit scope does not match the commit message.

--

net: dsa: realtek: rtl8365mb: make L2/LUT access work on family D

This adds family D (RTL8367S-VB) support to the rtl8365mb table and L2
code. It covers the 5-word L2 entry layout, port-based FID isolation for
an offloaded VLAN-unaware bridge and a LUT init step. It also reworks the
error and rollback paths in rtl8365mb_port_vlan_filtering(),
rtl83xx_port_bridge_join() and the isolation mask helpers.

Closes: https://github.com/openwrt/openwrt/pull/19644#issuecomment-6708118180

> diff --git a/drivers/net/dsa/realtek/rtl83xx.c b/drivers/net/dsa/realtek/rtl83xx.c
> index b727628d72e2e..93bf785681b0c 100644
> --- a/drivers/net/dsa/realtek/rtl83xx.c
> +++ b/drivers/net/dsa/realtek/rtl83xx.c

[ ... ]

> @@ -411,11 +413,13 @@ int rtl83xx_port_bridge_join(struct dsa_switch *ds, int port,
>  		if (!dsa_port_offloads_bridge(dp, &bridge))
>  			continue;
>  
> +		/* Track the current port before writing because an error does not
> +		 * guarantee that the update did not reach the chip.
> +		 */
> +		mask |= BIT(dp->index);
>  		ret = priv->ops->port_add_isolation(priv, dp->index, BIT(port));
>  		if (ret)
>  			goto undo_isolation;
> -
> -		mask |= BIT(dp->index);
>  	}

[Severity: Low]
This isn't a bug, but should the generic error path rework be split out
into its own patch?

The commit message says:

    Family C behavior is unchanged.

rtl83xx_port_bridge_join() is a shared helper, and rtl8366rb uses it as
well:

drivers/net/dsa/realtek/rtl8366rb.c:
	.port_bridge_join = rtl83xx_port_bridge_join,

So three changes here also affect rtl8366rb:

- mask is now updated before each port_add_isolation() call.
- A self-isolation failure now jumps to undo_self_isolation.
- Rollback failures are now logged.

The commit message does not mention rtl8366rb.

In rtl8365mb_main.c, the new read-back and retry in
rtl8365mb_port_update_isolation() also runs on family C.
rtl8365mb_port_vlan_filtering() also changes its rollback for all
families:

- configured_ports is set before each write.
- A framefilter failure now goes to undo_set_framefilter.
- An egress mode failure now goes to undo_egress_mode.

A later sentence, "improves the shared family C error paths without
changing their successful behavior", covers part of this. It seems to
contradict the earlier statement, though.

Would a separate patch make this easier to review, bisect and backport?

> @@ -425,9 +429,12 @@ int rtl83xx_port_bridge_join(struct dsa_switch *ds, int port,
>  	/* Add those ports to the isolation group of this port */
>  	ret = priv->ops->port_add_isolation(priv, port, mask);
>  	if (ret)
> -		goto undo_isolation;
> +		goto undo_self_isolation;
>  
> -	/* Use the bridge number as the EFID for this port */
> +	/* Use the bridge number as the EFID for this port. Chips without an
> +	 * EFID (RTL8367S-VB) set up port-based FID in this hook instead and
> +	 * reject bridge numbers other than 1 with -EOPNOTSUPP.
> +	 */
>  	if (priv->ops->port_set_efid) {
>  		ret = priv->ops->port_set_efid(priv, port, bridge.num);
>  		if (ret)

[Severity: Medium]
The commit message says the patch will "Treat every reported register
write failure as potentially committed" and keep "bridge join/leave
fail-closed". Does that also hold for the EFID and learning writes here?

The code right after this hunk is unchanged:

	if (priv->ops->port_set_efid) {
		ret = priv->ops->port_set_efid(priv, port, bridge.num);
		if (ret)
			goto undo_self_isolation;
	}

	if (priv->ops->port_set_learning) {
		ret = priv->ops->port_set_learning(priv, port, true);
		if (ret)
			goto undo_efid;
	}

When port_set_efid() fails, undo_efid is skipped. The family D branch of
rtl8365mb_port_set_efid() falls back to standalone on its own. The family
C branch is a single regmap_update_bits() on RTL8365MB_PORT_EFID_REG with
no undo.

If that write reached the chip, a port that DSA now treats as standalone
keeps EFID = bridge.num.

When port_set_learning(priv, port, true) fails, the undo_efid path
restores EFID and isolation. Nothing calls
port_set_learning(priv, port, false), though.

If the RTL8365MB_LUT_PORT_LEARN_LIMIT_REG write (or the rtl8366rb
equivalent) was committed, learning stays enabled on a standalone port.

Family C has no lookup-hit isolation fallback. Could frames from other
standalone ports hit entries learned on that port in EFID 0? The ingress
isolation mask would then drop them instead of letting them reach the
CPU.

Could a port_set_efid() failure jump to undo_efid, with a new step that
disables learning on the learning failure path?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/4ed49960-855f-4c31-b009-3ecb9ac7fb5e%40yahoo.com
