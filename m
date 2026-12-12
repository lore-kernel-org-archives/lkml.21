Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797100757;
	b=tnkvudoluoEHzvYAsTCp9tHY71MTZMdZiT0uuMLDOgfQyzJinbuLiARFBHDz2x90obOD
	 PpM+V8xGzz5JQBq56pb8w17m4GrlQ6MF9or6TFIgrE1jD8e+aBL07lF688c8EjwrI7/yb
	 r/tCfDey394LEIcltQjpt05r2DK4GU29VbhRozBIefAonFiKwsZk0AmBvA7III3O0WKSX
	 3ozec1SXk0BcloT9xk7U5LoUEukfzEUBJbIyAU1ZAacj54cCUj2wwJo6Yj2R+ptMLKiZ6
	 1CNyGZyCQv9rf4TDEx0s0Ra35G3myZs1XbbKIRQ73tkwQwQc8FJaCC3TDlPQ5iNZaqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100757;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wx6rY4GduOiWk+qSSGXc5LnOhAjsKC/EafTjT/hdyCg=;
	b=fBXjVnx9Iz5qUHadVd20hALjPxLyUjjAaGcBokf6UGgkh1W2S/6poGm3em54ijS+wcKQ
	 05XqBnueZLuuZyW54GNanGvQBzNUkC1ufrfZUyGJYXvmD4I/8msO+PqVef3MO9qLaN+17
	 Cx1eWzTjeTZ1sf1H15jme4r3iPjTi3LENNO98cTAf5vxa5DT1Tcq1kdWsbvtcZRzHjyKD
	 aXdRp0CeKY8LtM+vkk2c9L/fez51IxCR589nGABKFUxZRB928xerFB+d3+CQKjDpYHDyG
	 yTLAzSt63SGNKDY5BkfCxooatk1guu3hpMSVPDp0oaOJ95EBbucTPkjlwkiQ/Wud95g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OdHe/hWa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8E1606A684;
	Sat, 12 Dec 2026 18:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdHe/hWa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797100757;
	b=tC8w8BBJ3HLiDBGJkCNfq5SBaTBDUd0MTvXcxndcn7/1ILOh8Nfl3sTj9AvvutLTVRCZ
	 e6PZa/dZD1wt8Z9fgk3Qnw2aygLSxK7rHNgJOOQFL103vTEhss2FIU5zUJguIMicLUqa8
	 kw3BFCJPfEBWmzQgyAZBa7VVM7IoFRTWdEuFWbSQU6ozgleMCFNwJeYPV4BUPKACqkrRD
	 DDAOC+BGNVcn51etwobPoE3Q2d2a2nBuLIGpyh+U9iLG3CEvDUDZX+nPO7YCR6r51UAfW
	 78GUPkHYreXwPWUsaJMHeAY6tGJPCYPjlhSLjeC/G9TXj4AUfmRQ4qXTKlutnrlWFsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797100757;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wx6rY4GduOiWk+qSSGXc5LnOhAjsKC/EafTjT/hdyCg=;
	b=JR9OXJ06N6NZyxzPCs/B1hkvEP7UMyl6a+rglj+biibyzc9e12wyjlAmR6Dl4ML3CLAR
	 wIm1O+BU49I8buO5n3dL1+M8rVWlQrWGBmgehe0pmJLPQKp8/J9zDgA/7vWQFsQHznVoY
	 gGshgGJ1yvRiVQ5TxJ/vCf/kcpXFHRHI3q0gHZPM+wcH/rSrgyX7+BeLB23cuE1Rr6ntd
	 qoKM1QSuvWP/zi0VyFMu9ZC++eTrsomDu0HxCz0OYP4inSeIiuBe0/b5b/Aq5wzZeSwq5
	 NK+o4FmNdmyHXJWynq4E/CVb1zTOmUB4Vq7pFPnEX2bP2K1OwGsgYLwrP0kzHLsR8mg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D92721F01566;
	Sat, 12 Dec 2026 18:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100757;
	bh=wx6rY4GduOiWk+qSSGXc5LnOhAjsKC/EafTjT/hdyCg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OdHe/hWa4qCu7zdhrgtKILl/9xpsOMO+lzN7se/+8zvZXjd2IbBz2EEAE+bYA4zQp
	 Xq42WXHLGheLBT/IUmotnaw7uZ+THFjwF7zN3sRycOdlc/29rg0BB6y+R0Xetj/FEn
	 zdJb+mp+JjMKfAfVHTA9uIhjopoJG8hkTCuHRFKmPtZuhSzxLDy4mCV+biVG3RiAz0
	 N3ZKkBkmR7mQndhI6AuSWrirbV2ROysTmeH6MGLzg9WUht2+/IQyrpPqvwJJ0jpwns
	 of+asa1XknyxANLrVr+ORN8P/iyU838I7R0/toUV+Howh+gmhB+vfFrj3MwicWj9Wv
	 4D3pJ+1H8Id1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 676485301B;
	Sat, 12 Dec 2026 18:39:16 +0000 (UTC)
From: Shashwath via B4 Relay <devnull+shashwath.manjunath.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 10:39:08 -0800
Subject: [PATCH 4/4] ARM: dts: apple: Fix cpu-reset, uart0, gyro@68, and
 Makefile SPDX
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
Message-Id: <20261212-b4-n94ap-dts-v1-4-4b9006995990@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-4b9006995990@gmail.com>
In-Reply-To: <20261212-b4-n94ap-dts-v1-0-4b9006995990@gmail.com>
To: conor+dt@kernel.org, robh@kernel.org, krzk+dt@kernel.org
Cc: Shashwath <shashwath.manjunath@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797100749; l=2678;
 i=shashwath.manjunath@gmail.com; s=20261212; h=from:subject:message-id;
 bh=Ki9VIqx9HRcSX+MTwLXLUalGitQCIM+ttu4FWLGkBec=;
 b=0AimBC4+n7YKQ7dzrCxOG/gQv01sO72KZDA5wNtoPwSYQ8D++XU8u6fughA95mxOsg6JGW6bM
 U7DNgt8P4plBqpNkLAOmxC9dV67rllSLhc0eBz73RhgzkZldG43Z82P
X-Developer-Key: i=shashwath.manjunath@gmail.com; a=ed25519;
 pk=OqQm/YEIYLuONoRtwHHf3VSE6Jg4wn21ww0OWzg6Wgg=
X-Endpoint-Received: by B4 Relay for shashwath.manjunath@gmail.com/20261212
 with auth_id=1852
X-Original-From: Shashwath <shashwath.manjunath@gmail.com>
Reply-To: shashwath.manjunath@gmail.com
Content-Transfer-Encoding: 7bit

From: Shashwath <shashwath.manjunath@gmail.com>

Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>
---
 .../devicetree/bindings/serial/apple,s5l-uart.yaml  | 21 ---------------------
 arch/arm/boot/dts/apple/Makefile                    |  1 +
 arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts       | 10 +++++-----
 3 files changed, 6 insertions(+), 26 deletions(-)

diff --git a/Documentation/devicetree/bindings/serial/apple,s5l-uart.yaml b/Documentation/devicetree/bindings/serial/apple,s5l-uart.yaml
deleted file mode 100644
index 12b8e9f46..000000000
--- a/Documentation/devicetree/bindings/serial/apple,s5l-uart.yaml
+++ /dev/null
@@ -1,21 +0,0 @@
-# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
-%YAML 1.2
----
-$id: http://devicetree.org/schemas/serial/apple,s5l-uart.yaml#
-$schema: http://devicetree.org/meta-schemas/core.yaml#
-
-title: Apple S5L UART Controller
-
-maintainers:
-  - Shashwath <shashwath.manjunath@gmail.com>
-
-properties:
-  compatible:
-    enum:
-      - apple,s5l8940x-uart
-      - apple,s5l-uart
-
-required:
-  - compatible
-
-additionalProperties: true
diff --git a/arch/arm/boot/dts/apple/Makefile b/arch/arm/boot/dts/apple/Makefile
index 39958e03c..33bc97a62 100644
--- a/arch/arm/boot/dts/apple/Makefile
+++ b/arch/arm/boot/dts/apple/Makefile
@@ -1 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_ARCH_APPLE_S5L) += s5l8940x-iphone4s.dtb
diff --git a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
index 893e8b112..18fa53d5c 100644
--- a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
+++ b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
@@ -111,8 +111,7 @@ fb_region: framebuffer@9f8f4000 {
 		/* a core leaves reset at physical 0, an alias of this page;
 		 * platsmp.c keeps its trampoline here (2 MiB PMD-aligned) */
 		cpu_reset_page: cpu-reset@80000000 {
-			reg = <0x80000000 0x200000>;
-			no-map;
+			reg = <0x80000000 0x1000>;
 		};
 	};
 
@@ -309,7 +308,8 @@ battery: hdq@2a00000 {
 		/* UART0: the 30-pin connector's serial console (ADT uart0,
 		 * "boot-console"). */
 		uart0: serial@2500000 {
-			compatible = "apple,s5l-uart", "samsung,s3c6400-uart";
+			compatible = "apple,s5l8940x-uart", "apple,s5l-uart",
+				     "samsung,s3c6400-uart";
 			reg = <0x2500000 0x1000>;
 			interrupts = <21>;
 			clocks = <&uart_clk>, <&uart_clk>;
@@ -780,9 +780,9 @@ accelerometer@19 {
 					       "0", "0", "1";
 			};
 
-			gyro@6a {
+			gyro@68 {
 				compatible = "st,l3g4200d-gyro";
-				reg = <0x6a>;
+				reg = <0x68>;
 				mount-matrix = "1", "0", "0",
 					       "0", "1", "0",
 					       "0", "0", "1";

-- 
Git-157)


