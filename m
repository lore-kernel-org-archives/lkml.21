Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240368;
	b=KkXgo2k7aY52E7lETfWEG4BE2F9/GfsuQPqny7BFNoPsBX12mV4qPB62jwTtujsyB8u7
	 dG4scAX6oD3SjFPfVZHM5TjeKbdEsDhw00e/aDvQ4tIxCDIKxzB6yJW9JEik642dk42yL
	 sD0WNqYG1WYM2kcohwaOIG8cj9RdoF8qH/ap6/gp2MjX6yoDNm07dCuCKwKNtfo1b/DIZ
	 B6zWs87YdDSlbtJQEkFXXdMf1dx1DrM8UceDXSjioNOSEPCIECCGKtcgSQJD/YYnO7IEm
	 dXOoeJFLRGRDcFCel8ewodWIgVIYy3FgSkCsggGgSgF5ykdygtkN2cM4JgNcxo6/RUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240368;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bhad84xvL8/3a7rLVNj2rzaeJjYTtddbujaWsYTN0MQ=;
	b=M3UuuDdao6xw0E/ADwcbGQktj+ctbRKvokODndHxnl5OBCHGE4VzaxI+0DtmJzhd1GFh
	 EBVQ49uzr2k0axoH+7y+HTRJWVwntvht0HFKvpoepdgSuiWRYsIXbdqCUKh4RRAPbt8CI
	 yFExK8WQWDTF327gpkZxD77q7waTpCQqnF7L4Jk71WRvllngL5/5MwCz/Sui3XgNiQL27
	 BsqPWyRGDrfRNFIUbTOdHwIHB07WHymLvJlHor64OFLY3aKLeMSSt4DFbCm6CROqLQSNN
	 G6Bk/XDD0bemU6whrGK0q2eu8qx9DPKu8tsPZkO+LKd4+0yjdAtoP2GWzIJbdF8LqQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrtzoAbW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120A5606A327;
	Mon, 14 Dec 2026 09:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrtzoAbW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D46991F00936;
	Mon, 14 Dec 2026 09:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240367;
	bh=bhad84xvL8/3a7rLVNj2rzaeJjYTtddbujaWsYTN0MQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QrtzoAbWMPgupjJXYJuG05myL+iec5Qu70JEGXh63vwJrUolon6lWZHmoBFszGY4B
	 9qWt7A/n4u1Z/N6i8AoWdzFHmfYpBBngekSh+LqxzLvLd86gAvUxf889jcThGBCzZO
	 XVgAaEpSyKuxh2+DjLb1/bLNCmYg+HRannc8sblLE7wSytkOiOnmnRQcXacJmOHpgD
	 +eOSSRjUNvlTx4PxICSlayrMeDZ/his987DJxKO021buNIuCu7Lr+045luHaUvngeM
	 0FKUM/mAGM2M9ScldToK8/h9YfRZuKgaeg8dpxjp9xkNv8YCJq03bY2s8nzY/mJtpx
	 FxC7t3v6SAH5w==
Date: Mon, 14 Dec 2026 10:26:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Tristram.Ha@microchip.com
Cc: Woojung Huh <woojung.huh@microchip.com>, 
	Dipinder Chhabra <dipinder_chhabra@dell.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, UNGLinuxDriver@microchip.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH net-next 01/11] dt-bindings: net: dsa: add Microchip KSZ
 IBA transport
Message-ID: <20261214-durable-strict-booby-01a6a5@quoll>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
 <20261211024928.12686-2-Tristram.Ha@microchip.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211024928.12686-2-Tristram.Ha@microchip.com>

On Thu, Dec 10, 2026 at 06:49:18PM -0800, Tristram.Ha@microchip.com wrote:
> From: Tristram Ha <tristram.ha@microchip.com>
> 
> Describe a KSZ9897 managed through Microchip in-band access frames on
> its DSA CPU-port Ethernet conduit.  Require a single CPU-port phandle and
> document the optional management destination address and security
> constraints.
> 
> Assisted-by: Codex:gpt-5

Drop

Please run scripts/checkpatch.pl on the patches and fix reported
warnings. After that, run also 'scripts/checkpatch.pl --strict' on the
patches and (probably) fix more warnings. Some warnings can be ignored,
especially from --strict run, but the code here looks like it needs a
fix. Feel free to get in touch if the warning is not clear.

> Signed-off-by: Dipinder Chhabra <dipinder_chhabra@dell.com>
> Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
> ---
>  .../bindings/net/dsa/microchip,ksz-iba.yaml   | 100 ++++++++++++++++++

And please test your patches.

>  MAINTAINERS                                   |   1 +
>  2 files changed, 101 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.yaml
> 
> diff --git a/Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.yaml b/Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.yaml
> new file mode 100644
> index 000000000000..88f90f72d757
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.yaml
> @@ -0,0 +1,100 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/dsa/microchip,ksz-iba.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Microchip KSZ9897 Ethernet switch accessed using IBA
> +
> +maintainers:
> +  - Woojung Huh <Woojung.Huh@microchip.com>
> +
> +description:
> +  The Microchip KSZ9897 supports an in-band access (IBA) protocol carried by
> +  Ethernet frames. The switch is a platform-described DSA device. Its CPU
> +  port's standard ethernet phandle identifies the conduit net device. The
> +  switch must describe exactly one CPU port and that port must contain the
> +  ethernet phandle. The controller and switch must have a fixed,
> +  non-hot-pluggable connection dedicated to IBA. Board straps or boot firmware
> +  must select that DSA CPU port as the switch's hardware IBA ingress port. The
> +  driver verifies the selection and rejects registration on a mismatch. IBA

You keep describing schema and drivers. Don't. Encode schema as schema
and drop driver references.

> +  does not authenticate commands or replies, so the selected CPU-port link
> +  must not be exposed to untrusted peers.
> +
> +allOf:
> +  - $ref: dsa.yaml#/$defs/ethernet-ports
> +
> +properties:
> +  compatible:
> +    enum:
> +      - microchip,ksz9897-iba
> +      - microchip,ksz9896-iba
> +      - microchip,ksz9567-iba
> +      - microchip,ksz8567-iba
> +      - microchip,ksz9477-iba
> +      - microchip,ksz9563-iba
> +      - microchip,ksz8563-iba
> +
> +  microchip,iba-destination-mac-address:
> +    $ref: /schemas/types.yaml#/definitions/uint8-array
> +    minItems: 6
> +    maxItems: 6
> +    description:
> +      Valid unicast destination address used for IBA request frames. The
> +      all-zero address and multicast addresses are invalid. If omitted, the
> +      Microchip IBA default address 00:10:a1:ff:ff:ff is used.
> +
> +  mdio:
> +    $ref: /schemas/net/mdio.yaml#
> +
> +required:
> +  - compatible
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    usb_eth: usb-ethernet {
> +        compatible = "usb424,7801";
> +
> +        fixed-link {
> +            speed = <1000>;
> +            full-duplex;
> +        };
> +
> +    };

Drop entire node, redundant.

All this fails tests, so not doing further/full review.

Best regards,
Krzysztof

