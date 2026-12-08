Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755337;
	b=OfNmiaJHb+1xPSb4Z14hK4pv+29SDj49zX9zSuyGtiqo/7eFqk7e6FQx9dERLWpBv3hV
	 DNKXq8rOWkYBBiPOF3BCarZZkGxU3/Hms7F6LQV9UmEB0kBLhhRvibTVMBblTIcDjGH+v
	 g0YWQH3jxBRbZtzZ3FFWVa/Bb2L2MtHeGmCFrOw06gWImC5rUY/D9a3/UIgX6mseSuBqe
	 2jE3UTAtUfy/2jxXD3trmIVftI6G1UaW62W/Kw5UTJuT4VcOwsiiCkziZEEfrnhjxzBYB
	 3woQ10GM6xfa0enqN/hduU+UkyWq7ryMxCF5UKLlnVzJ4Va7qMjaSfpM9i9Uc26sbVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZxnR0lptsbNDKcJNt3L3D7OS4fmsX8poI8y1/knq40Q=;
	b=cTUvnj6zS4ETFwSvh5KMsW994usUwC2JAVhVXl7RemtGr8EnEmeNqxVP3Qnn8M6cHMQV
	 KhM5AOUioXmSG5ISNYLeb2kr3PahK7GjOj10DU0MK7C2VC2fJExkXDU9soc9xTHuEMWCH
	 lA/GXKKBRp1VMswjV6NvmdkYGLmXbi9b9y3C7WCWEsbxEE4dzFj2clBlqR6F5ocCCeggS
	 q0kYnVedY83nwrovMTs7f0aooqivBsENPa0ZGiO28GV4lU7ATnAwTocp279x6mOaBGE8b
	 lQkKt2WGPqrFRma+YZ+LOpaDOlnJpeaSWj9cpz6G+gkYDUx/tyrp5IVR4dfhKH2DUnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qrH3zbIE;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4C9606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A4C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qrH3zbIE
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so93195a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796755335; x=1797360135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxnR0lptsbNDKcJNt3L3D7OS4fmsX8poI8y1/knq40Q=;
        b=qrH3zbIEqFhL7rjKth+RFMb4MuO41+aIZAwRt0byKPLWY00Jd0ndam/4cU59fSCpp/
         C1KFMNx0dSQDjiEQuvvMLW+AXvyUJZ1Tww6oqWb7PgyGfbicKjWAWdNXCb9VHDh7VMZk
         lSoXo0220+igyIs7ogOiZJG4q2jCqhrQ/Z/6NTFKvp+Yd12F0TPVPxmiTbcYWYuoJ3eQ
         XZy4kph9tmM7w/tHmpCAzX3w3U9h3zUR0aF8XtIL60ltbi/05E+aYsH86lnv+i6VeBuQ
         M9HLqQgr5uvD45g5xLLTxfWtbVok3OfQ5YfgchSFk7WBel9GWkppvkb64uJYSqk/MAi8
         CC9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755335; x=1797360135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZxnR0lptsbNDKcJNt3L3D7OS4fmsX8poI8y1/knq40Q=;
        b=X8WGv1S2x8bl1z01LhFTGa+JfB/+mpp3EYG2UdjHEv/zbqEDbN4ign/zee/YPea6No
         tT1KjvI78Ae50bbkZ6+mBHzO3RMl5AaKITC9/p+rn1Qd43bPMkQN+gopMJKroHHoRfuv
         V4ngZTThm+Lhadh20cJ2gY9AXaT99iRu8dZSFgwPAyhLbYkcCLHf+FnSCGmoqzKNUY9E
         KzQW7d8FgNm6zTnBD9nDfNqwsmbYtqUE2On8A6Xyjr0c4DDiTsi0gk35wkMPMPDFtiAD
         09arbVJ7tf1HR8ZsUX0/ccmaDwA5sHgTWWzJvn3jDO+adb3hC4Cbbliiet9gax6CgAF6
         L4uA==
X-Forwarded-Encrypted: i=1; AL+hErHnG0AtrRQYOzrfxqNpgrWhzI/Hm7cEV0+0cPOCMytrkQnlaH3phcUNjNQddTJ50y1IlI6WaOyXdNinmUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfdCvDWT4m/SHYVWD4UDugeU7L22z6+XoVWuMZLzLtRh1bhT0N
	jHRugrIRQ0IF8XrahoNFF6yU3lMQU+gLeXDskB8VJ8ZQ5MHAADs0DskfLwvfZ+8BZ5o=
X-Gm-Gg: AZFdTZcOoDI5C0MuMFTr06eFlyLppjL2ElSRAL8KnxsQBtIDX0J/MyUCG/byEMUmQ3H
	fSn5RRZ3HiDZ0jazZzt8muBvJa2T/qO/uPuXA2JDaEd/go8PmiVrg9RQ4z1RIW+I52X/OjKl7YP
	j4nVdYYCB+pENdn7tDVPWz3mHXVC/rIaCngu+SRDf0D4vm3w26OGXcZo2T/IG9cFqdJXpboApbo
	HqkwBqpWT2hBlM6z52TG1veNHEoEllG4oNhqVP4NopQgZgtBcPWLPbGXYKS9JZZ9B9WNVHcxxIN
	RrWh+l9EKSig9mDfHKM235FPaxwPc+zGCS6HEWHFN5jHFsC0aVL3tVIr0SOkqaawUwGfc8G2gAU
	T3gYOrjy+t1UtdbzFa4w0NO9BCj1zEIFNpTD+eTlziQCMTXibDhn0tngmy+iQRf2KUTln5EeYxi
	3uUs3Y+k2sVkEcHNfr53ZT/nOxcr+BmeVPhx1aHCZU+VgR+FaWVmM6iUKNQ76U6pRA0nNQsTotw
	K9SSfd/yA63DalCVarJu1Gm2d/lXVun1edEfd5BAIE4xxTbthqEn9UZ0QghNC/wr2pSdEvKM85f
	3KO08Nc+swq+H4JL/EJdTYYIpIQglWqOuQDZSr2Wc68ZmGVm60cT2dFT77UfeoK2d7SBD/cWc/U
	iZdeOBEqlFLJzNg==
X-Received: by 2002:a17:90b:2d06:b0:3b5:6f17:c2f1 with SMTP id 98e67ed59e1d1-3b86f58159cmr430522a91.63.1796755335453;
        Tue, 08 Dec 2026 10:42:15 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm5534624a91.12.2026.12.08.10.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:42:15 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Corey Minyard <corey@minyard.net>,
	Joel Stanley <joel@jms.id.au>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH] ARM: dts: nuvoton: npcm7xx: Extend lpc_kcs reg size to cover KCS3IE
Date: Tue,  8 Dec 2026 18:42:13 +0000
Message-ID: <20261208184213.4102611-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

On NPCM7xx, the three KCS channels occupy even 8-bit register offsets
from 0x0c (KCS1ST) through 0x40 (KCS3IE), with each channel spanning
0x12 bytes (0x0c..0x1d, 0x1e..0x2f, 0x30..0x41) right before the BIOS
POST code registers starting at 0x42.

Because lpc_kcs@7000 sets reg-io-width = <1> with a 0x40-byte reg
region, of_syscon_register() computes max_register = 0x3f. Every
regmap access to KCS3IE (0x40) in kcs_bmc_npcm7xx then fails with
-EIO, breaking channel 3 enable and quiesce.

Extend the lpc_kcs reg, ranges, and child kcs1..kcs3 reg sizes from
0x40 to 0x42 so KCS3IE falls within the syscon regmap range without
overlapping the BIOS POST code registers at 0x42.

Fixes: 77c72b33f0b3 ("ARM: dts: nuvoton: Add new device nodes")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
index 83cd10b47..edd212272 100644
--- a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
+++ b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
@@ -293,16 +293,16 @@ apb {
 
 			lpc_kcs: lpc_kcs@7000 {
 				compatible = "nuvoton,npcm750-lpc-kcs", "simple-mfd", "syscon";
-				reg = <0x7000 0x40>;
+				reg = <0x7000 0x42>;
 				reg-io-width = <1>;
 
 				#address-cells = <1>;
 				#size-cells = <1>;
-				ranges = <0x0 0x7000 0x40>;
+				ranges = <0x0 0x7000 0x42>;
 
 				kcs1: kcs1@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <1>;
 					status = "disabled";
@@ -310,7 +310,7 @@ kcs1: kcs1@0 {
 
 				kcs2: kcs2@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <2>;
 					status = "disabled";
@@ -318,7 +318,7 @@ kcs2: kcs2@0 {
 
 				kcs3: kcs3@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <3>;
 					status = "disabled";

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog

