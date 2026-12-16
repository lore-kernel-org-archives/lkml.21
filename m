Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414828;
	b=pLBs4LePC1wyOmYvH2wI5c4PSRc/+WoMojbT2KatHHMxcpHvsb6bnXL8fX0jTgo6T34u
	 QcoBOjlDhl/B7ZKeS68e4FTYpTyX5Kwq3bFthQW8dQGjfdbFA8Xfj7ATB1RM0ZYls4v8i
	 sYHThQZfOCJ3EXa7b0H4W4KgapUiRZ0Rn+jULep87MF5JpRNvPXxEumjvzIF9kCxYAhzy
	 KhjY57HyRY55XCzSvWoNC3hAaw7RH+NZR8gqKj/bPB0I+DtcX9415sDydZFOacoQAHLsN
	 iU5e3WAG/Z8zJMWsp/pV5M5+hwqjYiRmHGtIGRe4pxZXmZFyp8qN4FqHdkQ2NAKuAjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RIuAJ/+cPcP61QXBQugqsTpoeuq1o/DMsaIuopLfzGs=;
	b=CsUfnfd/QtpU6ysALPk6ya+mlX1ELfVCHpa84bU3y4ptsqPvKgZ3ifULMa3A/4/lCQg7
	 xCbadGQJvgD89vKM/7MlJcaKgE6HVWNqC85jVoE7YX59FIs6s0k1Jxd8OhgYFqnrnIrAL
	 XXmd9MQDywslVjgXIW4/etMK/d3vaAspWwElGq+2+3r9RTLVj7Gpxo4OGBTd1E2b0Fh0K
	 GcIJGTznWT8zrjGRkzkPMdUmfR5lG0Aaq2r/z5Omytoz5B86c6WmIlxGj53/NBO6FHSby
	 a2Gf9353WU99VirdXWBL96KfVNivk33fchivdkQ2Rwew16qGuuSqTO44zyE+zo2a4KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QfwbC2U0;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F70B606A33F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F70B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QfwbC2U0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so10441775e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414827; x=1798019627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RIuAJ/+cPcP61QXBQugqsTpoeuq1o/DMsaIuopLfzGs=;
        b=QfwbC2U0Iwfx46Qs+V4iNbWOssEWSFyOXba2y7ABpgdAvQZ7XRTYoUluPxOYIz8jB4
         lGNvWZg83CzsEjSQqpcWSYMTxCMOY4d8mU6udZp+WYZz3XX1rIrL8siCsyIr4hRsf6+Y
         i6tczIWG4gL/IS7S7sXkp5x1PmCQLeyB6/uV62QeW+Eyk1QYrQRMVgG58WqYc0JFszIN
         UHLrNwoAb/JUWNViPa4n2rnCIByUcMnOPR1AbN/T45bmVIG3dMo1I7zV9+DIQHzdbdpa
         5L7QFRLMEZJU91ZCB/p3UBIdplX4+7pv4+YmM44CK/jqKjAckLWq+ZG5lIuI8SRE+PDT
         PdYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414827; x=1798019627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RIuAJ/+cPcP61QXBQugqsTpoeuq1o/DMsaIuopLfzGs=;
        b=IuAkVKDUZb42y9pOsDrjYtQsibSkBS8wGi8EypaWhnbM2ptKtpQ3sh2tW4P+RHPuMX
         Shi51VYenylYY2exlrMu4GAha5Go38GBn6Qdc+0a2N/8CZO62iN1SKF6CaRyNBMliwjg
         8NdfUfllrAMfCSyrLqlefkseATs5agEEE39fiD51gxboPhjzPHuB1rMyHZ/KztsUlk/d
         rXYhW3fPogI2o4Q0QVuH157NEJ4GxvQs68HI60D/StPpL2Y1mhqyXDgDRKoQEcB8ZzsV
         dD5Vxmdhq96AiNd9w72pJwJIkYlfhcXeTbGyF7CSXZYPegocUqOfbKFcDjtbllyhumjx
         ZMJg==
X-Gm-Message-State: AB4q+uHryyNcpZ5bt/3YxglXE56EwppDEkHP2NEgUFj3RBtaxyZWFTZU
	Ix8IZEe33wsGQUX2vkeZkHmHrnny472i3R0zXLkh0MS9MqmfS1WczMGGnET45qkp
X-Gm-Gg: AZFdTZedbDvsPhgLOG/27XtvbU4atTTCcYpPvsaDwjPxttdk5PAMm+rzzFGsvStIJ3r
	rItJgwomqF0BkRtakblzc5UAyDQCByr5Qk3W3bhz6SY+QAo2NGjyJeSp+FJCmpwy+4hcsjhdRWL
	IZcwFb2v27kMQIEiseom6+4rD/71xP/s3DbLXmPgM9DKx66ZDvYmXXTfR4xpjDYmHdfdCtGSx1u
	TytTjxQTaSlS7pBeI4ESMlq/4E0BEkYEGuK0Shu09b3c5/C96QNE2/SEM9IZGwG5LrNMIdZa0Hk
	Sdk1Lv6pUemfTNX7dabLYb2CBeNdv/WvKRYO5jG2M8iStuSWi/yEmOU9Ahia/k1uEk/MwpV9JSw
	jvCVueGT6iqRUi4RRAKbupOTqHpOKaG+k+9Krer1yueHfP/M5oT5jG4iNe+XYLL9TP1gA5DqQl5
	NYeegpRF5aRTkfQkwbmuFZaJx/yCo+qlxVyPaBYo4T/K6Js3raQwBSAgTqrGvfw5338O2UirYQ/
	KqiyFiqGccGIgIQxwybe30FZZNgzOYXDGPrWUHF0FKsuGTEpuEglHzBibLR4AKDvaC5gB71eFwR
	i1/C/vnIi7LLe/ZWC4UPjerwJPYBXuGaKqdWuAIZ3QbrfdYlckPXjRvqIZJ8uf4oVpBs79GJqhp
	KVqRbRBCMy7Q+GQ+kQ4Mz5GlyXaxO9v9ZRy5weDQlQsM=
X-Received: by 2002:a05:600c:83c3:b0:4bc:3a74:5cd7 with SMTP id 5b1f17b1804b1-4bd936a9e18mr32536665e9.15.1797414826554;
        Wed, 16 Dec 2026 01:53:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:46 -0800 (PST)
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
Subject: [PATCH 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Wed, 16 Dec 2026 10:53:34 +0100
Message-Id: <20261216095343.2504526-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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
index c366f9cd1..9d618b91c 100644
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

