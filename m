Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995653;
	b=Yf0zxgUOcwJM/jEknMMdAXE7c/uyYPQ4MOfucpSekH2DoJWOFHPv/j506pXsSKEJlwOn
	 dBFM9/SA5Sy4A+8LaUHhdVNR6LpSieUcNHCnm+qF06FJKkfzjejeKGvz+ZH+ZDPHgUw9v
	 uiqYEUTyyGAuyAJhkeG+cwcPaXJeo+TDW+oYrGiC3Hnpnn7lNkntXhvQ9ylEfjpMWH9CR
	 vXw+oE1iXCPMoV0maLWuMTCL4uiZ2mmc5wHSWYNtyIjXuxgMqZ4CRsAbvaOcW8UmRY5ga
	 sA5HTuCe5Ib1OMVxlwKKTOhuGMYdhF95Kt63/OpwswPJ6zNKJZQqkvTo4jyE2dInvmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=;
	b=Ds8ZwKDIKbi4N6XxPZ/looLD0z8p/CPJgJRmXx/MMXqjw4rn43yyjDVcAv1mlMe16xTK
	 b8Eoj0+EPnuGeKrxe7IVJzQqbES6CZ05rKTRawg7VLdpkHNJAHfZzjbeVo9z9+eL+oVX3
	 594tA4yQFDpHDfwt6pOA9vt1dnigxcyawT70Q2HFInin2x8Y72szZADzEW9X9I6sruVVC
	 uU4139Mr+qsBZo333/PXqZTkgq8GGKAsdpb1Em7uLCb87a1dSOwtGpv4ApaklqwY1jLI6
	 hav7/Z00rQa6cKoBjqVjnem394ecrVDx3ZQt6ikFM+jyvkEOhvdcG3cy9OdMXg4/5wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8P+cO44;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CE9606A686
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14CE9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8P+cO44
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1897021easo787472a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796995652; x=1797600452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=;
        b=d8P+cO4428VMYLCnraEb0/iFDcznAjWTFp0xzQz5/Mk844csGxC36vN6TDUdr2sicg
         GCIViIB96W0mj6fFMLnpLeUgLQC/hMKsvdqrYc0P/8U62envoFq/v8ZzyrINZIVLdcBZ
         hZpVJcmgal/xlyaQl4P9ySLURsBkavv1gf+w8f6O1n+r/3+GFMXe3GZzvNgcmN0inJ9S
         /0PGojX+/Yq/QpC4GL/uqJjHWHmfk8z4PDuh5CH5BJZ4dxrLmGaOkJwi3nz1ao3TgSlJ
         2AY8BAiqWcfP2WZxPm5NbnJQE/SgKjBo1EwD9P6CuWBcESEoS+iemkRMxqCa5v+35kDv
         OGcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995652; x=1797600452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=;
        b=CEw/rpWfyymM0F/rHxQipiLMakA0lBJ4NMkC2iW5GZVp/HU3PXS3hlPH1EoGL1bGnz
         jzZx+d23XzCVtsxwGwLX5xc1X+WbsaqMaZ3zSBctuxb1x1LC30QwBJzMQF+kdOMBXbMH
         YDbyBj5/qFL01Mw1HOyP+PNiurzmq6aD416ycRDfeiv0U8mx9ULoB+akR9viPbg+euAb
         cRSmUWeUefpzXG0dqK0e7QAYUaTNgJWElibJw12fmjWWNp7lvamjki4OkPDaVkJXYdJ2
         SibLZscpiyJxPAyAo7+iAXJwA8QeyK69RLIHDlHGOKsDbvuA2vptTjgH35WgsTBwuSWr
         heaA==
X-Forwarded-Encrypted: i=1; AL+hErHdgsh4uUFa8HsquEJS5Jc3GY1Y5IKFcm21gCTexuWCJiGj+UImfOHC1PmIxXo3wKRVSaCt5w0GwlID+vQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE10E34TMvMTIx7HGXt0wFh44z6DlX8a5yumJra45TAOQsqJKB/
	hZZL3IntQujbrDAUV4ESl6HoK/MACqh9QqrysV93UUgaAfxMpURkScwE
X-Gm-Gg: AZFdTZcDQAyqVGPqhr2Qnlynj44Zoec5XLaQO99et/Ze8lFRqFTEAN/rZn+mWFRhULE
	/soOAh5fqghLRXP0fu7UjVMUfKZ5fYEKLzQPn2jfFgP2HmHnnixr51k3Xd/+PDyY/mxLRodYzqm
	AKPpR7XeihlmOw133bPjWPVqodW+RTBQJW2Ewy+0FMZHgClv+A44ImoxiXZPCR6kXIBIBSLCQGR
	7PSI7IwQkvU2QU2fDMseptyYh9mKpRf7lCZqat5pxoxuwfcNRl7fwIghoRxXmF4jzH11KdfRl2V
	YO1cA19YhboqMB9O8tiPJQ7+jXZNExhek+l9ME2SsJHjkK5hZMZ4Aqg+8VjPNu9NeFkxAQ30n/c
	536WS0ra19XiMvSIwbGm04IV8gtij+E02rvsthXftCBkHTuVjTf7gy4S4oZpdKC/nVZg8O6G2Us
	irpx5lUw4GyFM6dfL7vyuc2taDybVy797VtMWuvb9eSlhwYsDMHWUrinhsbFwzcpwyj/bibOR2u
	5Ykc93/O/j7UYngv39qbBcOHXQ/el+1r9gERy3U9rKSj7qWvzB0XGgooeD0j8q+m2q0QyauCqtg
	b/mqi2Qt+psDD0BkYt4hu9w2uoAP1DWrfmu1MiAH2kcvG8Iro2rVO2tyWJNSGqcpFlgTqVflfmt
	5jwLHtOmzL2lvtMTPQbxMkk5sfRTp
X-Received: by 2002:a17:90b:1847:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8ba6dafb6mr2099208a91.19.1796995652275;
        Fri, 11 Dec 2026 05:27:32 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm3921910a91.1.2026.12.11.05.27.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:27:31 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/6] arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
Date: Fri, 11 Dec 2026 18:57:13 +0530
Message-ID: <20261211132721.18564-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <8575a24ab8b06dcbea69d0920c476eb28b0b4898.camel@collabora.com>
References: <8575a24ab8b06dcbea69d0920c476eb28b0b4898.camel@collabora.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hello Mr. Eyraud,

On Fri, 2026-12-11 at 13:56 +0100, Louis-Alexis Eyraud wrote:
> But since you've sent yours first, I took into account in v4 [1], that
> I've sent finally today, some of your mt8189.dtsi changes, so it would
> also simplify your series on top on my series and only have to deal
> with adding your board devicetree.

Thanks a lot, that makes it much simpler.
 I will now rebase my change on your v4 and drop the SPI and watchdog label patches from my series, so the v2 will only
have the Tarkin binding, the board dts and the hw prober changes.

> Out of curiosity, what is missing for PCIe so you've could not enabled
> it on your board?

I left it out because, I saw the whole SoC freeze when the PCIe controller was
built in and probed at boot, with both T-PHY v2 and v3. Later, when the controller was built as a
module and it loaded after boot, it worked fine and the Wi-Fi came up.
So it may not be a real problem, tarkin has a MT7925 on PCIe, So I will try it
on top of your v4 and report back, same for USB with your usb series. Thanks!

Thanks again,
Aryan
