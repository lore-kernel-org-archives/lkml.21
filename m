Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423615;
	b=5Vez8DqvBPbp9SiDUbaceZFhMb2bAmu8Y7ivqF8TKo2sqSh9wbKBfi1tg5i5Rd0LjrAR
	 gmchlwy0UzWaPqIh1hpPHFuVnH2aCg5zvTFJJ1X3J7ixaHNk+w2qD1on5SkIHNfFb/Vlc
	 P0rbcweZtfFf9dh9vOTIS+UjdQ71mHleUu4rlq9U4rxEqgAIJ15Hku8f3DPOmxYeVEiKm
	 vC1ux/fJFsu98OfiaFarlUOeqx41CVK9nN749yAcBR+uTwv9u6cS8XbIixpH0SiX0cBJ8
	 FmshiOjDD1bM4GAzD/p9SrjBRqA8NKFnCBJXfLPuVzo5d5eR+dMST7iyJ6Vq8bghBXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423615;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7MfRsWDlpAy7wR9q4EyvozT5WvdKwJlm21rXUxdxowQ=;
	b=dODj+ZtYeIhSRocVvRAO15M+vHEPW1RQWFE3uMiMTRoZFLfNpVBXSef2fuMxZ+IrJ4if
	 ZhmFFxsq66QewYgrmn5Ng7+MEq8uG5PN0iaH+Rh8Y3HMENnmdDrbXsfK/bf1sXzt6qBZ1
	 7EtBw19Vkb/o+9x/t7ZjMvzYFq/HrdJfskSYov2H5DdkWY/O5EbLU49/CMm37heTGphsn
	 A6e4MC5gjOWykPhOpv6/Ii/VyO1wop1zAVT6DqsmLiaW48MCxOUIrWaiK8Dn95WAZKuqN
	 YfaBpoWSMfmXeS0iTos1FxYoI14diSIkx/7/En7OsXJCLeGS4NJoerLOYlmUHogy1oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzU5pUF+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CD2606A322;
	Fri,  4 Dec 2026 22:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzU5pUF+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F048A1F00A06;
	Fri,  4 Dec 2026 22:33:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796423614;
	bh=7MfRsWDlpAy7wR9q4EyvozT5WvdKwJlm21rXUxdxowQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kzU5pUF+UCz+7r4pS+dAbsoZbbo8+nu1kk4699aMQJ50Y9QxEf2od2r5JAlwLnMmO
	 0H0+iiWVk6sDCsPhz9PJev75mPq78fCHPGYHA3jAoy7rXXbvRmep9g3/9cs0lcAd6X
	 jbWTeI0nOpXGRxYnKvubaxDQ0jLhXm4GfDkumf1sMn0YT2rqUPD7O/s9x+NEJ3gwEQ
	 H6c63vzlVo2e/CbnIaFlK0PUQjpiyhgTgbuyuGwZ1dIx+H0c40MBgnamrDvfT9TmCi
	 xeSCSJ9Me/2Dzuu7ABTwSsXmm6JJYf6jxqnHVy+76DOUkIZclveajNHNu80cJBIv4w
	 2TZDpFf3EfrJg==
Date: Fri, 4 Dec 2026 16:33:30 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: prashanth.baddam@oss.qualcomm.com
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: monza: add Automation HAT overlay
Message-ID: <axM_ehU1aShSqzTY@zenbook>
References: <20261123-automation-hat-v2-1-bdef1a18b858@qti.qualcomm.com>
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
In-Reply-To: <20261123-automation-hat-v2-1-bdef1a18b858@qti.qualcomm.com>

On Mon, Nov 23, 2026 at 10:46:52AM +0530, prashanth.baddam@oss.qualcomm.com wrote:
> diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza-automation-hat.dtso b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-automation-hat.dtso
[..]
> +	automation_hat_leds: led-controller@54 {
> +		compatible = "si-en,sn3218";

arch/arm64/boot/dts/qcom/monaco-arduino-monza-automation-hat.dtb: /soc@0/geniqup@9c0000/i2c@980000/led-controller@54: failed to match any schema with compatible: ['si-en,sn3218'] 

I guess you didn't make dtbs_check before posting this?

Thanks,
Bjorn

> +		reg = <0x54>;
> +		#address-cells = <1>;
> +		#size-cells = <0>;
> +
> +		led@16 {
> +			reg = <16>;
> +			label = "automation-hat:red:warn";
> +		};
> +
> +		led@17 {
> +			reg = <17>;
> +			label = "automation-hat:green:comms";
> +		};
> +
> +		led@18 {
> +			reg = <18>;
> +			label = "automation-hat:blue:power";
> +		};
> +	};
> +};
> 
> ---
> base-commit: 7cfbf79c66c63e807ea452abf0546e6f6d6833a6
> change-id: 20261119-automation-hat-c23e616942d8
> 
> Best regards,
> --  
> Prashanth Reddy Baddam <praspras@qti.qualcomm.com>
> 
