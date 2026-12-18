Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576080;
	b=VeLSI94c8cGtddsSloHkuZPVnstsVWj52kkTBvZUMu0k7nDK//8Fr5pg48vUCg0n9OYT
	 +7MpCtXDDPQlrIbO7aOHNWyaf7mBk048VTewCfADHIJmDcE2dNqZFVvKLtwy4fu3yLyZI
	 V0UE6gd1ljlmwzK6se+9X9jqNfJ4snz9z9KWAc8jj9Ai1OeD2kS+W/cTn6kAjdLXeiLrc
	 J2WjUIHprmvTGCVDK/1g9hhVnAXwWHsFpsi4TAnZxzZ5hByMdkxlRBv9WUPT8e10dhLBR
	 xu+W1UvgYm0278reKn4AtqvEticMIVc1eFn8ZqMpKmVjrmScfNo/U/NKuobCCzVIVYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576080;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WDSx6KD3g327l9PoVXpXFZQ88qS/z0W1ocOIC1nV6XQ=;
	b=g3iJM3kJvZo7yLiyVD5od63ANs9BEIGj0f4S5S3r1LFwk5wKGo5L1UJpX1rhhDjeQJwy
	 hRpu79BxSV9BJ2rww2kHPwGx1az39kRND7/n92L2QkcjpnZnnwwRaIiYHIhuQpg7QJIng
	 zSRmcp+7WqQOMjSExWPJ3jmSaOfPpLoV7k5uodgCpxd3qgK5a22ZpBnWe+d7UINJoKWjg
	 yiT6suzWAFTHhyqTjtGak88SFSO7M28DM0NtZkGHNxO4wFMz9c4aU1ecJ1L7xb1L5dpIf
	 S+9wmZQa3SQeL2p/0EvNzC6uVBiNSBVenBeYRXM1mOnrUSNOXY0p/d9QU+IJzKuUvFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDJTR7Z0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67314606A32D;
	Fri, 18 Dec 2026 06:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDJTR7Z0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97541F000D9;
	Fri, 18 Dec 2026 06:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576080;
	bh=WDSx6KD3g327l9PoVXpXFZQ88qS/z0W1ocOIC1nV6XQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gDJTR7Z0BegRat/4n5wlIcnWWMchXhZarvjehC6Ntp8jTGIgBBZEML0b47CnsyTOj
	 kJ1DA7zF65x/D59MnWDHFt/Wz5KNSRZS31MbrK/7rg3olNkDiRQVQNJ8g4L5vcY2rd
	 mFjkhYJ4UwN2z4tDpXRVJV8HdZF9tlBk4T3KIKLG+JzmPpYe2Di/1loqa2yT4ZXEcy
	 IGFCSbY3K2zR7szQ+6OXBr3r7cPIXHkTjULoVusoqwbY2cDtOYFvwwiVVRYKYLssJF
	 Ps0rZHcp/srjkULS+eve5hbSCNiaGBK1JVYQ6eTShmTEDSeEPCSNYHcQNMvXxBeaOw
	 ++mU5G4+v13tA==
Subject: Re: [PATCH net-next v19 1/6] net: dsa: motorcomm: initialize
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
Date: Fri, 18 Dec 2026 06:41:18 +0000
Message-ID: <179757607819.3147.14807482633590927221@kernel.org>
In-Reply-To: <20261215064004.2133749-2-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-2-kyle.switch@motor-comm.com>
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

- [Medium] This patch takes the SMI state-machine realign
  (yt921x_reg_mdio_reset()) out of yt921x_chip_reset() and puts it in…
- [Low] Chip identification is now done twice, against two independent
  lists of supported chips.

--

net: dsa: motorcomm: initialize dsa_switch based on chipid

This commit replaces the hardcoded dsa_switch setup in yt921x_mdio_probe()
with values from a new yt92xx_series_table[]. The series is picked in
yt92xx_register_switch(), which reads YT921X_CHIP_ID at probe time and maps
the major through yt92xx_series_lookup().

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index 82f364986aebd..5a811b53ad0a1 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c

[ ... ]

> @@ -2328,13 +2328,6 @@ static int yt921x_chip_reset(struct yt921x_priv *priv)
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
>  	res = yt921x_chip_detect(priv);
>  	if (res)
>  		return res;

[Severity: Medium]
Is it intended to drop the SMI realign from yt921x_chip_reset()? The commit
message says "behaviour is unchanged". It does not mention that the realign
moved from the reset path into the probe-only yt92xx_register_switch().

Commit bc686737f555 ("net: dsa: motorcomm: Resync SMI slave before register
access") put the realign in the reset path on purpose, before the first
register access. The comment above yt921x_reg_mdio_reset() explains why:

 * An SMI register access is 4 MDIO frames. An interrupted access leaves the
 * machine in an unknown state, and every following access fails or acts on a
 * stale address.
 ...
 * chicken-and-egg problem. Furthermore, the driver verifies the chip id before
 * firing the reset, so the reset can never be triggered reliably.

With this change, the .setup path reads YT921X_CHIP_ID without a realign
first:

yt921x_dsa_setup()
  yt921x_chip_reset()
    yt921x_chip_detect()
      yt921x_reg_read(priv, YT921X_CHIP_ID, &chipid)

DSA can call ds->ops->setup again without re-probing this driver. Take a
multi-switch tree. When another switch is removed, dsa_switch_remove() calls
dsa_tree_teardown(). When that switch probes again,
dsa_switch_probe()->dsa_tree_setup() runs .setup for every switch in the
tree, this one included.

Suppose the SMI state machine wedged at runtime, for example after an MDIO
error in the middle of an access. Wouldn't that re-setup now fail in
yt921x_chip_detect() with -EIO or -ENODEV? Before this patch, the realign
would have recovered it.

This still looks the same at the end of the series. yt921x_chip_reset()
still starts directly with yt921x_chip_detect(), and yt922x_dsa_setup() from
"net: dsa: motorcomm: Add support for Motorcomm YT922x" goes through the
same path.

Could the realign also stay in yt921x_chip_reset()? If realigning only at
probe is enough, could the commit message explain why?

> @@ -2699,6 +2692,77 @@ static const struct dsa_switch_ops yt921x_dsa_switch_ops = {
>  	.setup			= yt921x_dsa_setup,
>  };
>  

[ ... ]

> +static const struct yt92xx_series *yt92xx_series_lookup(u32 major)
> +{
> +	if (major == YT9215_MAJOR || major == YT9218_MAJOR)
> +		return &yt92xx_series_table[YT92XX_MODE_YT921X];
> +	else
> +		return NULL;
> +}

[Severity: Low]
This isn't a bug, but the commit message calls this "a data-driven lookup
from the chip info table". The supported majors are hardcoded here, though,
and yt921x_infos[] is not used.

yt921x_chip_detect() still reads YT921X_CHIP_ID again during .setup and
matches the major against yt921x_infos[]. So there are two separate lists
of supported chips. There are also two CHIP_ID reads: one in
yt92xx_register_switch() at probe and one in yt921x_chip_detect() at setup.

The two lists could drift apart when a new chip is added. Probe could then
return -ENODEV for a chip listed in yt921x_infos[], or setup could reject a
chip that probe accepted. Later in the series, the YT922x patch already has
to add YT9224_MAJOR here separately from yt921x_infos[].

Would it be simpler to reference the series from struct yt921x_info (for
example with an info->series field), so the chip is looked up only once?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215064004.2133749-1-kyle.switch%40motor-comm.com
