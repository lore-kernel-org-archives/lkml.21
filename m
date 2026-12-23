Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999057;
	b=NFORU/mC66+mX3SzsqM6budWsO1irjpHAc4wwxJbQnIzhJWjwJ2xPLw5BOn4YEJ6Vlb9
	 ntQyhy88xmCO+Tv7tRBIrJygAZ+4AR1s3H6owLRn7zKL/R/ZCr4oQoHA2Rx6eH/E7GJ0t
	 fh4EYdXRf+3Ril4dMAuNvt/FJOD9zbPqkl3iGTqzXzq8UwYZbxybMc1W/kRMUWTWV5SjD
	 +F3JsqXEO8+PvL0IL58LerIZJdEJ+5BED4WoTWreriNDPDV3sRNadfaAfPdQsHd2RkPkV
	 xD8hzgFL9B9EMvjEZPOVdHN97Lrf65oNZ8VG69EAfI2BePhANorh/L0D2Sm7Z2pO1cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999057;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HuDQLdRw7Y87wYqh7n6XpQ/udLcTXf8e/oXAKOMRDDY=;
	b=1UET7Z1lkezmJFeKXRBh040aEuTTuPJzWIY+RS2NhvvUtk4MlKOujX2ondp0uNJt/yay
	 bO9WOOXQoEYqqGLsGbgt6/WbWVdpPVnZ4f/4TNB/LnYfL+kO1AgFE3OsIP9/nznlEnFHE
	 maw7WRWPh9rGIl46079+hwsHMcsSEVBPaKL5/6A0Q0kLLM0GIw6rm3AwiwNaporfISqXo
	 i4mybUF8Eghv9ZK26P4zAxhazqk6r0vZfeAs31bHm0+FicyFp4UgaOl/JGj5EOcq+nU8V
	 o99Bmqnw6bzUX+vjKM7N00epLbc2PqUwLnr/BDpkpSeboBm653K4ANEXJZMNKrhKE5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqUfVT0I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5CF606A31A;
	Wed, 23 Dec 2026 04:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqUfVT0I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A510F1F000D9;
	Wed, 23 Dec 2026 04:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999057;
	bh=HuDQLdRw7Y87wYqh7n6XpQ/udLcTXf8e/oXAKOMRDDY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RqUfVT0ImOTzWQBSCl4jx8C9j428LwWShxtM0w0QtC4Bin/ADe+T1fFiZ3YEo2p03
	 /cudaPjh+NzOQyWib1r8LlUI1K7YD2AWf+LpIfrG5Nyd4Kyf82sPZYHFu7sTSC35QB
	 7yI1NUFoQdcMIZu8jFwYgEgt55y7hHHDTHcTmTqj0vgkNVennDLAXSJoSk/x+mWzWF
	 wwbWkJWrxNNUu0ws9KziXKRdzRZmzfN8/qEbhUKkKzLUdoJvmyMMUuSIl5iVi+KCGY
	 yt0RM1ATAbZQRZ5UGIQp5LG8x61fMLYxAYcS8QbXyyHJ0MKSm7TNamCyJ8Rtfrxing
	 B2HY2Z2U52Wlg==
Subject:
 Re: [PATCH net-next v19 04/13] dpll: add basic SiTime SiT9531x support
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 davem@davemloft.net, edumazet@kernel.org, horms@kernel.org,
 willemb@google.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 donald.hunter@gmail.com, lgirdwood@gmail.com, broonie@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 04:10:55 +0000
Message-ID: <179799905525.179043.15849161379027432968@kernel.org>
In-Reply-To: <20261218225925.63198-5-arouhi@sitime.com>
References: <20261218225925.63198-5-arouhi@sitime.com>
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

- [Low] Comments in drivers/dpll/sit9531x/core.c say the part can be
  bound by name through new_device.
- [Low] The kernel-doc of struct sit9531x_dev in
  drivers/dpll/sit9531x/core.h:45 describes @dev as "parent device".
- [Low] In Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml
  (added by the series patch "dt-bindings: dpll: add SiTime SiT95316…

--

dpll: add basic SiTime SiT9531x support

This adds the I2C probe for the SiTime SiT9531x family (SiT95316 and
SiT95317). Registers are accessed through page selection over an uncached
256-byte regmap window. Probe gets the reset line, XO clock and supplies
before it enables any of them, releases reset without a pulse, waits
TSTART and checks the variant ID against the named part.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> new file mode 100644
> index 0000000000000..5d19d9746ac46
> --- /dev/null
> +++ b/drivers/dpll/sit9531x/core.c
> @@ -0,0 +1,397 @@

[ ... ]

> +static int sit9531x_dev_probe(struct sit9531x_dev *sitdev)
> +{

[ ... ]

> +	sitdev->xtal_freq = clk_get_rate(xtal_clk);
> +	if (!sitdev->xtal_freq) {
> +		u32 freq;
> +
> +		if (!device_property_read_u32(sitdev->dev, "clock-frequency",
> +					      &freq))
> +			sitdev->xtal_freq = freq;

[Severity: Low]
Should the binding restrict clock-frequency to a 32-bit value so it matches
this read?

The binding sitime,sit95316.yaml comes from an earlier patch in this
series, "dt-bindings: dpll: add SiTime SiT95316 clock generator". In it,
clock-frequency has only a description and no $ref to uint32. Its type
then comes from the generic dt-schema definition. As far as I can tell,
that definition also allows a 64-bit (two-cell) encoding. I couldn't check
the definition in-tree, so I may be wrong here.

Suppose a DT uses clock-frequency = /bits/ 64 <...>. On an OF node,
of_property_read_u32_array() accepts the 8-byte property and returns the
first big-endian cell. That cell holds the upper 32 bits, which are 0 for
any XO below 4 GHz. xtal_freq would stay 0, and probe would fail with "no
xtal rate" on a DT that passes schema validation.

The same binding requires 32-bit cells for supported-frequencies-hz, but
it sets no such rule for clock-frequency. Could the binding limit it to
uint32, or could the driver accept both widths?

> +	}
> +	if (!sitdev->xtal_freq)
> +		return dev_err_probe(sitdev->dev, -EINVAL,
> +				     "no xtal rate: provide clocks=<&xo> + clock-names=\"xtal\", or a clock-frequency property\n");

[Severity: Low]
Can a device created through new_device ever get past this check?

The comment above sit9531x_i2c_id says "A board file or new_device names
the part". The comment on sit9531x_named_95317() says "the name a board
file or new_device bound it with". The name versus variant ID check later
in sit9531x_dev_probe() also assumes this path.

new_device_store() in drivers/i2c/i2c-core-base.c memsets the
i2c_board_info and fills in only the type and the address. The client then
has no fwnode or software node, so:

  devm_clk_get_optional(dev, "xtal")  -> NULL (clkdev lookup gives -ENOENT)
  clk_get_rate(NULL)                  -> 0
  device_property_read_u32(...)       -> fails, there is no fwnode

As a result, probe always returns -EINVAL here, after the supplies have
already been enabled. Only DT, ACPI, or a board file that attaches a
software node with clock-frequency (or registers a clkdev lookup) can bind
the part.

Should the new_device mentions be removed from these comments? The other
option would be a default or a parameter for the XO rate.

[ ... ]

> diff --git a/drivers/dpll/sit9531x/core.h b/drivers/dpll/sit9531x/core.h
> new file mode 100644
> index 0000000000000..8ebda010ed085
> --- /dev/null
> +++ b/drivers/dpll/sit9531x/core.h
> @@ -0,0 +1,74 @@

[ ... ]

> +/*
> + * struct sit9531x_dev - SiT9531x device instance
> + * @dev: parent device

[Severity: Low]
This isn't a bug, but is "parent device" the right description here?
sit9531x_i2c_probe() sets the field to the client's own device:

	sitdev->dev = &client->dev;

The devm, supply, clock and property lookups all rely on this being the
client device and its firmware node, not client->dev.parent (the adapter).
zl3073x/core.h describes the same field as "pointer to device". The wording
is unchanged at the end of the series.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218225925.63198-1-arouhi%40sitime.com
