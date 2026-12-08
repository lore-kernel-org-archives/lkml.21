Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744808;
	b=iGXGhUC9dEc/Igsqo7nIOvzMhbiXsSavq532u+uMZxEyZk0QP1bcwNaQMND4kyGiyMP0
	 tORnD3JUAzQfTgn27Ruvk+M6SD8jOWBm/1lXkbMGflWp/N3JKgDA21PegE5afW+4KPTIJ
	 bKJww/gA2/+bNMCzqx48ZLRz2Td9r5qIOZfrf6JextClI4KZ2GmmY4Q4YyzPuf5sL0Hlb
	 f9Eu07CQY22AIGqP3TwqOKxkLYk2Pq1Kz2Fx00kSc8V7ProQUG/oVrNNHMPApaI+gy4H8
	 esFQqgAhnCqO+FjnrPYYB6dqEj1ifL2oa/5tAxzt0MdCQPjTXBrqda/1ovml+ILPUCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744808;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zQdcohSMKljpeUkeGPSYklSMB7CXpOp5Esg5ackcKC8=;
	b=hUvnWoPsJzXvGM3R3vmHr1g4q19JPTUr/wSWd52wlO9QWAIRGoVFPeA7Ig7Df0AZ9rlz
	 JxzIGfeSTOBdxEk//f0zBopQHoEHtYSI0+16LARih+rqSjI+asiTU12rifcVz11Loxbp9
	 Yq+lYCOaFRPY+1mI3EaG0Ho7qVVr9xmKP4RmfjngLDgtMlGkqrJyglrMFlf+WTDyANplT
	 H3ptgXZ9N+xuABqTkhUCVK3aGoQd3p7ycfDw7apsZkG2AnGz45z4D8JUiQvIIweFravbs
	 /8u8k6EbViNE3oQdRxsgvbiY5byIR287v2FxRajdKBr7lqNAJJ1hpaGMidFiMbX2Xmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIMEPNl7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FAB606A336;
	Tue,  8 Dec 2026 15:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIMEPNl7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744808;
	b=t87vTigT6cUlF6TRCyimbSlskuo4h1Wm03//oiE8UjOYwg2UpbHah/5PtzMR/GNFY7jN
	 Ok8Y8vdD4KBHNG2OsMWnm0XBlNtP/TgKK+6qUhr+6+mRiq02yslSHoxmvqPo943MedxaZ
	 Xuvp4OFa2P8T5SQ+FDc9xhDjxL/xjHoNSyfLeGsaXauFVVLni1qh/NqrLR58fHOTfIhx3
	 KkqqdtEIILL3/jhvh0+bwUDr5EDiGQG3NbsHj8IWbRWwZWcliVNoqrsG2wYPGsUNna+yf
	 I1NiROA/qLK7w/d5fZQ1ev/p/c0TUJYDX90lb2tJKMEODJY9usMBoxfv1RVa+MIt4Fg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744808;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zQdcohSMKljpeUkeGPSYklSMB7CXpOp5Esg5ackcKC8=;
	b=q/ZVLZlrKAh5yaVzUd5iEhKZV9IjHhbNeAB+MMh0QqSvwRXMpPIX/Bqq8j1n1DIEZyHp
	 Cy+lvIpN5sC6PS2/pOdrUB5x2LXIuQ/aK7Z89Zi4uP3QgnsHnqIu8zWEBdCmcnNVzRuYf
	 U52WUcfK34rI9gzUBZl1a93bztdSo+DduU5jzfiM47B+ASAJzCGFqlCajbm03sysl04i0
	 DQ46+ZIncgUQKyZPdF0awIl2vbD4Q5EFJ7ilounigpXPuChtznKyN6irnaEBzffpsqCL+
	 RFOXGhwXzz34tqkF3L9UzoP6MpukaZkVwPmH/OA9tEI/DGJ/NOgp460i3zY4DUSLZDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7710E1F00A06;
	Tue,  8 Dec 2026 15:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744808;
	bh=zQdcohSMKljpeUkeGPSYklSMB7CXpOp5Esg5ackcKC8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PIMEPNl7vn4nBQXOgvNJKRpftgTUQDjyit9FUjyBUI7ziB6xlVPv+L4liYO1epG/r
	 EwARfA4hlJSHb/J5vsO3R48EaacuEGNAK238PQo8NigdFAk9TMmVkYx/luZmgomC2r
	 CNJhBDnsrU+C51+ujueleLH8RmMVktjk42ByK38eUuHqMbS4RwVGNgR72fWrcgIv0c
	 aJuNCR9oWalHE3KaO8ez1mm0Cts+w7jt1Ir7QP/YmYGo+MPXIuvph8l692+UR8jr7h
	 cvl0QnH5hpBjkEvQfdKWe2T451SMhVZiZdMCt6eviCJERWy3EkjsOwqW8IyWDTutlt
	 0ZTg0V+shujbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 09EA2513DD;
	Tue,  8 Dec 2026 15:46:47 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Tue, 08 Dec 2026 16:46:17 +0100
Subject: [PATCH v4 2/3] dt-bindings: arm: rockchip: Add Mekotronics
 R58X-Pro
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
Message-Id: <20261208-rk3588-mekotronics-r58x-pro-v4-2-47ef3654f8be@pardini.net>
References: <20261208-rk3588-mekotronics-r58x-pro-v4-0-47ef3654f8be@pardini.net>
In-Reply-To: <20261208-rk3588-mekotronics-r58x-pro-v4-0-47ef3654f8be@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=977; i=ricardo@pardini.net;
 h=from:subject:message-id;
 bh=27EU4ho1M8OpFIJD+vnrnUcssGqmQA6cyWAPdWaLPac=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrGCZlq07+E0qAbr2arXWWe65SbQUdn4wavMVY2
 h55LEV8hHKJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxgmZQAKCRA7Xj/jnsft
 6afKB/4kIv39TCo6lw+6LxM8vk/m/GyH1uruMcyhLly7u6+lPqhxqhH77K41uU1wNdmp0b0/n0p
 iXTA3hMvL/ovjvlU+Dd//iDFPny4qEbKYxKvd9hmS+GuwTprrwOn6MR/JiP0JIKPTY9+cmGSgaj
 enE9+QnG2A1jweOUubf9XGDQlheWWyrIZsQL7i3JUN0vlyo1nc1mHw2wIeMYN76hRc4UjSA6M7t
 JhHVVbUudP/60hZAC86ovbvCW7e4J+8yinCQQEBgRQKeoP8RJiSvMF6P7ReJruRCQOmnRDDjVla
 k+xVVh7g0U/BZuCmIqkmHkuD4DzWmPYmZEFyhIWnw5TihhZX
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
Reply-To: ricardo@pardini.net
Content-Transfer-Encoding: 7bit

From: Ricardo Pardini <ricardo@pardini.net>

Add the compatible for the Mekotronics R58X-Pro, an industrial mini PC
based on the Rockchip RK3588 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b163cf..e8817cebdba9 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -864,6 +864,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Mekotronics R58X-Pro
+        items:
+          - const: mekotronics,r58x-pro
+          - const: rockchip,rk3588
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi

-- 
2.47.3


