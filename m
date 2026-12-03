Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305274;
	b=rI4NytsHVPkijrBUemLJg1kuRWTu1o6iIQbWZKIuQlZx0GqJUmyUElNENNR5iI3y2DgT
	 fSxhncukm165j7+fuNTvxdPVKjDkx1HjR6GS8xzaeRvaNfN/n4YrrAAZ3KFzhmhIT9btq
	 nrh6tuFUpRTQbMdL7eeJdA/q15YhHqBT1XLff7B69hXIvRrMi0vtsljSMMeve0QGOxrIz
	 GNBMg43HZIJHccmOUfTVmVaTPU2QSzxTNI89oceSJhTxTmBa4tuvwnrN5FH0n1D1wJAms
	 2KOjhCcM8LlyV4WTKeMjTIrELGuFs3URJDfyEAbjUOQhQgEtuHI1eVNRXDywEGBWfOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305274;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=6V1iqq0X9kPkJ74HWZyUiRl0qR3DRlrD9vZJp/bHbbs=;
	b=KJV1qJu0XF3OqSaOJiZn4gWsN5/IE/+Db+YuEviyc8JoambQ+Pc6WkgVFSDa95LZOeUX
	 bygqVD6e5iU574mkZE3UfN1OEN+CTvIcfrCxtDOn2EnRFfd0F2+LQK8XpgJa/6rgejQis
	 RivCRMNzvL5LOcZN7NNDzTnlfBwXk+SkIHchueiC662FxdLQeZFErVH0mx6oswTxGsc7Z
	 xpu4Aj/W+v9RLopR4OZmcQ5M5Ppk76NuwM8m85jPMj75VKEVgclo/wwE/7mt/tTx+64OL
	 GYpxLsHYjH4Xh1VfXIWhyJ2diTV3ERStVund6S7ZSpN92ZLqT+Sx7txfnvUhAT4sWHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UETYOoQt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A651D606A332;
	Thu,  3 Dec 2026 13:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UETYOoQt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B9651F000C1;
	Thu,  3 Dec 2026 13:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305274;
	bh=6V1iqq0X9kPkJ74HWZyUiRl0qR3DRlrD9vZJp/bHbbs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=UETYOoQt0Eu5NXwqtk3a/AXLnsuMIAR00LKo4jspPlTFhWO4blc/6nu3g1iX05ltr
	 yqJMAtGMcjot95ZooWVQxuiK6zwp1oFBt/BE3P1UB4sFAI2xxSpYc8wioc1lrnM47P
	 dN61czHZS6p3jBMmUT/h1HqA/m0dSWz8z07ty8/rhyCuXHpXegQW6iPN9LLuzMiViA
	 B6MrfXmljiEGu6aOsb1NJXqiM1LlBtvmMnW4xvktcpUeRK+B7Hm2vV5DLsOePwnBzN
	 J1m47H9j2dtq6uQPcHSoA1chZ9XkHq3IESaJA7pUb1mnr/YcyDzkyUNuID+aWxAvbZ
	 U4P3Wk2G3sxTw==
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
Subject: Re: [PATCH v2] dt-bindings: interrupt-controller: qcom,pdc:
 Document Seca PDC
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <c0abcd9333f66bc8a61126bf450f808e69354fb3.1796214124.git.yadu.mg@oss.qualcomm.com>
References: <c0abcd9333f66bc8a61126bf450f808e69354fb3.1796214124.git.yadu.mg@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 14:41:10 +0100
Message-Id: <179630527077.127483.6572019673222177957.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 17:52 +0530, Yadu M G wrote:
> Add qcom,seca-pdc compatible string for the Power Domain Controller
> in Qualcomm Seca SoC.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---
> Seca is a Qualcomm automotive SoC.
> 
> The Seca SoC device tree using this compatible will be posted
> separately, once the bindings are in place.
>

Same questions.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
