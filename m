Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744876;
	b=iENW10rOJUIEdVgn7cL7Lg3zSJiPF41kYdN9fM6gOypBr6oSuqsJZH8iIGmMpsE297Yr
	 Z77EEh6dzqkh2zAFS8/93wDBwRbBJnClJp4wwBEvQJ66LKsNVKFtOnkHPAYiTr/Xi88a1
	 /Fv4PUJQMR6L30ZjkLr06uQnSvI7xdv/S9637NMI/Lix7+Yk8lBkhj0bZfNkAVRfKznYM
	 ylOBMQZ4DFkLIZaqxty6y0pvHuayUJN6T7OeZh7SGtmvOvauh+COvT8E8eqGKV7ZLkH6h
	 EgmUtY5uZa5eOAkLtAFUsl0z5zbGk7mgxoXPb7SI6nu6I4+A1U3Ycep59w/Nh26dOPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744876;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VKQSA/CTuGRgV/AmAeeNmPlxpsG/SuYTtTEMkkTMq2o=;
	b=JyKuKsS+tPUpIXzlM+Km02ZoBoSC3JPsy/YnkU5viSyPs/2QrfjQ1zqV28g1g8VkTGMH
	 elcExyGw2H8B6myvPKuGxP/uewbZnQz+yLEVAeCROSRqyhRPr6TLD+qHMi9bkhGUXgesh
	 iDqHSGu5KF00gL66e8DeJ2Lsl//xOBDsN5esat4zruiRcvKVem29cGJTS0Ypbj+TZ31bN
	 c5J7uKstI+MxdloKXXcZ1t8zTsXMbJk5YBeTMsxcGYi2f31eZmS4dzmvcFNsL11Sa5gyA
	 9W4dc8sAmhZIz1lWF7pIcfWcdxZ9mzfHmKyihiC6rZz8yB2cs2nJAq+Qko8VAgipbcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaTUWNRE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27762606A31D;
	Tue,  8 Dec 2026 15:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaTUWNRE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744876;
	b=uDtpkb45UxZurfwiVJNte2izcY91zYXIKpP5kldManeI6UtkhpxdVPyX4vVrCBA+F1y9
	 7Pf0ph/i+ngdkLsP6iLTdY1uHK1X6mpJpuFYnbQDZSMy7W1nbhMjXRO57fF0OkL29X6Yb
	 UjMUtIAtUno0CIeTxHzh+MT2eAgcrfve46fXGn6A0Op1x2zi2pJvI05+4ZjXZOpWcOnzg
	 /Xo/+rXENXEPe8j7UJERa/3LrfNhjpryVo7J5ZqnXe27Acwu4zgtH/fARfYorKj0OF7QJ
	 eh6Xtskb1VlqmQ64QnVeYRPZbBIB+Zvw7nGkj7N6n2T+7NeMOQS0DqnzYNT19BVcRrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VKQSA/CTuGRgV/AmAeeNmPlxpsG/SuYTtTEMkkTMq2o=;
	b=rtmplx95hUW1i4uRvKGl1QtY2OHEBWeVNehlsKoIXDja8Xq8vU9jXulKsZA4FE/ZvEEq
	 5Jguied7wrw9PJW5YvC/nCWInzQW+b2j1xBuoCz7hivBXEJND3KenscSeObffVcWtCliA
	 90haVhWDFqBBdfKztzGiFBIQguOEeC71Y2lwNAWTno/t4afmEOH+U4bo4x1buVOUMC+jY
	 3pxlKTD/aHZ8iLrpJvKPX2wpYyuUJkE4kCJ1i7ax/TW/5FdNcbeI5wsTrkYgZadaUKR1O
	 9wmR/S3D0OEzY3RUwOP00z8zWT0Cx92Yg12LS+0hFgecKUjtatT/dxErtKtdInhpUKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6FE9E1F00936;
	Tue,  8 Dec 2026 15:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744876;
	bh=VKQSA/CTuGRgV/AmAeeNmPlxpsG/SuYTtTEMkkTMq2o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YaTUWNREJ6SPWdCIaiOpHN4nDvIHpWP9jcTYAZpQRedmZMFqc9tCLPLhEpUpjan2I
	 BGsKHK+vUL77neB+CwIpcIOEuUKhjMdj2nUjjsH+njzTDbMeYz7FAcEz2pxis2kmJ7
	 pQp1YEhiytM75IEN6oeP3mPHzjoAkX0xlg1BsdfWplvq9Jbyqxk46949YC67TrUE4s
	 DO2HKEvn+X2OM6Xh+1BIjYUx89p7ehsZzfANeN2xAK6cNi4ksrdjMaFqP7BwfgH+vq
	 XSsHA1WKCz09uRtALgRtF0YB6dF7dXjzlM2CXHssPtRbZzimSMm64qVgYiQS/4n3E7
	 U3xCgJ7vkKjkg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 03570513ED;
	Tue,  8 Dec 2026 15:47:55 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Tue, 08 Dec 2026 16:47:50 +0100
Subject: [PATCH v2 1/4] dt-bindings: vendor-prefixes: Add Mixtile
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
Message-Id: <20261208-rk3588-mixtile-blade3-v2-1-be24817106e1@pardini.net>
References: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
In-Reply-To: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=842; i=ricardo@pardini.net;
 h=from:subject:message-id;
 bh=oKQwZpl7qKDJobfJvHYUV36QV3JZxVMsSAcKK2tTyfw=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrGCaoDy/kPI/rlrMsBy2jWRea2sgFTGko4YdXl
 T6cUDN0cIyJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxgmqAAKCRA7Xj/jnsft
 6VZICAChzV+32+Rpfbj/VFgUYWu/1EoiVL/ntT1vo73OCVj60Vcc1GqBWQ7aSrqRNEYqu7cowxH
 WGTvmvJuVPlxu7ei94AFA1gkmIvX444KJxs6upfdZM0WYUOhQpP0vb3sV6oNatl456qpq67Pvpu
 GY9cN4BHbN0lMYobSk4Ny0b7AyAJaMkHi5cvdU22UI5YQmHuLUWz3wfphk3X36ia294j3ihJs7P
 9K/WWXX+163HR2NmXa7B1OnJK6hgQWhGB8dvvFfv+xha4HOAG+uMBllITdnthqria0wrLFgw9AL
 7tljHp93SkiflWzsWuznFq+9TAA93BJ/FP1AqcyJPBunt/4+
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
Reply-To: ricardo@pardini.net
Content-Transfer-Encoding: 7bit

From: Ricardo Pardini <ricardo@pardini.net>

Mixtile is a manufacturer of single board computers and edge devices
based on Rockchip SoCs.

Link: https://www.mixtile.com
Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 0c7a61cccfd0..1b9b0984da64 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1144,6 +1144,8 @@ patternProperties:
     description: Mitsumi Electric Co., Ltd.
   "^mixel,.*":
     description: Mixel, Inc.
+  "^mixtile,.*":
+    description: Mixtile Limited
   "^miyoo,.*":
     description: Miyoo
   "^mntre,.*":

-- 
2.47.3


