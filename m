Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132823;
	b=eZbI94NoRLSBtMR+RbLpK4JSOgQB2CnzfIIPPlcEZ9oT70Ht6A3aIFD9pm87dqGoga3S
	 V6DudlACTrZaENRgJ3UoxkWeSsKeTuAyYYi21SXn/8FPquy44hqY9uD3wzmG4+/NvNks4
	 uwRdHN+uvk7lifb6uhiwnRb1Lw5Lg60VUL5vf0gqUA3ZcFWng9JzepGoOHt/ejmImywAO
	 xkmGVqrvQ2dn+01UXngBR5UTwaqlxMUwxIz4hpbyvE/IH0cOTbjNWh4BdZV50Wukp6yXl
	 XzugizzPtP43DSPyqJ50DFvWp0pDZVwRsvtmGvkwsCKCHiP51hTRfjamsbz6PEdViXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132823;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ED0hGnwMJt7FDjjWs5Fhil4qXG2wKOFRW+0Dja28lIc=;
	b=Bj41FuL/LQ2254ehqJKemWgZnMVipEOQ4xbMPSjnuHxxYhaJycewJmCQQpmQhcdTaJAr
	 cIHgpedxIS1zjw2FqmP8bWkz+Yre0Dqz8I4seweEAH86bvnC+CHIlmXtyjMAK12IoviVW
	 ydzVYUq+H6vPFBmuQBD+LraZunuAjSJ9290k/mypJrgYg17FlBzZiRtoCnLKluOGiI6gi
	 7qyF7IXxX50Mt/hZYoSTA1qgtl7ROisz0UV9O1bL0oduo2GAC3NbzC8iknUxBF9UCJ8+l
	 zxzBQcALR5DeUKoSpoZnTNBRq9hs+AG1X8+tIzSLDzZQ1UWNpWkwaEFM4IKiP8HwTnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EMt5t5/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6895D606A329;
	Tue,  1 Dec 2026 13:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMt5t5/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF5301F00898;
	Tue,  1 Dec 2026 13:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132823;
	bh=ED0hGnwMJt7FDjjWs5Fhil4qXG2wKOFRW+0Dja28lIc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=EMt5t5/ltnFCDmgylHXHDuEMsKZyqkPKzZEtqfevwDNyo7wud1HZD0StXAUOmQkba
	 Wyv036AqcX29nWDBW0dYT4wJP8tsszoAiOEX+GfxGA5IqXRGyCx4LK9sA9/8wMfIvT
	 qluPW0c6Gr9K/iVi+VOrVqGWYbScGO3T573IbxI/VNcBFT7dxDOXsS4SmBn0md/NEL
	 zgvLE/0a1iS4iHJuBoa0xoeFVKCnVLYBYDTE8sulFlPhwXO1GzaJrTkZE8z7r2JWzs
	 mH9qIYHNkAdD2e8wwRVLN6zY9SVSF0UMmm2BH+vB0b0JJQ0ix09ynRRHUsoLSkpyDM
	 ymvULsdJ48CaQ==
From: Srinivas Kandagatla <srini@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Cc: devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Thomas Bourgoin <thomas.bourgoin@foss.st.com>, 
 Conor Dooley <conor.dooley@microchip.com>
In-Reply-To: <20261201-stm32-romem-v3-1-652f63020b62@foss.st.com>
References: <20261201-stm32-romem-v3-1-652f63020b62@foss.st.com>
Subject: Re: [PATCH v3] dt-bindings: nvmem: st,stm32-romem: align
 patternProperties regex on nvmem-deprecated-cells.yaml
Message-Id: <179613282073.203921.13242264509008721980.b4-ty@kernel.org>
Date: Tue, 01 Dec 2026 13:47:00 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3


On Tue, 01 Dec 2026 10:48:30 +0100, Fabrice Gasnier wrote:
> The patternProperties key only matched node names of the form
> "name@address" ("^.*@[0-9a-f]+$"). It did not match nodes using the
> extra unit-address index used to disambiguate cells sharing the same
> reg, e.g. "trim-rd-cc1@1e8,4", causing dtbs_check failures such as:
> 
> efuse@44000000 (st,stm32mp25-bsec): Unevaluated properties are not
> allowed ('trim-rd-cc1@1e8,4', ...)
> 
> [...]

Applied, thanks!

[1/1] dt-bindings: nvmem: st,stm32-romem: align patternProperties regex on nvmem-deprecated-cells.yaml
      commit: ee5c3ddebb830e81633abef0bc73db9dabfc4718

Best regards,
-- 
Srinivas Kandagatla <srini@kernel.org>

