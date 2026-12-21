Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865976;
	b=t6bVb4rh9w+VQoWFX0FiZ7HkHRlB0koqvvjW+C5LWtF0bYPUbZMB/ISyCM1L6eNBgaQ4
	 Y5gCUswjpPFx3o8mKpKKjyZTpn6TSBrs+3N2HZpGItyfu8Guo9pdEdWrZU7mmPYRabQF/
	 aa/hNlsSGYgU1RmQ6Xuu+roNpGg2ELJKaffxyxC8zF7DMGvrU48v7vdIhhS3GL8XyQYWx
	 bg6TNMK2YHh89biAvLnNkOaZLjdBydZCKNf0QMXI36QFItH+mkTEYmwpinV2aPH3x5P7z
	 YH6CkI6YnuEEyQIQWaJo3Jk+Hp9AQl9lS7ORjlNzstBVbknfdKt4RWaE/y2rl+i4KjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RSJVMNuW3weUdO5entK96ZU+iR7o2t9x+wYiL23J06M=;
	b=PJJlnwzL8UPYFL0vZMn/frbRvIHq1NEIZrsQaogMtpXF7RzOw0ZwbuJk/7fJjzJia2xh
	 qQfYhoQ160Xl6DGw+mohNHmATwDOUtx3sGL1Um8cSZNkGZAVIr78Cs/OJd0D6LyEyIrKC
	 mTRHpI1uUu6f7WnLh5ZXiRndyBpSm1Ylfq30VXZC6xC56KMa1114sJvGIQ4PZVCftH7rg
	 Ze38M7HdUdzmDS99U3NItnOsWxisIQWt1Tbo+MgaZhWuaQDH3qEcAlmJ5FhtmzcO3ut/5
	 9WKF4yv8BtaXcC8jdqST/m5kXlcX/yUfewkbsGfbhFmiDCqDfLoVMSNWpoBblnI/Qmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofzO1NnJ;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073F3606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 073F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofzO1NnJ
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so1953295a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865975; x=1798470775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RSJVMNuW3weUdO5entK96ZU+iR7o2t9x+wYiL23J06M=;
        b=ofzO1NnJNvV9+QNUgh2F9+9Kyace0Zt92eBbGhWJn5SHjA9y66gfIyDYprNHl+on02
         0dxs/Qz9zs9pybZjzwZCRIxPfVQMdvXC3LDDh/qE1XVnApeqKcDUC4ZovUOpbIMsHD9s
         N13lOHAPticdBYLp47f05t7WWNeu+hsJDbHLdLqT8qIzI9OUms+mFj9CEXFFXbI1RNUB
         LRkgPDY3ugtBNbA4YBBxWQfEh3avI32cisWHaWGIgqZTWEiVMQ2Q/FgFbHq5RaaAyhs0
         s1/w274Jx9UjgYGnH3sA/hNtQFkM7oIkGaFst/86Kb0FG/Sw/qXhzDDjRz4joLgrYfmJ
         qEUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865975; x=1798470775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RSJVMNuW3weUdO5entK96ZU+iR7o2t9x+wYiL23J06M=;
        b=bEwtvWxPOVXPVPH91qpl9d1uQO3Kf6pMvcdl5LbvO2hsE+HDhag/dIvVDufZKq967o
         REuc/3mNCzV64jo6kxVidXBrzdEPCLtftbWoNcvjfx2XgiSMPJEopBq3LvqVQvR2cuq+
         fo3iI8BfxLWtitQXxDIcXE9M/xt43u3QAgR2zo9teytGmYDaPMpBpIxcy1ez9rL9nvqh
         Cxzzp3JiIc97BWVysGjYXrPQrdRLuKDnLYgzLRJYH2vmlphzhzcRKGa2gzrYPKSqdJ57
         mdTyv2lrUQDm6+vVP8SeROkSf9xmYL2phJtZHyT3diYBcMlJpv9YEjJc2mk0bAwoCbJJ
         JB5w==
X-Forwarded-Encrypted: i=1; AL+hErGcBT7oBNIIwzv8Dlcr2nPUxIboIaBNdwsea9ujnMvBF7VmsL9GHLYx8PFqr8Hdp2jmnPqkfz0jRECbqiM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+cs2PtQqgeQ0kFfFPZ2isjf8BX2HG4f3AQeVef4NIDCnZ8hLy
	W+8E9tHM06iW9ZboaEkU8YwlodZ1AdPFlSyGVffc7yvbeVuBkjIE0Ztl
X-Gm-Gg: AZFdTZcQrBoZUK6p+cYv1Gp/LnKV1bMXGhL+a4OPDVNqxqpHw7DnWMt2ut1rqehj+jR
	qEriS47i0OPrHcY0hm0bxgC0CWpWnm5Rjwq2l3ouOb6uCuvOoSHPaRc1UV8TFkYFJTJwnjUMs1S
	1cj8Gx5llIU6cRowYjoIGXItr7WkVqvqvHy2duFjETj+wibcBGbuw7Q+/gSzLBdxHc1pOKnZQ+P
	9tzfwG+tdG+3ZCAE4GBRHPSW5/irq7PJgKVd66XqtxLf13gGPKpjTeofzA6ZR3DzZR2SuIZVY9V
	wqadxUZsw4Q4cGwbSPP8rvh/zw/FDAMVL/TI/tLjqpqM9YfM9OhMKkiwpq3swO5i1skNAIRbtV1
	Q9sFX9aXWOwqajhEJNB37sLpOku9PaRx+Wf9maPscvt8uR4WRoDerdRzb4vpE/z8Xg+jYDJw8YE
	NLPRGBwean22Q9wL4IXnnVyFxPSgs5FVL2HfExFIksJVLDIweaKIkWI3fqSKiD/9+KlG4vEIKYx
	FfSWxP/pLCg9LlTSbfpvZhQCxiICY5vKvHuDBurgnTHm+poZSQBACuiZqUKNvxCwbM7QbyKr1T1
	9rP86F/Y2qY+MrdJCx6Oe+CXldZodKDF+z5moCSmdcskDs9HNoPAQDe1s9CP7YAoZDoJGMg85OK
	M2Q4fRFc7TqDZ0Ia6KYBnh8He4a9p9s3UttAhjZilcIQUGBYb1im0OiXtqDRa2XzeGC/k/yuPAd
	GyhPk=
X-Received: by 2002:a17:90b:1648:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bb72b124famr3725469a91.62.1797865975295;
        Mon, 21 Dec 2026 07:12:55 -0800 (PST)
Received: from arch.localdomain (ec2-43-198-225-241.ap-east-1.compute.amazonaws.com. [43.198.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7749447a91.1.2026.12.21.07.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:12:54 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v6 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Mon, 21 Dec 2026 23:12:44 +0800
Message-ID: <20261221151247.245950-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds support for the BeikeYun P1, an RK3328 based set-top
box from Shenzhen Meibeike Technology Co., Ltd.

The first two patches add the Meibeike vendor prefix and the board
compatible string, the last one adds a device tree based on unifreq's
out-of-tree Linux v6.18 tree, reworked to follow mainline bindings and
conventions.

Changes in v6:
- Use phy-mode = "rgmii-id" and drop the MAC tx_delay/rx_delay
  properties.
Link to v5: https://lore.kernel.org/linux-rockchip/20261212082629.81478-1-jerrysteve1101@gmail.com

Changes in v5:
- Drop the snps,aal and snps,pbl properties from gmac2io.
Link to v4: https://lore.kernel.org/linux-rockchip/20261209142015.722249-1-jerrysteve1101@gmail.com/

Changes in v4:
- Fix the Acked-by tag of the vendor-prefix patch.
Link to v3: https://lore.kernel.org/linux-rockchip/20261207124838.434594-1-jerrysteve1101@gmail.com/

Changes in v3:
- Use generic node names for the vdd_arm and vdd_logic regulators.
Link to v2: https://lore.kernel.org/linux-rockchip/20261206034545.183825-1-jerrysteve1101@gmail.com/

Changes in v2:
- Add the new DTB to the Rockchip Makefile.
- Add the ethernet0 alias and drop the redundant serial2 alias.
- Use generic node names for the fixed clock and fixed regulators.
- Add vin-supply for vccio_1v8 and vccio_3v3.
- Drop regulator-ramp-delay from vdd_arm and vdd_logic, their settling
  times are already described by regulator-settling-time-up-us.
- Add compatible = "ethernet-phy-id001c.c916" to the PHY node.
Link to v1: https://lore.kernel.org/linux-rockchip/20261205121507.52434-1-jerrysteve1101@gmail.com/

Jun Yan (3):
  dt-bindings: vendor-prefixes: Add Meibeike
  dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
  arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

 .../devicetree/bindings/arm/rockchip.yaml     |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/rockchip/Makefile         |   1 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 253 ++++++++++++++++++
 4 files changed, 261 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

