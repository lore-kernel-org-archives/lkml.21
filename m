Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510587;
	b=31i7tlrk3s1ub2UDCdMNO27Tczwem1DbR7bFexXUertEjc8fzC0ELTJ7PS7LyYGE6ViI
	 kUecfW2IEimRFlCuC5gm7syZuquUZjlLmQ4i06ekV5m1SliCSCTeEmhgabwTVNFe46aVQ
	 zkcm1ewHEWs3oHThlXMsqeIVg0mhkqMa+jtqwSIAJPMks6ETz0KOahpRGXdL/1RpoSqvK
	 BTK2V9FXPqcRXGePTxPkHpdtzdrlCNJOdme1KyRgsy4mobj2+IaNOsLIaJFffMVWZODq5
	 b7cQ/j6Z8GuXuCQYrnxvwhXrkTSC6Rzwrkh337+Wcwb2XAipOD9rI8k95zK0rDllq+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510587;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=i9ndSicHecyOglJkPAmrRBHumpzPikWXmylGhEo72Xw=;
	b=SGavhTh4vrWJSf4cuLlVuT/5W5aRev95MhrAq+52CALWwPmIL/SJnbBFo78/9MOVkLbV
	 28lcwSoO3cnoYuff5QR7CmHd2kJYaqJ2auVCjiCIsL+LM/OW51X84mRuzrF4Ug0SI+raY
	 gPPlob8FZN4f0w95Q4njNL69UkC3d9OIUHmty+ZiueptTEAIYvtaw3cVkG7hqXkbGtQiK
	 VbEJTtHzhF2/ajmPlcWktgb45FCxtyBZAg+6R5UFfZ2w5l70S29z/0mbZWGV0JWJcyiCG
	 4S+bsHb5PrBzcGr32bMxr74dSFeO279NEdiPZjBnj5VSMqyPLm6YXBfavwuLp1/1jYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyTWif6K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71A9606A31D;
	Thu, 17 Dec 2026 12:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyTWif6K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46A9E1F01566;
	Thu, 17 Dec 2026 12:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510587;
	bh=i9ndSicHecyOglJkPAmrRBHumpzPikWXmylGhEo72Xw=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=fyTWif6Km/lxC75/leODzA+gAfeuPDe75V16BTgaKc0z+MfMvF2lqBdQb9IAw7Eyq
	 0cXZkveWSdsLgsOJSp3SUhTZamZnN4rt/aJz5OqlAfI0+jwAyyBydV9bWG9gDgVg4h
	 dVwDDTh4ojwotASbzcitJmUg8s1g1jNC/AM7X1Ox3EXXRh+7p7dyWkM36xB2qZgfTP
	 Ya0xeDNE6kb9ylQ6TJYnit+PJm2I8CI4Ua4vJ4UPUnWiIHEw14qmbQ5SZ6YIPPxJwl
	 JH2FuK+SjrMoSguKYliFh59o2Kiox7ueAFGC5FjWWYkbIGpKftke+qKVF8r0L118y9
	 TjTR2QLpW3N7Q==
Date: Thu, 17 Dec 2026 06:29:46 -0600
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
Cc: Conor Dooley <conor+dt@kernel.org>, 
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Srinivas Kandagatla <srini@kernel.org>, devicetree@vger.kernel.org, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
In-Reply-To: <20261217-nvmem-byte-mask-for-split-macaddr-v8-1-fe594aaa9653@oss.qualcomm.com>
References: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
 <20261217-nvmem-byte-mask-for-split-macaddr-v8-1-fe594aaa9653@oss.qualcomm.com>
Message-Id: <179751037721.2824968.14348740136148532525.robh@kernel.org>
Subject: Re: [PATCH v8 1/3] dt-bindings: nvmem: layouts: add Qualcomm
 EUI-48 address layout


On Thu, 17 Dec 2026 16:27:20 +0800, Hongmei Xu wrote:
> Add a device tree binding for the Qualcomm EUI-48 address NVMEM layout
> driver. The layout handles cells whose physical bytes in QFPROM may not
> be contiguous. Each cell node specifies the physical span via reg and
> must carry qcom,byte-mask to select which bytes within that span
> contribute to the 6-byte output address; selected bytes are compacted
> in ascending bit-index order. The bits property is incompatible with
> qcom,byte-mask and must not be set on layout cells.
> 
> Plain fixed cells that do not require byte-selection should be placed
> directly under the NVMEM device node alongside the nvmem-layout node;
> the NVMEM core handles them independently.
> 
> Also add qcom,nord-qfprom to the QFPROM compatible list; this SoC uses
> the layout and its compatible is referenced in the binding example.
> 
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> ---
>  .../bindings/nvmem/layouts/nvmem-layout.yaml       |   1 +
>  .../bindings/nvmem/layouts/qcom,eui-48-addr.yaml   | 137 +++++++++++++++++++++
>  .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |   1 +
>  3 files changed, 139 insertions(+)
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.example.dtb: efuse@784000 (qcom,qfprom): compatible: ["qcom,qfprom"] has less than 2 items
	from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.yaml
Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.example.dtb: efuse@784000 (qcom,qfprom): compatible:0: "qcom,qfprom" is not one of "qcom,apq8064-qfprom", "qcom,apq8084-qfprom" or 47 other candidates
	from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.yaml

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261217-nvmem-byte-mask-for-split-macaddr-v8-1-fe594aaa9653@oss.qualcomm.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

