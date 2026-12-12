Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797057276;
	b=kaLRaCJrk5rtG7OfKjybIBvto/CaV9jEHZqa2hLG1xbXetLMBnJFoglnuFJ7p+lBTGut
	 urdFhGpdDcoZe5k3WV+2xv9/7mcnXVjIT2WcA78WTECZRDY9+XOBcc2KJYcbrAjyZs47N
	 WkXffD5U6YXUYqzHeOxsKXsd8MEDDeEGyj3FY+GVQAfTfvEQwToiP8BfW2g+7r1kl7rxf
	 64Sk/apoEVvyPXaoanZ0FTKG4/C6hVfHFsoC398a4y8mZLVAinAeBolOJ9S/GzNNPNjpt
	 VT5+jnZsJmVqkwEgvXSXiZg1+iafLSHjQBbuj5Xl5hfatIB8EiDx6bnPp79jLmMQDqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057276;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nUEgerjUxjJaMk5Dr63h3MRBdDbD9tLSid2Jgpxrx84=;
	b=uaRGklY1K3J3pFQFIqW1Fky4QmS8cUM/q8iogxkcqMRhOdJG7sYeaUYugMxPQ/s6/cuX
	 DWukCjoqjzt1DcYZkL6igDx8pkSyooE29QSPX6YXpbGvMUoCJFqYLWwENscx2hKpVsUDL
	 ycWE1BJ1zIEQw51DoDmvAvI1A1dOCPZXjfx2JmK1uyB7fugBVuNn0Y0xcwSp6U+e2RglV
	 4ZPv3H1PNODicgUVictrtEubdw2zIXYkVp4Zr7I2lPa1OnEEt/KlkWIkvd375gA0GHPjU
	 lVZnUERdB1zTVv3O8GQE8J/nweTwk801oob7pAi2gytyYawGwiTLOIrvPvJz9AP8+lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AoVmLY1w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF93606A339;
	Sat, 12 Dec 2026 06:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AoVmLY1w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797057275;
	b=FYLYE7FecDfCcFed7QE7xbohrE2ibWAGwKKbaHGarUDIMz7WECo8VGX3lfbqGTYVVRQB
	 r+hDaOPzUjnN5ZsD4lytqUA9SyKud0ZF9pvAWgeaaxYUVkBCBJ/O5krA/u0J04r4qtP7y
	 GA2TXW7yZfcSQB2TaB2cFEqqm5ByCsa6AqgBS5n/uJrJh/1dQQ+4+0pPRyZVRr5YDKzup
	 49X5K5CdxbxPgnngIf7cmIpwtaOI074FX22rei+BF6kZ9G9tlfrx2nHxZ36Wz3HSS1vqw
	 +BbHhWCDRC96F9ILA+UJMOio0EaBGjClUlOvp/dH0joim1e+rDJ1ditxT+dKje8Ym0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797057275;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nUEgerjUxjJaMk5Dr63h3MRBdDbD9tLSid2Jgpxrx84=;
	b=hNnBGbCg+Kiyvkx0OAVuCp4wtfBdHJRzjzTBmVpRwyrGx1xOr6aSzf6O3J4RHuOXdA+u
	 cc7ZkCuhK6ro+//nowbfPJSchR1kMjmUjfITfdQ94d+YyXJgJ7kJRTzekdugC3UN048Hx
	 lW4vuAaXHkMyw6tECjVgLIASio9a8v0j4QNT89NQ4LVMNbe2hK0DhN6M0v05WuX0bnWSh
	 eNk8iZ1GbXQm9LXBZjWOOvGYF4yY8tVEWzl5Ghr9jyGBEPxu7emC4jZreTy6vMZVZyKXk
	 9zY2/THE+1pX+1VkKWlhsA5ADMbyN7HcL8vdccLk+Kuibu2HijBOlrFdueMYUdALGIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A2401F01569;
	Sat, 12 Dec 2026 06:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057275;
	bh=nUEgerjUxjJaMk5Dr63h3MRBdDbD9tLSid2Jgpxrx84=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AoVmLY1w/z1suEYLoBQpNlS7x0EkauxWdjI8H85chNB8noaz+1KHXl04PMQ9fmnDg
	 /jFzMF8RHF5bai6zsih9uPX/mw+cql4v5fdDLNi0B4ddOyFumaRbAeSl1Zals3EwG6
	 mps4rtuU58yxN44/YG1rcrc+2y/WwrLPGkPUlcmmW2i9qe6eu/Uax/LAvJTTPsbGTY
	 /JMdnGwOgldKAuD1dtz/Wa3Xc1eqOLeeLi1w+Cdj0OdgJNA3x7YKnwS+0dCBqIz/2Q
	 HIdcplaqGfifcmhOUMJRplEpMuwNJCAn3mboUvG2z/kOa6Pp1FDmDBj356bhcWD04v
	 x5XFV3HoWAezA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2B7AB52CD4;
	Sat, 12 Dec 2026 06:34:34 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 09:34:35 +0300
Subject: [PATCH v15 4/4] MAINTAINERS: Add Cortina CS7542 NAND controller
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
Message-Id: <20261212-b4-cs7542-nand-v15-4-178a2b9d060e@gmail.com>
References: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
In-Reply-To: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797057272; l=856;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=uLYeYYHt4KbX8W/j5ehScX3PgjD61oFgnC9O7lPpcQU=;
 b=ldLa4jeIQgSnmI2KO9cRYxRGwIUnT0UtQ5geR8EpqJVLj+rezmrDfzPftdRlXMsL0BbFPa6Xt
 ovXgqOzaGwoAW32vefhrBNNpr7cXLFm+gkwHeKNev5RpiJrzIHJGG2w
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
index 2f49dfb82fa2..4945e796d158 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6919,6 +6919,13 @@ S:	Maintained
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


