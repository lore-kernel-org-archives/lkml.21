Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975012;
	b=J4ATY+ZdREK+Q+XsAuLLHv0CcrrxEpGeVAyCDw989x5ACY+5iHt0DK8GZ8fs9tfHyRt/
	 X7tABliDlyDr/0MpjUDxMDl9YtvW8Fz7zFIzuDOsyHL/NRzAc4t2G7GybHOr70T9sEs96
	 +e3eSfuvKzrX4ecNvcAtOeIwlQvhjIKnfY9Yuz6qspvmiAHWhF09Ujy8rVyDnd6n1u0hx
	 vc+8R30GbwGG0pcHLsBCaAdAdwM+zENgm/+o9F4L/gxxIhMaKOYUlSsN0J8lzlPdiKTie
	 Mj7v7jCUpaBDKII5qAipjpHXUIN7sMu9AuEKjlRVmyUICD15Uut96bvowpO0vBVJDTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+Pr7QCqlirmvfdpI7hyBjPTch9ToVxRDlhzsSYiyfo8=;
	b=s2qnJF5pNW5AdPoKb/Hg0GYHIixW+o18/BqIV3IYYnUcCjLYHaaAZjiIjCmi8ligeN8w
	 XqJ58Yrcq8aecOzTy95y6/ZRhBenpA0h0WiRwuTr3kyqPcl5FDL5XGoqtPXypAtZ//kqJ
	 ZPFAQ7km+MN7atMRIuig0JiEwPgjpiDIKGKEtlpkg+vloBsS6j5WCbGCwIUX7lfkRuXrC
	 w5KbeXiWgBaacb1Irp0EVm3pw+nOwMrs99UZ/YsrO0dN8dFo26UYH5yj2UUel0j10kM73
	 nz/0cZOwcbNR/OVsLBcDs3oyI5eILPbs7n4Ehe0cBlUqYT+w35m0Oo6i255jWJt4AvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="F2hyFA/R";
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BE7606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49BE7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=F2hyFA/R
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1237597a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975011; x=1798579811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Pr7QCqlirmvfdpI7hyBjPTch9ToVxRDlhzsSYiyfo8=;
        b=F2hyFA/R64VrGl5yS/dGUz4KxQaSYRIvIo6SKeMLJdDI3/mX4HuLNdRLR8FErsZWea
         WjwzRceEYFFiCkE6/NhMdQlTRet69zkyuLbDI3YWHfvnGkUD5M5ybIjgjDqyWNtJlmiI
         LwVSbZrCSaoqmNGlRbZQoclZdmREYTki3GxAKf3KdbRZUe714NOoZcXoAKxO5HucTyZv
         3dcF6O9SKBJHMQ14kN6DT4BJqAgXa0/M/8Dd2DAFmOH0x/tav8uKVu/QncePHMCLMQ7s
         CEz7CHP+9bpYDJEXM0/4hzkV08NfWUA7fu0EiiC+eMY4+iUzX1cOX3FNA0+y6o6cJzvP
         OViw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975011; x=1798579811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Pr7QCqlirmvfdpI7hyBjPTch9ToVxRDlhzsSYiyfo8=;
        b=aCbU0nCa2w4oqYBFU5TRzIGxATMfZ0+bYjMj5OjIaOn2Fj0rUkofWU0RofMkmnEDoL
         ERDqgvUKstEHKG5BW09c1hf1HQSsU37vvnMJQw61gwZWLDp1I6vKaDxufahnOilGn/pX
         0M9ybVTABDcX3T3Ozb+iz8sWts2K9Cc+fHK3MvINgMD+rkJ3jIW5+7r1ibO5EVUyDcMr
         UUITh2VVbeznVcrqLaMiQAivOgrD8BQiqogLL9sJKhS1BSwdwK9ttRXkYUybkxLYfaEP
         irs1foMiKBPWAr2Qs1yifTN/RrDu/93YcFoHtOSiNaeUAPs4w+WE5fdxr3VVlwS6hRah
         5heA==
X-Forwarded-Encrypted: i=1; AL+hErEig/TI4oL3+Au9Z9J4697Zia9E1ziEJhyyzGoS4XBnuEGOKHPwC7eVK/lKGDzQ9PSPkdGV2ncxR9CGhEk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBlTp8I4auvBf2U4Q7xKXI3J4g5tX0nZABmwzgzhD4mUzFzMcx
	4Ypw6UrL6ygCA9ulKnbHDKXzQDmi6PwiM2ij6fJo8qRbgVMO+8P+OmglZX37XD2U1A==
X-Gm-Gg: AZFdTZfVItEieGQBB9lmbr8drx0bAWvmhZVbL7hN/uFQyDTF+oTba19zgZZXPOfu8g/
	2b/fLEbM6AV8zldjhkTQ2z7gO0kwiM3zkF4qlCi74xUelI2HuHO6Re/L1TpstgDlEwUg5Ephm42
	cyofrLq5bNX2DyfCV7uzwt5cXbVDIIftGH7aAsLtPQiSCbF765kpU1YV1334QQq0if+z4WdmFrm
	GI+zr+Z0kwqRNulzR1i+2hfs5QIXdS8BNpCy3KXYLQI2wgPAXsh8Pe4zN8b1HLmcXbZSf5yZpY5
	KiAqVzguZ9+Eq5z6SKK8UVQ2RHPTq9XJMmbjwe4UpZT2aHQe0GCls9qivkrsWPxB+8B2b1VyuVf
	3vC99nr6XG4WJhb38n0WU5CzoDoXMqNi/KX/OPB43mZ+wxmCTtuK1SZLN30DxwZYnhVDwRQD13w
	mJOxKSOcdljA3nTKX5jRs5XrQBjmdeesAPoQPR6zyjyf4m6fv0riWnxk9tSAzijFg0dqY1ieKg9
	Tu/RAAfaqLlHvsr+3MW5lQWkpylpa2ZQaXJukvM6HusNOe+tZN7CUEQ1JQ3J7rEf8dS/p8XSgb2
	YiRmeOprOJgnzMEA+wJnsnAy0Md1D6hhmPt2IhqFt+z4g8NzXDtqR4cJEVf2OVAzCR+fychtEze
	uhDXSVlhUDhbC/8qKwJ+6NRP/ZPzGiiew2+RJO8zieqTsJBlxunWhX/AF3SnexYdtOhMsS/ysic
	DUGeOOXfs4Kz2iU/rR/aPiN7zmN2pN+lz2/m5Vhu37XWSHbddwIk40u7EBvK6t+gKQdjot+JOMZ
	fJauVjfvmICqGfqwL1kQXABt6mYSbTpEfvFSsuLMGgkzebT2gH3S9JDCEuEviIyEP4viMyw9zO/
	fckgBHK+HttAJBYrvAc8UtZaIczRJ0G/4b41nC72SyEc8Gqe0xxK
X-Received: by 2002:a05:6402:4510:b0:6d0:e82f:de05 with SMTP id 4fb4d7f45d1cf-6d2ff5e4d76mr1932315a12.9.1797975010802;
        Tue, 22 Dec 2026 13:30:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:09 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: qcom: ipq8074: Pass the USB3 PHY PIPE clocks to GCC
Date: Tue, 22 Dec 2026 22:30:01 +0100
Message-ID: <20261222213001.1600696-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222213001.1600696-1-julius@bairaktaris.de>
References: <20261222213001.1600696-1-julius@bairaktaris.de>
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

GCC finds the PIPE clocks of the two USB3 PHYs by their global names.
Pass them as inputs instead, like those of the PCIe PHYs.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc15a7..ca8f802aa3130 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -390,13 +390,17 @@ gcc: clock-controller@1800000 {
 				 <&pcie_qmp0>,
 				 <&pcie_qmp1>,
 				 <&cmn_pll IPQ8074_BIAS_PLL_CC_CLK>,
-				 <&cmn_pll IPQ8074_BIAS_PLL_NSS_NOC_CLK>;
+				 <&cmn_pll IPQ8074_BIAS_PLL_NSS_NOC_CLK>,
+				 <&ssphy_0>,
+				 <&ssphy_1>;
 			clock-names = "xo",
 				      "sleep_clk",
 				      "pcie0_pipe",
 				      "pcie1_pipe",
 				      "bias_pll_cc",
-				      "bias_pll_nss_noc";
+				      "bias_pll_nss_noc",
+				      "usb0_pipe",
+				      "usb1_pipe";
 			#clock-cells = <1>;
 			#power-domain-cells = <1>;
 			#reset-cells = <1>;
-- 
2.53.0

