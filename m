Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765897;
	b=CVo8KYjIlbAl1Ca9JZjvZWB4vTKublqd+GTtt/z5RoNiYZo3l6A6ZIfbBSZAYcOx80Eb
	 XJMdobEGlIjYKRb6aOlIMQUK1F17FproqrErfQuGS5RQJkOFJEdz05XaooZjq79+Qund4
	 RE0YbSRCyJCwmh4XBmiYicdy7nKgETuAw/y5tfhphRBB4+gcKnxZgcgPViNEAG6nU4O1g
	 kS00rr5tYtYfwx+Q9Nt8pjSn/hbgrtSqlryoiZ69NCrM6F7xNErDj0AzzJFVXFnV8b6pf
	 EqOQVLAdaxLSXJoPUMvrve6bYXqK4P1Hg1vxAHqt6yvPRYnlZc77DvZ9lZEcx+mtASw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765897;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yngg83nRb/iQ34sx3qPR2L0Fs2OlZN+I8d+nZFTNHRU=;
	b=kzUN8e5YOlvnDDelx7IRzlZKg3Icr1B1jbfUYiXASXaZZYzhinaAjM43YueJEvxDPSae
	 9KbirsYqgrzcXPxTCRFZ7zxfTmdDb/9YpbvMHKjGyzLl9zmY3S5Z3oh7N2eJzHLCG+DaC
	 PWjRJBqtt8ivpd0gNcrVMN9G1KH65Yuk7nf2ZDEBODrQ4TTY7tcBfn24UHmJ7BqGtRfVg
	 xHyD7D9upGXITsuUYwAmPSinZ3wZp+TZXTAintyxm6wIKgP2/UVOE5XnbLoDxQhi+LNEA
	 gGimr3sulTC5V80N79rqIx8lzgGYfrTiRfHpD05/rMGPaATdvoxYCX1HBHD0OC8FrpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=GKsuPcp8;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9552D606A697;
	Tue,  8 Dec 2026 21:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9552D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=GKsuPcp8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=yngg83nRb/iQ34sx3qPR2L0Fs2OlZN+I8d+nZFTNHRU=; b=GKsuPcp8nZiCH6eM0KNYdzqv+v
	rGiURAkxXvW0If3kbBMPuUdH2RljecKEXJIf1gHwtNkee3dXunmwM57aadm6aMfjFIYw5q+2NlaiX
	r8isablukAX1aQu+dkb5lbMaVuEhrZGcbIOwuI5Qjg0I41KQFNXUrhPzcBCwVDysVSpl2cWJszGLd
	nI8hZKxRq51nDcovnKt78SeIOh02m5Uz71up4NPUzdWUp2Pd65fwcDPEEKx48iR8zBMD2wFMStdPJ
	KAEWcppYsKdZ9d1pkCeLup2dO6VLY9RiHKqJaEikrlmwNUJNGMB6PM3mJuAL5+wQRLe+Ho/K+3k7x
	m8TXclig==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ricardo Pardini <ricardo@pardini.net>
Cc: Heiko Stuebner <heiko@sntech.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Zhangqun Ming <north_sea@qq.com>
Subject: Re: [PATCH v3 0/2] arm64: dts: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit
Date: Tue,  8 Dec 2026 22:37:59 +0100
Message-ID: <179676587329.2470885.15699957467255258804.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205-rk3576-recomputer-devkit-v3-0-eafd1788c36c@pardini.net>
References: <20261205-rk3576-recomputer-devkit-v3-0-eafd1788c36c@pardini.net>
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


On Sat, 05 Dec 2026 18:44:39 +0100, Ricardo Pardini wrote:
> The Seeed Studio reComputer RK3576 Dev Kit is a single board computer
> built around the Rockchip RK3576.
> 
> The DT follows Seeed's public schematic [1].
> 
> The USB-C CC controller is an Awinic AW35615, a FUSB302-compatible part,
> described as fcs,fusb302 (as in the vendor DT). The port is source only.
> The USB-C port uses the same graph as the RK3576 EVB1: usbdp_phy with
> mode-switch/orientation-switch, DP0 on VP1. DP alt mode was tested with
> an Apple USB-C to HDMI adapter in both orientations, including hot
> flips, with USB 3.0 on the adapter at the same time, and together with
> HDMI. That needs Sebastian's pending dwc3 glue [2], usbdp part3 [3] and
> dw-dp [4] series.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: arm: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit
      commit: c23ef4026e1d2b27fd275d7d3469cac1d1039df6
[2/2] arm64: dts: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit
      commit: 3130811628a9e030116ea98c9802da48f3a0ba19

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
