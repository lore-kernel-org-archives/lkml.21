Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009560;
	b=fvWx/4w+vgOBMepbD3M9U87uqrXqI/5cZscLNyjD+pIdmRZOgkXm5qTr/yOQyrXUCWpS
	 N2yq/F8/o9Bcuq6Bz4XEwlhvgfW3ZAOoZnEPqu/n9Gzk4w3hyYM0KbVQiYGCmSmWNI3lg
	 qzBHnM9a9aE2a+KSdCu/c556Rsah2qQQ51IMQ2GHso7HxreVSeR9CzHLgtcwR2DKl4fw1
	 HupEudwaSlEI6gPx/OeHwP0mhxV7JAzxChJ56d7c3B2aNPh/T2oMU7UFOpnl5RTkjQymm
	 ZhVoFQ/IbT9jED3kCMuaEzeyWhgYz4CqifHJEE/gO2gSX2NdtmguxC22h5jnMAKO8qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009560;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KwrcD1EYDQnFYrdGiINX0sMLXTUy1fib0L5AaWNi+s8=;
	b=QPYjeSOYjtfpmQNXUWl/6ZsWQ/bHoLolbJ1u9JOpgqqLvAxrfFtWANtJzQJx7qrxglSt
	 p+epK+KVfltzMGOifSG2T3qD94y40BivPUdTGzIQyY8cHq+6qUaYXmEirzYqu3FS4gHWt
	 99WCySr3pkbp+TyrHH8Qe5rnoiio4iapPreKYN+abOEbp+sG6u9GCc9yV9cptJBX5BHo8
	 JklJJKWyk5MM3OE1SDX9s/MG03F0VDWbGu8kih+onRDGfx7NMVV8VRwzxufBz7DZ5/TaY
	 wFMVewfTDUs1iKO/C35nFWKG2HmWREhOaWvQJ4anAEW8tEfDylH4hpiRQl/2VMr82kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=tGkguOpt;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D358A606A327;
	Fri, 11 Dec 2026 17:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D358A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=tGkguOpt
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 45E50234BB;
	Fri, 11 Dec 2026 18:19:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009556;
	bh=KwrcD1EYDQnFYrdGiINX0sMLXTUy1fib0L5AaWNi+s8=; h=From:To:Subject;
	b=tGkguOptUHI8ZiF7etF40qNWp9kH1AKCmIOLtnZu5ByS5PR4xv5oaTpARn3fhkf0c
	 S2Q0Q/Qv36AnvcDHsOC07pi9gmaeKQcq1Ehr2v6FctuCpbyH7SU29HG4CIjFsK4+Pn
	 L1/Flj2Lnz7GGGhmMW2y7YvqtyG9KT9+wmkgnqWMgRrYMC6CpG9C7/c7ljK1LBbLtd
	 Guyj6jSrq8Mhz9bYocO/hWUEz4PGgnjQG11c0zJy6lF4CtApAYTuehgFol4BYPD8TD
	 xLpKc25Q3ZJW5jDtdzjpLNpvL1ObQx/r1zv07OOSPaonF2y8GjmvTI+/Vb+Xn7o/Cu
	 Oe/tLltgecAXA==
From: Francesco Dolcini <francesco@dolcini.it>
To: Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 0/8] arm64: dts: k3-am62*-verdin: Assorted collections of small fixes
Date: Fri, 11 Dec 2026 18:17:35 +0100
Message-ID: <20261211171745.213077-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Assorted collections of small fixes and cleanup for Toradex Verdin TI
AM62/AM62P based boards.

Francesco Dolcini (8):
  arm64: dts: ti: k3-am62-verdin-ivy: Use the TI pinmux format for the
    LED pins
  arm64: dts: ti: k3-am62-verdin: Fix carrier board pin comments
  arm64: dts: ti: k3-am62p-verdin: Fix pin comments
  arm64: dts: ti: k3-am62p-verdin: Fix pin group name typos
  arm64: dts: ti: k3-am62/am62p-verdin-ivy: Drop unused mux.h include
  arm64: dts: ti: k3-am62-verdin: Fix pin group node names
  arm64: dts: ti: k3-am62-verdin: Add SODIMM_202 gpio-line-name
  arm64: dts: ti: k3-am62p-verdin: Add SODIMM_202 gpio-line-name

 .../arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi | 20 +++++++++----------
 .../boot/dts/ti/k3-am62-verdin-zinnia.dtsi    | 12 +++++------
 arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi    |  6 +++---
 .../boot/dts/ti/k3-am62p-verdin-ivy.dtsi      |  1 -
 .../boot/dts/ti/k3-am62p-verdin-zinnia.dtsi   |  2 +-
 arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi   | 10 +++++-----
 6 files changed, 25 insertions(+), 26 deletions(-)

-- 
2.47.3

