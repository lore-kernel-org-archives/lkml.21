Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004496;
	b=d2rVHmkrh5sBovinr+xyKtGpW28KQi+Ms7VTlmHPayusYoMqr4//k+9kZ4S2t3L5XAOY
	 qkltgEH2AhlQVeYWCZ3fpxUwlTARkDja9474INHA3NHjsclWqrtMphSx48Q0Xv43nv7ge
	 2nL2SXtxSNLewIAUjLQIdVGH+BZQy8oFsiCReRRCFjb30mleOflH8T7bU3ZPhlfT3LJWX
	 Dbs3l6v00uOuMVSjFI8vYS7ZGu+y4rv39sbeI6m//96CH2Xux6XUIa+Og72AryEskmJrj
	 GiVOeou4IFhH+3WqvIilqtwVhQqY7YvzQ56i3pUzcD4JNCWmiHfSWpUruIJOffP2y3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004496;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VOPoKxD96LyFAP/PJGvSLcDZKFT16yCCOVJ1dTFxaA8=;
	b=KZAJ2ka/YU94CUnzldC/n/eS/TOLCh1qdAmPCTyFE1AMuKM2cjctrVmaNnq2x9hVsxqV
	 27zuI9mIp13arhquKnzW6P2euMZoZotvNJsCtAFvj6prtMq3slTtGhOfctYDGW+D86zx0
	 Vgi8GIJKAlzMs081PILnwyw5kCOgarZbIiLO8d5mykhhvouUnV8YNmTBK5bKf1p9xsOKV
	 IPNroZKuAWXPAJWDSsBVBijQBgisEenUhh0OnLz0u9tmMDj/uaYeUSYwbM0090a9lpHi4
	 md+KhW3mt498U99YjY2JdaG2KyQmsrITxHC+GCekeglTxH0HlNvxQPjCJ92bC/ZAU3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=DaqGCgw5;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B67606A31D;
	Mon, 30 Nov 2026 02:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B67606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=DaqGCgw5
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 946FB42A36;
	Mon, 30 Nov 2026 13:08:07 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004487;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VOPoKxD96LyFAP/PJGvSLcDZKFT16yCCOVJ1dTFxaA8=;
	b=DaqGCgw5OOjnAlBgZUtqeY5feB1BOf0gerYBMKfw6kP/g91QjUtVXFjjVOXLDDlHRngWvs
	AcQub1/e2E8hENtp+YwP6C99aw5FEjp/yRAdtg3YXXjyvysdyCxemwqNhu1ZjXLZQw4PsY
	EiXftQv/7OAp/9pjRwtYXoqNWsFU5sIPpgipnV2WZD5bacuhxoK5K2VdavHcNF/NPpoJ8n
	/XevHQyyvGLbZ1oiTc97ZKywPLP7Z16XnoOMUU5fxGv++PR9LwXEleWYH1O9QJJR3IwH45
	izcjzlxndJHdDYDD8w1tNI8HiTquR8WFEfo5BGJt2sYmDd9ah8tvRpvhboK84Q==
X-GPT-Reason: This is a legitimate personal/technical communication.
	The content is a technical RFC patch for a kernel/firmware change
	(dt-bindings) which perfectly aligns with the sender's identity
	(alastair@d-silva.org) and the recipient's mailbox (alastair@d-silva.org).
	There are no phishing indicators, no suspicious links, no urgency/scare
	tactics, and the From domain matches the internal structure of
	the message.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [RFC PATCH 01/13] dt-bindings: sram: sunxi: Add A733 system-control compatible
Date: Mon, 30 Nov 2026 13:07:46 +1100
Message-ID: <20261130020758.3593663-2-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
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

Add the allwinner,sun60i-a733-system-control compatible string for the
Allwinner A733 system control block.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../bindings/sram/allwinner,sun4i-a10-system-control.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sram/allwinner,sun4i-a10-system-control.yaml b/Documentation/devicetree/bindings/sram/allwinner,sun4i-a10-system-control.yaml
index 6e6ab2168a2a..4d3445a87f14 100644
--- a/Documentation/devicetree/bindings/sram/allwinner,sun4i-a10-system-control.yaml
+++ b/Documentation/devicetree/bindings/sram/allwinner,sun4i-a10-system-control.yaml
@@ -37,6 +37,7 @@ properties:
           - allwinner,sun50i-a64-system-control
           - allwinner,sun50i-h5-system-control
           - allwinner,sun50i-h616-system-control
+          - allwinner,sun60i-a733-system-control
       - items:
           - enum:
               - allwinner,suniv-f1c100s-system-control
-- 
2.53.0

