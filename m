Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796384972;
	b=YjJqjOlz6FxFuMs93mfFCZHoRupW5X7HDTw631hz4eiR7mNxGBmRGSiPqtIX61ekuu6r
	 emaOAFPyFrh6N+lqp3lU808ArJa6kNu4mlnFuq/zQ19rE85Sm3AHxW8YWJ5bVQ0Bpo+pT
	 PJhA5ztyIVWGX5SVoQt1QHjhxIUq/scOyWlGCaPUrTZw1Vg1taJ05uhRP60xP2/AGtoU3
	 ORJR7lXNxrblCyMTt2318pMmxTlNoj/VDlopIE/ioJRac22h14hPwj/DSl1ugGr5HU23N
	 Il/kFrXCKbKAzEhZZxbWoRlMrt24oxjtttphFFQEXR/39r1/3OXTGpW+cpN4F8Lu76A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384972;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=;
	b=E2hYiHGEvztaQwdbZWXSKnBiiwoyfrhKLgcORjQAOd/M9E2/ZdN34mtruf72W4m56j0b
	 jF+yLGISPLEmFVWwRMBqvR1cOEesNO2qbZ91cfN+ryJCu1w0s2bWrf60Wu1eAuHSCLmv2
	 cbY8AzLuZyxLEGgo7dX2K5oY1yQwllpFAfyihTfrsP/gx5o3C3zbcol8CRcbglODoX9SU
	 Tjm8m6EUQEjCfx+C8ci9LMltO4EfHE1UhCiRMgIRgWCttK2f+5iuYBSsKTbodgEa7ny7S
	 yQkTZ0lFcGXgXXMDCYp4eX9G//R3TxV0F2yAFUBlK+Wd79ZLHH0wd8Ls9c/IL7MNo1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsECmizs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88ADE606A339;
	Fri,  4 Dec 2026 11:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsECmizs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796384972;
	b=3PKmc82yj5RWG3dlzB9wsxe7kcEnTVjAluX4PRvADcOwFwVYuBHY6c0boGpmG4AS5StI
	 +KOl9hOXGn5VSpVdiAa4gURwqmVyBsPiyQiZFzkz3DQvaTIhInGFHSbhSKyjnCQ0RBuGX
	 T6ZQ8XpVMNlrt961vrFizqNTOWnTd9LufcBihJjgpvDUcKeb2Hfp3h+D1OHrnjT8MRWgq
	 5kN4UcFYmTrqHo6GmRWkYVZnaVIViLLVFAkPveupTb4GmJJ2txXF3LD5C3rKVlFzgX5iH
	 hgj/M+Y4i/CzbygJVe3lmrd/OkJKcnidXqvvtIxz5I6243MXiH4CS6TiTvcR0Q/tEwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796384972;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=;
	b=iq4LcOQ5tCr6pdKToFJ9ZDZe755/QLxIEmyyu6/hcpB0s353Us75nzh/JQbpiniJGO//
	 W7daAvRyuSCvSFjxztOXW+5IjYZxFcZ/3TorGQPQrTyLJZO/SdrD+1WOPovZYQgCgeGIj
	 xZ3HauYYkxPOjBQYonLE6iSTIpWohREcCQucYbXnnrRHyyGmn9lpqQX98CAK7o8HsDssi
	 sZuF0ZMQAuuen/FMEs43UaxsxRD2LqKvc1sMriT+JlS3gJ2dyRjKMiCH/lq5NBz1frSjr
	 19PmamkAmeM3kOXBPrIssGyOTNI6StNoVqJE8trr6H31jpxYeYVrnvJILLGFGzsFtbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8AD391F00A0C;
	Fri,  4 Dec 2026 11:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796384972;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SsECmizsIa/9Xhbq2DdrJ63Nc/r/VYFUijrf34OTTB0XoRmevRxOg7beNytVT7nDR
	 kNXlDc2JrO3qfDi0WpjLJJKkKOzPoG8Wd+ngL0zCJgSeDVgghQ2/YNJ3QVb/nNMyup
	 ryLrH2+IV9cbmibaf2PTf+9k0coi7s8yevC796d5uJnvINrGisAXNJXBI5utJmwi+3
	 PplFefKtQ105tT+V+L6ubF/WxnQmAlewl9C+zQz1GMVPm1b34nBY2sAag210oo0tYI
	 nm9viM8/nKMqo0XIQy+g2TNS8koqYotB+NwHMpXWh6P4ud348f3dAejp7JHyqp4sJ3
	 9C0tq4M6u1/gQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 174DE4DA9F;
	Fri,  4 Dec 2026 11:49:11 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Fri, 04 Dec 2026 12:49:09 +0100
Subject: [PATCH v2 1/2] dt-bindings: arm: rockchip: Add Seeed Studio
 reComputer RK3576 Dev Kit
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
Message-Id: <20261204-rk3576-recomputer-devkit-v2-1-d44d449c100e@pardini.net>
References: <20261204-rk3576-recomputer-devkit-v2-0-d44d449c100e@pardini.net>
In-Reply-To: <20261204-rk3576-recomputer-devkit-v2-0-d44d449c100e@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Zhangqun Ming <north_sea@qq.com>, Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1003;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=cFgv5d2r8WC1J0/sB1273VvTgO3lOmzQAs1/bhhbRdw=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrEqi1WLUpLqy3pGc6m4ilP4EuxAX9J/lvLAgBL
 fmuY8/KH2CJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxKotQAKCRA7Xj/jnsft
 6Rv3B/9E3GgJKjIK8WFHZHlozXHM2ub4QnIBhG8K7KyIp0sCS+XZTi8Nqges7PN6gSO0wcmuPpv
 9EreAnMG4WOw3hMMPtIRgYoCEeIaaSwkzc8NdYQAPlU7Eco1lp4OFzbnsC4KwLN7YmnWf6Jzdsz
 Ob+Cn4x1bEEZ+nEMK1WMnISeiNnunQI31rhzgd7G20oZrCkQTm2zErdn+wXRwEaONu2zDu8KGPC
 jl4Szf7hE2aYILlWQeo0KqLa5MBWSwpqDkJBieCGjh6kxmaUevxGOtO8EZU0BD0DrpNdrwHgPoI
 yHdrinZIi8SJKGlM30Kpn9WL9VjxcKyabWMirRlkQorfweAl
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
Reply-To: ricardo@pardini.net
Content-Transfer-Encoding: 7bit

From: Ricardo Pardini <ricardo@pardini.net>

Add the board compatible for the Seeed Studio reComputer RK3576 Dev Kit,
a development kit based on the Rockchip RK3576 SoC.

Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..124819b94263 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -1332,6 +1332,11 @@ properties:
           - const: sakurapi,rk3308-sakurapi-rk3308b
           - const: rockchip,rk3308
 
+      - description: Seeed Studio reComputer RK3576 Dev Kit
+        items:
+          - const: seeed,recomputer-rk3576-devkit
+          - const: rockchip,rk3576
+
       - description: Sinovoip RK3308 Banana Pi P2 Pro
         items:
           - const: sinovoip,rk3308-bpi-p2pro

-- 
2.47.3


