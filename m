Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585850;
	b=2b9h51j//+hToGyJVC2sxlQHY4kWp9YevLOuqXCgnecrl5PBZj62/3QGpli3nimFJ1FN
	 Oc2qp3OUYsyB6ksrgGGt127hApflLgs3gx1/cU5P0rW0yPgGESsRW6xVwMHWHIR/ju/LV
	 cvidv+gUqemfxDKXxVlMuK1dJ3Wu/6rckijSianvDuzbWJNv0JvE7eF1hv11rdmLTcoo8
	 OIXZhFbD4HQ87oWtmWvZfWBu1pFGjSVm4pyE7LF036+v0ZG6FhJxjTVeGRk6Zb3lPtFLt
	 pr/dAEub7zDnTTKiAzeZTlnahK5fbVRMVxipvWJe9zvI8dfwJPnXTAUs9fsT4o2D9IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bANff8PPXrZeNhL1D+2f9W6bIaaSjn35UY5g8xK3e+4=;
	b=a/oy3SHdi5QXeWgBdnTmFeZlXAImorwcf0o3DMJHmnmQfxQwDz5Zw3uetNg55QwXC++i
	 OQtVIwmsvj/++GninIh8ZFGde5m3NDGcmyzerlHUqmT2LiapIrHKpmi8GTLEyODtQJC7x
	 4rx9f9nSz+rrW5EFrMrxU8Z/DtPv22o59bRyl5aV/zgFBhURXD6PlN1xy5+Xm4Q5pdigr
	 5E5a5dKkgEeBE7LKCXYQwb6zCmAcGpzdd/+l2Pn5breyB0UiVDsPMrQqHDY/B5VDj5gQH
	 y0cgZm8f5VQqvuLE2dD6J4MqJpZGL7i1asDyqce8SVcSD6ifYlxa/bHUxLvW3aPSIcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4Ud0f3F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6EE5606A321;
	Sun,  6 Dec 2026 19:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4Ud0f3F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5471F00A07;
	Sun,  6 Dec 2026 19:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585850;
	bh=bANff8PPXrZeNhL1D+2f9W6bIaaSjn35UY5g8xK3e+4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B4Ud0f3FiS/LUNFQ40VaQMRfWw37PY/2NUsrZSkDZPq2p0w93tInOzcNelCj0MIIc
	 S8fhD+oWcIOnSWzVeXr/hZOYSWH8GnaLx6lihkTlRLyAKRy7ZEJL7DJp4YvSknBExT
	 GK+uexgysy1tSMbReKT6+LGbZI+qEe9a4za4gXBgzxuzqB5hAJuQe9BNLekJrHPueR
	 qFMYw9xnOIKuen2Wepmyl0GxQ30BiJ8SPH7IOlTXvJVVPowJB2eUB4KeXJ6AGtajP9
	 rSH8GuM9Vo9kD0cfLx9nH3ZlBKrs58PZAz/k9MSfd5xhl+5aKd2zuLqbO7lPOoHBCy
	 cPNEdaFFi3ZpA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v2 0/3] arm64: dts: qcom: Add Lenovo IdeaPad Slim 5x 14Q8X9
Date: Sun,  6 Dec 2026 13:37:22 -0600
Message-ID: <179658584176.2764422.8592952509675572925.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129-x1-ideapad-slim5x-v2-0-2afd9ddee194@oldschoolsolutions.biz>
References: <20261129-x1-ideapad-slim5x-v2-0-2afd9ddee194@oldschoolsolutions.biz>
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


On Sun, 29 Nov 2026 23:01:44 +0100, Jens Glathe wrote:
> Add device-tree support for the Lenovo IdeaPad Slim 5 14Q8X9
> (machine type 83HL) on Snapdragon X Plus X1P42100 (Purwa). In
> some regions the laptop is sold as "IdeaPad Slim 5x"; the "x"
> is Lenovo's Qualcomm suffix (i = Intel, a = AMD, x = Qualcomm).
> 
> Working:
> - keyboard and HID-over-I2C touchpad (several vendor ICs)
> - eDP (LCD PWM backlight and OLED)
> - HDMI
> - USB-C including DP altmode
> - USB-A
> - NVMe
> - microSD on PCIe3
> - WCN7850 Wi-Fi and Bluetooth
> - lid switch
> - Adreno GPU
> - speakers, headphone jack, internal DMICs, DP outs
> - battery / charging
> - camera (on usb_2)
> - fingerprint (on usb_1_ss2)
> 
> [...]

Applied, thanks!

[3/3] arm64: dts: qcom: Add Lenovo IdeaPad Slim 5x 14Q8X9
      commit: 3aacab7e565ecdd591d174b67a33e07d5da23ed5

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
