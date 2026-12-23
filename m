Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028103;
	b=VIbvKZbIyCT/73pRJS0Wa8zEARKESP8zK1yrnnZoUK4Wmjpn+c+aveshyx5RyevlAFU5
	 nHPbo4/+T9ZoN6zPx9yHZ+4nGvHXefjAt8OI5I35iDZS5M7co14N7oIFaZQ4Ef0l99NdG
	 tlVsQldnr1iIHQLhNaBaW5ULP2GHqB44skuoYuX8nh9ZIJfTtDPcIYUV/nKYYnOcqz2Sn
	 1T4Jdi16eQAl27OLGuyxtTiGHG6I7z13RpwEERKy5kcjhXtsh5ObOYUYxk5M+v3IWxUAV
	 40GFOl+1iDs0/u6SpWcw7p4qIV4Fgl76bBCsQRTXak6r+c6y3PTjwmE7TLklmSQ/GTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028103;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JiWaFtpQZ2V62p7VtRbEqtVZ0GnqvOR3oz+102RFlLg=;
	b=UrftTHRk+MGJjyavmWQhB+iQZQhwJuDwLAsr90dyC924R8xWGG5yVsNdSAUw+NA2RzKd
	 jq00SMqE57wna3J/ojNRSYH0Ca71RYMWtXim6vIm0PdDYMfMFmSLrWrMFDdjvNn7B3hPY
	 gKrnKarXW15mRK9EDTxlfRTq0qEnqniEVR9d+0J7gpo3ex3+Q4sBFcvOyh7UeRB20dZ/l
	 KSL987i9caU2kcV0l6DJDu3j6i3uV9q4obVIsh+mZrMS8d13322KqSGfdBT3IAC0xhKXk
	 8ycqjHc/4KYuIyuOSNFytnKwnP1jfolG3Bng4XajG3bI6b5iTZXFrvj5kbSCnUtT3TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDqfMrX8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D2B606A33F;
	Wed, 23 Dec 2026 12:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDqfMrX8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 866461F000E7;
	Wed, 23 Dec 2026 12:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028102;
	bh=JiWaFtpQZ2V62p7VtRbEqtVZ0GnqvOR3oz+102RFlLg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lDqfMrX8bhSGVHghO+DHtgn/HP09okbNCVSXr6cXzBzLYY4maBCLVxfKJshPpiVa/
	 bSccNWjL7Llem1t5xtIZi6JQWS7yKvsTW42QJmyNaqo6bEKbpAcgzgF0RjEIwVx3KZ
	 Doh2IqQasI3wUsd3/c3TIDvnZCdJMA+5kqSME1dSJ4dmZQZy+mYKWURNYvnV1zNGEk
	 zRAzUpBS6TsWAJb30icRKCJaI5lWZAwx4aZfvk9b9Gwc50EvRRktd5+3hXDnAaw1a0
	 V8jtb8bS3j4gStYU+KthM/1+zfe01tXubEVg+CH+rQJ0y80Vak4FGCXtYxPWihnJpZ
	 rUF4B1+VnbqCA==
Date: Wed, 23 Dec 2026 13:14:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, Mark Brown <broonie@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: [PATCH 1/3] regulator: dt-bindings: qcom,pm8150l-lcdb: Add
 PM660L compatible
Message-ID: <20261223-proud-meticulous-crow-e6cffa@quoll>
References: <20261218-lcdb-pm660l-v1-0-8c4a50f55cc3@minlexx.ru>
 <20261218-lcdb-pm660l-v1-1-8c4a50f55cc3@minlexx.ru>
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
In-Reply-To: <20261218-lcdb-pm660l-v1-1-8c4a50f55cc3@minlexx.ru>


On Fri, 18 Dec 2026 11:24:59 +0300, Alexey Minnekhanov wrote:
> PM660L contains the first generation of the LCDB block. Its boost
> converter is programmed in 50 mV steps, while the newer blocks found on
> PMI632, PM6150L and PM8150L use 25 mV steps, so PM660L cannot use the
> pm8150l-lcdb fallback.
> 
> Add a standalone qcom,pm660l-lcdb compatible and document the boost
> programming difference. Also list PM660L among the PMICs in the binding
> description.
> 
> Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
> ---
>  .../bindings/regulator/qcom,pm8150l-lcdb.yaml          | 18 ++++++++++++------
>  1 file changed, 12 insertions(+), 6 deletions(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




