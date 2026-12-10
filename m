Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884480;
	b=QwsLtzCZ3d18vHwpjqTfu54uvYFS9UynDGEM6UhMPxJ42z7H+qge4HycKsN9rfcFp16J
	 mz6nbx6WBoGsL/ZiVXkI+phITLl7UcgKkT/5p9qpLEYdBg8ZGnoDXoxYRv76lhbmtL24u
	 Fqmpp+q1fKPEwV/cRSY9IY3WG1nnMV/6xm4jmm1DVkZriX2o+tMnMqF8mTSaF9F+6rk2g
	 OiZAWgwSV0wIAkaMka+NGQKS5X/acT4sEc0H1rRz6hW5nLuPeaavTANnFk7fkw5PL3Rav
	 Q6yFL7nt6frYp1k961qp7zEO8SaKP0CrsZFPxzjucgV3smA44ZSG+gcV0vzK4Q9JUXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884480;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=OH13rKm6aJnfQFLS+osl1NkVw8pPuW6Hdy0WTjnOhx8=;
	b=lab+PSk/WBHWW6x0epNF9mAZjqVhjttuTxkpKEaRkgFKYIWNFb/Wq3pjAAJkxfX1J+BM
	 LM0GqB+Qcoq3WOBsF3sF72yoX4rX0ldsEQX81BaPd6k0QJpmgPbhXTuDoVewhUJLguh0e
	 9jR7Y3g+lGhIVQA4jdUW3oyfPKNrE8jmJBs94DibkadGmYVYdpMOM5Wezo+/kqOa3rstM
	 qPdz0eyuPA72BcDvnWqG2aB+1anWXCz+FFhcx2z/U5mNAllqzhkB0tkCPcgO/i723Ewtm
	 b3jcod0h9qJFXsD/1n1GSc4preR4nJlPPnVAryizmwPGmYnj7Z0zzX5DS07wEXvcCSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=aIfSm3Ep;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4C7606A689
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C4C7606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=aIfSm3Ep
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261210063437epoutp02a6450cc31939a7b16aca9e84f99d88bd~v0Ol2ByC_2313823138epoutp024
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:34:37 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261210063437epoutp02a6450cc31939a7b16aca9e84f99d88bd~v0Ol2ByC_2313823138epoutp024
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884477;
	bh=OH13rKm6aJnfQFLS+osl1NkVw8pPuW6Hdy0WTjnOhx8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=aIfSm3Ep4e03XeNpoUJJWU1zhKQRUQ6AMtL1npQU8Wk2QH8N9wQ54T5l/GIpkQM69
	 E/cvCwntYJcl/eItK4HfRhwbs0DAjzUxBF0+Lkx0TJ65L38nDXSB+SPb4B42tZrWXp
	 rTfK7QCmr68cLMg4Q9gfBM4wj7Ai0mUyE3Cw8f6M=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261210063436epcas5p3f4b01749bd2cb9be3808eebeb32b3af9~v0OlByFqj0665006650epcas5p3f;
	Thu, 10 Dec 2026 06:34:36 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.92]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jlNGg3pQtz3hhTR; Thu, 10 Dec
	2026 06:34:35 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261210063324epcas5p3a7cce860150411fe0f64439ae9076ff9~v0Nhsk06I1747917479epcas5p3N;
	Thu, 10 Dec 2026 06:33:24 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063321epsmtip1f4c9e0b7a91143afcad1cae8678ba9fa~v0NfRFI431881318813epsmtip1V;
	Thu, 10 Dec 2026 06:33:21 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v5 13/14] arm64: dts: exynos8855: add cmu_hsi clock DT nodes
Date: Thu, 10 Dec 2026 12:20:22 +0530
Message-Id: <20261210065023.3056582-14-raghav.s@samsung.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210065023.3056582-1-raghav.s@samsung.com>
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
X-CMS-MailID: 20261210063324epcas5p3a7cce860150411fe0f64439ae9076ff9
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210063324epcas5p3a7cce860150411fe0f64439ae9076ff9
References: <20261210065023.3056582-1-raghav.s@samsung.com>
	<CGME20261210063324epcas5p3a7cce860150411fe0f64439ae9076ff9@epcas5p3.samsung.com>

Add required dt node for cmu_hsi block, while at it add
sysreg_hsi node which contians bits for DRCG and MEMCLK
which are used by clock driver

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 arch/arm64/boot/dts/exynos/exynos8855.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos8855.dtsi b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
index c2617cd5d51c..8ce136e1e4f7 100644
--- a/arch/arm64/boot/dts/exynos/exynos8855.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
@@ -241,6 +241,27 @@ pinctrl_pericmmc: pinctrl@154f0000 {
 			interrupts = <GIC_SPI 395 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		cmu_hsi: clock-controller@17000000 {
+			compatible = "samsung,exynos8855-cmu-hsi";
+			reg = <0x17000000 0x10000>;
+			#clock-cells = <1>;
+
+			clocks = <&oscclk>,
+				 <&cmu_top CLKCMU_DOUT_HSI_NOC>,
+				 <&cmu_top CLKCMU_DOUT_HSI_UFS_EMBD>;
+			clock-names = "oscclk",
+				      "bus",
+				      "ufs_embd";
+			samsung,sysreg = <&sysreg_hsi>;
+		};
+
+		sysreg_hsi: syscon@17020000 {
+			compatible = "samsung,exynos8855-hsi-sysreg",
+				      "syscon";
+			reg = <0x17020000 0x10000>;
+			clocks = <&cmu_hsi CLK_GOUT_HSI_SYSREG_HSI_PCLK>;
+		};
+
 		pinctrl_hsi_ufs: pinctrl@17040000 {
 			compatible = "samsung,exynos8855-pinctrl";
 			reg = <0x17040000 0x1000>;
-- 
2.34.1

