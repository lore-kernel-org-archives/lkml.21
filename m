Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797184322;
	b=BGiZv+Z9ubAso+Frzkg2GSkg/eXiHMjKOCcrSk1P8dV3zJrE/J7+qoZx60PVHQyPl3t3
	 lI4yHjQ9AtBQLrZDtpRPrF8BjbJQlDj5x1xIWE9ySqZIttR6HR8iBSykAbEXoD6e9OqMO
	 lJkvDuOGLqSOeXNvDOQx1Z7DANlJWAq96pzlRhuwVGlrtdw2U051NS6IVGkXicoSP794h
	 qEn93lyXc2A1AIugJKDFhO6ruFn57cyiP9JUHNfO49dCpigcheXF84EHWHm8JLTYM5PEs
	 YBUBTdc5srJp/VFZCsYN+8p3OFitXM2wa++skqGPyz/K/WApD/FdBkOxtN4QhlBR71g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184322;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WSYUNwnYoWiTD13nHZXfkuBsFvHlBDT/Y0w5aWbhGrU=;
	b=Rx6MCHKhlAxDBHqKEMCu8vCvB+hx0XUcUxpKcjl1eUP8BqNUzphcQDni/S2a9+wV0U5s
	 3zWwez6363mqrFueHlphVNqyVGqzPAitJ8BZXbmmr56Qjlx6nPGYKdiW6L41Wjb6pSb2B
	 rtVAezrvpC9ZAFBkIbItqi83+m+W/KLszsJUe9MQ8pNsxVQFiEeUmViv/luGk2Vnp2vK/
	 UmLZgC6NoaKOOOvF6mHyVLN6dK7NzlOEXgy4DNgeAl9glpgNAPJw8h0yK/+o+vWMqXwx3
	 KAZOGOfmPkEaypKdNazRRksxyCqznIoMPvxIsSvYv2Q5DGik7XGJHOyWml64k8/gJAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajvHG6BH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE941606A6A2;
	Sun, 13 Dec 2026 17:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajvHG6BH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797184322;
	b=RGTKcAyH6vR/tzkVnHlF1MsXvLJaWwJcclMGk9dBj0G3NYv+POk/uoMh/KkU+qhCygnU
	 u4O0jY7YWzhByCdGmQoUUIp3Wqb/2u066n04OYLUetbHdoYgZD+JLAshhQBeyGNw9FVmd
	 WP+C634G2mwO6BGuK8YiSN9WolrfKkkGpeW4Om/ubvbkZd9VG3dN5eEvY4/ZXT6DYCPCg
	 RH0HcyijRJWdsSUm5Pz6Vo1y4DzcsjVqZjChJUQ8R7H96Zsxifw4GVNQU1pPhUGov3arN
	 WNs19hCU7W553IlF/1z+DCj3Y19p2DQWP/rm3s5W1NId069WBNjjPIVCiuGbr5tUVgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797184322;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WSYUNwnYoWiTD13nHZXfkuBsFvHlBDT/Y0w5aWbhGrU=;
	b=waHErJFsG6hmeT7UI5JWW1ZKVk500bx38AdQEFbb0pZyYg/RBEZnNehA9EyveukKY2ax
	 kI1ad1lcU8bNi0d7PmizGYCFMZ0qwn+iXf+wijzj7EweMyvyA8uGFzmYr+z2+ozJq7xUp
	 luwHQ7iNXxIOCvlvZtzAxCJ3rHI3ARVKFNM/o10ECZ34opeQ0m+EdzfhWkimKSCdBRZ31
	 LrxRcoUYNeSOGiuAjBCjF0iBXm74i5Oy+/8dlFlXJp85xdTlMujYCiyqQ0wT/XcL3v9yV
	 UTPaXsQAH9kY2S81kSqG4IVZ8gcAQBWKASH2Dl8Dg4/fi+TbNQqLxaEVMnsI3yPjJMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 00DB31F0157D;
	Sun, 13 Dec 2026 17:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184322;
	bh=WSYUNwnYoWiTD13nHZXfkuBsFvHlBDT/Y0w5aWbhGrU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ajvHG6BH2IhPaiHuOrGF5CO3OCbp8IDowS+Q2cOrO0fb1fffH6p9o6JMUIYgNZN1G
	 tSu0hRHihuQ8YvStCpMkR2LP6uG5dJVZF/dR5nrvQDxR0fV2CJlwoKQxpB9t32dco3
	 uqCLcDtATXl/RKfhHkp8ahsqqrNqLUL/L2bKT430fSlX2Q+aZh5IhSsd2LipZKCzUI
	 cJQs8awK/tCyGHpX7AGRfnsMeopkiWaYNIwnghRU5lDpfu9HK/+YNSiPFz6zY0suSG
	 3hnYWU/SEinbjBysCAWYPI1YHT1Ot4FFN8a0IVEHNYXvFcPBGGE3bYseKuxbYZ+ItP
	 PM4YveiX00TlQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8337F5362F;
	Sun, 13 Dec 2026 17:52:01 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 20:52:02 +0300
Subject: [PATCH net-next v16 3/3] MAINTAINERS: Add CS7542 network engine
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
Message-Id: <20261213-b4-cs7542-ethernet-v16-3-0cf059deb94b@gmail.com>
References: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
In-Reply-To: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797184319; l=843;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=e1YOeL+VQAXmn+uSSl/GQPBC8rKfNBKn34HuhD7KU2U=;
 b=vgIuqvb+LZIPkHBnel/EHi4SET845DxiNLhAXmuXohuAGCnYxHkWwvkbE/iA7kly6pkgkypkG
 ArFEYxcmhYZCdWORAuz4lcspmNzRUG8TLEmYp35IIy3ik7r2J+tbaU+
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
index 6daf09fa2f1e..8fc40589b117 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7216,6 +7216,13 @@ M:	Jaya Kumar <jayakumar.alsa@gmail.com>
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


