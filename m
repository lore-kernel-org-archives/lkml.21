Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450612;
	b=R3/a6j0/GLYSmIg9YKyuAymWm7FXcPtY3GF32y6RSNW02znCbJOtM04CSqdJMiLI7d1y
	 m1srq3AktxhkJYPAQ22g1JVWf83azFCLlfSAamJAPb0MOmu7iIHud/M4/Jk/cRzo6PeMy
	 WT97NSKPmaDePej2JaY8zq2SSm6HXVULNg5uiBTJeJPVslIU6Jx6Ty/nEWKWrXCGuEzA7
	 LiMEgE9T7j1bsS+Sjr/Riph3uQf2D8pperBqteizvbCPgqjMg47QfsXwOwgA4BDC1+XBI
	 bQVqOm7l7sCldPRCBsxLtvBB5iEHk9j7ZKZbm3BPSHS5K0FjYhqllFLMxfwMXmB2oGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450612;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=3m9DH9u7tfwfPtPf4qdC1mMBMTB2zVv//FJnb38mG5k=;
	b=c1EdpqrrXWxPOx/ScAbycIhUCFDanrHMhlmvCTkYMCnH2rxojcB5d2/9/2ejIW7+/VHo
	 8j2J76aCaZqFaE651xJIxGKK8AZROpDtW+Ou3269yUr1sJd/gYYbyo1tV7Yva6Fxm86du
	 +rzsolPvuwPgx4zwaMsbUJHvXwY+6COqXYJbXE5tARVzAqRELSl1XyM5S3uv9mANmFYiQ
	 ZNOv4cszxQh/QLgfb7FRcaijS2F5cAlsXe3PoFLBI4ZWUCCoBDXFM+yZ9MQBvVcMf1YZ8
	 n3s5ZawGh0PZPlJoUmUpPzY/qJw7BtRGMVcTEmOV4P7NFDlDv4V1UhPj+J0/DNYG0Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ly0rTc1X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442AA606A31D;
	Wed, 16 Dec 2026 19:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ly0rTc1X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C93F41F00936;
	Wed, 16 Dec 2026 19:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450612;
	bh=3m9DH9u7tfwfPtPf4qdC1mMBMTB2zVv//FJnb38mG5k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ly0rTc1Xwgs3LLoMcRARKOHg2FeXO5vYSi++jbTzMmBLUxjyzqaNibhgbnhHFrN6h
	 UtxnnKKhuNJrYLYPUlSNlpvqcMcUfC0K/IQNYr6ltp2TVTnnYVjBsBT5Cx5bWtiSto
	 6Q0sM4ZkkkdwK18jSKlUA0FjRNCNknKtvsyV7EpBhWga+nmv9qrwfLGkJDXSix1z9U
	 PtSwuSwGkAA0GkBA3BPgurAkx9d573hBM27Gw4dtHesZ7pK4BQPjXtcqwCXfC1IOW7
	 AQ8DB0FjR/Hw8e2VREkRC/2uPXTgXzM3DSAbs4NhI/yZZyyUe00N1K7Db+j4M+nNtF
	 OY67sMIgTGXKQ==
Date: Wed, 16 Dec 2026 13:50:10 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: =?iso-8859-1?B?TW9sbuFyIE3hdOk=?= <matemolnar88@gmail.com>
Cc: Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Sandy Huang <hjc@rock-chips.com>, dri-devel@lists.freedesktop.org,
	Maxime Ripard <mripard@kernel.org>, Andy Yan <andyshrk@163.com>,
	devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org,
	Albert Esteve <aesteve@redhat.com>,
	David Airlie <airlied@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	linux-arm-kernel@lists.infradead.org,
	Damon Ding <damon.ding@rock-chips.com>,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	Simona Vetter <simona@ffwll.ch>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 2/5] dt-bindings: display: rockchip,lvds: Add RK3128 LVDS
Message-ID: <179745060995.3803810.15227232349477815753.robh@kernel.org>
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
 <20261206-rk3128-lvds-v1-2-09543f8e1e9f@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206-rk3128-lvds-v1-2-09543f8e1e9f@gmail.com>


On Sun, 06 Dec 2026 04:08:33 +0100, Molnár Máté wrote:
> The RK3126/RK3128 LVDS transmitter is the shared MIPI/LVDS Inno D-PHY,
> configured through the GRF, the same as on PX30. It has no register
> block, clock or supplies of its own, so describe it like PX30.
> 
> Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
> ---
>  .../devicetree/bindings/display/rockchip/rockchip,lvds.yaml          | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

