Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294721;
	b=EvPERN23f7CBvnYKD2/WhSWZucDXhRVlQ4VIPbpHCQkAA8IIsN9TR0OJfXxrxJZBP1c6
	 pOCRvrBkMjcW+Zq2rFYSIL7nd0+4hgCPvLuLBZFPF5gbIWU5w1iy7bgZvz2O8433zhFkP
	 72VllWWs5BunogCSn2N3N9ofud60b6oddynSRhWZMQoG5f8n+jNpZgluKD3QeklvHs4eQ
	 W2QWGL516y8zF4k1jQ3k3j+WBNwc7yfzvJY7ddsJpbZaOnFRHiq6bNVIiOBwYe8/BaqzJ
	 9kKrN2kJZf3aTf2DE65K5VcwdE5Gjk5eXqOsis7L6e0zMa4WZ+yktgejeSGQL62coiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294721;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6RPODB/zsFMO5JUIrGEwG4+nmUDCwYYT9erdryJ9F00=;
	b=E7igqIjaZNykOjgygmkrfAJaSCOluvR0XMZwUvz75uFY5ex94LbbCyR8x6EFg6N0gCSM
	 em8ZX8pUMXO4AI5EXEF21fucIgSXFrEl9+rtLLqvMoH5ZD2aRq4U9rHQrSHxo45kLx28Z
	 MzDMqT9oQyEwbbwVzBTjYdtvTyJNKkCHz2I0ZbWT1gUwTSW4X4YzerHqqSulOB5g4gEMz
	 9VDhw1RLdHwTvViIucoKndSQnG2XO0YF6twYz4b3IS7K13KB/+PIgpEJKH7mF5700nYPQ
	 lwoUroshkB6ClL89UVSFpv9DLI5mpuDRg1CyCkjv+f8gs14GFQfMrOnl/6/7O5S81Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AoJ3pFHN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B393C606A339;
	Tue, 15 Dec 2026 00:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AoJ3pFHN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 760311F0156F;
	Tue, 15 Dec 2026 00:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294721;
	bh=6RPODB/zsFMO5JUIrGEwG4+nmUDCwYYT9erdryJ9F00=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AoJ3pFHNuH01owier4QLLoqbbb93/CkvStgjLLRhqf/BGN6OFyJOFR4XA/Xsu6DbU
	 RgvxwcqgIWUOMgMs+1bom6+CEhNOUPQgZtLJKtS+nsPTdFF4lSbaTBwL13ivyJZM2k
	 eFbCPjDewoqSyZF0JW2+z2rGayw4HIVQpkDDOLgNgCAkMj2v8tnnqMImlg7j4S+AAf
	 N0kOmJ1YCMZIZQyxwJO/1GkTAWBgLW2QB8+SyvpPu87Xh8h3PMkGgGLsLEKSB4bYZg
	 SYpedZqmbR75/PJsrS5UDpKBXjkCAvH0kQ6oQ9flMezQau+3Hezb8StDnNZ1dJmNMj
	 2fAg3DaTJwkQA==
Subject: Re: [PATCH net-next v2 3/5] dt-bindings: net: add HPE GXP UMAC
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
Date: Tue, 15 Dec 2026 00:31:59 +0000
Message-ID: <179729471997.3136.2198034614285024440@kernel.org>
In-Reply-To: <20261210-umac-v2-3-a046cb62323c@9elements.com>
References: <20261210-umac-v2-3-a046cb62323c@9elements.com>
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

- [Medium] The binding sets up a dependency between the two UMACs but
  never documents it, and the schema cannot describe every board that…

--

dt-bindings: net: add HPE GXP UMAC Ethernet controller

This adds a YAML binding for the HPE GXP UMAC Ethernet controller and its
MDIO bus, which is the BMC NIC in HPE ProLiant Gen10 and Gen11 servers. One
UMAC uses an external SGMII PHY through an internal SGMII PCS. The other
UMAC uses NC-SI.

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
> +    else:
> +      required:
> +        - phy-mode
> +        - phy-handle
> +        - pcs-handle

[ ... ]

> +  resets:
> +    maxItems: 1
> +    description:
> +      Reset line of the UMAC block. The line also includes UMAC's MDIO controller.

[Severity: Medium]
Can this schema describe every board that the PCS layout in the example
implies?

In the example, the PHY-attached UMAC points at a PCS on the NC-SI UMAC's
MDIO bus:

    ethernet@c0004000 {
        resets = <&gxp_rst 2>;
        pcs-handle = <&int_pcs0>;
        ...
    ethernet@c0005000 {
        resets = <&gxp_rst 7>;
        use-ncsi;
        mdio {
            int_pcs0: ethernet-pcs@0 {

The then branch sets pcs-handle: false, so the second UMAC never uses that
PCS itself. It hosts the PCS MDIO bus for the first UMAC.

The if/else only allows two shapes. A UMAC either has use-ncsi, or it has
phy-mode, phy-handle and pcs-handle. How would a board without NC-SI wiring
describe the second UMAC?

The use-ncsi description says the property must not be set in that case.
So the node would have to be disabled, or it would need placeholder
phy-handle and pcs-handle values.

If the node is disabled, its MDIO bus is never registered. Then
umac_setup_phy() in the driver added later in this series ("net: ethernet:
add HPE GXP UMAC driver") would defer forever on the first UMAC:

	umac->pcs_phy = of_mdio_find_device(pcs_np);
	of_node_put(pcs_np);
	if (!umac->pcs_phy)
		return -EPROBE_DEFER;

Could the binding allow a UMAC that only hosts the MDIO bus, or describe
the PCS in some other way?

On resets, the description says the reset line also covers the MDIO
controller. If so, the first UMAC's PCS access depends on gxp_rst 7. With
maxItems: 1, the first UMAC has no way to reference that line.

The driver asserts that line for 10-20ms in umac_drop_tx(). It is called
from the NC-SI UMAC's open-failure, stop and TX-timeout paths:

	mutex_lock(&umac->reset_lock);
	ret = reset_control_assert(umac->rst);
	if (!ret) {
		usleep_range(10000, 20000);
		ret = reset_control_deassert(umac->rst);
	}
	mutex_unlock(&umac->reset_lock);

So "ip link set <ncsi-if> down" would reset the MDIO controller that the
other netdev uses to reach its PCS. Should the binding document this reset
coupling? It also doesn't say whether this reset clears the PCS registers.

The ethernet-pcs pattern is also accepted under either UMAC's mdio node, so
a DT that puts the PCS under the wrong bus still passes validation. Which
bus actually reaches the PCS blocks? And how do PCS addresses 0 and 1 map
to the UMAC instances? Nothing in the example references ethernet-pcs@1.

The commit message only says:

    The UMAC reaches an external SGMII PHY through an internal SGMII PCS,
    accessed through a Clause 22 register on a UMAC MDIO bus.

Could it say that this bus belongs to the other controller, and that the
two controllers' resets are coupled?

The binding file is not changed by any later patch in the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-umac-v2-0-a046cb62323c%409elements.com
