Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801116;
	b=qLi8UTlwAzF3iOfK1szydv0H+FNLdkUK+wWA4HGzGgSgzQ9vELm8pYXHG8h6XbOrdTgJ
	 s/Zf/cnQ+b2VAnV4TwaHb+YgOmrXgKbMOVfES786awj8OMrd6SgK5IrkwUhLkW9p1vn9T
	 l7j6O8xyRKcoeo+A7cITAuR0pmfsC65SR5r+bgPVoKLmxqktSrz55+jk70Y4+Whj7IXkw
	 Y42NRoxHQ44Ov6dR1x1XBA27yzCBsfjJjn56pFkq6wOBqf++Gw/wZl38iLdckzmeaBlPS
	 IUx0rOptQ04u1VSF5p1Gn08Kjy4nQ72HyEyAn67swY+I7FbND7/wyVYAtde5yFlP/hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801116;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PJC4GCp6betXN/YkibsPuhoHTzaItC7kXhBcfSP+bHA=;
	b=DpZARNZhddEklTRnPxf1O1obivnJFMIWNermfNzm8UEZF+HpiIdkK5lriSktk72iUPl8
	 hH8+8uuSrs3mQgwQQh0TI+LSKVN9jg4jjyLt/X9UAPGWh5qLkC5PPHmF+3BJ2sezu7SNS
	 2dhMvgYk99Tc3qRF8rgNvzu+3iKuymTlsDHkL6Sr5EBUjY8DPvDj+2yim4BRTw4CxfXvL
	 JK+QFdaWG2EehoNF6uPXL2zB5xKtpnMbZI23HySdUvuRhshdIW3V4uBNN+mfCQwoDBnu2
	 fFzgx3IygMpGH+UCry9XmVXqVCObG2L3OiBPyV+Bcegk8FxHZ+9SMj7jgWVZ3F3Meaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYGZgjuQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E4C606A31D;
	Wed,  9 Dec 2026 07:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYGZgjuQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D66371F00936;
	Wed,  9 Dec 2026 07:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801116;
	bh=PJC4GCp6betXN/YkibsPuhoHTzaItC7kXhBcfSP+bHA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WYGZgjuQHE0b2G7Ajv8nsmv4TsFzNHaeJbgVpZwCYHwFZBtHRSNs6NBST4CyGmIT/
	 JqHYvsJL8fo7/fkMy5kQF82vCeVqJshA9ThOjNLCAW7cto6WnCq6TENe592aLjwi5Y
	 t1oka4KThPwFPj0BQ5Z/4NxXnEG1Bu1cZWV1d3pwb+DbplMkWzOBiFQwvIjMqGwliN
	 pY9A7PCPMt75429dK1vu2Bf42czPRWXHszyN7xSu3RLJeAbtZsbDYT5jwkCvXe3sMw
	 fWECP6EBvMVsUAldtCRDHreI4ZPAkMZMfdpjuwwGlgG1rmLG0xujghvQymQ8Kp6TaN
	 Y5fMMElnYpdKQ==
Date: Tue, 8 Dec 2026 23:25:14 -0800
From: Drew Fustini <fustini@kernel.org>
To: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-edac@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: edac: Add StarFive JHB100 RERI error
 bank
Message-ID: <axkCWvAIbAinduVg@thelio>
References: <20261208083558.2658-1-lianfeng.ouyang@starfivetech.com>
 <20261208083558.2658-2-lianfeng.ouyang@starfivetech.com>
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
In-Reply-To: <20261208083558.2658-2-lianfeng.ouyang@starfivetech.com>

On Tue, Dec 08, 2026 at 04:35:57PM +0800, lianfeng.ouyang wrote:
> From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> 
> The StarFive JHB100 SoC collects the SRAM ECC and datapath parity errors
> of a partition in an error bank that implements the RISC-V RAS
> Error-record Register Interface (RERI). Each error source of the
> partition is wired to one error record of the bank, and each bank drives
> a high-priority and a low-priority RAS signal.
> 
> The RERI registers do not tell which error source a record belongs to.
> Describe the partition with the standard "label" property and the error
> sources with "starfive,record-names", one name per record, so that an
> error can be attributed to the hardware that reported it.

Thanks for sending this series. I think this should be a common binding
that can be used by other SoCs with RERI error banks.

> Signed-off-by: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> ---
>  .../bindings/edac/starfive,jhb100-reri.yaml   | 68 +++++++++++++++++++
>  1 file changed, 68 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml
> 
> diff --git a/Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml b/Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml
> new file mode 100644
> index 000000000000..1f73cf1d0338
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml

I think riscv,reri.yaml would be better.

> @@ -0,0 +1,68 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/edac/starfive,jhb100-reri.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: StarFive JHB100 RERI Error Bank
> +
> +maintainers:
> +  - Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> +
> +description:
> +  The StarFive JHB100 SoC collects the SRAM ECC and datapath parity errors of
> +  a partition in an error bank that implements the RISC-V RAS Error-record
> +  Register Interface (RERI). Each error source of the partition is wired to
> +  one error record of the bank.
> +
> +properties:
> +  compatible:
> +    const: starfive,jhb100-reri

A generic compatible with an soc compatible in front of it would be
better, like riscv,iommu.yaml and riscv,aplic.yaml. For example:

  compatible:
    items:
      - enum:
          - starfive,jhb100-reri
      - const: riscv,reri

> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    items:
> +      - description: High-priority RAS signal
> +      - description: Low-priority RAS signal
> +
> +  interrupt-names:
> +    items:
> +      - const: hp
> +      - const: lp
> +
> +  label:
> +    description: Name of the partition the error bank belongs to.
> +
> +  starfive,record-names:
> +    $ref: /schemas/types.yaml#/definitions/string-array
> +    minItems: 1
> +    maxItems: 63
> +    description:
> +      Names of the error sources that are wired to the error records, one
> +      for each error record the bank implements, starting with record 0.

This could be a common property since all RERI error banks would need
it.

Is there anything in the JHB100 error banks that differs from the RERI
spec?

The driver could match the generic compatible since it looks like it
would work for any RERI error bank.

Thanks,
Drew
