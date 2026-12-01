Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095929;
	b=hiwszoQ67M6oSSL6CQpq2L99TW4YWTljqTZzqax8agYc7214f5sHBUQtH60b79t4QK4n
	 wz4ih38nWzG5wm3D+RCzUE1zjmZ7R6FTZ8YM1JN5Gr5hrak89yJ2avmziw25LPBJ2/x+9
	 EPv9MTUh16WeIOf4CLNw56MwltAP7/VPBFL64lLyEfp9cA0yWVd9zFSPP5E6FRQnimRLx
	 TkJ5K/3K6Pr59Faj6/1RCI45S7xlaQ69zLyHkjrLkRc8Sgs7lwEgudiaoO0p4sbTTM2xm
	 XNSYHKplJ1jfeXMWJC3pYIxJLHh1ldADWp0D5Jq6FhDfrpljSsmRp0zsJRt8aH6tfCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095929;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kgXT4OXPVzZn5ffnSulxmcp1ZihxSCBoC3eA0glvgc0=;
	b=G5LnvroEZD0TAbPnuTz4XlwVtRHNNzEqY/weF5nPzQhnL2T65kL8PsFKcAzXr9mkyjo+
	 /sLBomnq7H1zMSI52TfprHjIgs6x94T17+5u2vurmdXii0FDkrJH6TFVYcP1+GMJryQcc
	 Przyvk340VhK0t2mrdjRezeanrFp0c/OsRwPtJSvB2t8OoPNeKcvLNM/svVA123V883ib
	 E1OVxKaPyPJxM1VLnd2AO/E13BflgzCCd8HoQLDBQ6ioetailwm8SpkjxB9pI9/beAzc6
	 W+XsUxWmSXtqGkcV6ibdB+wKrTWJssXFDlwXJBvJKxoZ00uKZDfPnRY8w5ZcAzTHRrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVacBgb8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C73606A320;
	Tue,  1 Dec 2026 03:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVacBgb8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1FD91F000C1;
	Tue,  1 Dec 2026 03:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796095928;
	bh=kgXT4OXPVzZn5ffnSulxmcp1ZihxSCBoC3eA0glvgc0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CVacBgb8wwQrlept3AGQv31myM7IAviaA9CrvSmvoWCJIeN8csBH2NAWHhBYcnvuq
	 XnARaDI5bxjZHkub+mpsCDV8KLDiV3orc8tUnRCKRhbMELO4FFWO8dEoz6JVp8ypFI
	 WBkrZ39b66uPlZIdL6pyR7RrcjYDptYWkhl1GnXXZkaMtakiVJo+dUWgxbFORCITHI
	 roFhkyGCgMw3z4m8CjApRQswFVngKo4EeEBul2wGyeSJE1EwoGqT1eoiT2gMO2+oxb
	 gczCNI7ioqm2QSZwQCRbIHAJI2BmVZ2VkYs/L7eMqvMqQT2zfTS1HQmOXRWhIb73xz
	 qBPgJpURkMt2g==
Date: Mon, 30 Nov 2026 21:32:06 -0600
From: Rob Herring <robh@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: krzysztof.kozlowski@oss.qualcomm.com, hauke@hauke-m.de, andrew@lunn.ch,
	olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, krzk+dt@kernel.org,
	conor+dt@kernel.org, matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com, woojung.huh@microchip.com,
	UNGLinuxDriver@microchip.com,
	jensemil.schulzostergaard@microchip.com, ansuelsmth@gmail.com,
	arinc.unal@arinc9.com, Landen.Chao@mediatek.com, dqfext@gmail.com,
	sean.wang@mediatek.com, daniel@makrotopia.org, marex@denx.de,
	john@phrozen.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next 2/2] dt-bindings: net: dsa: Flag unexpected
 ethernet ports
Message-ID: <20261201033206.GA4066057-robh@kernel.org>
References: <20261122160907.200727-4-krzysztof.kozlowski@oss.qualcomm.com>
 <179545031306.3135.11482802242328622537@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179545031306.3135.11482802242328622537@kernel.org>

On Mon, Nov 23, 2026 at 04:11:53PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 0 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The fix is incomplete because it skips a sibling DSA binding
>   that has the exact defect described in the commit message.
> 
> --
> 
> dt-bindings: net: dsa: Flag unexpected ethernet ports
> 
> Several DSA bindings reference dsa.yaml ports, use "additionalProperties:
> true", and limit their port node pattern to a subset of unit addresses.
> Because of that, port nodes with any other unit address pass validation
> without a warning. The patch drops the unit address from the pattern and
> limits the port reg value with a maximum instead.
> 
> [ ... ]
> 
> > diff --git a/Documentation/devicetree/bindings/net/dsa/qca8k.yaml b/Documentation/devicetree/bindings/net/dsa/qca8k.yaml
> > index 167398ab253aa..3840b336bdb93 100644
> > --- a/Documentation/devicetree/bindings/net/dsa/qca8k.yaml
> > +++ b/Documentation/devicetree/bindings/net/dsa/qca8k.yaml
> > @@ -75,13 +75,15 @@ patternProperties:
> >      type: object
> >      additionalProperties: true
> >      patternProperties:
> > -      "^(ethernet-)?port@[0-6]$":
> > +      "^(ethernet-)?port@":
> >          type: object
> >          description: Ethernet switch ports
> >  
> >          $ref: dsa-port.yaml#
> >  
> >          properties:
> > +          reg:
> > +            maximum: 6
> 
> [Severity: High]
> Was renesas,rzn1-a5psw.yaml left out of this conversion on purpose? It
> looks like it has the same problem the commit message describes. It
> references dsa.yaml ports, its ethernet-ports node uses
> additionalProperties: true, and its port pattern still limits the unit
> address:
> 
> Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml:
> 
> allOf:
>   - $ref: dsa.yaml#/$defs/ethernet-ports
> ...
>   ethernet-ports:
>     type: object
>     additionalProperties: true
>     patternProperties:
>       "^(ethernet-)?port@[0-4]$":
> 
> Under a renesas,rzn1-a5psw switch, a node such as port@5 or port@7 does
> not match this pattern. It does match the generic
> "^(ethernet-)?port@[0-9a-f]+$" pattern in dsa.yaml, so only the generic
> dsa-port.yaml checks apply and it passes validation. This hardware only
> has ports 0-4 (4 ports plus 1 CPU port).

Yes.

> 
> Would the same change used here for qca8k.yaml work for that file too,
> i.e. "^(ethernet-)?port@" plus reg: maximum: 4?
> 
> nxp,netc-switch.yaml has a weaker form of the same gap:
> 
>   ethernet-ports:
>     type: object
>     patternProperties:
>       "^ethernet-port@[0-9a-f]$":
>         type: object
>         $ref: dsa-port.yaml#
> 
> A node named port@1 (no ethernet- prefix) or ethernet-port@10 does not
> match this pattern. Instead it matches the
> '^(ethernet-)?port@[0-9a-f]+$' pattern in ethernet-switch.yaml, which is
> reached through $ref: dsa.yaml# and only applies type: object.
> 
> Such a node skips the NETC port schema, including dsa-port.yaml and its
> unevaluatedProperties: false, and passes without a warning.
> 
> Should this patch cover nxp,netc-switch.yaml as well?

Yes.

There's a whole other class of schemas here that don't put any 
restriction on the port numbers. Maybe they should, but doing so 
requires knowing how many ports there are. But that would be a separate 
improvement rather than fixing what looks like a constraint on number of 
ports but in reality isn't doing anything. And that could get messy when 
you have several variants with different numbers of ports covered by 1 
schema.

Rob
