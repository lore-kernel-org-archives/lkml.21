Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967121;
	b=CHqm9TZv5UMHfHCq78LpQZugB/lE6c2GScKaBbz4i2idXOi8Yu2BWIF5nKIpMmZ47v5D
	 sSZy0/MAuaktc5o71IG8kDKubnS2K127JtjPf/6yzwfHCHxEXuGmrDewjsYu3FaWcNXED
	 2IZ8PO7k6x8Op60FikzTDSdasAvV/42bktClZjQD4JWE+yhmZregpocTK9dqidfXmjjac
	 2Up8R2lAtufyOBLhbQhpjxHKoUPjBYIdu5kUZEixR8jNKlmdGkc3rcdTBkXbnyWaSlEiB
	 67L0vcUMwqCX1spoGO5M2N9ZV9fjI/OtslLXGplfKr7eGoKjeCh/RtxRxx1kCv7b3Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qWwaHtphPW5XrXaW+0c4iT1PnowUiGhEpOfKnub5q9Q=;
	b=Yxut0gjo7DmVwLNIcea6OkfP9BUX7fquq9WYzKuJ/CrDGyYi4ddJlUP/RETzHxJ2g3HD
	 IDcAHH3LGgDLjA7uyJrbMbOP7BEySDi0j9V64WZdMFbnhSw156nPAm7G1jRFnifbjcYh4
	 ICTz6B8KHxXomBI8tbABidXiehlkSgEfwC70gkvc/NQw7UUABLC8k1t7xJMbIJBsi0ivT
	 3gsG8JHNutPYpOPP0yjO70MTX0KUSZUg7xJkaEY5BoDbeXUe33fKfjiBftuf8B+wFq0VP
	 rh4ZR6yLQLZb/mfBr7W8cQA+FahB0rr1LVr6p2lLsjP523+iCusb1Nvp+1oOePuN+2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It4LBm5X;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2931C606A69B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2931C606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It4LBm5X
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso889883f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967120; x=1798571920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qWwaHtphPW5XrXaW+0c4iT1PnowUiGhEpOfKnub5q9Q=;
        b=It4LBm5X6d6IJTA/5KDaPQ1FOxc9Gn2eicsaq3RFBttjjWPluf/HeJNBZqe5Y4mF+Z
         kd2IAu9GneI2rim5ujnXeaFxdwO9w+a71ooa9mG6hcY35iK6fD/zSeFqB8yDNMEbF24Z
         uW4LosFdvVOHrBx4fnTw7kCGt35U/mml76LLMjh+iQFz9KygrwiEzMK5WHEgwN8U/X3e
         Sa6ifVqvAqqT068jBAxtuMzTmvAvpZljH+1eB9f8/C6cgQVGDUOSQ6QIRSRV4i7ko3Vm
         58AnhS5t3n4+nV19JPOYitTJXyTcF4l7DuREXGqMG4wMfrpVPi3bV/7LgdVeWvC+PJje
         ydZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967120; x=1798571920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qWwaHtphPW5XrXaW+0c4iT1PnowUiGhEpOfKnub5q9Q=;
        b=Di2FpoelkYoedsNg7/EvwlMi7kI/j4klmQVTBYuAtWjXjQ3DvsrT+4uICAUGmQGo0I
         HPNzgyqtF7piuCcpCh0fuz6hYiluwxivnetsE0/Zbc/L54+jhJZEpzz8gXETGPe9/vYL
         eESHnB7qEQkSDeTSsU4tuAFcjwPP+eWIfzLboPi1+PDzGkt8XAfGiE3Brw2VV/+atPsq
         paAtZzNWxOg2SKyS358KrSI+sqOcpEXg3s/MSJNVPUsOSsnLcJzpDb6R6bBrgWB2QhP4
         ZEwsIXWNYc77TBr+IJ7rvmmIWhPWsR9Bcjml4oePEhLVzcMu+CH1apyiT5QiTlIethEP
         I7QA==
X-Forwarded-Encrypted: i=1; AL+hErE25hfGuC8qG7mWhoNU41C2SvOkoZimtCzLMOUCTnfwA2bSyKyiuR5ZOlqvZpA5etXi1chkTyvgC8eASzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSBOQA02SLBqR+qp4P2mYuujwtl3xf8QtJGzgZx87FrmrUkNV6
	S34DXvLV9JGeSqgzHLrAgflqfoCKbb+jK1LB1G/afineV2WYqPKyf00B
X-Gm-Gg: AZFdTZeHVQYboxxwldFnH7VHyQg/fzMVIL6eW7/0CCqu4h6/qsPkN4LdTstWZhfbgCU
	6i18iRWUiSVP0muiYgPRqauL0jDtXf6Q3T8Tu/Iv/8njxPpvenBKPuXB0Uhku6uq5dtzmKVGAqI
	wC4deWA8gzabT8uQkLzHHt2SnC4Ne+1ExNamdPDggjH2WVLaImVPD0RcjIgF4hJj5fZg3MI5m3E
	a7rwoC3zKfQ1ElcFkM4t8ZD5wut1DIJCEeMaHyNgW7QPuHc5wOxzgyJ01gKx3Y+O8nJDJSUGz3H
	OHGQ3ZQ8wZAxTdqeX0AGdu3Zr+nr+lJGGuB3GIiMqQ6d0cRCgd6wBPwOeouKUdD9PXT+65zjemw
	+6lhF8Xg1SBjWTb40kAg30fxFPBy8Dj38fObnOBpoZClllO/mQkT77Vqooj9Beqzukdbywr9IgO
	vubbbnxDjNdokQfEbDI17l+21R+1ijwkFuvfBNa9k5syuYOvG4PO6xfjQd7b1cmgPShKjmmrhrU
	hjuCfuiAZnGyXIWerDh/S/Hix2zn3+ymF7AQHOX2rFMvB5cYFSFT0o/aocKH3wL/9iwAFUkjq7d
	TJOWU8pwG8d2WHcbBCa9L6cDepBgQ3XtZNfoRrMuvwu19a2rkMH8K4Rqe8SFq3OnS5gACEIYizg
	4V0nwccwDGG/P99RxFTJ948ygf57jpcaZbpKKX6bCxcS1kUNSACVzuSR6F+UlahsF9UHz2+57R6
	rGHbj8ENAtz05DDyo6UYR09Qk6DsRmYVKle6Fxj70DWDA6Uiwq8JGv
X-Received: by 2002:a05:6000:22c4:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4f00deeee64mr5942986f8f.37.1797967119518;
        Tue, 22 Dec 2026 11:18:39 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:39 -0800 (PST)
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
Subject: [PATCH v2 4/6] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Tue, 22 Dec 2026 20:17:07 +0100
Message-ID: <20261222191825.1086039-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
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
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc15a..d3ac8a6e3493 100644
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
+			cpr_efuse_ro_sel0: rosel0@249 {
+				reg = <0x249 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel1: rosel1@248 {
+				reg = <0x248 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_ro_sel2: rosel2@248 {
+				reg = <0x248 0x2>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel3: rosel3@249 {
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
+			cpr_efuse_init_voltage2: ivoltage2@238 {
+				reg = <0x238 0x2>;
+				bits = <6 6>;
+			};
+
+			cpr_efuse_init_voltage3: ivoltage3@238 {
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
+			cpr_efuse_quot2_offset: quot2-offset@23c {
+				reg = <0x23c 0x2>;
+				bits = <7 7>;
+			};
+
+			cpr_efuse_quot3_offset: quot3-offset@23c {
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

