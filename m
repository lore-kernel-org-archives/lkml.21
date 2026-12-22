Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942842;
	b=oKs7jMR0lMq/HviStlEGHIlv0rzqEtaCrkPVgRxAt7qhZ2RuHGsdpwrVSCWkGD8pSnxR
	 wUCF4qzqDKk80fsnpIvGV2AIuEN71z+HidnRSwDF+q0m+xFB9M014buh2E/MvlsINGV8c
	 Om6VCIjC5v2TmOJZuRbTHs8SRXjnG9d6WWeCWYeQk0b6Ruiy6Q+lIF5wzZz9CrzXnypHE
	 d4khR9ECUe3cCsuxv2mRukqvrvEFnIB93ROWHW6KfrWiW6VkIVw49UMI60SenwRX8e6Qr
	 G5kMv7Qz53Osr7H8gZpgF72gPPIEmgGrjMJil/+c9SL4jIRi2zKQoiBLPeFDHqJBvrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SIeOyZW8B4sZoLmERNKKmBXfkan+hOaelSOvCiSrDtU=;
	b=1mb/x77jiviyqBq+moEPl4/Ne6zKBXqnpEGz4I30dunhC7VPktLNiwuy8CjSgNsXC8KV
	 yBtTGjWYlbGnmRuYPh7pZHUj84CDzfc7E/ArvnXXpTjG+NhODofi4NXPLWjKhnsk0QDHG
	 MtQ+lKXdc+GmYXauM71h7EBMuf9PyYJxvGgI+BVvz+EsnuPZ3PfG/RD95DGpMO1vz4V71
	 yEbOl22lL7eVEL8HWZfT1VSJ3EJPShs6Z62dXp4eT7AlptHnjqH5mOTE0V3OnumdkL7cf
	 DMbbIebwUFtVJU4u33uhhQ/JIwNsL4SzMCKHFQefh/uQoAh3rrnTgfAaSn0CV3/Pt+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QNMNkAYE;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AE760A2600
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7AE760A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QNMNkAYE
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso5524265e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942840; x=1798547640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SIeOyZW8B4sZoLmERNKKmBXfkan+hOaelSOvCiSrDtU=;
        b=QNMNkAYEzJOBENSp/snkA7pJg4+egZFIL4876DtzZEcsZ5CBAuLKtMD5xtl3VYVmAg
         l0vNQoMUYh0TVnOI3+iOkw7bIR51CfXgnQot6YUMHksBpO3R7jw4KfULj2wxlImNpFvV
         Tlj/weLLZ5ujuqRDyVGLkvdlckXqTJKjy0CNQATxW1QgU2VogWfkuyKHyTy+rFy4s4GN
         3jBfeEMx85Fp/boj6CEwC5ESgAMJO4bOJai6XssdGPMPTS85O6Jl1XfY/g0bFDXXIqTE
         57Safr8ZPlw6coYJ0x3pjkjLP7VF9JvVpBxfvGYRg1SojJ6lXZJrZfMM0zDKA6pvBnUm
         7sXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942840; x=1798547640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SIeOyZW8B4sZoLmERNKKmBXfkan+hOaelSOvCiSrDtU=;
        b=rmYEcMr7HeJXEaZqkgVqg2EX9hT0uw8FiGZp2/Yd+tr5ngwD0VdiWwiuESqd1KtJDI
         ZhDIwkyT/1DTc4fQUyCb+86aWMjuwVCZnqlcHDup3ryFKym6LEcNYG0OODy42o6G5x4e
         GsIwxCk3ZDuyRweoXugDUwoRtGP9HdC0thKqgXXwRCXwuzVcfNbrK96xIU/lFvsYRKk3
         YXOgTPZ1qh72FEGV/GGGQvGrIDaEGeckVSJ7FGk6+vgq+c4rLFjPN3v+tST7e68+5A/9
         H/MJ6qpM+oW/CFtOgelQBnLYtk0/IHhV1uvt13iUMalJ9r+nL86Q7Y3VpHInkGeL4Vnd
         FHNQ==
X-Gm-Message-State: AB4q+uE/pIpZuScSHcLFUHsNeCBeUYwz1LxwMJrNTxBiOWDjbKqSf5pK
	CQA6KqOJvXDhYBe5O1d8I3RltmOLHFkIE1ancBpp+8jTpqpGFIcJRfschmoyS8q4
X-Gm-Gg: AZFdTZfXPX8dLNREQeMpiyUh42dqSyFgfhuWyVXO587hpL99cccJSAX1MhVoLqEkH9L
	jQAFdOim64R0fYjw68KxqhQSea1R1/+Hv56ysrZjwcMY2eFKtBvFB72XVtMaicxLm2QslnKvc09
	JTSVmvNZ5DA3+s5ADnQwWOYFEDk1EkabJ0GVHmmNQey9uHF7kdMXNP1UvBG2VYrFRiu6J1xDHQf
	Nu0kTXJAnY65T0xmVd8MR+PpDbEeoOGXVXi4M0mfXX6R9Qngi/cemJKb+F74+JGOaPCgZ3q/JOw
	l5YLQI1Pzh/Xl8LudKgKlCmLIsVaYl7SuAJFK0hmQ9XzqQMr1w2WYZsznKHrTsi6vWBCYLEd3VA
	wQAdvcBJJYWfC+Vx7vAFIiEQ7iTYmPDnBZYlU3hCUDuiaGSBOvQ7rMWaKdc7E1mLFZTY8Iy/zwa
	ZkuGCl4a5Jnvw0gnEyfSCgbNfyYDJ56Beiuwte10b8fL1LT7SYyKju+oTorLjG3ebktyZ60wKTP
	xabnGhrUI+fzh4T3BlTbh2PTCIYbq/M7w12KJ3Xv2wg7Uolj5ZTdIVZiZ3Wqi6pQMm9s8oVjnbI
	715ZNuwyi9I1iNzN1ARkza39sv2YujZ8EcEWhyK390kvnybGBZRH3E9n2OYeq+h/cCcNiV6vqQ+
	XhHCIRT8oUzn+XhWomfga
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr34444295e9.30.1797942840180;
        Tue, 22 Dec 2026 04:34:00 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:59 -0800 (PST)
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
Subject: [PATCH v12 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Tue, 22 Dec 2026 13:33:54 +0100
Message-Id: <20261222123354.89289-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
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

Link: https://lore.kernel.org/r/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 94ee0c6f7..a7c2fe560 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -36,7 +36,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

