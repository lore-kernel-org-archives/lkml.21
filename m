Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093464;
	b=pmS97Tv6AjOwzhGztDoQxvuiOJzUh/rWhlff59YW9TJj6bkEd1Nv+PD3sVMO5HKSU9Wz
	 9LhasqDocSfrVP/Q8Tjxsl8E67XPcF/h1jlwOjpNR0dH8u75PwGOZWaC936Ul7iliMZ0Q
	 2vOJ2ejsiECo+0Be6SrmCQLNUc94LeFx1cfy9AiN9kLUT7LVgMsvMkl4dBvd5EEBgvbsI
	 SX6S8Xg6EV9XPq/lZ5lJY59vTXvfQhKfVOuVN7/xX049GO5FM/Xkv3OUT8l0OEI+G01mH
	 pi5wheYZxg4vUNi8hFCqfhTWoEk2QnnN0yZtCk2BMhyo2WlhGCKQBIltX1BAGC4FByw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093464;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BkFaFDCGuHyBsij1WC1YWA1BC/XVpqySzq6N7GDBF+I=;
	b=oqc5NwA005mGSNnn5C+LlGsor2pyrRx+Wj9V0tGfdTf56RJ1M/mhRdCFcHmfKU56wHhE
	 0Q3rK0kXSLkSyICjliM6Cn27blxGJY7LERugd3UNi6Osvexw3pJWXFgLVvOZAKWZb7bpC
	 jdebDr/qUHAcxmQ5UZnRnhZPNkEuHoTXePprY1fposMQWX1YTLDD8HkhdndO1LxJ0LdlK
	 gNCVcjyDM5CwDDuaCnxQm3jqz43Uq9ObT42ZaaWtyG2HhIEJhSliYxR2ZpefOzIiK77gP
	 SBH4SkzJJcSBMA2qiSP/GW3plST6268Njy5otwRy2eGrd5dVadBLo6K1OQ6P/e7rtkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bybjAXHQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAB9606A31A;
	Tue,  1 Dec 2026 02:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bybjAXHQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 115AB1F000C1;
	Tue,  1 Dec 2026 02:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796093464;
	bh=BkFaFDCGuHyBsij1WC1YWA1BC/XVpqySzq6N7GDBF+I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bybjAXHQ92+ZQh2rWPkbdYafumU7vKGLByWDlpKbM00hqw9ynhbh9cCn+49t78w/z
	 zjj/Mxkw5b+/YO4tem5j5YYWrP7F63mH6XJdN4jcdp05fkY8eXxmE5lDLeqcUkWNQk
	 bBUcDAXS1iBg1sfXF1C/VsXx9s6ZB+89VcKRJNQ2X6QUwjtXdF/b/PI0ANvJyZ6w86
	 ftSEefpn5BlR7NduOmbX3hCU8u7M/45IJIs2GmGw+i7LKpK3fDM64rfwT3ebLwCBLH
	 0a6a5LPh5XqmNBsZpWCQFFB1PZWATyisBwVMyLuC0PBHJjyinQqr+wRQ4jHnrDYKC3
	 ETFlZSUkamjkQ==
Date: Mon, 30 Nov 2026 20:50:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Alexandre Mergnat <amergnat@baylibre.com>
Cc: devicetree@vger.kernel.org, Matthias Brugger <matthias.bgg@gmail.com>,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: interrupt-controller: Add MT8196 SMMU
 wrapper
Message-ID: <179609345775.4011567.8677795338767774984.robh@kernel.org>
References: <20261117-mt8196-smmu-wrapper-v1-0-229f04d9f693@baylibre.com>
 <20261117-mt8196-smmu-wrapper-v1-1-229f04d9f693@baylibre.com>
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
In-Reply-To: <20261117-mt8196-smmu-wrapper-v1-1-229f04d9f693@baylibre.com>


On Tue, 17 Nov 2026 17:31:04 +0000, Alexandre Mergnat wrote:
> On MT8196, a MediaTek wrapper holds the integration settings of the
> multimedia SMMUv3 and merges its interrupts into one GIC line.
> 
> Describe it as an interrupt controller, in its own node next to
> the SMMU.
> 
> Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
> ---
>  .../mediatek,mt8196-smmu-wp.yaml                   | 70 ++++++++++++++++++++++
>  MAINTAINERS                                        |  6 ++
>  2 files changed, 76 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

