Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348731;
	b=awXyDpjSqc5isFK6/RkQcxT04XdudRni0IH6eW62E/TErPWlEFerwKqnFOUL/YtLqanp
	 xvxx67h1xG8nyUnCvCmTI9B4D8QrMFGv7rlsrCGki9kFcFud2Pv+1DWU5nQc1fHZ3DalR
	 3MkMjTfWWi1umVhOp/RXxbPoaspVzbGpHPbNIi7cMD1UNC0vncmNEPtK1fB2wOdobS/v0
	 0m/ATekwSzovUG0iup1OG9+Jv04RHspk3+BffuWCGcLrkb/dve8HhaSO/QqcjJIvHDMO5
	 3nA5P+fuofCRu/FoXh4dEj5N1K+HxmbIb11cHWi6cNmsmt29WJaksLWVg3cOAETT4+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348731;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gAImMfukq7WjO+gggn6HXzXTdminz8SC3Od14B9tfvc=;
	b=s0jtnsTG6yfikhrcZh54Amd+4D6H3FpbIuMLfd8mtz3VrBmRcHpqkkCGV6BqsPR9Di2r
	 BwQWmgkKXfUWQK8M52Zy/lK7AbBiKjcKUf8hSjMGH/vtF2wFku4TJ6nN1MhQzwUJDFovB
	 K3deLcCKCVXY6jBLRA8qSU6KSfisQVWTexkQpaKHLBILwjRrX8nszNvfm1gAYwfzadJH2
	 EZfbubt3CVXVwL6HTjDmGK6l21HT//jXaEkR4Vox5OTCUM282vLg4bob7j8oqCon3i8Rw
	 MIdEAZoTg7HVS7rfCbHq8KuWgEANzcDC6G0PYn0DO2SYnfqdiyOiPzKjcAYHnL4idDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L/OqXsdC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF7B606A31D;
	Tue, 15 Dec 2026 15:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L/OqXsdC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEAA21F01564;
	Tue, 15 Dec 2026 15:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348731;
	bh=gAImMfukq7WjO+gggn6HXzXTdminz8SC3Od14B9tfvc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=L/OqXsdCwO35DL2V7nrVzRaNmZJqJArCTzN//UfwzJdoED/wYWYUQ6eutqFIC1kPa
	 NmYMxa8gM1En8OvNelG4x9GDI3QEG/p9ZTXTF0bXK9CQObVDUclRH1N6gdga6+X6FA
	 DiXIIs2GQXOv1KzpWFthpiXg1Y6QJ27iN4il0xt2WLJ6mIQNR/IFGq8OWjKtg/msj+
	 9bjN6mmRfAsavd3OtvqC7zvrZYljJ2Z2eKaMMW2Bmu3CumUjBlwciiadTXqbsrAQ1H
	 oUomysyRu9vY8zJb+qGS/SkYrEzivdQ2dbD8VFhO08pco4XEhErUdWWzoWJ3lbc5QE
	 XhB2wW4JGxozg==
Subject: Re: [PATCH net-next v9 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
 controller
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 andrew+netdev@lunn.ch, willemb@google.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 15:32:10 +0000
Message-ID: <179734873034.3136.2886018986054571639@kernel.org>
In-Reply-To: <20261211-b4-cs7542-mdio-v9-1-a51569316896@gmail.com>
References: <20261211-b4-cs7542-mdio-v9-1-a51569316896@gmail.com>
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

- [Low] In the clock-frequency property of the new binding, the
  description says the value must be nonzero ("Desired nonzero MDIO bus…

--

dt-bindings: net: Add Cortina CS7542 MDIO controller

This adds a YAML binding for the Cortina CS7542 Clause 22 MDIO controller.
The controller takes an APB clock that feeds a 16-bit MDC divider. The
binding documents how the optional clock-frequency property works with the
divider that firmware leaves set, and it disallows suppress-preamble.

Link: https://lore.kernel.org/all/96af4cef-4028-4681-b7d1-f7874af9c272@lunn.ch/

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
> new file mode 100644
> index 0000000000000..bdf8941702563
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml

[ ... ]

> +  clocks:
> +    maxItems: 1
> +    description: APB input clock
> +
> +  clock-frequency:
> +    description:
> +      Desired nonzero MDIO bus clock frequency in Hz. The lowest achievable
> +      frequency depends on the APB clock and the 16-bit MDC divider. If
> +      omitted, a nonzero divider configured by firmware is retained. If the
> +      divider is zero, the default is the fastest rate at or below 2.5 MHz.

[Severity: Low]
The description says the value has to be nonzero, but nothing in the
schema enforces that. Should this have a "minimum: 1"?

The clock-frequency property in the referenced mdio.yaml only has a
description and no range:

Documentation/devicetree/bindings/net/mdio.yaml:
  clock-frequency:
    description:
      Desired MDIO bus clock frequency in Hz. Values greater than IEEE 802.3
      defined 2.5MHz should only be used when all devices on the bus support
      the given clock speed.

So a cortina,cs7542-mdio node with clock-frequency = <0> passes
dt_binding_check, even though this binding's own text forbids it.
writing-bindings.rst asks for device-specific constraints to be written
in the schema, not only in the prose.

The driver added later in the series rejects zero at runtime in
cs75xx_mdio_probe():

drivers/net/mdio/mdio-cs75xx.c:cs75xx_mdio_probe() {
    ...
	if (ret || !freq)
		return dev_err_probe(dev, -EINVAL, "invalid MDC clock rate\n");
    ...
}

That means there is no divide-by-zero. The bad value just shows up as a
probe failure at boot, when it could have been caught at schema-check
time.

> +
> +  suppress-preamble: false
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-b4-cs7542-mdio-v9-0-a51569316896%40gmail.com
