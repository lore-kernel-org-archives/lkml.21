Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746139;
	b=TmQxpUTfPBM/iREaRjXOEOOl8cukHDFMOSF+bRJCcFk4hG5yUSvOqcErFh1rJmiNHwm2
	 Ml/ubPWxvuBR5OUZmXNzuz9SGt8P8pfIXWGsgXgHocXcpHrV17YBFyCOj8v0AqKLTCN8n
	 vlfitQSANKW8tmhPj783JtQZgWr1u+MMOl8XC52n5f0OyxQC+h6tetThb7+blIrExqZpZ
	 KxesxUkR7mCfh2TIiIFi395P0GBSD7qpjsmoDMp6tpfbV0cOGTWorTEs2zsa1Eh2ympdW
	 LIPVTyAgSUXmMI33aoa7GDqbKG1lj0dC3A8CAKbgE9E2JPgSvvQW1zbcKcxTIEDQ4Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746139;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UPoFWqfs65BAAKgUZd8tDjNnhIiYpdfHEbqt3WQM17c=;
	b=fieSu8L8e60HLHd6axfNJAAgqjDypRz50iEicg9V14etK1/SqPl/+V+kICQXUF0QqzfX
	 CuqigotbYSvW4Cx38xF4WXnFszVCkhY0gs0WPS0oJMfE2EL3MVZaBJMeYjTOkE82JsCAf
	 1EEwYItC8vWs3kvdGEyCpyvxjWCcrYXZCAr9igyloSNZomfoVJ+kThhEMxXXc+VyKaTwR
	 KfopGE9LVfibJyqOIBpg9J9qCQYTcElfxNT3jcJofqpv0bwh2Zv8LijSGLOrmdh9IuBLk
	 5JoCdFBUDxXxX079FUWHgRaN/1yeNQZTovSt/RkePRSoJfKoihZJjGk/VthWv/KQ0nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/u61yub";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C47B606A32D;
	Tue,  8 Dec 2026 16:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/u61yub
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D21841F0092B;
	Tue,  8 Dec 2026 16:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746138;
	bh=UPoFWqfs65BAAKgUZd8tDjNnhIiYpdfHEbqt3WQM17c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F/u61yubo9ms7Um4xqgwD2YoCDa2MOUBBkXFZzU56OLB8vgcqxu+jilbhTNyQQ0Qw
	 E5Yx3ZBgkWl6fK8rOfSjZh9FRs8cuVNiX3YS/GogbUzVL/4LLIsPFlrZgWuzZCNbwC
	 G4WWl/iiNasLimXsrAWw90cvQ1DP4Tfi6kcESx4PjDSdvo2h8D/vOF5QB2oHVmT1xN
	 99PuMjivCqRW1Mm8DS/7RvHaNSCOcqcWcuamNuvZddRDRelu53tHEZap+wyXpuzP/m
	 Veqlgvcixvs6miSL9hHWXo54rVOVLDyEB0JZLZslRm3wFNk8QXjh3WelfNLJhOOxFq
	 d3QlxKd3fi9zQ==
Date: Tue, 8 Dec 2026 10:08:52 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Birk Skyum <birk.skyum@pm.me>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Subject: Re: [PATCH 1/3] dt-bindings: arm: qcom: Add the Acer Aspire 14 AI
 and 16 AI
Message-ID: <179674613254.439104.10397354922604227799.robh@kernel.org>
References: <20261201-qcom-acer-aspire-ai-v1-0-384ff2fe30fe@pm.me>
 <20261201-qcom-acer-aspire-ai-v1-1-384ff2fe30fe@pm.me>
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
In-Reply-To: <20261201-qcom-acer-aspire-ai-v1-1-384ff2fe30fe@pm.me>


On Tue, 01 Dec 2026 12:36:41 +0100, Birk Skyum wrote:
> Document the Acer Aspire 14 AI (A14-11M) and Aspire 16 AI (A16-11M),
> two laptops on the Snapdragon X X1-26-100 (X1P42100).
> 
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

