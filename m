Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271803;
	b=W1TWsYGsYwUjndrgjgpB2DZ8NSLSRsQNHkN9WKOBYzSNnmh1DJhSpuzJbU7iju744TeT
	 wnlhV3fQB31VJitpS2/381xbgHIhCiTAqq8ONfUXLyb247Q5H2+WZDFkdfus7lk6dVCsA
	 SvQyvBVWfluxkv0XJZVp4wrVy3WZbOHQSyYSUTaJGpqrMoxXl+M5XdKsLNKPATKimgC2q
	 Cdr07lHfrTCfbLltlL0yBOuoT6zZqEGmvNs4S//KgYzgVSL/HqlJ9u/Oj2WLryOF4HJk8
	 cwA3i3HSWzE3scACaxwvYACqWYWtn55WT02gd/O0/AEEkISKA/0QH+/oN8W1lVA5DuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271803;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2IXKHlG0vxvN3IfmiL9pl89VhPV4baoehvg3yjOwaKU=;
	b=nE78Mdz9QN99RVBfeeGnzdE4lKWhqYyHPM++4UZ17z0o42uq4PvaEzE98EQXpscs8sJI
	 Z8aYz7mOG96uJilEj6jLt339ejlKcj0O9pq1lRMJqwy+IOx4OrAtH5BuvqSCMgiVFA2k9
	 4KV4CDe3pcAHdw99GKt5mJJz4tUeGJlsbdFHhg+cqeh+KUXcx02UbInA6sjlXINaeSHBo
	 0TNaVjdB6HYO1hacUhWy9hyDlI6oLU3M8TgfsoRodXFIpJXJZrGr/H+hWaP6RxsNhsB+E
	 iMtio8s8UamRdu3YC+Y7GN3magJtuqA3wpYZIz9P8nvTu6iP6y9+YUqoB563fCyQTEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5Dm60hT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906BF606A31A;
	Sat, 26 Dec 2026 07:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5Dm60hT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2AC61F000DA;
	Sat, 26 Dec 2026 07:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798271803;
	bh=2IXKHlG0vxvN3IfmiL9pl89VhPV4baoehvg3yjOwaKU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=k5Dm60hTTN72NF/4oc3p23KZAcM/pKV2FGUQXMBylmErIuOQVfU05bycBWGTJYKRp
	 9W5qjU8O9iuciwKyNrp4KJcWqpLpsNXoanyyK9oxNjRY4jrxAcPn1NZmiR09IxM1vr
	 Wutt7bBRsa9KbDZSW1en7AIBR2FqLzFzYD8MJE+vmS3EmnZbPOCfB/1uGoYr8qBTOi
	 aHcvw04V2GyH7BqUhtTNGs26yN8AwjfmFCRf1bEQiAhip6b2oCuf8GW05xUoizXa8N
	 86E5BETaqh8v0kYTbUQRLHx/4/sxMZWKN+ulI2DqR+zraV09tNB+fQG6x6nodOAZS4
	 UgGhiqk+q5RYw==
Subject: Re: [PATCH v20 net-next 1/5] net: dsa: motorcomm: initialize
 dsa_switch based on chipid
From: netdev-bot+sashiko@kernel.org
To: kyle.switch@motor-comm.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, mmyangfl@gmail.com,
 horms@kernel.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, david.laight.linux@gmail.com, ming.xu@motor-comm.com,
 xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com,
 sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Date: Sat, 26 Dec 2026 07:56:41 +0000
Message-ID: <179827180143.179043.15423311685460653295@kernel.org>
In-Reply-To: <20261222071251.3430711-2-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-2-kyle.switch@motor-comm.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message gives the wrong reason for moving the SMI
  realignment and chip detection out of yt921x_chip_reset().
- [Medium] The patch takes the SMI state-machine realignment
  (yt921x_reg_mdio_reset()) out of the hardware-reset path.
- [Low] The commit message describes changes against a prior state that
  does not exist in the tree.
- [Low] struct yt92xx_series (drivers/net/dsa/motorcomm/chip.h:520-521)
  declares the boolean capability flags dscp_prio_mapping_is_global and…

--

net: dsa: motorcomm: initialize dsa_switch based on chipid

This commit adds struct yt92xx_series to describe per-family
capabilities, plus a series table indexed by enum yt92xx_mode. A new
yt92xx_register_switch(), called from probe, fills the dsa_switch fields
from that table. The commit also moves SMI realignment and chip detection
out of yt921x_chip_reset() and into probe, and replaces the hardcoded
5000 with YT921X_AGEING_TIME_UNIT.

> yt921x_chip_detect() now resolves priv->series directly from the
> matched chip info instead of recomputing it from the major ID, and
> yt92xx_register_switch() derives the dsa_switch configuration from
> priv->series. This removes the need for a separate lookup path keyed
> on the chip major.

[Severity: Low]
Does this paragraph describe an earlier version of the patch? Before this
commit, drivers/net/dsa/motorcomm/ has no priv->series, no series table
and no lookup keyed on the chip major. Nothing was being recomputed, and
no lookup path is removed.

If this is a changelog between revisions, should it go below the ---
line instead?

Also, the new yt92xx_series_table[] has only a YT92XX_MODE_YT921X entry,
and every yt921x_infos[] entry uses it. So all chips still get the same
dsa_switch configuration. The subject says initialization is based on
chipid. Could the message say that this is preparation for a later
series?

> While at it, move the SMI state machine realignment and chip
> detection from yt921x_chip_reset() into yt92xx_register_switch()
> so detection happens before the hardware reset, and replace the
> hardcoded 5000 with YT921X_AGEING_TIME_UNIT.

[Severity: Medium]
Is "so detection happens before the hardware reset" accurate? Before this
patch, yt921x_chip_reset() already ran in this order:

    yt921x_reg_mdio_reset(priv->reg_ctx);
    yt921x_chip_detect(priv);
    yt921x_reg_write(priv, YT921X_RST, YT921X_RST_HW);

What changes is when this runs. The realignment and the CHIP_ID,
CHIP_MODE, EXTMODE and SYS_CLK reads move out of the .setup callback.
They now run in yt921x_mdio_probe()->yt92xx_register_switch(), before
dsa_register_switch().

The message doesn't mention these side effects:

- An undetectable or unsupported chip now fails probe with -ENODEV,
  where before it failed in .setup.

- Each time dsa_register_switch() returns -EPROBE_DEFER (for example
  when the tagger isn't loaded yet), the next probe repeats the
  realignment, the detection and the "Motorcomm ... ethernet switch"
  dev_info.

- The SMI realignment no longer runs before every RST_HW issued from
  .setup.

Could the message give the actual reason for the move? As far as I can
tell, it is that ds->ops, ds->num_ports and the other fields must be set
before dsa_register_switch(). Could it also describe the changes above?

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index 82f364986aebd..057459660183d 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c

[ ... ]

> @@ -2328,17 +2337,6 @@ static int yt921x_chip_reset(struct yt921x_priv *priv)
>  	u32 val;
>  	int res;
>  
> -	res = yt921x_reg_mdio_reset(priv->reg_ctx);
> -	if (res) {
> -		dev_err(dev, "Failed to realign SMI state machine: %i\n",
> -			res);
> -		return res;
> -	}
> -
> -	res = yt921x_chip_detect(priv);
> -	if (res)
> -		return res;
> -
>  	/* Reset */
>  	res = yt921x_reg_write(priv, YT921X_RST, YT921X_RST_HW);
>  	if (res)

[Severity: Medium]
With the realignment removed here, yt921x_chip_reset() goes straight to
the RST_HW write on every yt921x_dsa_setup(). Can that write reach an SMI
state machine that is out of alignment?

The comment above yt921x_reg_mdio_reset() says:

 * An SMI register access is 4 MDIO frames. An interrupted access leaves the
 * machine in an unknown state, and every following access fails or acts on a
 * stale address.
 *
 * The driver used to assume every access succeeds, and relied on manual
 * resetting when the state machine wedged. However, without a dedicated reset
 * line, the reset itself goes through the same SMI interface, causing a
 * chicken-and-egg problem.

The realignment now runs once per probe, in yt92xx_register_switch(). But
.setup can run more than once per probe.

In a multi-switch tree, unbinding any other member calls
dsa_switch_remove()->dsa_tree_teardown() for the whole tree. When that
member is bound again, dsa_tree_setup() calls .setup on this switch
without probing it again. A failed dsa_tree_setup() that is retried has
the same effect on members that are already bound.

Suppose an earlier SMI access, at runtime or during teardown, was
interrupted by an MDIO error. Wouldn't the next .setup then send RST_HW
into the misaligned state machine?

Should yt921x_chip_reset() keep calling yt921x_reg_mdio_reset() before
the reset?

This still seems to be the case at the end of the series. In "net: dsa:
motorcomm: Add support for Motorcomm YT922x", yt921x_chip_reset() still
starts directly with the RST_HW write.

[ ... ]

> @@ -2699,6 +2697,61 @@ static const struct dsa_switch_ops yt921x_dsa_switch_ops = {

[ ... ]

> +static int yt92xx_register_switch(struct dsa_switch *ds)
> +{

[ ... ]

> +	ds->assisted_learning_on_cpu_port =
> +		priv->series->assisted_learning_on_cpu_port;
> +	ds->dscp_prio_mapping_is_global =
> +		priv->series->dscp_prio_mapping_is_global;

[Severity: Low]
This isn't a bug with the current initializers, but struct yt92xx_series
in chip.h declares these flags as u32:

	u32 dscp_prio_mapping_is_global;
	u32 assisted_learning_on_cpu_port;

The struct dsa_switch fields they are copied into are 1-bit bitfields:

	u32			assisted_learning_on_cpu_port:1;
	u32			dscp_prio_mapping_is_global:1;

Only bit 0 survives the assignment. A future series entry that sets
either flag to a non-zero value other than 1 would silently turn the
feature off.

Could these fields be bool in struct yt92xx_series, or be assigned
with !!?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222071251.3430711-1-kyle.switch%40motor-comm.com
