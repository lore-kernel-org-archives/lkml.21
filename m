Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950178;
	b=jVDEu4QXNp1RyXgiXhpF3u+oVy8feasyA345lL317ptFJCyO/T0W4zxboRHbfYOVi7/1
	 df5ILst6A9/rMLTgmegot0xJTB3FWY/GEyU3WUxB04Kd6mv3RXpWdEfFOAfbAVrpSkrP9
	 98omqC5QeVtqFqHpOgGDhlVbetUJutKl14levQDmG/2Bqd/U15up7uqdpvjLj+eRCy+Gj
	 rEigxD1b8RvRfE67YzWmb6fzqvvI0dCW+cC25hSqsBvPzqdRUXppQeO3lnVFnzEe/3XtJ
	 Qrvj6oG3o2ZPlWRI4gSs39vnsmmv+ehAwV9x3JeQpEGdDMJxlPL1Btue/rqnBOcT6/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IJK9wQQhmMaK1M2I+82/MQy8J0WviVNcI06zwltMTgs=;
	b=LPCMxK4Kl5AneUORAwCFgScmwVwAJZlVb3IZQOVyag4AcWLXqAZ7XebKTwfrDzaeuAZK
	 5jPeTUEJYA/A70Sjy2Y6fiOmtkp3rXpfjKxUbobuJljCa4opin1TGHdP6qSVgcJwCQHnU
	 LKl2IQ10P77gutGZy758x2cXtWfcOiXBgs9Cp3W/UgCKCwsO9fQPOOavyxIYUHBxu1DJu
	 xZhGNlrX/t0BBdFqsAACLkWWjzpMWsaOsq0DNfRDhN+sRDG7O5rYUaH2Nb045fQrGacDK
	 r9OAM24JEcaqg+mdMujoEYzw2W1IGyBjsgi+8VuCKBCb1Y6GFHGcabBoEbCVWgPG2+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeoofJFK;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB65606A333
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB65606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeoofJFK
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so5539444f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950177; x=1796554977; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJK9wQQhmMaK1M2I+82/MQy8J0WviVNcI06zwltMTgs=;
        b=ZeoofJFKXcEV6uMAI4qYyY0roxpu/YSnaIgutUeDJD6T11wlycUK3X2w5yRyy073mX
         SLxB8DEtQARzfT2GIXHzAIEanPfQTdA1hz3CMkviEyvc61S251oDQAxngh5xAA12pU81
         3A/FmwpSHtI+YSuq51i7DcR7U/0pYLCnua/gKDaFda3ObwcEg9qc1SSFNsP7mqFWNTPZ
         igPX2G3lysS7Z1SXzPHaFojFs8mHWJra/sZ/ZEYEeVW5twpVvvaXhrxJbAHZX40h5Imi
         GNQMY6y5TuIBVeGLlOpmGtpfvXH3bepSH/MDoHp/AyN7Y6wvoD9hvF9VT+fO3ENeZmUf
         SH0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950177; x=1796554977;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IJK9wQQhmMaK1M2I+82/MQy8J0WviVNcI06zwltMTgs=;
        b=PyURCQRWCiqs6HmsTCgySInWwhzLyJHIuPYUBeKxwXfCJckHrnWR8F6HOnpiFEkTCV
         Zcrb5nEStgTlnBnfBrd5NIMlr1JdqQVetv9IJHO1gtyQ3hyJ8xalJcCsM6unrLryY6wC
         M/0FcugBKXzGQruD9LrKiaa6zYgMkpvoOP/gfhrGcnZ6WIu4534rcEXZ0wy7E+CbsJDt
         BwDsMulxyO5L6dngbjAeEyrK1r0o7YmaVYMBPNtJVP6UnyfCHDmV7wen3sMWVe8uRbnx
         5uJxziFug2ClMgbNZbgxNKi89ggGF9Sgpo6GknexPxM/mYhY4QYzOaV24Bv+OwprgVwL
         QGsw==
X-Forwarded-Encrypted: i=1; AL+hErEIzOH+GTnct5fTJJ6Vc20daEca+OwotbUGqXXqsEYg11sQsJhJAtAdq/ft7/OPxyAVjqZzhoUpIVuwJnk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+R2myisfRC9Pw+2aTJ+QQUGSTQMdxZm0haQ9tPGOco8GjL+NpY
	VrVeLFUhy++F9z9k4OY1mnlaVGERkSEMa9tOmXAsp1bjZ74qyrPEHOSC
X-Gm-Gg: AZFdTZdCcPQpJV1nArTI40UAm2VHtHLcKhxe1iu73BebpHoSBwcIyhbPh1KpBDvaL/m
	rHnn8RnFtV/V1EiF+HL+c1wQK167xUKUT1rgWPlwhovXWuPcCAHCq+dhGcnS4+FCZfbPqC39Ror
	zDKjj6lAdkrLoneHW/8PUDrYZWtWWgO95Vol11NxrqUejzGxmQQgfOvUOkt+xXTaekg5jy9Z4ag
	fasK7wbRlx2oYkepMqq1+/jXnXcxqqkAq4tKvA2+/TeGngFuID96E/afJs062O0Qpy/tWAqQzh2
	674ZY2kCGSZ5WjEVShkIqWsJi7kjTSmyboRt0heRgmS8fpqjhUzuZMTv3V7bsWDLtpNlcsf4aMu
	axocWvatM/R3q7G+QLeTQIwr6BCLDJK9+AcuyZEbUmUDesjsm9h+yMqD+4+v74hBmCEbTY/GP9Y
	4nS033uvJqbxJUQh05EctXy4S7f5bs7PmdEn9dLazGC/cavnYwXisCJvzc54BqSvGvJOr3mLh9A
	edB4sGO4IG/W2+FUJcUU0mpOorfLLWiw9fy7qzYzfHJnHUPdjt9YDDGo9em3mreUDLJUvMcLAPX
	sBzwVpZR7h9kOibCnJjsyFfmL5UoMG3AyOPYEnrbaG22jhZGlWZAxJDhXvnLdr6j
X-Received: by 2002:a05:6000:40e0:b0:4b8:5ccc:eed7 with SMTP id ffacd0b85a97d-4b85cccefccmr31282824f8f.51.1795950176519;
        Sun, 29 Nov 2026 03:02:56 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:47c2:6136:55cf:a49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm55888433f8f.56.2026.11.29.03.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:02:56 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 29 Nov 2026 11:02:53 +0000
Subject: [PATCH v10 3/4] arm64: dts: renesas: r9a08g046: Add USB2.0
 function device nodes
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
Message-Id: <20261129-usb_rzg3l-v10-3-35311c80e9b2@bp.renesas.com>
References: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
In-Reply-To: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795950172; l=2210;
 i=biju.das.jz@bp.renesas.com; s=20261020; h=from:subject:message-id;
 bh=lcU66GOE927dzo2DuszZoSjBAOcBvQrFim3nfRQ+uXU=;
 b=b0mjtSdBAQDbbrZMDw0+lBEnGlVs9R2NNjUV0vkiyF4oagG4/IE85CNJ1mh9Cjz5fbhzeoc6s
 V600DBfJlIACaVNwH7Py3J7mVSZXWBlfNZPFSqwkevV28e9RRead4/u
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=yzD2T1OLS3lEYflbk64xhLlxhk75lZ+NoOtkTOqrlVw=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add USB2.0 function device nodes to the RZ/G3L (r9a08g046) SoC DTSI.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v8->v9:
 * No change.
v7->v8:
 * Replaced place holders.
v7:
 * Moved the patch from [1]
 * Collected the tag.
[1] https://lore.kernel.org/all/20260707145135.247565-3-biju.das.jz@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 35 +++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index e78243a23e2a..95f940cf61ae 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -1518,8 +1518,41 @@ usb2_phy1: usb-phy@11e90200 {
 		};
 
 		hsusb0: usb@11e30000 {
+			compatible = "renesas,usbhs-r9a08g046",
+				     "renesas,rzg2l-usbhs";
 			reg = <0 0x11e30000 0 0x10000>;
-			/* placeholder */
+			interrupts = <GIC_SPI 123 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 124 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 125 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 122 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2P0_EXR_CPUCLK>;
+			resets = <&phyrst 0>,
+				 <&cpg R9A08G046_USB_U2P0_EXL_SYSRST>;
+			renesas,buswait = <7>;
+			phys = <&usb2_phy0 3>;
+			phy-names = "usb";
+			power-domains = <&cpg>;
+			status = "disabled";
+		};
+
+		hsusb1: usb@11eb0000 {
+			compatible = "renesas,usbhs-r9a08g046",
+				     "renesas,rzg2l-usbhs";
+			reg = <0 0x11eb0000 0 0x10000>;
+			interrupts = <GIC_SPI 127 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 128 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 129 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 126 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2P1_EXR_CPUCLK>;
+			resets = <&phyrst 1>,
+				 <&cpg R9A08G046_USB_U2P1_EXL_SYSRST>;
+			renesas,buswait = <7>;
+			phys = <&usb2_phy1 3>;
+			phy-names = "usb";
+			power-domains = <&cpg>;
+			status = "disabled";
 		};
 
 		pcie: pcie@11e40000 {

-- 
2.43.0

