Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206261;
	b=Qecm3CiBM+lMEEXnPQdxtFZFLq3oMKozfMK3vQq3wgA5rHySlgMCVWuy96sHSn9mWO8p
	 tBPO1iukVsGe7nV1rsll4Hx3XZPyKBr2cCoz00uG9D5xyrnK9wrj9VAkxYRbof/cuevma
	 qny5ifeo5Gil3c9Kh8XQGt+GIIm9LS6sQ0vm8Xb2qPY+xXmpsypskX7CRHgpM8yO9/J76
	 Lx5hKd3zzbrec4EB3JWmRj9A9uQbYU+tdh/8eqat4DOqtTNBuVoyUtiwZtZR8T2YxAozd
	 0hUGd6O88h13Ev4aokQsEzBYgQV0xyNl7b+5wxnhU1sO7+V7kwvOl0vSLhEOdX0BY/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=;
	b=OCExdn+wJ+GOGLFL6D3VY/1bwZf503yv6NyPKk4Wm1GixK36+bDikWh1ssAIzrnEbpLr
	 eq2btzebQa1Z0bn25pH5nFJwEXMHmwRp8PX4SF3lO9/tF5VPtgvvtId7gqP3XQXNp8CrE
	 8lhu2dQN3hDEhKqG11qCmAW4WQqpyKqpAPLcGFERGdFmjjvNceJa5WlB/p3RZVHU+ySPS
	 lWKaGYimuDTUQ9Atu6/DHh093rgqu+tcKQrZzFcEGmbUzRCsKbaVKp4mo/9KSC561PQ3c
	 deXR94BM43tlj6pcSWCo2GBYbY7daNbfzLr2orZgeVOEkyh/1DPntgKA/HxvKtmmVhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTksbaq2;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5A3606A331
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE5A3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTksbaq2
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so19974627a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206259; x=1796811059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=;
        b=vTksbaq2J9IO3PjpY2hXuq80ZD0cMlXtWn8Llt82y41Y5eOgEyDPpCIKbgp9lrH4Zv
         ln0e6bbCyj2TbkqSGIKAe+1JNYM8/FnENLvkRbYaSfOygI1dkpXVYZd1ztYwpYlSJ97U
         vlREFWAO5BASjwj0fAn51/3uAAieL8DQGHvb0rm/7eFmqUCIwKbv8FM/s+/Cm0zjsCIk
         c0z0FasIH2SLK5tBJ6lUBkZk9gP64BFZ6A68ZdsI5o3nTgMV+DuPXzc8WytoHEQNjXKm
         fN0NJyInmEKVdBUc+4JWsVMrvcpQYU7MNruRam5bHAj4z2fzoYoNH28tCvCW4AeHUKsq
         OOXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206259; x=1796811059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=;
        b=vWZ2Z9avL+7ThOXQGbzt0cH42EWJ+b9xp2r3JnZPHr62jcAKEfTmjjYKYinQWQTvnu
         1v9k4lLM8SQ6mlCcE3dkhTFo+T72qxO92K1kLHo4Ln3Z4hC88ji05aguBo+EoUhSvkaj
         903Fo9LVDNKC5Vx2VPa6D/bZBH3oDY5LmjR8jb4dUaca/6E9YcuzTLeESJTEDGE10V/v
         CNdW7/ibB7lYNJn6XfP7zAmRg3MzCcAlCbDgNS8B2l9InT9wlbNZ0jFWe4inWPiJRCgt
         UhfEhVwQK5kDW1NdWeVdvOCMWtj0ElXiSbyZkWANhmwltZACdyuttLrKUi/BOVRJAYGR
         Nt4g==
X-Forwarded-Encrypted: i=1; AL+hErHv8CYCVeOBmxenfYxjmy/Ka7+sa7KbqxRymLKYO1xAM6QFVod1SHaLxlhWcTZDF7trNGVXcJ6N0pVXDuU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IGsnWTCnzp9eorjjj6fgDDRN3VUnL1GQZUVnj9zqRf7HNbDxv
	UEyJmiXFarlYWjnfOxORecKHdoPc82LTRSpH5YP7oXHAqDA9ZbY0qnKwj49Exx7Woe0=
X-Gm-Gg: AZFdTZfMGN/dymnCXy3QwG4RjvJNRpoloanYOLklsob8rOzb6+gg4jBE/dNmLW/A44b
	YtiV+rfBwkOC0dCRHlUT10rhl3Bf9ZYJTEc68I/Ii1xq+IvbbK90ia7osevBmKft78Rt02zltLw
	rrMlvFFYOXNrfR1XGAI5uNtQ/cTuJ9cJsIxTOumn7zYH7Dtgwqg1pmwUTYVC4ioE/h9DFAxTd37
	0ZGSXFhSfZRowE4aJQYykeeMZi9Zr1a/OMX7G72NwUpRXLsqn5eDkvblHGF4qX8K2FbQvGBvqvZ
	vXmtlUWuQ0wHpR/ntJ0LP0Ymj+tpKkj9l+gqWKgDqHxH7mx8RuUBDwBbYY3TrIrA4oia7BaZrZU
	Q+BRhECJJttViVG6F1cXbhInJKl5jkGLhOn8e122q0QFAgmyAYJ3I/DBVIX5vbeC8ssXxJECe5E
	se5GkW/6RgyDMEL4+xfTfl7tGxPkg9fcA3fre1o6cqR0eMyr+speW5SZkWFBdwo7Vol+Mm+RBE2
	d9THOcc0zCTJlotOVsFaiwTHQHhLfPnDQJ0UuoqPxkX8Dh9vXzGPn2H7Dc0pVaH+K0wl3I1/ehJ
	b8xeSfGvyzm9FUk//WSvSPoeGDF2OSsHEFjTBm5SAVdVhg==
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr822567665e9.24.1796206247843;
        Wed, 02 Dec 2026 02:10:47 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:45 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: [PATCH v15 23/35] arm64: dts: amlogic: s4: add crypto node
Date: Wed,  2 Dec 2026 11:10:24 +0100
Message-ID: <20261202101036.116145-3-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

This patch adds a crypto node declaration for Amlogic S4-series.
With the Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-s4.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
index 2a6fbd530836..de173f40e15e 100644
--- a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
@@ -71,6 +71,12 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
+	clk81: clk81 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <166000000>;
+	};
+
 	firmware {
 		sm: secure-monitor {
 			compatible = "amlogic,meson-gxbb-sm";
@@ -621,6 +627,13 @@ mux {
 
 			};
 
+			crypto: crypto@440400 {
+				compatible = "amlogic,s4-crypto", "amlogic,a1-crypto";
+				reg = <0x0 0x440400 0x0 0x48>;
+				interrupts = <GIC_SPI 24 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clk81>;
+			};
+
 			gpio_intc: interrupt-controller@4080 {
 				compatible = "amlogic,meson-s4-gpio-intc",
 					     "amlogic,meson-gpio-intc";
-- 
2.47.3

