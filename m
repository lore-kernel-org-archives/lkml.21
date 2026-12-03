Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310780;
	b=AhBURcY5y+fb1njjs8fFyvT1+4AQpZl/9On3bBAXn7z7lyF+wXGYkP92uiy0roMW3UEy
	 ZSEt7ufRXf5xre1aHFG8Txfw2fYN2CATDBqN2bR6iEMS6QREEOMC4/1SAcbPIWiAIV4r6
	 8t4SdSN8i+LrZ9kVXeB0kVhNcP+E4GU3VmVDS7yT4soGkwA6S27rhq2BoFyQ5UZocSsNK
	 vCe0DwJ6r3S07ni6icnb0hKQ/a9vm4mc6G0gPMHyW6azyzwJRBE9m9jeTCZg3X8oZCVEC
	 64hDP7pD5Me2M6vA8wdk4ToS9SI/VHmG2KH64fLGYtCyHS36oSmh4LzsXh6ypkVkmag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310780;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=/Sw2AaoE5qb97fcuANhlunyb1IlMHfzlvBHS23dWjGk=;
	b=Bth2FlDsqtG02D5eg32X6VFVql5gyThZxRymxxf1ucDWS7ViNliYYvPFRippxfZgCjxi
	 3RQT8WnrrlHN4lpgia429F2JODAdvunWIqlyNN5c6O+gHa8lhia+SK1lbsl6KgYo3V98s
	 f4Wr0pubhMgzM2cXGIrEwTpjfz/WDS5i9aCLCguCsK5L54S8Xl+bxyn8Ijl66FLIYiH26
	 s8oNJbaOMiaJmaNVHYYZsB6z7EaSM21iO+vWImVfrXU3x/5EekxR052KUbzCXHWhljkQB
	 M4riPsOKEkznwBCHUU6ndkWDxk/lL4eFPso+Al9GgjxlgVP9SyGExyOW7pcO/vzcT0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Ta2Q+sZw;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD5C606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD5C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Ta2Q+sZw
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261203151257epoutp015657dd74931d3c5e58af32f49f5f6b36~txyKWyz-C2438724387epoutp017
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:12:57 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261203151257epoutp015657dd74931d3c5e58af32f49f5f6b36~txyKWyz-C2438724387epoutp017
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310777;
	bh=/Sw2AaoE5qb97fcuANhlunyb1IlMHfzlvBHS23dWjGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Ta2Q+sZwlQZBNWABtjn1r3qR7Y9QbwxeRJbVxm6RpRLIq6S54IKUIKra1vKxc//yg
	 xLKiqwmGph6YRG/TrC3HXbT1f+heXcl9C5C0u+2V+K0X8zVRvWVfxK4Eb8D61s80lW
	 g3rWs4/6ymZIFUBuo/3KTiQ2kw15O/R8m7gidqjU=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261203151256epcas5p2d0b7a9a9db1d3eb7bb4fd49482fdd38d~txyIxc8PN0659206592epcas5p2I;
	Thu,  3 Dec 2026 15:12:56 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.88]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jgJ5z0RNfz6B9m7; Thu,  3 Dec
	2026 15:12:55 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261203145350epcas5p2944fcf2b928542251af44998ec9e8f55~txheR49VJ1874918749epcas5p2m;
	Thu,  3 Dec 2026 14:53:50 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145347epsmtip14e9e6c5cff2afc21ba1b3bf95b8ce535~txhbhxxd93228032280epsmtip19;
	Thu,  3 Dec 2026 14:53:47 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v4 14/14] arm64: dts: exynos8855: add cmu_usb clock DT nodes
Date: Thu,  3 Dec 2026 20:40:46 +0530
Message-Id: <20261203151046.1562399-15-raghav.s@samsung.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203151046.1562399-1-raghav.s@samsung.com>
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
X-CMS-MailID: 20261203145350epcas5p2944fcf2b928542251af44998ec9e8f55
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261203145350epcas5p2944fcf2b928542251af44998ec9e8f55
References: <20261203151046.1562399-1-raghav.s@samsung.com>
	<CGME20261203145350epcas5p2944fcf2b928542251af44998ec9e8f55@epcas5p2.samsung.com>

Add required dt node for cmu_usb block, while at this
add sysreg_usb which contains bits for DRCG and MEMCLK
which are used by clk driver

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 arch/arm64/boot/dts/exynos/exynos8855.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos8855.dtsi b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
index 8ce136e1e4f7..94ddf53556c9 100644
--- a/arch/arm64/boot/dts/exynos/exynos8855.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
@@ -192,6 +192,27 @@ pinctrl_cmgp: pinctrl@12030000 {
 			interrupts = <GIC_SPI 114 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		cmu_usb: clock-controller@13000000 {
+			compatible = "samsung,exynos8855-cmu-usb";
+			reg = <0x13000000 0x10000>;
+			#clock-cells = <1>;
+
+			clocks = <&oscclk>,
+				 <&cmu_top CLKCMU_DOUT_USB_NOC>,
+				 <&cmu_top CLKCMU_DOUT_USB_USB20DRD>;
+			clock-names = "oscclk",
+				      "bus",
+				      "usb20drd";
+			samsung,sysreg = <&sysreg_usb>;
+		};
+
+		sysreg_usb: syscon@13020000 {
+			compatible = "samsung,exynos8855-usb-sysreg",
+				      "syscon";
+			reg = <0x13020000 0x10000>;
+			clocks = <&cmu_usb CLK_GOUT_USB_SYSREG_USB_PCLK>;
+		};
+
 		cmu_top: clock-controller@13900000 {
 			compatible = "samsung,exynos8855-cmu-top";
 			reg = <0x13900000 0x10000>;
-- 
2.34.1

