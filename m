Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109386;
	b=UgOaorqatil3cCqrRFwmAOWaXRB0n0MbTK2nUvb155WhQSyZabdjPu78Z1UXLjZncH32
	 RngdyfC3KvZNf7ktKiUiLCmwheZ7bbRRKk3ydPv71/SrBhVj/smHGsVJ6dT5mAbda9OnH
	 EbA8ywHU+QqIMMJmbiPNHkdD+btQtQ4T2i+l+KrdDTS2O0oMXIXyv5q6tfN3XQdaj5cgo
	 cdcciwYAjyil516vA/Z0qGi4wPwVQz/24F5tOhaq+eSs2LfYt0UHKOuIqHzfTJC7Y1NLs
	 l17NCx4Sh9xn7t5JPUH4LjRsb9+nejn/Zaa4hGP02dWsZq7KvJvIyGUwx611ZGT7DHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109386;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rdiaxVCftuf5ZpI/K6iPcuO8DFMbdMZCriWMNvJv9HU=;
	b=HZXAvK1T2LqPLkr/mMVi6cokGNMnez9QmRgGoh1WMuFaIuWXWSwfkfJasB9VNueX5FHp
	 6MZhz98ACTRns0M08Im4RWjI4vECTXjFK497jCt7jCdEVKdzONzeDMwga6mZEhtYB19EG
	 i32Jy7Cf9N4JDHvu9hAtUFO3eJhq5spe8Pqa1r9EGeRcl6rFstt72mRDY8A20MejH8NI/
	 XBM30NEXfoDUXWe8CC7zhCnQ9vIktyedOg8BRAWlJwHAB18FrcnNlIPt3o0c6ErTsvfMz
	 dYaTMmr3Omj4OXRNENmZYnL8FxmYzzDFPpxcMmcqXFvHhFxLfH64n2rJX3L7mF9DP0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQFIHPvU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38940606A31A;
	Thu, 24 Dec 2026 10:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQFIHPvU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9A61F000DB;
	Thu, 24 Dec 2026 10:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109385;
	bh=rdiaxVCftuf5ZpI/K6iPcuO8DFMbdMZCriWMNvJv9HU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OQFIHPvU1suiwbZBzBnmEFvh6IshWyF4pLWXvSZVoWvfXFEz57u5tdmW4MK7cacA+
	 DVAeEk0sVPsUxHLn8FuqsrForNKZ6j06ujBnDT4xwPPbYL5hFT351QTQlq0WofkKmi
	 EpiRDakoKvY/+PHkBhCwu+WfRGU6mAp5gQxj/FEkV9wF6jloJVaJT0Vwb/oFoBnOnp
	 vjvo1FRdudf73+YfeUuCQVXSC4gGNiOc3bxOa6muFvIxAXnfFAf6Aa/ulvfhUJb5jQ
	 0qxaN2u898GhSnez8ZL3WKAYPdx811sFB/m/xrFHLlH/Tke9DtpLOgMHwKTEgV0AaR
	 u1nMWXavwUiMA==
Date: Thu, 24 Dec 2026 11:49:42 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yushan Li <yushan.li@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 4/9] arm64: dts: qcom: lemans: Add dump-table node to SRAM
Message-ID: <20261224-fantastic-ivory-caterpillar-0ac906@quoll>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
 <20261223-memory_dump-v1-4-d2c00c463ee4@oss.qualcomm.com>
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
In-Reply-To: <20261223-memory_dump-v1-4-d2c00c463ee4@oss.qualcomm.com>

On Wed, Dec 23, 2026 at 04:57:05PM +0800, Yushan Li wrote:
> After a crash that ends in a warm reset, firmware finds
> the dump table through two words kept in always-on SRAM:
> the physical address of the table and its total size.
> Their offsets are fixed by the SoC's SRAM layout.
> 
> Describe them with a dump-table-sram node under the SRAM.
> Lemans firmware parses 48-byte dump table entries, hence the
> qcom,dump-table-48 fallback compatible.
> 
> Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/lemans.dtsi | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
> index 4e1755a7f2cd..897319d54733 100644
> --- a/arch/arm64/boot/dts/qcom/lemans.dtsi
> +++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
> @@ -3824,6 +3824,13 @@ sram: sram@146d8000 {
>  			#address-cells = <1>;
>  			#size-cells = <1>;
>  
> +			dump-table-sram@10 {
> +				compatible = "qcom,lemans-dump-table",

I don't think you even tried to check how this file looks like, before
vibe coding this.


Best regards,
Krzysztof

