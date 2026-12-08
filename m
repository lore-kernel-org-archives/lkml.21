Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746106;
	b=5ALmZilk3EQ6OFBkOo7oOYA7dJgDAjBjDqTDPv8zhaHK+Hl0xxsUqPb6vF5dU+C/Hz4p
	 hNiwhgo/6t2lhJCovAgxug91sw71j66b/CjfyHCrlCUdJOJt1wOCGXc7xn2fladGrewa3
	 2J/QiVzPgmpQdkrfpjtICe09JGimC5oo+uAniNu3K4MBIrHH1MeqzAqpVR4ZvD35Fffy2
	 XUDZPxgG6tGKiCUVg7FW5uhYiYJFFPVwrtP034r3czDqhEwUuxdmYioCHdSuAp5jx4x+X
	 lYf+Q/vHn5tei5GYcjsm+tPSssvQa2x7SWGWb6tD7xAGFYhGTRVhwohtbf6qAsPp+YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746106;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SAY6r1mMs60BkJas14zfCGlxN3WU8KxOzWsc/rmXq60=;
	b=L10ZA/gMGWjM5NyQ3g8yTG1oZNDXyJyykUtfzUJZ/mxyFi4/wVybg9u9qJJNFZ6l/qNX
	 0/tNnBKyFCPvdXSpKsLXjR6/t4xJpMtMQeHYgCDU70NT58nSyX703xERREvsz9Vp7Q5sg
	 1eI2T0Qx9QcE0rdm0CUAaNTCPgo/uXJ0j+CeRcDL3OuwmfUs6Ow5rHFTL1FDOdEwPdX4f
	 2Rs++rgwk6hR4EE8dK7NY0NW0jldRpBoX1+8uPhqe+/FXb4/Dhb0UU3X7H/vweqPZU3br
	 nuTa+wQks0vkW98aJCjfu6e0wJvynhQ88xI2jzbY1bIrzBNuOKTl1eyjECMxi8SDDwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHMWkZCi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2445D606A33C;
	Tue,  8 Dec 2026 16:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHMWkZCi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B53A61F00A10;
	Tue,  8 Dec 2026 16:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746106;
	bh=SAY6r1mMs60BkJas14zfCGlxN3WU8KxOzWsc/rmXq60=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YHMWkZCi88oG93lJjpdeh7t0HYmgA3q/4x0+f9WmLbsf8Cnuc3USViXLOV4gI3HLj
	 Ro4sBk2VxyCZ2ImFLTQ2Vb8J2olZje+X4s5TtmrJhj9bDbJg8Aiak0ad73zG3ofUQk
	 DGKYsONNGYIgk1KKCeN3yaa2ugx/I6IDdIMtNSXeugtmq1rHTQ3PuCh+dIq9vZLvNP
	 t/PEbKiib3oOm4/TA5kfXugWuPR+3XYO5mVylmaWKcAFRtA+E0laaOZbnyCKwTp9MQ
	 ZyAZX2WJDembO1k1Jwm+Al38/NgdB+kZm1EJQLtpakS7Ust56raLIHblCIqGD2kO/H
	 6lgXY7NETIj8Q==
Date: Tue, 8 Dec 2026 10:08:23 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Birk Skyum <birk.skyum@pm.me>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom: Add the ASUS ProArt PZ14
 (HT7407NA)
Message-ID: <179674610354.438242.16425647128488381220.robh@kernel.org>
References: <20261201-qcom-asus-proart-pz14-v1-0-84d98e88d8d2@pm.me>
 <20261201-qcom-asus-proart-pz14-v1-1-84d98e88d8d2@pm.me>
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
In-Reply-To: <20261201-qcom-asus-proart-pz14-v1-1-84d98e88d8d2@pm.me>


On Tue, 01 Dec 2026 12:36:44 +0100, Birk Skyum wrote:
> The ASUS ProArt PZ14 (HT7407NA) is a 14 inch tablet with a detachable
> keyboard cover, built on the Snapdragon X2 Elite X2E-88-100. Add its
> compatible to the Glymur boards.
> 
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

