Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236207;
	b=ATxWIbMDb1boOFGOqY5O+Nr/4DqQF1KsGxBWklnNRnkI/qGn/7TE9n7bePFPyHh0+hZ9
	 QF2x7YBcQ3o556gQ60Vb3fWA053r2su03Cqqg9YTQxAHzkFgLZBEJGIcOCxoofI+mkkcm
	 o1q175Zmn/woesBhN69NFzPqtWj+EE3b2k3U7IqelJDdqoutW4FjsNiJa/6yasMS3TXkP
	 FsDV833RmI9h0ThVLoxSdsA0yxsoI3+0KS0mdkkaPIrEX6oMcYFrsNtcenGbLllLc7Vrs
	 wVwpXBUsjlayhNxb0OJXffIfXTpwX6eJw0sbFHuefONvNg0SRfI/K22yQJsa9oi4obA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236207;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=t6Ly4Jw6jyBA/LT7nfRj171DYeSiBHdlaDs4RVGXYnE=;
	b=o1bJzI7VON3VztB23IzO7LoBxapkxGR360xHLzy05ktcNutCVCR5f42Q7MX6btYI86HR
	 +NG986PScguLTQ2uSx23UW+PyoHBld9pRVf25fbnaR5sHTn/y/9t78QXwARvRqdkefAE0
	 qKaT9qDXowJ1AgPXJRJ7GZrvgpMHKQ7l7LYyo1Cjoj7zHCd4CeQc8jZLZSTffF16FFcph
	 ouZvZd07ffqwGD4d+dkR7H0zVbAG/bLr/XLLChH2EU7Aa8Ct0/2/QGrIwZ7WG6a2dzFBe
	 vW0lEOjv6SauiRAPKf9gLngdEC+KcMlTHVRMwnmrQC91zQHGZm2xdXYmk+hgNYqWF1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.ch;
	spf=pass smtp.mailfrom=protonmail.ch;
	dkim=pass header.d=protonmail.ch header.i=@protonmail.ch header.a=rsa-sha256 header.s=protonmail3 header.b=KJam2sQz;
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4DD606A69F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B4DD606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.ch header.i=@protonmail.ch header.a=rsa-sha256 header.s=protonmail3 header.b=KJam2sQz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.ch;
	s=protonmail3; t=1796236204; x=1796495404;
	bh=t6Ly4Jw6jyBA/LT7nfRj171DYeSiBHdlaDs4RVGXYnE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=KJam2sQz58xEzjq/YTdyPoguCkFW+hA1cS7GQX05X8yuwzPTVahrZSc7MbCARW2L4
	 Uz34eSbXuu6LKBeSjmQphN3jXFr+9FRZHDirOVedopaRQ2uc0E4If0PmDo+eSMSZ+I
	 ZICw3e1SuhqG45hsZDUdL1+Yg8tt2+W1MCLfc/Q/5Pru1pcJ34HgIRd89RixHMvXN0
	 ZdEVO77KrLZ8o0M0i/YD9xvYS4mt91O1KfOPcMV8O/fGaw34NfoHfyRoOQv0L2NK4t
	 rJPWe5dNSdz3nQDz6RHH2m6QzZ5PkHZwZEDjDWxfkCWy+XI4tA3BFC/cOe5ioMavSP
	 v1NGHwUxjm6Cw==
Date: Wed, 02 Dec 2026 18:29:59 +0000
To: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
From: Ben Grisdale <bengris32@protonmail.ch>
Cc: rva333@protonmail.com, Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/3] memory: mtk-smi: mt6797 support
Message-ID: <20261202182953.6ba6f5dc@ben-desktop>
In-Reply-To: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
Feedback-ID: 27291966:user:proton
X-Pm-Message-ID: 1b05377435ca2de1f404a0dd1303ec170cd02e00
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
Content-Transfer-Encoding: quoted-printable

On Wed, 02 Dec 2026 20:11:45 +0200
"Roman Vivchar via B4 Relay" <devnull+rva333.protonmail.com@kernel.org> wro=
te:

> This series adds mt6797 SMI common and SMI LARB support. SMI common
> requires both dt-bindings and driver changes, while SMI LARB only needs
> a dt-bindings update as it falls back to mt8167.
>=20
> The support was tested on Xiaomi Redmi Note 4 (MTK) with out-of-tree
> DRM support.
>=20
> Based on Krzysztof's for-next tree.
>=20
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Whole series,

Reviewed-by: Ben Grisdale <bengris32@protonmail.ch>

Best regards,
Ben Grisdale

