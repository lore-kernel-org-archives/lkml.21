Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309828;
	b=mz53ctqRWMdpVEznLOdTCtDD50z9/LFxw/h5iL15nAZ0oEx16px3pTE6WdKxYuiwApQv
	 YamRVGrpgcNFw44JuhSL6IVThmvMjTiNruYeNhAmqUfTaZOrXMQdpAc6NE40wFl4meqQI
	 Hsz4eh+WSfWqq7Kbf0OYMRQ62aWR1vW8KpCxKJ/YDbXxAM6uxiCXBcwt+UdS54V2ph5yy
	 KSzjFdVB/VCFID4Ii/wVBIhEalH03sehbHFQj8os3FzawGVNX5lWhOUZbQXzNNB/MnfPR
	 WlNbfIS07txvAk2uYB7ZR9t8Qupw8QKhIyh5tL1N1HVJ+QUrOgR2+mYx0VV3x05SS9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309828;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=ZR4syZ1j+x322ZRhxjG2ylkVZoHuwBFUx2X02LxgZns=;
	b=k/2pMMVtenUoWckFojvQcbIWUxz4vXTj7ufmLwF3qrFQRwj8auA45B/eqdkfYFbP0wkC
	 3fa2Gq9qizw71GIbhlUl+K6F5iCguJIbqYamVJozkrbjSxfcq/fPY8W1t8ioyEQC2/yrT
	 aoSmDyyRNG4jqwHC9Ui37PWD8uMBd7OIkbi5fvJogauMfNt+6uml+BW7TdyTc5hgvETC6
	 Yw0WMBmHJMNbm2Cl5Ive+EPAPWEKysXPD7hv2j6n3x1qToaBUtMlhD+X4810aFLajampW
	 mj/eXPanQ4rJJErU+g12aTBy2CKQRMNhJFKt/urFNH+r96rjPD/SoF8Zby9cZx+71LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXuuvD+g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10EC606A31D;
	Tue, 15 Dec 2026 04:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXuuvD+g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12AC61F00936;
	Tue, 15 Dec 2026 04:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309827;
	bh=ZR4syZ1j+x322ZRhxjG2ylkVZoHuwBFUx2X02LxgZns=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=GXuuvD+gMcmEXu+fcDHDr47e+LTxNvVFMEMCYpttmZ+u6T7R660491wedI7ux12kf
	 pqoZuK7Yd3EIlEbBncVnS4Erm74ciozJc9uEXP3Py78vlYOr2twSCAAP5yKpa+mi+q
	 ZZYQjX2SY/meuvUyRYfvKaBgpRUdynD2by65hWMRqoBBMQIwBz80B661KDEWk5lHWf
	 M2WUKShnkPpJQ2PCtDIpaMUC1SYU94b2m72F6CqhIR2dogg99Ckt9ILBFQ3+f4SRJg
	 wiD5xM7rAt9sali/8QOVFzfMNyNzmpSqQcw4cJZTx9sqoiASxOfXVLQJN/JZLf8kV6
	 8/SjnqS0DOTsg==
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
Subject: Re: [PATCH v3 2/7] dt-bindings: arm: qcom: document Seca Ride
 boards
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yadu M G <yadu.mg@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-seca-base-dts-v3-2-b0409c8f564a@oss.qualcomm.com>
References: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
 <20261214-seca-base-dts-v3-2-b0409c8f564a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 05:43:44 +0100
Message-Id: <179730982453.23258.1204559599512062668.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 15:29 +0100, Bartosz Golaszewski wrote:
> From: Yadu M G <yadu.mg@oss.qualcomm.com>
> 
> Seca is a Qualcomm automotive SoC and a less powerful cousin of Nord.
> Document its two Ride reference boards:
> 
>  - Seca Ride, built on the GearVM variant of the SoC, where platform
>    resources are managed by firmware through SCMI.
>  - Seca Ride Embedded, where the operating system controls the same
>    resources directly.
> 
> As with the Nord SA8797P Ride boards, the board compatibles use the
> SA8787P part number. Both use "qcom,seca" as the SoC fallback.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 6 ++++++
>  1 file changed, 6 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
