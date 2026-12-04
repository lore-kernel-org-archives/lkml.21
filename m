Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400144;
	b=q3Nsvhiyv6LdeHbgdEjPWsRCG/c+Gy36dN2S4jmPE7WfkKOqQgxuuyRToMe58jJXUS6J
	 WlcfA3RkEbruj9+d3Y28zHRTBreMcapZYDMNtERYhvQrK4KDAYYeKXtDB1rzjSUgRog7q
	 weLYmwLRyzK3Jt/sNogJYC3Da1ssAqnXmKNJlKEP4B4DniSSALqhPM6+V32YvD68lOVx8
	 B5k7/eo9gKdsNOW3MIgLJJL8A0T15RQekJq9NtUglCx5vEmTnbg43hJk28D3KR4aNoc0X
	 xwo5JEEhQYV63yKcQG0bAm3UO5taL4rzKflbCwvGVtwM2ej4ChWx6+9qb3oV94ZYkTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ftc0LGBtSc2488MAat1Chqm7QBcrjE8sESGZCJnKhNE=;
	b=yJWSEM2qppFW2pYEMz0qYkiTq2Yq9FgPrc2ctZuGEtM5rQHwl8HF6EhHiHiKlR43LixQ
	 c34TsJb37LwNg/NvFbAjoCoeBb3Ksvg1hWyNsaZgdVBGlqJ/ZaYTDczIqYH0Uu/k01VC/
	 tOwmb54oB7scqkQHrJ8Ox6kxUBrbbh40gcU/I13We3+hY+/e8P1o7GOrKm1VB4ZFd7bQ/
	 qQVER8yIwpYhBeb/qfnS+iJffHYJDGEvRkbwaV3oo3r8kIBE198DCF150h10274B74gn4
	 +7h2Fi4JpdlDtrmSrftN+cXGElRft3GjH0S/32waYVFMlpthgVww7wfcBIZ33TNE9dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Owi1Vevs;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4314F606A68E
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4314F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Owi1Vevs
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so751916b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400143; x=1797004943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ftc0LGBtSc2488MAat1Chqm7QBcrjE8sESGZCJnKhNE=;
        b=Owi1VevsgdgpkLnMHIbMw196rf3dhZmRZtC+jGkpUEF5zaw9zSaOaZoqAogMMeWtm2
         J7j5XKldm1926UUnjj93ySifGldRCZoSpfyJVwC4bMBiNK4bSkhsYn70Aw2/bbXEElnc
         UIK3OanC8xOdzDZNxWnUep2pDh+QZ6/5gjCfdmfhu3K+0t2JDkHDIWIGX/P1zjdVRUCd
         aSRD/u+6DrTuh9WGQh3l0/LCbZDfrOHQRKX7TZw5MPgDfQxJnAGoeeZwHzyteHoYy/90
         alTxNpVzpTd9x51czRB20eYo9vq3s5Gc9ZbB96u+cy4+l+pCloSfvbXyU6w4y+hgLbRg
         5bBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400143; x=1797004943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ftc0LGBtSc2488MAat1Chqm7QBcrjE8sESGZCJnKhNE=;
        b=fQfapWSCjkLGutj0AokpgLMOi5LhB4xD2ztbh1whfYQ7I7G5G6b7zC/etDm2hj8o1Q
         bNxy8U/7irbkpYAHK71CMSMeOzU4B0Tg6EZY5HMmGMck1zdLF1SwFjuTgZ2DFMif8Zu4
         MfN9ProxUBdRsGX25Eng+HAu3R0NNKgxgC3o6uufMlSsiqOkz3fZHdfIIhByHGfRrk4h
         uOijImhLlBusyxyK4Lt4KD8UiCuAtS041U/F+a3SUoaT5+/+WHU6CcHrt5cfHF4HPXPU
         ZK8iHiAPXPKZ/OfdJaYlJSs3NOb1QgCylCBeDCwmVc1QRizsaje8/x+vrPZFIvVC/7x5
         kzqA==
X-Forwarded-Encrypted: i=1; AL+hErEmBeFt7iqSmOrymoaswqJ4iZaWXvkW4I3PBXlCiJTpbjX4MI2gz6WHMGjLhyP/0QzoOiW5aS2EuSmclXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8FoKkkZD79UwGN5gZYNMl1Q9b1lFS81Rv5JB/EUU3v8NyTAwQ
	+KfESdStXz9YM1/1IqRo5OVGiHGUWU0QlYiMNjnfH4FU8PnoLoDL68EU
X-Gm-Gg: AZFdTZdqhiVfR2VJXVQ6B6hfj5tv7PR+O9WIvpf2nO6j8wXcFeL/FhPnnwd1LFaycEA
	wml3HQZ+qVo+ptxMVvHleBcAnjkKfi8sK9WQ9zGSV6Vo3cbwuj4hdyxxSHHUgBIpB+UYoROnowT
	Q2Q0p5TbKwe1AgbsqE6u81YlLIMwemVOqn2g5b5JjUOe1HXx3Mx82mFSlFPFzPyz/iiyCxH/FGD
	oSl9X0I6PUx8J5fztUZGZl1TDSUyAHMGzdO6uS352/9CdHQ9T8iwl+i49JrgH1SlWXokGMCR4FG
	v/jQY93CzwNVgsROuS2mnwDBB7V18HQKFq9MZOpDx3ECGKkY7sJem8GYT5HvBSzPgd1/4XEOGkB
	HaJQAnnRWoW5bpAgrrGtxSt+XpDhkSwpiEL/7vQM1T7JA5/4lPWfxkSeXgOD4SfKL88NRpvhCLb
	Z4WXCTt9UiSsF7Y7bviuvQ+dnnpxhVYH6ZHj0aW1SuDztp4FfUZV82wyz6UvDR/utN84i79YcS5
	cXNib6yvwTl6nP9T/S7fr88yRsEreLC1tfdQnUxTTZx8PWjXPzYuUSK0hQCGkLs7Pkc2pGNeb7I
	T+OBFx2Z9ZVMlH/zD/U8qQ==
X-Received: by 2002:a17:90b:37d0:b0:3a8:6045:5a19 with SMTP id 98e67ed59e1d1-3b5e0690dd7mr2156206a91.37.1796400143328;
        Fri, 04 Dec 2026 08:02:23 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm9886080a91.14.2026.12.04.08.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:21 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v3 1/2] arm64: dts: allwinner: sun55i-a523: add I2C0 and I2C1 pin groups
Date: Sat,  5 Dec 2026 00:01:42 +0800
Message-ID: <8489f8669cee9778a6db7ada124ba9a6acdb9b94.1796399781.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796399781.git.iuncuim@gmail.com>
References: <cover.1796399781.git.iuncuim@gmail.com>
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

Add the pin groups for the I2C0 (PH0/PH1) and I2C1 (PH2/PH3) controllers
that are used on some A523 boards.

Assisted-by: OpenCode:DeepSeek-V4.1-Flash
Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index ced544154..eda571c8b 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -156,6 +156,20 @@ pio: pinctrl@2000000 {
 			interrupt-controller;
 			#interrupt-cells = <3>;
 
+			/omit-if-no-ref/
+			i2c0_pins: i2c0-pins {
+				pins = "PH0", "PH1";
+				function = "i2c0";
+				allwinner,pinmux = <2>;
+			};
+
+			/omit-if-no-ref/
+			i2c1_pins: i2c1-pins {
+				pins = "PH2", "PH3";
+				function = "i2c1";
+				allwinner,pinmux = <2>;
+			};
+
 			/omit-if-no-ref/
 			i2s2_pi_pins: i2s2-pi-pins {
 				pins = "PI2", "PI3", "PI4", "PI5";
-- 
2.56.1

