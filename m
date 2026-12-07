Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629061;
	b=ktjk2C6AAyfEjNedXZ8n5SGhXSn7yBYslZkrQaTAmYQop8qWgsGZACabh23eF3U0hLS8
	 feS+HJni4BEyKaGVC7el/4fRvZINokpUqlMiO031QaGnwPjI/QE6ysHgB4usouWsfXjlJ
	 3wUQxElu4Rg6VAYNLQC7pW8B8UpO/RqvLZyFV+ZJgneHcAlBPzQlb1pqKifT2knmksDvV
	 qWMdA2vlK1vpuimxonT2Pe6xSinXV/tEqOcjWbcbdqmrt2aLaDPYuDbkwwEgvn3sCazhB
	 Vj/fmxH0uSZBIgb6V/s5Z0XW6DA4X0JKdcILGESjcn5z6iApRGBeuXmCta4Rna1pN7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629061;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=E3qGnYjbQyQ3EBACh7MSA4UpmfP7UnxU3jhLesKth14=;
	b=ekSwHM4RLp1GplJEbCtKdYfnH9mFJGYem5yItddYSc5UnB6xuIEx6CFKkgo05HB2HZTy
	 y7iuNVGegHNb/JzHcrtM8LHzbFFkcyKebD+MoelUJEfhzYTdKBnUXafV56WmjSENGeeQS
	 PFhmu4FgU0PA+eJrjh+1h214+GuoMMtg1ih878O9LDQVqWJFv8JdJdcDYL8V2Chx4CWOV
	 AitZX/EC5dydDd2XEHmqb0KTttR1r5dJnpmzdE83JdPcprHgM0jXfimkhGHpBQUtFi56z
	 Xwv+mAjBILI52wW41vUWP9+r9HRUCwt2eXp0lyWGoLp1dPMl16ggNor0xH2DUj/hbMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=UphzHI+G;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0715606A31F;
	Mon,  7 Dec 2026 07:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0715606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=UphzHI+G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=E3qGnYjbQyQ3EBACh7MSA4UpmfP7UnxU3jhLesKth14=; b=UphzHI+GJ2rPVWGatsjiQhCEl9
	aHt2pUXED5Va9VnEzBaCbM7ZKkxmgo/hnXFj/rNYt8o7uYB8o9uAaAtMJHgcpnCH6LZrSlW7os6rF
	daxObMitHu7UPV42t0rjgN77vC2h0qmz3E+FBzp+JpQV8SCNXLzwpdRObOnXUmhZrfQnDnAt3xXez
	deP/zzrsoOPdNQjPLi86wDB2zKWw+GUGsJzXl9stm14SwOcR/8XEHYhDg48cX+PFaVvD1OWazW28x
	1/luSVF3eGv4aLbDgdYTgP/fWnIgXowjbRy8/oaRayDkuUW3eKbhWVAPcakTjabh7Gpv37Vst+KsN
	/iNaIoDQ==;
Received: from sslproxy01.your-server.de ([78.46.139.224])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaTHv-000IwM-1Q;
	Mon, 07 Dec 2026 08:37:31 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy01.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaTHu-00093p-3C;
	Mon, 07 Dec 2026 08:37:31 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Colin Foster <colin.foster@in-advantage.com>, Lee Jones <lee@kernel.org>,
 UNGLinuxDriver@microchip.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Richard Cochran <richardcochran@gmail.com>, netdev@vger.kernel.org
Cc: mfd@lists.linux.dev, linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org,
 Jens Emil Schulz =?UTF-8?B?w5hzdGVyZ2FhcmQ=?=
 <jensemil.schulzostergaard@microchip.com>,
 Jens Emil Schulz =?UTF-8?B?w5hzdGVyZ2FhcmQ=?=
 <jensemil.schulzostergaard@microchip.com>
Subject:
 Re: [PATCH v2 3/5] dt-bindings: mfd: Add the Microchip LAN9645x switch family
Date: Mon, 07 Dec 2026 08:37:29 +0100
Message-ID: <2863005.mvXUDI8C0e@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To:
 <20261204-mfd-ocelot-add-lan9645x-support-v2-3-d0b811aebfbf@microchip.com>
References:
 <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
 <20261204-mfd-ocelot-add-lan9645x-support-v2-3-d0b811aebfbf@microchip.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Virus-Scanned: Clear (ClamAV 1.4.7/28204/Mon Dec  7 07:25:44 2026)

Am Freitag, 4. Dezember 2026, 13:02:38 Mitteleurop=C3=A4ische Normalzeit sc=
hrieb Jens Emil Schulz =C3=98stergaard:
> The LAN9645x switch is controlled externally over SPI the same way as
> the VSC7512 described by mscc,ocelot.yaml, but the two families share
> no child devices. Add a schema of its own for the LAN9645x.
>=20
> The microchip,lan96455s compatible, the smallest SKU of the family, is
> the fallback of the compatibles of the other SKUs, as in the switch
> binding. The children are the microchip,lan96455f-pinctrl pin
> controller, microchip,lan966x-miim MDIO buses and the switch.
>=20
> Signed-off-by: Jens Emil Schulz =C3=98stergaard <jensemil.schulzostergaar=
d@microchip.com>
> ---
> The $ref in this binding is to net/dsa/microchip,lan96455s-switch.yaml,
> and the MAINTAINERS entry extended here is MICROCHIP LAN9645X ETHERNET
> SWITCH DRIVER, both added by the LAN9645x DSA series in net-next and
> expected in v7.5-rc1.
> ---
>  .../bindings/mfd/microchip,lan96455s.yaml          | 132 +++++++++++++++=
++++++
>  MAINTAINERS                                        |   1 +
>  2 files changed, 133 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/mfd/microchip,lan96455s.ya=
ml b/Documentation/devicetree/bindings/mfd/microchip,lan96455s.yaml
> new file mode 100644
> index 000000000000..82f7c6290004
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/microchip,lan96455s.yaml
> @@ -0,0 +1,132 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/mfd/microchip,lan96455s.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Microchip LAN9645x Externally-Controlled Ethernet Switch
> +
> +maintainers:
> +  - Jens Emil Schulz =C3=98stergaard <jensemil.schulzostergaard@microchi=
p.com>
> +
> +description: |
> +  The LAN9645x is a family of ethernet switch chips without an internal =
CPU.
> +  The chips are controlled externally over SPI. Besides the switch, they
> +  contain a pin controller and MDIO controllers.
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - const: microchip,lan96455s
> +      - items:
> +          - enum:
> +              - microchip,lan96455f
> +              - microchip,lan96457f
> +              - microchip,lan96459f
> +              - microchip,lan96457s
> +              - microchip,lan96459s
> +          - const: microchip,lan96455s
> +
> +  reg:
> +    maxItems: 1
> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1

These switches have a nRESET pin. Should a 'reset-gpios' property added her=
e as well?

Best regards
Alexander

> +
> +patternProperties:
> +  "^pinctrl@[0-9a-f]+$":
> +    type: object
> +    $ref: /schemas/pinctrl/mscc,ocelot-pinctrl.yaml
> +    properties:
> +      compatible:
> +        contains:
> +          const: microchip,lan96455f-pinctrl
> +
> +  "^mdio@[0-9a-f]+$":
> +    type: object
> +    $ref: /schemas/net/mscc,miim.yaml
> +    properties:
> +      compatible:
> +        const: microchip,lan966x-miim
> +
> +  "^ethernet-switch@[0-9a-f]+$":
> +    type: object
> +    $ref: /schemas/net/dsa/microchip,lan96455s-switch.yaml
> +    unevaluatedProperties: false
> +
> +required:
> +  - compatible
> +  - reg
> +  - "#address-cells"
> +  - "#size-cells"
> +
> +allOf:
> +  - $ref: /schemas/spi/spi-peripheral-props.yaml#
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    spi {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        soc@0 {
> +            compatible =3D "microchip,lan96455s";
> +            reg =3D <0>;
> +            #address-cells =3D <1>;
> +            #size-cells =3D <1>;
> +            spi-max-frequency =3D <28000000>;
> +
> +            ethernet-switch@4000 {
> +                compatible =3D "microchip,lan96455s-switch";
> +                reg =3D <0x4000 0x244>, <0x8000 0x4c>, <0xc000 0x1f0>,
> +                      <0x10000 0x134>, <0x14000 0x2c8>, <0x18000 0x1910>,
> +                      <0x1c000 0x468>, <0x20000 0x1480>, <0x24000 0x468>,
> +                      <0x28000 0x468>, <0x2c000 0x12d4>, <0x30000 0xe4>,
> +                      <0x38000 0xb8>, <0x3c000 0xb8>, <0x40000 0xb8>,
> +                      <0x44000 0xb8>, <0x48000 0xb8>, <0x4c000 0xb8>,
> +                      <0x50000 0xb8>, <0x54000 0xb8>, <0x58000 0xb8>,
> +                      <0x100000 0xa000>, <0x120000 0x1998>, <0x140000 0x=
7468>;
> +                reg-names =3D "gcb", "qs", "ptp", "chip_top", "tas", "re=
w", "vcap0",
> +                            "mep", "vcap1", "vcap2", "sys", "hsio", "dev=
0", "dev1",
> +                            "dev2", "dev3", "dev4", "dev5", "dev6", "dev=
7", "dev8",
> +                            "qsys", "afi", "ana";
> +
> +                ethernet-ports {
> +                    #address-cells =3D <1>;
> +                    #size-cells =3D <0>;
> +
> +                    ethernet-port@0 {
> +                        reg =3D <0>;
> +                        phy-handle =3D <&cuphy0>;
> +                        phy-mode =3D "gmii";
> +                    };
> +                };
> +            };
> +
> +            gpio_lan9645x: pinctrl@4028 {
> +                compatible =3D "microchip,lan96455f-pinctrl";
> +                reg =3D <0x4028 0x68>;
> +                #gpio-cells =3D <2>;
> +                gpio-controller;
> +                gpio-ranges =3D <&gpio_lan9645x 0 0 51>;
> +            };
> +
> +            mdio@40bc {
> +                compatible =3D "microchip,lan966x-miim";
> +                reg =3D <0x40bc 0x24>;
> +                #address-cells =3D <1>;
> +                #size-cells =3D <0>;
> +
> +                cuphy0: ethernet-phy@1 {
> +                    reg =3D <1>;
> +                };
> +            };
> +        };
> +    };
> +
> +...
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9336fa93ce38..a61791fed2ae 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -18294,6 +18294,7 @@ M:	Jens Emil Schulz =C3=98stergaard <jensemil.sch=
ulzostergaard@microchip.com>
>  M:	UNGLinuxDriver@microchip.com
>  L:	netdev@vger.kernel.org
>  S:	Maintained
> +F:	Documentation/devicetree/bindings/mfd/microchip,lan96455s.yaml
>  F:	Documentation/devicetree/bindings/net/dsa/microchip,lan96455s-switch.=
yaml
>  F:	drivers/net/dsa/microchip/lan9645x/*
>  F:	include/linux/dsa/lan9645x.h
>=20
>=20


=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


