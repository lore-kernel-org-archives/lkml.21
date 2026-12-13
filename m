Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162767;
	b=XDrR3bGAncgL6XM+AEZN6cK59oON4tvH1x6KvY2pLd341RoBDwUnDptquT7cu1nhS1oJ
	 fFMc7C+8DPBCBuDA1Wcgc+69LSSAoDQe17/o7qINfQdeLbpptf1JRGFZ3TT2/HJh2hoMG
	 ktMT8rhpVvYrmHzo0FqwFSkpxV5eA9tF5LTNKNu4WQj8qu86sgpJbcMg0YEK7VOUK1JTL
	 Y8aogQ3i16f6jUwZ6qEaTi0XeSGIoafiNW6/DV2TVaFGYPpz7VexmzgIoGPtezHCyonKb
	 qCWFyasIWSGU9kSvHIA/wPh6SjU2VJBSHoxpljcYJnuIP56Q/KC5QNSVFe6u/Idwzbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162767;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=AQGe1ZjOX0FSl/hnvA6J+hgwIH4MOghJJNBqZo1+CH4=;
	b=pOKpwgJvdcgY78whNHPDujgBbxmS9wPp+AyQ9irugDyfLFMdslwA4+cfpnoZMYTOlqG6
	 QiT5U66SKAs/iP2p/Xr0wRDLvIoi1E7bt+AZyya6mxeAHSA3kidn3qAiOzJNDuYaiN0hx
	 A0VmZOm7hTjdLIzjSfqLer2L2aanT2RJlwN/wCJgioJPZqrHmtjSI5BGfvAA+8KwsXnZg
	 zVR8U8m6KkhaHUlNU3KGxVxbJCdMGIls5ekVmhEkyKbzdMsmoW3lwjHAln18jSWEu6CiU
	 OtAxWz8KGcOO9Cp1ONldqe8BEBVKOUXliHGspdPZ/L2Ikq8w3scAcFe4WH4gWwsx41g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/+0c29E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC466606A6AC;
	Sun, 13 Dec 2026 11:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/+0c29E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DA781F0156C;
	Sun, 13 Dec 2026 11:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162767;
	bh=AQGe1ZjOX0FSl/hnvA6J+hgwIH4MOghJJNBqZo1+CH4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=V/+0c29E6fI+LUav6Kjx9t4BcY8pcoaFEx/DFuhk41TFZHAWLND+ufZHC640Y7wnI
	 v/0SIvaG2kSXmo5+jL40npDY1UmasosNBfIqQiD2QQ72fB+JoE8XnTiR0bqeYID+re
	 /6pG6mXhM7821108B87NOPU0rFbkPF6lF/ypVw65Lo4p0wLLvlzQRFlpgO7IaYP8yD
	 U4EqPWBNwgl+GvUV0ewTii+6eYXTfwhdtl0zKbBDa6c86itdPBDrkXFhI83guqf8Bt
	 cLqfNEQc8gOLbK4/+uG8OYFbBUWYuxAEfRvI84pC0tDuD1HdyawlNrWflUMrxbcCgm
	 nkNRR6KyL+gyw==
Subject: Re: [PATCH net-next v23 12/15] net: dsa: realtek: rtl8365mb: make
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
Date: Sun, 13 Dec 2026 11:52:45 +0000
Message-ID: <179716276580.3136.15236247732812764307@kernel.org>
In-Reply-To: <e94d8f85-6fa1-485a-9b8d-6daf3fd78f1e@yahoo.com>
References: <e94d8f85-6fa1-485a-9b8d-6daf3fd78f1e@yahoo.com>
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

- [Medium] The commit message says the patch will "Treat every reported
  register write failure as potentially committed" so that "bridge…
- [Low] The subject says "make L2/LUT access work on family D", but none
  of the family D code can run at this commit.

--

net: dsa: realtek: rtl8365mb: make L2/LUT access work on family D

This adds family D (RTL8367S-VB) L2 entry (de)serializers, table access
differences, port-based FID isolation for an offloaded VLAN-unaware
bridge and a LUT init step. It also reworks the rollback paths in
rtl83xx_port_bridge_join(), rtl8365mb_port_vlan_filtering() and the
isolation mask helpers, so that any register write that reports an error
is treated as possibly committed.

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
>  
>  	/* If we support cascade switches, it should also include the

[Severity: Low]
This isn't a bug, but could the error path hardening go in its own
patch?

At this commit rtl8365mb_main.c has only the family C family_info, so
rtl8365mb_is_d() always returns false. None of the family D code can run
until "net: dsa: realtek: rtl8365mb: add support for RTL8367S-VB" later
in the series.

The changes that do affect hardware supported today are generic:

  - rtl83xx_port_bridge_join(): mask is now updated before
    port_add_isolation(), a failed self-isolation write now goes to
    undo_self_isolation, and rollback failures are logged
  - rtl8365mb_port_vlan_filtering(): the rollback is reordered, and the
    frame filter and egress mode are restored when their own writes fail
  - the new read-back-and-retry in rtl8365mb_port_update_isolation()

rtl83xx_port_bridge_join() is also the .port_bridge_join of rtl8366rb,
so this changes rtl8366rb's error handling too. The commit message only
mentions "the shared family C error paths" and does not name rtl8366rb.

Would a separate patch that names rtl8366rb make bisection and stable
backports easier?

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
The commit message says:

  Treat every reported register write failure as potentially committed:
  ...
  This keeps bridge join/leave fail-closed as far as a responsive
  management bus allows

Does this hold for the EFID and learning writes in
rtl83xx_port_bridge_join()? This patch does not change the code that
follows:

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

A failed port_set_efid() skips undo_efid, which is the only place that
calls port_set_efid(priv, port, 0).

The family D branch of rtl8365mb_port_set_efid() falls back to the
standalone state itself. The family C path has no such fallback; it is
a single write:

	return regmap_update_bits(priv->map, RTL8365MB_PORT_EFID_REG(port),
				  RTL8365MB_PORT_EFID_MASK(port),
				  efid << RTL8365MB_PORT_EFID_OFFSET(port));

Suppose that write reports an error after the new EFID has reached the
chip. Could the port then be standalone as far as DSA knows, while the
hardware EFID is still bridge.num?

Lookups from that port could then hit bridge entries that resolve to
ports outside its CPU-only isolation mask. Family C has no lookup-hit
isolation fallback, so those frames would be dropped.

The learning write has the same gap. If port_set_learning(priv, port,
true) returns an error but the write committed, no rollback label calls
port_set_learning(priv, port, false).

Would the port then keep learning enabled after the failed join? That
would affect both rtl8365mb families and rtl8366rb, even though
rtl8365mb_setup() explicitly disables learning on standalone ports.

Could the port_set_efid() failure jump to undo_efid instead, since
port_set_efid(priv, port, 0) looks idempotent? A learning-disable step
could also be added to the rollback. Otherwise, the "every" claim in the
commit message could be narrowed.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/c445d2af-893b-4249-ae28-765837afb33f%40yahoo.com
