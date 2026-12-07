Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670294;
	b=aXrPHcqetWuqR234YUETS9MBSReef7Nlv4k7cXuiEHEnL8lDnddicYWnRbV7wz/mo3pB
	 7EZIsvxwavn4z7HSEwCpxg30m2SmS+WLrVGSjzE4BlZs6OBBEC+ZQbZ5XuJSv/PknJsL4
	 1yruwkPgAVAt1NKzSY/5vofiRcWf1QyzC5vqQUME4HDpwCyFxduSWkFQqFHO6gPq104tI
	 cLCMC7iuTWVg4oYAvRxa+YjgZ5czi11VYCTKAmCEzJmUp6BZJJqUvpJNCg0ri+eaU0TPV
	 QJnR33EqJPBkkK5NbpbKyV8X+F75wjh814QURwfRK9uDcgAIwnvjsQR8nJxHvPChykw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670294;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8FUmWNAmr0EZyYo2dtQgp6VgVU+nsz+B+L/nGWhXTg8=;
	b=xXBKLrGTyCVpB1o7ifmjuc4rShQLioVZC/VmH6U9yjEttb55IhJzvVLc4ltEy4S7OPWb
	 wzXnmV/pGTBsgaJfraDpayFlHEkiHzzprzdoTE88jo3jbHVAOE/cOFg9380vrzIRUyPPO
	 79c4IVkkcg/PdbhOvd1EjobDPmJ5A9qQ1cU/ZkARrvgfOS/BiO/0ejWnxf5dR11CPWDIA
	 xY/9u5zeMZqGLUpIE0kR/LMNxj7xKeuXDbYSzijmDh5U8L2Br8O6YbwczBLgfkeq9MARO
	 z19tyAnLXaREkA395Eh/nyZuIBFkdGaIA4JR9hpVjSCDaccUzC5xNdXJJ5Oo6CF2yrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmcYL75X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFE9606A31D;
	Mon,  7 Dec 2026 19:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmcYL75X
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796670294;
	b=gllpQJK3gmckBnI87WxGqiFXhWmCTvWvg7UvNglb/81WQpJ8e6uEI+GAXUB0E8p3nbAC
	 Ue9lsNBkgDHCdsQQK/YZfACDsIMfpYSokwDOuijNrN7O0ugbKGk/uYqgtwDQMKcPg+GYq
	 GO0k7bklBRk8iNilCrY4EcgwkcooE8REz/HjJD+q7SvOtu0eQVWSHrnA1b1K5jOnqy3Lq
	 8sKojTinhlJyYk5DRkrKgKt6jOtBvCEtkK9ySpRo+b7NQTUs4ni4ceUJVpk9sY7kCgEWj
	 A+efQyZ8uUvL7vtIld5tL6FdT8MQCqV7nGVyLs2HCIU9iPB4n4rN40k/FfSQdVYuYXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796670294;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8FUmWNAmr0EZyYo2dtQgp6VgVU+nsz+B+L/nGWhXTg8=;
	b=3BAWXaPN5M+IT4dZNMdViDZfbjMxEzyE1V2SzjJNSraL1CKayUe9LDPtkV4vvc19g2Ou
	 XlWpERbWIe9TJJOj8EpRxXmssivv0aObcQ74GjMPjv8J5sEn37AXWiXrN6lJTQorivWAC
	 eQtiAYQBkfWrxeOX7sPTwsvkqe5BzgWEU3btxh9/pB/6B2ddVsXBQGcSv0sFJPcn5lrG0
	 FRg8N4DSrjvfxOL1ex1ZBhBR/xqvBK17Au8WQFSRb75p0J5FZ3AXxWUE0nXHNt1YzW20u
	 KLnYsOEZ1JyBHjE9PvQMHgrtlYCR7DphRXBvoVVREXQaX+aPd3CLBnMivToMq82zp7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 555DA1F00A15;
	Mon,  7 Dec 2026 19:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670294;
	bh=8FUmWNAmr0EZyYo2dtQgp6VgVU+nsz+B+L/nGWhXTg8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HmcYL75XCKHVLuU9tsdCde+bGpIUKCybYQBJVEKBhFK9mUGV1o1f75qy2nrQoKGn8
	 bl5ndOIVFKXh5G5tNsQU2s0H6emGNRkjzupxzJ99AV9OD3sxJCZovibOZApgFvrKE8
	 8CcaIO19m24ysnZGzV5jdFRoByslrbFf3UsvIr384sXJ+QY+8rM3OaTEy3amcnB93h
	 iAOoz1NJUrz6XvCl10+ZBQj4zZ1uiBj4CVMzUoa/pkti7jeCkGbO8++wvm07e58T6+
	 VxNJ8X1x3smf65v7V9e9yBOhQc/2k0Y8ZM/ov2+hmIugdy/sdlUp/dQlNz6p486Esr
	 YzCIu97F4/3jw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D148F50EA5;
	Mon,  7 Dec 2026 19:04:51 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 22:04:52 +0300
Subject: [PATCH net-next v11 3/3] MAINTAINERS: Add CS7542 network engine
 support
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
Message-Id: <20261207-b4-cs7542-ethernet-v11-3-caef8eda49a3@gmail.com>
References: <20261207-b4-cs7542-ethernet-v11-0-caef8eda49a3@gmail.com>
In-Reply-To: <20261207-b4-cs7542-ethernet-v11-0-caef8eda49a3@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Willem de Bruijn <willemb@google.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796670290; l=843;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=SiG4geUUiiLi0V1NZ79byd1lBikIXd37Qs82HStYriQ=;
 b=Pdjkzqw1tpdFPH26Y6YVmsRZplsankA6/cJ4/tUkPltWBnRa4Ye3NUV3/KTKsfq80wLS59mLy
 zk2UxLYuSxGBaZ1wPtoKxOeVjwc/rQk+S4S4ecqzHzoAoDOVIdxOs3o
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Cover the Ethernet binding and network engine datapath. The shared
global reset provider is maintained separately under global control.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 27bfe399c54c..7268b0796edb 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7213,6 +7213,13 @@ M:	Jaya Kumar <jayakumar.alsa@gmail.com>
 S:	Maintained
 F:	sound/pci/cs5535audio/
 
+CS7542 CORTINA NETWORK ENGINE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
+F:	drivers/net/ethernet/cortina/cs752x_*
+
 CTU CAN FD DRIVER
 M:	Pavel Pisa <pisa@cmp.felk.cvut.cz>
 M:	Ondrej Ille <ondrej.ille@gmail.com>

-- 
2.53.0


