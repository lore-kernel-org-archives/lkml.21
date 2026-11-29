Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950180;
	b=MvFiz9q8ypqB/j6KUgjWD5qyACIzx5nYZmArLCncpaWeITJOOuhWFqFuTiUDaUZYLXzt
	 0Uj0C1QLxZoVFD0Bra0Ygp5L/aoQXVHRwHvybqUT1fafPKUK7Vk+DddrZyn74E6bcrFy6
	 /6SLrelQAlE6EqpSD5FNJ4OAZISxQHY+g+WBXoSn5PNdaQOzjeHlXCInxONF7e9wjxc3S
	 dRXWf+gCKfMR5E9wXThfDP2gUSaKHAxV2CvqmztpOU+osyvGuyhRKyRKAUi/drR+4vv0M
	 ewqnftGwJ7D6/qFlxUI7h2NJV/kjvECmGdRW2OcIOYkSewLliaY0NpDZ/+t9+/WMrFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Fa7T7cgVTr9WCNSpUDmKrU7eURLiQ4+YYZrLAk8g9iM=;
	b=wLWUj1CQDhL+14OkgqK5xYMHS+HurIiWi7xat03lgLTKygqxnHnJ+wKBAJEThSe9qxuO
	 7FjMbbYGZaf1JzOcUdKWp66AiN2hc/KzlfpJkGuhUqUWuxgUGSf0zgILouIurA5fR6uFb
	 1wx0f7l1XHAfFQdtBK3KPEsK2Aa9JWAwNWeDiu+IWAN1UhHarmCXvUBWo3wm/ptc1Jx6a
	 gYHgObOTLtueLSCD2FBsnEnPpGlroKOWXo3pHd938Ep/evL1yM7l+H0ybxN4LM+HPa/Hg
	 fohcB8iSomxZL39C5b/9OnsptLj43AC5FEYySXjv6ChmuFqaKiP0bF2SIkOcw3bY3Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWvqtfJt;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D8F606A69E
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D8F606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWvqtfJt
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso4000279f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950178; x=1796554978; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fa7T7cgVTr9WCNSpUDmKrU7eURLiQ4+YYZrLAk8g9iM=;
        b=FWvqtfJt8Knd8qiHDvJtGYVBJqRikPLG1+UWUpmFwIqWdiNZGttTA1PnZ+Hi0fgU/C
         IVwiKB9r+NDJgwyol7YoSapOWCEJnhdXf8A+ngyOTJVCSpUnkSH8u5ycnvOk5Y5rYjJJ
         2yqwR6ufDz8QWDNbTsnytlXL2xJSU71S1UE/l3heMsI/d0ncsqrVqpWmrG5SdXjuWP58
         jVezRipAj4QUuVN5F2R4ofKqdXRT0fsucZ/30EZckQdLg6s0AagoW9alNj0ipwKWVGUg
         kPYhO1Q0tjDc1RDo7WUZ8e+6S7cm0U1s9RoAl//y71Tn/xko+sZoa6gs4dmOwASEFTKg
         SVuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950178; x=1796554978;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fa7T7cgVTr9WCNSpUDmKrU7eURLiQ4+YYZrLAk8g9iM=;
        b=RgXZj+P5ip0Et6w2gkqiH+IFMHosUHRUAzo5RuRAloCXCAxlGU2h1zERGwA2JA5Ghg
         PYRW/UNqhllEngJ2v0v57E5UzAykggrwls2I39RcUioxrMV3V2kGyyvMzu4Y1mRXFXFV
         JjgltlCef0DnMSiSzoXJR7gqyKzUMdPr6vtUMT/5v8omUUDLZzCGbtA9MyS2BTDx8OLW
         r17JElFuX3jcAr7GerwcZ/XuJPRcdX2WkI7Oub8WKeiipCmjRGg8mdxGnW14qVX+gLWu
         6u1OH8IC5FaXjD3pPUgUC3kpfoRbpcxDYU5LScULRNRWebrd4VpzHt0afRj+g1qtWEOl
         +dxA==
X-Forwarded-Encrypted: i=1; AL+hErGfa/ek0odLcf1JhI7LAFzUvodulLxkmrLS1XV8YmG7LUfhaI6T3v9IW2gPw6xQ1MWloT+wnsDgSTBB+Fc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RL4rwaRiLK2u67WJveA3X7Hp15uFDNe8qIJRrQHRgcmBAZr3w
	IA1MY4dJhFbB9+O6Pp7fT4SE3/D2F2gq0DcjowbKpS6NunrdM9NNLbJu
X-Gm-Gg: AZFdTZe3EKdMSsShs7H92g1nmDsGDs+Ag02N9iBJ4F8rPVmXYEwTC5I1GZtZrBxKtn+
	jfp/mvI1lgPrTaAJk3TI6rYyLdZKh3639gkYFXP7S6HPIIugwGLUcGUJBh2q8P60ybwUia2DAfi
	JlOQ6JJrBVRYbThVvfvi8myx5ZUEs78s/RvkZLxept0GyIn2Uxsp47e9hDFobYSRVDgZXSWiRox
	2F2zSyvuIJvIhbL524Owwux1PSfHBR91tdgxky83B1H4gGkLH4PxU0DYqIqXvOnElIs+h1J4ZST
	O2AaDf9ubxX9h7RtoGF/IdVMzNXvFA91p/SbPg78hxeyXVj3AkOjl3mnSxi7aWAipBnoNdis3Ym
	xyrbZDfBOa20HyXE7+DxCiiuAd6UXib9U8TKtodtYFREP/PKeshOBMTliupWao3k6kZVcc9avRC
	GLlUWuo3YpmrXfRhSXLrZ2JUPuBZZ4EL8QB5flJsPU5hKhUwqRIQzNgD+nqgBQ+X/RQwlW8YRjn
	djwGIT+Oo5Bqt53dsZmo47M9tk5GFBqQ2LhgzkwFdy09K8JTBu7+ktmK3I6/dsHNRjaFXhj7FnU
	p+or5POTjCbNfW2nZNxpFSU1vu91t5vMaYq6N2whTkY1xXWkxhXxqfWQZASvjKyg
X-Received: by 2002:adf:e00e:0:10b0:4bb:c87d:62bd with SMTP id ffacd0b85a97d-4bbc87d6304mr17676926f8f.23.1795950178438;
        Sun, 29 Nov 2026 03:02:58 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:47c2:6136:55cf:a49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm55888433f8f.56.2026.11.29.03.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:02:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 29 Nov 2026 11:02:54 +0000
Subject: [PATCH v10 4/4] arm64: dts: renesas: r9a08g046l48-smarc: Enable
 USB2.0 support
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-usb_rzg3l-v10-4-35311c80e9b2@bp.renesas.com>
References: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
In-Reply-To: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795950172; l=2693;
 i=biju.das.jz@bp.renesas.com; s=20261020; h=from:subject:message-id;
 bh=UZAYFLIgnFc6cNRyqH3MZAoBuvTmvkw9nM+mmb6O6H4=;
 b=c8X1L29d4C/bmAuxE5vAqEIiRTCTJXWo1kme1GvHK2uL/9A1ysBBCL4RFkWwz00RtlPzROevw
 Qt7Fe7XtXjhDg2AQfsoQR8iyBvhNFXfZTnBWEU8+y67nkhoWDILvk5P
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=yzD2T1OLS3lEYflbk64xhLlxhk75lZ+NoOtkTOqrlVw=

From: Biju Das <biju.das.jz@bp.renesas.com>

Enable USB2.0 Host/Function on the RZ/G3L SMARC EVK board.

Drop the explicit "disabled" overrides for the OHCI, EHCI and HSUSB
nodes, as they are disabled by default in the SoC DTSI. Enable the USB
PHY controller and both USB2 PHYs.

Port 1 has no OTG pins.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v9->v10:
 * No change.
v8->v9:
 * Restored usb1_pins to fix over-current condition during boot.
v7->v8:
 * Updated commit header.
 * Dropped redundant nodes from board dts as it is defined in common
   board dtsi
 * Dropped usb1_pins.
v6->v7:
 * Moved the patch.
 * dr_mode changed to 'host' as function is not enabled yet.
v5->v6:
 * No change.
v4->v5:
 * No change.
v3->v4:
 * No change.
v2->v3:
 * No change.
v1->v2:
 * Updated commit description.
---
 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts | 49 +++++++++++++---------
 1 file changed, 29 insertions(+), 20 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
index abe0ae7cbc44..c96d742422b3 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
@@ -132,18 +132,6 @@ &can_transceiver {
 	status = "okay";
 };
 
-&ehci0 {
-	status = "disabled";
-};
-
-&ehci1 {
-	status = "disabled";
-};
-
-&hsusb0 {
-	status = "disabled";
-};
-
 &i2c2 {
 	pinctrl-0 = <&i2c2_pins>;
 	pinctrl-names = "default";
@@ -195,19 +183,15 @@ &keys {
 #endif
 };
 
-&ohci0 {
-	status = "disabled";
-};
-
-&ohci1 {
-	status = "disabled";
-};
-
 &pcie {
 	pinctrl-0 = <&pcie_pins>;
 	pinctrl-names = "default";
 };
 
+&phyrst {
+	status = "okay";
+};
+
 &pinctrl {
 	audio_clk_pins: audio-clock {
 		pinmux = <RZG3L_PORT_PINMUX(H, 4, 6)>, /* AUDIO_CLK_B */
@@ -352,6 +336,16 @@ ssi0_pins: ssi0 {
 			 <RZG3L_PORT_PINMUX(H, 2, 9)>, /* SSIF0_RCK */
 			 <RZG3L_PORT_PINMUX(H, 3, 9)>; /* SSIF0_TXD */
 	};
+
+	usb0_pins: usb0 {
+		pinmux = <RZG3L_PORT_PINMUX(3, 0, 12)>, /* USB20_OVRCUR */
+			 <RZG3L_PORT_PINMUX(3, 1, 12)>; /* USB20_VBUSEN */
+	};
+
+	usb1_pins: usb1 {
+		pinmux = <RZG3L_PORT_PINMUX(3, 4, 12)>, /* USB21_OVRCUR */
+			 <RZG3L_PORT_PINMUX(3, 5, 12)>; /* USB21_VBUSEN */
+	};
 };
 
 #if SW_SER0_PMOD
@@ -427,3 +421,18 @@ &ssi0 {
 	status = "okay";
 };
 #endif
+
+&usb2_phy0 {
+	pinctrl-0 = <&usb0_pins>;
+	pinctrl-names = "default";
+	vbus-supply = <&usb0_vbus_otg>;
+	status = "okay";
+};
+
+&usb2_phy1 {
+	pinctrl-0 = <&usb1_pins>;
+	pinctrl-names = "default";
+	vbus-supply = <&usb1_vbus_otg>;
+	renesas,no-otg-pins;
+	status = "okay";
+};

-- 
2.43.0

