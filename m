Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309915;
	b=B2znYwBSo6dMF+ptDOUBqC9NjXxn2dkbkCI/28QhJpbCY4M06CsFv+W0Wo5JTnBRDrXE
	 3XNrVNvnsPW0dJpkdYxNi5gfXfxcbdlkTGyOumT0M90lhyUOnkpjj+dH93N2kWQKKRXpu
	 wy6TE3VmXLJUQlcacCYkZa9biKJlMqqWQqv8kRmTB0dDSFOPKZD1X9MSfYYyPf6MVhDon
	 HCRh+KZ4fXdTiHp0//h2/PEV9hagknIJc8xF6SWwyWcRpMMjz4wdGYCNwRGb/q/kIoF7Z
	 5FmsakoubTT4acPTe63vV/KLs8SvDah+4DmVumO83qrRiewzHpXdH8GGkwrcLApeCZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309915;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FXtWgb3e35/SLLgckQwz9HTipW3RqGXCZIAfa3R9IUo=;
	b=WJVm5FAGW+Pq1PGJj1lAJEMrIFuddxZAnEFvMaq3BE9nZAsHz0ddscStc5DlNHCH5DPW
	 X+1XeQtKfrS2sOBPGwezy4Mmw53TE8O+oWBrynjkevCftfbItFfNSqaIMYSVJV3YwskVS
	 hghB5k4TzAn6ey6sxdx5mMXfCzjMemqJ8TJ+WyEbYPZPU4X83zy6J5nyOGryQFAI3ojjy
	 vTviqVvsS2JHDLuxfD9nxsYG2kC1eZ/dVe6fY4+mD9ililT0onPFvFrTKRbJkqJvBWYnV
	 u36xs6rUucN/ENcmVVMlgPQYIIF0XoBU6wUsB+1r331SCn+16wQK1gUi7JXwHj+aFLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0sd1Nvw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C0E606A32C;
	Thu,  3 Dec 2026 14:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0sd1Nvw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F1871F00924;
	Thu,  3 Dec 2026 14:58:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309914;
	bh=FXtWgb3e35/SLLgckQwz9HTipW3RqGXCZIAfa3R9IUo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D0sd1Nvwh0XsKztdjBItdwA8SXhmQuJ14U2hfuUECuY69bNzB7cDbxFvROMVCy+Yu
	 KKqYZGde0zj1zgT0K6AIa5zh0i7hRge1jvSOjbO/a+ywZJE7QPrRek+RGSLCsIz2si
	 Aw+gVG8crZ2R7d/E7Ydy7rniuhl7TqyHyUX2cLYz4pIQx8Y5ypIHkcM5KjOg6Y+R81
	 RrbmZ5qSE8V9/+eaRoMtVvHVLIM8x5RaFEwk/OUJDutou8CcTScYM7cx70sfn4dpeo
	 SZmdupZ04mv63xzcbKE9yTP+skiiq04J6ZXQD+BvLqoxWrlbXTJQr/kfay4j8EBgzx
	 9IsKipZxqlkaw==
Date: Thu, 3 Dec 2026 08:58:32 -0600
From: Rob Herring <robh@kernel.org>
To: Drew Fustini <fustini@kernel.org>
Cc: Adrien Ricciardi <aricciardi@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
	Atish Patra <atish.patra@linux.dev>,
	Babu Moger <babu.moger@amd.com>, Ben Horgan <ben.horgan@arm.com>,
	Borislav Petkov <bp@alien8.de>, Chen Pei <cp0613@linux.alibaba.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Dave Martin <Dave.Martin@arm.com>, Fenghua Yu <fenghuay@nvidia.com>,
	Gong Shuai <gong.shuai@sanechips.com.cn>,
	Gong Shuai <gsh517@gmail.com>, guo.wenjia23@zte.com.cn,
	James Morse <james.morse@arm.com>,
	Kornel =?utf-8?Q?Dul=C4=99ba?= <mindal@semihalf.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, liu.qingtao2@zte.com.cn,
	Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
	Peter Newman <peternewman@google.com>,
	Radim =?utf-8?B?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Sunil V L <sunilvl@oss.qualcomm.com>,
	Tony Luck <tony.luck@intel.com>, Weiwei Li <liwei1518@gmail.com>,
	yunhui cui <cuiyunhui@bytedance.com>,
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
	Zeng Heng <zengheng@picoheart.com>, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org, x86@kernel.org,
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v13 4/5] dt-bindings: riscv: Add binding for CBQRI
 controllers
Message-ID: <20261203145832.GA2762559-robh@kernel.org>
References: <20261203-dfustini-atl-sc-cbqri-dt-v13-0-eaa688b1624c@kernel.org>
 <20261203-dfustini-atl-sc-cbqri-dt-v13-4-eaa688b1624c@kernel.org>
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
In-Reply-To: <20261203-dfustini-atl-sc-cbqri-dt-v13-4-eaa688b1624c@kernel.org>

On Thu, Dec 03, 2026 at 01:57:05AM -0800, Drew Fustini wrote:
> Document the device tree binding for RISC-V CBQRI capacity and bandwidth
> controllers. Each controller is named by a device-specific compatible
> followed by the generic compatible. The binding also describes the
> common riscv,cbqri-rcid and riscv,cbqri-mcid properties, and the
> riscv,cbqri-cache phandle, required for capacity controllers, that
> links a capacity controller to the cache whose capacity it allocates.
> 
> Reviewed-by: Conor Dooley <conor.dooley@microchip.com>
> Reviewed-by: Zeng Heng <zengheng@picoheart.com>
> Co-developed-by: Adrien Ricciardi <aricciardi@baylibre.com>
> Signed-off-by: Adrien Ricciardi <aricciardi@baylibre.com>
> Signed-off-by: Drew Fustini <fustini@kernel.org>
> ---
>  .../devicetree/bindings/riscv/riscv,cbqri.yaml     | 98 ++++++++++++++++++++++
>  MAINTAINERS                                        |  1 +
>  2 files changed, 99 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/riscv/riscv,cbqri.yaml b/Documentation/devicetree/bindings/riscv/riscv,cbqri.yaml
> new file mode 100644
> index 000000000000..160b0bc797b1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/riscv/riscv,cbqri.yaml
> @@ -0,0 +1,98 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/riscv/riscv,cbqri.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: RISC-V Capacity and Bandwidth QoS Register Interface (CBQRI) controller
> +
> +description: |
> +  The RISC-V CBQRI specification defines capacity-controller and
> +  bandwidth-controller register blocks that allocate cache capacity and memory
> +  bandwidth to resource-control IDs (RCIDs) and monitor usage per
> +  monitoring-counter ID (MCID):
> +  https://github.com/riscv-non-isa/riscv-cbqri/blob/main/riscv-cbqri.pdf
> +
> +  Allocation and monitoring share one register block, and a controller may
> +  implement either or both. A driver discovers which at runtime from the
> +  capabilities register, so the compatible names only the controller type. It
> +  does not distinguish allocation-only, monitoring-only or combined
> +  controllers, and no property declares monitoring support.
> +
> +maintainers:
> +  - Drew Fustini <fustini@kernel.org>
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - items:
> +          - enum:
> +              - tenstorrent,ascalon-shared-cache-controller
> +          - const: riscv,cbqri-capacity-controller
> +      - items:
> +          - not: {}
> +            description: Needs a vendor-specific compatible
> +          - const: riscv,cbqri-bandwidth-controller
> +
> +  reg:
> +    maxItems: 1
> +    description:
> +      The CBQRI controller register block.
> +
> +  riscv,cbqri-rcid:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description:
> +      The maximum number of RCIDs the controller supports. RCIDs are the
> +      resource-control IDs that allocation operations target.
> +
> +  riscv,cbqri-mcid:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description:
> +      The maximum number of MCIDs the controller supports. MCIDs are the
> +      monitoring-counter IDs that usage-monitoring operations target. Present
> +      on controllers that implement monitoring.
> +
> +  riscv,cbqri-cache:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Phandle to the cache node whose capacity this controller allocates.
> +      Applies to capacity controllers that back a CPU cache. The cache level
> +      and the harts sharing it are taken from that node's cache topology.
> +
> +required:
> +  - compatible
> +  - reg
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: riscv,cbqri-capacity-controller
> +    then:
> +      required:
> +        - riscv,cbqri-rcid
> +        - riscv,cbqri-cache
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    l2_cache: l2-cache {
> +        compatible = "cache";
> +        cache-level = <2>;
> +        cache-unified;
> +        cache-size = <0xc00000>;
> +        cache-sets = <8192>;
> +        cache-block-size = <64>;
> +    };
> +
> +    qos-controller@a21a00c0 {
> +        compatible = "tenstorrent,ascalon-shared-cache-controller",
> +                     "riscv,cbqri-capacity-controller";
> +        reg = <0xa21a00c0 0xf40>;
> +        riscv,cbqri-rcid = <16>;
> +        riscv,cbqri-cache = <&l2_cache>;

Is there any reason why this node can't be the L2 cache? Is this really 
a separate block?

Rob
