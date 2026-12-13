Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124248;
	b=Ixibm/2PNEmwiRyiMev7GOKza69Zu2czKqGTqAu67m6SaJAOZBMw4spkNYY+owwhh+Z4
	 +i6y7qTf1q3LFDGintzcf2BY3d/mFDypDH1m6H3p2pmCZNBBRA+x8Bm0fbPaIlYaNxifw
	 1Fm3GslSP9NaUpSNDT/H6OtihVm6wuxCU0Ih3qp8I6vBJ2LXrOIsQgaFD92gS4hM8ONe9
	 Fc9/AaTfy+UYoPZZe/onvDyZRq0RMO6vrP1O78LYi/7WLiiUgpBfWu2RR+0hNfUm+cSOD
	 3x7YbWdp/RfkEktlzoDJFiLogluxzFxxFGFC6DU8Ez3OEvwnrec9WEWClPAwzVJYTZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124248;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bJg45hNbh0qZsnoFnpL4DZNaErcR9IlRev3kTwLJsGg=;
	b=DDJL4zOEIz1Xl7EEBG650sCWA9AEIK728h5g+4ps778OqCWiVKxdK8powMCIj/GTI4m1
	 U2DtM+cw68IxxtTXhAgRLrgGFvBtLhIDdWPTjxqCShYu/NoKa6mjIykwv1D4Lx+6CwuFG
	 J5ibZMPzKZciMWr6GIlFYmaAOOC7+GWf1sJm+obJ2JbeCT7Ybjs434ePvWNnqHPbGIQxE
	 ecw0bfZ9lG40q9bjOwsrV4xNQiVBsK1qLS3cx4UFRjkwbkB26jeTQxFQK2gJRL+olMbeg
	 lHz5pspEFa19UyFrDX/Vy3g5RWyFmvVsTouRBqfeGV+8mvAiwOpWTfRWaKb+pcCIzdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQtosjgA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA182606A31D;
	Sun, 13 Dec 2026 01:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQtosjgA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FE111F01562;
	Sun, 13 Dec 2026 01:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124248;
	bh=bJg45hNbh0qZsnoFnpL4DZNaErcR9IlRev3kTwLJsGg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MQtosjgAWi0l3W0S0CJUzXBEwA/GtMuQH1wt8/OPbKn/+w0ON+QJape9vHlpht3OF
	 H4erji7Qm4RsbnZvarc716MOqFRcDSREjBKvGY0yCZry2CG6u+sEfnP3erf3GZtBpe
	 PuWaw4KgFVfH0XmodWUBDh95D1akpxtXwo9LKgG0TfQAaE47t0EwtuwfAqc7KpbJfo
	 qB1XkgWyF+EkjzRr8GG13s1nbS0GL6+uxpuylqO8JPMHgc7c4wWCs/UTB0eqCxvV3d
	 qpKS0X59xJQsxsXQL/i9umrcnR7dHSd+PTM2KY2Ncxw3xtCwe8j3Gvi4kZ6OulsY8G
	 dmKPRBVEQDbBA==
Subject:
 Re: [PATCH net-next v18 04/13] dpll: add basic SiTime SiT9531x support
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 01:10:47 +0000
Message-ID: <179712424714.3136.12672632626288351637@kernel.org>
In-Reply-To: <20261211224841.8862-5-arouhi@sitime.com>
References: <20261211224841.8862-5-arouhi@sitime.com>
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

- [Low] The driver takes the part variant from two places and never
  compares them.

--

dpll: add basic SiTime SiT9531x support

This commit adds the I2C probe for the SiTime SiT9531x DPLL family. It sets
up a paged register accessor on a flat 256-byte regmap window and handles
the reset line, XO clock and supplies. It then identifies the variant from
the ID register.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> new file mode 100644
> index 0000000000000..dd3f8930f2e11
> --- /dev/null
> +++ b/drivers/dpll/sit9531x/core.c
> @@ -0,0 +1,357 @@

[ ... ]

> +static int sit9531x_supplies_enable(struct sit9531x_dev *sitdev)
> +{
> +	struct regulator *rails[ARRAY_SIZE(sit95316_out_supplies)] = {};
> +	unsigned int i, n = ARRAY_SIZE(sit95316_out_supplies);
> +	const char * const *names = sit95316_out_supplies;
> +	int rc;
> +
> +	if (device_is_compatible(sitdev->dev, "sitime,sit95317")) {
> +		names = sit95317_out_supplies;
> +		n = ARRAY_SIZE(sit95317_out_supplies);
> +	}

[ ... ]

> +	rc = sit9531x_read_variant_id(sitdev, &variant_id);
> +	if (rc)
> +		return rc;

[ ... ]

> +	sitdev->info = sit9531x_match_variant(variant_id);
> +	if (!sitdev->info)
> +		return dev_err_probe(sitdev->dev, -ENODEV,
> +				     "Unknown variant ID: 0x%02x\n",
> +				     variant_id);

[Severity: Low]
Should the compatible be checked against the variant ID read here?

sit9531x_supplies_enable() chooses the output rail names from the DT
compatible:

    if (device_is_compatible(sitdev->dev, "sitime,sit95317")) {
        names = sit95317_out_supplies;
        ...

sit9531x_dev_probe() sets sitdev->info, which holds num_outputs and
clkout_map, from the ID register alone through sit9531x_match_variant().

The entries in sit9531x_of_match have no .data. Nothing compares the
matched compatible with sitdev->info->id.

Take a SiT95316 (ID 0x31) described as "sitime,sit95317". It probes without
any message. It gets the SiT95317 supply list while using the 12-output
SiT95316 layout.

In that case the vddo0_1, vddo8, vddo9 and vddo10_11 rails are never
requested or enabled. The reverse case leaves vdds unmanaged.

Later in the series, sit9531x_pin_nodes_check() warns about output-pins
nodes whose reg is not in the detected clkout_map. That covers the output
layout, but supply selection still follows the compatible and the two are
never cross-checked.

Would it make sense to give each of_device_id entry the expected variant ID
in .data? Probe could then warn about or reject a mismatch, or pick the
supply list from sitdev->info.

> +
> +	rc = devm_mutex_init(sitdev->dev, &sitdev->multiop_lock);

[ ... ]

> +static const struct of_device_id sit9531x_of_match[] = {
> +	{ .compatible = "sitime,sit95316" },
> +	{ .compatible = "sitime,sit95317" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, sit9531x_of_match);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211224841.8862-1-arouhi%40sitime.com
