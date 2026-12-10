Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923252;
	b=AdzGboGk+QCB1t6uYNl9pt7XhEgbP2m6G8t5KZV0gm4QyS5xcNgLX0GJPKTgPnuMePUU
	 QRDCs+/Y0dXDiq8ABhTSnD5p1iXZIZewjPB/q6uqzShygnLaMS09GeOmo7ol79q4WN5kh
	 z0+wGxJWSJEGrxjpAoyeMab1D3L3Ul7a+PooG7ACrUr7OBtjf/qaM2nF+ml7lv8PRBFtM
	 fhCj0GFS3bq3j70eNtYfZTGvzWOmnys1Rm27Z65wTusrHMkx61jPSObKb5lIIQ/6OWMjx
	 QghzvigfgpgUs/5YBy1TU8YkC7cxdtQ0TAqaU5wZfjs2WLT7zI2dVcvefPbpthkal4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923252;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6q6Pbhd3lhcP2EtrOezphdzj1r1HzS1IoSGmcMuoBK8=;
	b=izLJOxoGo09CnkHnVnVjlewrFXG1QoHGQlyZZxIwO5m+rjOeDIk8B0058WEHTFcbqLNx
	 uqNbTX7wXavUmz9WKg++d23n3IOEqur9pSLYSAKHLWiaqhxX/nyTfzq4aJ9wUzBYxjbW/
	 8EA3xYp6kKaqelISedCwtaMkNQciatJyuPC3Rva5v+ObePSsIfchFgFbIoql3urz0kXZV
	 VjDnUYdsjm60jvWT9PtyJ1JsRshOKS6UbG2PVC60sW21VtqxBDGfZMUD/emFk0bp5Fg5o
	 USMV8V8TKunPJdSsVL2Ky1Bz3ZLtk4M6H7gw5fdLfhbo5LP5Ar38jIJZPF68ij/Rtxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+BpMf8b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C8A606A31A;
	Thu, 10 Dec 2026 17:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+BpMf8b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C239F1F0092B;
	Thu, 10 Dec 2026 17:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923251;
	bh=6q6Pbhd3lhcP2EtrOezphdzj1r1HzS1IoSGmcMuoBK8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h+BpMf8bRJxyqS/hPavHTGl7SeQ+FI5GhmTRzrdwrRzoAx+8z9JYePX7lUdEkr8gK
	 i4GyLQUnfzscMmjrkExtFzEnTiHn3ZQayFodWlRtvAMz4gECA7zVTHJ4Br7YIQ+lxH
	 +/llM6fOrzMCqgguDZgak5RgRKXqG2BMG3EgEanUE9R51f34KWiIdbPh7amnWn2LjR
	 XM0YjHfc2wmNk2DEWVL12HBp9TCETiEoROLZ8kr3Mx5RGCvExmkNQS28ubxvL9C39z
	 23aEdWg1NRux8Yfmq2uggxFIzSZJ6DDwBm9KkxmNnVyxnPV716Gaa2DimWcm9l6j1S
	 T93JFna0p/doA==
Date: Fri, 11 Dec 2026 01:00:26 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 0/2] reset: add Synaptics SL2610 reset
Message-ID: <axraqvDS1n_Mke7Z@xhacker>
References: <20261210165440.7773-1-jszhang@kernel.org>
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
In-Reply-To: <20261210165440.7773-1-jszhang@kernel.org>

On Fri, Dec 11, 2026 at 12:54:37AM +0800, Jisheng Zhang wrote:
> This series adds Synaptics SL2610 reset support. It is a subset of
> the thread "arm64: add Synaptics SL2610 SoCs and RDK boards".

plz ignore this version. there are two same patches for dt-binding reset
IDs.

I'll send a new version.
> 
> Since the v4 of the above thread:
>  - split as Linus Walleij suggested
>  - address sashiko reported issues which are related with reset
> 
> Jisheng Zhang (2):
>   dt-bindings: reset: Add Synaptics SL2610 reset ID
>   reset: add Synaptics SL2610 reset controller support
> 
>  drivers/reset/Kconfig                         |  12 +
>  drivers/reset/Makefile                        |   1 +
>  drivers/reset/reset-sl2610.c                  | 230 ++++++++++++++++++
>  include/dt-bindings/reset/syna,sl2610-reset.h |  80 ++++++
>  4 files changed, 323 insertions(+)
>  create mode 100644 drivers/reset/reset-sl2610.c
>  create mode 100644 include/dt-bindings/reset/syna,sl2610-reset.h
> 
> -- 
> 2.55.0
> 
