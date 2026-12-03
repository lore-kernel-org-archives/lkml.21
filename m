Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323456;
	b=SSVsVPo2/nne79YCMWuG4S7SKfTGdOVI5oWZO5dIeZrTNwF29mWmnDfBy+vsbWxAz46O
	 OBaySCCv8Np0cjL2fhNPKYabOu5j2ziKNr96dEoZTNgyixBpoBpzLAmChfM90GVKteDPi
	 ckOZbyljn2rT3mpfZjDh5sn/cAhcbq1+9Kpc4846K+lF4fBOEwppRBNhQ83AWxqxKshuH
	 W7+IJ5Aab7n/Mm9Vzge0Bg6u4cq9AZuRdhSiMps+yHvSGlFfzE8ddXQmJ49hMDjT2toEo
	 C5DYMeR6N58lsnxiX0BndxdzEQX+sDqgrmcHcVg/F7qlEBYiOeKo0KxBtZFicRpTzDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323456;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uQjf6VfRoDjS/BzuP+01ovpfAyVIzRbn8COURQPSAU4=;
	b=zUPcf3Fqa9E/hMwlj5lkDc0xV9xLNahnusidxw3lin4DgSoNaolCYA0w6vHxs2GvWBke
	 TMIRnjPHfyK2eZb27AHeC9G7VduOzU1QvHUilICQqojaxkfuVvP3FejnNH7KBPFjj0Ovo
	 LNe8g0yDDVLkUJ4RFB5huVwQ48AHbNsbogwu3xuWbAXUsBd7Q3hI5F3jqKMRRjjBVFLQ3
	 mQlzgb4Y743SzqbhE0ExnOwJq0bbqoo8cBQ9gqqLDN3dYcSpLjIgDm43UM5PzeHOf2Muf
	 yjEzhYqcp5RgQ9gh+JbvceW60DFxawDNRLr5/+VSFIb+xo7vN4/l8Ig0qr5sns1Q0CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/LQawBf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E952606A32C;
	Thu,  3 Dec 2026 18:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/LQawBf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B82B01F00898;
	Thu,  3 Dec 2026 18:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323456;
	bh=uQjf6VfRoDjS/BzuP+01ovpfAyVIzRbn8COURQPSAU4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V/LQawBfk41shfefL5G8MxYGCiStTNRd4WT6DR9HrAxQFpNEfrpOMvZ+s+rDmSjhH
	 euIBTOXo7Yai+vmMQfVR9j/xHNXqTx5URrcLMJgJo7CZzhBmdmDmOmwuxBZvHUVxFW
	 3XyKxsmURvORoJPw9FESFEUx6nbhwNkuwi1smWZMcVPNKjycRsElHJ6rlM7a41/JUm
	 O65DWqY9Qsy1rkiDTEL7mAqw1QxERFWAcEWh3nj5PwFBPNAmOkNobP5ECAqAHA0yGg
	 vRWKnUeVGC4P2XGnKzCNTIQ2hAlh+M9I1T0wZ8yNqBS3AYYBnFpbF1QhZMdHu+dVY9
	 /dCSarAcjLY2Q==
Date: Thu, 3 Dec 2026 12:44:09 -0600
From: Rob Herring <robh@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, John Crispin <john@phrozen.org>
Subject: Re: [PATCH v5 1/3] dt-bindings: phy: airoha: Document support for
 AN7583 USB PHY
Message-ID: <20261203184409.GA136342-robh@kernel.org>
References: <20261124222452.219832-1-ansuelsmth@gmail.com>
 <20261124222452.219832-2-ansuelsmth@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124222452.219832-2-ansuelsmth@gmail.com>

On Tue, Nov 24, 2026 at 11:24:31PM +0100, Christian Marangi wrote:
> Add documentation for Airoha AN7583 USB PHY that describe the USB PHY
> for the USB controller.
> 
> Airoha AN7583 SoC support a maximum of 2 USB port. The USB 2.0 mode is
> always supported. The USB 3.0 mode is optional and depends on the Serdes
> mode currently configured on the system for the relevant USB port.
> 
> To correctly calibrate, the USB 2.0 port require correct value in
> "airoha,usb2-monitor-clk-sel" property. Both the 2 USB 2.0 port permit
> selecting one of the 4 monitor clock for calibration (internal clock not
> exposed to the system) but each port have only one of the 4 actually
> connected in HW hence the correct value needs to be specified in DT
> based on board and the physical port. Normally it's monitor clock 1 for
> USB1 and monitor clock 2 for USB2.
> 
> To correctly setup the Serdes mode attached to the USB 3.0 mode, a phys
> property is required with the phandle pointing to the correct Serdes port
> provided by the SCU node. Providing the phys property is optional if USB
> 3.0 is not used.
> 
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  .../bindings/phy/airoha,an7583-usb-phy.yaml   | 133 ++++++++++++++++++
>  1 file changed, 133 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/phy/airoha,an7583-usb-phy.yaml
> 
> diff --git a/Documentation/devicetree/bindings/phy/airoha,an7583-usb-phy.yaml b/Documentation/devicetree/bindings/phy/airoha,an7583-usb-phy.yaml
> new file mode 100644
> index 000000000000..f1a5d83e8968
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/airoha,an7583-usb-phy.yaml
> @@ -0,0 +1,133 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/phy/airoha,an7583-usb-phy.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Airoha AN7583 SoC USB PHY
> +
> +maintainers:
> +  - Christian Marangi <ansuelsmth@gmail.com>
> +
> +description: >
> +  The Airoha AN7583 SoC USB PHY describes the USB PHY for the USB controller..
> +
> +  Airoha AN7583 SoC support a maximum of 2 USB port. The USB 2.0 mode is
> +  always supported. The USB 3.0 mode is optional and depends on the Serdes
> +  mode currently configured on the system for the relevant USB port.
> +
> +  On Airoha AN7583 there is an unified PHY implementation where a single
> +  PHY provide support for both the 2 USB 2.0 port and
> +  optionally one 3.0 USB.
> +
> +properties:
> +  compatible:
> +    const: airoha,an7583-usb-phy
> +
> +  reg:
> +    items:
> +      - description: phy register
> +      - description: ana register
> +      - description: pma register
> +      - description: dig register
> +
> +  reg-names:
> +    items:
> +      - const: phy
> +      - const: ana
> +      - const: pma
> +      - const: dig
> +
> +  '#address-cells':
> +    const: 1
> +
> +  '#size-cells':
> +    const: 0
> +
> +  usb3-phy:
> +    type: object
> +
> +    properties:
> +      phys:
> +        items:
> +          - description: phandle to Serdes PHY
> +
> +      '#phy-cells':
> +        description: The cell contains the mode, PHY_TYPE_USB2 or PHY_TYPE_USB3,
> +          as defined in dt-bindings/phy/phy.h.
> +        const: 1
> +
> +    required:
> +      - phys
> +      - '#phy-cells'
> +
> +    additionalProperties: false
> +
> +patternProperties:
> +  '^usb2-phy@[0-9a-f]+$':
> +    type: object
> +
> +    properties:
> +      reg:
> +        enum: [0x0, 0x1000]
> +
> +      airoha,usb2-monitor-clk-sel:
> +        description: Describe what oscillator across the available 4
> +          should be selected for USB 2.0 Slew Rate calibration.
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        enum: [0, 1, 2, 3]

Move this to the parent node and make it a 2 entry array. Problem solved 
for removing the child nodes.

Rob
