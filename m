Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617297;
	b=lF5uHwL8wG2tPUehLs6Pgjy9B3Z47/W7L8sfFvRzNj+Wsrj4FvCxpO/CBwSO5xmwJGTr
	 7F8NyEMcas67rDug6b4awzy+jXFvFKVzTM+7xsS2oCSALb+MXj1T0gPAWdtwuuBJvXFx3
	 +kFLCcCSvCsma7xMcsdDOCQI8asiwq8d+auus4rZNS2SGWsUu2o08zmiQKps9w3ta+3Pm
	 tAwirQu2uqTVcDo5kQPJ4sC/q2Y8YH1lSdVlC6wdED6E+l3uW2rmGi0YqA9uv5h88NqJ1
	 UCcWa01PAicECKPpTE3kUh4c5tVPfFVyiM/bxvt9CewJiTPbMGDX85Uc2TzUbQ4uv8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617297;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=aphSL5qMsyuBBob6p9RhG4I8q/OlaBFMWSmzEgFd4Jo=;
	b=AX8+ZJ7qtbwwBw59TDYCnL8C0XLKWwDpWsZrzqrR4iSXwGcXn25af04bYdvuCg8kJurj
	 uv186ixlUhd1yIb89y9zpqVILrYcBZISkEkaVpYkiF4aXrj8LkeREUfLiiroOUvCKB3Sa
	 f3aL1ZV3IGQhW6RTYwTA70bAOI+5dg6/WKiUOYvYoT52cWymTa/3pudRlZuzILCIEokOe
	 Ki/0Ew/mr5BzWTi0RGe6IycYsvke3tVtBc5G0tuiF1fK4pk4yPdwmtufcnE3p52Wk9kfx
	 0WdvgMuDg2vSMokdD+ZHQtPiorBx+aR56UOxUgzj2oCMAHjwyP3COCVnZU5KBNLK0Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLpvfqLG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D953E606A31F;
	Mon,  7 Dec 2026 04:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLpvfqLG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DE881F00936;
	Mon,  7 Dec 2026 04:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617297;
	bh=aphSL5qMsyuBBob6p9RhG4I8q/OlaBFMWSmzEgFd4Jo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=hLpvfqLGAtUSFARhZVKUjx32skoIoD3rXa2jIoTPPbEzNJFdzMSIi7k0Z6q2nTgRC
	 4V+TJp6llCCx/7QWeI3NxBUC7zoEl3CV+Qpz+F2dfQCLrvKljuhSsawM0OE8R4jv3c
	 CyZWnpCul2iBOMgp6jKzK6ngyTMfFwlZeCrqMWXhCaRsGYBaJ61mnIIYfIMbJlqa7X
	 ud8m/IP9fIns9uSP0rYXjUTVbAs66Pv8w8IIe/0noUDV+3IHMpFnjJV0A8877mOI2o
	 gJVdrVKaY3eG9+pyPTZg8oeyWGKxrnMqcWP8hG3lWSab0ircquW8CocXUXA0W4dNcY
	 ZXNjjekiRiBNQ==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/3] dt-bindings: arm: rockchip: Add Mekotronics
 R58X-Pro
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ricardo Pardini <ricardo@pardini.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261205-rk3588-mekotronics-r58x-pro-v3-2-1cef1cdf1e13@pardini.net>
References: <20261205-rk3588-mekotronics-r58x-pro-v3-0-1cef1cdf1e13@pardini.net>
 <20261205-rk3588-mekotronics-r58x-pro-v3-2-1cef1cdf1e13@pardini.net>
Date: Mon, 07 Dec 2026 05:21:33 +0100
Message-Id: <179661729368.531324.14457542426320875825.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-05 19:47 +0100, Ricardo Pardini wrote:
> Add the compatible for the Mekotronics R58X-Pro, an industrial mini PC
> based on the Rockchip RK3588 SoC.
> 
> Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
