Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720296;
	b=yaSNvhOurq5iPK1sHD9WWB0MaAwjgm2t7B7sf2RidkCurv+bGy1G1cvr94W2vyqYyOLb
	 p7tla6ZSdpaZ3Z0WsUnKipnn6ps17vFB3xsuGNE95w31J3EuULf+jv0m49aj/doZby4Vk
	 5iOcPCRDQ2PE3SPZEqLaJ8u8SHbj2+su51vtRoHprDiswHaw0otbVPA8LYvY7D1QpX4RP
	 gLTMzEwk0GoNYf8MlPUS2bDbVunNg81ikdd6m/nMsIFmL/DLOC9q1uf/o5iXeDKhJQ5tL
	 uvhHnlUHciyvepyoh9nnBIrqIzqWmKqFFpU+5j+h+gk45LSR3xD86C/GWI8T4xCNW4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FCie8gBYNFbuELIOLihJmjMARRc/0w4lZLwv5x7lGgw=;
	b=D8KhQ7z2czpAi+hpqxi3X/7YoQGVYi4i5Fe1jwKTxtpnwY2U5AdwR74NiGfGxktNKtRD
	 u58Cb4VwbVTSmdBuqHdfK/46dkgDMqzWPpPtolcROFV1Ms+lo11hXfB7lzo6vLIC2OfpD
	 QQO9w07dh6YV3waipg3gpxF+lC+RXuFMoMUNvnKjrFfRbwq3f4Q9y7QxCrvs1HjQNIt4c
	 f/7b5Z0f+5CvVMLhEieAdkbzjWYI5nZt+wJzgP/W0gJYzUJ5hORLcHLrjI2huBvcN2CeU
	 Nz3SY2oVLa5Y9UVr61fZlNV+9VC+XM0UjcROQJ1KNQzHL3G0a6DHdHiENfMspgRVIdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyFyViOG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F04606A31D;
	Tue,  8 Dec 2026 08:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyFyViOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604B21F0092B;
	Tue,  8 Dec 2026 08:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720296;
	bh=FCie8gBYNFbuELIOLihJmjMARRc/0w4lZLwv5x7lGgw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=kyFyViOG78HiXW0H3LMYQTM6z+CXD10saKdWm3qb0PiwqSdfKuIbcE33jVZLYhf77
	 C//dppUQTOCp8aGzdQ+72WPqlejkdASqIDNxgQ+3wMI4KgUcdC7iTKkyhygLRHAWCP
	 p+Jb0CnyTZDyvjzcsqnuasZtQdQoheD4Is7piEPog4RhmCT/VQQ5IwevpUPCMkuRsJ
	 G6UNDG3tmpWvffxrVSeSS7Ec6I/itHPBtUiVPNrqKmOokqRkzi9dh8PYPIjQe092iV
	 i9kfaCWNUaNaNNPhKZE9y/n+Gveq5eZOIXJXOax8Ob4k8grdq5mXrPDUfyRl1LiCYg
	 IVRTgFR02ct3Q==
From: Thomas Gleixner <tglx@kernel.org>
To: =?utf-8?Q?V=C3=ADtor?= Hugo Silva <vitorhg20080@gmail.com>,
 linux-riscv@lists.infradead.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Radu Rendec <radu@rendec.net>
Subject: Re: [PATCH RFC 06/19] irqchip: Add Espressif ESP32-P4 interrupt
 matrix support
In-Reply-To: <20261125233020.1380594-7-vitorhg20080@gmail.com>
References: <20261125233020.1380594-1-vitorhg20080@gmail.com>
 <20261125233020.1380594-7-vitorhg20080@gmail.com>
Date: Tue, 08 Dec 2026 09:58:12 +0100
Message-ID: <871p7sjgij.ffs@fw13>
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
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25 2026 at 23:30, V=C3=ADtor Hugo Silva wrote:
> Register a child IRQ domain for the ESP32-P4 interrupt matrix.

I'm not seing much of a matrix here. That thing is an interrupt router,
no?

> Allocate a CLIC external interrupt input for each peripheral interrupt
> and program the route when the interrupt is activated. Support
> active-high level interrupts for source numbers 0 through 127.

See previous reply. Explain what this matrix thing is about and not
which implementation details to used.

> +#define CLIC_FIRST_EXT_IRQ	16

I've seen this define in the other driver already.=20

> +#define CLIC_LAST_EXT_IRQ	47

which defines CLIC_NR_IRQS 48=20

Oh well.

> +static const struct irq_chip esp32p4_intmtx_chip =3D {
> +	.name		=3D "ESP32-P4 interrupt matrix",

No spaces in the chip name. That confuses parsers.

> +	.irq_mask	=3D irq_chip_mask_parent,
> +	.irq_unmask	=3D irq_chip_unmask_parent,
> +	.irq_set_type	=3D irq_chip_set_type_parent,
> +};
> +
> +static int esp32p4_intmtx_domain_alloc(struct irq_domain *domain,
> +				       unsigned int virq, unsigned int nr_irqs,
> +				       void *arg)
> +{
> +	struct irq_fwspec *fwspec =3D arg;
> +	struct irq_fwspec parent_fwspec =3D {
> +		.fwnode =3D domain->parent->fwnode,
> +		.param_count =3D 2,
> +		.param[1] =3D IRQ_TYPE_LEVEL_HIGH,
> +	};
> +	unsigned int clic_irq;
> +	int ret;
> +
> +	if (nr_irqs !=3D 1 || !fwspec || fwspec->param_count !=3D 2)
> +		return -EINVAL;
> +	if (fwspec->param[0] >=3D INTMTX_NR_MAP_REGS ||
> +	    fwspec->param[1] !=3D IRQ_TYPE_LEVEL_HIGH)
> +		return -EINVAL;
> +
> +	/* The IRQ domain core serializes allocation across the hierarchy. */
> +	for (clic_irq =3D CLIC_FIRST_EXT_IRQ; clic_irq <=3D CLIC_LAST_EXT_IRQ;
> +	     clic_irq++) {
> +		if (!irq_find_mapping(domain->parent, clic_irq))
> +			break;
> +	}
> +	if (clic_irq > CLIC_LAST_EXT_IRQ)
> +		return -ENOSPC;

You get creativity points here, but seriously?

The whole point of hierarchical domains is that the child lets the
parent domain(s) deal with an allocation request and let that fail when
it can't be granted.

Your overall design is flawed because you make the CLIC domain a mix of
handling the fixed per CPU interrupts (0 .. CLIC_FIRST_EXT_IRQ - 1)
directly and at the same time handle dynamic allocations for the
external interrupts which come through the router.

Instead of doing this all in one magic, which requires you to do these
workarounds, seperate the per CPU interrupts out into their own domain
which sits on top of the CLIC root domain.

              | -- [PERCPU]
      [CLIC]--|
              | -- [EXTINT]

The PERCPU and the EXTINT domains are those which are exposed via OF for
mappings.

Then allocations become:

percpu_alloc()
        if (fwspec->param[0] >=3D FIRST_EXT_IRQ)
        	return -EINVAL;

        set_percpu();
        set_hwirq_and_chip();

	alloc.param[0] =3D fwspec->param[0];
        alloc.param_count =3D 1;
	return irq_domain_alloc_irqs_parent(..., &alloc);

extint_alloc()
        if (fwspec->param[0] ...)
        	return -EINVAL;

        set_hwirq_and_chip();

	alloc.param[0] =3D CLIC_ALLOC_DYN;
        alloc.param_count =3D 1;
	return irq_domain_alloc_irqs_parent(..., &alloc);

clic_alloc()
        if (fwspec->param[0] < FIRST_EXT_IRQ) {
                set_domain_info();
                return 0;
        }
        if (fwspec->param[0] !=3D DYN)
        	return -EINVAL;

	cld =3D domain->host_data;
        hwirq =3D find_first_zero_bit(cld->exints, NUM_EXT);
        if (hwirq >=3D NUM_EXT)
        	return -ENOSPC;
        set_bit(hwirq, cld->extints);
        set_domain_info(...);
        return 0;

Or whatever fwspec param protocol you define here to communicate between
percpu/exint and clic domains and all these hacks go magically away.

No?

Thanks,

        tglx
