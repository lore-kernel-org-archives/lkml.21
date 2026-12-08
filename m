Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739457;
	b=FmKqyM4X1uIuxAv1nqoMVd34qRohexynGGIJE3wHV8A3gRiS4qaeacPaNDtDpxLorpSi
	 Z9EU7HKJDpa1oCJqffrw0bS1hk/l/K4efJYtvfoClpoOriUBdvc7ehV/dqsNDLAak7i2p
	 SecXuzSAU4ilxFpYrYQU2b1V1m3DrUX2KMRGBxdO2ozROVqgErZEq1JFjW5Mh4YunA3rF
	 2eAueocxbO/ciQ2J0JvhNZX8flRHy3jCDGDoDu5nBIaXmIt228I9aa9tShncWT4Ov8NPG
	 TrYDsLxhtNMl4i9SN2WGE86I63R0pvtJRAQ80cLZoVkh//hLqDJj5OxcdXohCqfWtrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739457;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e+vv9iEsMGk4iIFDKsllpJDrrgcfm6guFroH4pOo7xQ=;
	b=zzAnwsvrEL+Yv8utijNGE+lwUBL9qDlcVU/k+3BGwAB8dHqx8fXQj5m4LbTMNfDV2/7Z
	 l3WNYAaMCxXCfrumQ/HUdsu/kznJ3mO15/WGtksnBAcl78fNJnGAZqis3zpJcDGuHIHLH
	 WCR60uVmTP3UwF9XgKB1v9t0AYQlPNct+F0UFEabNuSoAaiHd2iai9GtvqsHhwgnYH6rb
	 4HAclKB61v3p2DIfvkNfkvG6dSZLXpd9r7kUlmI9LLi/u62oE6Q+t4RLAe2ROPG96sODj
	 /nCY/rDQxK8WvXtQUJu0z4sXRMFwJpcPUkaxA1lBog8bFeYMnba/jenZEex/WflCg9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHsHvJZQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E381606A31D;
	Tue,  8 Dec 2026 14:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHsHvJZQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8DB1F0092B;
	Tue,  8 Dec 2026 14:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739457;
	bh=e+vv9iEsMGk4iIFDKsllpJDrrgcfm6guFroH4pOo7xQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AHsHvJZQxMSPH/Pei889j/RnQDXdT8lGtBJLQFYSLgZC9ib4B06Z6FoMUoul5anFY
	 jeW7OsciMDrlnc5xW1IC/EZ3GgIUGoF3q0SFvSygZ1NziixreWhzvYjMqe9TMpjg46
	 ymC2A0+RYqpLl84b2MiRl8rTVbJjGomYHj3WY0rUxaZsLibSZgtXeOoAEnZNM95kew
	 3WBMEBwrGON7R++2P76yrrWA4GJBle+XoW6p6LW6g4u6OA8V6qdxuRHQtYjNlZSrQb
	 I6zxhtZp+bhrZGeUbWGxCAOYuMvOo8ArVUgtOoToirXkbVYwjZcc2R9Fci88i8Ernw
	 UAtuqPUt7KwWQ==
Date: Tue, 8 Dec 2026 08:17:34 -0600
From: Rob Herring <robh@kernel.org>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v2 5/8] dt-bindings: arm: qcom: add QECP owned CoreSight
 STM
Message-ID: <20261208141734.GA3785387-robh@kernel.org>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
 <20261130-introduce-qcom-qecp-feature-v2-5-dff9ae87327b@oss.qualcomm.com>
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
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-5-dff9ae87327b@oss.qualcomm.com>

On Mon, Nov 30, 2026 at 03:11:33PM +0800, Jie Gan wrote:
> On the Qualcomm Hawi and Maili SoCs, a CoreSight System Trace Macrocell
> (STM) is owned by the Qualcomm Embedded Co-Processor (QECP). Its control
> registers are only accessible from the QECP, which configures, enables
> and disables the STM on request of the operating system. The stimulus
> ports remain accessible to the operating system for writing trace data.
> 
> Add a binding for this STM. Both the control register region and the
> stimulus port region are described, as for the generic CoreSight STM.
> The control registers are only accessible from the QECP, whose firmware
> identifies the STM by their base address. The firmware service used to
> control the STM is fixed for each SoC, so it is implied by the SoC
> specific compatible rather than described in the devicetree.
> 
> The Maili STM is compatible with the Hawi one and uses the Hawi
> compatible as fallback.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
>  .../bindings/arm/qcom,coresight-qecp-stm.yaml      | 76 ++++++++++++++++++++++
>  1 file changed, 76 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
> new file mode 100644
> index 000000000000..1461ee294739
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
> @@ -0,0 +1,76 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/arm/qcom,coresight-qecp-stm.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm QECP owned CoreSight STM
> +
> +maintainers:
> +  - Jie Gan <jie.gan@oss.qualcomm.com>
> +
> +description: |
> +  The System Trace Macrocell (STM) is a CoreSight trace source for software
> +  instrumentation, made up of memory mapped writes to its stimulus ports.
> +
> +  On some Qualcomm SoCs the STM is owned by the Qualcomm Embedded
> +  Co-Processor (QECP). Its control registers are only accessible from the
> +  QECP, which configures, enables and disables the STM on request of the
> +  operating system. The stimulus ports remain accessible to the operating
> +  system for writing trace data.
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - const: qcom,hawi-qecp-stm
> +      - items:
> +          - enum:
> +              - qcom,maili-qecp-stm
> +          - const: qcom,hawi-qecp-stm
> +
> +  reg:
> +    items:
> +      - description:
> +          STM control register region. The registers are only accessible
> +          from the QECP.
> +      - description: STM stimulus port region.
> +
> +  reg-names:
> +    items:
> +      - const: stm-base
> +      - const: stm-stimulus-base

'stm' and 'base' are redundant. Perhaps 'ctrl' and 'stimulus'.
