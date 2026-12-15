Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318369;
	b=d1uCb5mvNcI14VVY2dI6pzEN6prcSpOA4gIl0f6G5aM+wnf9OYSkQbKSqDth8kdHJI1b
	 xC6uY2LgI3mInzm0GDBHxWBulfa0Lf5Lzo1IgdWkDMaVtvc4tpJ8HrGMD+MDURA+FBLZ+
	 qATQ2eMqgmyrH3B6wH+hoioWU1T7BUilw61DWS0Rqxgr+ixm6x5bEQzdgXZvOVDbznTNM
	 LS9zg87ywlmmcfNcI9EnH9Sko8gdlGWdhGFOqmfImmJxGnl8eWKlgiKdoibkCT5U/H7c1
	 SzSvATf6vFBan92Hw86wuKLoG+FeGabMJ2pBemUkIj1AX5Tdhrzxm3QiGQCxYAn1zeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318369;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bW9CsK+O6+Adf1APThm+jOteIOJRnHpIYsup3THnSQM=;
	b=Xa3ce5jjsRGqnTCkmRg/RQ26lGontBhwJyWpBaH7tSMzl74aeLFx/MxrVSBRbSlQZDt1
	 SAJ5LKRXp+hOzO3RSRLtCN7Q6CiN93UJ5BdDNBt+VE4B2X/SmEp1AzN+mqbEWBUWJuwV5
	 jlKqhrR1RMqlHbXFoVq1WXWMAhAkM3p2mbwXpkL6Y4coCPiC6YPAS9C2KYlzndd4cfAub
	 uiih+sR6i2CPpDm15MLxCbtjyN0Zk4XRkLolI+HgRR8yh5/NS5XftAqcfdE5kK1jANiy0
	 cU+7V6D6CkTV1LNuE7KBfOSYBJnQ1z8+CFNyemlFlRFUTEtrn3etxF6QQRkvAQJJgdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwUlzGVe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 519BF606A31D;
	Tue, 15 Dec 2026 07:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwUlzGVe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B83A91F00936;
	Tue, 15 Dec 2026 07:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318369;
	bh=bW9CsK+O6+Adf1APThm+jOteIOJRnHpIYsup3THnSQM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FwUlzGVe9Z6+Ga0vTn6JCLBG/9EQB/byKPvh3htRwAxFKc98ZC69zjltroLGHm6SA
	 DKdGtuYnl019EXJH8/BYsaGwrgLJ5daRslH130T8ds2YXdUkkU41eGFONVqw+pcCdl
	 +BqXL+BImBZXMNrho8wx/YqG/BX+nkgw/tZ+labh2gUrNwyphiujC/01UVdJCv88v5
	 dHDM3yfbiFmRhUbyIY0AVHHF0Asn5WSsyJzNh85PoAUqMuBDQbFobqoq+Oa7ovPdhx
	 AG/rqN/ppULEQaHrMKADi5FiV9zsOqZ1jYv4lI1kGGXV2Qb/j+1cd5VFzRQH44Z6U0
	 eBWNv46C5sS6A==
Date: Mon, 14 Dec 2026 23:06:07 -0800
From: Drew Fustini <fustini@kernel.org>
To: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-edac@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH v2 1/2] dt-bindings: edac: Add RISC-V RERI error bank
Message-ID: <ayDm34BWgoYMiDqv@thelio>
References: <20261214073629.3042-1-lianfeng.ouyang@starfivetech.com>
 <20261214073629.3042-2-lianfeng.ouyang@starfivetech.com>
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
In-Reply-To: <20261214073629.3042-2-lianfeng.ouyang@starfivetech.com>

On Mon, Dec 14, 2026 at 03:36:28PM +0800, lianfeng.ouyang wrote:
> From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> 
> Add a binding for the error banks that implement the RISC-V RAS
> Error-record Register Interface (RERI). An error bank logs the errors
> detected by a hardware component in its error records, and signals them
> with a high-priority and a low-priority RAS signal. Each error source of
> the component is wired to one error record of the bank.
> 
> The RERI registers do not tell which error source a record belongs to.
> Describe the component with the standard "label" property and the error
> sources with "riscv,record-names", one name per record, so that an error
> can be attributed to the hardware that reported it.
> 
> The first user is the StarFive JHB100 SoC, which collects the SRAM ECC
> and datapath parity errors of its partitions in RERI error banks. Its
> error banks are clocked and reset by the Peripheral-1 clock and reset
> generator. They do not record errors while the clock is gated or the
> reset is asserted, and asserting the reset clears the error records.
> 
> Signed-off-by: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> 
> ---
> Changes in v2:
> - Make it a common binding for RERI error banks: rename it to
>   riscv,reri.yaml, add the "riscv,reri" fallback compatible and rename
>   "starfive,record-names" to "riscv,record-names" (Drew)

Thanks for making this a common binding.

> - Add the clocks and resets properties, required for the JHB100
>   (Sashiko)
> ---
>  .../devicetree/bindings/edac/riscv,reri.yaml  | 96 +++++++++++++++++++
>  1 file changed, 96 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/edac/riscv,reri.yaml
[..]
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names

This requires both interrupts for every error bank, but RERI does not
say how the RAS signals are wired. I think interrupts and
interrupt-names should only be required for the JHB100.

> +  - label
> +  - riscv,record-names
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: starfive,jhb100-reri
> +    then:
> +      required:
> +        - clocks
> +        - resets

Add the interrupt properties here.

> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/starfive,jhb100-crg.h>
> +    #include <dt-bindings/reset/starfive,jhb100-crg.h>
> +
> +    reri@130e0000 {

The node name should be generic so I think edac@ would be better.

Thanks,
Drew
