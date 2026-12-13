Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123153;
	b=kgQI+yA7BZwajc6zY4x0Q84L9NEnhT1MvSkOW8vKX743OOrxbRv4Tl/7aynIzTMauYtq
	 Iofkf8J2vvjayaL3uToXMfNL05hsu+ai/96FLDQfmkWVTfjrtizrGvkJ9Ddi3APcVbmfm
	 XzFEbAV8SGyuLAZBWyjM3dKgjPLCvuCpD9VoNrrvv1exXdGz7dIOd0lBVdsCsndwUnLi5
	 byuamBhgjfKYEuVrAUOBR3Yjb860aqE4jS6YYcmhv8x1z1ovt7HrBx7rdjNm+AC6lXIYv
	 cMBSvOQCuPd/T+fTGXrweCHwPicEdFfaAc4g/IkllnMP6zFHqXUVK7Q2yF32hX3ayBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UtI/s3zyk0WZ3Gjk1udt6bqtCvwbOpPIYK6Glk7R6Js=;
	b=CjGIu2SeUwniGtb8gx91z/VeQiBoMkwyqYKI9Yy/kpsQD6O9qHC6XbU3BOVgWPmVoEy6
	 clsesmcb3yInD4w5ra55JikGOOPpE0pbiH54RPfQUBBfLq+KXilZ65PsqBAhRJoxCYB4R
	 Z7ocaZ0shWJf7tw7B0rYfYZmeWeR2XyZMuUwvnhT1CKN5SatzPNHRtbT1mPn0x84Dj0iL
	 p2/HvusdkioJ1/ApjS5rGITTsJLCh0T8Afq0XPSkdTZAHuLP7HDTrH++GbN9/dQUXX6Pl
	 mMOlVwkUK9+U+q5hl3bUmYGbsrqo0ye4WjHrS9M3ttX793snCFq/lgFjYilsQmVi/+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=F1BC7U37;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72F8606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B72F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=F1BC7U37
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so1047333b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123152; x=1797727952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UtI/s3zyk0WZ3Gjk1udt6bqtCvwbOpPIYK6Glk7R6Js=;
        b=F1BC7U3791EyXQKMwAegEspqG8o+nIBluPSAh3U5Q7UoThV6MpNBFzmAfsyaQSlK3t
         yyjrVZRspDi1pjPcDuV5h48/9CBmDHYOeOaxGvLMXQ+pI2JnzHR90soJYn2zeQpmaA5f
         axe4rU7JsugoOLKVIcX5N5Bb0yEttOvHskGc9NY8S6wXWeF1YZwUF9/tZ1P3+xz4QwrI
         Ok2UTZmSJRKARtdSQp2N+SzHfaw72IYPTD4hpWM8OFwRNUW0Dx5zt8L14t6P+E+PchLP
         IcFzIZGL5LhhwXeeChJMSJrG51AWQZkkmvDmEnN3IxADMDdB0ZPfOxDKTRHBIsEQdXO5
         lUGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123152; x=1797727952;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UtI/s3zyk0WZ3Gjk1udt6bqtCvwbOpPIYK6Glk7R6Js=;
        b=KffpNIiCZJoAYvtZX2B6GyO7ZPgjYED9GbRAwUyuS2WG7XcYGu0tnFm/5I4vEEFQPE
         uSZl7w1X15GNG5msPucCAWdjEXIza7T2B5U+7qkoHDZNRUrG3/pqF2TYuAgkPVCU4eYB
         9It/5eaSaapBWeQoHs9dP/B8LtsUuOrn9qfUMYMHY7hCT087AexSrjAm73xsAKB+jcsJ
         G1+VbhAmU1LOQsdav/9oHLOJAvmS4cvljLr9s0d8yputcHR4bBEV5bVbqQARDpj7v8cV
         i3MedajANs/I0DldkOeJpsVUCbJXDPEGSAa3dmR4tFwb+FeL/LljtcMNEWF6JpaQNgWU
         tN2Q==
X-Forwarded-Encrypted: i=1; AL+hErG0n+PYXxpGySyIZs/jnVS06QwacV/rbvtHtz+9Bo17t/CkKOQJ9WpZuwfeeIio0hHkTP8f8VpxEcCn8R8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0M1d6OaC31rgbF2E+WpZe3Ltxo/hxPMh8YvQ4OfQve6pnZvkn
	G3U1Mo+Pp6AbuGDuo/h2vGJZ6g4EgnW/4B9Uo4blCbvBKBH/6PuUZpEZCoMZ2X3oJdg=
X-Gm-Gg: AZFdTZfWCOftZnohbHeyKSl8iGBEXtI9VgbB91HQlmxtTgorneKdoJuXw9vVKdRyZYR
	rrsbV7elbV8YoVeQrHdOo4XVymUF7XkrlxKfY3nlvyLn2lVTQSkGRPyjzH9xbH4d6nXcwwjHvt5
	Z5rmyZQt5XN94F6Gj+2bESl/VRvuuCRzCOaUSCuXdeQyagkta68hqFJ7zXST9kTIUP8Yls0iS0B
	zjXEDhGnPEKj3J7v8Shd8P/Hc5F4e4KHQ52vj8xFMlcwAKt8mNps/ASbWTLKaA9GhQAZzxylOZG
	Y8t4bEZt1y6oRH/ohueu8mbwWjj02039beuJ4jDH9N6pXuD/je9cQd6QnIawhWOewuHkrf4Hnf7
	Z/kbvwKMiFGiLCwCzyWTLBwU921by5lVhufN9OZ4rSRQAwMGaO0KvRhbfYmZYC6UgXDQC7L4kLn
	lFtmbdOugFF6i7VD2hyYbyRGn27/g4ebMBRxMK5efMUQDjAEGZM9hurv2ttYqGNMh88LpH4Wfq/
	4dFG+XQvFKgtyO4D0prEjW9oEu8YUFRXLjJnVAdnvAtyQGfoXRFblRlB0z4xJ8/M+QrqtKgRiMx
	t/NBOpKlFEpizuADfjd6VtyIzZBDumhWVhy0JUUWRxXDhkj0uPEQIkVtBZQ36vvORHKL1TbG7mI
	V4st1hmPIG2QpUYBBIquFLGybwQjhEJ4fX1g=
X-Received: by 2002:a17:90b:5186:b0:3ac:bc3d:6fe8 with SMTP id 98e67ed59e1d1-3b8e9fef551mr1610473a91.34.1797123151987;
        Sat, 12 Dec 2026 16:52:31 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm6396373a91.2.2026.12.12.16.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:52:31 -0800 (PST)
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
Subject: [PATCH RESEND] ARM: dts: nuvoton: npcm7xx: Extend lpc_kcs reg size to cover KCS3IE
Date: Sun, 13 Dec 2026 00:52:30 +0000
Message-ID: <20261213005230.3679794-1-william@wkennington.com>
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
Resending unchanged: the original mail bounced from Gmail recipients
before SPF/DKIM/DMARC records were published for wkennington.com.
Link: https://lore.kernel.org/r/20261208184213.4102611-1-william@wkennington.com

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

