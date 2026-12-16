Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431258;
	b=Dp6VEr/KJoY3Sxmlo9A+SlILN2INnHQgxat1htC24HXZb23LabaEG99c9VUV21AemcJ1
	 2Mj5I5U/NGULvg4njdDZUW0KkdhuIZxG6nqiMyqvcGA1aLXqwfg9R1MYmDj/a5mRP9E7V
	 1njtc14kqjBX4PJ3k/x9VMclHvktQSyPTqNep82ldYLldiggoXioP8m3P2XUsT7ncFuDe
	 W85ktr5UCT8diDApqolno/O317fZLXUdVsu+UF9qrV8lKCoP8MhoxnUjHpargotlqAAD4
	 A5/rUrF8jmXOfJPkNXEjXE0JebCvGdNzi9YpzOb9oISnR8XOxuYNTSdKt3YQCUEOnZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431258;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0FhszkT7p69FCBGoBTEP906sU9ZNdDVq1WM+Av5y0BQ=;
	b=sFQgfeUo9i1RyxJ1noGTm5Zt3zbzVxhjEYfAYIKNY3nPQY/UMKbeNDS+nlCCIdga2bld
	 K3k/sAuwpKt3TGMdas8GkgdhZMd7i2CBYzZ7K8o/Sccqy9Fd9lSjTblVYPRbgOhCM9HM8
	 hFvm2TfeC11Zebdq1FwxaLtJ0w7ylPTUo6W6mCERBBA1pa/C6BHNwCUTwAAwJjRGfa8qs
	 n/94JhV11WZ71ZW9qk/q+HtggCieoOOKsoKZH257vHrIMahBLAgiHVsRpm1LiaxKIhs1K
	 W1yDLT/wSCMizhEPdJHju9TL/Wu/Zan6lBUIP/DIUO7hj3nPFuPL+VIhgn6xDp2rW3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzrepRDC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23B4606A31D;
	Wed, 16 Dec 2026 14:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzrepRDC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520321F00936;
	Wed, 16 Dec 2026 14:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431258;
	bh=0FhszkT7p69FCBGoBTEP906sU9ZNdDVq1WM+Av5y0BQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fzrepRDCUuFkhGnd8TUmJsni0XpfC5KbMFiwEijf74QP1WweEOtXDi5q1xn++CH0u
	 JMWB/N/Ky1ezdZmIDmq5KXJwkY//abctdh80WI4uLq++vebOViIWAd7YtBNr11XYhE
	 vkTMLMlzDhZwaBrlR98KT3/23fGhIkF36RfPjZgnTTQBhQgH+bghXDispcaMg4PTxH
	 7I2n4ibZLrtKZd1mRPhhlKmGXzlaZTiD68QWvwKQeUlM70ZsyGRA+bpW9jnW41mcnz
	 sZAWDdpaIWh4slkDmKMXKI3tsKjoJZOXVCVSbZt6nKatEae55zLfBroD6p6e6AG6Ug
	 M91vKwSEUiiTg==
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: netdev-bot+sashiko@kernel.org
To: michal.gorlas@9elements.com
Cc: verdun@hpe.com, nick.hawkins@hpe.com, p.zabel@pengutronix.de,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 marcello.bauer@9elements.com, linux@armlinux.org.uk,
 tan.siewert@9elements.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 14:27:36 +0000
Message-ID: <179743125681.3136.18174532911063210337@kernel.org>
In-Reply-To: <20261215-umac-v3-3-8197af91cffb@9elements.com>
References: <20261215-umac-v3-3-8197af91cffb@9elements.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The binding in Documentation/devicetree/bindings/net/hpe,gxp-
  umac.yaml has no valid way to describe the UMAC that hosts the shared…

--

dt-bindings: net: add HPE GXP UMAC Ethernet controller

This adds a YAML binding for the HPE GXP UMAC Ethernet controller and its
MDIO bus. One UMAC connects to an external SGMII PHY through an internal
SGMII PCS, and that PCS sits on the NC-SI UMAC's MDIO bus.

> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
> new file mode 100644
> index 0000000000000..9cde099faaea9
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml

[ ... ]

> +allOf:
> +  - $ref: ethernet-controller.yaml#
> +  - if:
> +      required:
> +        - use-ncsi
> +    then:
> +      properties:
> +        phy-mode: false
> +        phy-handle: false
> +        pcs-handle: false
> +    else:
> +      required:
> +        - phy-mode
> +        - phy-handle
> +        - pcs-handle

[Severity: Medium]
How should a board describe the UMAC that hosts the PCS MDIO bus if
that UMAC is used for neither NC-SI nor an SGMII PHY?

This block allows only two forms for a UMAC node. Either use-ncsi is
set, or phy-mode, phy-handle and pcs-handle are all present.

The use-ncsi description says the property "implies that the physical
connection is present and should be used". The top-level description
says the PHY/NC-SI split is only "typically" the case. So boards
without the NC-SI connection seem to be expected.

On such a board, the second UMAC can't truthfully set use-ncsi. It also
has no PHY to point phy-handle at. The only schema-valid choice left is
to disable the node.

If that node is disabled, umac_probe() never runs for it, so
devm_of_mdiobus_register() never registers its MDIO bus. The
dedicated-PHY UMAC, using the driver added later in this series, would
then hit this path:

drivers/net/ethernet/hpe/gxp_umac.c:umac_setup_phy() {
    ...
	umac->pcs_phy = of_mdio_find_device(pcs_np);
	of_node_put(pcs_np);
	if (!umac->pcs_phy)
		return -EPROBE_DEFER;
    ...
}

It would defer probe forever, and dt_binding_check would still accept
the DT.

I couldn't find an in-tree GXP DTS with UMAC nodes, so I couldn't
confirm that a board like this exists.

Could the binding allow a configuration where the node only hosts the
PCS/MDIO bus? One option is to relax the else branch when the node has
no PHY. Another is to model the MDIO/PCS block as a separate node.

The binding text also doesn't say that one MAC's PCS can live on the
other MAC's MDIO bus. It doesn't say which ethernet-pcs@N address
belongs to which MAC either.

In the example, ethernet@c0004000 uses pcs-handle = <&int_pcs0>, which
is ethernet@c0005000/mdio/ethernet-pcs@0. Nothing references
ethernet-pcs@1.

Right now this relationship is only described in the commit message.
Could it be documented in the binding itself?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-umac-v3-0-8197af91cffb%409elements.com
