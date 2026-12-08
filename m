Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733257;
	b=QOBM+ykJQSY3RkS0F3jKRcR3m0nlXUaQpcJHe3IuTNi+RK/xw8WdH1PlCFssx4dZBw14
	 hHSsdPznElamXQfzMZWkyZmzFAvY0h0pDCWnwuJv7hwTIH1IOHPxorWbyFxpz8kWQ5B/G
	 THBziZXqtjUehzqYxpocpJ1a2rDfrUJyzQRqrbWVLH4s0MguZ/iwc/tgHstLuChe4mskz
	 kv5aYzd7lIj4VLXS3Luv8AH3XTpciWZFP0ipx95wTVePbJAJll+v4Idh6fPI9t7Sknpjv
	 lr0Sz5AUGAL1xWBRRV0WpyXOoRawQ5Ys6QJmhN9ycrVFFWWyyQAV5MYNDDI4+2shUOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733257;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	b=ceET2VwKPZx3UCq9037VZUacNllEIW8Zagw+dj5R7P0L7vcaF4vzNpjQMCiltWDOIjgd
	 5Jtdzd8/Uzb6SqLvaVFHfm8nEta1V5WTLrZY3m1236f6p4u9Up3Kk6cuiK+JTbdQaRuP8
	 nj+BLClSHerF2khiTCbWIYe+8S/6gc3yZC4dmDqGp7zEbUVLUBonDJdr0O1o6vp2ooVP6
	 JzZkbVKrpx0VRpKzZ8DcEgrkQ3fEMwZyYSOBy7dg7sfAo3Ey5uKGG25ZmzQKK8tKQeEfN
	 AYY7jD52pExSo++/PIpTAg4mTsMaYZbsDw/o0OabQ0i9/ePkF1aDz1J0QQi4f3EuA5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9prZfyN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C2C606A684;
	Tue,  8 Dec 2026 12:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9prZfyN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796733257;
	b=1XxurVVky5h6DjVUQyfTP/CJ6+NSL7Zxbo4vtcklXkYluRQhGEX3J8iAAZ4ZNOd5wZE5
	 7eR+KL3YrsEox7yIBVXQPq482HA/6E5aU/3wN+EEfKsHfEsnqW1xV6QmEguXcf1dz1qvx
	 frgcEyH8lK4/5WvRS3771R/ClNNmIAwCkBxjq0Pxux6z1aas0p5sEPsO+NnfypOf/2E4+
	 K7TVRHR2NBQfZiCA0fGed4SM3P3qSm31yKjSXGqa4ryvr1a3XSr9KC/YFhuEjkisQrcw1
	 WmcthqvgyoyN8cQOrfystKYmxIbPlH+G1+6s/iP/chlg4vzAz6c4jrwvHrAybID5GKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796733257;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	b=FWqklJRSQenS9/WoM4Nux2b7be+S+BZlX7JbfMgwIXT4hpQp3HcYoxkSX9iVmYlJIxj8
	 75bv8m2MyYwBsySaozjSBi1PHLmsY2SXDNc3PKCY7yPeANcGP3N+0TPmRBZzwNZhFkbnC
	 u9d4kuU7dnHlD+mKAzsMgdDoEvvFzy4H+PB4PFDIJA47al1rAKZtkmXJF8wznjD/rUYzP
	 HflqYr10mOC8utgzf3bSEvObrU9g2d7X7t7E7VMphyFzebTV7ygnyik73JUW9sNbmZJoP
	 DwgK36SY3JbeFvUjgzOGUDE2b2ATwZb1KAzEdjumKiEMORg2O/9v7Uey6hkSdhcoI/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC79F1F00A12;
	Tue,  8 Dec 2026 12:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733257;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O9prZfyNqi050LqxA8GiAc0AwgomUwb25D8DQxohuQqrJ7WZwVtcIjZYTrnG+maMC
	 JlHVJh/GXbUmw0oeLSP0iP5OMzKD8wbp3CKpKgkgFQXXlk63cna4BYTwoQN8wxq4vQ
	 avYsXDhpBm0nj3izSHLAgk8Fr8UQ2vqaGm3exWV6fp+fGUUIAEg8Hc58FLdp+fZhZ/
	 UOBlbP3lTE4yX9HpVluzoi4IN2Ry1PHHqwYpyTNk0os0gPJlitYq5ksqYf0dFKjfAY
	 Uelm/1FnRgXWPtazzqR3uX0BxidUB2T1vbCmMv6Xos0gX5oHbhz06l16qa+luin7ng
	 j9Ze+I1TDefhQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 48F385133B;
	Tue,  8 Dec 2026 12:34:16 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:34:16 +0300
Subject: [PATCH v13 4/4] MAINTAINERS: Add Cortina CS7542 NAND controller
 entry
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
Message-Id: <20261208-b4-cs7542-nand-v13-4-d9af48960d05@gmail.com>
References: <20261208-b4-cs7542-nand-v13-0-d9af48960d05@gmail.com>
In-Reply-To: <20261208-b4-cs7542-nand-v13-0-d9af48960d05@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796733252; l=850;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=EyojFntfnoxwVR5BME5tIS8SPb72GlyivxOBp0XHe0E=;
 b=gA2gho2aB4CFLRDdj74B5jeRveMIoNQXz6+ZxaNkC2UHsC78XcOURtn7jaBUtQV7IkXo8UQW+
 fS9q9tBVpPqCBwg2dkfPSYJIeGusypDsWdE6R+nyQplystv1ZDj25+i
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

List the binding and driver under the author maintaining the Almond+
platform support, together with the appropriate subsystem mailing list.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb..ae3e2137e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6918,6 +6918,13 @@ S:	Maintained
 F:	Documentation/hwmon/corsair-psu.rst
 F:	drivers/hwmon/corsair-psu.c
 
+CORTINA SYSTEMS CS7542 NAND CONTROLLER
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-mtd@lists.infradead.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
+F:	drivers/mtd/nand/raw/cs752x_nand.c
+
 COUNTER SUBSYSTEM
 M:	William Breathitt Gray <wbg@kernel.org>
 L:	linux-iio@vger.kernel.org

-- 
2.53.0


