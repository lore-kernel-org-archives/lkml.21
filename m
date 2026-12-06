Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585737;
	b=hze+VX8iG1llIX2rAO73q3F6IzS0UBhSPB7Q2kehiBUW9MaIW3T44bv5O3WJe2SKIjsN
	 /fGZcvJD1nhqImkdyFo05h+iaggxQwDyOY92C0uGCsvsQbRCZ+KOxjFVH0lrqi15KZtv6
	 I38hq82zqjpx95jd68tkxkI04QXBntPPNjgkFiPuqmksbbGS61922kS8fd6XEQWP8T0E4
	 bBJfxO1MUtlu9z20lU7M5Squr8eoC6ZAfvsxf3aF3NQlp0h1mhwnTfisB6nUJq0ZCuhzi
	 uPTXG0zcWzxBUUxkoXyUHESSabQNlT2ZeyrGzGty27Ot6nnhc5T+/IXCQaF1Y/aWezA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i3Sw3xYvPwsa8TT/aksj+dolgqgrEHIy4y4rkaC/qpI=;
	b=Kps/QiYkuK2b1anzBY12Q3G3BiWwP69LXWPNJufD+v9X8IzE37/981A3NTF8Z0aJm2rw
	 GqqLKH5DvArC3tHizW1b84KFo4mg/xmXDdmUOsQ5dFN15ueNcdl4YyKf3Y5X1xeaI30zf
	 cIAsV2W8jLakuzYcYtK2cSVtwxPRm8F3wNEKLFlZAjkzg4L03ZvcgIsRWRN16Ugp0zu+Q
	 mB1eO9bfda9Idh4jZWpLv8BjDk7eFtmmxwq0lIzjSy1yKrutwpvx7V+XEWpRg+RUrx3O+
	 Vy0DA1QfNR/G5FQSX1MgHJ/mrtK5jRTedO8Uu8mDhVvFLOngci7Eh3OJ+tIeEd+WyxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhVjH3k0;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7A9606A333
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7A9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhVjH3k0
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-49412eb1474so1370640f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585735; x=1797190535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3Sw3xYvPwsa8TT/aksj+dolgqgrEHIy4y4rkaC/qpI=;
        b=WhVjH3k0Ds/HVBtrvwiZjrLdFhXhc3i8ZwKwTLb7sQLsN5GVg7oxlt026vGRYWCaZv
         D3gZQRqJLyXO544f/mt62wK6Wz7uPIfrixREY4s0nvIwjScdPFKNYrMP6u94xabAEe11
         i7QD4f3KRPW34VE+SfEqiWPi38I9ly5i4xbLwO39LJ8Ueb4iVFU/WMoau5YVyNzDrwei
         KhW2hasH202or5D3W4ErQqH+tv35POsobfr7bbUubf8y0PMvUETyhC78TJJymczCwtbG
         KPAsQxmvhhDjuU15QgAPW4bfQXVBycMBm02paivxJaY/aZYfv19I/EztR/m301DMXDII
         c1NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585735; x=1797190535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3Sw3xYvPwsa8TT/aksj+dolgqgrEHIy4y4rkaC/qpI=;
        b=O2/zHlqI6m4/wPTkYL6xlcTqoRzgutMP1w1dclwtrpuyLkSrIIHXaL0dWciF2HPUpJ
         gzw7QEsjJBHow49Qg2iumrqe0LjS8HdG81bqVq4CVL/GBEH/yq3vZEINQHbBp2zSp4gg
         rD2+WfndRMCGRnQQeIZdxsVlIM7gUamgASrS+SFRUvt86L38PfqdsbU+C4ngPWfm3nlZ
         RI/LysQUbr0aHaeeVnED+F5sPIJrCdU6JgSjQhMgaY1kROYmXRM98JPldp6e64/b1hJ+
         3KHq6ClCJrBTe4A8l2Y6RiyoBSdT7+SAfKkOqRMKkK6BYD5vNw2IA1oy2FgyXyraky3d
         pGTQ==
X-Forwarded-Encrypted: i=1; AL+hErGvQzwcisWmfmdxSOONLooUiWeIf/9DRuesYJM/TGAZeAjrzG3lr7xgEoQlPgK0nBlhemNA/pkG/CYKbmc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGKFLZq1l5nd1lPMtLos6iZgxxt/GeM4ryqPOtJiywzmyCJuto
	hSx2WwQWq8rd6E30DJEnJbPjk5dPuyBYtiTkwrYqEQgjCr1z2YZ5Aj0x
X-Gm-Gg: AZFdTZfmQHsXTDFIEXT94ksHHeM7vEYu17PhxPQmik9O21ch+KjCABhIqJF4ijonHe6
	lzqkHm9mYQzsUr5qk/M/3mUIdpMqmP2oO34tuiMwDxBFNxmPtYCeeyuk1ZaH6fk9A2OO4YwMeq/
	+fbiU10xACaZxuxzYWbv/yB/p8biqGL7NabpQp9t1SBdCFqdkNKgtbtDX3ps3d6JKtPkErcYfm3
	wgw+BlV3wXWgR3SAyJ68dNO7kZoyDdcQF2dSLvZ1Re37n+kFMzTCNyt6sUnWLx17tFaGFS+8I//
	rasi730W2wHhiIj2obO8qAdBfzDl7Ebz0Blgs21jJBf2PlAEcdx2dit6xzZ96kmEtHT21VvjXd8
	/Q9Clq7Iyar7NysXm+xDdxRchUni/py+uSAHdLdEhSNcXXAoR0L0xx7PlL4jDsVqI7zsV/El38l
	i1vtte4JoqQbjL4k7FurBZKOxOIrpKT2LHAG3JDdsrq60cejkwfdmI3AsRDFa4ony3ri9ovLXK7
	v+RyO1rk4xvxxENYkVH1ZxT4SaUoJ7SnU0xKthLqyVVSpTkycl/vqGemuuKVtfzhLpvq9UxKtXW
	BRYIZjGOiCdJv6s5yPCCtHIYsMYY2bSGivsmIKqeaar8CL4=
X-Received: by 2002:adf:e19a:0:b0:4bc:9b4e:62a0 with SMTP id ffacd0b85a97d-4d1ea4b2cbemr16296059f8f.32.1796585735510;
        Sun, 06 Dec 2026 11:35:35 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm19731292f8f.37.2026.12.06.11.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:35 -0800 (PST)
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
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 2/4] ARM: dts: broadcom: bcm47622: Add TWD, reboot and MDIO
Date: Sun,  6 Dec 2026 20:35:26 +0100
Message-ID: <20261206193528.136838-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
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

Add timer/watchdog block, reboot via its soft reset bit and the MDIO
controller.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 29 ++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..df341bc7595b 100644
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
@@ -126,6 +134,27 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		twd: timer-mfd@400 {
+			compatible = "brcm,bcm47622-twd", "simple-mfd", "syscon";
+			reg = <0x400 0x100>;
+			ranges = <0x0 0x400 0x100>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			watchdog@80 {
+				compatible = "brcm,bcm6345-wdt";
+				reg = <0x80 0xc>;
+			};
+
+			reboot {
+				compatible = "syscon-reboot";
+				offset = <0x8c>;
+				mask = <0x1>;
+				value = <0x1>;
+				priority = <128>;
+			};
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1

