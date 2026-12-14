Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247611;
	b=r5VPP58oZreURw8Qs9OMIs8SBk3ODk5v72CkoZA36v5n0DK1J58DSzU3MX8juzjvqSOU
	 02ieCZuY2yvLajfU/9NmFdLU50P2WnkvvsTspm+RgxHgvwD2rtUcXHlXXytZogI8vm6u5
	 qOaW0NbwuMkQiTGdZG5M8Z8sn/MeiL+mz/Awdlyy2AsF+zs9geGlRHoCmKaFONNh5/Fr7
	 3TIJeO3r3bSaFMSFKuonENUZn20VCfUzmPAsO2wMJmaoQqUWBisqsbLWIlzUePLapiUGr
	 UeeMETYmhPA/WUwuIm+B/37ac1hHkrs5KjWjajhinnq1P+oCoodTEdh4KyXuCTyBiJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247611;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=IxOVKIGn/o/WSo5+olfVUS1oHEm3JWd1Gs8UoHr0ngs=;
	b=CJ/TKgMJ0W2fiqy19ymjuEesiheoNo20NKm0TPessem9xeTJxYnuQbu6CVZP61+UGTTu
	 1RXZ/SKAjunEVjLqF1n4ElwmA+cWfTsPzL9RfRCb8mwnQWcnqvtsG2tgfk9TCCRmGzXg4
	 JumI924+35o36i6yPElyExJrBkesxsbt8yZ5hcb3PNXgINb8I3mDK8h/glAISaOGMRKFi
	 MCgqLdKhQJZ3h3U7n9+UPpXXBVDyWAcE0oINB//QS7gvQ7+c+pSwdLq/D/Irk5xd5LDwH
	 WrQdh6HLspexjKqFlm+KJ98px4Bo7Ab9kJomCdGtcOThE1Jm2dnO8wgy0DiirKYWdFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=dCj3ovKx;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3016D606A681;
	Mon, 14 Dec 2026 11:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3016D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=dCj3ovKx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797247608; x=1797506808;
	bh=IxOVKIGn/o/WSo5+olfVUS1oHEm3JWd1Gs8UoHr0ngs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=dCj3ovKxjGHLJrtT387nENA5Nj3hwR7mANiyw7rZWjiKXqpJBGmM/JlmKwlK2iVW2
	 UapF8VCzXu3ccjhvZiszedc2jB8i7hHLj2zRRGDNlm+k0pfdqtSIRlaNJAAu5seMSa
	 tdMRXLEKU10Wj+qhb2+kf7AX+Qe8JxSG7LQqhrb0SpRCSGUHWg+EwgjT6Lm4OYVEpI
	 gEFtMRHwzFBSRYK1emjvk3RZqocqPL6wp3ay5nhMtkPhq9xYVGpOcM1eThLnY8pBB7
	 KScJTET61+gxoCavLSFo00Onu2aOGFJpq1BATp4k1uq/yjJTZkF1/FlxD2iVGMqEDo
	 5qMCJfc5Zrh4g==
Date: Mon, 14 Dec 2026 11:26:43 +0000
To: bengris32@protonmail.ch
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <mbrugger@suse.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org
Subject: Re: [PATCH 5/5] arm64: dts: mediatek: mt6797: Switch to the new power domain binding
Message-ID: <xSF10JLXrXxVNk-xtdmeRgfdSOBJRAYFH2Dbld9OTeUpzCyoImTNX-SIZ_nrBFxBwWShPJOTuP_LXORrN2W9OF7im2ds471idO5EjIKfBy4=@protonmail.com>
In-Reply-To: <20261213-mt6797-power-domains-v1-5-2bb5854f6ed2@protonmail.ch>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch> <20261213-mt6797-power-domains-v1-5-2bb5854f6ed2@protonmail.ch>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: c81042f25cc911ef8b25b801b0275f889396d94d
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

On Sunday, December 13th, 2026 at 5:26 PM, Ben Grisdale via B4 Relay <devnu=
ll+bengris32.protonmail.ch@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
>=20
> Describe SCPSYS as a syscon with the SPM power controller as a child
> node, so that the power domains are handled by the new mtk-pm-domains
> driver. MM is the parent of the VDEC, VENC, ISP and MJC domains, as in
> the legacy driver, and MFG_ASYNC is the parent of MFG, which is in turn
> the parent of the four MFG cores.
>=20
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---

Tested-by: Roman Vivchar <rva333@protonmail.com> # Xiaomi Redmi Note 4 (MTK=
)

Best regards,
Roman
