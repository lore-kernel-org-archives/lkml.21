Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462545;
	b=N/w5NXrmbkoloQA7Rrn6lyZsm1CStfJC+qPahctBh2vuP5iN3/WH/C8C78uf3wxSZCQY
	 rWy6qSzODMRv5aoTtNXpIvk/BjuIhP95VGdCULGgyQvn7NfN81Eyvo0hXyXe0AosVcbUr
	 rI9+ZI/VXZB+yYYSjFzydShgNvWswVtgW1gXdCw+jegKUrWRgQP70gBLnO1BV3vrMLDQh
	 jntZMb/n0vR3mLfD90XTJrqUg3OqWOFkJ/qB8sxd0ce2KdqYiWPPElSO0gSYuq22hEmt+
	 2i7wygu7SuCwTCrRtI2+MiUhtZtvaKFONc+RciKOcmkHYeHMiFU8haNkcgz7R9rfcug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HY1aCDzJUYGlfZDYimK9y2vgaQ1WWj5O4JQv1Sc+IMU=;
	b=iO9d5AZtV0/kYdAri+la/y53uVJDl69EBtAGiKO4zgvAUW6f9u12EwLgU1CVtOH0h5eB
	 iG669/fymWSYxFWO0Fm0Jc3VDXhT0KAWZirBdikJtMy3qnk+rOC1KXVx3sW/w97QISHKa
	 zax8Tu+LJqJvM/wTjGRZeo3qlVYs+pn+trzOtgMxD6WeMUwllWznZOqDgWYlysR30Chza
	 GXoGFil05l/V1TPSRMn1/oI9S6RsKPd6CvKdFn+1fSG58SolGeWmoqVbosJc0+aFB7JiE
	 DMhyk92ILXLkd74j/02Wgh9cSL1hiCvNzLrjpWkBX1BgNp9E//wu6B8+5Ws07IkomBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwtZQQhT;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1F160A2607
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB1F160A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwtZQQhT
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so48516995e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462543; x=1799067343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HY1aCDzJUYGlfZDYimK9y2vgaQ1WWj5O4JQv1Sc+IMU=;
        b=FwtZQQhTbVNi2BQImDyIDnFa2R17lJeSbXLupoS5yToZ/Nv4fXNrbytzhEEQloLXIm
         h7EIQSlLXyixQizqlsvgUJmPPsO+xqZj1Fpm5Px7cMTQMrVlOp8OIanB2MyfjoO/iy0q
         VL/CIbNU6yJB4Vkve/6Mzd/Iu3WYLeqZMMMRUXI5m7pslBTqFU50IpkYMGo8jkJmOwaO
         YtQcilZhlcvH7NbjxThLvxwvBWciehJWq6wP3AzoyEWmRNszj0g2y5KTNaEcL3UW6is6
         Hv0VeFH3xRqkmZoiU5+S6CYfLTduvjAWmimKzYKmaSwMqJKtRrDzpK6HEANY5WWDvtZz
         Je2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462543; x=1799067343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HY1aCDzJUYGlfZDYimK9y2vgaQ1WWj5O4JQv1Sc+IMU=;
        b=rnlUG/46AJ930gD7e5O7l9LKrsLupqlMoB7KnWyUeCCrEdPwbrukKcEHoz2i8D9CWe
         vKPkEhlkdNe7kRY29+y3gCFxZHSTNgCdoZ2hWxEWmLLRGbpgzfF3u1XMmlFuJ5yBY9aB
         WLtEMJQQOwRfYXc7wlJb9N3AItod9f7pRXwJq+vsqC4lppHcBYtZ0XwikuiDpHmKziqS
         RMXAnjz4o+J6YSv2ouXaeBbCISJaGdLhq9Mb8cH+qyxzadnSoGCXBuUmzVQMBbHJtgMp
         EdhNaGK7WICKRqC/bjWoym0zg575YOF3iWsJYk/kJld6makRFIsoAeeGWAl9Fl4rE7Rv
         whzA==
X-Forwarded-Encrypted: i=1; AL+hErEZoKc0tq2TwvoFoDdiCmmFR6nmpCT27ErX1UW4jvHK4rf1dGO3TJZV8aYE3DnAnh0gHAAZn+FXPAdZOBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uETV87h6X4NU7ZV2DcbMt9S4e/OKNr9RCqRaRdIjuGMh7QTYW97
	jTWOTYiQcwDWfp0JJdB+qckJkFQRdXo6mj9RsAYSbP6TQtUNAxCEdqtg
X-Gm-Gg: AZFdTZdP1CUJTyShRhuuzKAVy67AgzU0ffUXKJ0zdRipfQC6cBDN68RwjhXgJXwi14I
	c+1xPe4MZCXSCUFwVGt3Iuijl4Sb0yBqKFSsqkwOp2MVXVLNdvZqPO/7MWBKlrRkbl5/x0f08XO
	eKHQfwNv0VIFbJcYHyX5B1QYTmENACF/rKdfhBu5y4VB4p5KkieXh1veYXzgsYdE573bp9TZuJk
	sMLDloFgS0Z62Gf5bQTKBfF6Zfq7UFkPNMsB8ePZBoiTGmX6YqbnrPrnZtYOtV1USgGWhtQERGY
	QK+X8VFFCDKYSZ6tzI41mKhmdL/13+bbZ99C09FesCB8dgyz+eWeNwB9Nmx1/3gkqwFuuhN+RpU
	BAe8hAYrj06b16vd6u7JMc/kVbViEg4vOIcUAXKRi7ud5hw0mSuMMn5MKRDACT3Roa4BJ4zXC9g
	yMO/g7dErkpwz1CIHl8V+BMn+67LJtmBGpcIzRMj+mm0lWN2oTObKXRM0ONbdwWJ4lTYdMHi6q9
	zvLHT81m+gIP1zKx+0JqhT8swKJxRLIrHuB5FhcsUaBXd1EwbBQMJW3FcCQAuTKdoWQMFvSspgG
	zOZkY4vH7I3MHho6LwNCku9NULWa6CuqClohb/hNm99eNSjE7/eJwSw1PMxvCyAp0lOdx0TcS6a
	eo2y3ehiYox6MwQvIUncpbga+SG2Z4Kjt9k/c0SJd2ZBxDfBosr6G+o2VkFfR86Xx5BCWIrWX6k
	0kjh3Cbd/egwt1uBcUQ2648tfRVP2aB1CxIUCAOp+MJeg0Ub0BF4LXpWc=
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr296584855e9.17.1798462543110;
        Mon, 28 Dec 2026 04:55:43 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:42 -0800 (PST)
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
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v5 5/7] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Mon, 28 Dec 2026 13:53:56 +0100
Message-ID: <20261228125528.482525-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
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
Changes in v5
- No changes.

Changes in v4
- No changes.

Changes in v3
- Include bit offsets in the unit addresses of cells sharing a byte.
- Reduce the size of the third ring oscillator selector to one byte.

Changes in v2
- Add the QFPROM cell for the CPR fusing revision.

v4 https://lore.kernel.org/r/20261224164554.970498-6-robimarko@gmail.com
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
2.98.0

