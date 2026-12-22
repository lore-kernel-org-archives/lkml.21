Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926802;
	b=y4T+abOCAFsecrw/XuOj2MoE+faMpvlnS2BqHRAgW+kO1fR0QtWpwIrCBCO5D14vyuOV
	 TtbUporCLwoLeYfYc/psjt+9zW3NDsfbwLTm2DG8DRfa379kaX1Bk3x0BcSBIO5e6auBK
	 FnE9CIt+pcMJ4fmKEvzdyHCP6U39HVAYiQdkR5TsSEvhEfoEd3hzYLNUGKTQMN5m1j7f6
	 MO+8HZVzoh6n84kpdChQVOct6RW7Sljho4jE0nCsKB48XMblzSzya8yrjHqJyZJnQahTy
	 kH70DPywWNeW2wTDsV9VKpgHzWYnyz7PUQtwzV+8nMlImRmuC2z1awEJ0VhYJ3pdZbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926802;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P3S6Uu56TEC3wHuCeDSdyqjWUF/25tctlkhAVu/zzwo=;
	b=FDNIHrzmeO3mSiadVsEtZvSsqUSt8jVNCAg0Wat8+YmG8ZBWgyijtFPum3AdUUSZ8gmT
	 QOx1a1bMlY8oIluwdZPbI9FsnpWiMa+k2hVpp7WuCaUOl34BrCwZNyqEvtcYNOER6KOsX
	 1TGgI2vgEB2+9D4qJB8TQCeeGKyRuPo3W9sh5mGXPiSzbuRAiJkEvXAGrc9Fke4eX/nNr
	 7BpencqlOdBAxKWv7nV6Rf37aH5c/GgUjr33pUZvu9PlMX5zVLDTqyZIxr03Qkxep/B+R
	 e2e+YCgRlSxLqVwCIAwiUln++xO2fwbTsiBA0enqUn1UM8j2F2wHd0qdzVDVALp0nxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2PxTLrf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3939E606A334;
	Tue, 22 Dec 2026 08:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2PxTLrf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DAF01F000D9;
	Tue, 22 Dec 2026 08:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926801;
	bh=P3S6Uu56TEC3wHuCeDSdyqjWUF/25tctlkhAVu/zzwo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q2PxTLrfMiBEI4tAfl8UufY2xDEXuePrqtSaHPPvEwucopzZ3RG0YNweAmr0iiNVS
	 U79SGQrlGE1qYFNZrk2spJGXvqef42CSwUvhXkYBEMr+H2hmVFMLRK5cehRait3Cfk
	 qmznVHQKPMr3dfzYy3u0LFL7AWFCtr5LaHeHl2s/RVYjOXa5aWgyC+1otQKdc+UDpZ
	 qVelMTuptcNbtTxDkhMzyUQR0zIWiMaFVwzmgzHM1US6Qx4C5jMGyisb+xt3LvHX2e
	 QtYtCimKSp18BGd6cYZrPv77P6M09z6He5qoILzrTTXlUIWROdG9dKgKLkr9WHFk6d
	 A9HHKRtZEw4AA==
Date: Tue, 22 Dec 2026 09:06:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, mukesh.savaliya@oss.qualcomm.com, linux-i3c@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 1/3] dt-bindings: i3c: Add support for Qualcomm I3C
 controller
Message-ID: <20261222-glittering-chinchilla-from-eldorado-6e5c27@quoll>
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
 <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>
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
In-Reply-To: <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>

On Mon, Dec 21, 2026 at 06:49:29PM +0530, Viken Dadhaniya wrote:
> +properties:
> +  compatible:
> +    const: qcom,geni-i3c
> +
> +  reg:
> +    items:
> +      - description: SE (Serial Engine) register address space
> +      - description: IBI controller (IBI_C) register address space
> +
> +  clocks:
> +    maxItems: 1
> +
> +  interrupts-extended:

I don't get why correct binding is being changed that way.

Best regards,
Krzysztof

