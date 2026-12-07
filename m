Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675690;
	b=yg32SPdjDzapMC/fXhrq0SRzItVYYIvZ1+CeXU6hhs2D5sNZNFnT6H8yqp3swPo7StgQ
	 DQ6dhd88DQV7GOHK9VSO5NnsummsJODHh+1K9/x8V6a4Fng2q9Uk3jVikS7Bp9a+AmnsL
	 B5FdqRX0KmyHCmqZeb7Sg9XYTTisgBZo2dqel7o6s2cFzBOjtp3OgmPyQ/HajB3GUkUt/
	 UBqXHEBp9r1IPA4nvLzo5CODZjy+uTQaOTXT2HjdhSLQTLy4+THOKgCLkxHiSSgaf52V1
	 dV5TgReDRen+fpwsZpJ/XgG3kp07csNrelSfjFjpC3PxiR5dN2cJSxigBPuPBjwZOcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675690;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=2/qzZqAkOBeKMtCQZG3b6vj8lhQmOlPb59PwXU5T1O0=;
	b=E9yK9yrxyLcKWFvgYkRfs130PTbYXK1+WFgsbX80keUiLAiVgJOoF9LdVB1lPZkEidDx
	 lAYk3kdTaZNKly2/TfYFIChEThTDbmDiMSklANaX87LKYhVP5Lzul4tjJERiOOKicnIoF
	 3cJl9l6Z3wMnuSK2g8ewtLBb0mgo5SRz305mXKjibG0oo0z1lJcQLr7naJOpHeBa02AVX
	 t8aKi2cvNJ9yQoNtx5sUORSYF/2r6m1+pclqGRZI620HCHMtMPXQCpAmduEGiu3cseweY
	 AGo6RMd2A8XCnScUvJaNQMUn8TrCz+dhJVm6EnEPFPouhQptdVUPi7mWVCxuuK+O07g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzsSNCyV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E2C606A31C;
	Mon,  7 Dec 2026 20:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzsSNCyV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17921F00936;
	Mon,  7 Dec 2026 20:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675690;
	bh=2/qzZqAkOBeKMtCQZG3b6vj8lhQmOlPb59PwXU5T1O0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HzsSNCyVWYisRInAyd2f+6CLDcaPxQ41b4xVUL/Z6A4HpEpbnC87QR6orc/ohUXR0
	 KrGASlOqto9Nt2lzXlL91ayIrFAIncMC/OYRLnbKBEoWKoqbI05TLYxchY8RzERwBC
	 +yGPSLWYBvqpm6QFvL/batrqhUybPzhUC6AVLMSiC/VuzK2ByOk3qFxnspIKVkf481
	 t+nbcqfERaRyQqmg+ESJLNzgl4yZmLYrS+ULvSObjZvr+Jtm6uXxY2k21YjfW6tKIa
	 GOONldlYhjeXXNEtT/9/UZQeR9y9PfFjWF1dt1gmLVBwAkT542H+6scGV7y8hB3h3O
	 Rr2txvUvFP6ug==
Date: Mon, 7 Dec 2026 14:34:48 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Alexandru =?utf-8?Q?Andrie=C8=99?= <alex.andries.aa@gmail.com>
Cc: linux-kernel@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom: Document Xiaomi MIX 4 (odin)
Message-ID: <179667568763.3287298.7954716158915882242.robh@kernel.org>
References: <20261129-upstream-sm8350-xiaomi-odin-v1-v1-0-4711c4fec4bd@gmail.com>
 <20261129-upstream-sm8350-xiaomi-odin-v1-v1-1-4711c4fec4bd@gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261129-upstream-sm8350-xiaomi-odin-v1-v1-1-4711c4fec4bd@gmail.com>


On Sun, 29 Nov 2026 20:17:29 +0100, Alexandru Andrieș wrote:
> Add the board compatible string for the Xiaomi MIX 4 smartphone,
> powered by the Qualcomm Snapdragon 888+ (SM8350) SoC.
> 
> Signed-off-by: Alexandru Andrieș <alex.andries.aa@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

