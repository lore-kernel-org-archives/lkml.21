Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796672179;
	b=XfNfJuw8wpdHwaZwsWsUEwgdp5GKt5dUDHOSnDzzDY27mMkJy03QHwWkQPbXAjoe8hcC
	 V+WGgH5s32norfzP6BLj4MmZ8KRMhm8rQD5JyNP/vMlr5ZAfh0tNSzNo2k0Q9rWKPPLmV
	 78I/qJuxoXv0egNIjBTqlQDGPMaF6Xrw9Rg6Xt//Pwxsmd4R3oeSgQ41a5j+nW0LYxSjT
	 uO2mqDDexQK7kCnK41HbZtC6t9YiadHQ15zfQdSKeqeqPH3OXy2KexBxrGARgC8rZ4QNa
	 wVcEIy79etzp23NnvzlS6Cu+fbj1Fg55Aw6DtZG5GuZgFKTwOsXuuMAxm9JQBVw/0Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672179;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	b=ZTREa0KhFHR9Aru1eZQYCH3H90/2ivWgq13kMq7tI3S9OxCwTdQ49h0SLfRz3aDtyGJH
	 beXZ8trIcBO/LFTEFfQcHVeFeRej+/zPAd0ue7rsl6TyPv6Md9/JTYePU0OHhEVUvGzYD
	 Tm3yn2BOWAPIzdRzgCwVGwueXjKoVpWoCQta7/GiXGygYrZNrnjIQ32J02NJcMKZxgXAh
	 1kXdQ42zym7sxF1rI48QL1derImC/47W8MO7jo1XZBKaPbKQC1rOFLnvMedQV9WE3TQVh
	 HUFrofAIJMuaoNAbsaXnH+QsVdUrNSF6hk8vGwAW4KfiyX9ZVL+9iTSCzANlTHFdrLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZ+ufnlL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53834606A33C;
	Mon,  7 Dec 2026 19:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZ+ufnlL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796672179;
	b=pnJ8aP2zPjqTkz02hNNNmb7PzvlOJ7CDGdWnZrrq1vGoWxc/zYo/q7jkDhDZ3E1gxVI9
	 LsClj6bZAUoLfYoHBzvc4vQJjJ/KcrIDbL8ICn3+6AvACt02/xQyRufKwbSw29r1HAxzV
	 u4xRljbmJGU7hCGKE57wlVhXLWVOB45zlKmLN9H/UvHbLj27jWoP3XX2SDhf9+7wDILPe
	 OSfBjbyMkdvK5ryQgsKfOv6PYp58IS0xzzFU5J4gEC56LkSIjMZGHlQz/rGgRRyahAHhe
	 69KcTYNEpxSFMftIc22Ykq+jOrQ56JZUcC78YruhF6e12U2EcWyvdaaGLc6I+PpFlaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796672179;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	b=hCBmkodzPjKpoPiyOxlWkDW29qxDE0LhulseJavjvALbKMWtOFB7SNhlj9/4McFZGPs2
	 B9NsrhXOm/6qir1S1+YRRWqhvnxJDxaNkZ6wNVIlyE5hgWDIZhkZg5WtBOrxaFfOpg+8+
	 1YkI+5KFoWClal72yUAeNGoQerNjIllEEjBmXcCgPfvY+K5tq6ZebYy1EDbWRg7jZ/TZ1
	 3KrTh08aO+lF4KzLCdzxP7N4d3S2TmEtD2QDotlWWvoO48y6Z/pu+lwmn0T3qfqzO7zBb
	 JT4jDcVAkvaE1MjVx7P5qqMmxBCD7j+jFjydfFC0njq+bybLe41rtyV00XGeMAs6kUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5AE591F00A12;
	Mon,  7 Dec 2026 19:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672179;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LZ+ufnlLNdad4KKIZCZ+n51A2NFHWtZ0NLTZR3FN0zAEOWkKZB6X3j4kGK0fqyMMR
	 qv1CukG0lgCvxSzcC4GGS9/t9YfSMBZGCXhvhBdHj1NsMc7NuiZoY0pBulha5ZcJA5
	 9UdW88K5JJkc5GpiHLt16tNS3vfA1yDYIgJnBx5hM/OsKsIJXP7qJd/huPXTyofUOP
	 mkKz7TR2hhv2gyUHofbSMTe2nZ7KMZuf8Yzd1k7UjbKikG4LHgoTRyecUfSwjHSjZG
	 QjZMYdD01mDL39r7rYDNErNxEq9rWLqpH/VqdIc4nz1ELtKb+j9LIhY/oxjuicFUAO
	 mbg7+Wn7eCV7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA7D450EC1;
	Mon,  7 Dec 2026 19:36:17 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 22:36:17 +0300
Subject: [PATCH v11 4/4] MAINTAINERS: Add Cortina CS7542 NAND controller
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
Message-Id: <20261207-b4-cs7542-nand-v11-4-758666f732ca@gmail.com>
References: <20261207-b4-cs7542-nand-v11-0-758666f732ca@gmail.com>
In-Reply-To: <20261207-b4-cs7542-nand-v11-0-758666f732ca@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796672174; l=850;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=EyojFntfnoxwVR5BME5tIS8SPb72GlyivxOBp0XHe0E=;
 b=DtfbtJozcwWPw0CjC5YXuuCt1zG1pozRfxZ3b+NHjy2cj+mbxhNj4TSLJ6AV2Yn9pK0P6ZUbk
 zPFoiQHLLpgAkBIXLKT0/hLEnfbflG9jfluQXJ2ARlKyxV6glHUQUuS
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


