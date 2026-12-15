Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374867;
	b=WuuUarXQoAfrMoA0YLKmQ4KjarsRE4eKMjpweA5vGxQxc8b9u01Oav117GSu401/THP8
	 EResafv4OmyEwVc0XE1i3O0G1I0OPTRYUKFGDBln2pdJ4zEdaDFBJArMnB07kTnMDf6Eq
	 li3BHvYkLrlrxEZhgTE1BC/sYqXV3640ujSNkkU6RRPsT3Byeh3shvh42gRgJRpQ+/0mU
	 D4TM31Mfdp8AzHscaMZKBeBAYjzRwEgp5SOJMUoCONnKg5DPnM8620UKbdDTKiJEuBVDP
	 dLWOSVs7kYmNO/UqOWt0CFRgL1N5zcdP7H3fPRo0DJITL8UvUeHl4aBCPPDVYslq6RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=74HOKxU9plRYRs7MVi3C/lvcHLXL/ahJbBCFfVS2i8g=;
	b=0bN72W1CKFKbWnsg3380RrDIzAJy6sTTVCl693Bwvd/GAyn+ldkNRnkDuR8CciLCUUw5
	 QFz+PToY1CSak/dTtJc8wfup9VfkqLzDe10xswmUQGCwiie27tBmxJXJfUm7vgO1TsbOx
	 XjQQg+aC587xHR55MIwOZHUqlVZi+2rjTUbxpTDeeHpt5uGIm1I8NzqsOxyeur2n3N63a
	 LW+KnRQ99TuUDmczzqvPtr8SLsfEYDbHXBOcfj9B3gNpTCbv0P8Ps7UiMLRuP7US8oCrc
	 FXxQWYqve4nSI6fwOx03ipRYrXPDGF+e/C9EoRMDwNLdjVg/5ykHAhnLcbPEg3WogbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0F+7oLY;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8D7606A334
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D8D7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0F+7oLY
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so11190875e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374865; x=1797979665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=74HOKxU9plRYRs7MVi3C/lvcHLXL/ahJbBCFfVS2i8g=;
        b=L0F+7oLYa++wBNczyOFugoXE+g81z0ZVmt7i7DUWCq5vSX/WE2Y4fDgjJ6QyTyzKwU
         zGnpJ9fAjgJvHSTiIuUkC3v6jyOWfbqsceM3MtMsgMiGJtuQ0pftlfbAw+Csjoy266jw
         vURSKpvzmFGlYpX8JFVJhPVdWdts2svwC9NYPQUiaT+ZbT0SJZvYOfg/CGZcXVhmSzxi
         Yh8a5TCufKG/Dm+PpTLDYBLh2C6ZLvALlodqrOj+CPJdhBWlpoz6c8KNoBTedtVcsjAo
         N9DL/xkuCjjl4W+/EOTYUfWC7ybBlOcCbZfXxPAsMZkK+IJm9u+A/D4UierDsprRXwXV
         FZaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374865; x=1797979665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=74HOKxU9plRYRs7MVi3C/lvcHLXL/ahJbBCFfVS2i8g=;
        b=2XZlNrAeeXQl/GBVAuzkpicgPo7Jn9vTUTksdfIrXiNG48F4TjNLdyUrOLrSW1Papp
         TqxIT0BPMZK+cPTR/B8Uf1+rfQ865kClwK+uxJw2spvtgMn07C3WIEfZ+jeGsxl2Lv6Y
         anPdwXbZTPvjm1W+se+Y62JjqZ9aC9foCDRAoJsIzSWl44SBqoChqyZOaNcjHopCcCAy
         pDcJS5+nAymkPGHgG8na0yHS80cC8H6dOfPBdp/I/yhQ9Es4cLlSV9hVVZ85xZ+/wXLE
         UfDo32DKFCxrexn+c6IkZxpgXNEKl1Ewfr85QhCD4GUEGNDSCT1suIBuDFUTyQb2Nw2u
         ltXg==
X-Forwarded-Encrypted: i=1; AL+hErHAkjIX+uhNf8D4rwuqTK5ybJBKk43zBIQFkrvnjrHqz0PkNrokmvvL9w/lDxRCfmJePXQzmfhD9NMT19o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc92/w3jFu+kG2uwzhFjMv8tiRYbuZyQ9pUBheprzi9QjOqj/A
	evWlHMA4UMNJ3vTmU0VzTo/bqnSHD4sX6PbMzMi07+8aZbAyhvQTwdO+wjVPCNMT
X-Gm-Gg: AZFdTZdoNlPksXgxr88Nax8rf/tIETzdZ1gC2k6pCo0sRsLfs/Z1bc8+oFYxj7tUIf4
	yhALKU/z3gqq0JEIjpLyHfb4Tk3yTt2o6tUi45aHNp6FRXsMIsZPwmeoSL6RoptjB6FYqub5zAa
	R0iVwHKGpyQVQiyq65ev4dRcSJ9tM9z+IkGyFyt9NoSfw8lcL/IAvf+DJtWUBEYaTT3+Oblh3Nx
	YZyPokdtMklk53EysuIOvPk1v2B76Uf9HiE6D361pTxG0fHcUcEtwTT6FCNHm692kSr0EvzELBn
	qxArw2u05up8xWzFy+fxTqjeR92Hm0mQbcvmA+8leN//POjfJWsxOceLjBP6MAup2GBuTsi/2sR
	Lj1A1/8odmxHLTCRafSui9tatBnXhgnxSrfkiAxcZ7xpU8Ay2IZkNeUXz7cIoezBlzUVZUzNJRd
	2Z/i6wlqsukLc4woHRgJWHN+M+FsXzQXp+6eZoizyUR7ShZH4f+piLMIuPVIq40QyYzHt1A1em0
	N+UF9jjryd+Wi9UDuQX1RDbM/VrYFfVsAWACTUIK1buCQHqLEr+0HQaGaxpmRP+ztI5Q8u8YZMx
	1FEpsN5n5wBT7YTr+6UcvU1FPQ==
X-Received: by 2002:a05:600c:a47:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bd936cc78bmr7364115e9.23.1797374864961;
        Tue, 15 Dec 2026 14:47:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848b04csm1455179f8f.3.2026.12.15.14.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:47:44 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v5 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
Date: Tue, 15 Dec 2026 23:47:37 +0100
Message-ID: <20261215224738.191955-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224738.191955-1-wafgo01@gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the watchdog and the MDIO controller. The watchdog is a separate
block at 0x480, like on the other BCMBCA SoCs. Reboot is done by the
watchdog.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
Reviewed-by: William Zhang <william.zhang@broadcom.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..acaa19bc858d 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,14 @@ psci {
 		method = "smc";
 	};
 
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -126,6 +134,11 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		watchdog@480 {
+			compatible = "brcm,bcm6345-wdt";
+			reg = <0x480 0x10>;
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1

