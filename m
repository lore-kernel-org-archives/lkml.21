Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809055;
	b=nkEY838DerlVxD0gbi5Bc9YFELzLWRG8QDun7kzKMTn7QX4gBpEkyvyBvvZHzJbQv7SO
	 SlVp3qRDWmrRaWx17/0qP2XmZoyLLmCDAWfw1xSlWjNY+Xr48Qldp77HpkMvT+pSIp7hr
	 ZzbPRB83FQ7YgfCKlpcRFwhnS5qFdfCE0L/pcorEYOIIfLth6nqCqP0P7kKEL6myRMX3l
	 HwY8uBwr6TtgMDiRxETUyPZbHRgSkDkPeXK6lAKnBY6B3Wj0DauuW6Ifzhu9qJ5+YxFsw
	 BZdsFDj4v5+Mw7feQCr39QnZPNMy2fl4o4ZbfnlauVWqv59RIFBJ9OILZ3vWdAMHviw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809055;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v57ProHZwXcrKxZWiG3fB0dnY7cZwcmn/JeePaDVIZ0=;
	b=bElTRTVFBTD2DqOfqXSNyXc7ciWRGB0CZlFGAfTHj/q63EkyiPo3UiNX+kz5FbAvtoxD
	 Q12INeQDKJht8/buDg6UshIixTabY2fhT8O6155l/7Nd7o+lX3HFGzZhlYC4JLAtqU0Jx
	 IMfkGTowi5FujnXP5aQoMYa+yV4XRi/AKsJ9R8Zvv4x43dZIKJ5MlvcyIxVVGItq4iCfX
	 TmWwOdC5YeUZYptw9dVD/XrmbMKtyM84yHCGrqSvjPQEvAULAhjbIXrted/ne5R7OWiFT
	 MfCCyQEpgB8iEyyx+qcyMiMPOH7p+RQvlh9tQNDcK0DftIC+K0Vu5QtuJyzoGewuc1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1BaxwEM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD70606A31D;
	Wed,  9 Dec 2026 09:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1BaxwEM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56A2B1F00A04;
	Wed,  9 Dec 2026 09:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809055;
	bh=v57ProHZwXcrKxZWiG3fB0dnY7cZwcmn/JeePaDVIZ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a1BaxwEMF7d4twh9cCGPMpES54isZZ8OpFJW1bichs7EvYX9k1xskLaVO3OR+efVS
	 3jrhiwtx19c+gqg1JGOURtOnDm29mQv0QR4KIQ1CrVV0bbk/dkZxZtfFWObg8TXVl9
	 16kTPN94OiQUeuzyXUDaD7ory7O/uyHM16V92lw/RYzYQV7VHUg6yKR91P2ieKzaqt
	 BJX4umdpUhicHoRnV0QkmPtkUYHdTY1YsV/d0kje9CRDaJy6uESrU5n9PLWS3Dli2y
	 NoXg8O/et5DfKgOpN10sNgRPbnrhkjVqsJxNFO1EmDP9C7hc2vP7wMHtt7mqYSYhRZ
	 WGalOG+LzF+Qw==
Date: Wed, 9 Dec 2026 10:37:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add OnePlus Pad 3
Message-ID: <20261209-chestnut-dormouse-of-judgment-ccb0b5@quoll>
References: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-0-e905e28a1857@gmail.com>
 <20261207-arm64-dts-sm8750-oneplus-erhai-v2-1-e905e28a1857@gmail.com>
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
In-Reply-To: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-1-e905e28a1857@gmail.com>

On Mon, Dec 07, 2026 at 12:07:47AM +0100, Lorenzo Golluscio wrote:
> Document the compatible string for the OnePlus Pad 3 (codename erhai),
> a tablet based on the Qualcomm Snapdragon 8 Elite (SM8750) SoC.
> 
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

