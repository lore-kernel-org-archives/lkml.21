Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716001;
	b=2lyRYpjReZnTcVSE13CVGxxR5Kzs8yfPUqkA5XbFMTTeTzHFOtLo8XDJtqXIkmJdoXGJ
	 Zmux9xUkkBjIVnEWTxJzvjy+z1O7A1++zTt2adjlRwg9PHPzxw3Y7d4ye1QScEvZaIo52
	 vqd8ws9bnrl8P1s7avJLt+YjIRp7agaJ0xGj2WXX2/io/rkfVAk9/myi2Vk5eebCA7Jb2
	 hCInmuMwJyw9KQa+VEVLDWINzODE6w7NeOnuYk8xoyqXeEloHfpB9snSZhhl2TOz9VM5a
	 ulW5GHKtdR7XmN40cWnxz+wpQSxWHlecMIu4awoUvS7nMv1er6hC08cIAgXIgJ0EtMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716001;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=b5/yG63yW5f3xn7P4lUFWHG4hMNqVLWUEDm/5KSJB4Q=;
	b=oQ7z/5/1nIRlbeXQ4INheDM6xmm2qywpA+v8hUfpVukNLaqzzxch2dD+v0quPOSZcVqS
	 uwmedKMrXP0N02vdqz4o9ezPYQ4E9+7htz4uMd5iany69ck+aXDWXbdfQjtmG3iDhhw+a
	 Lx5azkDT+sY9PTWiI0vcpHVFG94KxVX02xCqb2bihZyl9eYyOXjJImWT5Ruq+DJZ2a8HH
	 uJrT18NnVrC5V0KXYQ9EPXjuuWrUEO/FI21TbEXj58a8u7Cg4talBNBjZ2gbLdPu5aYkv
	 8igaeUHWMjJpH8Y09/en2399BLP6B9I+Tr8B1IlNJejOXaj+c3+b1S7CffW2BdLOY7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8MKS0z8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D2D606A31D;
	Tue,  8 Dec 2026 07:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8MKS0z8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40BE21F00936;
	Tue,  8 Dec 2026 07:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796716001;
	bh=b5/yG63yW5f3xn7P4lUFWHG4hMNqVLWUEDm/5KSJB4Q=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=l8MKS0z85PBLV0g62P78i33fJZivLxcZXdlD49T9qxrUS/2MmF+CdXNb6VRR0rty5
	 hlIWJLaSylMM5ZTa+WgVgZeFYACSjW6Gs+qTu6ZkZmkwgF6qfhro34ro46qU1yG7im
	 CvA4+GUc7I2eqIBZ3n3Zi305XnMY7Ma0+u4e0y0KHx1e4Vi/umV5Xb581nThY/lMiT
	 NQj9z9LBYrqnhyH5EuzzQFJW3c+8msMc8hnkq9ggtw/WryAczzocBm1QXzONn6yDEg
	 N+INN0jZajrzvy4Wk5Rvaj+1g6x4XtsugQNqnnWJBCHtI08Kp/a7DRJwPRoNoDbCcz
	 INaMbBOyGWXWw==
From: Thomas Gleixner <tglx@kernel.org>
To: =?utf-8?Q?V=C3=ADtor?= Hugo Silva <vitorhg20080@gmail.com>,
 linux-riscv@lists.infradead.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Radu Rendec <radu@rendec.net>
Subject: Re: [PATCH RFC 04/19] irqchip: Add Espressif ESP32-P4 CLIC support
In-Reply-To: <20261125233020.1380594-5-vitorhg20080@gmail.com>
References: <20261125233020.1380594-1-vitorhg20080@gmail.com>
 <20261125233020.1380594-5-vitorhg20080@gmail.com>
Date: Tue, 08 Dec 2026 08:46:37 +0100
Message-ID: <874icojjtu.ffs@fw13>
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
> Register a hierarchical IRQ domain for the ESP32-P4 CLIC. Handle
> per-CPU software and timer interrupts and support active-high level
> triggering on the 32 external interrupt inputs.

This tells _what_ the patch is doing, which can be seen from the
code. It should tell something about the chip and potential oddities to
look for.

> Tested on the Waveshare ESP32-P4-Module-DEV-KIT hardware.
> Verified that the CLIC handled local timer interrupts from the
> CLINT and external interrupts routed through the interrupt matrix.

We assume that this tested when you submit new code. Nobody cares which
board you used and what you verified.

Also this is mumbling about an interrupt matrix, but I can't find even
the word matrix anywhere in the code.

> AI assisted with driver development, validation and testing.

Put that below the '---' seperator=20

> --- /dev/null
> +++ b/drivers/irqchip/irq-esp32p4-clic.c
> @@ -0,0 +1,178 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Espressif ESP32-P4 Core-Local Interrupt Controller
> + *
> + * Author: V=C3=ADtor Hugo Silva <vitorhg20080@gmail.com>
> + * ESP32-P4 Technical Reference Manual, section 2.9.2 (CLIC)
> + * https://documentation.espressif.com/esp32-p4_technical_reference_manu=
al_en.pdf

This link is stale by the time the patches hit mainline.=20

> +static struct irq_domain *esp32p4_clic_domain __ro_after_init;

What's this pointer for? It's assigned in probe() and nothing uses it.

> +static int esp32p4_clic_domain_alloc(struct irq_domain *domain,
> +				     unsigned int virq, unsigned int nr_irqs,
> +				     void *arg)

You have 100 characters. Get rid of the line breaks as far as possible.

> +static void esp32p4_clic_handle_irq(struct pt_regs *regs)
> +{
> +	unsigned long hwirq =3D regs->cause & ~CAUSE_IRQ_FLAG;
> +
> +	if (generic_handle_domain_irq(esp32p4_clic_domain, hwirq))
> +		pr_warn_ratelimited("ESP32-P4 CLIC: unhandled IRQ %lu\n", hwirq);

The interrupt is not handled because it is not mapped. So the pr_warn()
is fine, but shouldn't you mask it as it might come back forever if unmaske=
d.

> +static int __init esp32p4_clic_init(struct device_node *node,
> +				    struct device_node *parent)
> +{
> +	struct irq_domain *domain;
> +	void __iomem *base;
> +	unsigned int hwirq;
> +	int ret;
> +
> +	base =3D of_iomap(node, 0);
> +	if (!base)
> +		return -ENOMEM;
> +
> +	domain =3D irq_domain_create_hierarchy(NULL, 0, CLIC_NR_IRQS,
> +					     of_fwnode_handle(node),
> +					     &esp32p4_clic_domain_ops, base);
> +	if (!domain) {
> +		ret =3D -ENOMEM;
> +		goto err_unmap;
> +	}
> +
> +	ret =3D set_handle_irq(esp32p4_clic_handle_irq);
> +	if (ret)
> +		goto err_remove_domain;
> +
> +	esp32p4_clic_init_irq(base, IRQ_M_SOFT);
> +	esp32p4_clic_init_irq(base, IRQ_M_TIMER);
> +	for (hwirq =3D CLIC_FIRST_EXT_IRQ; hwirq < CLIC_NR_IRQS; hwirq++)

  for (unsigned int hwirq ....)
=20=20
> +		esp32p4_clic_init_irq(base, hwirq);
> +

Thanks,

        tglx
