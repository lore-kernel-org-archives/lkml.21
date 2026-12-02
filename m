Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251655;
	b=tqmqSDGr054LvEgrU4NKG5NxTWZXWg41H/U6R/f66tSKK8NqVVk5FUWlyXUFOc9orqYc
	 O6nWsNykcYiScQrubmpGTRG4SpQlgtD0yMiSfALzyw6wQQtnHfV+cvBhfewZaAjWP9VNF
	 +r8YdybDJZndNfi4dt6YQrhHtQeDJ+tCkSv9Ysw8xqvHNgy9TS+jzZHe4CxMam4VE5C0R
	 0sHBeQsfouU0R//U2PuhGt4EsSXif4FjJ7escgCIC06pQ0U7ZBwWsO7SxbiufL58nhWDW
	 4nx8oeoRkVFbWCoD36lBR1fEd/GsaB229ysSJnFd3vx6o1giL+wevNdlppgHdqpq3MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yVG29yWd1n2zzqx1Zp6Sk66GMTj7mn7CFvrmUqnAEJM=;
	b=Un52tJzq1grrYPkKhcSV1vcxcHVzPQ4VdkfMCwPtdIbBUL3UlCEqOk176IobprQhdTaW
	 nTMGHRX5kFuLSWHu+I855Zed1+NZ964LkOtk/QEXUV0P/3XIZsscQJpSUK0zMrnyD24re
	 mlFAJEN+SIVJ1LY/PV1bms7V2/G+RqClsYHBa8FxxbhvV506Ek4wnNFFpADNDcMblY4mW
	 2fs6VLIHj8+YSuv8+JtuBioABQHGZTL9XJPInyDRjptpdWl2MOhIB1+fuhhpTq1briuDE
	 lZOixjl8Bs/5Rfa8c41f9WHqoaD349LRxhtJo6iXa7sPaW6ox2FzpxwWVEMht2jT/2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+sEYxO3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D672606A691;
	Wed,  2 Dec 2026 22:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+sEYxO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9111F0092B;
	Wed,  2 Dec 2026 22:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251655;
	bh=yVG29yWd1n2zzqx1Zp6Sk66GMTj7mn7CFvrmUqnAEJM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m+sEYxO3MDlb5ca3ID1XsHRGjHdQdxtYHwwdSvLnUVUEARN+rf9/9JeW0q/29b1YR
	 c5jxXGQFnlDRtlbG+Nz0pEB7pqGikP+XU3+sKgEgGGVwyURDwOSu4D/wDJElftlO6L
	 WiTFTKwXmUlwacLT0xxxSuMnAoKlDWF53pfsMS5y13T7Y8cz1uD00vNU/9SpVU7Qfs
	 nZCAxftt1Pz5rv82Y/mxOUjoW8isMFf1WetXWoUuvwv3ISyJ/EVHpgbKeBFooowBgU
	 Dmk1Xl2nDB5s5JGKEMgRN94oDxMCSlCdZCgCIBZlxLNfH0iNORGRH5RclSnf5XPJ3o
	 H9yAVQFKRe4ng==
From: Bjorn Andersson <andersson@kernel.org>
To: Ajit Singh <blfizzyy@gmail.com>
Cc: konradybcio@kernel.org,
	abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v4 0/1] arm64: dts: qcom: Add Vicharak Axon Pro
Date: Wed,  2 Dec 2026 16:47:15 -0600
Message-ID: <179625164027.296460.7193929375444626612.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126094818.77473-1-blfizzyy@gmail.com>
References: <20261126094818.77473-1-blfizzyy@gmail.com>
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
Content-Transfer-Encoding: 8bit


On Thu, 26 Nov 2026 15:18:17 +0530, Ajit Singh wrote:
> Add initial devicetree support for the Vicharak Axon Pro SBC based on
> the Qualcomm QCS9075 platform.
> 
> The board description includes the debug UART, UFS, USB 2.0 host with
> an onboard hub, PCIe1 (NVMe), GPIO LEDs, GPU and DSPs.
> 
> The compatible string was merged separately as a917cf9dc0e9
> ("dt-bindings: arm: qcom: Add Vicharak Axon Pro").
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: lemans: Add Vicharak Axon Pro
      commit: a975def376c2d53c4fe20354c4f4173f5f9752f9

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
