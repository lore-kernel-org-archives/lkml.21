Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009564;
	b=YrA0nyKhvvsdqjZMWNtJXrVIRqAhv+sgPtTO6SSUQd1EzR07a/bG3zPFLnyn2bYCwRVF
	 qYF46hw7uwYYClEdAVzETOw5hvkic9jSIt2d9pnN6vzxlfKwSbwov+8zYXibQbrOSbEkT
	 ii9ylUG7/lQqUM5MN4TMOCB2ZrPFzSgznZ2yN4qNxEgodZ4OKcE85uM0JKGqpP7L0pjk6
	 w+Swq9/Isc15RTRLo3jUshglvbQ/hxpN3Sgh4xDvEnPpYTVHZLBmJWZcz9HXMkH02QwmV
	 SKDHI/QU8fzp3uvE8ZByyT9JofkTGEDblxpgvOJU3ByrS4TDlsRIrH3SvSRvgWEY7UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009564;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SMzguQ+fo6cTy6Yv3khhft29+3Y5rryBlXhatTWZ52I=;
	b=CdZ3TK9ruOfbJUPquGDhRZMkUAP6pS/oK62NgkQDijfLZXP+7uWd+LiY9dyvcxfxACDS
	 EZdUpFLX363k0MDZbdA18wjU7xcXh2ZI3pDdSW8e9gtYoWraXIDL+ZCxu0r0iyvEYaiHq
	 wURapq0Dp1P1sK/1FJZmH9bC77/Qn+xgYXnw492yPgfvCvDbCOP199IG58Ecw/Z+o0XtL
	 NR8eP51HLH8U7VtHcHM3/G4MztdUysD9VJNtJgT7dxn6mvx5+UTMwP0nsOVsazDKKWnxU
	 GSmSyK5+JSpwyXW/KXhk/2Y6TGQQUUo/ShIcyhLvGzVjKv8O9o+jihBJ7brIk7FCS0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=Y9Rfa7mE;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E25606A32F;
	Fri, 11 Dec 2026 17:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E25606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=Y9Rfa7mE
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 0D999234D4;
	Fri, 11 Dec 2026 18:19:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009562;
	bh=SMzguQ+fo6cTy6Yv3khhft29+3Y5rryBlXhatTWZ52I=; h=From:To:Subject;
	b=Y9Rfa7mE9V9k7PoXxox/eil7G/nOBk777qrzK0VvGRjowkvSqs5VhTIfnMKJYbEUC
	 2WDS9T3iDonwRgvOyavXIYy6JVswaHQsH4an3GtlF5D3X7lHF+OkctGzDpTY47NTzL
	 lKCLuQGYMIwONocYNpmO/ElS+QaeK/J4R0tWuZ3L/2oTUNpy1rHjmwQaiitNJ7/OG2
	 tXOQFyA8dBNjcDNgdxYdXfI+FZYx/bI4fhyw0y42OrA1VjjCmDnSVOMfpno5AUB/oW
	 cdwjZBFlwlVtICTQbtU4wG/Paz8BINxK+gkR7N+cv6NHgLmyFtk/1NcrF+V+2FEcQi
	 m7Rjebio3NtEw==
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
Subject: [PATCH v1 8/8] arm64: dts: ti: k3-am62p-verdin: Add SODIMM_202 gpio-line-name
Date: Fri, 11 Dec 2026 18:17:43 +0100
Message-ID: <20261211171745.213077-9-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211171745.213077-1-francesco@dolcini.it>
References: <20261211171745.213077-1-francesco@dolcini.it>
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

Add SODIMM_202 gpio-line-name (Verdin SPI_1_CS), the name the Verdin
iMX8M Plus and iMX95 already use for it.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi b/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
index 10e1227ff873..9a22e47394f9 100644
--- a/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
@@ -914,7 +914,7 @@ &main_gpio0 {
 		"SODIMM_58",
 		"SODIMM_60",
 		"SODIMM_62",
-		"",
+		"SODIMM_202",
 		"",
 		"",
 		"", /* 10 */
-- 
2.47.3

