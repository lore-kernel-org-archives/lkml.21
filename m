Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843688;
	b=Uy+Z+tkv0yrd11bVIn/uHwDPclXYkqQ2aLCzdAks+Zo4UUNjBB94S60bqcYf0sZKduJA
	 zLf3UvSCwTEWxr/xf/x/b+90cOh02MG5TXll+vH3R3rQIQCitH8CsqVAVo/DOG/OsdtQk
	 sVrCa7N9M2fOkCPzp6lK0WO8mje/E3/VsOTHOd2SUjePYrGs1upFCnLtP/4/zyqdjPz/D
	 fICDGtUoei+IM5kkv9x9udYhll+0M6x8YylB5aLODZ3CEIVl2Dxop+3Lk3fZgHP7Xk1nY
	 QXO9bqG54//1JI0fr/+mKM1OAu/90Hw14feuJ0sqaRsUdcHTT0NMx49Qf6kS5TIDU2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843688;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ztfD83uSbu9RA+4WI9I0IoHZ27I+m2hqL8keD8h3cVM=;
	b=GgnqMFqQ6wADWOMpmTrI7n1Qy46Wky0VeIvUkYmrncTzo1TEbdo82BGsDQAnmNHfbtim
	 W4JEsoUITpK/53291QqmA8ccXCzkYUNCqHhbZZ4pirTiv071gxgiHwNlKqx6LxQFL8He1
	 NH0EKQzVWiZJVvNe51/QKWlcKF7HIO1jpR0VcB5eWA+2Ynnt0PO0fHPKMGAV1wtdPbGgD
	 3sZUqalsowXDzDDfBXUW9SzXrb/xyIo+q41eUYBXKefbR3fpewVdEnm6hz/vz4EMRYGWc
	 IIVbDFVCRB6GbGfYq8qoVk75JxMMfciXNQC8Hq0tij9qFKFJxoZkPWWgmdK3TaAl5+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7vqLBpO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314D4606A31A;
	Wed,  9 Dec 2026 19:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7vqLBpO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D05861F0092B;
	Wed,  9 Dec 2026 19:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843688;
	bh=ztfD83uSbu9RA+4WI9I0IoHZ27I+m2hqL8keD8h3cVM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q7vqLBpOtL9qJyrv2wYvgDPHw2y6P6cPaFzbDdN0HOjJExcY5/F6wLwkgFRcIg1Y/
	 lAfmHeMihrVAE85V2P53Zd33a0cksy37CIJFNZr2biyxTvE6I0tt2h8HTKkMpeZu6/
	 Ra4omRUlj2Kdh+LUrE439xDhBKMzUk8itPDqm6n+Fvh4gKj0Bcxr+Ct4qxOzXMYpMn
	 J/8C0oHXT6qBJOL/or0HPdYF2jXntQT52lkCHilG1hlOfstWLee3PcGX60ns9xd5+R
	 A+rknL9yJlvotoTMFar+B9S86M7GZf0+miteP8Y0M+aIL7d2NvByRO8uH756lxjmuT
	 VRAcyi4l4xSgw==
Date: Wed, 9 Dec 2026 13:14:46 -0600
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
Message-ID: <20261209191446.GC3758839-robh@kernel.org>
References: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
 <20261201-am62x-devstat-v1-1-f4ad99454fa2@pengutronix.de>
 <20261208163534.GA449882-robh@kernel.org>
 <7fc2010b-b2c5-42e7-981a-5525705d44a2@ti.com>
 <20261208201140.GA2241606-robh@kernel.org>
 <388bd0cb-f5ac-4d69-9ceb-512cb7ff41fb@ti.com>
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
In-Reply-To: <388bd0cb-f5ac-4d69-9ceb-512cb7ff41fb@ti.com>

On Tue, Dec 08, 2026 at 03:52:41PM -0600, Andrew Davis wrote:
> On 12/8/26 2:11 PM, Rob Herring wrote:
> > On Tue, Dec 08, 2026 at 11:12:01AM -0600, Andrew Davis wrote:
> > > On 12/8/26 10:35 AM, Rob Herring wrote:
> > > > On Tue, Dec 01, 2026 at 03:45:18PM +0100, Ahmad Fatoum wrote:
> > > > > The DEVSTAT register in the WKUP_CTRL_MMR0 module, at 0x43000030 on
> > > > > the AM62x [1] and at 0x43010030 on the AM62L [2], holds the boot mode
> > > > > configuration that the mask ROM evaluates to select the boot medium.
> > > > > Software can rewrite it prior to a warm reset to boot from a
> > > > > different medium next time, e.g. SD or USB DFU.
> > > > > 
> > > > > This readily matches syscon-reboot-mode, but lacks a binding for
> > > > > its parent syscon.
> > > > > 
> > > > > Add a dedicated binding for the register with an optional reboot-mode
> > > > > child. syscon.yaml isn't extended instead, because it allows neither
> > > > > simple-mfd nor child nodes. The AM62L gets its own compatible, because
> > > > > its ROM supports a different set of boot devices.
> > > > > 
> > > > > [1] https://www.ti.com/lit/pdf/spruiv7
> > > > > [2] https://www.ti.com/lit/pdf/sprujb4
> > > > > 
> > > > > Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
> > > > > ---
> > > > >    .../bindings/soc/ti/ti,am62-devstat.yaml           | 54 ++++++++++++++++++++++
> > > > >    1 file changed, 54 insertions(+)
> > > > > 
> > > > > diff --git a/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
> > > > > new file mode 100644
> > > > > index 000000000000..1a9b5d2fc68e
> > > > > --- /dev/null
> > > > > +++ b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
> > > > > @@ -0,0 +1,54 @@
> > > > > +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> > > > > +%YAML 1.2
> > > > > +---
> > > > > +$id: http://devicetree.org/schemas/soc/ti/ti,am62-devstat.yaml#
> > > > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > > > +
> > > > > +title: Texas Instruments AM62 DEVSTAT Syscon
> > > > > +
> > > > > +maintainers:
> > > > > +  - Ahmad Fatoum <a.fatoum@pengutronix.de>
> > > > > +
> > > > > +description:
> > > > > +  The DEVSTAT register in the AM62x and AM62L WKUP_CTRL_MMR0 holds the
> > > > > +  boot mode configuration that the mask ROM evaluates to select the boot
> > > > > +  medium. Software can rewrite it prior to a warm reset to boot from a
> > > > > +  different medium next time.
> > > > > +
> > > > > +properties:
> > > > > +  compatible:
> > > > > +    items:
> > > > > +      - enum:
> > > > > +          - ti,am62-devstat
> > > > > +          - ti,am62l-devstat
> > > > > +      - const: syscon
> > > > > +      - const: simple-mfd
> > > > > +
> > > > > +  reg:
> > > > > +    maxItems: 1
> > > > > +
> > > > > +  reboot-mode:
> > > > > +    $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
> > > > > +    description:
> > > > > +      Reboot modes selecting the boot medium for the next warm boot
> > > > > +
> > > > > +required:
> > > > > +  - compatible
> > > > > +  - reg
> > > > > +
> > > > > +additionalProperties: false
> > > > > +
> > > > > +examples:
> > > > > +  - |
> > > > > +    syscon@30 {
> > > > > +        compatible = "ti,am62-devstat", "syscon", "simple-mfd";
> > > > > +        reg = <0x30 0x4>;
> > > > 
> > > > Looks to me like the parent of this is already some form of
> > > > syscon/simple-mfd. And with a single function defined, this is not a
> > > > *multi* function device.
> > > > 
> > > 
> > > Agree on this not being a "simple-mfd", but the parent region is not
> > > a "syscon". It is a "simple-bus" as it contains a mix of syscon like
> > > register spaces in addition to normal device nodes (like "ti,am654-chipid").
> > > 
> > > There is some debate on if the parent *should* have just been a
> > > "syscon", and going forward our new devices will be treating this
> > > region as one big syscon, but for existing devices it feels a bit
> > > late to go redo this.
> > 
> > Well, you have to modify the DT to add this anyways, so if it could all
> > be changed in a compatible way it wouldn't matter.
> > 
> 
> In one case we are only adding a new node, but if we were going to change
> the already existing parent, well we tried that before and got told no
> even after verifying there was no compatibility break[0]. (although in
> that example we going in the other direction, "syscon" to "simple-bus",
> but it was changing this same exact region just on different device)
> 
> > > > So get rid of this intermediate node. If "syscon-reboot-mode" doesn't
> > > > accept "reg" instead of "offset", then make it accept that.
> > > > 
> > > 
> > > That feels like it defeats the point of "*syscon*-reboot-mode"..
> > 
> > Having a "reg" entry does not preclude using a regmap. All "syscon"
> > means is provide a regmap. If a node has a MMIO address range, then it
> > should have "reg" (even if Linux doesn't currently use it).
> > 
> > > Maybe this devstat region being so simple could just be added to
> > > the trivial syscons list in bindings/mfd/syscon.yaml?
> > 
> > How? Those can't have child nodes.
> > 
> > I suppose you could make the syscon-reboot-mode driver handle the case
> > that the parent node is not a syscon. It could create a regmap from its
> > own node (using reg).
> > 
> 
> I was thinking we would have that driver take a phandle to the syscon node
> to use. This is how both neighboring compats "syscon-poweroff.yaml" and
> "syscon-reset.yaml" do this, they take a phandle + offset. For some
> reason "syscon-reboot-mode.yaml" only takes an offset and expects
> the parent to be the syscon. Would be easy to add the phandle support
> and still use the parent as fallback for compatibility.

That's probably because syscon-reboot-mode.yaml is newer and making all 
these bindings a child of their syscon is strongly preferred.

Rob
