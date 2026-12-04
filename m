Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389655;
	b=SbGd4dn+TJw81eLRCHtH/bldKh/3WLzL5wz3+uFiczb5k3Ax0CKmYMiu/q7rI09TtARP
	 GeZ1VesDTL65jj+wqL9FKny+rmt9FFUPIlc1hpWzjIv062I2PkbFDKeMwSOiwRYlmW4+B
	 OTZaa7K77ND7VzOi4xImvLtPNc+EcINIpYlPjf1bcecEcu9ksLOzua58V1UfarjzbuRJA
	 d31LH5UBLeKFC+njQuPQ7pkzRStlOYMFmfwec3og6hMoxFo/RNTDiT0yJW3ZY3qKNE1gh
	 1mKd4xl5/6eMkOJLfTFXzOJo2PhtaKYBTrhxoPjX6smV8cFl8vlqFzfT0udnU4nG1Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389655;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=XN8Prkt9NAloFYBbqw0p5FwuXlhbq5SH2xzoD4Ysqoc=;
	b=lVo6yt2mdfaj8KhTXqVS2gTfefNvVjG4Yd4EgaCLbF/38frM0cNziP7IJzXF9EBH8m5E
	 uJQFqox7z/tjsI2UgfFqIED51uoCH7Ts0CQeOaEGnD5ktvU++xa/BYwb3OLjGUJzEYQpe
	 XLDthzJnaAeK+ty5XmbZMmBv/CDKhnlAgcMqYL2y/s42lsZZTDRt8t+K6jY1UNLJyxwwl
	 Aemw0MQgoGP/Gd8jBNqChP7xkZevGLheZkKlR3uAqebIO9ulr+84ycHYSzAOcvPRxldCC
	 58TQPRJqqgNPzvlOj8lDqVl2qOALLRVtG0TZgtD5VyF9HKCHs192qBbCzYbUIxZpyXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUTg0DS6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B31A606A332;
	Fri,  4 Dec 2026 13:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUTg0DS6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E10A1F000C2;
	Fri,  4 Dec 2026 13:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389654;
	bh=XN8Prkt9NAloFYBbqw0p5FwuXlhbq5SH2xzoD4Ysqoc=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=ZUTg0DS6+l+THEzzUwRKZSuUQUj2Y9q5B9iuUqh4fWIt9tQDSWlI59BlA+Ylh26ix
	 OpjP5XkrU4CRdgpcKyhWiyop/ln2WJLJ6CrHNqv/MV5HQazzpKSewACjt860UiFjpO
	 EOP9zaE5NUanQo23fB7n74594EWL62bcWzVgjzzxiCfBxeAKjFYsbiJOqBFdVrrYbb
	 cwp49TpIwirh3JaMZuUj78xRtNhDGJFTDCaR54u4v8osPQlgLeRVrkUXztHRrfaikd
	 kASl7RtJbYzPOH7RhaKSm3I5H5gN+/y18osJeDhSQINiltKQSZXSXLnipDl6OUHNeh
	 vNQXPuyf8XmLg==
Date: Fri, 04 Dec 2026 07:07:32 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
In-Reply-To: <20261204-nvmem-byte-mask-for-split-macaddr-v5-1-13c12a99383f@oss.qualcomm.com>
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
 <20261204-nvmem-byte-mask-for-split-macaddr-v5-1-13c12a99383f@oss.qualcomm.com>
Message-Id: <179638952505.2348566.14750622000881517504.robh@kernel.org>
Subject: Re: [PATCH v5 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
 Ethernet MAC layout


On Fri, 04 Dec 2026 14:22:25 +0800, Hongmei Xu wrote:
> Add a device tree binding for the Qualcomm eFuse Ethernet MAC address
> NVMEM layout driver. The layout handles cells whose bytes in the QFPROM
> may not be contiguous.
> 
> Each cell node specifies the physical eFuse offset and size via reg.
> An optional byte-mask property selects which physical bytes contribute
> to the 6-byte output MAC address; selected bytes are compacted in
> ascending bit-index order. Without byte-mask the cell is read as a
> plain contiguous 6-byte block.
> 
> Also add qcom,nord-qfprom to the QFPROM compatible list; this SoC uses
> the layout and its compatible is referenced in the binding example.
> 
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> ---
>  .../bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml | 87 ++++++++++++++++++++++
>  .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |  1 +
>  2 files changed, 88 insertions(+)
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.example.dts:27.38-29.19: Warning (unique_unit_address_if_enabled): /example-0/efuse@360d4320/nvmem-layout/eth0-mac@0: duplicate unit-address (also used in node /example-0/efuse@360d4320/nvmem-layout/eth1-mac@0)
Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.example.dtb: efuse@360d4320 (qcom,nord-qfprom): reg: [[0,906838816],[0,8]] is not valid under any of the schemas listed in the 'oneOf' keyword
	from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.yaml
Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.example.dtb: efuse@360d4320 (qcom,nord-qfprom): nvmem-layout: {"#address-cells":1,"#size-cells":1,"compatible":["qcom,efuse-eth-mac"],"eth0-mac@0":{"reg":[[0,6]]},"eth1-mac@0":{"byte-mask":95,"reg":[[0,7]]}} is not valid under any of the schemas listed in the 'oneOf' keyword
	from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.yaml
Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.example.dtb: efuse@360d4320 (qcom,nord-qfprom): nvmem-layout: Unevaluated properties are not allowed ('#address-cells', '#size-cells', 'eth0-mac@0', 'eth1-mac@0' were unexpected)
	from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.yaml
Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.example.dtb: efuse@360d4320 (qcom,nord-qfprom): Unevaluated properties are not allowed ('nvmem-layout' was unexpected)
	from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.yaml

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261204-nvmem-byte-mask-for-split-macaddr-v5-1-13c12a99383f@oss.qualcomm.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

