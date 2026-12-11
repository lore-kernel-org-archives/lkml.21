Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009562;
	b=hQHo3DFrtgKWez1Fwu8cYHFvFY4ztk3R14ZTzDcQwdiEyJHtHo74jYPOUWZLhini1dBg
	 y4bdXz2JkeuRitNmoCvqfzAIkFKM5DtdWwduVtCFn/qBmaFn5Jr7yq1AARo/hT/hEwEcY
	 /dWmA+bzoagB+Vpe86YF+E+JUskl2UvU84khOEcLy4vNRbJpLf094MtF3QbLTsjdWVr6L
	 Rp6jUZt9GJj2GdBgqemXJmqFXxWtEGP9HQ4xuajGknCBu1XejOSr4t/N7yk2dD62Bmu3U
	 EgRYaTZECybN0wRKgSEQZJcibbtVxfcroJrqkBRJZr/2uRB3V/rBTWvsNlYsGGz+YPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009562;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3Ep7+nbcCioROLSuATvBWtgxaMYDeWMfnb7h63WfeHU=;
	b=kBbw5RVM4UhT6C9Vf1cVS4i/eBJn1sOJF1UYkh+4gsLFM18blB2hrLEpdNXy8JvQkXU8
	 nzFVylRC29y+Q5nzy8Wzr0y1ufvsOcjYC9Q4n335VYjvERBEfVAyph7IWg6ya786ZvbsL
	 q+su++/cJ+mrwgh8JNZJ8IVvqH7DVChS8UcVYpkZVO4zyG7tn4gQ2HEV2jPDX4SxxYo+F
	 hf9QjGF6fJqvP8tBgP2x9A9Ozt+mbTEKnM7eG5xgaL82nR8+aIQCffE8ryISzEE7eP7Ix
	 QYwukYQaT7lw1C4IisHDLmj3xWhwqHqdhUK2N2R0LjN+QsFZLPqWqyc4lHfTPH/Y/eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=ZkhjXtYD;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C20B606A690;
	Fri, 11 Dec 2026 17:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C20B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=ZkhjXtYD
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id BBBEB234CE;
	Fri, 11 Dec 2026 18:19:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009560;
	bh=3Ep7+nbcCioROLSuATvBWtgxaMYDeWMfnb7h63WfeHU=; h=From:To:Subject;
	b=ZkhjXtYDgB7Odq6gd9N5oH0VXrQZMkkD0QdvcILwcBWl2fK7+qytSyGFW94D73uLJ
	 pKl5rkyvHm3EmIFyVJB9fIEr+bprMMRcXOfO5JnuWJ7LLoMfMiA/w6W8sPJXJIRKGI
	 EROQSP9zG5MrbTY5OD/gkyB7UJCAwVDEvGJkNcfI4cztNOwc7bMHOrdnEtmb4c4RWb
	 nHJr/jhbOCY0QRzyJ65ZYIlEqr8LTdXvuAyIlFvYxt5+BrOuw7e13gxfAb2KhcKzha
	 WDgIsGvUjFdIzngR2LFWghccETGhujba72opx/FNeLM/pdKvEjDGCpwLx7bVYqyEFv
	 ymwRQemc+bvng==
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
Subject: [PATCH v1 5/8] arm64: dts: ti: k3-am62/am62p-verdin-ivy: Drop unused mux.h include
Date: Fri, 11 Dec 2026 18:17:40 +0100
Message-ID: <20261211171745.213077-6-francesco@dolcini.it>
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

None of the Ivy carrier files uses the MUX_IDLE_* constants from
dt-bindings/mux/mux.h.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi  | 1 -
 arch/arm64/boot/dts/ti/k3-am62p-verdin-ivy.dtsi | 1 -
 2 files changed, 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi b/arch/arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi
index 1995b69a63d5..93a7e87d4da8 100644
--- a/arch/arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi
@@ -8,7 +8,6 @@
  * https://www.toradex.com/products/carrier-board/ivy-carrier-board
  */
 
-#include <dt-bindings/mux/mux.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/net/ti-dp83867.h>
 
diff --git a/arch/arm64/boot/dts/ti/k3-am62p-verdin-ivy.dtsi b/arch/arm64/boot/dts/ti/k3-am62p-verdin-ivy.dtsi
index 04f13edcb166..3c7901189637 100644
--- a/arch/arm64/boot/dts/ti/k3-am62p-verdin-ivy.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62p-verdin-ivy.dtsi
@@ -8,7 +8,6 @@
  * https://www.toradex.com/products/carrier-board/ivy-carrier-board
  */
 
-#include <dt-bindings/mux/mux.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/net/ti-dp83867.h>
 
-- 
2.47.3

