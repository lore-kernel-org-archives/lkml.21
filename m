Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796255773;
	b=bfJy4mimtKcRo3px50/j0Zctq4Idea3Kwg3nDyCgrz6UEtreXG+2DWmVS33E9DnrPxx+
	 HO6jlRgipnQe2CPrkb31WJqqbmk4v7HPjLRcwefEWKAxJVITnOReVVpVfWKJiHjsJkoo4
	 XdtWjbHd+KAOJ5vzZ8npqzW+61cq3ax5m6ybFVp+C15o7mQDSxpL2WIcpM5iQJY2psHhI
	 lyUZ5nMOF0oH+LZ7Oe01Rn4R2c9Y74Di0yNt1U3efiU4hrLAaI3o62vhv0/8hdlxBWZHa
	 ApF5FVJLf0S7ZM9XcB+RsVg9BfMjnDPetWc5swK3kAn6KCrAcXi00768nqFBz3ICwEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255773;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hVQZUeaOFBv2OQm20I6mmuwPIV1JZ6C3Xo4OIxrE3BQ=;
	b=A9KkoOJd9Fi6erBme94QLNQ4+lA5qZ9v3U1KkVGWcNvVAXULll2WBCOmOmRH3jaS8MUo
	 EsvpLioewi7tjbuHzMp3DM+7SucjQlMFXQsTR+5TNt1rLXcqvuayB7Gq5F+BUTpxOG51a
	 cf7Rpdb+O+TbP9B+lRcFUcBUKxzoZRbcLG4E8C2nsF+gzJi7MadhUUiPRfMfycQbTdxCc
	 v5fw/IoUBGEekPXFqQNQH2QbUmFhxuHy3iiBaPEKn/sqXc+9/EdyYqLUONWXdjm3VQD/e
	 JjXB1QE6YeMUCejkd4ramvnm8/jJZDcKrwy/xED+UMtBZArqdeVkIU/3fQSvwYoFbGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrYoSIuW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A42E606A322;
	Wed,  2 Dec 2026 23:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrYoSIuW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796255773;
	b=ma/ECkHn6z9XE5oYS/qHPWtujLxh8CE1GkoSglapOWqNJnB3LL71Iv1okZGiD8MhfGMt
	 08l1z/+AU/eY9ZIbdsZrbkS0W5n7hwP1meyh5uoBExEFInVBGl62c5zMlgSrRoDNWgr12
	 PtuLaLbhUtVzs/YPDd2bB719bk952yakbWCdWgzq3/9kE/GU98seVdookq51WplRX1Q5z
	 nL90zzleLnV34chq3yffQZRZeK9rQjKpzlWnLDvnHGdFECi76cVTCMMX3ocQvLVBqRvwn
	 bbLNO/deNljM9Q2m102QNdNNI9JtJWBgAEDFfzRjCEwyS7k+ngGpg7FCY/BfH4tdxcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796255773;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hVQZUeaOFBv2OQm20I6mmuwPIV1JZ6C3Xo4OIxrE3BQ=;
	b=BWH/PvPowUoT/HqwFgaTektZ0kM6+S4D3wh/g2cDeV0XYZmIHxMysroL99qQCNeH4UC8
	 lsyNspVQUfadnQc1OAD0V7QxIbW6A0JZTsXfAFeASco0vgMo1H9pEbIFRgQcdROgsVk4L
	 4DIVbd47zOhQPzXQ2WxMQvjXBMNL6/Rn/DYRb+irKkppxwZR9gumTPbIcvMm7dKABV8qP
	 dRIQ4/jNKvwrlGqi3zBaiOLDTe7Tet/2x9NfGANRZGmgQpnvN9SQXmlsoqPLUaOAdZeWH
	 jUuO8Ikdoc83WMy857VJihnE7i1tKcpwhFCGu3DTxS3fM76ZeLAX098LKV+oD85McCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4D7011F000C1;
	Wed,  2 Dec 2026 23:55:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796255772;
	bh=hVQZUeaOFBv2OQm20I6mmuwPIV1JZ6C3Xo4OIxrE3BQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TrYoSIuW9YYy7GItfOPSTVFOZNco0gBJtj4m5JfBN1tbQJJW6r+kAYPLCcKs05ucS
	 RHjZDYXPNwKaL67l8nHSiSHxPmFeG3wk5BNf3R1j5txBC0YW0spV3Qtm+Df9zvr7NR
	 VURr8dqrtm0zKKqLK0I/iM08vMpEoCo1uFPSz3f9W/VmfMeEJjZG4QKZ2ZVtAl9z69
	 OaLGGN5LvBXRgtV1AvVQ6beM9qnDxwbTjPD+5716bjabRqEBd+LhlL4xs5rX1uHGKy
	 LbVjM+20D49zYXDMeOatGRamTartU+xN2bHuga99kJrHTv63F5Z2jx9FNZABTPY2jd
	 8qlTgxpiHeAJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C3C784F6F0;
	Wed,  2 Dec 2026 23:55:54 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 02:55:55 +0300
Subject: [PATCH net-next v7 3/3] MAINTAINERS: Add CS7542 network engine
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
Message-Id: <20261203-b4-cs7542-ethernet-v7-3-5d9a6ff7bc96@gmail.com>
References: <20261203-b4-cs7542-ethernet-v7-0-5d9a6ff7bc96@gmail.com>
In-Reply-To: <20261203-b4-cs7542-ethernet-v7-0-5d9a6ff7bc96@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796255752; l=937;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=DBRJjVV3hiiIbRTZ8foq3X1SNngfkVeImNSp0P0VJEI=;
 b=oLpovj1Xk9rBq0jt4CkyAsfV5wrIDNQcOIsPEMRFxsiGY+dc/qj79HQd3ixAxNNcZdev5ya4P
 92K1EzTEqMgBWfVTBqnXSuFwbOPxnG8SikDU1Q2ITvBQ1+Bqby7eNGD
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
index 703e95e83..53d482457 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2961,6 +2961,13 @@ F:	drivers/reset/reset-cs7542.c
 F:	include/dt-bindings/clock/cortina,cs7542-clock.h
 F:	include/dt-bindings/reset/cortina,cs7542-reset.h
 
+ARM/CORTINA SYSTEMS CS7542 NETWORK ENGINE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
+F:	drivers/net/ethernet/cortina/cs752x_*
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>

-- 
2.53.0


