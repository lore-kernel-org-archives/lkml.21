Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412612;
	b=JTBNmjkH4QPJ+c5xtpcpzXHtCdhU3/2c3tppZ6fV6HThbhydN6VHXlx82lI4hZHRXaAw
	 g5IyVkrwJFTKJSCobzFzSR1wgF0FX5RreUVW5v2CrXhxq+W303g6IkklsiqCXhgYtTVBD
	 wxxJKtady5kYLB+mgq+Icnve95a7P3y+gT+C1ll/dS/x8AfVlbX+It7+DmXPQAdy5V/DO
	 9zJcCzxGhGTiBJ8MjZ6s0Jg3t5oUYsaQlxQ5D9s57XgG8xsFIv3GSLXh0TZJSMnGgTo2T
	 QkLLdmu48Bk3kL036kaMauGrnlTSRb6ZOL2VcC7wG9vHaK42ipujqOFBUdYTkBOAiXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412612;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Sy5j9t8Zjk8kxFwrC95Kl1frYajKEUKWpKEna1+njF0=;
	b=glprEeQLXY17xmr3uneeyh654y9oAH8Z0j9W84cbOal4MubFPF04rPYLSYsuRPGJRg+/
	 yPwivezOegd982UJeBi2D8eYCACrnmlnxDyuteJyJV5k0fYl/P8lLXgNhS5Oca6v2R+wj
	 WpzQXhEhJZ1ohN577QfBTFK2YzceIfSnz/3fiXT404XNtPZKNJ9j6KuOFPE4RTxrK2HwB
	 RhzMYxreETSAGMp6/llgsrv+rCIIWVM82krWGvtHtr8qkiCnLhr8UqJCDLptApMg+1sRH
	 dMv+wrxYzwBkFX2auaKDWwW1ioLr9NONlAxY2euQwyp7/zuy2DKXFDpxzmzlaAUs0fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3355BA6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAA0606A31F;
	Wed, 16 Dec 2026 09:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3355BA6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92C301F00936;
	Wed, 16 Dec 2026 09:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412612;
	bh=Sy5j9t8Zjk8kxFwrC95Kl1frYajKEUKWpKEna1+njF0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l3355BA6utdf3p1f4T+OTJNvD0fbOPTTDeF6nNmNiDIvY4Bg1pbkQF5HMWkm0lhXx
	 CrCiUdl3em9JqJg47zh+7qfVtzuFbDL9c9UmGE0Wpn3SCtSBs4V1B6rjBtcHwtBhh8
	 Hn9QpYJMj5f12T14Dh9Ka2UQQx+X0vHRYmN+cNdxenbiXaKeqTxYhhdrhIN1qkyYr9
	 44AT+UkgY2XiZrq9NCv3iQRcy9w44b9PxcoXVuzfTzXgF7MoTI/X6rm4lwcwOR8n9Z
	 F3JYcpKkiTxo9G+om0BmjRrg4r3gbvzWWbfFauq9ZMBVAZzf9WWHCUyO326dmAK3KI
	 Q0NPK6Ep0bWdg==
Date: Wed, 16 Dec 2026 10:16:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Moteen Shah <m-shah@ti.com>
Cc: conor+dt@kernel.org, robh@kernel.org, krzk+dt@kernel.org, nm@ti.com, 
	ssantosh@kernel.org, u-kumar1@ti.com, gehariprasath@ti.com, vigneshr@ti.com, 
	afd@ti.com, a-limaye@ti.com, y-abhilashchandra@ti.com, johan@kernel.org, 
	kees@kernel.org, jm@ti.com, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v5 1/4] dt-bindings: soc: ti: Document the
 ti,tda54-mcu-scm-conf
Message-ID: <20261216-comical-enigmatic-frog-e4bafe@quoll>
References: <20261215135147.1094419-1-m-shah@ti.com>
 <20261215135147.1094419-2-m-shah@ti.com>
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
In-Reply-To: <20261215135147.1094419-2-m-shah@ti.com>

On Tue, Dec 15, 2026 at 07:21:44PM +0530, Moteen Shah wrote:
> TDA54's MCU domain exposes a shared scm_conf syscon region that other
> peripherals, including chipid, access into rather than owning a
> dedicated register window. Rather than a bare fallback entry in the
> generic syscon compatible list, give it a dedicated binding
> describing the region and the proxy/claim/lock arbitration scheme
> that gates write access to a subset of its registers.
> 
> Some of the claimable registers are gate clock controls, so also
> document the required "#clock-cells" property that lets the node be
> referenced directly as a clock provider for those gates. The clock
> specifier selects the ePWM time-base gate by instance number.
> 
> Co-developed-by: Aniket Limaye <a-limaye@ti.com>
> Signed-off-by: Aniket Limaye <a-limaye@ti.com>
> Signed-off-by: Moteen Shah <m-shah@ti.com>
> ---
> Changes since v4:
> - Drop ti,proxy-id and the 0x20000 byte reg. The node now describes only the
>   0x4000 byte proxy window visible to the host (or VM), as suggested by
>   Krzysztof.
> - Add ti,unclaimed-write-access to mark the proxy-0 window, whose claim bits
>   are tied low, so that it can only write registers no other proxy claimed.
> - Describe the proxy windows in the binding description.
> - Add an example for a non-zero proxy window and drop the unused scm_conf1
>   label from the examples.
> 
> Changes since v2:
> - Drop the additional "binding" from the commit subject
> 
>  .../soc/ti/ti,tda54-mcu-scm-conf.yaml         | 93 +++++++++++++++++++
>  1 file changed, 93 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.yaml
> 
> diff --git a/Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.yaml b/Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.yaml
> new file mode 100644
> index 0000000000000..8e6c5de90eb53
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.yaml
> @@ -0,0 +1,93 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/soc/ti/ti,tda54-mcu-scm-conf.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Texas Instruments TDA54 SoC MCU Domain System Control Module Configuration registers
> +
> +maintainers:
> +  - Aniket Limaye <a-limaye@ti.com>
> +  - Moteen Shah <m-shah@ti.com>
> +
> +description: |
> +  The TDA54 SoC's MCU domain exposes a System Control Module configuration
> +  register region (scm_conf) containing miscellaneous control and status
> +  registers for MCU domain peripherals, including the JTAGID/device
> +  identification registers, boot configuration and status registers, and
> +  device feature registers.

This says you have ONE register region...
> +
> +  A subset of these registers is write-protected by a proxy/claim scheme:
> +  the register space is mirrored across 8 proxy windows of 0x4000 bytes each,
> +  and a host must unlock via LOCK_KICK. Any proxy other than proxy-0 must also
> +  claim a register through its CLAIM register before writing through that
> +  proxy. Proxy-0 is the default access proxy: its claim bits are tied low, so
> +  it cannot claim anything, but it can write any register that is not claimed
> +  by another proxy. For example: Proxy0's CLAIM0 register sits at offset
> +  0x3100, while the same register mirrored at ProxyN sits at
> +  N * 0x4000 + 0x3100.
> +
> +  The node describes only the proxy window that is visible to the host
> +  (or VM) it belongs to, so that each host accesses the registers through its
> +  own window.
> +
> +  Each of the 8 proxy windows also has its own fault status and
> +  interrupt registers, but a fault can only be handled through proxy-0.
> +  Hence, interrupt/fault handling is not described by this binding.
> +
> +  Some of the claimable registers are gate clock controls (e.g. the
> +  ehrpwm_tbclk gates). This node is the clock provider for those gates;
> +  writes to them are still routed through the proxy claim scheme described
> +  above.
> +
> +properties:
> +  compatible:
> +    const: ti,tda54-mcu-scm-conf
> +
> +  reg:
> +    maxItems: 1
> +    description:
> +      The 0x4000 byte proxy window of the register space used by this host.
> +      Window N starts at N * 0x4000 from the start of the register space.
> +
> +  ti,unclaimed-write-access:
> +    type: boolean
> +    description:
> +      Set when reg is the proxy-0 window. The claim bits of proxy-0 are tied
> +      low, so it cannot claim registers, and a register can only be written
> +      through it while no other proxy has claimed that register. The other
> +      proxy windows have working claim bits and claim a register through
> +      their own CLAIM registers.

But this and example suggest you have more. Why this is not implied by
the compatible? You have multiple EXACTLY the same devices with same
registers, but some devices have this proxy access scheme?

> +
> +  "#clock-cells":
> +    const: 1
> +    description:
> +      The cell selects the ePWM time-base clock gate. Values 0 to 12 select
> +      ehrpwm_tbclk0 to ehrpwm_tbclk12, i.e. the gate for ePWM instance N is
> +      specifier N.
> +
> +required:
> +  - compatible
> +  - reg
> +  - "#clock-cells"
> +
> +additionalProperties: false
> +
> +examples:
> +

Drop blank line

> +  - |
> +    syscon@5e800000 {
> +        compatible = "ti,tda54-mcu-scm-conf";
> +        reg = <0x5e800000 0x4000>;
> +        #clock-cells = <1>;
> +        ti,unclaimed-write-access;
> +    };
> +
> +  - |
> +    syscon@5e804000 {
> +        compatible = "ti,tda54-mcu-scm-conf";

Drop second example, it's the same except one property.

> +        reg = <0x5e804000 0x4000>;
> +        #clock-cells = <1>;
> +    };
> +
> +...
> -- 
> 2.34.1
> 
