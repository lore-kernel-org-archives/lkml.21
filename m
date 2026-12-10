Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884475;
	b=YGQTtYHGOKYemVzQlRakSJSsbIVXGZCxu+qKmxkYL9IcxCa11nn/tgR5olPgFbgPWHkn
	 Hieb36dafr/UFpYZ0uxlzRiRdH2wuuE6OpA13XDl59ajmPj+blQIP4rnIRNNe7lnnzVAQ
	 pJqNeo0fXkL5t9wGOwRUZyNyuYTF8vxb+WgQTp9qUyxv8JZomTbH1Uu6QoLwFDGa5LfBF
	 vI/Ly8mycPgJbHxswpvHKLvKGRJRdozQahE51RStNvqPgfHfxU5vbFAkoKOZTvi6G1NVM
	 xtwZ6/BC9RQDTkeEnPiDjJ6CVp8vsT0LkMI70arsWkIHUE/mLLdUiQ6+tu6R3NmDEmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884475;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=38EFXnLAwrqqnveGFF3hYFfJkLLpfxdKSJcAQOzUTIE=;
	b=O1q7ytYOXB8FyU8sR3Hj8jLxGVBYC1/VWOgdT7fptL0/5GZ6+643aDajlHJEDF9pmdKl
	 uX79lqN/vJ6rU3ZRehQ6PSOu87b4W0y4LnR8Qa/9GZ587WGZ2oRVi6bA7pD4HFtIOPQmX
	 13tvjdSpN9vu0G31mmq3OB606AAa3ePgqorFWwXIcgYiO+HqM8EDLrafRMrDq4N0OKy61
	 cjPh7jQNIo/UoqwFaR067x/6UjsbDVuZR9LE4v5oR4k18A+Zt7whHeAj8XVwEkIB2NCZB
	 h2GVj+jHeHkanc5oledrIuGDIUDJ2NgT09WVhGbZvdMlXcsT9TA284oIoFmvsUjKLZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Qg3A+Ihc;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19ECE606A338
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19ECE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Qg3A+Ihc
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261210063433epoutp04163b2cb6516bf0eeb7ef6e0e85441c08~v0OiI8hr82978929789epoutp047
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:34:33 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261210063433epoutp04163b2cb6516bf0eeb7ef6e0e85441c08~v0OiI8hr82978929789epoutp047
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884473;
	bh=38EFXnLAwrqqnveGFF3hYFfJkLLpfxdKSJcAQOzUTIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Qg3A+IhclqQkBrgy9sKyArWpF0fy6g6lec4aEk6btGBailxJ1GuNH5VIQuYm3m0kq
	 Firg4MeLfKT8ZvN/RldQEcDWqtOwUir06fur2M44PKQqyQR8lZ+MlmJPCs1hnlXWjq
	 zbU4Z1UvPZYFXqEuqes4zV9kY/Ese5ezLv8RRStE=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261210063432epcas5p28077d21dc548e1f26ef3750943cbeb45~v0OhCqg8s1031410314epcas5p2c;
	Thu, 10 Dec 2026 06:34:32 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.92]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jlNGb2NdSz6B9mQ; Thu, 10 Dec
	2026 06:34:31 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210063321epcas5p2e0160d9ce664aaa31702a5e8541c5ca2~v0NfCSINj1153211532epcas5p26;
	Thu, 10 Dec 2026 06:33:21 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063318epsmtip13bafb60dcf10a11d233ac94d967e19b9~v0NckdSBh2268722687epsmtip1g;
	Thu, 10 Dec 2026 06:33:18 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v5 12/14] arm64: dts: exynos8855: add cmu_peris clock DT
 nodes
Date: Thu, 10 Dec 2026 12:20:21 +0530
Message-Id: <20261210065023.3056582-13-raghav.s@samsung.com>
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
X-CMS-MailID: 20261210063321epcas5p2e0160d9ce664aaa31702a5e8541c5ca2
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210063321epcas5p2e0160d9ce664aaa31702a5e8541c5ca2
References: <20261210065023.3056582-1-raghav.s@samsung.com>
	<CGME20261210063321epcas5p2e0160d9ce664aaa31702a5e8541c5ca2@epcas5p2.samsung.com>

Add required dt node for cmu_peris block. Also add sysreg_peris node.
sysreg_peris contains DRCG SFRs bits which are used in clock driver.

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 arch/arm64/boot/dts/exynos/exynos8855.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos8855.dtsi b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
index a8c3ae72a2fb..c2617cd5d51c 100644
--- a/arch/arm64/boot/dts/exynos/exynos8855.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
@@ -146,6 +146,27 @@ soc: soc@0 {
 		#size-cells = <1>;
 		ranges = <0x0 0x0 0x0 0x20000000>;
 
+		sysreg_peris: syscon@10020000 {
+			compatible = "samsung,exynos8855-peris-sysreg",
+				      "syscon";
+			reg = <0x10020000 0x10000>;
+			clocks = <&cmu_peris CLK_GOUT_PERIS_SYSREG_PERIS_PCLK>;
+		};
+
+		cmu_peris: clock-controller@10030000 {
+			compatible = "samsung,exynos8855-cmu-peris";
+			reg = <0x10030000 0x10000>;
+			#clock-cells = <1>;
+
+			clocks = <&oscclk>,
+				 <&cmu_top CLKCMU_DOUT_PERIS_GIC>,
+				 <&cmu_top CLKCMU_DOUT_PERIS_NOC>;
+			clock-names = "oscclk",
+				      "gic",
+				      "bus";
+			samsung,sysreg = <&sysreg_peris>;
+		};
+
 		gic: interrupt-controller@10200000 {
 			compatible = "arm,gic-v3";
 			#interrupt-cells = <3>;
-- 
2.34.1

