Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130773;
	b=N2M7mVa2gJiL1X2fKgMB3dTzVkFjreihJ08nO+70NyNGpcRoKQD2KBIm1ag2+ZA07bqg
	 SgMQXVMp/Zw2BfKM5fJy3AG0/Q0b/lq1cfgq54kANTAskh8MjGO6H4iC8Vt3iSgNqtet7
	 FSHMot/OQ5mZmuhmo4ra72KRMdBks0xk+rQbAF4KC3Ao3YjliaIX9wL/wsCmGPj9q08+8
	 PhhD5XBqKnaennUfSb5Tv0FnmPLUwlybzR34OOBWsnOP8fuJnj9eTxZj7JsYdSvpf3jPa
	 RdAGJtGLcNfyyc/BMLxV9OI5rGLopefeHksKFshJLXQMHYUU7AK92aiO5Nz3L4IIQ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nvD6jHqWRuFhXWoMvDl2lB/nJ5Dh3lItSPomVjdQ8rk=;
	b=ZFKD2FPewOeGgPsNtl3q/VXs7NhMOcIYRT2re2unY/M8EatWROm4Zmd32KHnQrQNLNyW
	 2N6JmZRxnUv5MGalTZyQxm4nZAw6UB0KxS+VpBPdlLpl2Xia6BSYJwUsh7+gmd64UhLEA
	 9Kc0x7zpmrtzrE5DVlscAZNZ3L5UnpFyGiN4DaANymyFqtVAEyRcTSsfqUvv04ECN40d9
	 LK+kRnFyS4aY/5XZwmbTKLvTs9EKwKcsFrrmqqNDuzLFiUY669cuu3AXkAX1hFl030zmU
	 sxANTyU3pRfaTPh+GcK4vdKNyDppI9qt0Uv4Zhlf38lyBm7JboIYv6LXhqjWsHt4+cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D601WN5/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388DF606A6A8
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 388DF606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D601WN5/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso28284445e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130772; x=1798735572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvD6jHqWRuFhXWoMvDl2lB/nJ5Dh3lItSPomVjdQ8rk=;
        b=D601WN5/U6QKKFSDNc3a+qmESNUJ/ZPIECSvIEfNJ1tI5+NEIU9Qx80Dzxc3UypxIg
         cNXJQNX83y00vRRvxlT6ujNZTMyHp8B6DEKZ09hMEr/bFCtOgGfB3r+GJE92Bz8Tu3Qn
         3px5gHqnl78TkjA6HKO5c3V98HFj3KtXvkGAXakYKNV/3TRxOJ4PT9nBwk9iGzpNZdU5
         KwaGa/QHyRzKxUy/falSLTiCql8npVDIM9YaiwkwLgJJcHJcMr7FGgdv5tFW1FgOt9Sa
         EdjoZLa36UBgAinSUBBN96jUj018sVja/vq6s+wp8VeWBG0Fmym0bBdO3ksZZdVmc6rp
         gIgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130772; x=1798735572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nvD6jHqWRuFhXWoMvDl2lB/nJ5Dh3lItSPomVjdQ8rk=;
        b=RFQzGKcgQBuFOXSIHoGJAruwZZ2a7mFd8n0GOUvA0KlJ9CfX5d+ZflEQ/gZiTT5Swu
         b+oL8TBGZam75xwlVsOmg3HruavZoEy7zVQQ4/GWj8lXPFmsES7MFVb26Tj00M8w8uwL
         0lmgJR/wRkJliwRLc7NMU3RTe0s85sivilu+sAzivnXb7Y1a8Em9BgAkRieRwRcOUZ2t
         Yhf+q/dfCMPMfMgKrDgw9HXLGezDTK07vRjosvsk4jeIR8X/0rOZ6tKrUH+r/+hvGYiV
         oukoIpVMx64L0p5lwUAvR5mpIua9kZlhjwN1F3bE2CW8UXI7Wj74t9QZcnXJ7QYcXhwn
         g4rQ==
X-Forwarded-Encrypted: i=1; AL+hErHRStAXLiPjgW8Hqhh3t6QOPE2uL9ni+w8/axqmdkzU944P388KNE2Yh9s9K95n54lERs/mQ/9cw31x6KQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJodT4XaGYZRFXMX9TXF6PoFiYZDst1coinLrqYYQjUicWeeZn
	4XkjF4byOLezWPVFRBGaihtNvf7DfRPEYGTk/a4WWqKbRS2y5Vvfb9hPqEmUyr0bVJkD3Q==
X-Gm-Gg: AZFdTZfx72TsHrPzt5TK5ZI8vybYZeLl77RWJydyva9U1yXFClRUI02uweAl1dJkijU
	8cX8dT5TXykubJgVdOhQuOkE4gYGCzGJhuvF6llwYUEZmB9Hmc2+qg2cMdCO6DSiVgimc4qzYWm
	gPayQp0/ZIF3cKDLO2XVonwv5cdaZ+KC4RkOZVvrKhiPx+fnWEj4t0qsMAaUzlN1musJ7vAUB+V
	maQZijquW7O5QVsBwPW20TzzUEsavjJSxNMwQKxuo2dcKrKIyJm1N4qqFGAV3ffxvPjRRMVBoAh
	qsNlwkNZO4Ei91U8jt9CkA2wiLGyd8t7vlDMPzxvS2lYMVNxIMLq3AROp7gDb8teWj0HJwAvNIA
	2aUwEkD+x4UkobDWbaKJvPw4S3goN5CZ0q3dhYNOJmRZvcTGRswX8OCJKrMSD8D8fQsh9nBTsXK
	GsxWln0G6smvyR/ksuXnqyN14Eimn5z3ydCAtsNq0rynszxgYI0wSjy1uc7/l7vyirhO7rQmmhZ
	PiSK6WKWrugsL1GEP4Jk+9Vr5ZtTTIqcIawtTuOGeWYcu+rHxMfVysFzmdQUrVSxJXzC9WCCKuN
	rT83srT9Cc8xEOnLSrFdDj9Vd+Melv1/sJP7KhUrWRKbqGN3dRH/bNoyzi5O7U6TgyYcnA3+ICl
	H5tSWiu6c1BB5ZSa6m0FJs6/AuAgVDeMC2Ov8FKGGeEbZehE9CRU6dIeHuA7wWiO1nfgGRXigk0
	wGwkkTYJvYGfQgN18+fZA97vwzN3KoX7r2QWporZqLWKr+hw2d3XfZx+s=
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr179088345e9.17.1798130771575;
        Thu, 24 Dec 2026 08:46:11 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:11 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v4 5/7] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Thu, 24 Dec 2026 17:44:36 +0100
Message-ID: <20261224164554.970498-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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

Add the QFPROM cells for the CPU speed bin and APSS CPRv4 calibration,
including the ring oscillator selections, initial voltages, target
quotients, quotient offsets and fusing revision.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v4
- No changes.

Changes in v3
- Include bit offsets in the unit addresses of cells sharing a byte.
- Reduce the size of the third ring oscillator selector to one byte.

Changes in v2
- Add the QFPROM cell for the CPR fusing revision.

v3 https://lore.kernel.org/r/20261223203117.1652562-6-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-5-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc15a..1771130f9d5e 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -281,6 +281,92 @@ qfprom: efuse@a4000 {
 			reg = <0x000a4000 0x2000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
+
+			cpr_efuse_speedbin: speedbin@125 {
+				reg = <0x125 0x1>;
+				bits = <0 3>;
+			};
+
+			cpr_efuse_ro_sel0: rosel0@249,0 {
+				reg = <0x249 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel1: rosel1@248,4 {
+				reg = <0x248 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_ro_sel2: rosel2@248,0 {
+				reg = <0x248 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel3: rosel3@249,4 {
+				reg = <0x249 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_init_voltage0: ivoltage0@23a {
+				reg = <0x23a 0x1>;
+				bits = <2 6>;
+			};
+
+			cpr_efuse_init_voltage1: ivoltage1@239 {
+				reg = <0x239 0x2>;
+				bits = <4 6>;
+			};
+
+			cpr_efuse_init_voltage2: ivoltage2@238,6 {
+				reg = <0x238 0x2>;
+				bits = <6 6>;
+			};
+
+			cpr_efuse_init_voltage3: ivoltage3@238,0 {
+				reg = <0x238 0x1>;
+				bits = <0 6>;
+			};
+
+			cpr_efuse_quot0: quot0@244 {
+				reg = <0x244 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot1: quot1@242 {
+				reg = <0x242 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot2: quot2@241 {
+				reg = <0x241 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot3: quot3@245 {
+				reg = <0x245 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot1_offset: quot1-offset@23d {
+				reg = <0x23d 0x2>;
+				bits = <6 7>;
+			};
+
+			cpr_efuse_quot2_offset: quot2-offset@23c,7 {
+				reg = <0x23c 0x2>;
+				bits = <7 7>;
+			};
+
+			cpr_efuse_quot3_offset: quot3-offset@23c,0 {
+				reg = <0x23c 0x1>;
+				bits = <0 7>;
+			};
+
+			cpr_efuse_revision: cpr-revision@23e {
+				reg = <0x23e 0x1>;
+				bits = <5 3>;
+			};
+
 		};
 
 		prng: rng@e3000 {
-- 
2.56.1

