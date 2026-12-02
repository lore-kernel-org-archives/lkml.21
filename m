Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229887;
	b=gEYMrRcBLELLi26Jkr+c+oQKZIB8bffm5VBqw33HmENVdwdirI3lzfvym4MRsM+tJgdZ
	 /KJj9Hl/YwUTkp3bcStTlfFlA69zyCu23INy3XiWnHCv5qwnunjDjOzJ2wdoDU4ZXCzqW
	 Po9bmzBSSu8f9W4FXX1njCltG10fvKvyK7QfReKWjnkfHZwnOPbI4+wj13iFd7UHxfbtr
	 qcka3yneh54MBa1GxM6j69jhugtgY+LFln93HeG+iMuy5y4Nk4QeoG9Lg2uCdFZM0jvTE
	 oNQY86L7buIYj8CSgnEBWVnSdnv2ttI4hN1LhFhGDSSpb0FmpuZqswRJR7waNtH0/jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229887;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ddWW+Ect3fm2gfYI62XNW5/aoCdL05rw4lXj2zl1sCE=;
	b=mtWdMjVa/+eJa/rqrWnjOX65WMLi5bMEwr16KejBTEJTHFj2BPiUSyBsuMVJYhYTlvFh
	 +VMGJtwthZZjV65MVtkGuMdyqxtH4t1RFXW4lXZLkjAVQA1OpMrslPS+UNrcAPD6BHSO4
	 KGHwrPlNfA2vZJuHzrFk5MVztmFg2fiB/HGx0eaQS1G71orbzgc4HZgqglfx+UcQSd2ye
	 OyPNcIkdiHnNq/yIIOh/+LEHxKWBGJfJagkRI5vjBU5in33EZSErBeZnWvOl9sSic1z53
	 6i7MOTU3jgWRQNkRJMcmMfDcm7TsTZdQqy3vkta4ZqN3AV98mwFcs1oW3iLM21koUCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=vu7RiqMf;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319B0606A327;
	Wed,  2 Dec 2026 16:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 319B0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=vu7RiqMf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796229887; x=1827765887;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ttqX75pc2kvkpmdGsTroVOzSpP+r3j3x/YRXU9Sdj/k=;
  b=vu7RiqMfjDcPK/vES49itnorsdFkdErET/+Mv6GIzOuwCLwgwPktZaWG
   eJJ1qGv/9DLarOknBY885Uu1GpsCcb0SE1xJVKuDXw8OTsB3Tiqqp3gjj
   FQ7ZVWVYjBdlo6/UP0YsZ6+3wTFlOvHLWwRC1INRuc+9IbY4UtCi6ZDpq
   TulUQPyVdzuH08Z56k4R63Jp9Dx8saPo+I6BWgVIDAGw/NLMoN0piPs0B
   HTSoG5ndFo38NaPngvgJBYO+h9oFZg5dKvV4HIPF4af2YeYIYGjuhv+NI
   bflAv6Vu7nYyyKWuj4UrimF6wzFkF9q/fUGqfYYyb1e059VdRL7J4whmJ
   g==;
X-CSE-ConnectionGUID: l/iUu/+MToKEZ33GioSIYw==
X-CSE-MsgGUID: 4DzKBC9ITXSQ8FGMc9N7WQ==
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="66376374"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 09:44:46 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 2 Dec 2026 09:44:45 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Wed, 2 Dec 2026 09:44:44 -0700
Date: Wed, 2 Dec 2026 11:44:43 -0500
From: Charles Perry <charles.perry@microchip.com>
To: Conor Dooley <conor@kernel.org>
CC: Charles Perry <charles.perry@microchip.com>, Thomas Gleixner
	<tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Romain Caritey <romain.caritey@microchip.com>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: interrupt-controller: document
 Microchip PIC64-HPSC/HX NVM intc
Message-ID: <axBK-7FAmKGxhULp@MON-LT-C78453.mchp-main.com>
References: <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-0-e87ed786dc1b@microchip.com>
 <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-1-e87ed786dc1b@microchip.com>
 <20261201-civil-scrap-ac3460e2623c@spud>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261201-civil-scrap-ac3460e2623c@spud>

On Tue, Dec 01, 2026 at 06:13:23PM +0000, Conor Dooley wrote:
> On Tue, Dec 01, 2026 at 11:06:26AM -0500, Charles Perry wrote:
> > Microchip PIC64-HPSC features 4 NVM subsystems, each composed of a NAND,
> > xSPI and pflash controller. PIC64-HX features 2 NVM subsystems, each
> > composed of the same controllers as for PIC64-HPSC, with the addition of an
> > eMMC/SD controller.
> > 
> > For each of these SoCs, the interrupts of each of the NAND, xSPI and
> > eMMC/SD controllers go through a local NVM interrupt controller which then
> > connects to the APLIC.
> > 
> > Document PIC64-HPSC/HX NVM interrupt controller.
> > 
> > Signed-off-by: Charles Perry <charles.perry@microchip.com>
> > ---
> >  .../microchip,pic64hpsc-nvm-intc.yaml              | 59 ++++++++++++++++++++++
> >  1 file changed, 59 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml
> > new file mode 100644
> > index 000000000000..3c5241a6724f
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml
> > @@ -0,0 +1,59 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: Microchip PIC64-HPSC/HX NVM interrupt controller
> > +
> > +maintainers:
> > +  - Charles Perry <charles.perry@microchip.com>
> > +
> > +description:
> > +  The PIC64-HPSC/HX NVM interrupt controller is an on-chip controller that
> > +  aggregates interrupts from the xSPI, NAND and eMMC/SD controllers.
> > +
> > +properties:
> > +  compatible:
> > +    oneOf:
> > +      - const: microchip,pic64hpsc-nvm-intc
> > +      - items:
> > +          - const: microchip,pic64hx-nvm-intc
> > +          - const: microchip,pic64hpsc-nvm-intc
> > +
> > +  reg:
> > +    maxItems: 1
> > +
> > +  interrupts:
> > +    maxItems: 1
> > +
> > +  interrupt-controller: true
> > +
> > +  "#interrupt-cells":
> > +    const: 1
> > +
> > +required:
> > +  - compatible
> > +  - reg
> > +  - interrupts
> > +  - interrupt-controller
> > +  - "#interrupt-cells"
> 
> Is this block actually unclocked? Otherwise, it seems fine to me.

Yes, it does have a clock. I'll add it in v2.

-- 
Thanks,
Charles
