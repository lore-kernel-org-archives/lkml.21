Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161686;
	b=osV9hSW5eK+ObJH7dQdQY7WK1ksH1J0fpTEO2bXILAwaBDN0yc1qqf/rXbVvHKzE6sSW
	 fnrcOACYmlI3DfrXS53U03Isg/ORPF1lSgsNhtVeuUAJ+mYzXcms/o7PfEm7VCk1vrK8e
	 hwZpKV9TGcOk7tqRbjJo4eEmkp1IH15UtHftg/18MgjOW/gQGpO+LjTDHW5g74dvwXHIs
	 HAwlXvoiXDzykB9HYUqsgCHu1DwG9+DgDiW7lFGrkFZasrQY7WWaGPLgDTeJO7xGqNS8w
	 d9B5P+OpeVCE317G39hMi4MPDFDbRQsGJamEOUE4SGl7I7W254ayedt3Pu9oOo5NCuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=;
	b=V9zYg9E87jt+IIpnt/ae8gos6DW2qel8sbb+qD8MXCU/EPU9bwb5UzckitN97X9QGO65
	 1//EonRoO4122C5kt60tBNOTfS09lcHalCMnR/IWs6tsp0XYYLdJ2hEBJIf734hiynQ+C
	 isKoD+wlmyxGl4/RW547C6YPDrbngYFHA5K+tF7zs9UOa0Jk2k2cOZRhy7nHBiYOAxLEH
	 YNCJMz79FVzyMpaPjrVEcrBkVQ5k3FS3knGcDNp3NpPEHtR1Fz0TRFe7jB8QLfUrVXMMz
	 jMsMvKVOrWnnVppQYwrkrN0nW/7Yuq/Qjc8FFnqpnNWGWfb5atMhVw7h9obuFI2eJ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NWU4G/Vz";
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A9660A3804
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A9660A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWU4G/Vz
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe72aso988310a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161684; x=1797766484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=;
        b=NWU4G/VzLfuyIPDBA6i7v4q4Uf/8ysUSmeeRaJmNMK+Et4zlC9n7WqBBdBEVALsQ0y
         RSLKM1h7FeP1AVWsXGW9KiFCVG4NKWXRnhznfmmmIzpESmqpUCRWWZXqcjk5zVJYcBXL
         ldtsVIFYwuqkLag4IQAL0YyJXEcPZvbny8Y8gZW2Qw0lwyGObdb4wfv1SaTHLWEY0h0G
         wBdhheVuEoWLyD+mRXBBx2dz7N3Vti9ZqAjgtUDdRn9RFUzvFrgmOpeO5zA5UAJmh1eE
         UP7BX0XT6PEV7mcRNwDIt2YrXKx8CzCRo/dLxdaWEKg2sANgXgvFHdlKM63fRJ2pNx6R
         loeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161684; x=1797766484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=;
        b=KpPubOT9LzMg4Aol2a2r7okvLzGIieCP6uuts+MF6VBP4DV0fEZsFwq/vrnt2aXDCZ
         iCx6ToochAYhRV7Ivoa1dxTGhvbEsRvAnC5eUi821CqTyLvSi2/U7z5p2g+mg6YYwA+M
         60OU7bROItic1DJyn4dmCKFkbsGJT7npA8zf5wk9AfNbFmAS7860rlRRRnU5VUcFvJVM
         XBrnTx2sr837kLdlpsmonopap+I46TeEuMvtyJIJ6JC+lImLPwwPDxo1MPPv+V5QnudU
         CyMkIp9Oj+Udb6xu63WlE/76Z92Iq3p4QbyzdqWTL57yDQKG5rmsbcgAmSDtCmTgVH4y
         cCOA==
X-Forwarded-Encrypted: i=1; AL+hErFXj3IomafNKbXGfVJtlr0Rs0PUR1lCUZqHgUtY/qkZp8/I5nISpVMHLNJXg7Uk0/KlvkU+ICIK5OKhyZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhQlOAUU6zl9D8x4ADMZeEcWpll/hkuaPFgUbpla1CjECSYe0b
	uCNEx+cPd1mWjZ+paNI9lpMqpo0XgR91MPD6ustizJRkCMekAr9YwPhZ
X-Gm-Gg: AZFdTZfuXdifrtDTgHIPpDIQAmIb/UiWD3WIGiz8+4Q8vTBj4QIReyQbVEDgc4CIJKz
	TAORiIOvR2EFbX473ob+jLzstaj2kvBprwsgmCmc4eFTh/srLC5VTq2ITu01LmnUaE5bYrUQ8eH
	GwVvJmHuzYv8ETvLq53ZXA+kEYWo3/qptsFu3I8Z1krJpdR8GmiYzmcwoUr9IWrXLJyUH30I7Q9
	nxAYnu7EwjKMazZLPZBMqC0kGf19s4tvfDgyT/1u8gV9CfKvy6Z97//gOzstdM5eN/Jbm7+QXh3
	XLFP7gjk+LC575pFmRU52YfihmL8yt9OI++RTQxoHNKFI4x23GcbfqQQDGdBqlvAGWsWIwh21h+
	oq7VPGr8h/KRssaD9MCiqJ0y7GRB7cF42R7La3qm8/2poYdkSRsbhCMJji8XsKU8RoLKIb8h8GW
	M5IhUBUUau8qrU2fxuttbh+PEnWFixBiYLrOqgMouiDJsLY04gFrhW7Z7uOIqRVALqgdQZe/waI
	ETV7oI+neG8ZqBND/ts9+nWK+mCCHmsqhZgLzXHfGSpW+qM/KmFd1n4WSJ3erKTRlurf3yRyC8N
	q38PDg5mkcZ5qs0qRxvfd5k/4Q==
X-Received: by 2002:a05:6402:440b:b0:6c4:4db9:1310 with SMTP id 4fb4d7f45d1cf-6c44db914damr1080769a12.18.1797161684007;
        Sun, 13 Dec 2026 03:34:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acba171sm1032954a12.1.2026.12.13.03.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 15/25] ARM: dts: broadcom: bcm47622: Add PMB and WLAN buses
Date: Sun, 13 Dec 2026 12:33:50 +0100
Message-ID: <20261213113411.2139181-16-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

Add the PMB power controller and the two WLAN slices as bcma buses,
with their power domain and the D11 MAC interrupt. Enable both on the
RT-AX56U.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      | 37 +++++++++++++++++++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    |  8 ++++
 2 files changed, 45 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 4e9fc2a85b26..760cf136e084 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -5,6 +5,7 @@
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/soc/bcm-pmb.h>
 
 / {
 	compatible = "brcm,bcm47622", "brcm,bcmbca";
@@ -102,6 +103,12 @@ psci {
 		method = "smc";
 	};
 
+	pmb: power-controller@80320100 {
+		compatible = "brcm,bcm47622-pmb";
+		reg = <0x80320100 0x20>;
+		#power-domain-cells = <1>;
+	};
+
 	mdio: mdio@80411300 {
 		compatible = "brcm,unimac-mdio";
 		reg = <0x80411300 0x10>;
@@ -129,6 +136,36 @@ gic: interrupt-controller@1000 {
 		};
 	};
 
+	wlan0_axi: axi@85000000 {
+		compatible = "brcm,bcm47622-wlan-axi";
+		reg = <0x85000000 0x1000>;
+		ranges = <0x84000000 0x85000000 0x1000000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		#interrupt-cells = <1>;
+		interrupt-map-mask = <0x00ffffff 0>;
+		interrupt-map =
+			/* IEEE 802.11 (D11MAC) */
+			<0x00001000 0 &gic GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+		power-domains = <&pmb BCM_PMB_WLAN0>;
+		status = "disabled";
+	};
+
+	wlan1_axi: axi@86000000 {
+		compatible = "brcm,bcm47622-wlan-axi";
+		reg = <0x86000000 0x1000>;
+		ranges = <0x84000000 0x86000000 0x1000000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		#interrupt-cells = <1>;
+		interrupt-map-mask = <0x00ffffff 0>;
+		interrupt-map =
+			/* IEEE 802.11 (D11MAC) */
+			<0x00001000 0 &gic GIC_SPI 51 IRQ_TYPE_LEVEL_HIGH>;
+		power-domains = <&pmb BCM_PMB_WLAN1>;
+		status = "disabled";
+	};
+
 	bus@ff800000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
index 329b79bbcb1c..d36a574d6b1a 100644
--- a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -148,3 +148,11 @@ partition@f700000 {
 		};
 	};
 };
+
+&wlan0_axi {
+	status = "okay";
+};
+
+&wlan1_axi {
+	status = "okay";
+};
-- 
2.56.1

