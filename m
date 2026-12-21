Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848626;
	b=xk0dPa6PAP0QR62xLeiDC9GhQ4s79S9zVKilHUWt56NRCcNeA4kj/ucEgVY3cF0AhYO/
	 GHW8vfJ8W8w5b/0hE4U/Ro5q10b9tkNBD7QLPB4mrktCOfgXvzkrqUvnJKS/nRXWan+jI
	 CLn2LTv1MEvtReId2Np9Xr91uNe5Qfcaf1PNTQnmPLR9hgmQVPZTZxobnjbivRi4F8zLq
	 hNkfSLHmOeM3nooRWAzWcaJtadv8G8eXkBiPCRPxo9SvyNItrn3JRKHfRrCa5ty7pkM2b
	 gBxTgIJ+mbold6tQaF8lTMRn+NJdmklARZba1F/+79V8p/YLt5Gizszw8OvMzRo4ybw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848626;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=d2G2VyI4EEFFvdHD5RyGqh4zsHvcNRdVXZ5VevcaaDw=;
	b=Ojs36utrpfmQW872AeB/+cEecBUsfiIHgxD0iXKgDXDsF1cAy1vmPJ4GPiVV/EhNOanR
	 iRYN1EyT1eQh3GKF2CXgT96uTDH/8ezg2iT0wS96WHikF70vn3adAIl7Mzh9jKWQyDxOh
	 VzdspjApzcAgEqUIacSfdMFqYzonLdCMJfxbH7naTn62eKL8i3sV1iCK38RdI49tCpYJQ
	 88gxtjgLyczGwgRufAGldOqiK4gmWpWkwFta1Ie96cpHL9mUmPdHvoS3AtnC/ZNex5APp
	 9Tjss6mtrC7pHiuAxAc83wlQwnHj5cp5hN1Vwu8TcbNqVNDXUUvB3kkmghzmbKoZc0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRyc73iw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2803F606A337;
	Mon, 21 Dec 2026 10:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRyc73iw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6589C1F000DC;
	Mon, 21 Dec 2026 10:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848625;
	bh=d2G2VyI4EEFFvdHD5RyGqh4zsHvcNRdVXZ5VevcaaDw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RRyc73iwaz7nQnxEZcr5OwnPZ5Q7Yr5TyDoFNKC6Us642iL4eLaLNlfAfxCfXo9D1
	 z9lVuuaPhwFjRk0qT08VwwO8R3Rif1q+LH8pH3hoYlrhlubr3N5DdqO6/h+q8YqhSp
	 hS+sxYBVvFtY7NlC+WPw60aAmWigX+9UAB4YYTOccVtZDje5LHAII9NiLt8g6LIxxG
	 oppLxPiqZg+21RNQbU+0fQ12k9F4zamBUjwB+SJ4q1g0/kmaUqfTz8fdQhMlGHREyp
	 UBmGlR4gZJGXt/v5Ityp5elYPfTQ6a1LGd5++yi4xCvETMgGjVcVXsBzCc50emjScz
	 52kz8MKGOI7fg==
Date: Mon, 21 Dec 2026 11:23:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dale Whinham <daleyo@gmail.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom: Document Surface Pro 11 5G
 variants
Message-ID: <20261221-radiant-barnacle-of-typhoon-19d05b@quoll>
References: <20261207-sp11-5g-dt-v1-0-d42a76be08b5@gmail.com>
 <20261207-sp11-5g-dt-v1-1-d42a76be08b5@gmail.com>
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
In-Reply-To: <20261207-sp11-5g-dt-v1-1-d42a76be08b5@gmail.com>


On Mon, 07 Dec 2026 20:33:00 -0500, Haipeng Lin wrote:
> Document compatibles for the 5G variants of the Microsoft Surface Pro
> 11 (LCD X1P-64-100 and OLED X1E-80-100) with a Snapdragon X65 modem on
> pcie5.
> 
> Use separate compatibles so only the 5G variants enable pcie5 and the
> modem power rail.
> 
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




