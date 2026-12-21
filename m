Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879647;
	b=gb9fM/vx775SrKLwQU0/sm+X5a7NOC8QVvQbyExZMvQdB0dOt/xdi2qNDQoYihSmiTiv
	 fzm9qvHwG33iy48+FcKcsilmezlHRCDnyvgSi+1YWOL/llR0BmD20eTTcPNNfCgg1IUCZ
	 B09a+ZZXNKULwY6/lfqogt6eShPiD/CTbZhsKPi1DNkXj2CMjenA92IWO2wSCynwQ7Zz/
	 S89Ui6K1A1O1/jsmWONlwIlScRjehdF0X8CdSL9xtjcPV3irNIXlsjkaLv2XBmGMbv1sz
	 MYXl0fA/4fpunGE3jyBB4i69khzxeuJSvai+wr7fOJRAdoBELjqWCvqWfp+CG0syiPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879647;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WfYRY/BO2rC9mfjhoGJjju+KWRPadHNEzjbaZSJMHRo=;
	b=ky7H2dJQfqnNAWY/Ryi19MXT/GkyLwEq2wQe6nLszx7os5BAZ9YoWcKNNzF2jmAnsbyz
	 ewvk4u3pC6ERBjVlxQ2kkvJG2ovcnXpZTnZxKHOX5eBk5DwJAJE9Vq5ke+gejogxO0bv7
	 NN0YwsvqrAH9EDnbnh0uMGazqK/8cg6+Yz7LqnvlYdyech97dEN491nWLgpkg0lH+D/Ii
	 EGuUoAqUC51jCCecQ6TNXKus0PmpX/1p26P14m1gyhB3EM+LD+CgJwNn1VS9rheVbKOYI
	 61D8WMUGIExVtFTYgubWNJ/iPHxbHIXER0rYzsX61jH327IVuVspy3uDMk7Rkh8bmpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFhPMIgI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D173C607350E;
	Mon, 21 Dec 2026 19:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFhPMIgI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C6A71F000DD;
	Mon, 21 Dec 2026 19:00:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879647;
	bh=WfYRY/BO2rC9mfjhoGJjju+KWRPadHNEzjbaZSJMHRo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cFhPMIgIvfiuuDW3/atZFzXl2V0OBJeTTIx2iDr2zYblhnnoCSY6WSIpsnfgqGZBn
	 tikaYiEXbF4tmBrkNCF2bq2AMqmxJ7CiytgBmRnrZV/6aqu2m+jRzkYAqO7IqKkOJ1
	 5StSiExLfHgAcDOQvVQVnWNUf+CbtXgD7O/0i8IHapxJ2bzUcb79H0kJqOj1Ujt4jo
	 Ai/ZCLN+hWOpSUocBeUN0LlLQKw7AqeTypxkfAKydGh6MSAIJZoYlu5VGbZR+ks0M6
	 wSW/Z00+EkvDhBaEtEChNfOADwavp38yXvVsTE86xe+b+6kImh3XUAujQLyjFvy8Ff
	 SeKgJBLXETDcA==
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: netdev-bot+sashiko@kernel.org
To: michal.gorlas@9elements.com
Cc: verdun@hpe.com, nick.hawkins@hpe.com, p.zabel@pengutronix.de,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 ratbert@faraday-tech.com, marcello.bauer@9elements.com, linux@armlinux.org.uk,
 tan.siewert@9elements.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 georg.hackel@9elements.com
Date: Mon, 21 Dec 2026 19:00:46 +0000
Message-ID: <179787964602.3147.1865819792049186051@kernel.org>
In-Reply-To: <20261217-umac-v4-4-5b09ed224277@9elements.com>
References: <20261217-umac-v4-4-5b09ed224277@9elements.com>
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

- [Medium] In Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml,
  the SGMII PCS used by the PHY-connected UMAC is described only as an…

--

dt-bindings: net: add HPE GXP UMAC Ethernet controller

This adds a YAML binding for the HPE GXP UMAC Ethernet controller and its
MDIO bus. Each internal SGMII PCS is described as an ethernet-pcs@N child
of a UMAC's mdio subnode. An if/else on use-ncsi then decides whether
phy-mode, phy-handle and pcs-handle are forbidden or required.

> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
> new file mode 100644
> index 0000000000000..29e0277af8c98
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
> @@ -0,0 +1,151 @@

[ ... ]

> +    patternProperties:
> +      '^ethernet-pcs@[0-9a-f]+$':
> +        type: object
> +        description:
> +          Internal SGMII PCS bridging a GXP UMAC to an external SGMII PHY,
> +          accessed through a Clause 22 register set. The internal SGMII
> +          PCS used by the PHY-connected UMAC sits on the NC-SI UMAC's MDIO
> +          bus, which shares that UMAC's reset. The NC-SI UMAC's MDIO holds
> +          two SGMII PCS.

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
How would this binding describe a board that uses only the dedicated-PHY
UMAC and has no NC-SI wiring?

The PCS for the PHY-connected UMAC can only be described as an
ethernet-pcs@N child of the other UMAC's mdio subnode. The MDIO bus has no
node of its own.

The if/else above also requires every enabled UMAC node to either set
use-ncsi or provide phy-mode, phy-handle and pcs-handle.

Suppose such a board sets status = "disabled" on ethernet@c0005000. Its
mdio child and int_pcs0 are then never populated.

The driver in this series (drivers/net/ethernet/hpe/gxp_umac.c) looks up
pcs-handle during phylink setup like this:

    umac->pcs_phy = of_mdio_find_device(pcs_np);
    of_node_put(pcs_np);
    if (!umac->pcs_phy)
        return -EPROBE_DEFER;

With the PCS node never populated, ethernet@c0004000 would defer its probe
forever.

The other option is to keep ethernet@c0005000 enabled and give it a false
use-ncsi. The driver would then register an NC-SI device and call
ncsi_start_dev() on an interface with nothing connected.

Without use-ncsi, the node would need a made-up phy-handle and pcs-handle
to pass the else branch.

The commit message says:

    The PCS sits on the NC-SI UMAC's MDIO bus, which shares that UMAC's
    reset.

It does not say that every board using the first UMAC then has to enable
the second UMAC and declare it as NC-SI.

DT bindings are ABI, so this layout would be hard to change after merge.
Could the MDIO bus and PCS be described on their own? Another option is a
schema that lets a UMAC node exist only to host its MDIO bus, without a
netdev role.

Neither of the later patches in the series (the driver patch and
"MAINTAINERS: Add HPE GXP UMAC entry") changes the binding layout.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-umac-v4-0-5b09ed224277%409elements.com
