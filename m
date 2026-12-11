Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999713;
	b=GCqxJxgql70hcnR2M4ds2t6SCnw463wrNGUwAvYcqjSO0iCvsfZfHGQHg9P5Q4//OHmK
	 gM9fN6NWf88eM5O+nGy34salB6tYrSNIJOFYynln6rd96ULjlefbMlQHZpen56OsFPc+v
	 ud0sOn8LObceYKPtz9pezL6CDBNJNuzle9FvxTVl63LAgWQGCNZz8U2pltZDEov4TQ9/y
	 RBTnW43im2dFSYEJktpcTxdNg0gCwivdomqrKvlhxFmaXg4u2XDM+g1yGohAgis3GRA8/
	 uEDbQca+lb3KYOOSQ+jXDejTeDGjlgSnbJymDyyzInPXW5tdyOULJUI6VwYNLrdNOhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999713;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zg/dUbpg3sQYW90y2dzQ04B7Ide64jdtP2thVqb4AS8=;
	b=vbnhitokdfVYFsZPvsWNkmrmkrrGQDPIygPicq20RdUrIUyjAramWIlvjnAlXqOeloef
	 Wg1e+d0HG6SbXM9/xVl4uHyf/9qaSOishPjGxsa+JlsteSRveccTk+TfMLaxsz/oqOJsf
	 dqlweBIe8731jKoRu3yeyGlhg8t1fXy/hbp6QyUtGnRUEYXqNJXC3W9LEnn9GjlTyf+xV
	 P98A1CRVVD7WRlra1+swg1Ok6zPoLDw0Qqpt3reaGNDfV76dLOILWVepAOKjT2y9BJRMs
	 O9YxSkCtP3Kv4yQNvAhE54hnGB5HOwtOkjZdfV0Kl8Fle2w8BKkQAPEolEx0eWSJmzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knxfrf9h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBB2606A692;
	Fri, 11 Dec 2026 14:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knxfrf9h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796999713;
	b=udtRnv9i8pcuwQZXqaiDxlx8JMNRNgJh+IzBwNP7w6tGPsgER2DeVa3mI82SR1R7MRmW
	 wSE7aVFFoMHy83BVk+vVqdFx7agK9rlUgeXS0/sYmFJwMXVjS4iQdCwzyoX8+TreW66I5
	 C0LFnv9QrcMQX7Ys2Wi1o27uhSCE0jar73glYPzo6p3Ov4bFnAQJKROeFWNBgr8sUitwi
	 q08vhpF9kjnVa0a80uAsNgkAiPSdrzGwOeoKpkUyBD36XO1fNJegr5MIK4ifvh/Sirmv6
	 MXuAeaY6ZpOhMhJ6jJMcOt6QsJ0xd6BoMTQyftoUpNOpK31qHkDEKwVev6/Hox4wYYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796999713;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zg/dUbpg3sQYW90y2dzQ04B7Ide64jdtP2thVqb4AS8=;
	b=123j51eKPluDI+fFQFpAijzRUyWBRQZzA1QPNaqxuHlXcf7rLYl65j+rgHn/HOce8Ya1
	 QqVyLLoDTmCCOgFP5KJeMLvabq8Qm0ZTwjR7ImCJ0ahsN8sUpGxR9bSq6Cs3dsdJPe+N8
	 NXPfwRF8++1WLkhdYDfZ/GTNhFG/E1x6Knxi9s71E/0HSih7rETL2FnrIJTN+/5NKV4f6
	 ptOkCzcvGzYnIAhCK5UKldoGYbeqTL8IJPYP2lC4IHgPm2j33WAqloSbJ9fdQdfdlw3gE
	 cZUb8qUiKCQQBPnA0K5Gt4JU+oNcanpXoWiiwYFQ5dvHBXJk+RP1wUSzenu3r+YwECw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C5CEF1F01568;
	Fri, 11 Dec 2026 14:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999713;
	bh=zg/dUbpg3sQYW90y2dzQ04B7Ide64jdtP2thVqb4AS8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=knxfrf9h8CS+E51y0l+Yx1zHMikwU4pu38c7eATtPNrVG7Fea7yCPwhzzH4K3Y66w
	 7bYo1LQeq4zWz1UaiF4lwi8ZaA1fCkpU9yd5M9VmqOm57DjJLjV3cXGpI+/TrsF4EZ
	 kp0OmCGqgL9plyz78pzYWoveDgVBmD02LB4yoxNPTre3BTufb311522N5T9VJtJG42
	 FrPLTzKyI6gnvbe5BrqvCgAv3tBNY0v0mIr+WNZTn4T/qiybVyi9TwmPXAXeKgAr/M
	 CfFyAz45zFiLcSLeSfd52EU/3uHZB1OguHJ/PdJSUqjj/oE7wnPS6wRSGDwUc6uapG
	 YF3Z4TNwjpvZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 520005288D;
	Fri, 11 Dec 2026 14:35:12 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 17:35:12 +0300
Subject: [PATCH net-next v9 3/3] MAINTAINERS: Add Cortina CS7542 MDIO
 controller entry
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
Message-Id: <20261211-b4-cs7542-mdio-v9-3-a51569316896@gmail.com>
References: <20261211-b4-cs7542-mdio-v9-0-a51569316896@gmail.com>
In-Reply-To: <20261211-b4-cs7542-mdio-v9-0-a51569316896@gmail.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796999710; l=887;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=kGLlFxBGNhvEcT5TK8hSk9cP2rZN3nsNn/6+7zjh4l8=;
 b=2CznDPfU4AEebTzzhdRX5T9m5ehZPkDcWfPYHIJOnmNTqqKDTMypV2h4p80+04pFSEJs3+0gA
 WuAmjZNRnnMA947B77l3bVNVH517WwBUEdRV6RtOKdfJ3dFMLsuqohF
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
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..a2fbe5343619 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6933,6 +6933,13 @@ S:	Maintained
 F:	Documentation/hwmon/corsair-psu.rst
 F:	drivers/hwmon/corsair-psu.c
 
+CORTINA SYSTEMS CS7542 MDIO CONTROLLER
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
+F:	drivers/net/mdio/mdio-cs75xx.c
+
 COUNTER SUBSYSTEM
 M:	William Breathitt Gray <wbg@kernel.org>
 L:	linux-iio@vger.kernel.org

-- 
2.53.0


