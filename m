Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797087493;
	b=AXQCe+DdKkyxUStN7+WpMUe8xhQwydBi5W/sqktQD/4t5GjjcYMaHJOEeXlvO+SRmRuj
	 7z2a8HQURm6/1OzVfAuvm+WRp+RaDVzZoEJVD7nNil3nnj8UfwWi0Zig94KU2dLxDGMyN
	 RpFkvp5IQY+g4B+f13BL0gaIRLDLA14Ddk3VkxNB0ZSUfS9od8eR6+e+0ZL4oDc60AK4f
	 2XcesE/izVO9aO3IfA/s+zi80xGjxPZ2aDSFHoiXEg3SWPc790UL55ROGGmfupbZjIIWE
	 6VjEM9Zk+qT07TQ5oBNHDZL2B0+Psv2GEJLEUkigVar1YaqV2zp9tOD+TUusPYahJLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087493;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TEWw/x8qZUns4KcnKoBKI0N/CiEXDLC/JH80sO6SAeo=;
	b=08YPapiqwTTZkg9txpJsNwRZMOPjKECnPvK8x+jVMe9qhWFN0DcWfqMpcf2IIC39Tzfb
	 BpArmxp/ecRwn/GnOYIWqV8Dh98QYmXb+UGSlKIrvT/a6VN62vW3mFyKd9bzYiLBX9EhU
	 yqkbJu09hDvXpS1lYZRbgeb6Sl6VUDk5u/xwE0Uh5gq1KCVkIkswsOVcdg4dcLp5ori3z
	 PYSC4UjKnaM7jlhlmRWISYnd1Am5eeiz5+/wbu6vn5/IDpdepn6VgYvjqmk65KVRE/KBo
	 cifH//vMlDNdraoe6Pa2zHnpCQGvn7Ik2h4223B45VlwuhAQChwkCX6UtJeCewRwgPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDmt+Quq;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EC2606A69C;
	Sat, 12 Dec 2026 14:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDmt+Quq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797087493;
	b=I10sNbTHkAmCnqcnKm4PqjgWO71Hdti8LuYMWNU8hSr6AX5yXAPTIC07ar83XPOH7/SB
	 N6hoORahxrZp5yZAQIJY3WS1/c28fhNVePPeTXB14hSr08nrnzW4E9OyNtVJcUvuSETBP
	 AX9lxyNbyw6PcWKCCsHLOX8A5PDYWWabiuRacRW+sFi0ir7dK847xvyE+4ETlDUSFVKP5
	 Q1aeWsFdHXnxrlo00lxBKfj2BLs6bBJ98kv6ykBXu/M2kiSkBAI/D0I2jhLKfiunfbYgM
	 eaDORjlN5ObDnAfIUmHaT7NpIHLlf8kprPYbnT0EJVqe3Fv+5dhWLsC7tWNn2SFGFTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797087493;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TEWw/x8qZUns4KcnKoBKI0N/CiEXDLC/JH80sO6SAeo=;
	b=MvBqTxncKesn7qvYxwoh67vWF4HvZB1S3IcnbKLe06UUazlJ2sNIECJOpSNM2Ktw3xbr
	 yHS3j7Q9uRur6L9WgUjFhgcrM+z/JmbW3B0xA0+tLo4p2VAu2Mn+J7ukGdguZ/6eWtPDJ
	 b44ouskL8Ge4mO/NqbU715zjMzWvLNLnamK5srdRN300Pay06PVPB0nTOwsn5mOHKQErL
	 WhMvutGH+YNlLFaetXi/fNFsFcy0N4MBMLEKdCfy3nLxnXwglqFbGG9o2cJ5g7dI1Xg0b
	 q/D6KYZNf7pFq75gF0WTl1lIZdWuHgcp7hChkkv4Qzf1RP9C/YKGX9r0jXuPncVWZkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BDDDE1F01572;
	Sat, 12 Dec 2026 14:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087493;
	bh=TEWw/x8qZUns4KcnKoBKI0N/CiEXDLC/JH80sO6SAeo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bDmt+Quq9n8wPaU3Ef6vmJDnXNHC30K9CPokZAbHtt7puP9eEfpI07Hz18gI8fWVE
	 qN18j1qPZupbx5hMTlkXuCYHzHTrIGf+W5VCuCwQjXh/BsR0xSTN64L9TTRr9hp3UQ
	 OZ1xlyl/OaoPKsq9MdDoCcKVtfj06KhYtolaIWxUTXU2BTCeX719xaA/cgQGthEtws
	 46ZQ2XpEu1o26MiUR3BxKVAn3SdsX6KCrO1X/ou0EA/JbWyDCsDxo67I2BJC0McPs5
	 d/cscYvc2EOFt7VF7A0QjLNRyMqtlyHMFrUdD58OHuGJNz23lJHzdBnIwBVxwIR52c
	 So9P2Fd4s2MNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A12052F46;
	Sat, 12 Dec 2026 14:58:11 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 17:58:12 +0300
Subject: [PATCH net-next v10 3/3] MAINTAINERS: Add Cortina CS7542 MDIO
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
Message-Id: <20261212-b4-cs7542-mdio-v10-3-acff498e6b00@gmail.com>
References: <20261212-b4-cs7542-mdio-v10-0-acff498e6b00@gmail.com>
In-Reply-To: <20261212-b4-cs7542-mdio-v10-0-acff498e6b00@gmail.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Markus Elfring <Markus.Elfring@web.de>, 
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087489; l=887;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=IMPryZ8SpL55mudhZ5E9SfdqKlrRLe0VrYBw2EGDtq8=;
 b=QR9+uzC5JrNtu2AXLxwEM8mSzC4WzBv1nxDe9EQUHuoPMw0xt0WMvzJSBkJW8r+nmNSonGSGY
 0o+5XkAih1WC0UjK7F76NY/TvXYutCR31ZiYz2Le9tmrFG9DCDgWvjJ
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
index 0675dbf094ac..c252d7f6207f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6935,6 +6935,13 @@ S:	Maintained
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


