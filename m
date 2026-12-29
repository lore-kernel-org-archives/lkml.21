Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531939;
	b=qOeg2Fb0vuiCzCYLQU273Zbawj00rYaMKMNEfMUJTmVdB7C4OBMGMBk+toL8UubxUgDB
	 D48riSQdvtuHz2FUKSYjJRzGbPqxnokOUEAx5snJVzXAK8KCzph7kS6ky0D24NkaDa+As
	 glxge+H/aPi6A9dvBFrMnk/fP+2+bMr5OS5VyNv+6vQmwaalRJNN4XqZ9R6++B5moDb71
	 RIFMCEMW5f7nUcsHhioyrgqxxxXtY5IYUUJ/8mCrQPlnUVO8GkLgufIrPTX2OvP+e8Oue
	 M0M0zVntSyztld6Jd4P5HUSQSkMiUXktxpwa4NxJj9EmjIz/B7USNlF1b/J1AUG7Pag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531939;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vauidakwivAOm60dO1+iSEDVX4k5rJ4d5nvKGGCZaCo=;
	b=YFjZi65PTDz+zavOOKkhrq1YYW90ZtTxtD7p9k/VM6l5njU9bZsDvrqClNfN+fv0A6Jl
	 gsvXKak3iTQXtgYbPh0dNvgUdFEKXhhVAwfF2vUhRmUQ/Y4zn2suXIRvt5zdOgazmvEh8
	 VRBsPdWqjCus+9AsFYgmnfOxDqAT/ZBrr9ba9oTz7Ni6Bbe9BC44zcsKzgHT4s2/0xpd4
	 ofLkzyYiBM5FnxRiZstCqnZ2wTJH1QMZ6we8iIawFBvMqz/UwXTISPEFJuLMZRvCmkgPu
	 5brqgeBP/IK8T3CV2vMUrmzhtiw/wFGkvWU8ihvo+F3GZ/MeFoePlMzuMhduBC5+O/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nG7xDZq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA197606A31F;
	Tue, 29 Dec 2026 08:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nG7xDZq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 646A71F000D9;
	Tue, 29 Dec 2026 08:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798531938;
	bh=vauidakwivAOm60dO1+iSEDVX4k5rJ4d5nvKGGCZaCo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nG7xDZq08mgI85tcLFr+7axNxEVsKZSLkEVBliKBKOh2dIhhR/2dpNpAzBSJkiSy6
	 B0yLz5usJTO7mumg+xJFj0gTMmpoZQW0gQOHGqHG3ZW8qhbP35BoiTDCRmSCGxECja
	 BBI3TJhqI1uVOdfLOa0fOpy8KjFnE+a+FErTSaeJuaKqa0dzSqQuIEMAIx/3FKjz2N
	 4GJ+jLkgimEjZzKvBQ6DPlDdqpJD3Ibqairz2BbK0T1KfFcE8TxoK3q5RraoD8fZxy
	 tprmNNnmHDZKGhX6IKaPCvC1jU5L+ynaMANO4Ka9jsrjtypksITwagpNWU6QXYey0P
	 thZ0+EnGVHO7A==
Date: Tue, 29 Dec 2026 09:12:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v7 02/11] dt-bindings: phy: amlogic: add GXBB, GXL and
 G12A HDMI TX PHY
Message-ID: <20261229-jade-curassow-of-development-bb9ae6@quoll>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-2-69cab331c28c@aliel.fr>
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
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-2-69cab331c28c@aliel.fr>

On Mon, Dec 28, 2026 at 06:28:39PM +0100, Ronald Claveau wrote:
> Extend the existing Meson8 HDMI TX PHY binding to also cover the PHY
> found on the GXBB, GXL and G12A SoCs, using the following compatible
> strings:
> 
>   - amlogic,meson-gxbb-hdmi-tx-phy
>   - amlogic,meson-gxl-hdmi-tx-phy
>   - amlogic,meson-g12a-hdmi-tx-phy
> 
> The PHY is a child of the HHI system controller.
> 
> Since the binding is no longer specific to the Meson8 family, rename it
> to amlogic,meson-hdmi-tx-phy.yaml and update its title accordingly.

Filename must match compatible.

> 
> Also remove the "clocks" property and drop it from the examples as it is
> managed by the VPU.

I don't understand how this is relevant and related. You add new device,
so old/existing device loses clocks? Really, how?

Best regards,
Krzysztof

