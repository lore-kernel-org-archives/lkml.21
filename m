Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433939;
	b=pP8plka+sQlA29DHW+FrCH3ifjaPwmBBRTX0+hT8lROjI3qShGOY1wCnPtS6sVcVj2a8
	 A2YI6hOSOx73WEKfG4bOtuaUKsCz6yZpkLlD65ytqsSyXwibYYM//XyHZocqGODGu8HgX
	 cBeKTB602PJvk9oJXY1dp15GPZCao9lSHIhB8zxif3un88sxp0D/VnecqZ/LvfU/WeIUk
	 nB6m1klSxk5P1F1eNKcbd0tMnrFpmf1RX+HBihgDnJbNevzHQk5ILbMoP287ywvytCbN3
	 vZCsCC7XmAMPgHwBLZPmSRdTCX89srwdP5027nno9ptBiQHzZv9JWaARblTO69YKAcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433939;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=hqB0b0rY3NrPJGCAMnZ6ic7EAWTUbeJwwJpXxptCQ5I=;
	b=2RSyb/i4arNv2Pqcm8VREW5HbCzgN4Eyve92q6KZaJSnvLr4j99Cq7M24hfbCsBhE50i
	 tHNCVXlFjOYZZ2l/eJvCjy8GaIfPI8uMZgtlze4+4E6zIEg3h+tS1Rzmh6SwyYdbo0jt4
	 BVmMP8lPpKSS0HtJWWU7G0ftYhzU3Lv4/RQzU/fpGEpoEt70MvqzdA8AUAElglZIg2ume
	 R70Xd6I4pmQH4hi+4ZC7Mc+Za2UIdno3TSjvb1+xem1cYeBirv5IQQc6+EFsgrvd0xW0J
	 UBffeS9AtQlCMiqbg4IPdD761nR0lbMl9yvGnjN/21Dr1SUr3iAouube9RDEehMQ8RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuGcOmhG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EAD606A31D;
	Wed, 16 Dec 2026 15:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuGcOmhG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C2011F00936;
	Wed, 16 Dec 2026 15:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433939;
	bh=hqB0b0rY3NrPJGCAMnZ6ic7EAWTUbeJwwJpXxptCQ5I=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=UuGcOmhGTREKcULImdvh33yaki3QNsNqSxXIb3pE2QZ0wSISqyWBvtHOwSb62ZJr2
	 ilmDmCNCtfXrZYB++nY3jCEbsM1UAM0Gg/hFwmc7VE4XnNOl/VJaTG+7ydzw1r1AJr
	 jyaaYNdeiqKk334itU4g1ajFLa5CFeG6gg0wx7MaIz/EN0CS1EIKdzCYm72Ml4cJu6
	 W0LE3z3vVzx0dElyDaHUXb8ji9ujDK+6M6isMsvRMai4L1nkeizp+cbwdnfxU2WSTQ
	 lpfaJzpcNW2lhKyHYl0FcNMbxyBUDcNXuM37JL+c6khJWvieHiiLXS+RlxUJVHOr6f
	 vDKxdewzpFg4w==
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
Subject: Re: [PATCH v3 1/3] dt-bindings: phy: qcom,dsi-phy-7nm: Add SC8180X
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Roman Linev <admin@mswin.me>
Cc: andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, 
 mani@kernel.org, linux-phy@lists.infradead.org, jonathan@marek.ca, 
 lumag@kernel.org, freedreno@lists.freedesktop.org, 
 robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run, 
 marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216103243.345527-2-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
 <20261216103243.345527-2-admin@mswin.me>
Date: Wed, 16 Dec 2026 16:12:15 +0100
Message-Id: <179743393573.49586.8934098290361681192.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 13:32 +0300, Roman Linev wrote:
> SC8180X has two 7 nm DSI PHYs. The downstream SDMshrike device tree
> identifies both as v4.0, the same revision as on SM8150. Using the
> SM8150 PHY configuration restored readable output on the Huawei
> MateBook E Go LTE.
> 
> Document the SC8180X compatible with qcom,dsi-phy-7nm-8150 as its
> fallback.
> 
> Suggested-by: Krzysztof Kozlowski <krzk@kernel.org>
> Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
> Signed-off-by: Roman Linev <admin@mswin.me>
> ---
> New in v3. An OpenAI coding assistant compared the PHY descriptions,
> prepared this patch and message, and ran the host checks.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
