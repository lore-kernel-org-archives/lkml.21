Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670719;
	b=WWz9bMJzrGlGSXI08U0mg344MRsdNADexNE6J4rhq1JqMCb29rTRVBYHaNXTxoWX2vYE
	 8n1Q9mgQbtUallzTszj1qsKW8MnaseWSh+6O0ZBOHw7PmFc5O2A6pxoosfDhLFCoGkX68
	 nWfzOeWns3fP1/3J8axGpQJKVdQyB5cN3PbeFu0Cydf16m9fRBN/jrE5SeDLFAKAZHuZj
	 GwuRi23B5uXvEoC8sQmTA65Q3rGMNpTQh+fa++aApSo4FKcj7US97WP7xY+KRmqfoY0gL
	 2UpCToxsmdA0EmwPa8ZJsnIb8PU8yNAh9kD8Schj/XY2y1idNpOpP5YruQIKlGfrw0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670719;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YwDOikNYxc9m44bOHjPu0GXDkiXM2zBYGr0u3cp39tQ=;
	b=t/pfYxUOIf7x4ua8EtBWF9gvpdNJg/bXJQsc/K1YYRhk4qzORxnWGwvHciRxptQHo0qY
	 XkHi5YzS2YjUNvEYxEQ3+Z/Put62i+cQnVG5IL7YG1O/P9d61lom0kHxRen9OjCKIih70
	 5WK1kbNdfUujiZCup34gdurO4vF8/vMeRYhaZ9MiO7cTLOhKLPgVSKtRkLSPqxHutjhpz
	 FToMSeXnHFkWP2ZmWvCdgVn5FvBQSrXf9/JZfjOSyl+lePRUs/UKv/gFayFX7dG5YAk/f
	 qAKd6kRBvkSeyVBdE8bflpm+zepM7KkEYRpZ4fFWYZyaHCpaXss1CyenMbwCoggN5iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3M3Danq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02752606A31D;
	Mon,  7 Dec 2026 19:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3M3Danq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E0651F00936;
	Mon,  7 Dec 2026 19:11:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670718;
	bh=YwDOikNYxc9m44bOHjPu0GXDkiXM2zBYGr0u3cp39tQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K3M3Danq6HWAlYIKF3FcWHasBMzIhpQWBjbfMwasTBHMkfixRmbUievUfw2dpn8kN
	 rEI/7PGTm69ZgIQ/7RLrzS/nnHS30BtTVa6keAkF3ab7a/reqMVd3rHk9avPO51tMd
	 Y1iswvIVG5WqUmhL7Yc+4f/k7ITHO/lF/Y1fcJzS+xc6hBLKqTvrmj3AUDtBU2/h/n
	 jCtsprtcJX6KsK9p9QDNx0/tkr9cJGa48+zr0vDmG69iA8YwloqU2m0SH8+ELDF9v0
	 LJLGnx80Iyi8js0bI4TyDWxWpXAFpS5ovGjeN4x8/mL4GwIeJl8EuxdVMuTm4xydkX
	 inLvF0DJdRCeg==
Date: Mon, 7 Dec 2026 13:11:56 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	David Airlie <airlied@gmail.com>,
	Jagan Teki <jagan@amarulasolutions.com>, devicetree@vger.kernel.org,
	sashiko-reviews@lists.linux.dev, Maxime Ripard <mripard@kernel.org>,
	dri-devel@lists.freedesktop.org,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	linux-kernel@vger.kernel.org, Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH 2/4] dt-bindings: display: panel: sitronix,st7701: add
 the Miyoo A30 panel
Message-ID: <179667071611.2484066.6680026780391458721.robh@kernel.org>
References: <20261127020815.1621790-1-romain.tisserand@gmail.com>
 <20261127020815.1621790-3-romain.tisserand@gmail.com>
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
In-Reply-To: <20261127020815.1621790-3-romain.tisserand@gmail.com>


On Fri, 27 Nov 2026 03:08:13 +0100, Romain TISSERAND wrote:
> The Miyoo A30 handheld has a 480x640 2-lane MIPI-DSI panel driven by a
> Sitronix ST7701S. It is connected over DSI, so it has no D/CX GPIO.
> 
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
> ---
>  .../devicetree/bindings/display/panel/sitronix,st7701.yaml      | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

