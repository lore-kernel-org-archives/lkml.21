Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358108;
	b=5oVTneR8vjulE4Kf8vTHAorlZh4B3w5IyHNjBFBj5TvwuckUNWsuefu273ZpIAMPX0YV
	 a0hToOMcU21VTO+1Y+XBpue0KBbDnjjm1x4M08Bco45xyxaUBOIPmvGPfkFt3JVmcJqaR
	 b7WjbzbR7pouFxIHRPqHv2/HlT1zpbn5vYZ+4jqzF1rd/Mzwoj1v5oJ80w2jOrML7VdE4
	 LEBnRHpK/vqX7Rde3NCvvFjOtNPSZ0jBxPOVoDn3Pmz+THocc53qfmrqOX/HXowQtAjVz
	 y+giqN3gT7tQXfjDgLaO0UDRmzF9q/dD7EShVW/R5fmlO8NBrlHGUpPhOuATZbkYO5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358108;
	h=DMARC-Filter:DKIM-Signature:From:Date:In-Reply-To:X-Lms-Return-Path:
	 Content-Transfer-Encoding:X-Original-From:Content-Type:Cc:Message-Id:
	 Mime-Version:To:Subject:References:Received:X-Mailer;
	bh=IX6MHTAc/+vOFyQBEn4vf/UcY8Ku65Wj2bER/KlQTXo=;
	b=T5YOi3sCm46dxIkbHbtmsk7452cqM1XYhf1ozaJSgnwu0U/SBHA7Rm23HmQg73NvcagN
	 QvHBVWEvC7Zf8/YZrfk+gHqlBLaCtHDeqULCiX1GpHHDxdBarvEEH72sBXVgVQXavAtiX
	 QFGBOiYriHmGiN2jC0mt5hE9msjx1YlD/qCR2TBWK0pi7PpLWNp4PeaSb3zQpvrGelToy
	 p30eKTbHmUbn+kLwXUWbgSLEvT5qQYp9uLvHtnCDqmVvLpH+PHna6/xCSqFxIyps8UUvY
	 bl2zfPnGBAbH4+B+iGDsDhuUZZ+6FrFFW+X3vTgpiZC/aCAcTAGUYuLEooYM8juBwxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=m4qRbn7X;
	arc=none smtp.remote-ip=209.127.231.29
Received: from va-2-29.ptr.blmpb.com (va-2-29.ptr.blmpb.com [209.127.231.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBB6606A684
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBB6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=m4qRbn7X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358101;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=IX6MHTAc/+vOFyQBEn4vf/UcY8Ku65Wj2bER/KlQTXo=;
 b=m4qRbn7XSKSFCd1n+FQVcG4FvwOiEf/jUxHs951pUBbDi8POaUKg2lIonx7Ao0lMZ7pH84
 YWXuPatEu2UzPSil2hfqSE6/UEiBmeTcziry0f6nIK+Es+ikfJLDt2EE33kqd5XOO0hLjQ
 mxeG1nn6Jd0rkWWeIaO7xeEpVBn7KA8XiFfUBdx4mDNmdYHjMp/JnpD+a7ZZ0VJk89hUFb
 aeuEYOdY2GsU74f3kfeCnLTRdHS5XhvVzn4lyjCOxW2xDd1EsU20z45WWSsI+NYvIt9UJa
 zBwNujfTRmXZo5nxQMF4jzZwINn/tMJtdYFhUT+mYnOjA2Yzt6b1mv1DcUZAVA==
From: "Wang Yang" <yang.wang@deepcomputing.io>
Date: Fri,  4 Dec 2026 12:21:09 +0800
In-Reply-To: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
X-Lms-Return-Path: <lba+26b123fd3+02c9d8+vger.kernel.org+yang.wang@deepcomputing.io>
Content-Transfer-Encoding: 7bit
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
Content-Type: text/plain; charset=UTF-8
Cc: "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Yixun Lan" <dlan@kernel.org>, 
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>, 
	"Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	<devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>
Message-Id: <20261204042112.2985112-12-yang.wang@deepcomputing.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
To: <linux-kernel@vger.kernel.org>
Subject: [PATCH v2 11/13] riscv: dts: spacemit: Describe the K3 eSPI controller
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
Received: from ubuntu.. ([183.23.101.24]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:21:38 +0800
X-Mailer: git-send-email 2.43.0

Describe the controller resources and corrected link properties.
Require explicit MEM1 configuration; retain the BSP value until vendor
register documentation establishes a different interpretation.

Prepared with OpenAI Codex assistance.

Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8c..88a265973d13 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -648,6 +648,36 @@ gmac1_axi_setup: stmmac-axi-config {
 			};
 		};
 
+		espi0: espi@cac8c000 {
+			compatible = "spacemit,k3-espi";
+			reg = <0x0 0xcac8c000 0x0 0x1000>;
+			ranges = <0x0 0x0 0x84000000 0x1000>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			clocks = <&syscon_apmu CLK_APMU_ESPI_SCLK_SRC>,
+				 <&syscon_apmu CLK_APMU_ESPI_SCLK>,
+				 <&syscon_apmu CLK_APMU_ESPI_MCLK>;
+			clock-names = "sclk_src", "sclk", "mclk";
+			resets = <&syscon_apmu RESET_APMU_ESPI_MCLK>,
+				 <&syscon_apmu RESET_APMU_ESPI_SCLK>;
+			assigned-clocks = <&syscon_apmu CLK_APMU_ESPI_SCLK>;
+			assigned-clock-parents = <&syscon_apmu CLK_APMU_ESPI_SCLK_SRC>;
+			max-frequency = <20000000>;
+			spacemit,pr-mem-base1 = <0xcac8c000>;
+			spacemit,io-mode = "single";
+			spacemit,alert-mode = "io1";
+			spacemit,alert-type = "open-drain";
+			spacemit,watchdog-timeout = <0xffff>;
+			spacemit,crc-enable;
+			spacemit,auto-gating-enable;
+			spacemit,peripheral-channel-enable;
+			spacemit,vwire-channel-enable;
+			spacemit,oob-channel-enable;
+			spacemit,flash-channel-enable;
+
+			status = "disabled";
+		};
+
 		eth2: ethernet@cac8e000 {
 			compatible = "spacemit,k3-dwmac", "snps,dwmac-5.40a";
 			reg = <0x0 0xcac8e000 0x0 0x2000>;
-- 
2.43.0
