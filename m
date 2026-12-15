Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331431;
	b=fq7Jtae8C1DBmWYrxRtoJLVy1beij4MTRgH3WnZWIgKGNlVzv+K8nrNJB+xMeC80xLRp
	 CZ/SOdpmO7qwZ52b/0EP2ghnv2RdXnGoP4TLf6ehBk/y3opV9Ng+V+QvmWFx2V0i0fUjJ
	 +IF9g9Zo2n8EyA2JARMpzhmxBHvULR6EYl5iDjLS6LCypLvo5r/O3UGnERwZVktaVnHhh
	 a4O2phOkC83CXOmWuxEZbusC0GJdwxNTjnYEIALMdNMSo8Y7bXWklLfzjJG2zkk+t0IV0
	 +SprkAzJ3zk5FCpJB0Zfg8yxU7nI8K3HFd29NkXWJKbT3WCkFtiza/NEor6VTi0P/iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NHb5M8pQ9pzJFP3bSGAwOSIrc1b2Z7SeWh4jgm4uuS8=;
	b=Ed9TxN3FIPEE9ZwxY32Hp0muyBX4Tsistz1Ie/6KzYXOUfqFQmV2RLwDkq0U/xnvdiDJ
	 sjnQfKMFb2vy05LqSQfkJoeO2Qw2LAjXooc/KnlinxMqCyPuc7WmDIfwrTgjkL43UMrde
	 9Sc4qzYs44qwg1xvBRW7lhb5NmCcUPKi3kBeIdNbVaw1OteFfBVrd3Udkf3ONfLhFC3Ws
	 Va44kJVVV80ICN86Z5p1ljGkXid1k6K/k2AFKFZpcsUQXvUgvnZhKd7llUqOFiE2+wAO7
	 POuooDCJlKKc0MraBtTGAz7T05WszvZ1UtAYItxK/5GrOpHBU5STY9KVuFOW+mB+FKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDebmPgi;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD32260A2627
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD32260A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDebmPgi
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e47347279so429860f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331422; x=1797936222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NHb5M8pQ9pzJFP3bSGAwOSIrc1b2Z7SeWh4jgm4uuS8=;
        b=nDebmPgiJj2x+4XO5pM2QwUAC4RU+8tU2gtFCZQZ1Z4cFnV4QTXsz6QH5/x6iTbE0m
         bGGIwzhVoHrAiqNmKXeCGBlUOGFP6ZrEGTpd/4O5qnYzji2aW5Is3Pg+iG43h/i/ZKd8
         iRgHNZlAl0sa3vpzQkImGqURRLzn6kSJkYOHh6jmTl+pgUKvsiEha2PeVdIQZ0J0J/Dj
         uDcPQLw+Su/ah6eqLd00jltyjg1IOwKgVzb51IXf3osvY6Tfwi+f0uWzR6I2graPW4gl
         MCHUUMnFxSxX5nCzMDEjg2jgVzRJXl0EIW2xXTzyJq0x61f28UQTswTzjBepnpZIz91g
         yPaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331422; x=1797936222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHb5M8pQ9pzJFP3bSGAwOSIrc1b2Z7SeWh4jgm4uuS8=;
        b=LrS7lgZIN6PU67I8HYmp4sYlZUbpxhqmUFvYP2fqDGXbBTwHnYB2lShShlCeRI+WJV
         NZFx3HUlFG34Foiv/n6L689w9WsWuxqyc9dubIq+t8+18XPAQwx0GpjbnDTgWmwEFQM3
         144CLiiU0PjmRVPM89FGV0pDPACfSRTc6un1scVbsUiYhikJpq+ItDnN1qRixVkeSs9Z
         47ZAHcNscorGeUAZLUlGc8in5b0L7Auf3DvcaRXoSSgNdvnoSO7VkTPcnHl2H+dSQIf/
         cd0wuCSbBcG7EKMGc9OFE2mME7bEMT3bQiq+wkWUwsbEPO0wnRwTxMly4GFFNXB6kcrh
         LnYg==
X-Gm-Message-State: AB4q+uF/9FmV4bhrrfoCApw9geb8fbi1OuJKcIv7Gy3ShVw8gAE5OEjy
	B7nURVu57OMXehIfkBGo0+ja5VM56ZOiIDLhvNlrhTq04aZC3/qqfTGEG50r1Gen
X-Gm-Gg: AZFdTZczRsSEptlHIMBq7gjKXtgbiVp2UDr8joTJv6w9a1InSib3aSVQjf7toFv5Hf1
	UPLT+9W7to4BokcLYOhU17E9rAfpPw1UjheV1z1Fp1Y1QztARGefJuPETT4M2w4Bf0AyXtBFtXy
	PAHtZCqc7en8AjnBF/m3cxR355laK8HQU6njd43RfSdRhYXd51tynJ1M9IMIbwv95XZ1UtSVbxc
	+4oXWsLzusLq+RbfyjRRvEk3u86hWAR/ryVMi8+bYchJDEk+gVU2EAcwGdfVKjtTxAY8LFIm9Y0
	tv7r+vKCMNHIXCTgTl4uiW2PhyQj4t2E13Ot5HbG7p4jGhMsxXWslo711qtWDbThX69yRDKWieF
	LgHg74slwrfFssC6kXACVS3kYh0ZDrvZwoJDBuuHdZb3GLr2JPr/2lTZzSL3Oc9+MrjIiGci+Og
	DWcM9pZe7CyQn+9Q/0uJAhd8dn//F8b1BZBZrpHLE3h14dEJn0TMMkdjnKOdcp2F9VVQ85njlMJ
	Zs0kR/Ba2sLhhclrSALnojy59D6jwmQOaU+8ghwvcIIe5ZM9Ps+Nl7GiOlLSZda9f5C/AH4mQxV
	bl3i0r3JzLtz7SESXSeSu+IorPIbJ+0HStwQyuI8HG8NZT+2pyNQ3Wr8H7fBJzi10G5Cq6wFQE6
	HIU6V/zpOytFD30hw+UjF
X-Received: by 2002:a05:6000:2386:b0:4e5:b38:b720 with SMTP id ffacd0b85a97d-4e55bcf25b3mr14032259f8f.54.1797331422217;
        Tue, 15 Dec 2026 02:43:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:41 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: [PATCH 11/15] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Tue, 15 Dec 2026 11:43:28 +0100
Message-Id: <20261215104332.1959585-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
the v1 ops and their 32-bit DMA mask, so on a board with more than
4 GiB a page above 4 GiB is mapped at the wrong address.

Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index d10934c47..31e020ecf 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -600,7 +600,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

