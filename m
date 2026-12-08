Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760702;
	b=Ekem39otMXwsj29z/6X9Z0WBF+A8ALTUVTzQxCzvMHglMTUWlfGK10BrUxYVf3jrE0M3
	 BqUPsfwko6EL+nRqLbErHg9iHmBamods5QnwPqZBmLZzxhqE9i80uv1OqXy0nzZEkdORg
	 9nLv4sWSuXvdfWdqrn64S2Yl/aPvRRMUBq6Ezi8YRoSLQt6NG68zzL0aT3g5MJBRpmExt
	 JDbfZXS7/rVf+ZabWyRBNR3XaXnUf7rkcBi+85M2e98CXyRjqXPEuxvXAdX5mTwxo4Gpe
	 sPqfoiQSUMXAs/kmoqNqLTSc2vgzfz3m4Gu3vwAEcw14RNTuyXH2CEe34WEvFc00jyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760702;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uARdzskLABbJ7QUlfIUJgqqXneiy2HoUcS7eZ6Sc3ng=;
	b=n0isgtDNRJ4mXAJW6LMTjB49MYglZwiBLmC7UQKonuxZtZVROM0VJDh4KoUuB5cf+c6D
	 PzsK6hlQWDNmJ20XtzP/cLLEl+VnQYuYKmuvbPXVqo+jNfk33eSnF35PNYQHhqM6i7lft
	 gDUxiIvVYAFYEvVDYtRmEfd40lA4Q1GbewonH9vK+8ME4Uq3LoVE7Lh1bBxjMVDZZxlYo
	 Jsgaar+Tr5dVA/7rYEX2jCk8fY/qbeoq1u0RGOgOtHocXHMJfb07bds0P0j3CRrwfRM+G
	 3nm5F6FYbxJN0q4sr2WpyBs10no14BC/TASrGtlSuSN9RDVDRU00X1CnDbp0xo4NxcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTL2ymOB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9FC606A31D;
	Tue,  8 Dec 2026 20:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTL2ymOB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 477D41F0092B;
	Tue,  8 Dec 2026 20:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760702;
	bh=uARdzskLABbJ7QUlfIUJgqqXneiy2HoUcS7eZ6Sc3ng=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iTL2ymOBHESsuf76yNMBq9CWDpUj0C3pPE6s2V/a3r9kvOLSjWyTCMkrQ9D4HPJeQ
	 90gNJDfpOPwc+qUcyFWU2MMj7Ziyu6V8d6UaN87dHb88VZg9559trx6udqa8Sij8OE
	 Tfp0+pHFRGKnn52qyHiUclwVgwRKbGDHPne6Y8Og61VS5axZ388J3cXUBQQg3yIEh5
	 GLILwvsqFJsN8qSYCNXGDGi3e/LM6PW+6RPNr3p/AQeEjRuIihJpSALuFpb5IZOlSS
	 seqaf1hPDzq0bVpH/qfIWGWcjuYJoaDCAivkP1oJU/c7AGi+/FCPnj8BVFzVonpnDl
	 BZosIk0MvFpMg==
Date: Tue, 8 Dec 2026 14:11:40 -0600
From: Rob Herring <robh@kernel.org>
To: Andrew Davis <afd@ti.com>
Cc: Ahmad Fatoum <a.fatoum@pengutronix.de>, Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	kernel@pengutronix.de, f.diener@pengutronix.de,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: soc: ti: add AM62 DEVSTAT syscon
Message-ID: <20261208201140.GA2241606-robh@kernel.org>
References: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
 <20261201-am62x-devstat-v1-1-f4ad99454fa2@pengutronix.de>
 <20261208163534.GA449882-robh@kernel.org>
 <7fc2010b-b2c5-42e7-981a-5525705d44a2@ti.com>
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
In-Reply-To: <7fc2010b-b2c5-42e7-981a-5525705d44a2@ti.com>

On Tue, Dec 08, 2026 at 11:12:01AM -0600, Andrew Davis wrote:
> On 12/8/26 10:35 AM, Rob Herring wrote:
> > On Tue, Dec 01, 2026 at 03:45:18PM +0100, Ahmad Fatoum wrote:
> > > The DEVSTAT register in the WKUP_CTRL_MMR0 module, at 0x43000030 on
> > > the AM62x [1] and at 0x43010030 on the AM62L [2], holds the boot mode
> > > configuration that the mask ROM evaluates to select the boot medium.
> > > Software can rewrite it prior to a warm reset to boot from a
> > > different medium next time, e.g. SD or USB DFU.
> > > 
> > > This readily matches syscon-reboot-mode, but lacks a binding for
> > > its parent syscon.
> > > 
> > > Add a dedicated binding for the register with an optional reboot-mode
> > > child. syscon.yaml isn't extended instead, because it allows neither
> > > simple-mfd nor child nodes. The AM62L gets its own compatible, because
> > > its ROM supports a different set of boot devices.
> > > 
> > > [1] https://www.ti.com/lit/pdf/spruiv7
> > > [2] https://www.ti.com/lit/pdf/sprujb4
> > > 
> > > Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
> > > ---
> > >   .../bindings/soc/ti/ti,am62-devstat.yaml           | 54 ++++++++++++++++++++++
> > >   1 file changed, 54 insertions(+)
> > > 
> > > diff --git a/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
> > > new file mode 100644
> > > index 000000000000..1a9b5d2fc68e
> > > --- /dev/null
> > > +++ b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
> > > @@ -0,0 +1,54 @@
> > > +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> > > +%YAML 1.2
> > > +---
> > > +$id: http://devicetree.org/schemas/soc/ti/ti,am62-devstat.yaml#
> > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > +
> > > +title: Texas Instruments AM62 DEVSTAT Syscon
> > > +
> > > +maintainers:
> > > +  - Ahmad Fatoum <a.fatoum@pengutronix.de>
> > > +
> > > +description:
> > > +  The DEVSTAT register in the AM62x and AM62L WKUP_CTRL_MMR0 holds the
> > > +  boot mode configuration that the mask ROM evaluates to select the boot
> > > +  medium. Software can rewrite it prior to a warm reset to boot from a
> > > +  different medium next time.
> > > +
> > > +properties:
> > > +  compatible:
> > > +    items:
> > > +      - enum:
> > > +          - ti,am62-devstat
> > > +          - ti,am62l-devstat
> > > +      - const: syscon
> > > +      - const: simple-mfd
> > > +
> > > +  reg:
> > > +    maxItems: 1
> > > +
> > > +  reboot-mode:
> > > +    $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
> > > +    description:
> > > +      Reboot modes selecting the boot medium for the next warm boot
> > > +
> > > +required:
> > > +  - compatible
> > > +  - reg
> > > +
> > > +additionalProperties: false
> > > +
> > > +examples:
> > > +  - |
> > > +    syscon@30 {
> > > +        compatible = "ti,am62-devstat", "syscon", "simple-mfd";
> > > +        reg = <0x30 0x4>;
> > 
> > Looks to me like the parent of this is already some form of
> > syscon/simple-mfd. And with a single function defined, this is not a
> > *multi* function device.
> > 
> 
> Agree on this not being a "simple-mfd", but the parent region is not
> a "syscon". It is a "simple-bus" as it contains a mix of syscon like
> register spaces in addition to normal device nodes (like "ti,am654-chipid").
> 
> There is some debate on if the parent *should* have just been a
> "syscon", and going forward our new devices will be treating this
> region as one big syscon, but for existing devices it feels a bit
> late to go redo this.

Well, you have to modify the DT to add this anyways, so if it could all 
be changed in a compatible way it wouldn't matter.

> > So get rid of this intermediate node. If "syscon-reboot-mode" doesn't
> > accept "reg" instead of "offset", then make it accept that.
> > 
> 
> That feels like it defeats the point of "*syscon*-reboot-mode"..

Having a "reg" entry does not preclude using a regmap. All "syscon" 
means is provide a regmap. If a node has a MMIO address range, then it 
should have "reg" (even if Linux doesn't currently use it).

> Maybe this devstat region being so simple could just be added to
> the trivial syscons list in bindings/mfd/syscon.yaml?

How? Those can't have child nodes.

I suppose you could make the syscon-reboot-mode driver handle the case 
that the parent node is not a syscon. It could create a regmap from its 
own node (using reg).

Rob
