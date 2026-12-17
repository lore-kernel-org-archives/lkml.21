Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466663;
	b=Q7OLnst8neB4xl/1eT55mCLpoeFuoO16gQmRw2ZMJgSxD7Ng/e4Qa5IqtSkqBNO5qQUF
	 yDe5gb8ZSNR8B9JdgvIDq98SRLdZ4wp3k3lfK7lp9SrY4Y7XWfy/HopMYLTA7/D5KxixM
	 1pT/wMKKGSV7N3INRjQTGUqG5Qihk77NRfkzOEUqCFZAxL5q7q310QEH0Ti258kTpOdXy
	 g5PXiDe1t6UYdhPnw4+BNpd0mCwS85uC1I4rM7MXadnJcM+4J8Et4uUArzsZq59ALaJiK
	 09Ya0HTHaZ1YeyZJq7dMDuBbuLWFCv3FSCjr79vYVjBxcTWowGc0yivLzNflHxDI7Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u4t+v31KSNytoOXPX35SSXJPtAFVP927f8DV2m6PYRw=;
	b=MRloYC5OUNRRgIEOMt/+VGqcJsdNScwRVKxYoo83QThhkncwALPXB41yJ0ICDUSJi3+Z
	 8Dr6Cz5CLtyMNE6g2M7c6hHQii0ApaEhjwa/mqHu1Ca2Lb9wNNkfm/PihbsC84aJrl3kU
	 vwbFIQc0+Zbmo6E9NabHaNlN8m+1Pe/COPZ58ptPrLCZBWNTOTHwAGadvQJJxQZgm1THZ
	 KXsHiDHEs6Bi+9HvX7sUbaLnuQ/yxZlFNpRxLpWzqjbR1/Insf9DSXEsUarrOhqqHrLMT
	 kOh+BCCDr6ZRXxIPMCmhlz0L15sK+uvj1Ztsn9kKVWxHPzAgs7/U2FkQW4gXYp0mWCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFWR58Y8;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F70606A695
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F70606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFWR58Y8
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4e8cea62795so58006f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466661; x=1798071461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4t+v31KSNytoOXPX35SSXJPtAFVP927f8DV2m6PYRw=;
        b=NFWR58Y89pIzAPfQp78BWteyUYEcFcxTrROyljSS3hmi62wT6Wp3rGve8x4WDGcNwQ
         YZzyF65ZMopByS5J7yAplEWY4moGke340VsJ9Y9amkMxCuYRVisCQRGI10RYp5XGRJfg
         xP+snYJNDWXLlA+ToMe81PBsXCpvBtnWMwmqnkq0Ja0kRDvOrUSWoy73nzRWGrvz8mt1
         8iMNyZ4kHn6sXp5rCLtBsznS4BjlcUdDHO/xmXGDMvvUr1x+fNG6I7bwRbVmbj/LUme3
         RfNXCUQUS0wCmDxr9w0wSU+beTu/5om5hfyFNlWvz7MUhxKWdgvvLt16LeqHgqtuBo0v
         ZRZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466661; x=1798071461;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u4t+v31KSNytoOXPX35SSXJPtAFVP927f8DV2m6PYRw=;
        b=ngsxcmqonfRUO4+Rn6Y01qZw1up6xi7eEQz3v9eIjM3HRNadNcu1hv3OTOnkl7DBAZ
         EWHvpigBF7x3S1pEDyQBjMsojM8PfgcQSN/y4ePmBK6DRj6n2kEVSRObkyDgNxtJLVBY
         yHITXDx+lOcw++SbK/JjVPFTVRF2OPin8/O75DK3YjhkyLPuBlX2QFZKcDTv/GKqkxpO
         6u24WQIWVQ2hVaAe6DvDy78o5M6ajTVCZTXOq1x42lYjA/NjOKOJM7B5swbh8CZt8YGv
         NIzFDNLx68VhqHjLAdlbDq9aSUqsY0EkaodqmjHZLVmVu9SYU87Lenhtkjl0POIispCT
         bZSw==
X-Gm-Message-State: AB4q+uEoFtV8CFQ5LrYJ0kuj1Wz0kwBjtu9AU3wFCD/YquBkZVwvXBAS
	QELLNBPo9DsNw+LeD/uY+HkUHnWupY4pMPNi0oZe2v7Ur3FQExnzeNmB92fnVmpZ
X-Gm-Gg: AZFdTZdatmkZqKZijUXEwVEByS2cI+R6PjqZKmbmWo9mZEQy6zP7FRvv9fzKhA1d842
	OaQTEeQpjFquJDH0yAwBqNy2WOGnmTNW6bxfDn4z1cJLqveAagXL2IfQfyLTP0yP/VRkaVUCPkp
	Rihaim4lEMcAc9HvEb2xH0ipXDEF4vBe2A0H2P7TPP848Q3XQ5yVoiPaAdAiuFdYgPNtgpWfjcs
	nPS37nbRH5Nw4Kf/zmp6MGpLdE2fXZB+MeEtlhPP06pQ4cSDbP/60A6Y1tccAq+7LbHCj0lQIQb
	oEmy2h8f5nTG428G5RdzJr1JzYV2OrI327YgdwRh1TYSOguMQnme+/d0am5oNiyRj+rWKKS8eKS
	p1WhVVESTkRiJUpNnfKQDRJxf9eIWHNgYPhNagDPSKp5Bdn82/7jQ4FH2v+chMUQyQdEIzGqYaa
	dAG6iV6lwDEhC2ScySMDZBW9oVAFD+bIyaHpNIqemZh5sFNVGY0ElS0Jbo6sYD5nGkJTS5fAht1
	YIdqVqUnDzmlML+uSz5pt8QVVeNvgnYv5ed1T1/eDkkDA6mOcmoQxl2JbhXFAkWHoxOEvJvU/bH
	b4rs0US79/CTdZNytKWcmUPtTtoTHwSy4iRwoD9H7DboXn4Fo8FlP/PnSbhdVZ+Muz1kNqPXjS3
	lZGKF+piAwZ4NkAQHTCtFLmU3
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr3832822f8f.10.1797466660991;
        Wed, 16 Dec 2026 16:17:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:40 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Thu, 17 Dec 2026 01:17:26 +0100
Message-Id: <20261217001735.3242899-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
the v1 ops and their 32-bit DMA mask, so on a board with more than
4 GiB a page above 4 GiB is mapped at the wrong address.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 99d297167..289f02aa8 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -601,7 +601,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

