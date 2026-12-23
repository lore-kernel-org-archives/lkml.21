Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044628;
	b=4tmA+TQrlMfluP8dlBdtzQ7K7e6oUpvIh4e9gw7bhUEFCxkDHEJT8EJshcsooiGsPeiq
	 8w2a3k2v4a7ojbSaOmYKOu6aypntvzPUMv3QOrlve2RnhL4ZB1JmUIo0V3YcHeRGPcULc
	 GFyV81RBDFU+YXGfZInu6JCzY/9KxgPw3xDnkxCXo79/23RHzsdvEIL2xKWfdf9Q4Nx84
	 MmT6NSRaO4xGjCnsgfcHChs4LhRyipt3vYv6SZljuy8sTNuive1n7PWOtXdnY2CZ8JHNE
	 rAvKvqqMpa6xrz+rDQ++osoEq7VgA1tbgGjp1s9mc76Sz3b+urpGO7OTT9x4niudRnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044628;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=oTMHUbHayro+3Je8tZXNxMro+Xq2rWbaUs1trK/tYGw=;
	b=M4/oxnQKBYrpbUuRwM3oK7lYRZx5zRSQB8jimR5ADFUZhtDtAttbb+HojW8WHvYan5KN
	 CkT3TfQaPiUppEr8oMXBmKf7AWoD5tmG1XaSuBYvM04OegPREgINPuv0Y7rDkVycAJUGC
	 tB0U04OctjM0PM8VlOegs2QLlgqO1CC6q62ZOCOD/lfvZUBRVAQ1fTi14UyN3Bf6R1Kfs
	 0+6S0qvZWlKVyHgxCTYFn9uuRceQiDHu5RNQC7k8GwfM5nCGcSlolDIEJ+LBwmlCBL2tS
	 PCBKoakjoXvyEwLLwLl2PxCbQCBxFkP6E4URIqk5HUoctAPSz5tnZZ7ekcJPWztaepQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAFJ3b1e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E191A606A31A;
	Wed, 23 Dec 2026 16:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAFJ3b1e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D00931F000D9;
	Wed, 23 Dec 2026 16:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044627;
	bh=oTMHUbHayro+3Je8tZXNxMro+Xq2rWbaUs1trK/tYGw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OAFJ3b1eOTe2c1vOynxEmX+V1/kEJjMm9Rbr4dIgqHXBAVnw8sSQdQNAWn6mXIrnQ
	 HyYoP+qZ8tGsetU1d9a8DzNlOg5+dmPZZIJyLZ1U1wc5Hhn7IUi5JzGPGSL9aP8BoY
	 c0KRWXoFsre1Xi/EpnZ6lPofysMQUD6/zIYSgtVr0FhLlnYgHbK7IvyYJa3dwOEw7t
	 J7En0E1ZXJV9/nsAkfb5lAG337dvVtgW8Cf7aXwwTUuZSHJDzcGjv0B5rv0087zcJL
	 U8rp0diuqKO+4NGkhEYzdqE/zAp9d8Qj0MZDcDQwLTiNxp3gSIgaYMdyxH0DIsFH0T
	 eCNCk9vO1cDfA==
Date: Wed, 23 Dec 2026 22:20:17 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jason Yang <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 09/10] phy: rockchip-samsung-dcphy: Add MIPI D-PHY
 receiver support
Message-ID: <ayv7j9snrsM7qTbE@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-9-fad1cfe7f536@gmail.com>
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
In-Reply-To: <20261204-dcphy-rx-v1-v9-9-fad1cfe7f536@gmail.com>

On Fri, Dec 04, 2026 at 11:18:59AM +0800, Jason Yang wrote:
> Add the receiver half of the block, so a MIPI CSI-2 camera can use the
> same PHY that already drives a MIPI DSI output on RK3588. It follows the
> receiver start-up sequence in the RK3588 TRM [1]. The HS-RX settle values
> come from the RK3588 vendor kernel.
> 
> The initial deskew calibration that the D-PHY specification asks for
> above 1.5 Gbps is not implemented; the vendor kernel programs it from
> RK3576 onwards only. Data rates above 4.5 Gbps, the end of the settle
> table, are rejected at configure time.
> 
> Tested on RK3588 with an IMX219 on the receiver and a DSI panel on the
> transmitter of the same PHY.
> 
> [1] RK3588 TRM: sections 22.6.3 (start-up sequence, step 3 for
>     slave-only use) and 22.6.4.3 (worked receiver example)
> 
> Signed-off-by: Jason Yang <jason98166@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
