Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617189;
	b=GebaqoAMFdrH01x6VuEQi77dygjG7CzjNtHODhO83MoGNxMVCjs5Ab4oAJS8ZggYj+MX
	 SKfqGwgnF7doWcFb3iEz+UGb0RvY0HnTsv7TY9kXBI85kgx9ou5oxk10zNuLzicDUNp/H
	 XnH1ltqaAAi1seuBxWsIA5rHrbCI61IJ4lzbNuV568GUhJDsazcYbCT4sQrQSrwCj/kXH
	 HYs7Dafj9j8xUBnivMwi4SU1mvfHq/7f9v2L68s//Am4M1TR2WFQ6jZP7IiLV5j+NwaXQ
	 FfoDVXFLTLhkhOjf7krdmP4aua1GjweZZSM9zLTL5YTuf91OwRXuzDLkwrKKij22UWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617189;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=M8gOs3IGgEbdSd6sbt83p3ifNYHeNA36SWnjR46x7kE=;
	b=cHkD2VH5IlIpsciq0rSqpCXIX4EN3JXjs6iC9Go6wlVUORfj2V/Rvo00myxSA6BAANBm
	 bssSTfjbRHaedQ14sCFej4HusPRyTForZ7Xp2k+JatAHu5zQEZTMHxyT1Ft1DyPn/iu7p
	 242i4f8zM6su3/G8pI8e311VxNaxQRKsumdY2VFcynAFJgh1/juSYE0/ms/vneJCCzZHI
	 0oYtsGKt4dwRq9eelasE727o80IeVSsyTFKIMPuTxoli8Z6BfF0zPEGXTyLQKv7lT9ZAb
	 n9Be9sod9jKjhEDAo3aTCEWgxaBpI61Bikff1oRGPkVIkEpnDoYiuayKs6O50SI2gwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nCKDHY7/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 730E6606A31D;
	Mon,  7 Dec 2026 04:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCKDHY7/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21E221F00936;
	Mon,  7 Dec 2026 04:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617189;
	bh=M8gOs3IGgEbdSd6sbt83p3ifNYHeNA36SWnjR46x7kE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=nCKDHY7/E7NiBSfud+Rm8huaiQslA/rzjaq+zWaBmuGvEfMbYQDwrP4WMTEdfxWg0
	 QR5KnXc2U4dE6wXs6dHR36BtBqclwf4r/7hqHlMhcM9Qgx5xIk6jt3JHNE1o0a/a+V
	 PtjSbW1o8veHjf6Gb7SUT/t0X1uNUV2J0IfvUP+C9MKvwQ4bhpQY+xx8hsvSZ9b565
	 PhueD6TNRsXRhl5Ar8Dhl9whfoEx8HAXaGUNo0obLZtZ/xdBqUgzkqVmAX2blpkGID
	 Y1oD4B2gnbQD/A/rqeREwnycWnf2AGwZ7lbSrbFGbm7li3l0fN/n67TLb65fVdvQbm
	 2XEBnRyns9ndQ==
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
Subject: Re: [PATCH v4 1/3] dt-bindings: sram: document qcom,sc8180x-imem
 compatible
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>, Alex Elder <elder@kernel.org>, 
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261206-sc8180x-dts-ipa-v4-1-ec706490b5bc@gmail.com>
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-1-ec706490b5bc@gmail.com>
Date: Mon, 07 Dec 2026 05:19:45 +0100
Message-Id: <179661718527.531324.10227866275206483240.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-06 20:30 +0100, Robert Ijtsma wrote:
> Document the compatible string for the on-chip SRAM (IMEM) region on
> Qualcomm SC8180X SoCs under the generic mmio-sram binding.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  Documentation/devicetree/bindings/sram/sram.yaml | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
