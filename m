Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797096067;
	b=c1SHHzeA+4yA7UYu80aKFM3RQhh5mFYgMwO81eOlSqm6zDhUUUt4zIZawSUugAqTBoBY
	 8A1BaHtJQqtmyXAnKFWI4EzGzZcHLJw/I9cPHZ8ZYm8XVZAgfgO8fYxd9IAKoQEgM52KM
	 XlaGt14dc8D4iSUpmsJ6KudX3i5r7pHEsORMlAq//NEvvnsN4ZbmNTdsvnPGZz41vzcO+
	 +cSoEXwFXKxwEF4AHrSI0rDzODFoFsnevfR+z2ZSEZfKw7JE+6NuDJjBChOt7aGF9o4X4
	 EjFN+xPFez4hurtcfkioKGYBZ78XmrPer3f4mV5+s/VHuvdnXIg7gvQjmtrQkWbsoDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096067;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dl6D0who1j7qq9fFubpqzR2c4sX9PEVq3rn3j3HebEI=;
	b=BQkJP1PBSZw5CfpRwLs81TjFWeuDsl047KIkbXC6GDeSNII9gN4Y/chhWSrtWj3xi0LC
	 W5XQ/oumTOQXWT3CUcIQY0cbmQ6DkuUXRxLt13wiBH0o2V8nqjHB2zToYerB0+/I+VX7w
	 SdFhOh93Izp/+CUmMttQuCxQgQoYxQuOq0d482Xk15086qKB+TD7MHq2GWhCHXFK0sLZR
	 QMeJ7wXqO1wOzDvpWxl0pDSXpCHQoq1mI51QQsZpmTOhHtHGpjnAObd40lM8RdTJVNK+Z
	 0hSZRqCwphbVjVP7qhLfkGMZbBHe/vysvTUS4vrka0tLoU4cklcwbyXRWHyerxeduAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQg8KX3a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F0B606A6A9;
	Sat, 12 Dec 2026 17:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQg8KX3a
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797096067;
	b=2VlJypCkYJ6kjYgtAteh3p3Is/5jYL5h6U6TFdKI3JeYrU280/pL0EgzSDj9CJh7bK9R
	 DY0u5R8kf7kRHGUkEvdSMwZ397qstI/sZMLviFpcvfxS/VO20c0vvcq3rhIvnWNG114y1
	 14AoeXJ6IUdDNHEMXeNAV9RsP94mN636kQk84GQmCihNJ3dAE5D1FEVoF1GIxAzDvYOAA
	 nqCOrCJMdZxUmaUlQLlw66Ey0fXB0PGE4r9h0bTutaosXEDy4OrIWMajKbtWicfLJBrJV
	 Qvsp2eOiI9AE12tLDL3D800ofW2CCv/ftvxluCsxHiHcN1AjMIu2zUNwIbVfZErsziw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797096067;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dl6D0who1j7qq9fFubpqzR2c4sX9PEVq3rn3j3HebEI=;
	b=wRgqRhUhBZjk0MpYqMX/yZExLTAyFVRzxYka13yIw7p0seKCu3B+thd9bSL26ewSa54y
	 2taEavT4PZPCfSSpEiH9spSr9f1h9nlkvrSSNyC8PNNFNK/fMuAhhDTUmjpBlFgjrqbGe
	 xbELl+XSvDAMcYBq/9UFhOaHlVQLB5hYJUKVCfzWA/q0jTDykv6FBzN+F94VFEXxz1liz
	 q7OT888DMEDAEPUFezTzmSqdsWEyysBlwSQrhVf7cROxZLw1mw6331VwVEc9ky7VumgnB
	 MDlQqo4IhZB65IQoZFqV2FQZ0RgulEbChzzF2b1Wy3M8tjUsC1zm89Fcb1Yzy6OOM+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C5A2B1F01567;
	Sat, 12 Dec 2026 17:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797096067;
	bh=Dl6D0who1j7qq9fFubpqzR2c4sX9PEVq3rn3j3HebEI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WQg8KX3aRXAx82uJohrGqJlJnkjj9OjoFmfAyHT8OrU013fRAkfnuOyECmAFvTBF+
	 xYuDV1ATr7NDLH12IuqKhDbVHLsyS6pq3cobV0qEiEQ+FpY8YvQ1NIPfqtZyWgppqk
	 cBXWrLoTFiFqm7p1eYyqlCtS/cX4TRTsofTCA9g8W/fjAM6DhUm+mknmsCnU+SDd8o
	 a9nRjbDFlpameh71RsoFef8ns04JN0V9JwFPBeRnmFurKIzNyTbAmqehVJb6t9CLo+
	 xJ8KEgYpQBPUDWKnMc3VhISIgYfsvx9tLvCQcaEiH515f8IoLFfp6VwrgTwoPUqCOT
	 6TDJ6LsB7ujVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C95C52FCF;
	Sat, 12 Dec 2026 17:21:04 +0000 (UTC)
From: Shashwath via B4 Relay <devnull+shashwath.manjunath.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 09:20:33 -0800
Subject: [PATCH 6/6] ARM: dts: apple: Fix PMD alignment, chosen
 framebuffer, and aic1 example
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
Message-Id: <20261212-b4-n94ap-dts-v1-6-0d0516171be4@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-0d0516171be4@gmail.com>
In-Reply-To: <20261212-b4-n94ap-dts-v1-0-0d0516171be4@gmail.com>
To: robh@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org
Cc: Shashwath <shashwath.manjunath@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797096037; l=3368;
 i=shashwath.manjunath@gmail.com; s=20261212; h=from:subject:message-id;
 bh=LXgyKOyjQLHF/VHn4b6TArEiG9o2SfdDMRIuSTyO46M=;
 b=xLegTWmC+7xtdCRcxrEOR9yljcVWJgbzuRBv+ZYt5v8/ezbcvxGcYKuEJHQ8e7XeWk+Yf7Hrd
 Awq1lby01CZAEkBQSsekk7burbtfpA3xCNIFWV36o6m2ttnRLA0Ebwo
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
 .../bindings/interrupt-controller/apple,aic1.yaml  |  2 +-
 arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts      | 37 ++++++++++------------
 2 files changed, 17 insertions(+), 22 deletions(-)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml
index 17aa2c616..e31081de6 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml
@@ -48,7 +48,7 @@ examples:
         #size-cells = <1>;
 
         aic: interrupt-controller@f200000 {
-            compatible = "aic,1";
+            compatible = "apple,aic1";
             reg = <0xf200000 0x10000>;
             interrupt-controller;
             #interrupt-cells = <1>;
diff --git a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
index d8e577ece..be1a61149 100644
--- a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
+++ b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
@@ -79,17 +79,25 @@ chosen {
 		 * device.  earlycon on the 30-pin connector's UART0: that is
 		 * the only console until the panel and the USB gadget are up.
 		 */
-		bootargs = "earlycon=s3c6400,0x32500000 keep_bootcon lpj=5000000 root=/dev/ram0 rw rootwait panic=10 loglevel=8 ignore_loglevel g_cdc.host_addr=02:94:00:00:00:01 g_cdc.dev_addr=02:94:00:00:00:02 iomem=relaxed";
-		/* the loader patches both (scripts/assemble.py) */
-		linux,initrd-start = <0x88000000>;
-		linux,initrd-end   = <0x88000000>;
+		bootargs = "console=ttySAC0,115200n8";
+
+		framebuffer@9f8f4000 {
+			compatible = "simple-framebuffer";
+			reg = <0x9f8f4000 0x258000>;
+			width = <640>;
+			height = <960>;
+			stride = <2560>;
+			format = "a8r8g8b8";
+			memory-region = <&fb_region>;
+			status = "okay";
+		};
 	};
 
 	/* 512 MiB from 0x80000000; the framebuffer iBoot leaves sits above
 	 * this, at the top of DRAM. */
 	memory@80000000 {
 		device_type = "memory";
-		reg = <0x80000000 0x1f6fc000>;
+		reg = <0x80000000 0x1f8f4000>;
 	};
 
 	reserved-memory {
@@ -105,26 +113,13 @@ fb_region: framebuffer@9f8f4000 {
 		};
 
 		/* a core leaves reset at physical 0, an alias of this page;
-		 * platsmp.c keeps its trampoline here */
+		 * platsmp.c keeps its trampoline here (2 MiB PMD-aligned) */
 		cpu_reset_page: cpu-reset@80000000 {
-			reg = <0x80000000 0x1000>;
+			reg = <0x80000000 0x200000>;
 			no-map;
 		};
 	};
 
-	/* iBoot's scanout, as it leaves it: the 4S's panel is portrait
-	 * 640x960, one line 640 x 4 bytes, at the controller's own base. */
-	framebuffer0: framebuffer@9f8f4000 {
-		compatible = "simple-framebuffer";
-		reg = <0x9f8f4000 0x258000>;
-		width = <640>;
-		height = <960>;
-		stride = <2560>;
-		format = "a8r8g8b8";
-		memory-region = <&fb_region>;
-		status = "okay";
-	};
-
 	cpus {
 		#address-cells = <1>;
 		#size-cells = <0>;
@@ -156,7 +151,7 @@ cpu1: cpu@901 {
 	 */
 	l2: cache-controller@3e000000 {
 		compatible = "arm,pl310-cache";
-		reg = <0x3e000000 0x1000>, <0x3fd00000 0x2000>;
+		reg = <0x3e000000 0x1000>;
 		cache-unified;
 		cache-level = <2>;
 		arm,tag-latency = <2 2 1>;

-- 
Git-157)


