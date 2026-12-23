Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057897;
	b=a94ds+PaZuDQaeG9m+Gn4cYHdCMRtYAtnbm8aGK5vg96lBFD/HO6J9Lidpt7ycEIJ8RE
	 oFtk7xpj2twrc7DOr/2tdD/Q2j21PrmoekkhI1z1gwhMc6Rd+2D0YQ6ObBKV/1oblzX7Y
	 Z/6XYGza/5Kf+dlhn5eKWWfYiSNpRZ9EtQreon9ej5GhTa4wKGgQn/NdNlwv+AGqzZKj+
	 4I3NBwo1G+tqjNaM8Awzxs43A1fUA2Ka7iy58p1CV0o+hxJVhUpTrJwEEQFHMYRTz9YUd
	 kPzXL7UL/Vti4qWJu3vrE9cKD/kbW27y/1+LIHzndiSDPbbm7nj2TmOroKRVDKXuxJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vgjwrDagWbHhZPbEhfahgLlUJ4mSP2d7TOoPdLoQE28=;
	b=ykDV87CPoIKoF88Q+u5O1MbkTvKk50ZYxQoal6aa2acMybr+XajdZzb/64ovTqMvM2Kh
	 eop1S7EZxmDTwMRjoG3aHjf4tAmwZk0qi1tAYIK6RT8ts9cr5UugW6HDkgCKDPCkAPX99
	 HcVQgojhxA27vMaq009xCN34/EBOxnfwibJ5REyW/eFOb5M+W9F9gcTiNWBCjW8p/pBvL
	 NFDX9jSg/XB/beAeUFDmmO+4ak8kxaI9+dW+0Vy+Fw+lqjYL+DKbgXkfCY4qQAKmje0bv
	 /71acO2g7wsxnZSwACyVczvUht2hUOoDJzkQDxZoZgcB1lFeE7+XqF6dnHoxm9u4kQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yle6MR42;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF5D60A261C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF5D60A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yle6MR42
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso21685795e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057895; x=1798662695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vgjwrDagWbHhZPbEhfahgLlUJ4mSP2d7TOoPdLoQE28=;
        b=yle6MR42ZPCNfQ3djw2GTimH0RnKnJohK16vfjsKqnbLseVHiq7P9fyEzx3Pe+NvPv
         12xmd6RgdXy3a+G0k3WhgQBrHcaYjvjZF2JeZnrypDIt8vtOqMcbWo2qVI6NycOFTEuK
         7/lzBXlie7ZaqYoy3t6OyIPi0jd0dqp/+hlxYnYsgQ1ZfPSdemgAbhkEak+rsJ6glQMA
         brMg18WGxqzHaLXa7Z1AGN/cemufz00FZJyxeowPWbvTQjJRQne6nGHRrLL+Auvna1Ry
         iTiul3JtcdMlrNXpjQO3u617t791b5FP03SumXoPJB1BWyZhKlMZCJLUEwbmbXEv+QUM
         Td2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057895; x=1798662695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vgjwrDagWbHhZPbEhfahgLlUJ4mSP2d7TOoPdLoQE28=;
        b=JHd71BeUyxFXsEcl7ewg2ECxFcZnXjiumcxDNgl4TNw93Je2T/9dFhY3IoDwzIcoeM
         1SykYm38jl93a8mlibFnjFdy3iVQIT4JcnefdfRc4Kl78r/qTPIqtOqerWQlHenhlhdV
         Dm1MfLTfIPI2XxyYJC3uTrm2wvutSa3lKaaVGzrIQZmaNTBZC2OwM4Mw5mcmSngOjVIO
         ODM354O5wglKDWJYKVkqypvIe49CxJW+ud+s4YKQCyAMC7wa0RGo+bGL6t+5q6hL0YCM
         zr9cBrJuhjbgzLJKY5rhBaVtD3HGFpTvrizczNWPRxZVHUYll858Cqkmb8hl88I4BVX0
         ZGxQ==
X-Forwarded-Encrypted: i=1; AL+hErEzX8LZwLUsz+Li7vHhVRe+LPN6O9wPNK55TtAMBYWDhkXdNCkIkUvwF0GXq0MINUmph3m8bZAiiXOpls8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXe7RpG3mRtIT5/w9HkW0y2OJU/kxr0x5g9SlbRNRhlafTMNTW
	MqSK6NFHn1zdsoFLMzDyYbdQbogC8DmUyjufSwJ58ct1lWGQhJFhL5O5
X-Gm-Gg: AZFdTZdurLqN0K5LZSO2VxayTvJ/oS7gSUe5oCRTwbjld68fZdDn7YQnBwMtnUYzuS7
	0wLOIXRvOArBx5bVFWuVsPFwFsQJNbdAYCXPo6v4NZayglaFQ8HIZ8ziuMULSUWDaE5BIfcSchQ
	wTxvTCw/3sRYxrtFubLaB6M5g8U/wz9typU6WPJ2ttcCepGi5BIOvzeXJAtQfowB93X1e+RHS8f
	LX96MrEdGVkabCxyTWESsdws/PVuCo8+SsOca/3BGa475ATSo88WZHREQrPNHgqYZFuecQ/1UEn
	QkrBvhpgJPSxoNUWawIeb9G3f4tkwLTtfxkZdfHuJ7OSuY5owAcoHJjeDp3cQW5HjPDWuk7V5oT
	5jSHJwm9s6GoJmqFsxCXdB2wKajYaU7LM6B3qDeRW2s9Wg4242cRuKasQS9H9u052k9Ej5bE7ZE
	89VyTDyg9sNJ6ICURlmIiMI4N9WIqnY085mYLRt/SU00D7WPlh+Fen9PzL6sHZ2rmyWpACMpZP1
	nao2ERe4ejXiOaV+EiOMF8YM0pgcmTWTg8GVAtGgwlEw7gjidLVpiQnv20o+Npu6iZ215ncw5qY
	KEjAyd+5sCgsF9oIdwqPwgfiARWHzDlQCOUpgvaHFLFx2eGv2hKhNrQ+wyiqZqk1cM3bXeRCOCM
	R3jeEESc+aSocEKiRcf0EzvyFmQ0PEp3xiA9L5dDfRfXV42/QYSUGCtPLiy7NL4uq/UHZ2dSWDN
	tIV/489zbVw+tUFXQcPnOickaYWLlY3m2BFvCj/HhJvA9ybqwacduUaAI=
X-Received: by 2002:a05:600c:34cc:b0:4bd:bed9:22bf with SMTP id 5b1f17b1804b1-4bdcf8c0d29mr113512235e9.16.1798057894906;
        Wed, 23 Dec 2026 12:31:34 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:34 -0800 (PST)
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
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v3 5/7] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Wed, 23 Dec 2026 21:29:56 +0100
Message-ID: <20261223203117.1652562-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

