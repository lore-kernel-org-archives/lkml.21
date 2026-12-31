Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738740;
	b=2NLn2OsIV6ld/VPeYyIKuB+ElZZhrG09zfnLNwZ+iYFQUMJA98OFfO80/bPoTAJH8Wkw
	 3WBWQVBrragOtjE9EvpNjJ2Vt0W3CxdjpH8Ly6mbZ16HPdPMWzfDlExTHuFmlK1N/QTen
	 xuhKg+3ejyvb7M24ac1uOz+TJDd8UF2BKGWeq3GgIHWDnHGQdaCvVK+IOT4Zgqri/+J6d
	 LwawILK1rcBYmX+70ShK4LaXqyyzbzCNIfN4iiDvi5WVmSffPQ8fjXbVvp1hYjG5yo3IV
	 L6Qo50iZvsN109wv0XPT1LAD+H8QOTAZe+4dG4AAbiswb0IYVj2vE1qc3s34MFhPZrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738740;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ed9n+Rnt0A7dtQvC2XhaH3Y2kMuFQ8rRQUlhT7ivn8k=;
	b=kPocwN5hhYqnzQ4MRXwbP5EFc+7+vW+y2Bqs5mPwnefe4rdDBSl9o4L9cW1pL5gpp8eU
	 pTzRxF5kV+sGRazw8bOQ3L/CKL5AhokEnyI5I2ac40Lc4niApuUeMZqQ2K3HXgl21ZHD3
	 hxtor7KXQ1DBRvcRoCdtMkYxz1Elh2koM02i2eYU14msC1dX1Fq3M8Svmsos5kQVQBglI
	 69u3Hib8ZNgbxptcVdYd3Hywea3cKn3PQbr/aGZggCYzqjm1mCtDJj9qwM3cb8Wo5NFOb
	 oKlL8H78UXCkhN0Qa0H1wmCE9bE/J+VUCug610FHMvQg7ivooTcMHyJnwH19y+i9+vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DD4KVoKF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14248606A683;
	Thu, 31 Dec 2026 17:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DD4KVoKF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7540B1F000C4;
	Thu, 31 Dec 2026 17:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738739;
	bh=Ed9n+Rnt0A7dtQvC2XhaH3Y2kMuFQ8rRQUlhT7ivn8k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DD4KVoKFojS8TvUAK4nHL24+Kyil8eGOm9tN2h9HQaOBWf/VISlaShQIjIwHDpuYz
	 lInggVBwrGdQNjs9SVzsR2jxKBi5YHWFX0jjOChif24EkljFe8WFA2qh3kpjaGBrOY
	 G2WyQPyJKbnajI8/RcbtRGn7SAZKw+B5t7fvtc/pWi6+qYu9KUolCoMzXqq0o6TXUl
	 uy9/7ycFkd91v+LnYOCtLFV+A5U7W/zppNIKSia+8ZqJu2WG9PiHv6fdlI/KeQk979
	 npTqMjQ+FtvbDpmE1+axppiZ+w0SfnYXx2E80WmmNm07bVKVG7flsamrU9xQt1HOlw
	 +jpxYTN0quoJw==
Date: Thu, 31 Dec 2026 11:38:54 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: David Collins <david.collins@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	Stephen Boyd <sboyd@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: spmi: Allow controllers without
 registers
Message-ID: <179873873369.529969.6925330492871999182.robh@kernel.org>
References: <20261231120937.36072-1-luka.gejak@linux.dev>
 <20261231120937.36072-2-luka.gejak@linux.dev>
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
In-Reply-To: <20261231120937.36072-2-luka.gejak@linux.dev>


On Thu, 31 Dec 2026 13:09:28 +0100, Luka Gejak wrote:
> An SPMI controller that drives the bus through GPIOs has no registers,
> so its node has no unit address. Allow such node names and move the
> reg requirement to the three Qualcomm bindings that rely on it.
> 
> Explicitly allow device specific properties on the child nodes so
> their own bindings can describe them.
> 
> Co-developed-by: Trijal Saha <trijalsaha2012@gmail.com>
> Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
> Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
> ---
> Changes in v2:
> - New patch to allow controllers without registers while keeping reg
>   mandatory for the existing controllers.
> - Explicitly allow device specific properties on SPMI child nodes.
> 
>  .../devicetree/bindings/spmi/qcom,glymur-spmi-pmic-arb.yaml  | 3 +++
>  .../devicetree/bindings/spmi/qcom,spmi-pmic-arb.yaml         | 1 +
>  .../bindings/spmi/qcom,x1e80100-spmi-pmic-arb.yaml           | 3 +++
>  Documentation/devicetree/bindings/spmi/spmi.yaml             | 5 ++---
>  4 files changed, 9 insertions(+), 3 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

