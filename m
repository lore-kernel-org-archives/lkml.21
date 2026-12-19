Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695744;
	b=Tv226NXI0qIj+OqP/W2oS3hqcxNt8+O+cIFpKkiM6uGO2aVshMOmr/PCJQu2BBD7NqAj
	 tVGEgd1SiD+lor/0bgEaW3ZbF/hnfXdVRrn6bVXMkY+48ftTdVI4jYz2rNEIq+bsugzZc
	 fJ9aSev/0jzt9oy8wzNRmp2fhNd7aScgHLSLSJnxnUj8Gf8iyHpzoW4cdmwhE+zSjqlEi
	 wdAEwp6A11OTmWD/WL3QOBQGiSdADemUyiifEnJptL6ET8+L2ivK4FeFkOrLxOoGUxp+m
	 CRmfP4eKptAXFMkSgTBjNgKHwLqN+ANRBdWhijxWCtbdV38I4dj8EaaJ7kPvQJIzRXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695744;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GCx1Az1ieJs+DYzpkYEab1GL8cjFdTx2Tjaj1YgzCio=;
	b=ljV6j8UNQAod5i3Lkupymk3iQIpLaTyP/j8fKgEiyefOJ69BgKkj/Sg4HsoJYzU3SGqo
	 nvL6a7nzpnkRVKJAE+EO+vv64n33K5W7HRAKvVWRT8tPuNAPOv3GMIj8EGs6ejEaEnwAV
	 uYrwgwZwYPz6Iulk/a+xT6YvbvPdddLuyQDWUzgdy2l7YcVjkH1UHbA++OJFIRa5Vd3Sh
	 IUbpc7UZqffvRoxBBx9etF577tVKBvXeSyAb5BOmBnwsyt9lwNP70Ql7myqpxb2OQn1g2
	 X8HbDFPcmtx3udscakmF8JfIDNNa5Hrfk5A5xD5uq5fyvfOPbrrzJZTyOt2WAPjsLmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l0y2/t5/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476F5606A68B;
	Sat, 19 Dec 2026 15:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0y2/t5/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 330B01F000DA;
	Sat, 19 Dec 2026 15:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695743;
	bh=GCx1Az1ieJs+DYzpkYEab1GL8cjFdTx2Tjaj1YgzCio=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l0y2/t5/MD60J0hSEHBPhjYPSVOlLOQ0t30WoqDQlN9+6VD01kPo5n7Zf677+0GE+
	 ulC1CQQ3ckqMC1OKbIBDmF3coVcNNa6bMRHShZ+DFB6xREISGlmUwDiYRKERakqEsE
	 SeOa+6oPjmtTlYJz79OvuVMvPJm1UBJWdLYOnkwPbumpgBLRBIQ5OPbm3DD3kQChR8
	 NVTlTdg5Vh9nEXuzAGifwDAGrcLDdEUFaSDLh+lafHo0sagMQrHS7kghBnprtLpfjy
	 e9I4TJom1riwerplpP9bXaaWsRLU0TuVjCPP3o+6k4Imj5H2ZxmwxeeRt4lXEaBeQ8
	 F/vifILu0QLSQ==
Date: Sat, 19 Dec 2026 16:55:41 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	Abel Vesa <abelvesa@kernel.org>, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v10 03/12] dt-bindings: arm: qcom: Document IPQ5210 based
 NAND reference boards
Message-ID: <20261219-friendly-traditional-chameleon-64aede@quoll>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
 <20261219-08-dts-v10-3-bb55f6058f9b@oss.qualcomm.com>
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
Content-Disposition: inline
In-Reply-To: <20261219-08-dts-v10-3-bb55f6058f9b@oss.qualcomm.com>


On Sat, 19 Dec 2026 10:08:13 +0530, Varadarajan Narayanan wrote:
> Add IPQ5210 based NAND reference board to the Qualcomm binding.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




