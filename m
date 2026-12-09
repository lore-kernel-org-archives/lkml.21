Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842485;
	b=3OQcuqxs5vltOBq3ufA5vpUssEQFZQOaeh8+PoijP/HVBliMuYcNoYXgwhhTdad6PkPz
	 4IajKqAjnvO35RUPQI2VdUUvW3/i2V8PUkybGcsSuekU9h9dLskgiFavInEAIGZvfQwTe
	 t1Y7E8yhCQpVIFYsBZry06F4VXKCuRgvdI/+RQPiZ1nJ7Xfr5OxIyltNe6UiZ4TxLADZy
	 Y+FIpzcZZcQiqpLStmrAzrt90IoxEcyqSZ5AHJy71GM650fM3S9t65y1FQg63Cm+rw54G
	 XgwMtajb4y+NqX5xIbzNxvbXsFeYmiCm4tVDD9/3QdonxGo7+trc5wZY/JGgUZnQy8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842485;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YwYo4PQu98h4PzCApF6vlsVMli6CBz+miyTrY9uXn0Q=;
	b=TtxDQl+oRhlYT7x40GrXWoP2SWEGWuYt7z78HV3SH/2W+TYp1LXS/K0UJVov7BQWi9nt
	 Ee+jp6es7tqvkAE6tH1kk66kd/eP3GDqdbxIzbyvmHs4hq9KxN1349cZb9X9yYVPGsid5
	 nmZf26yFa9anqYVFNkZA+dcoWOnflb20roh+OiOs06qM3pGHgKN9LjYRr1m2lQY1UJHbB
	 6Q+Zn+9jQ5J3bXyMc6gHcPGx4GJaYStzlZWtqYPpB2iJMv2WinSXbEtUAwl+Hhfm1X/Nk
	 v7r9XokZ157AOGYK8ezei/kTmV/vdONMew4nkJNcbD24wJiHSPlqMGMJkRFobcDJ9aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+FD3Vn8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B82606A325;
	Wed,  9 Dec 2026 18:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+FD3Vn8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 411881F00A10;
	Wed,  9 Dec 2026 18:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842485;
	bh=YwYo4PQu98h4PzCApF6vlsVMli6CBz+miyTrY9uXn0Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=U+FD3Vn8oFkNGIkwqjqxUUQdhr7GflF/wiqUEfgp93X2aoP81R7jmTURnowUZjlDx
	 yqXFoS9P/JvzlPjUCNopwy54+ccdg2VuBg/FrZUK8XsquN0hida3tmd/50VlzkX6w5
	 drfaW4ZtZClyqtbLDgFz/wWDQMDkGXjwCpQoD2iJG5yZUW/BNSHttZ2u+Xd+DcVeNL
	 wmOjbAXoezJExztYQepivvOB3BVUCF3Dncl6KV+fOxz63/NGtGu+dSZNE4tWiix/NY
	 NRcyi/Hz8H7aKfFmcvUpSRzJuWppXeKyJYVFB+tZMqfWHruGbaQyl+adVFxhzKBqEv
	 a1F/lronLg7VA==
Subject: Re: [PATCH net-next 3/5] dt-bindings: net: add HPE GXP UMAC Ethernet
 controller
From: netdev-bot+sashiko@kernel.org
To: michal.gorlas@9elements.com
Cc: verdun@hpe.com, nick.hawkins@hpe.com, p.zabel@pengutronix.de,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, marcello.bauer@9elements.com,
 linux@armlinux.org.uk, tan.siewert@9elements.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 georg.hackel@9elements.com
Date: Wed, 09 Dec 2026 18:54:43 +0000
Message-ID: <179684248377.3148.800430712292196465@kernel.org>
In-Reply-To: <20261205-umac-v1-3-0796aa6e51c7@9elements.com>
References: <20261205-umac-v1-3-0796aa6e51c7@9elements.com>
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

- [Low] In Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml, the
  `use-ncsi` `then` branch (lines 23-27) forbids `phy-mode`, `phy-…

--

dt-bindings: net: add HPE GXP UMAC Ethernet controller

This adds a YAML binding for the HPE GXP UMAC Ethernet controller and its
MDIO bus, including an internal SGMII PCS child node. One UMAC reaches an
external SGMII PHY through the PCS. The other uses NC-SI, which is selected
with the use-ncsi property.

> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
> new file mode 100644
> index 0000000000000..9cde099faaea9
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
> @@ -0,0 +1,156 @@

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

[Severity: Low]
Should the deprecated aliases of phy-handle be rejected here too?

ethernet-controller.yaml, which the $ref above pulls in, defines:

  phy:
    $ref: "#/properties/phy-handle"
    deprecated: true

  phy-device:
    $ref: "#/properties/phy-handle"
    deprecated: true

The binding ends with unevaluatedProperties: false. Anything the
referenced schema evaluates is accepted unless it is explicitly forbidden.
So a node with these properties looks like it would pass
dt_binding_check:

    use-ncsi;
    phy = <&ext_phy0>;

That conflicts with the rule that an NC-SI MAC has no PHY link.

Further down, the binding already blocks the phy-mode alias with
phy-connection-type: false, but phy and phy-device get no such treatment.
Would adding phy: false and phy-device: false, next to
phy-connection-type: false, close this gap?

The then branch also doesn't name pcs-handle-names. It may already be
rejected in the use-ncsi case, though, because ethernet-controller.yaml
has this rule:

  dependencies:
    pcs-handle-names: [pcs-handle]

> +    else:
> +      required:
> +        - phy-mode
> +        - phy-handle
> +        - pcs-handle

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-umac-v1-0-0796aa6e51c7%409elements.com
