Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844556;
	b=VGsIK0hPDmIPeaMD2Cw8Obq71XaRViov/9hSliU4BS+WXnvD+3nycclfO9DHUlsrOrf1
	 38UtHo+CqLMiArEqiVG7VUcpuKkZzzLQxu7pEeRMtaS4buQ3yQjozaWMe8O5I7jgUk9ww
	 qlkUDaaxPqHJSO0Vz3a+bMRX6RCuPV5p9NheIBHdaVb2hCc0XE1+ywIgUu5rPh8YFrsIc
	 J2aCELmvdHRjHIeFMn8kWhId+sUNOFidAXhyg8X7R8DUZ+N9AZq5KqIwWInBmJ7PgzRyC
	 QgTDAinVq/oHE/oBmzS3dtskPmPRX7Bnp1KVs6ZUUmheI63ec3xfyfhUja3N5uaGVyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
	b=gLKZ4FU+/8OJ3rLEueAXcPndqWjImicTdfH24VNzTEZPsXmnKg9Qxvirg5iVWEKTZ9Zk
	 Ax6WyO3719nI7O82GyRGoIoQmpaG4wE0bs2DJeXni441WxpGHDebsVh6HhTS62e2NbZwS
	 +0Ht587CdJye9y9/5OtwzsUz2GJgwPhhhDBroxFe7j5ub/jd//QjQoPXtaOhDXAIYRWOh
	 kwjeYm/Iy7Vjy4S7U1uqcPIsJY/dnUAmnevzCq9gNkWHt5qg/7jQ5uIZZb30DW79jJ0Db
	 GyFHuH6Z8ZYodOAu9n1FZZu1wi7KWVcqL80SZh45EMuwkSRtOBnNusGDHP9B7gGAU2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQteVpNb;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C281A60A5BC3
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C281A60A5BC3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQteVpNb
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so35201565e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844554; x=1798449354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=qQteVpNbDqOn95eyex9Hhim3naoDGizeMrjOAeY03pz648LBzsViyi4znf2XBDy52X
         XToKtRcM2534wKbqUa1uuwUhPgkRy9h9oiNgErHUr/LZ+Ca4wEmBVyoEW7d3KWAjmF+0
         nr0WyLj/aoCjfuVAVT+roDEVP02u5s8F2PbG6Ey0SePL2jsBJTGGrpaUm1ZMkyeLdzNB
         7z9j5vGeydaotukrHxGUftfOeYUjYSJV56E91fhd/3l3wsU4trb5IXEvErDedG2Sf0vU
         6+84fE9m1CEJdPiQjTXd7lze4zveLY60LjGFT4w7mZsroQaGqml3TUGikuujhrabNAYc
         suPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844554; x=1798449354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=bcUYN2+08QdXwer63K/+1PAnb0YBRY6j/BNR8o3RJZIGE6NjwTQzaqWNlXXPbmxy+a
         77/XggCZ2rSkz147VuI3etSG9NGNT5dn4P3SvxsMWrv1Oio49KiCcB1x5BLusIJelwAS
         fzEMsD58GUV8+q5jeD2NqSt8wAgB41qTg+KHjQrPhygtcU2PbEk7IVG4+DZ/RmPSegH5
         p0Uihs1OOlldNuv4Y0swdzvTkEAOcWMfac/DPhrOVDiEfdQhotMs1NucExPr339tBPf+
         ex2BcOpRzCfL8LDNNNS2vmBKa3EsEvnruOvLhhCSkOWHMucfeSfQeO89DmAMEmVJ9R2X
         Xr+Q==
X-Gm-Message-State: AB4q+uHXfOqkFyX+xprlkHiCMW7luyd3goJLoOQgtAYhEiXNCo8Av7/C
	IXg5TOC+AZ34Len6GkQa8ZZIgDHNhPLNyShaMviAzhcfFf8MFV9E2NkqBuU/U5CF
X-Gm-Gg: AZFdTZeAtAVowsHXRZieKW65v9VAfFbrdIteD74kRgRutHU4SZPpgZCVP/2YR6jQ3Wg
	3cEvhGXUKS1b6unouD3nQH7puOLYd5zM/q6GJFca+rPc92xXNxgHJWm5Pyl0g12BOfd1e3YMJaF
	eqG5ScwMKmtJ115nUx9dsLxqBL3U0RmoHU/+y+MbXnRwkIwYkYCZkHaEybXvWI/xmWSH3ovPOKt
	b3sh2ezxtis69syIaNvBOa4DH7GrXoZGFwI6xlF1ygNtqiWdWAR43mqm9gRgnMNlFQg+7kw1/AR
	KumBFt21bI4xghMU84moXl+j3//n3b9W/LLmfRvr0OdFgnmPdE9mwo5M6LA6bOzFAickRH+CY81
	rHBj8BXIzWr7hxOKOYECRbj7z29ic6gvR4nZyJ+rcFwhbGB9xsQ7jTmB/hRxLSkL2mMu92LmOfa
	C1LHgTRgJjubep696vyQk7xIEGX2ikng1j9nlx654C+YLACZD3tHUL9iftTfLtDOQLbOaqTwZMW
	A363AqE0KGuXzQgWmoHEM9fc2xulQKKgnLMggVd8yxbt0kBb3asr1FUBXM2L2GYLBPYdZV9HY3v
	mWGoVvgxLlb7Eq/KsLu37tuuTwO0LldJRfBRpszGHvYIJMA42j2fnxPwDWitt9bHJk3s2u8AuWn
	Az2RVrUtSAg6w+LR+muwR
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr107757675e9.8.1797844554190;
        Mon, 21 Dec 2026 01:15:54 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:53 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Mon, 21 Dec 2026 10:15:49 +0100
Message-Id: <20261221091549.17221-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu
(binding added in the previous patch), so the rockchip IOMMU driver
maps it to the constrained (GFP_DMA32 page tables, 32-bit DMA mask)
ops.  Leave rockchip,rk3568-iommu untouched: RK3576/RK3588 DT nodes
list it as a fallback compatible and must keep the plain v2 behavior.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 7d16dbb27..2117ce4b7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -29,7 +29,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

